DROP TABLE IF EXISTS user_queries;
DROP TABLE IF EXISTS yearly_sales;
DROP TABLE IF EXISTS chart_entries;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS artists;

CREATE TABLE artists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    is_band BOOLEAN DEFAULT FALSE,
    country VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE songs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    artist_id INT NOT NULL,
    release_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE CASCADE
);

CREATE TABLE chart_entries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    chart_name VARCHAR(100) NOT NULL,
    chart_date DATE NOT NULL,
    position INT NOT NULL,
    song_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (song_id) REFERENCES songs(id) ON DELETE CASCADE
);

CREATE TABLE yearly_sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    year YEAR NOT NULL,
    artist_id INT NOT NULL,
    sales_millions DECIMAL(5,2),
    source VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE CASCADE
);

CREATE TABLE user_queries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    birth_date DATE NOT NULL,
    chart_date_used DATE,
    song_id INT,
    yearly_artist_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
