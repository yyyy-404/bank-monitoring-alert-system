package com.high.demo3.service;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class UserServiceTest {

    //测试用例
    @Test
    void deleteUser() {
        UserService userService = new UserService();
        int deleteUser = userService.deleteUser(11);

        //验证结果是否正确，如果是false，代表测试失败
        Assertions.assertEquals(1,deleteUser);
    }

    @Test
    void addUser() {
        UserService userService = new UserService();
        int addUser = userService.addUser();
        Assertions.assertEquals(1,addUser);
    }
}