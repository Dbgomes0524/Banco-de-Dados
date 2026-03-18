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
-- Table `mydb`.`Pessoa`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Pessoa` (
  `idPessoa` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `cpf` BIGINT NOT NULL,
  `data_nascimento` DATE NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `telefone` BIGINT NOT NULL,
  `senha` VARCHAR(8) NOT NULL,
  `cep` VARCHAR(45) NOT NULL,
  `N_Residencia` CHAR(10) NOT NULL,
  `Complemento_Endereço` VARCHAR(150) NOT NULL,
  PRIMARY KEY (`idPessoa`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Pedido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Pedido` (
  `idPedido` INT NOT NULL AUTO_INCREMENT,
  `idPessoa` INT NOT NULL,
  `data_pedido` DATE NOT NULL,
  `status_pedido` CHAR(1) NOT NULL,
  `forma_pagamento` CHAR(5) NOT NULL,
  PRIMARY KEY (`idPedido`),
  INDEX `fk_Pedido_Pessoa1_idx` (`idPessoa` ASC),
  CONSTRAINT `fk_Pedido_Pessoa1`
    FOREIGN KEY (`idPessoa`)
    REFERENCES `mydb`.`Pessoa` (`idPessoa`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Secao`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Secao` (
  `idSecao` INT NOT NULL AUTO_INCREMENT,
  `nome_secao` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idSecao`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`produto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`produto` (
  `idproduto` INT NOT NULL AUTO_INCREMENT,
  `idSecao` INT NOT NULL,
  `Descricao_Produto` VARCHAR(25) NOT NULL,
  `CaracteristicaProduto` VARCHAR(200) NOT NULL,
  `Unidade` CHAR(5) NOT NULL,
  `ValorUnitario` DECIMAL(10,2) UNSIGNED NOT NULL,
  `caminho_imagem` VARCHAR(200) NOT NULL,
  PRIMARY KEY (`idproduto`),
  INDEX `fk_produto_Secao1_idx` (`idSecao` ASC),
  CONSTRAINT `fk_produto_Secao1`
    FOREIGN KEY (`idSecao`)
    REFERENCES `mydb`.`Secao` (`idSecao`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`PedidoProduto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`PedidoProduto` (
  `idPessoa` INT NOT NULL,
  `idPedido` INT NOT NULL,
  `quantidade` INT NOT NULL,
  `ValorUnitario` DECIMAL(10,2) NOT NULL,
  `produto_idproduto` INT NOT NULL,
  INDEX `fk_Pedido_Produto_Pessoa1_idx` (`idPessoa` ASC) ,
  INDEX `fk_Pedido_Produto_Pedido1_idx` (`idPedido` ASC) ,
  INDEX `fk_PedidoProduto_produto1_idx` (`produto_idproduto` ASC),
  CONSTRAINT `fk_Pedido_Produto_Pessoa1`
    FOREIGN KEY (`idPessoa`)
    REFERENCES `mydb`.`Pessoa` (`idPessoa`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Pedido_Produto_Pedido1`
    FOREIGN KEY (`idPedido`)
    REFERENCES `mydb`.`Pedido` (`idPedido`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_PedidoProduto_produto1`
    FOREIGN KEY (`produto_idproduto`)
    REFERENCES `mydb`.`produto` (`idproduto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;