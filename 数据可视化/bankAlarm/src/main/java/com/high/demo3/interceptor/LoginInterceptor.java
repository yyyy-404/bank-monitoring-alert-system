package com.high.demo3.interceptor;

import lombok.extern.slf4j.Slf4j;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@Slf4j //自动生成一个日志对象
public class LoginInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        //1、判断用户是否存在，如果用户存在，继续执行； 不出在，转发到longin页面
        Object loginUser = request.getSession().getAttribute("loginUser");
        if(loginUser != null){
            log.info("=============用户已经登录========");
            return true;//继续执行正常流程
        }
        log.info("=============用户没有登录，请先登录========");
        //请求转发大login页面.
        request.getRequestDispatcher("/login.html").forward(request,response);
        //response.sendRedirect("/login.html");

        return false;
    }

    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) throws Exception {
        log.info("============postHandle====被访问了！");
    }

    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) throws Exception {
        log.info("============afterCompletion====被访问了！");
    }
}
