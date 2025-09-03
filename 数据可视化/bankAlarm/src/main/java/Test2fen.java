public class Test2fen {
    public static void main(String[] args) {
        int value=78;//需要查找的数据

        //二分法查找
        //数据集合
        int[] arr = {1,2,3,4,5,6,7,8,9,10,11,12,15,17,88,99,100};
        int pos = -1;//数据的位置，找不到返回-1

        int low = 0;//查找开始位置
        int high = arr.length - 1;//查找结束位置

//比较次数
        int count=0;
        while (low <= high) {
            count++;
            int mid = (low + high) / 2;
            if (value < arr[mid]) {
                high = mid - 1;
            } else if (value == arr[mid]) {
                //找到了
                pos= mid;
                break;
            } else {
                low = mid + 1;
            }
        }
        System.out.println("find : "+pos);
        System.out.println("比较次数: "+count);
    }
}
