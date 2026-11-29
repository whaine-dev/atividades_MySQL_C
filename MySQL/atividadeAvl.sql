/*
    Não sei se o sr já corrigiu ainda, mas eu tive que dar um pequeno ajuste se não, não ia funcionar.

    Quando a gnt coloca a função comentar assim "-- questão 01" com espaço ele pega normalmente,
    mas quando coloca assim "--QUESTÃO 01" sem espaço ele não pega, então tive que colocar o espaço.

    Por que isso? eu tinha feito a questão primeiro e coloquei o comentario sem espaço,
    quando o for executar não vai pegar e vai dar erro, então tive que corrigi.

    OBS: Eu fiz todo o código no VsCode com a Extensão MySQL, então não sei se isso pode
    ter afetado
*/


CREATE DATABASE loja_informatica; --QUESTÃO 01


USE loja_informatica;


CREATE TABLE fornecedor ( -- QUESTÃO 02
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nomeFormecedor VARCHAR(80) NOT NULL UNIQUE,
    cidade VARCHAR(80) NOT NULL
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_0900_ai_ci;


CREATE TABLE produto (-- QUESTÃO 03
    id_profuto INT AUTO_INCREMENT PRIMARY KEY,
    nomeProduto VARCHAR(100) NOT NULL,
    categoria VARCHAR(100) NOT NULL UNIQUE,
    preco DECIMAL(10,2) NOT NULL,
    quantidadeEstoque INT NOT NULL,
    id_fornecedor INT NOT NULL,

    CONSTRAINT fk_produto_fornecedor
        FOREIGN KEY(id_fornecedor)
        REFERENCES fornecedor(id_fornecedor)

)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_0900_ai_ci;


ALTER TABLE produto -- QUESTÃO 04
ADD COLUMN marca VARCHAR(50) NOT NULL AFTER nomeProduto;


ALTER TABLE fornecedor -- QUESTÃO 05 
MODIFY nomeFormecedor VARCHAR(120) NOT NULL;


INSERT INTO fornecedor VALUES -- QUESTÃO 06
(NULL, 'Tech Distribuidora ', 'Recife '),
(NULL, 'InfoMax', 'Recife'),
(NULL, 'Eletrônica Brasil ', 'Olinda'),
(NULL, 'Digital Center Maga', 'Jaboatão'),
(NULL, 'Computadores', 'Recife'),
(NULL, 'Conecta Tecnologia ', 'Paulista');

DESC produto;

ALTER TABLE produto
DROP COLUMN categoria;


ALTER TABLE produto -- NÃO PRESTEI ATENÇÃO E COLOQUEI UNIQUE
ADD COLUMN categoria VARCHAR(50) NOT NULL AFTER marca;




INSERT INTO produto VALUES -- QUESTÃO 07
(NULL, 'Notebook Dell', 'Dell', 'Notebook', 4500, 10, 1),
(NULL, 'Mouse Logitech', 'Logitech', 'Periférico', 129, 50, 1),
(NULL, 'Samsung', 'Samsung', 'Monitor', 1800, 15, 2),
(NULL, 'Teclado Mecânico', 'Dell', 'Periférico', 350, 30, 2),
(NULL, 'Impressora HP', 'Dell', 'Impressora', 950, 12, 2),
(NULL, 'Scanner Epson', 'Epson', 'Scanner', 25, 8, 3),
(NULL, 'Headset Gamer', 'Headset', 'Periférico', 280, 25, 4),
(NULL, 'Webcam Full HD', 'Dell', 'Periférico', 220, 40, 5);

SELECT * FROM produto;

TRUNCATE TABLE produto;

SELECT * FROM fornecedor;


INSERT INTO fornecedor VALUES -- QUESTÃO 08
(7, 'MicroTech', 'Recife');


UPDATE produto -- QUESTÃO 09
    SET preco = 4300
    WHERE id_profuto = 1;


UPDATE produto -- QUESTÃO 10
    SET preco = 100
    WHERE preco < 150;


UPDATE fornecedor -- QUESTÃO 11
    SET id_fornecedor = 6
    WHERE cidade = 'Abreu e Lima';


SELECT * FROM produto;
SELECT * FROM fornecedor;


SELECT * FROM produto -- QUESTÃO 12
    WHERE id_profuto = 6;


SELECT 
    nomeProduto, 
    categoria, 
    preco 
FROM produto -- QUESTÃO 13
    ORDER BY nomeProduto;


SELECT nomeProduto, preco FROM produto -- QUESTÃO 14
    WHERE preco > 1000
    ORDER BY nomeProduto;


SELECT nomeProduto, preco FROM produto -- QUESTÃO 15
    WHERE preco
    BETWEEN 300 AND 2000;


SELECT nomeProduto, categoria, preco FROM produto -- QUESTÃO 16
    WHERE categoria = 'Notebook'
    ORDER BY preco ASC;


SELECT nomeProduto, preco FROM produto -- QUESTÃO 17
    WHERE preco BETWEEN 200 AND 3000
    ORDER BY nomeProduto ASC;


SELECT nomeProduto, categoria, preco FROM produto -- QUESTÃO 18
    WHERE categoria NOT IN ('periferico');


SELECT * FROM produto -- QUESTÃO 19
    WHERE id_fornecedor IN (1, 2, 3) AND preco >= 500
    ORDER BY id_fornecedor ASC, preco DESC;


SELECT 
    nomeProduto, 
    categoria, 
    preco 
FROM produto -- QUESTÃO 20
    WHERE nomeProduto LIKE '%N';


SELECT p.nomeProduto, f.nomeFormecedor 
FROM produto p -- QUESTÃO 21
    INNER JOIN fornecedor f
        ON p.id_fornecedor = f.id_fornecedor;


SELECT p.nomeProduto, p.categoria, p.preco, f.cidade 
FROM produto p -- QUESTÃO 22
    INNER JOIN fornecedor f
        ON p.id_fornecedor = f.id_fornecedor;


SELECT p.nomeProduto, f.nomeFormecedor, p.preco 
FROM produto p-- QUESTÃO 23
    INNER JOIN fornecedor f
        ON p.id_fornecedor = f.id_fornecedor
            WHERE p.preco > 500
            AND TRIM(f.cidade) = 'Recife';


SELECT p.nomeProduto, p.categoria, p.preco FROM produto p -- QUESTÃO 24
    INNER JOIN fornecedor f
    ON p.id_fornecedor = f.id_fornecedor
        WHERE p.preco BETWEEN 300 AND 3000
        AND p.categoria <> 'Periférico'
        ORDER BY p.preco DESC;


SELECT 
    COUNT(*) AS total_produtos, 
    SUM(preco) AS soma_precos -- QUESTÃO 25
FROM produto;


SELECT 
    MAX(preco) AS maior_preco, -- QUESTÃO 26
    MIN(preco) AS menor_preco,
    AVG(preco) AS media_preco
FROM produto;


SELECT 
    f.nomeFormecedor, 
    COUNT(p.id_profuto) AS quantidade_produtos 
FROM fornecedor f -- QUESTÃO 27
    INNER JOIN produto p
        ON f.id_fornecedor = p.id_fornecedor
        GROUP BY f.id_fornecedor, f.nomeFormecedor
        ORDER BY quantidade_produtos DESC;

SELECT 
    f.nomeFormecedor, 
    COUNT(p.id_profuto) AS quantidade_produtos 
FROM fornecedor f -- QUESTÃO 28
    INNER JOIN produto p
        ON f.id_fornecedor = p.id_fornecedor
            GROUP BY f.id_fornecedor, f.nomeFormecedor
            HAVING COUNT(p.id_profuto) > 2;


SELECT 
    f.nomeFormecedor, -- QUESTÃO 29
    f.cidade,
    COUNT(p.id_profuto) AS quantidade_produtos,
    SUM(p.preco) AS soma_precos,
    AVG(p.preco) AS media_precos
FROM fornecedor f
    INNER JOIN produto p
        ON f.id_fornecedor = p.id_fornecedor
            WHERE f.cidade IN ('Recife', 'Olinda')
            GROUP BY f.id_fornecedor, f.nomeFormecedor, f.cidade
            ORDER BY soma_precos DESC; --aqui foi ossooooo!