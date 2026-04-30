-- 创建数据库（如果不存在则创建），指定字符集为 utf8mb4（必须用这个，否则存不了 Emoji 表情！）
CREATE DATABASE IF NOT EXISTS `campus_note_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `campus_note_db`;

-- ==============================================
-- 1. 用户表 (User)
-- ==============================================
CREATE TABLE `sys_user` (
                            `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                            `username` varchar(50) NOT NULL COMMENT '用户名/昵称',
                            `password` varchar(100) NOT NULL COMMENT '密码(加密)',
                            `avatar` varchar(255) DEFAULT NULL COMMENT '头像URL',
                            `bio` varchar(255) DEFAULT NULL COMMENT '个人简介/用户信息',
                            `fans_count` int(11) DEFAULT '0' COMMENT '粉丝数',
                            `like_count` int(11) DEFAULT '0' COMMENT '获赞数',
                            `view_count` int(11) DEFAULT '0' COMMENT '总浏览量',
                            `essay_count` int(11) DEFAULT '0' COMMENT '随笔篇数',
                            `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
                            `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                            PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户基础信息表';

-- ==============================================
-- 2. 随笔表 (Essay)
-- ==============================================
CREATE TABLE `campus_essay` (
                                `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '随笔主键ID',
                                `user_id` bigint(20) NOT NULL COMMENT '发布者用户ID',
                                `content` text NOT NULL COMMENT '随笔内容 (支持Emoji)',
                                `topic` varchar(50) DEFAULT NULL COMMENT '话题分类标签',
                                `is_anonymous` tinyint(1) DEFAULT '0' COMMENT '发布模式: 0-非匿名, 1-匿名',
                                `status` tinyint(1) DEFAULT '1' COMMENT '状态: 0-草稿箱, 1-已发布',
                                `view_count` int(11) DEFAULT '0' COMMENT '浏览量',
                                `share_count` int(11) DEFAULT '0' COMMENT '分享次数',
                                `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
                                `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='随笔主表';

-- ==============================================
-- 3. 评论表 (Comment)
-- ==============================================
CREATE TABLE `essay_comment` (
                                 `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '评论主键ID',
                                 `essay_id` bigint(20) NOT NULL COMMENT '关联的随笔ID',
                                 `user_id` bigint(20) NOT NULL COMMENT '评论者用户ID',
                                 `content` varchar(500) NOT NULL COMMENT '评论内容',
                                 `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
                                 PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='随笔评论表';

-- ==============================================
-- 4. 互动关系表 (Interaction) - 包含点赞、收藏、表情
-- ==============================================
CREATE TABLE `user_interaction` (
                                    `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                    `user_id` bigint(20) NOT NULL COMMENT '发起互动的用户ID',
                                    `essay_id` bigint(20) NOT NULL COMMENT '被互动的随笔ID',
                                    `interact_type` tinyint(4) NOT NULL COMMENT '互动类型: 1-点赞/表情, 2-收藏',
                                    `emoji_code` varchar(20) DEFAULT NULL COMMENT '具体表情代码(仅interact_type=1时有效)',
                                    `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '互动时间',
                                    PRIMARY KEY (`id`),
                                    UNIQUE KEY `uk_user_essay_type` (`user_id`,`essay_id`,`interact_type`) COMMENT '防止重复点赞或收藏'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='点赞与收藏互动记录表';

-- ==============================================
-- 5. 关注关系表 (Follow)
-- ==============================================
CREATE TABLE `user_follow` (
                               `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                               `follower_id` bigint(20) NOT NULL COMMENT '粉丝ID (关注别人的人)',
                               `following_id` bigint(20) NOT NULL COMMENT '被关注者ID (博主)',
                               `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '关注时间',
                               PRIMARY KEY (`id`),
                               UNIQUE KEY `uk_follow` (`follower_id`,`following_id`) COMMENT '防止重复关注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户关注关系表';

-- ==============================================
-- 6. 举报记录表 (Report)
-- ==============================================
CREATE TABLE `sys_report` (
                              `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                              `reporter_id` bigint(20) NOT NULL COMMENT '举报人ID',
                              `target_essay_id` bigint(20) NOT NULL COMMENT '被举报的随笔ID',
                              `reason` varchar(255) NOT NULL COMMENT '举报原因',
                              `status` tinyint(1) DEFAULT '0' COMMENT '处理状态: 0-未处理, 1-已处理',
                              `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
                              PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='举报信息表';