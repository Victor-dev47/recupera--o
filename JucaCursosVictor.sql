CREATE TABLE Alunos (
  idAluno INT PRIMARY KEY AUTO_INCREMENT,
  nomeAluno VARCHAR(50) NOT NULL,
  email VARCHAR(50) NOT NULL,UNIQUE
  data_nascimento DATETIME NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Cursos(
idCurso INT PRIMARY KEY AUTO_INCREMENT,
nomeCurso VARCHAR(50) NOT NULL,
cargaHoraria INT NOT NULL, 
valor DECIMAL(10,2) UNSIGNED NOT NULL DEFAULT 0.00
) ENGINE=InnoDB;

INSERT INTO Alunos
  (nomeAluno, email,data_nascimento)
VALUES
('Ana Souza',  'ana@gmail.com','2005-03-10'),
('Bruno Lima', 'bruno@gmail.com','2000-07-21'), 
('Carla Mendes','carla@gmail.com','2003-11-05'),
('Daniel Rocha','daniel@gmail.com','1997-01-18'),
('Amanda Silva','amanda@gmail.com','2006-09-30')

INSERT INTO Cursos (nomeCurso, cargaHoraria, valor)
VALUES
('SQL Básico – Uma linguagem para banco de dados', 40, 299.90),
('Java Fundamentos', 60, 399.90),
('C# para Iniciantes', 50, 349.90),
('Banco de Dados Avançado', 80, 499.90),
('Lógica de Programação', 30, 199.90);

/*listar todos os dados de todos os cursos*/ 
SELECT * FROM Cursos;

/*listar apenas o nome dos alunos com idade maior que 21 anos*/ 
SELECT nomeAluno
FROM alunos
WHERE YEAR(CURDATE()) - YEAR(data_nascimento) > 21;

/*listar todos os dados dos cursos com valor menor que R$400*/
SELECT *
FROM Cursos
WHERE valor < 400.00;

/*Listar todos os dados dos alunos cujo nome começa com a letra "A"*/
SELECT *
FROM Alunos
WHERE nomeAluno LIKE 'A%'
ORDER BY nomeAluno;

/*Listar nome do curso e valor dos cursos que contenham a palavra "Banco" 
no nome.*/
SELECT nomeCurso, valor
FROM Cursos
WHERE nomeCurso LIKE '%Banco%';

/*Listar todos os dados dos alunos por nome (crescente)*/
SELECT *
FROM Alunos
ORDER BY nomeAluno ASC;


 /*Listar todos os dados dos cursos por valor (do mais caro para o mais 
barato).*/ 
SELECT *
FROM Cursos
ORDER BY valor DESC;

/*Atualizar o e-mail da aluna Ana para gmail.com.br.*/
UPDATE Alunos
SET email = 'ana@gmail.com.br'
WHERE nomeAluno = 'Ana Souza';

/*Atualizar o valor do curso de C# para R$ 390,99. */
UPDATE Cursos
SET valor = 390.99
WHERE nomeCurso = 'C# para Iniciantes';

/* Excluir o aluno Daniel Rocha do sistema.*/
DELETE FROM Alunos
WHERE nomeAluno = 'Daniel Rocha';

/*DESAFIO*/
SELECT *,
       YEAR(CURDATE()) - YEAR(data_nascimento) AS idade
FROM Alunos
ORDER BY idade DESC;











