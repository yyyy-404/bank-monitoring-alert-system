package com.high.demo3.service;

import com.high.demo3.Demo3Application;

import com.high.demo3.dao.UserMapper;
import com.high.demo3.pojo.User2;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;

import java.util.List;

//@RunWith(SpringRunner.class)
@SpringBootTest(classes = Demo3Application.class)
class MybatisApplicationTest {


    @Autowired
    UserMapper userDao;

    @Test
    public void test1(){
        //List<User2> users = userDao.findAll();
        List<User2> users = userDao.selectAll();
        System.out.println(users);
    }

    @Test
    public void test2(){
        //User2 user = userDao.findById(4);
        //System.out.println(user);
    }

    ///============user mapper的测试
    @Test
    public void testMapper1(){
        //User user = new User(null,"杰伦-布朗",28);
        //int ret = userMapper.insert(user);
        //System.out.println("usrmapper 插入用户: " + ret);
    }
}