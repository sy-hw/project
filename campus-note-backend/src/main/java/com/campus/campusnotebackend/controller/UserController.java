package com.campus.campusnotebackend.controller;

import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

/**
 * 用户相关接口：账号管理、个人信息、数据统计等
 */
@RestController
@RequestMapping("/api/user")
public class UserController {

    @PostMapping("/register")
    public Object register(@RequestBody Object userDTO) {
        // TODO: 实现用户注册逻辑
        return null;
    }

    @PostMapping("/login")
    public Object login(@RequestBody Object loginDTO) {
        // TODO: 实现登录逻辑，返回Token
        return null;
    }

    /**
     * 获取用户个人主页信息
     * 包含：用户信息、粉丝数、获赞数、总浏览量、随笔篇数等
     */
    @GetMapping("/info")
    public Object getUserInfo() {
        // TODO: 组员需按要求统计该用户的各项数据并返回
        return null;
    }

    /**
     * 上传/更新用户头像
     */
    @PostMapping("/avatar")
    public Object uploadAvatar(@RequestParam("file") MultipartFile file) {
        // TODO: 处理文件上传（如OSS或本地存储），返回图片URL
        return null;
    }

    /**
     * 更新用户设置（隐私设置、个人简介等）
     */
    @PutMapping("/settings")
    public Object updateSettings(@RequestBody Object settingsDTO) {
        // TODO: 更新用户配置表
        return null;
    }
}