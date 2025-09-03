package com.high.demo3.dao;

import com.high.demo3.pojo.User2;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
//public interface UserMapper {
public interface UserMapper  extends tk.mybatis.mapper.common.Mapper<User2>{
 //   public List<User2> findAll();
}