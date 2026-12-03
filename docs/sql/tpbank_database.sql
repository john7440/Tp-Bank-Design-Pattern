-- Initialisation du schéma sans suppression ni données de démonstration.
-- Ce script est réexécutable et ne modifie pas les tables déjà présentes.
-- Les changements sur un schéma existant nécessitent une migration distincte.
CREATE DATABASE IF NOT EXISTS tpbank CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE tpbank;

-- =========================
-- table: clients
-- ========================
CREATE TABLE IF NOT EXISTS clients (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ===================
-- table: accounts
-- ===================
CREATE TABLE IF NOT EXISTS accounts (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    type VARCHAR(20) NOT NULL,
    client_id BIGINT NOT NULL,
    overdraft_limit DECIMAL(15, 2) DEFAULT NULL,
    interest_rate DECIMAL(5, 2) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_account_client (client_id),
    CONSTRAINT fk_account_client FOREIGN KEY (client_id)
        REFERENCES clients(id) ON DELETE CASCADE,
    CONSTRAINT chk_account_type CHECK (type IN ('CURRENT', 'SAVINGS')),
    CONSTRAINT chk_balance CHECK (balance >= 0 OR type = 'CURRENT')
) ENGINE=InnoDB;

-- ======================
-- table: operations
-- ======================
CREATE TABLE IF NOT EXISTS operations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(20) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    operation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    account_id BIGINT NOT NULL,
    INDEX idx_operation_account (account_id),
    INDEX idx_operation_date (operation_date),
    CONSTRAINT fk_operation_account FOREIGN KEY (account_id)
        REFERENCES accounts(id) ON DELETE CASCADE,
    CONSTRAINT chk_operation_type CHECK (type IN ('DEPOSIT', 'WITHDRAWAL')),
    CONSTRAINT chk_amount CHECK (amount > 0)
) ENGINE=InnoDB;
