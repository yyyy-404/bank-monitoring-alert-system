import java.util.Arrays;

public class TestSort {
    public static void main(String[] args) {
        //需求：从小到到排序
        int[] score = {6,9,3,0,1,8};
        for (int i = 1; i < score.length; i++) { //未排序的区域
            int val = score[i];//需要插入的数据
            int j = i-1;
            for (; j >=0 ; --j) {//已经排序的区域
                if (score[j]>val){
                    score[j+1]=score[j];//已经排序的序列里，后移一格，继续找合适的位置
                }else{
                    //位置已经找到了，退出循环
                    break;
                }
            }
            score[j+1]=val;//插入数据
        }
        System.out.println(Arrays.toString(score));
    }
}
