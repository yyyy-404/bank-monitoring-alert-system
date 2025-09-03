package com.high.demo3;

public class Main {
    public static void main(String[] args) {
        //需求：数据库中有3亿个同学信息，如何找到名字叫“霍去病” 这个人
        //1、如果数据没有排序，只能是一个一个的进行比较
        String[] names={"霍光","卫青","李广","李干","李世民","秦琼","霍去病"};
        for (int i = 0; i < names.length; i++) {
            if(names[i].equals("霍去病")){
                System.out.println("找到了霍去病，位置是："+i);
            }
        }

    }
}