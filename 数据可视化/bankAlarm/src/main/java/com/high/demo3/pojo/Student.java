package com.high.demo3.pojo;

import lombok.*;
import lombok.extern.log4j.Log4j;
import lombok.extern.slf4j.Slf4j;

import javax.swing.*;
//lombok插件
/**
 * 作用：简化 get、set、toString、构造器的编写
 *  步骤：1）安装插件 2) 增加lonbok的依赖
 *  实现的原理：在编译代码时候，自动生成对应的方法
 *  如何使用：使用对应的注解即可。
 */

/*
@AllArgsConstructor //增加一个全部参数的构造器
@NoArgsConstructor //无参构造器
@Getter //所有属性会增加get放啊
@Setter //所有属性会增加set放啊
@ToString
@EqualsAndHashCode //增加hash方法和equals方法
*/
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Student {
    private String name;
    private String code;
    private String address;
    private Integer age;
    private String gender;

}
