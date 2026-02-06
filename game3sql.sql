-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema game
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `game` ;

-- -----------------------------------------------------
-- Schema game
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `game` DEFAULT CHARACTER SET utf8mb4 ;
USE `game` ;

-- -----------------------------------------------------
-- Table `game`.`account`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`account` ;

CREATE TABLE IF NOT EXISTS `game`.`account` (
  `account_id` INT(11) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `bdate` DATETIME NOT NULL,
  `country` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`account_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`stats`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`stats` ;

CREATE TABLE IF NOT EXISTS `game`.`stats` (
  `stats_id` INT(11) NOT NULL,
  `character_id` INT(11) NULL DEFAULT NULL,
  `strength` INT(11) NULL DEFAULT NULL,
  `agility` INT(11) NULL DEFAULT NULL,
  `intelligence` INT(11) NULL DEFAULT NULL,
  `health` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`stats_id`),
  CONSTRAINT `stats_ibfk_1`
    FOREIGN KEY (`character_id`)
    REFERENCES `game`.`characters` (`character_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`locations`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`locations` ;

CREATE TABLE IF NOT EXISTS `game`.`locations` (
  `location_id` INT(11) NOT NULL,
  `location_name` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  PRIMARY KEY (`location_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`enemies`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`enemies` ;

CREATE TABLE IF NOT EXISTS `game`.`enemies` (
  `enemy_id` INT(11) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `level` INT(11) NOT NULL,
  `health` INT(11) NOT NULL,
  `damage` INT(11) NOT NULL,
  `locations_location_id` INT(11) NOT NULL,
  PRIMARY KEY (`enemy_id`),
  CONSTRAINT `fk_enemies_locations1`
    FOREIGN KEY (`locations_location_id`)
    REFERENCES `game`.`locations` (`location_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`enemies_fight_characters`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`enemies_fight_characters` ;

CREATE TABLE IF NOT EXISTS `game`.`enemies_fight_characters` (
  `enemies_enemy_id` INT(11) NOT NULL,
  `characters_character_id` INT(11) NOT NULL,
  PRIMARY KEY (`enemies_enemy_id`, `characters_character_id`),
  CONSTRAINT `fk_enemies_has_characters_characters1`
    FOREIGN KEY (`characters_character_id`)
    REFERENCES `game`.`characters` (`character_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_enemies_has_characters_enemies1`
    FOREIGN KEY (`enemies_enemy_id`)
    REFERENCES `game`.`enemies` (`enemy_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`equipments`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`equipments` ;

CREATE TABLE IF NOT EXISTS `game`.`equipments` (
  `eq_id` INT(11) NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  `description` VARCHAR(45) NULL,
  `stats_stats_id` INT(11) NOT NULL,
  `crafted` TINYINT NULL,
  `accquired` TINYINT NULL,
  `req` VARCHAR(45) NULL,
  `enemies_fight_characters_enemies_enemy_id` INT(11) NULL,
  `enemies_fight_characters_characters_character_id` INT(11) NULL,
  PRIMARY KEY (`eq_id`),
  CONSTRAINT `fk_equipments_stats1`
    FOREIGN KEY (`stats_stats_id`)
    REFERENCES `game`.`stats` (`stats_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_equipments_enemies_fight_characters1`
    FOREIGN KEY (`enemies_fight_characters_enemies_enemy_id` , `enemies_fight_characters_characters_character_id`)
    REFERENCES `game`.`enemies_fight_characters` (`enemies_enemy_id` , `characters_character_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`blacksmither`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`blacksmither` ;

CREATE TABLE IF NOT EXISTS `game`.`blacksmither` (
  `item_id` INT(11) NULL,
  `time` INT(11) NULL,
  `equipments_eq_id` INT(11) NOT NULL,
  `name` VARCHAR(45) NULL,
  PRIMARY KEY (`item_id`),
  CONSTRAINT `fk_blacksmither_equipments1`
    FOREIGN KEY (`equipments_eq_id`)
    REFERENCES `game`.`equipments` (`eq_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `game`.`characters`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`characters` ;

CREATE TABLE IF NOT EXISTS `game`.`characters` (
  `character_id` INT(11) NOT NULL,
  `account_id` INT(11) NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  `class` VARCHAR(50) NOT NULL,
  `race` VARCHAR(50) NOT NULL,
  `gender` VARCHAR(10) NOT NULL,
  `level` INT(11) NOT NULL,
  `exp` INT(11) NOT NULL,
  `blacksmithing_id` INT(11) NULL,
  PRIMARY KEY (`character_id`),
  CONSTRAINT `characters_ibfk_1`
    FOREIGN KEY (`account_id`)
    REFERENCES `game`.`account` (`account_id`),
  CONSTRAINT `fk_characters_blacksmithing1`
    FOREIGN KEY (`blacksmithing_id`)
    REFERENCES `game`.`blacksmither` (`item_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`quests`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`quests` ;

CREATE TABLE IF NOT EXISTS `game`.`quests` (
  `quest_id` INT(11) NOT NULL,
  `quest_name` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  `exp_reward` INT NOT NULL,
  `coins_reward` INT NULL,
  PRIMARY KEY (`quest_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`inventory`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`inventory` ;

CREATE TABLE IF NOT EXISTS `game`.`inventory` (
  `inventory_id` INT(11) NOT NULL,
  `character_id` INT(11) NOT NULL,
  `capicity` INT(11) NOT NULL DEFAULT 15,
  `coins` INT(11) NULL DEFAULT 0,
  PRIMARY KEY (`inventory_id`),
  CONSTRAINT `inventory_ibfk_1`
    FOREIGN KEY (`character_id`)
    REFERENCES `game`.`characters` (`character_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`characters_has_quests`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`characters_has_quests` ;

CREATE TABLE IF NOT EXISTS `game`.`characters_has_quests` (
  `characters_character_id` INT(11) NOT NULL,
  `quests_quest_id` INT(11) NOT NULL,
  `inventory_inventory_id` INT(11) NULL,
  PRIMARY KEY (`characters_character_id`, `quests_quest_id`),
  CONSTRAINT `fk_characters_has_quests_characters1`
    FOREIGN KEY (`characters_character_id`)
    REFERENCES `game`.`characters` (`character_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_characters_has_quests_quests1`
    FOREIGN KEY (`quests_quest_id`)
    REFERENCES `game`.`quests` (`quest_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_characters_has_quests_inventory1`
    FOREIGN KEY (`inventory_inventory_id`)
    REFERENCES `game`.`inventory` (`inventory_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`market`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`market` ;

CREATE TABLE IF NOT EXISTS `game`.`market` (
  `market_id` INT(11) NOT NULL,
  `name` VARCHAR(45) NULL,
  `price` INT(11) NULL DEFAULT NULL,
  `quantity` INT(11) NULL DEFAULT NULL,
  `characters_character_id` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`market_id`),
  CONSTRAINT `fk_market_characters1`
    FOREIGN KEY (`characters_character_id`)
    REFERENCES `game`.`characters` (`character_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`materials`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`materials` ;

CREATE TABLE IF NOT EXISTS `game`.`materials` (
  `item_id` INT(11) NOT NULL,
  `item_name` VARCHAR(255) NOT NULL,
  `price` INT(11) NULL DEFAULT NULL,
  `type` VARCHAR(50) NOT NULL,
  `description` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`item_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`materials_at_location`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`materials_at_location` ;

CREATE TABLE IF NOT EXISTS `game`.`materials_at_location` (
  `locations_location_id` INT(11) NOT NULL,
  `materials_item_id` INT(11) NOT NULL,
  PRIMARY KEY (`locations_location_id`, `materials_item_id`),
  CONSTRAINT `fk_locations_has_materials_locations1`
    FOREIGN KEY (`locations_location_id`)
    REFERENCES `game`.`locations` (`location_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_locations_has_materials_materials1`
    FOREIGN KEY (`materials_item_id`)
    REFERENCES `game`.`materials` (`item_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`materials_make_equipments`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`materials_make_equipments` ;

CREATE TABLE IF NOT EXISTS `game`.`materials_make_equipments` (
  `materials_item_id` INT(11) NOT NULL,
  `equipments_eq_id` INT(11) NOT NULL,
  `blacksmithing_id` INT(11) NULL,
  PRIMARY KEY (`materials_item_id`, `equipments_eq_id`),
  CONSTRAINT `fk_materials_has_equipments_equipments1`
    FOREIGN KEY (`equipments_eq_id`)
    REFERENCES `game`.`equipments` (`eq_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_materials_has_equipments_materials1`
    FOREIGN KEY (`materials_item_id`)
    REFERENCES `game`.`materials` (`item_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_materials_make_equipments_blacksmithing1`
    FOREIGN KEY (`blacksmithing_id`)
    REFERENCES `game`.`blacksmither` (`item_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`npcs`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`npcs` ;

CREATE TABLE IF NOT EXISTS `game`.`npcs` (
  `npc_id` INT(11) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `type` VARCHAR(50) NULL DEFAULT NULL,
  `location_id` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`npc_id`),
  CONSTRAINT `npcs_ibfk_1`
    FOREIGN KEY (`location_id`)
    REFERENCES `game`.`locations` (`location_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`skills`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`skills` ;

CREATE TABLE IF NOT EXISTS `game`.`skills` (
  `skill_id` INT(11) NOT NULL,
  `skill_name` VARCHAR(50) NULL DEFAULT NULL,
  `description` VARCHAR(50) NULL DEFAULT NULL,
  `req_lvl` INT(3) NULL DEFAULT NULL,
  PRIMARY KEY (`skill_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`characters_has_skills`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`characters_has_skills` ;

CREATE TABLE IF NOT EXISTS `game`.`characters_has_skills` (
  `characters_character_id` INT(11) NULL,
  `skills_skill_id` INT(11) NULL,
  PRIMARY KEY (`characters_character_id`, `skills_skill_id`),
  CONSTRAINT `fk_characters_has_skills_characters1`
    FOREIGN KEY (`characters_character_id`)
    REFERENCES `game`.`characters` (`character_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_characters_has_skills_skills1`
    FOREIGN KEY (`skills_skill_id`)
    REFERENCES `game`.`skills` (`skill_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`equipments_has_inventory`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`equipments_has_inventory` ;

CREATE TABLE IF NOT EXISTS `game`.`equipments_has_inventory` (
  `equipments_eq_id` INT(11) NOT NULL,
  `inventory_inventory_id` INT(11) NOT NULL,
  `quantity` INT(11) NULL,
  PRIMARY KEY (`equipments_eq_id`, `inventory_inventory_id`),
  CONSTRAINT `fk_equipments_has_inventory_equipments1`
    FOREIGN KEY (`equipments_eq_id`)
    REFERENCES `game`.`equipments` (`eq_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_equipments_has_inventory_inventory1`
    FOREIGN KEY (`inventory_inventory_id`)
    REFERENCES `game`.`inventory` (`inventory_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `game`.`materials_has_inventory`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `game`.`materials_has_inventory` ;

CREATE TABLE IF NOT EXISTS `game`.`materials_has_inventory` (
  `materials_item_id` INT(11) NOT NULL,
  `inventory_inventory_id` INT(11) NOT NULL,
  `market_market_id` INT(11) NULL,
  `quantity` INT(11) NULL,
  PRIMARY KEY (`materials_item_id`, `inventory_inventory_id`),
  CONSTRAINT `fk_materials_has_inventory_materials1`
    FOREIGN KEY (`materials_item_id`)
    REFERENCES `game`.`materials` (`item_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_materials_has_inventory_inventory1`
    FOREIGN KEY (`inventory_inventory_id`)
    REFERENCES `game`.`inventory` (`inventory_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_materials_has_inventory_market1`
    FOREIGN KEY (`market_market_id`)
    REFERENCES `game`.`market` (`market_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Data for table `game`.`account`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`account` (`account_id`, `name`, `bdate`, `country`) VALUES (10, 'Abdel Rahman Abdel Mohsen', '2001/10/6', 'Egypt');
INSERT INTO `game`.`account` (`account_id`, `name`, `bdate`, `country`) VALUES (20, 'Abdel Rahman Nour', '2002/7/3', 'Egypt');
INSERT INTO `game`.`account` (`account_id`, `name`, `bdate`, `country`) VALUES (30, 'Hossam Eldeen Ahmed', '2005/3/6', 'USA');
INSERT INTO `game`.`account` (`account_id`, `name`, `bdate`, `country`) VALUES (40, 'Omar Khaled', '2004/5/27', 'UK');
INSERT INTO `game`.`account` (`account_id`, `name`, `bdate`, `country`) VALUES (50, 'Youssef Saeid', '2000/4/28', 'Palestine');

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`stats`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`stats` (`stats_id`, `character_id`, `strength`, `agility`, `intelligence`, `health`) VALUES (1, 15, 89, 85, 78, 100);
INSERT INTO `game`.`stats` (`stats_id`, `character_id`, `strength`, `agility`, `intelligence`, `health`) VALUES (2, 25, 75, 99, 76, 120);
INSERT INTO `game`.`stats` (`stats_id`, `character_id`, `strength`, `agility`, `intelligence`, `health`) VALUES (3, 35, 85, 84, 68, 100);
INSERT INTO `game`.`stats` (`stats_id`, `character_id`, `strength`, `agility`, `intelligence`, `health`) VALUES (4, 45, 96, 68, 62, 100);
INSERT INTO `game`.`stats` (`stats_id`, `character_id`, `strength`, `agility`, `intelligence`, `health`) VALUES (5, 55, 95, 70, 73, 100);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`locations`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`locations` (`location_id`, `location_name`, `description`) VALUES (01511, 'Challenge Arena', 'Get a weapon so ypu don\'t sie');
INSERT INTO `game`.`locations` (`location_id`, `location_name`, `description`) VALUES (01522, 'Death Loop', 'Don\'t die in the death loop');
INSERT INTO `game`.`locations` (`location_id`, `location_name`, `description`) VALUES (01533, 'Toxic Land', 'Stay away from toxic gas');
INSERT INTO `game`.`locations` (`location_id`, `location_name`, `description`) VALUES (01544, 'Infinity Dark', 'Acticate niggt vision  mode ');
INSERT INTO `game`.`locations` (`location_id`, `location_name`, `description`) VALUES (01555, 'Secret Monster', 'Watch out monster attack');

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`enemies`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`enemies` (`enemy_id`, `name`, `level`, `health`, `damage`, `locations_location_id`) VALUES (501, 'Delver', 1, 70, 50, 01511);
INSERT INTO `game`.`enemies` (`enemy_id`, `name`, `level`, `health`, `damage`, `locations_location_id`) VALUES (502, 'Dagher', 2, 75, 40, 01522);
INSERT INTO `game`.`enemies` (`enemy_id`, `name`, `level`, `health`, `damage`, `locations_location_id`) VALUES (503, 'Folver', 3, 80, 30, 01533);
INSERT INTO `game`.`enemies` (`enemy_id`, `name`, `level`, `health`, `damage`, `locations_location_id`) VALUES (504, 'Sevenen', 4, 85, 20, 01544);
INSERT INTO `game`.`enemies` (`enemy_id`, `name`, `level`, `health`, `damage`, `locations_location_id`) VALUES (505, 'Marvin', 5, 90, 10, 01555);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`enemies_fight_characters`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`enemies_fight_characters` (`enemies_enemy_id`, `characters_character_id`) VALUES (501, 15);
INSERT INTO `game`.`enemies_fight_characters` (`enemies_enemy_id`, `characters_character_id`) VALUES (502, 25);
INSERT INTO `game`.`enemies_fight_characters` (`enemies_enemy_id`, `characters_character_id`) VALUES (503, 35);
INSERT INTO `game`.`enemies_fight_characters` (`enemies_enemy_id`, `characters_character_id`) VALUES (504, 45);
INSERT INTO `game`.`enemies_fight_characters` (`enemies_enemy_id`, `characters_character_id`) VALUES (505, 55);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`equipments`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`equipments` (`eq_id`, `name`, `description`, `stats_stats_id`, `crafted`, `accquired`, `req`, `enemies_fight_characters_enemies_enemy_id`, `enemies_fight_characters_characters_character_id`) VALUES (2011, 'Protection Shield', 'NULL', 101, 0, 1, 'level up ', 0, 501);
INSERT INTO `game`.`equipments` (`eq_id`, `name`, `description`, `stats_stats_id`, `crafted`, `accquired`, `req`, `enemies_fight_characters_enemies_enemy_id`, `enemies_fight_characters_characters_character_id`) VALUES (2022, 'Energy Bomb', 'NULL', 102, 0, 1, 'level up ', 0, 502);
INSERT INTO `game`.`equipments` (`eq_id`, `name`, `description`, `stats_stats_id`, `crafted`, `accquired`, `req`, `enemies_fight_characters_enemies_enemy_id`, `enemies_fight_characters_characters_character_id`) VALUES (2033, 'Magnifying Stun Gun', 'NULL', 103, 1, 0, ' 3 iron and 3 poweder', 1, 503);
INSERT INTO `game`.`equipments` (`eq_id`, `name`, `description`, `stats_stats_id`, `crafted`, `accquired`, `req`, `enemies_fight_characters_enemies_enemy_id`, `enemies_fight_characters_characters_character_id`) VALUES (2044, 'Automatic Uzi', 'NULL', 104, 0, 1, 'level up ', 0, 504);
INSERT INTO `game`.`equipments` (`eq_id`, `name`, `description`, `stats_stats_id`, `crafted`, `accquired`, `req`, `enemies_fight_characters_enemies_enemy_id`, `enemies_fight_characters_characters_character_id`) VALUES (2055, 'Advanced_Kar', 'NULL', 105, 1, 0, '3sliver and 4 powder ', 1, 505);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`blacksmither`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`blacksmither` (`item_id`, `time`, `equipments_eq_id`, `name`) VALUES (1, 31, 2033, 'omar');
INSERT INTO `game`.`blacksmither` (`item_id`, `time`, `equipments_eq_id`, `name`) VALUES (2, 14, 2055, 'khaled');

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`characters`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`characters` (`character_id`, `account_id`, `name`, `class`, `race`, `gender`, `level`, `exp`, `blacksmithing_id`) VALUES (15, 10, 'vector', 'warrior', 'orc', 'male', 1, 200, 2);
INSERT INTO `game`.`characters` (`character_id`, `account_id`, `name`, `class`, `race`, `gender`, `level`, `exp`, `blacksmithing_id`) VALUES (25, 20, 'carlo', 'archer', 'human', 'male', 5, 2000, 1);
INSERT INTO `game`.`characters` (`character_id`, `account_id`, `name`, `class`, `race`, `gender`, `level`, `exp`, `blacksmithing_id`) VALUES (35, 30, 'amelia', 'mage', 'elf', 'female', 23, 30000, 1);
INSERT INTO `game`.`characters` (`character_id`, `account_id`, `name`, `class`, `race`, `gender`, `level`, `exp`, `blacksmithing_id`) VALUES (45, 40, 'laith', 'mage', 'human', 'male', 100, 439999, 2);
INSERT INTO `game`.`characters` (`character_id`, `account_id`, `name`, `class`, `race`, `gender`, `level`, `exp`, `blacksmithing_id`) VALUES (55, 50, 'larenzo', 'mage', 'vampire', 'male', 55, 68788, 2);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`quests`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`quests` (`quest_id`, `quest_name`, `description`, `exp_reward`, `coins_reward`) VALUES (1115, 'Remove Enemies', 'Kill before you are killed', 3000, 2000);
INSERT INTO `game`.`quests` (`quest_id`, `quest_name`, `description`, `exp_reward`, `coins_reward`) VALUES (1125, 'Triple Shoot', 'Don\'t Stop Shooting to Survive', 4000, 3000);
INSERT INTO `game`.`quests` (`quest_id`, `quest_name`, `description`, `exp_reward`, `coins_reward`) VALUES (1135, 'non-Vision Gun', 'In order to kill enemies in dark vision, you must feel their  monement', 5000, 2500);
INSERT INTO `game`.`quests` (`quest_id`, `quest_name`, `description`, `exp_reward`, `coins_reward`) VALUES (1145, 'shoot of head', 'Focus on the head Hit', 6000, 3500);
INSERT INTO `game`.`quests` (`quest_id`, `quest_name`, `description`, `exp_reward`, `coins_reward`) VALUES (1155, 'Death Warning', 'The alarm rings at the time of the monster\'s exit', 7000, 4500);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`inventory`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`inventory` (`inventory_id`, `character_id`, `capicity`, `coins`) VALUES (101, 15, 100, 21000);
INSERT INTO `game`.`inventory` (`inventory_id`, `character_id`, `capicity`, `coins`) VALUES (102, 25, 90, 15000);
INSERT INTO `game`.`inventory` (`inventory_id`, `character_id`, `capicity`, `coins`) VALUES (103, 35, 100, 44000);
INSERT INTO `game`.`inventory` (`inventory_id`, `character_id`, `capicity`, `coins`) VALUES (104, 45, 100, 5000);
INSERT INTO `game`.`inventory` (`inventory_id`, `character_id`, `capicity`, `coins`) VALUES (105, 55, 100, 12500);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`characters_has_quests`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`characters_has_quests` (`characters_character_id`, `quests_quest_id`, `inventory_inventory_id`) VALUES (15, 1115, 101);
INSERT INTO `game`.`characters_has_quests` (`characters_character_id`, `quests_quest_id`, `inventory_inventory_id`) VALUES (25, 1125, 102);
INSERT INTO `game`.`characters_has_quests` (`characters_character_id`, `quests_quest_id`, `inventory_inventory_id`) VALUES (35, 1135, 103);
INSERT INTO `game`.`characters_has_quests` (`characters_character_id`, `quests_quest_id`, `inventory_inventory_id`) VALUES (45, 1145, 104);
INSERT INTO `game`.`characters_has_quests` (`characters_character_id`, `quests_quest_id`, `inventory_inventory_id`) VALUES (55, 1155, 105);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`market`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`market` (`market_id`, `name`, `price`, `quantity`, `characters_character_id`) VALUES (1111, 'shop one', 500, 20, 15);
INSERT INTO `game`.`market` (`market_id`, `name`, `price`, `quantity`, `characters_character_id`) VALUES (1112, 'shop two', 800, 80, 25);
INSERT INTO `game`.`market` (`market_id`, `name`, `price`, `quantity`, `characters_character_id`) VALUES (1113, 'shop three', 750, 30, 35);
INSERT INTO `game`.`market` (`market_id`, `name`, `price`, `quantity`, `characters_character_id`) VALUES (1114, 'shop four', 1500, 50, 45);
INSERT INTO `game`.`market` (`market_id`, `name`, `price`, `quantity`, `characters_character_id`) VALUES (1115, 'shop five', 1800, 46, 55);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`materials`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`materials` (`item_id`, `item_name`, `price`, `type`, `description`) VALUES (111, 'iron', 250, 'Metallic', 'for crafted ');
INSERT INTO `game`.`materials` (`item_id`, `item_name`, `price`, `type`, `description`) VALUES (112, 'sliver', 360, 'Metallic', 'for crafted ');
INSERT INTO `game`.`materials` (`item_id`, `item_name`, `price`, `type`, `description`) VALUES (113, 'cu', 270, 'Metallic', 'for crafted');
INSERT INTO `game`.`materials` (`item_id`, `item_name`, `price`, `type`, `description`) VALUES (114, 'powder', 500, 'Chemical', 'for crafred ');
INSERT INTO `game`.`materials` (`item_id`, `item_name`, `price`, `type`, `description`) VALUES (115, 'pb', 200, 'Chemical', 'for crafted');

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`materials_at_location`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`materials_at_location` (`locations_location_id`, `materials_item_id`) VALUES (01511, 111);
INSERT INTO `game`.`materials_at_location` (`locations_location_id`, `materials_item_id`) VALUES (01512, 112);
INSERT INTO `game`.`materials_at_location` (`locations_location_id`, `materials_item_id`) VALUES (01513, 113);
INSERT INTO `game`.`materials_at_location` (`locations_location_id`, `materials_item_id`) VALUES (01514, 114);
INSERT INTO `game`.`materials_at_location` (`locations_location_id`, `materials_item_id`) VALUES (01515, 115);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`materials_make_equipments`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`materials_make_equipments` (`materials_item_id`, `equipments_eq_id`, `blacksmithing_id`) VALUES (111, 2011, 1);
INSERT INTO `game`.`materials_make_equipments` (`materials_item_id`, `equipments_eq_id`, `blacksmithing_id`) VALUES (122, 2022, 2);
INSERT INTO `game`.`materials_make_equipments` (`materials_item_id`, `equipments_eq_id`, `blacksmithing_id`) VALUES (133, 2033, 1);
INSERT INTO `game`.`materials_make_equipments` (`materials_item_id`, `equipments_eq_id`, `blacksmithing_id`) VALUES (144, 2044, 2);
INSERT INTO `game`.`materials_make_equipments` (`materials_item_id`, `equipments_eq_id`, `blacksmithing_id`) VALUES (155, 2055, 1);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`npcs`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`npcs` (`npc_id`, `name`, `type`, `location_id`) VALUES (1511, 'axezon', 'Dancer', 01511);
INSERT INTO `game`.`npcs` (`npc_id`, `name`, `type`, `location_id`) VALUES (1522, 'john', 'Palmer', 01522);
INSERT INTO `game`.`npcs` (`npc_id`, `name`, `type`, `location_id`) VALUES (1533, 'Frank', 'Beggar', 01533);
INSERT INTO `game`.`npcs` (`npc_id`, `name`, `type`, `location_id`) VALUES (1544, 'Xingo', 'Clown', 01544);
INSERT INTO `game`.`npcs` (`npc_id`, `name`, `type`, `location_id`) VALUES (1555, 'Monica', 'Wood Cutter', 01555);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`skills`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`skills` (`skill_id`, `skill_name`, `description`, `req_lvl`) VALUES (1011, 'Breakthrough', 'Enemy power penetraton', 01);
INSERT INTO `game`.`skills` (`skill_id`, `skill_name`, `description`, `req_lvl`) VALUES (1012, 'Smashing', 'Destory enemies to survive', 02);
INSERT INTO `game`.`skills` (`skill_id`, `skill_name`, `description`, `req_lvl`) VALUES (1013, 'Respond', 'Firewall to counter the thteat of the enemy', 03);
INSERT INTO `game`.`skills` (`skill_id`, `skill_name`, `description`, `req_lvl`) VALUES (1014, 'Deadly Bombing', 'Detonate enemies at zero hour', 04);
INSERT INTO `game`.`skills` (`skill_id`, `skill_name`, `description`, `req_lvl`) VALUES (1015, 'Toxic_Defense', 'Defend the enemy with toxic  attacks', 05);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`characters_has_skills`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`characters_has_skills` (`characters_character_id`, `skills_skill_id`) VALUES (15, 1011);
INSERT INTO `game`.`characters_has_skills` (`characters_character_id`, `skills_skill_id`) VALUES (25, 1012);
INSERT INTO `game`.`characters_has_skills` (`characters_character_id`, `skills_skill_id`) VALUES (35, 1013);
INSERT INTO `game`.`characters_has_skills` (`characters_character_id`, `skills_skill_id`) VALUES (45, 1014);
INSERT INTO `game`.`characters_has_skills` (`characters_character_id`, `skills_skill_id`) VALUES (55, 1015);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`equipments_has_inventory`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`equipments_has_inventory` (`equipments_eq_id`, `inventory_inventory_id`, `quantity`) VALUES (2011, 101, 80);
INSERT INTO `game`.`equipments_has_inventory` (`equipments_eq_id`, `inventory_inventory_id`, `quantity`) VALUES (2022, 102, 50);
INSERT INTO `game`.`equipments_has_inventory` (`equipments_eq_id`, `inventory_inventory_id`, `quantity`) VALUES (2033, 103, 80);
INSERT INTO `game`.`equipments_has_inventory` (`equipments_eq_id`, `inventory_inventory_id`, `quantity`) VALUES (2044, 104, 40);
INSERT INTO `game`.`equipments_has_inventory` (`equipments_eq_id`, `inventory_inventory_id`, `quantity`) VALUES (2055, 105, 60);

COMMIT;


-- -----------------------------------------------------
-- Data for table `game`.`materials_has_inventory`
-- -----------------------------------------------------
START TRANSACTION;
USE `game`;
INSERT INTO `game`.`materials_has_inventory` (`materials_item_id`, `inventory_inventory_id`, `market_market_id`, `quantity`) VALUES (111, 101, 1112, 5);
INSERT INTO `game`.`materials_has_inventory` (`materials_item_id`, `inventory_inventory_id`, `market_market_id`, `quantity`) VALUES (112, 102, 1113, 7);
INSERT INTO `game`.`materials_has_inventory` (`materials_item_id`, `inventory_inventory_id`, `market_market_id`, `quantity`) VALUES (113, 103, 1111, 3);
INSERT INTO `game`.`materials_has_inventory` (`materials_item_id`, `inventory_inventory_id`, `market_market_id`, `quantity`) VALUES (114, 104, 1114, 7);
INSERT INTO `game`.`materials_has_inventory` (`materials_item_id`, `inventory_inventory_id`, `market_market_id`, `quantity`) VALUES (115, 105, 1115, 8);

COMMIT;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
