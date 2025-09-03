## 开启flume



```shell
bin/flume-ng agent --conf conf/ --name a1 --conf-file conf/file-flume-offline.conf -Dflume.root.logger=INFO,console

bin/flume-ng agent --conf conf/ --name a1 --conf-file job/file-flume-offline.conf -Dflume.root.logger=INFO,console
```

或者：

```shell
bin/flume-ng agent -c conf/ -n a1 -f conf/file-flume-offline.conf -Dflume.root.logger=INFO,console
```



参数说明：

- --conf/-c：表示配置文件存储在conf/目录
- --name/-n：表示给agent起名为a1
- --conf-file/-f：flume本次启动读取的配置文件是在job文件夹下的flume-telnet.conf文件。	
- -Dflume.root.logger=INFO,console ：-D表示flume运行时动态修改flume.root.logger参数属性值，并将控制台日志打印级别设置为INFO级别。日志级别包括:log、info、warn、error。

**在hdfs查看结果：示例**

```
[hadoop@hadoop01 log]$ hdfs dfs -ls /flume/bank
Found 1 items
drwxr-xr-x   - hadoop supergroup          0 2024-05-25 23:30 /flume/bank/2024-05-25

[hadoop@hadoop01 log]$ hdfs dfs -ls /flume/bank/2024-05-25
Found 1 items
-rw-r--r--   1 hadoop supergroup       9084 2024-05-25 23:30 /flume/bank/2024-05-25/log_file_23.1716651001204.log.tmp
```

