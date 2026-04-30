CREATE DATABASE IF NOT EXISTS analytics_legacy; 
USE analytics_legacy;

DROP TABLE IF EXISTS pv;

DROP TABLE IF EXISTS u;
CREATE TABLE u(
    id INT AUTO_INCREMENT,
    name VARCHAR(128) NOT NULL,
    PRIMARY KEY(id)
) ENGINE = InnoDB;

DROP TABLE IF EXISTS p;
CREATE TABLE p(
    id INT AUTO_INCREMENT,
    url VARCHAR(512) NOT NULL,
    PRIMARY KEY(id),
    UNIQUE KEY uniq_url(url)
) ENGINE = InnoDB;

DROP TABLE IF EXISTS d;
CREATE TABLE d (
    id INT AUTO_INCREMENT,
    name VARCHAR(16),
    PRIMARY KEY(id),
     UNIQUE KEY uniq_name(name)
) ENGINE = InnoDB;

DROP TABLE IF EXISTS pv;
CREATE TABLE pv(
    id INT AUTO_INCREMENT,
    user_id INT NOT NULL,
    page_id INT NOT NULL,
    device_id INT NOT NULL,
    
    country CHAR(2) NOT NULL,
    created_at DATETIME NOT NULL,
    duration_ms INT NOT NULL,
    
    PRIMARY KEY(id),

    INDEX idx_analytics (created_at, country, page_id, user_id),
    
    INDEX idx_user_id(user_id),
    INDEX idx_page_id(page_id),
    INDEX idx_device_id(device_id),
    
    FOREIGN KEY (user_id) REFERENCES u(id),
    FOREIGN KEY (page_id) REFERENCES p(id),
    FOREIGN KEY (device_id) REFERENCES d(id)
) ENGINE = InnoDB;