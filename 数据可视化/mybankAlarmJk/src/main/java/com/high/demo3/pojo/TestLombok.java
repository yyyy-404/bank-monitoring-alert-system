package com.high.demo3.pojo;

public class TestLombok {
    public static void main(String[] args) {
        Student student = new Student();
        student.setName("泽林斯基");

        System.out.println(student);
        Student studen2t = new Student("李连杰","2000","新加坡",67,"男性");
        System.out.println(studen2t);
    }
}
