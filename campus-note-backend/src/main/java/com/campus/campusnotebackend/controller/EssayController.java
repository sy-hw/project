package com.campus.campusnotebackend.controller;

import org.springframework.web.bind.annotation.*;

/**
 * 随笔核心接口：发布、列表、分类等
 */
@RestController
@RequestMapping("/api/essay")
public class EssayController {

    /**
     * 发布随笔
     * 包含字段：内容、话题分类、表情、发布模式(匿名/非匿名)
     * 注：发布时间由后端自动生成当前时间
     */
    @PostMapping("/publish")
    public Object publishEssay(@RequestBody Object essayDTO) {
        // TODO: 保存随笔内容，注意判断是否为匿名发布
        return null;
    }

    /**
     * 保存至草稿箱
     */
    @PostMapping("/draft")
    public Object saveDraft(@RequestBody Object draftDTO) {
        // TODO: 保存内容，但状态标记为"草稿"，不对外展示
        return null;
    }

    /**
     * 获取随笔大厅列表 (支持分页)
     * @param topic 话题分类 (可选，用于按话题筛选)
     * @param sortType 排序方式 (按时间排序：如 "newest", "oldest")
     */
    @GetMapping("/list")
    public Object getEssayList(@RequestParam(required = false) String topic,
                               @RequestParam(defaultValue = "newest") String sortType,
                               @RequestParam(defaultValue = "1") Integer page,
                               @RequestParam(defaultValue = "10") Integer size) {
        // TODO: 根据条件查询数据库并返回分页列表
        return null;
    }

    /**
     * 个人账号内：查看我的随笔 (已发布的)
     */
    @GetMapping("/my/published")
    public Object getMyEssays() {
        // TODO: 查询当前登录用户的非草稿随笔
        return null;
    }

    /**
     * 个人账号内：查看我的草稿箱
     */
    @GetMapping("/my/drafts")
    public Object getMyDrafts() {
        // TODO: 查询当前登录用户的草稿记录
        return null;
    }
}