
Create database hushHush;
use hushHush;

-- recruiters table


-- Recruiters table
CREATE TABLE recruiters (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- Candidates table
CREATE TABLE candidates (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    github_score FLOAT,
    youtube_score FLOAT,
    cluster_id INT,
    token VARCHAR(255),              -- unique login link
    token_expiry DATETIME,           -- expiry time
    status VARCHAR(50),              -- Invited, Submitted, Evaluated
    PRIMARY KEY (id)
) ENGINE=InnoDB;

INSERT INTO recruiters (name, email, password_hash)
VALUES ('HR Manager', 'hr@doodle.com', 'fakehash123');

INSERT INTO candidates (name, email, github_score, youtube_score, cluster_id, token, token_expiry, status)
VALUES ('Alice', 'alice@example.com', 80, 70, 1, 'abc123', '2025-09-05 23:59:59', 'Invited');
