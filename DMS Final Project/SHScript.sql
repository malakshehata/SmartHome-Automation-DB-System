-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema SmartHome
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema SmartHome
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `SmartHome` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `SmartHome` ;

-- -----------------------------------------------------
-- Table `SmartHome`.`ActionType`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`ActionType` (
  `ActionTypeID` INT NOT NULL AUTO_INCREMENT,
  `ActionName` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`ActionTypeID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Action`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Action` (
  `ActionID` INT NOT NULL AUTO_INCREMENT,
  `ActionTypeID` INT NOT NULL,
  `ActionValue` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`ActionID`),
  INDEX `ActionTypeID_idx` (`ActionTypeID` ASC) VISIBLE,
  CONSTRAINT `fk_Action_ActionType`
    FOREIGN KEY (`ActionTypeID`)
    REFERENCES `SmartHome`.`ActionType` (`ActionTypeID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`ConditionType`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`ConditionType` (
  `ConditionTypeID` INT NOT NULL AUTO_INCREMENT,
  `ConditionTypeName` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`ConditionTypeID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Condition`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Condition` (
  `ConditionID` INT NOT NULL AUTO_INCREMENT,
  `ConditionTypeID` INT NOT NULL,
  `ConditionValue` VARCHAR(45) NULL DEFAULT NULL,
  `ActionID` INT NOT NULL,
  PRIMARY KEY (`ConditionID`),
  INDEX `ActionID_idx` (`ActionID` ASC) VISIBLE,
  INDEX `ConditionTypeID_idx` (`ConditionTypeID` ASC) VISIBLE,
  CONSTRAINT `fk_Condition_Action`
    FOREIGN KEY (`ActionID`)
    REFERENCES `SmartHome`.`Action` (`ActionID`),
  CONSTRAINT `fk_Condition_ConditionType`
    FOREIGN KEY (`ConditionTypeID`)
    REFERENCES `SmartHome`.`ConditionType` (`ConditionTypeID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`DeviceType`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`DeviceType` (
  `DeviceTypeID` INT NOT NULL AUTO_INCREMENT,
  `DeviceName` VARCHAR(45) NOT NULL,
  `DeviceDescription` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`DeviceTypeID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Homeowner`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Homeowner` (
  `HomeownerID` INT NOT NULL AUTO_INCREMENT,
  `EmailAddress` VARCHAR(45) NOT NULL,
  `Street` VARCHAR(255) NOT NULL,
  `PhoneNumber` INT NOT NULL,
  `EntryDate` DATE NOT NULL,
  `FirstName` VARCHAR(45) NOT NULL,
  `LastName` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`HomeownerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Home`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Home` (
  `HomeID` INT NOT NULL,
  `HomeownerID` INT NOT NULL,
  `Street` VARCHAR(255) NOT NULL,
  INDEX `HomeownerID_idx` (`HomeownerID` ASC) VISIBLE,
  PRIMARY KEY (`HomeID`),
  UNIQUE INDEX `HomeID_UNIQUE` (`HomeID` ASC) VISIBLE,
  CONSTRAINT `fk_Home_Homeowner`
    FOREIGN KEY (`HomeownerID`)
    REFERENCES `SmartHome`.`Homeowner` (`HomeownerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Room`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Room` (
  `RoomID` INT NOT NULL AUTO_INCREMENT,
  `RoomName` VARCHAR(45) NOT NULL,
  `HomeID` INT NOT NULL,
  PRIMARY KEY (`RoomID`),
  INDEX `HomeID_idx` (`HomeID` ASC) VISIBLE,
  CONSTRAINT `fk_Room_Home`
    FOREIGN KEY (`HomeID`)
    REFERENCES `SmartHome`.`Home` (`HomeID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Device`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Device` (
  `DeviceID` INT NOT NULL AUTO_INCREMENT,
  `RoomID` INT NOT NULL,
  `DeviceTypeID` INT NOT NULL,
  PRIMARY KEY (`DeviceID`),
  INDEX `DeviceTypeID_idx` (`DeviceTypeID` ASC) VISIBLE,
  INDEX `RoomID_idx` (`RoomID` ASC) VISIBLE,
  CONSTRAINT `fk_Device_DeviceType`
    FOREIGN KEY (`DeviceTypeID`)
    REFERENCES `SmartHome`.`DeviceType` (`DeviceTypeID`),
  CONSTRAINT `fk_Device_Room`
    FOREIGN KEY (`RoomID`)
    REFERENCES `SmartHome`.`Room` (`RoomID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`AutomationRule`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`AutomationRule` (
  `RuleID` INT NOT NULL AUTO_INCREMENT,
  `DeviceID` INT NOT NULL,
  `ConditionID` INT NOT NULL,
  PRIMARY KEY (`RuleID`),
  INDEX `DeviceID_idx` (`DeviceID` ASC) VISIBLE,
  INDEX `ConditionID_idx` (`ConditionID` ASC) VISIBLE,
  CONSTRAINT `fk_AutomationRule_Condition`
    FOREIGN KEY (`ConditionID`)
    REFERENCES `SmartHome`.`Condition` (`ConditionID`),
  CONSTRAINT `fk_AutomationRule_Device`
    FOREIGN KEY (`DeviceID`)
    REFERENCES `SmartHome`.`Device` (`DeviceID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Status`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Status` (
  `StatusID` INT NOT NULL AUTO_INCREMENT,
  `StartDate` DATE NULL DEFAULT NULL,
  `EndDate` DATE NULL DEFAULT NULL,
  `Status` VARCHAR(45) NULL DEFAULT NULL,
  `ServiceDescription` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`StatusID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `SmartHome`.`Maintenance`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `SmartHome`.`Maintenance` (
  `MaintenanceID` INT NOT NULL AUTO_INCREMENT,
  `EntryDate` DATE NULL DEFAULT NULL,
  `DeviceID` INT NOT NULL,
  `Cost` INT NULL DEFAULT NULL,
  `StatusID` INT NOT NULL,
  PRIMARY KEY (`MaintenanceID`),
  INDEX `DeviceID_idx` (`DeviceID` ASC) VISIBLE,
  INDEX `StatusID_idx` (`StatusID` ASC) VISIBLE,
  CONSTRAINT `fk_Maintenance_Device`
    FOREIGN KEY (`DeviceID`)
    REFERENCES `SmartHome`.`Device` (`DeviceID`),
  CONSTRAINT `fk_Maintenance_Status`
    FOREIGN KEY (`StatusID`)
    REFERENCES `SmartHome`.`Status` (`StatusID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
