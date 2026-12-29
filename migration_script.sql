-- ----------------------------------------------------------------------------
-- MySQL Workbench Migration
-- Migrated Schemata: universite_prod
-- Source Schemata: universite_dev
-- Created: Tue Dec 29 14:05:00 2026
-- Workbench Version: 8.0.47
-- ----------------------------------------------------------------------------

SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------------------------------------------------------
-- Schema universite_prod
-- ----------------------------------------------------------------------------
DROP SCHEMA IF EXISTS `universite_prod` ;
CREATE SCHEMA IF NOT EXISTS `universite_prod` ;

-- ----------------------------------------------------------------------------
-- Table universite_prod.cours
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `universite_prod`.`cours` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `titre` VARCHAR(100) NOT NULL,
  `code` VARCHAR(10) NOT NULL,
  `credits` INT NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `code` (`code` ASC) VISIBLE,
  INDEX `idx_cours_code` (`code` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table universite_prod.enseignement
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `universite_prod`.`enseignement` (
  `cours_id` INT NOT NULL,
  `professeur_id` INT NOT NULL,
  `annee` INT NULL DEFAULT NULL,
  PRIMARY KEY (`cours_id`, `professeur_id`),
  INDEX `professeur_id` (`professeur_id` ASC) VISIBLE,
  CONSTRAINT `enseignement_ibfk_1`
    FOREIGN KEY (`cours_id`)
    REFERENCES `universite_prod`.`cours` (`id`),
  CONSTRAINT `enseignement_ibfk_2`
    FOREIGN KEY (`professeur_id`)
    REFERENCES `universite_prod`.`professeur` (`id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table universite_prod.etudiant
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `universite_prod`.`etudiant` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nom` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `email` (`email` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table universite_prod.examen
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `universite_prod`.`examen` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `cours_id` INT NULL DEFAULT NULL,
  `date_examen` DATE NULL DEFAULT NULL,
  `salle` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `cours_id` (`cours_id` ASC) VISIBLE,
  CONSTRAINT `examen_ibfk_1`
    FOREIGN KEY (`cours_id`)
    REFERENCES `universite_prod`.`cours` (`id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table universite_prod.inscription
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `universite_prod`.`inscription` (
  `etudiant_id` INT NOT NULL,
  `cours_id` INT NOT NULL,
  `note` DECIMAL(3,1) NULL DEFAULT NULL,
  PRIMARY KEY (`etudiant_id`, `cours_id`),
  INDEX `idx_inscription_etudiant` (`etudiant_id` ASC) VISIBLE,
  INDEX `idx_inscription_cours` (`cours_id` ASC) VISIBLE,
  CONSTRAINT `inscription_ibfk_1`
    FOREIGN KEY (`etudiant_id`)
    REFERENCES `universite_prod`.`etudiant` (`id`),
  CONSTRAINT `inscription_ibfk_2`
    FOREIGN KEY (`cours_id`)
    REFERENCES `universite_prod`.`cours` (`id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table universite_prod.professeur
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `universite_prod`.`professeur` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nom` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `departement` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `email` (`email` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- View universite_prod.vue_etudiant_cours
-- ----------------------------------------------------------------------------
USE `universite_prod`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_etudiant_cours` AS select `e`.`id` AS `id`,`e`.`nom` AS `nom`,`e`.`email` AS `email`,count(`i`.`cours_id`) AS `nombre_cours` from (`etudiant` `e` left join `inscription` `i` on((`e`.`id` = `i`.`etudiant_id`))) group by `e`.`id`,`e`.`nom`,`e`.`email`;

-- ----------------------------------------------------------------------------
-- View universite_prod.vue_notes_moyennes
-- ----------------------------------------------------------------------------
USE `universite_prod`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vue_notes_moyennes` AS select `e`.`nom` AS `nom`,avg(`i`.`note`) AS `moyenne` from (`etudiant` `e` join `inscription` `i` on((`e`.`id` = `i`.`etudiant_id`))) group by `e`.`nom`;
SET FOREIGN_KEY_CHECKS = 1;
