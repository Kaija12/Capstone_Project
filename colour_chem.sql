-- Create database
CREATE DATABASE colour_chem_db;
USE colour_chem_db;

-- USER TABLE
CREATE TABLE User (
    userID INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- CLIENT TABLE
CREATE TABLE Client (
    clientID INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    userID INT,
    FOREIGN KEY (userID) REFERENCES User(userID)
        ON DELETE SET NULL
);

-- HAIR PROFILES TABLE

CREATE TABLE HairProfiles (
    profileID INT AUTO_INCREMENT PRIMARY KEY,
    clientID INT NOT NULL,
    natural_colour VARCHAR(50),
    current_colour VARCHAR(50),
    texture VARCHAR(50),
    porosity VARCHAR(50),
    chem_history TEXT,
    FOREIGN KEY (clientID) REFERENCES Client(clientID)
        ON DELETE CASCADE
);


-- DYE SESSION TABLE
CREATE TABLE DyeSession (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    profileID INT NOT NULL,
    session_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    desired_shade VARCHAR(50),
    developer_vol INT,
    input_hair_pic_url TEXT,
    FOREIGN KEY (profileID) REFERENCES HairProfiles(profileID)
        ON DELETE CASCADE
);


-- FORMULA ARCHIVE TABLE
CREATE TABLE FormulaArchive (
    formulaID INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT,
    formula_name VARCHAR(100),
    dye_brand VARCHAR(100),
    developer_vol INT,
    process_time INT,
    saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES DyeSession(session_id)
        ON DELETE CASCADE
);

-- STRAND PREDICTIONS TABLE

CREATE TABLE StrandPredictions (
    predictionID INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT,
    predicted_colour VARCHAR(50),
    damage_risk VARCHAR(50),
    damage_score DECIMAL(5,2),
    process_time INT,
    success_rate DECIMAL(5,2),
    test_date DATE,
    output_hair_pic_url TEXT,
    FOREIGN KEY (session_id) REFERENCES DyeSession(session_id)
        ON DELETE CASCADE
);