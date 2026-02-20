create database clinica

DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

use clinica;

/*Parte 2*/

create table pacientes(
	id int not null auto_increment,
    nome varchar(40) not null,
    nascimento date,
    sexo enum('M','F'),
    peso decimal(5,2),
    nacionalidade varchar(20) default 'Brasil',
    primary key (id)
    );
    
    create table consultas(
    idconsulta int not null auto_increment,
    especialidade varchar (30) not null,
    descricao varchar (50) not null,
    valor decimal(6,2) not null,
    data_consulta date,
    primary key(idconsulta)
    );
    
    /*Parte 3*/
    
    alter table pacientes add consulta_agendada int;
   
	alter table pacientes
    add foreign key(consulta_agendada)
    references consultas(idconsultas);
    
    /*parte 4*/
    
    insert into consultas(especialidade,descricao,valor,data_consulta)
    values('Nutricionista','melhorar alimentação','600.00',15/03/2026);
    
    insert into consultas(especialidade,descricao,valor,data_consulta)
    values('Ortopedista','Calcanhar torcido','300.00',02/02/2027);
    
    insert into pacientes(nome,nascimento,sexo,peso,nacionalidade)
    values('Pedrinho','02/02/2002',300.00,'Chileno',1);
    
    insert into pacientes(nome,nascimento,sexo,peso,nacionalidade)
    values('Salah','04/08/2005',600.00,'Arabe',2);
    
    insert into pacientes(nome,nascimento,sexo,peso,nacionalidade)
    values('Renan','10/09/2007',700.00,'Brasileiro',3);
    
    /*parte 5*/
    
    update paciente set
    nacionalidade = 'alabama'
    where id = 1;
    
    /*parte 6*/
    
    delete from paciente where id = 2;
    
    /*parte 7*/
    
    select * from pacientes;
    select * from consultas;
    
    select nome, peso from pacientes where peso > 60;
    select nome, nacionalidade from pacientes where nacionalidade != "Brasil";
    select especialidade, valor from consultas where valor > 300
    
    
    
    
    
    
    