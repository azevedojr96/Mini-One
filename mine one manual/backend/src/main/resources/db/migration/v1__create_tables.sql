create table empresas (
    id uuid primary key,
    nome varchar(50) not null,
    criado_em timestamptz not null default now(),
    constraint ck_empresas_nome check (char_length(btrim(nome)) >= 2)
);

create table usuarios (
     id uuid primary key,
     empresa_id uuid not null references empresas (id),
     nome varchar (50) not null,
     email varchar (50) not null,
     telefone varchar (11),
     senha_hash varchar (100) not null,
     papel varchar (20) not null,
     ativo boolean not null default true,
     criado_em timestamptz not null default now(),
     atualizado_em timestamptz not null default now(),
     constraint ck_usuarios_nome check (char_length(btrim(nome)) >= 2),
     constraint ck_usuarios_papel check (papel in ('admin', 'captador')),
     constraint ck_usuarios_telefone check (telefone is null or telefone ~ '^[0-9]{10,11}$'),
     constraint ck_captador_telefone check (papel <> 'captador' or telefone is not null),
     constraint uk_usuarios_empresa_id unique (empresa_id,id)
);
create unique index uk_usuarios_email_ci on usuarios (lower(email));
create index idx_usuarios_empresa_papel on usuarios (empresa_id, papel, ativo);

create table casais(
     id uuid primary key,
     empresa_id uuid not null references empresas (id),
     captador_id uuid not null,
     nome_titular varchar(50) not null,
     nome_conjuge varchar(50) not null,
     telefone varchar(11) not null,
     email varchar(50),
     cidade varchar (50) not null,
     observacoes varchar (200),
     criado_em timestamptz not null default now(),
     atualizado_em timestamptz not null default now(),
     constraint fk_casais_captadores_mesma_empresa
         foreign key (empresa_id, captador_id)
         references usuarios (empresa_id,id),
     constraint uk_casais_empresa_telefone unique (empresa_id, telefone),
     constraint ck_casais_telefone check (telefone ~'^[0-9]{10,11}$'),
     constraint ck_casais_nomes check (char_length(btrim(nome_titular))>=2 and char_length(btrim(nome_conjuge)) >=2 and char_length(btrim(cidade)) >=2)
);

create index idx_casais_empresa_criado
    on casais (empresa_id, criado_em desc, id);
create index idx_casais_empresas_captador_criado
    on casais (empresa_id, captador_id, criado_em desc, id);
     
     
     