CREATE TABLE estabelecimento (
idestabelecimento int auto_increment PRIMARY KEY,
cnpj varchar(255),
razaosocial varchar(255),
website varchar(255),
email varchar(255),
telefone varchar(255),
celular varchar(255)
);

CREATE TABLE enderecoestabelecimento (
idenderecoestabelecimento int auto_increment PRIMARY KEY,
logradouro varchar(255),
numero varchar(255),
complemento varchar(255),
cidade varchar(255),
bairro varchar(255),
cep varchar(255)
);

CREATE TABLE logo (
idlogo int auto_increment PRIMARY KEY,
logoserver varchar(255),
logonome varchar(255)
);
