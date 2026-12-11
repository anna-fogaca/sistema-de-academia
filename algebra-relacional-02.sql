-- AULA - ALGEBRA-RELACIONAL-03
CREATE TABLE colegio (
	id_colegio INTEGER PRIMARY KEY AUTOINCREMENT, 
	nomeColegio TEXT NOT NULL, 
	numeroFuncionarios INTEGER NOT NULL,
	numeroTurmas INTEGER NOT NULL
); 
CREATE TABLE professores (
	id_professor INTEGER PRIMARY KEY AUTOINCREMENT, 
	nomeProfessor TEXT NOT NULL, 
	turma TEXT NOT NULL,
	id_colegio INTEGER NOT NULL,
	FOREIGN KEY (id_colegio) REFERENCES colegio(id_colegio)
); 
INSERT INTO colegio(nomeColegio, numeroFuncionarios, numeroTurmas)
VALUES ('Colégio Loureiro Fernandes', 85, 10); 

INSERT INTO colegio(nomeColegio, numeroFuncionarios, numeroTurmas)
VALUES ('Colégio Estadual do Paraná', 150, 101);

INSERT INTO colegio(nomeColegio, numeroFuncionarios, numeroTurmas)
VALUES ('Colégio Aline Picheth', 25, 8);

INSERT INTO colegio(nomeColegio, numeroFuncionarios, numeroTurmas)
VALUES ('Colégio Estadual Professor Alcyone Moraes', 52, 20);

-- WHERE - CONDIÇÃO DE FILTRAR INFORMAÇÕES EM BANCO DE DADOS
SELECT * FROM colegio WHERE numeroTurmas > 100;  

-- WHERE COM IN - SE AQUELA INFORMAÇÃO ESTÁ INCLUSA DENTRO DAQUELA COLUNA EM ESPECÍFICO
-- CONSEGUE ANALISAR DUAS OU MAIS INFORMAÇÕES 
SELECT * FROM colegio WHERE nomeColegio in ('Colégio Loureiro Fernandes', 'Colégio Aline Picheth');  

-- WHERE COM NOT - BUSCAR TUDO, MENOS AQUELA INFORMAÇÃO EM ESPECÍFICO
SELECT * FROM colegio WHERE NOT nomeColegio = 'Colégio Estadual do Paraná';  

-- OR -> OU UMA INFORMAÇÃO OU OUTRA INFORMAÇÃO
SELECT * FROM colegio WHERE nomeColegio = 'Colégio Estadual do Paraná'
OR nomeColegio = 'Colégio Aline Picheth'; 

-- WHERE COM AND (E)
SELECT * FROM colegio WHERE numeroFuncionarios > 50 AND numeroTurmas > 10; 