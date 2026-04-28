CREATE TABLE IF NOT EXISTS delta_item (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    oid BIGINT NOT NULL COMMENT '第三方物品OID',
    old_id BIGINT NULL COMMENT '旧版ID',
    name VARCHAR(128) NOT NULL COMMENT '物品名称',
    pic VARCHAR(512) NULL COMMENT '原始图片',
    oss_pic VARCHAR(512) NULL COMMENT '转存图片',
    primary_class VARCHAR(64) NULL COMMENT '一级分类',
    second_class VARCHAR(64) NULL COMMENT '二级分类',
    grade INT NULL COMMENT '等级',
    width INT NULL COMMENT '占格宽度',
    length INT NULL COMMENT '占格长度',
    is_bullet TINYINT DEFAULT 0 COMMENT '是否子弹',
    raw_json JSON NULL COMMENT '原始数据',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_oid (oid),
    KEY idx_name (name),
    KEY idx_class (primary_class, second_class),
    KEY idx_bullet (is_bullet)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_market_price (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    oid BIGINT NOT NULL,
    price DECIMAL(12, 2) NOT NULL COMMENT '当前价格',
    price_start DECIMAL(12, 2) NULL COMMENT '起始价格',
    today_change DECIMAL(10, 4) NULL COMMENT '今日涨跌',
    day_3_price DECIMAL(12, 2) NULL,
    day_3_change DECIMAL(10, 4) NULL,
    day_7_price DECIMAL(12, 2) NULL,
    day_7_change DECIMAL(10, 4) NULL,
    day_30_price DECIMAL(12, 2) NULL,
    day_30_change DECIMAL(10, 4) NULL,
    shop_sell_type VARCHAR(64) NULL,
    shop_sell_level INT NULL,
    quick_sell_price DECIMAL(12, 2) NULL,
    sync_time DATETIME NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_oid (oid),
    KEY idx_price (price),
    KEY idx_today_change (today_change),
    KEY idx_sync_time (sync_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_bullet_opportunity (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    oid BIGINT NOT NULL,
    name VARCHAR(128) NOT NULL,
    buy_source VARCHAR(64) NULL COMMENT '买入来源',
    buy_price DECIMAL(12, 2) NOT NULL,
    estimated_sell_price DECIMAL(12, 2) NOT NULL,
    listing_fee DECIMAL(12, 2) DEFAULT 0,
    tax_fee DECIMAL(12, 2) DEFAULT 0,
    net_profit DECIMAL(12, 2) NOT NULL,
    group_profit DECIMAL(12, 2) NOT NULL,
    roi DECIMAL(10, 4) NOT NULL,
    confidence INT DEFAULT 0 COMMENT '置信度 0-100',
    liquidity_score INT DEFAULT 0 COMMENT '流动性 0-5',
    risk_level VARCHAR(32) DEFAULT 'MEDIUM',
    trend VARCHAR(32) DEFAULT 'STABLE',
    recommendation VARCHAR(255) NULL,
    calculated_at DATETIME NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_oid (oid),
    KEY idx_roi (roi),
    KEY idx_profit (net_profit),
    KEY idx_confidence (confidence),
    KEY idx_calculated_at (calculated_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_item_kline (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    oid BIGINT NOT NULL,
    range_type VARCHAR(16) NOT NULL COMMENT '1d / 7d / 30d',
    interval_type VARCHAR(16) NOT NULL COMMENT '5m / 1h / 1d',
    ts DATETIME NOT NULL COMMENT '时间点',
    open_price DECIMAL(12,2) NOT NULL,
    close_price DECIMAL(12,2) NOT NULL,
    high_price DECIMAL(12,2) NOT NULL,
    low_price DECIMAL(12,2) NOT NULL,
    volume INT DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    KEY idx_oid_ts (oid, ts),
    KEY idx_range_interval (range_type, interval_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_user_favorite (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    oid BIGINT NOT NULL,
    item_type VARCHAR(32) DEFAULT 'ITEM',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_user_oid (user_id, oid),
    KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_price_alert (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    oid BIGINT NOT NULL,
    alert_type VARCHAR(32) NOT NULL COMMENT 'BUY_PRICE/SELL_PRICE/ROI/STOCK',
    target_buy_price DECIMAL(12, 2) NULL,
    target_sell_price DECIMAL(12, 2) NULL,
    target_roi DECIMAL(10, 4) NULL,
    enabled TINYINT DEFAULT 1,
    last_trigger_time DATETIME NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_user_id (user_id),
    KEY idx_oid (oid),
    KEY idx_enabled (enabled)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_sync_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    sync_type VARCHAR(64) NOT NULL,
    status VARCHAR(32) NOT NULL,
    message VARCHAR(512) NULL,
    started_at DATETIME NOT NULL,
    finished_at DATETIME NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    KEY idx_sync_type (sync_type),
    KEY idx_status (status),
    KEY idx_started_at (started_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS delta_user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    open_id VARCHAR(128) NOT NULL,
    nick_name VARCHAR(64) NULL,
    avatar VARCHAR(512) NULL,
    status TINYINT DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_open_id (open_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
