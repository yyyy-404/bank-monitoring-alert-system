package com.high.demo3.controller;

import com.high.demo3.dao.UserMapper;
import com.high.demo3.pojo.User2;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
//@RequestMapping("index")
public class IndexController {
    @Autowired
    UserMapper userMapper;

    @RequestMapping("index")
    public String hello() {
        //跳转到index.html页面
        System.out.println("===========index------------");

        return "index";
    }

    @RequestMapping("/list")
    public String listUsers(Model model){
        List<User2> list = userMapper.selectAll();
        model.addAttribute("users",list);
        return "list_users";
    }
}