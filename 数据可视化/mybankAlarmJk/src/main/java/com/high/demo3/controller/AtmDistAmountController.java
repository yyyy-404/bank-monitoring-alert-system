package com.high.demo3.controller;


import com.high.demo3.service.AtmDistAmountService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class AtmDistAmountController {
    @Autowired
    AtmDistAmountService atmDistAmountService;
    //获取数据
}
