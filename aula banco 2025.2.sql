create database cnv;
use cnv;
create table Veiculo(
id_veiculo int primary key,
marca varchar(50),
modelo varchar(50)
);
create table Proprietario(
id_proprietario int primary key,
nome varchar(50),
fk_veiculo_id_veiculo int
);

show tables;

alter table Proprietario 
add foreign key (fk_veiculo_id_veiculo)
references veiculo (id_veiculo);

INSERT INTO veiculo (id_veiculo, marca, modelo)
VALUES (5, 'VW', 'Fusca');

INSERT INTO proprietario (id_proprietario, nome, fk_veiculo_id_veiculo)
VALUES (7, 'Carlos', 2);

select * from veiculo;
select * from proprietario;

delete from veiculo where id_veiculo = 1;
delete from proprietario where fk_veiculo_id_veiculo = 1;

update veiculo set marca = "BMW" where id_veiculo = 5;
update veiculo set modelo = "X1" where id_veiculo = 5;






select * from proprietario;

SELECT * FROM proprietario WHERE nome LIKE "%n";
SELECT * FROM proprietario WHERE nome NOT LIKE "j%";
SELECT * FROM proprietario WHERE nome LIKE "_a%";
