package com.campus.campusnotebackend.controller;

import org.springframework.web.bind.annotation.*;

/**
 * 社交互动接口：评论、收藏、关注、分享等
 */
@RestController
@RequestMapping("/api/interact")
public class InteractionController {

    /**
     * 关注/取消关注用户
     */
    @PostMapping("/follow/{targetUserId}")
    public Object toggleFollow(@PathVariable Long targetUserId) {
        // TODO: 实现关注逻辑，若已关注则取消，并更新双方粉丝数/关注数
        return null;
    }

    /**
     * 收藏/取消收藏随笔
     */
    @PostMapping("/collect/{essayId}")
    public Object toggleCollect(@PathVariable Long essayId) {
        // TODO: 实现收藏逻辑
        return null;
    }

    /**
     * 个人账号内：查看我的收藏列表
     */
    @GetMapping("/my/collections")
    public Object getMyCollections() {
        // TODO: 获取当前登录用户的收藏记录连表查询随笔内容
        return null;
    }

    /**
     * 发表评论
     */
    @PostMapping("/comment")
    public Object addComment(@RequestBody Object commentDTO) {
        // TODO: 在指定随笔下添加评论
        return null;
    }

    /**
     * 点赞 (可扩展为表情回应)
     */
    @PostMapping("/like/{essayId}")
    public Object likeEssay(@PathVariable Long essayId, @RequestParam(defaultValue = "like") String emojiType) {
        // TODO: 实现点赞或表情互动，更新获赞数
        return null;
    }

    /**
     * 分享随笔
     * 通常前端处理分享动作，后端只负责记录分享次数或生成专属海报/链接
     */
    @PostMapping("/share/{essayId}")
    public Object recordShare(@PathVariable Long essayId) {
        // TODO: 增加该随笔的分享次数统计
        return null;
    }
}