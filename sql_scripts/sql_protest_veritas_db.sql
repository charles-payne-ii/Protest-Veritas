CREATE DATABASE IF NOT EXISTS protest_db;

USE protest_db;

DROP TABLE IF EXISTS protests;
DROP TABLE IF EXISTS campaigns;
DROP TABLE IF EXISTS countries;

CREATE TABLE IF NOT EXISTS `countries` (
	`country` VARCHAR(255),
	`region` VARCHAR(255),
	`country_id` BIGINT UNSIGNED NOT NULL UNIQUE,
	PRIMARY KEY(`country_id`)
);


CREATE TABLE IF NOT EXISTS `campaigns` (
	`campaign_id` BIGINT UNSIGNED NOT NULL UNIQUE,
	`protesteridentity` TEXT,
	`protesterdemand1` TEXT,
	`campaign_start_date` DATETIME,
	`campaign_end_date` DATETIME,
	`num_protests` BIGINT UNSIGNED,
	`duration_days` BIGINT UNSIGNED,
	`country_id` BIGINT UNSIGNED,
	PRIMARY KEY(`campaign_id`)
);


CREATE TABLE IF NOT EXISTS `protests` (
	`protest_id` BIGINT UNSIGNED NOT NULL,
	`campaign_id` BIGINT UNSIGNED,
	`country_id` BIGINT UNSIGNED,
	`start_date` DATETIME,
	`end_date` DATETIME,
	`location` TEXT,
	`participants_num` BIGINT UNSIGNED,
	`protestsize` VARCHAR(255),
	`protesterviolence` TINYINT,
	`stateresponse1` VARCHAR(255) NOT NULL,
	`stateviolentresponse` TINYINT,
	`notes` TEXT(65535),
	`sources` TEXT(65535),
	PRIMARY KEY(`protest_id`)
);


ALTER TABLE `protests`
ADD FOREIGN KEY(`campaign_id`) REFERENCES `campaigns`(`campaign_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `protests`
ADD FOREIGN KEY(`country_id`) REFERENCES `countries`(`country_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `campaigns`
ADD FOREIGN KEY(`country_id`) REFERENCES `countries`(`country_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;