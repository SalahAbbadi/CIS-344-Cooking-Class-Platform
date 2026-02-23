-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`user` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `email` VARCHAR(255) NOT NULL,
  `created_at` DATETIME NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`instructor_profile`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`instructor_profile` (
  `user_id` INT NOT NULL,
  `bio` VARCHAR(500) NOT NULL,
  `created_at` DATETIME NOT NULL,
  PRIMARY KEY (`user_id`),
  CONSTRAINT `fk_instructor_user`
    FOREIGN KEY (`user_id`)
    REFERENCES `mydb`.`user` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`student_profile`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`student_profile` (
  `user_id` INT NOT NULL,
  `full_name` VARCHAR(255) NOT NULL,
  `birthdate` DATE NULL,
  `created_at` DATETIME NOT NULL,
  PRIMARY KEY (`user_id`),
  CONSTRAINT `fk_student_user`
    FOREIGN KEY (`user_id`)
    REFERENCES `mydb`.`user` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`cooking_class`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`cooking_class` (
  `class_id` INT NOT NULL AUTO_INCREMENT,
  `instructor_user_id` INT NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `cuisine_type` VARCHAR(100) NULL,
  `skill_level` VARCHAR(100) NULL,
  `price` DECIMAL(10,2) NOT NULL,
  `created_at` DATETIME NOT NULL,
  PRIMARY KEY (`class_id`),
  INDEX `fk_class_instructor_idx` (`instructor_user_id` ASC) VISIBLE,
  CONSTRAINT `fk_class_instructor`
    FOREIGN KEY (`instructor_user_id`)
    REFERENCES `mydb`.`instructor_profile` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`class_session`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`class_session` (
  `session_id` INT NOT NULL AUTO_INCREMENT,
  `class_id` INT NOT NULL,
  `start_datetime` DATETIME NOT NULL,
  `end_datetime` DATETIME NULL,
  `delivery_mode` VARCHAR(20) NOT NULL,
  `location_or_link` VARCHAR(255) NULL,
  `capacity` INT NOT NULL,
  `created_at` DATETIME NOT NULL,
  PRIMARY KEY (`session_id`),
  INDEX `fk_session_class_idx` (`class_id` ASC) VISIBLE,
  CONSTRAINT `fk_session_class`
    FOREIGN KEY (`class_id`)
    REFERENCES `mydb`.`cooking_class` (`class_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`enrollment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`enrollment` (
  `enrollment_id` INT NOT NULL AUTO_INCREMENT,
  `student_user_id` INT NOT NULL,
  `session_id` INT NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  `enrolled_at` DATETIME NOT NULL,
  PRIMARY KEY (`enrollment_id`),
  INDEX `fk_enroll_student_idx` (`student_user_id` ASC) VISIBLE,
  INDEX `fk_enroll_session_idx` (`session_id` ASC) VISIBLE,
  CONSTRAINT `fk_enroll_student`
    FOREIGN KEY (`student_user_id`)
    REFERENCES `mydb`.`student_profile` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_enroll_session`
    FOREIGN KEY (`session_id`)
    REFERENCES `mydb`.`class_session` (`session_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`payment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`payment` (
  `payment_id` INT NOT NULL AUTO_INCREMENT,
  `enrollment_id` INT NOT NULL,
  `amount` DECIMAL(10,2) NOT NULL,
  `method` VARCHAR(30) NULL,
  `status` VARCHAR(20) NOT NULL,
  `paid_at` DATETIME NOT NULL,
  `txn_reference` VARCHAR(100) NULL,
  PRIMARY KEY (`payment_id`),
  INDEX `fk_payment_enroll_idx` (`enrollment_id` ASC) VISIBLE,
  CONSTRAINT `fk_payment_enroll`
    FOREIGN KEY (`enrollment_id`)
    REFERENCES `mydb`.`enrollment` (`enrollment_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
