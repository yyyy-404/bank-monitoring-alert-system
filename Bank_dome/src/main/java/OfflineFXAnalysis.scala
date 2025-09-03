import org.apache.log4j.{Level, Logger}
import org.apache.spark.sql.{DataFrame, SparkSession}

import java.text.SimpleDateFormat
import java.util.Calendar
import scala.collection.mutable.ArrayBuffer

/**
 * @author Hunter
 * @create 2024-05-23 19:11
 */

/**
 * FX 离线处理，过滤出成功的交易，存入hdfs中
 */
object OfflineFXAnalysis {
  //设置日志级别
  Logger.getLogger("org").setLevel(Level.ERROR)
  // System.setProperty("hadoop.home.dir", "D:\\BIGDATA\\winToLinux\\hadoop-3.2.1")

  var res = ArrayBuffer[String]()

  def main(args: Array[String]): Unit = {
    //设置hadoop用户，否则会默认使用windwos的登录用户
    System.setProperty("HADOOP_USER_NAME", "hadoop");

    //1)创建SparkSession
    val spark = SparkSession.builder
      .appName("appName")
      .master("local[2]")
      .getOrCreate()
    //2)得到SparkContext
    val sc = spark.sparkContext

    val resultRDD = sc.textFile("hdfs://192.168.190.128:9000/flume/bank/2025-06-25/*.log")

    println("-------1")

    //根据流水号进行分组, rdd1的格式变为：{UUID , line}
    val rdd1 = resultRDD.map(line => {
      val arr = line.split(",")
      (arr(1), line)
    }).groupByKey()

    println("-------2")

    //输出分组后的效果 rdd2 是一个字符串， 格式为类似： "UUID" +"#" + {"时间戳,服务器名,数据流向” 或 "时间戳,省份,货币种类,目的,金额，年龄“}
    val rdd2 = rdd1.map(data => {
      val key = data._1
      var str = ""
      if (data._2.size == 9) { //判断是否是 fx 相关的业务
        str += data._1 + "#"
        data._2.foreach(item => {
          val arr = item.split(",")
          var temp = ""
          //对于长数据和短数据分别进行分片处理
          if (arr.length == 6)
            temp = arr(3) + "," + arr(4) + "," + arr(5)
          else
            temp = arr(3) + "," + arr(4) + "," + arr(5) + "," + arr(6) + "," + arr(7) + "," + arr(8)
          str += temp
          str += "#"
        })
      }
      if (str != "") str else None
    })

    println("-------3")

    //提取出FX的数据
    val rdd3 = rdd2.map(_.toString).filter(_.startsWith("FX"))
      .flatMap(a => {
        val t = a.indexOf("#")
        val no = a.substring(0, t) //流水号

        val arr = a.substring(t + 1, a.length).split("#")
        //0是初始化值，1-8分别表示短数据的八个状态，9表示具体交易内容
        //data的格式变为{UUID, 数字 + "line"}
        val data = arr.map(line => {
          val tempArr = line.split(",")
          var t = (no, 0 + ",")
          if (tempArr.length > 3) {
            t = (no, 9 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("FXEntry") && tempArr(2).equals("normal")) {
            t = (no, 1 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("FXServer") && tempArr(2).equals("normal")) {
            t = (no, 2 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("FXCoreEntry") && tempArr(2).equals("normal")) {
            t = (no, 3 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("CoreService") && tempArr(2).equals("normal")) {
            t = (no, 4 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("CoreService") && tempArr(2).equals("reverse")) {
            t = (no, 5 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("FXCoreEntry") && tempArr(2).equals("reverse")) {
            t = (no, 6 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("FXServer") && tempArr(2).equals("reverse")) {
            t = (no, 7 + "," + line)
          } else if (tempArr.length == 3 && tempArr(1).equals("FXEntry") && tempArr(2).equals("reverse")) {
            t = (no, 8 + "," + line)
          }
          t
        })
        data
      })

    println("-------4")

    //计算每笔交易的耗时
    rdd3.groupByKey().foreach(x => {
      var no = x._1
      val list = x._2.toList.sorted

      val entryTime = calcTime(list(0), list(7))
      val serverTime = calcTime(list(1), list(6))
      val fxcoreTime = calcTime(list(2), list(5))
      val coreTime = calcTime(list(3), list(4))
      val totalTime = entryTime + serverTime + fxcoreTime + coreTime
      val message = getMessage(list(8))
      val oneLine = no + "," + totalTime + "," + message
      res += oneLine
    })

    println("FX昨日成功交易次数为："+res.length)
    println("------------")
    //按需求可以选择打印输出所有ODS层数据
    /*    for (i <- 0 until (res.length)) {
          println(i + ":" + res(i))
        }*/
    //检验是否出现空行，若出现：java.lang.IllegalArgumentException: requirement failed: text files do not allow null rows 此异常则可以进行排查
    for (i <- 0 until(res.length)) {
      if (res(i) == null)
        println(i)
    }
    val rdd4 = sc.parallelize(res)
    rdd4.saveAsTextFile("hdfs://192.168.190.128:9000/flume/pureData/FilterData/2025-06-25/FXData")
  }

  def calcTime(str1: String, str2: String): Long = {
    val time1 = str1.split(",")(1)
    val time2 = str2.split(",")(1)
    val timeFormat = new SimpleDateFormat("yyyyMMddHHmmssSSS")
    val t1 = timeFormat.parse(time1).getTime
    val t2 = timeFormat.parse(time2).getTime
    t2 - t1
  }

  def getMessage(str: String): String = {
    val arr = str.split(",")
    val time = arr(1).substring(0, 12)
    val province = arr(2).split("=")(1)
    val kind = arr(3).split("=")(1)
    val purpose = arr(4).split("=")(1)
    val saleCnt = arr(5).split("=")(1)
    val age = arr(6).split("=")(1)
    val message = time + "," + province + "," + kind + "," + purpose + "," + saleCnt + "," + age
    message
  }

  def getYesterday(): String = {
    var dateFormat: SimpleDateFormat = new SimpleDateFormat("yyyy-MM-dd")
    var cal: Calendar = Calendar.getInstance()
    //cal.add(Calendar.DATE, -1)    昨天的设置  ztf
    var yesterday = dateFormat.format(cal.getTime())
    yesterday
  }
}