# 三角洲行情助手（Delta Market Assistant）

> 本项目仅提供游戏物品**行情分析、价格提醒、趋势参考**，不提供自动交易服务。

## 1. 当前交付（第一阶段）

本次先完成：

- Spring Boot 3.5 + Java 21 后端基础工程（`delta-market-api`）
- MySQL / Redis / Knife4j / Actuator 基础接入
- 统一返回结构与基础异常处理
- 健康检查接口：`GET /api/health`
- Docker 化部署骨架（`Dockerfile` + `docker-compose.yml`）
- Nginx 反向代理与简单限流
- MySQL 初始化脚本（含 8 张核心表）

## 2. 目录结构

```text
.
├── delta-market-api
│   ├── Dockerfile
│   ├── pom.xml
│   └── src/main
├── deploy
│   ├── mysql
│   │   ├── conf.d/my.cnf
│   │   └── init/001_init_schema.sql
│   ├── nginx/conf.d/delta-api.conf
│   └── redis/redis.conf
├── docker-compose.yml
└── .env.example
```

## 3. 启动步骤

### 3.1 准备环境变量

```bash
cp .env.example .env
```

按需修改 `.env` 中数据库、Redis、第三方 API token 等参数。

### 3.2 一键启动

```bash
docker-compose up -d --build
```

### 3.3 关键服务

- API: `http://localhost:18080`
- Nginx: `http://localhost`
- MySQL: `localhost:13306`
- Redis: `localhost:16379`

## 4. 健康检查与文档

- 应用健康检查：`GET /api/health`
- Actuator 健康检查：`GET /actuator/health`
- OpenAPI 文档：`/swagger-ui.html`
- Knife4j 文档：`/doc.html`

## 5. 开发约束与边界

- 第三方行情 API **只能后端调用**
- 小程序前端不得暴露第三方 token
- 不实现任何自动买卖、模拟点击、账号托管、代操作能力
- 所有行情返回将逐步补齐 `lastUpdateTime`

## 6. 下一阶段计划

1. 第三方行情 API Client（物品列表、价格）
2. 定时同步任务（价格、K线、子弹机会）
3. 缓存策略（随机 TTL、旧值回退、分布式锁）
4. 首页、子弹机会、物品详情、K线接口
5. 收藏与提醒接口
