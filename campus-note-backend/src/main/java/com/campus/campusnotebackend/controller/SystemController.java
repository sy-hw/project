package com.campus.campusnotebackend.controller;

import org.springframework.web.bind.annotation.*;

/**
 * 系统级功能接口
 */
@RestController
@RequestMapping("/api/system")
public class SystemController {

    /**
     * 举报功能
     * @param targetId 被举报的随笔ID或用户ID
     * @param reason 举报原因
     */
    @PostMapping("/report")
    public Object submitReport(@RequestParam Long targetId, @RequestParam String reason) {
        // TODO: 将举报信息写入数据库，供管理员后台审核
        return null;
    }
}