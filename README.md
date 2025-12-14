简介

```
房屋租赁管理系统

基于 SpringBoot + Vue.js 的前后端分离房屋租赁管理平台

项目简介

房屋租赁管理系统是一个现代化的房屋租赁管理平台，采用前后端分离架构开发。系统旨在为房屋租赁公司和个人房东提供高效、便捷的数字化管理解决方案，涵盖房源管理、租客管理、租金管理、报修管理等核心业务功能。

功能特性

用户认证与权限管理
多角色用户登录（管理员、租客）
基于角色的权限控制

房源管理
房源信息增删改查
房源状态管理（已出租/未出租）
房源搜索与筛选

租客管理
租客信息登记与管理
租客与房源绑定
租客状态管理

租金管理
- 租金缴纳状态跟踪
- 租金提醒功能
- 租金统计报表

报修管理
在线报修申请
维修任务分配
维修进度跟踪
维修记录查询

公告管理
系统公告发布
公告有效期管理
公告阅读统计

技术栈

后端技术
框架: Spring Boot 2.0.1
安全: Spring Security + JWT
ORM: MyBatis
数据库: MySQL 8.0
构建工具: Maven

前端技术
框架: Vue.js 2.6
UI组件: Element UI 2.6
路由: Vue Router 3.0
HTTP客户端: Axios
构建工具: Vue CLI

快速开始

环境要求
- JDK 1.8+
- Node.js 14.x+
- MySQL 8.0+
- Maven 3.6+

数据库配置
创建数据库
CREATE DATABASE db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```



1. 导入初始数据

sql

```
source db.sql
```



### 后端启动

1. 配置数据库连接

properties

```
# application.properties
spring.datasource.url=jdbc:mysql://localhost:3306/db?useUnicode=true&characterEncoding=utf8&autoReconnect=true&useSSL=false&serverTimezone=Asia/Shanghai&createDatabaseIfNotExist=true
spring.datasource.username=your_username
spring.datasource.password=your_password
```



### 前端启动

1. 安装依赖

bash

```
cd house-client
npm install --legacy-peer-deps
```



1. 启动开发服务器

bash

```
npm run serve
```



前端应用将在 `http://localhost:8080` 启动

前端应用将在 `http://localhost:9002` 启动

## 📁 项目结构

text

```
house-project/
├── house_zzq/                 # 后端SpringBoot项目
│   ├── src/main/java/
│   │   └── com/house/
│   │       ├── common/        # 通用类
│   │       ├── config/        # 配置类
│   │       ├── controller/    # 控制器
│   │       ├── dao/           # 数据访问层
│   │       ├── service/       # 业务逻辑层
│   │       └── utils/         # 工具类
│   └── src/main/resources/
│       ├── db/migration/      # Flyway迁移脚本
│       └── application.properties
└── house-client/              # 前端Vue项目
    ├── public/                # 静态资源
    ├── src/
    │   ├── components/        # 组件
    │   ├── views/             # 页面
    │   ├── router/            # 路由配置
    │   ├── store/             # 状态管理
    │   └── utils/             # 工具函数
    └── package.json
```



## 👨‍💻 默认账户

### 管理员账户

- 用户名: `admin`
- 密码: `12345678`

### 租客账户（例）

- 用户名: `13192664967`
- 密码: `13192664967`

## 🔧 配置说明

### 关键配置项

properties

```
# 服务端口
server.port=9002

# 数据库配置
spring.datasource.url=jdbc:mysql://localhost:3306/db
spring.datasource.username=root
spring.datasource.password=your_password

# JWT配置
jwt.secret=your_jwt_secret
jwt.expiration=86400000
```



### 前端代理配置

在 `vue.config.js` 中配置后端代理：

javascript

```
module.exports = {
  devServer: {
    proxy: {
      '/api': {
        target: 'http://localhost:9002',
        changeOrigin: true
      }
    }
  }
}
```



## 📊 数据库表结构

主要数据表：

- `user` - 用户表
- `userlist` - 租客信息表
- `houselist` - 房源表
- `paid` - 租金记录表
- `solve` - 报修记录表
- `schedule` - 公告表
- `flyway_schema_history` - 数据库迁移历史表



## 📦 部署

### 后端部署

bash

```
mvn clean package
java -jar target/house_zzq-1.0-SNAPSHOT.war
```



### 前端部署

bash

```
npm run build
# 将 dist 目录部署到 Web 服务器
```



## 开发规范

### 代码规范

- 后端遵循 Java 开发规范
- 前端遵循 ESLint 规范
- 统一的异常处理机制
- 统一的 API 响应格式

## 🐛 常见问题

### Q: 前端启动时报错 "digital envelope routines::unsupported"

A: 使用以下命令启动：

bash

```
set NODE_OPTIONS=--openssl-legacy-provider && npm run serve
```



### Q: 数据库连接失败

A: 检查 MySQL 服务是否启动，数据库配置是否正确

### Q: 跨域问题

A: 确保前端代理配置正确，或后端已配置 CORS

## 📝 更新日志

### v1.0.0 (2025-11-14)

- ✅ 基础房源管理功能
- ✅ 租客信息管理
- ✅ 租金收缴管理
- ✅ 报修管理功能
- ✅ 系统公告管理
- ✅ 用户认证与权限控制

## 📄 许可证

本项目仅用于学习交流，请勿用于商业用途。

## 👥 贡献者

- 黄嘉泰、胡泽、苏耿坚 - 项目开发与维护

## 📞 联系方式

如有问题或建议，请联系开发团队。