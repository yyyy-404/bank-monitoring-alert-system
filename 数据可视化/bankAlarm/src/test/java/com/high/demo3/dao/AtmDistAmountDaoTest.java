package com.high.demo3.dao;

import com.high.demo3.Demo3Application;
import com.high.demo3.pojo.AtmDistAmount;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;

import java.util.List;

@RunWith(SpringRunner.class)
@SpringBootTest(classes = Demo3Application.class)
public class AtmDistAmountDaoTest {
    @Autowired
    AtmDistAmountDao atmDistAmountDao;

    @Test
    public void test1(){
        List<AtmDistAmount> atmDistAmounts = atmDistAmountDao.selectAll();

        System.out.println(atmDistAmounts);
    }
}