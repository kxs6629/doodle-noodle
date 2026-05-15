-- hey so heads up this is gonna DELETE ALL TABLES when ran (fine for me now, but saving an 'oh shit' down the line)
DROP TABLE IF EXISTS dood CASCADE;
DROP TABLE IF EXISTS dood_lobby_list CASCADE;
DROP TABLE IF EXISTS lobby CASCADE;
DROP TABLE IF EXISTS rules CASCADE;
DROP TABLE IF EXISTS board CASCADE;
DROP TABLE IF EXISTS doodle CASCADE;


CREATE TABLE dood(
    id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    username VARCHAR(30) NOT NULL,
    email VARCHAR (75) NOT NULL,
    password VARCHAR (255) NOT NULL
);


CREATE TABLE rules(
    -- this one I'm not too sure on yet
    id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY
);

CREATE TABLE lobby(
    id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    title VARCHAR(25) NOT NULL,
    about VARCHAR(40),
    rules_id INT REFERENCES rules,
    dood_id INT REFERENCES dood
);


CREATE TABLE dood_lobby_list(
    dood_id INT REFERENCES dood,
    lobby_id INT REFERENCES lobby
);


CREATE TABLE board(
    id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    title VARCHAR(25),
    about VARCHAR(30),
    lobby_id INT REFERENCES lobby
);

CREATE TABLE doodle(
    id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    title VARCHAR(25),
    board_id INT REFERENCES board,
    dood_id INT REFERENCES dood,
    lobby_id INT REFERENCES lobby
);

ALTER TABLE rules
    ADD lobby_id INT REFERENCES lobby;