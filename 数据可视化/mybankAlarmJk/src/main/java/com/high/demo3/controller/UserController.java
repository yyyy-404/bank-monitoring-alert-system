package com.high.demo3.controller;

import com.high.demo3.pojo.User;
import org.springframework.web.bind.annotation.*;

import javax.servlet.ServletRequest;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

/**
 * 测试传参的方式：
 * 1、如果方法参数名和请求参数名称一致，会将请求的参数值赋值给方法的参数。
 * 2、如果请求参数和方法参数名不同，可以使用注解@RequestParam 绑定
 * 3、@PathVariable -- 获取路径参数，配合rest风格项目类型 获取参数。
 * 4、使用传统request 来获取参数
 * 5、如果参数很多，使用对象方式获取参数。框架会自动将参数根据对象的属性名，进行注入
 */
@RestController
@RequestMapping("/user")
public class UserController {
    //根据id获取用户信息
    @RequestMapping("/getUser")
    public User getUserById(int userId){
        //todo: 实际操作:调用UserDao实现获取user信息
        User user = new User(userId,"特朗普",
                "123321","纽约州");

        return user;
    }

    //如果请求参数和方法参数名不同，可以使用注解@RequestParam 绑定
    //查询用户
    @RequestMapping("/findByName")
    public List<User> findByName(@RequestParam("name") String username){
        //todo: userDao 根据name进行模糊查询,返回结果
        List users = new ArrayList();
        users.add(new User(1,username, "123321","纽约州"));
        users.add(new User(2,"马克龙", "333","法国巴黎"));
        users.add(new User(3,"泽林斯基", "22222","乌克兰吉普"));
        users.add(new User(4,"普京", "1111","俄罗斯"));

        return  users;
    }

    //使用@PathVariable获取参数 -- 获取路径参数，配合rest风格项目类型 获取参数。
    @RequestMapping("/getUser2/{userid}")
    public User getUserById2(@PathVariable("userid") int uid){
        //todo: 实际操作:调用UserDao实现获取user信息
        User user = new User(uid,"特朗普",
                "123321","纽约州");

        return user;
    }

    //使用传统request 来获取参数  --这种方式不建议
    //对于java web对象： request 、 response 、session ,只需要在方法上面增加即可获取到
    @RequestMapping("/getuser3")
    public User getUserById3(HttpServletRequest request, HttpSession session){
        String userId = request.getParameter("userId");
        User user = new User(Integer.parseInt(userId),"霍去病",
                "123321","大唐长安");

        return user;
    }

    //使用对象的方式 获取参数 ： 当参数的个数较多的时候使用这种方式
    //@RequestHeader("host" 获取请求头信息
    @RequestMapping("/regUser")
    public User regUser(User user, @RequestHeader("host") String reqHost,
                        @CookieValue("JSESSIONID") String sessionId){
        //todo: 调用userDao，插入数据到数据库中.
        user.setUserId(9999999);
        System.out.println(user);
        System.out.println("请求的host:" + reqHost);
        System.out.println("请求的sessionId:" + sessionId);
        return user;
    }


}
