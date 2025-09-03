package com.high.demo3.config;

import com.high.demo3.interceptor.LoginInterceptor;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * 1、编写一个拦截器实现HandlerInterceptor接口
 * 2、拦截器注册到容器中（实现WebMvcConfigurer的addInterceptors）
 * 3、指定拦截规则【如果是拦截所有，静态资源也会被拦截】
 */
//@Configuration //声明这是一个配置类，启动时候会自动加载对应的配置
public class AdminWebConfig implements WebMvcConfigurer {
    @Override //addInterceptors 注册拦截器
    public void addInterceptors(InterceptorRegistry registry) {
        System.out.println("==拦截器注册了==============");
        registry.addInterceptor(new LoginInterceptor())
         .addPathPatterns("/**")  //所有请求都被拦截包括静态资源
         .excludePathPatterns("/"
                 ,"/login","/login.html"
                 ,"/css/**","/fonts/**"
                 ,"/images/**","/js/**"); //放行的请求
    }
}