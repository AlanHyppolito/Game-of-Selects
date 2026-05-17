CREATE DATABASE Naruto;

USE Naruto;

CREATE TABLE vila(
    id_vila INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255)
);

CREATE TABLE genero (
    id_genero INT PRIMARY KEY AUTO_INCREMENT,
    genero VARCHAR(45)
);

CREATE TABLE personagem(
    id_personagem INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255),
    idade INT,
    fkgenero INT,
    fkvila INT,
    FOREIGN KEY (fkgenero) REFERENCES genero(id_genero),
    FOREIGN KEY (fkvila) REFERENCES vila(id_vila)
);

CREATE TABLE elemento(
    id_elemento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255)
);

CREATE TABLE jutsu(
    id_jutsu INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255),
    fkelemento INT,
    FOREIGN KEY (fkelemento) REFERENCES elemento(id_elemento)
);

CREATE TABLE personagem_jutsu(
    fkpersonagem INT,
    fkjutsu INT,
    PRIMARY KEY (fkpersonagem, fkjutsu),
    FOREIGN KEY (fkpersonagem) REFERENCES personagem(id_personagem),
    FOREIGN KEY (fkjutsu) REFERENCES jutsu(id_jutsu)
);

CREATE TABLE doujutsu (
    id_doujutsu INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255)
);

CREATE TABLE personagem_doujutsu (
    fkpersonagem INT,
    fkdoujutsu INT,
    PRIMARY KEY(fkpersonagem, fkdoujutsu),
    FOREIGN KEY (fkpersonagem) REFERENCES personagem(id_personagem),
    FOREIGN KEY (fkdoujutsu) REFERENCES doujutsu(id_doujutsu)
);

CREATE TABLE bijuu(
    id_bijuu INT PRIMARY KEY AUTO_INCREMENT,
    qtd_caudas INT,
    nome VARCHAR(255)
);

CREATE TABLE jinchuuriki (
    id_jinchuuriki INT PRIMARY KEY AUTO_INCREMENT,
    fkpersonagem INT,
    fkbijuu INT,
    FOREIGN KEY (fkpersonagem) REFERENCES personagem(id_personagem),
    FOREIGN KEY (fkbijuu) REFERENCES bijuu(id_bijuu)
);

INSERT INTO vila (nome)
VALUES
("Folha"),
("Areia"),
("Névoa"),
("Nuvem"),
("Pedra"),
("Chuva"),
("Som"),
("Cachoeira"),
("Grama"),
("Neve"),
("Redemoinho"),
("Pedra Oculta"),
("Mar");

INSERT INTO genero (genero)
VALUES
("Homem"),
("Mulher");

INSERT INTO doujutsu (nome)
VALUES
("Sharingan"),
("Byakugan"),
("Rinnegan"),
("Mangekyō Sharingan"),
("Mangekyō Sharingan Eterno"),
("Rinne Sharingan");

INSERT INTO doujutsu (nome)
VALUES
("Sharingan"),
("Byakugan"),
("Rinnegan"),
("Mangekyō Sharingan"),
("Mangekyō Sharingan Eterno"),
("Rinne Sharingan");

INSERT INTO elemento (nome)
VALUES
("Fogo"),
("Água"),
("Terra"),
("Vento"),
("Raio");

INSERT INTO bijuu (qtd_caudas, nome)
VALUES
(1, 'Shukaku'),
(2, 'Matatabi'),
(3, 'Isobu'),
(4, 'Son Goku'),
(5, 'Kokuo'),
(6, 'Saiken'),
(7, 'Chomei'),
(8, 'Gyuki'),
(9, 'Kurama');

INSERT INTO personagem (nome, idade, fkgenero, fkvila)
VALUES
('Naruto Uzumaki', 17, 1, 1),
('Sasuke Uchiha', 17, 1, 1),
('Sakura Haruno', 17, 2, 1),
('Kakashi Hatake', 31, 1, 1),
('Hinata Hyuga', 17, 2, 1),
('Gaara', 17, 1, 2),
('Zabuza Momochi', 26, 1, 3),
('Killer Bee', 36, 1, 4),
('Temari', 18, 2, 2),
('Itachi Uchiha', 21, 1, 1),
('Madara Uchiha', 90, 1, 1),
('Obito Uchiha', 31, 1, 7),
('Nagato', 35, 1, 6),
('Konan', 35, 2, 6),
('Rock Lee', 17, 1, 1),
('Neji Hyuga', 18, 1, 1),
('Deidara', 19, 1, 5),
('Tobirama Senju', 45, 1, 1),
('Hashirama Senju', 45, 1, 1),
('Minato Namikaze', 24, 1, 1),
('Shikamaru Nara', 17, 1, 1),
('Ino Yamanaka', 17, 2, 1),
('Choji Akimichi', 17, 1, 1),
('Kisame Hoshigaki', 29, 1, 3),
('Haku', 15, 1, 3),
('Tsunade', 54, 2, 1),
('Jiraiya', 54, 1, 1),
('Orochimaru', 54, 1, 7),
('Sai', 17, 1, 1),
('Asuma Sarutobi', 31, 1, 1),
('Kurenai Yuhi', 30, 2, 1),
('Iruka Umino', 27, 1, 1),
('Ebisu', 28, 1, 1),
('Anko Mitarashi', 24, 2, 1),
('Kabuto Yakushi', 20, 1, 7),
('Suigetsu Hozuki', 19, 1, 3),
('Karin Uzumaki', 18, 2, 7),
('Sasori', 35, 1, 2),
('Chiyo', 73, 2, 2),
('Zetsu', 100, 1, 6),
('Yagura', 30, 1, 3),
('Roshi', 40, 1, 5),
('Yugito Nii', 29, 2, 4),
('Han', 41, 1, 5),
('Utakata', 26, 1, 3),
('Fu', 19, 2, 8);

INSERT INTO jutsu (nome, fkelemento)
VALUES
('Grande Bola de Fogo', 1),
('Dragão de Água', 2),
('Parede de Terra', 3),
('Rasenshuriken', 4),
('Chidori', 5),
('Tornado de Vento', 4),
('Prisão de Água', 2),
('Muralha de Pedra', 3),
('Lâmina Relâmpago', 5),
('Explosão de Chamas', 1),
('Amaterasu', 1),
('Jutsu Bola de Fogo da Fenix', 1),
('Jutsu Grande Cachoeira', 2),
('Tsunami de Água', 2),
('Míssil de Lama', 3),
('Prisão de Terra', 3),
('Palma de Vento', 4),
('Vendaval Cortante', 4),
('Relâmpago Negro', 5),
('Besta Relâmpago', 5),
('Grande Bola de Fogo Suprema', 1),
('Tubarão Explosivo de Água', 2),
('Domo de Terra', 3),
('Furacão de Vento', 4),
('Corrente Elétrica', 5),
('Chuva de Fogo', 1),
('Serpente de Água', 2),
('Punho de Pedra', 3),
('Foice de Vento', 4),
('Impacto Relâmpago', 5);

INSERT INTO personagem_jutsu (fkpersonagem, fkjutsu)
VALUES
(1, 4),
(2, 1),
(2, 5),
(2, 10),
(4, 2),
(4, 3),
(4, 9),
(7, 2),
(7, 7),
(8, 5),
(9, 6),
(10, 11),
(10, 12),
(11, 11),
(12, 12),
(13, 23),
(15, 25),
(16, 24),
(17, 23),
(18, 22),
(19, 23),
(20, 25),
(21, 23),
(22, 24),
(23, 23),
(24, 22),
(25, 23),
(26, 23),
(27, 21),
(27, 24),
(28, 23),
(29, 24),
(30, 29),
(30, 30),
(31, 28),
(32, 23),
(33, 24),
(34, 26),
(35, 27),
(36, 22),
(37, 29),
(38, 23),
(39, 30),
(40, 28);

INSERT INTO personagem_doujutsu (fkpersonagem, fkdoujutsu)
VALUES
(2, 1),
(2, 4),
(4, 1),
(5, 2),
(10, 1),
(10, 4),
(11, 1),
(11, 3),
(11, 5),
(11, 6),
(12, 1),
(12, 4),
(13, 3),
(16, 2);

INSERT INTO jinchuuriki (fkpersonagem, fkbijuu)
VALUES
(1, 9),
(6, 1),
(8, 8),
(41, 3),
(42, 4),
(43, 2),
(44, 5),
(45, 6),
(46, 7);