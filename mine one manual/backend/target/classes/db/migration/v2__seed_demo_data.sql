insert into empresas (id, nome) values
    ('11111111-1111-1111-1111-111111111111', 'Horizonte Empreendimentos'),
    ('22222222-2222-2222-2222-222222222222', 'Atlântico Resorts');

insert into usuarios (id, empresa_id, nome, email, telefone, senha_hash, papel, ativo) values
    (
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1',
        '11111111-1111-1111-1111-111111111111',
        'Mariana Costa',
        'admin@horizonte.com',
        '11999990001',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'admin',
        true
    ),
    (
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2',
        '11111111-1111-1111-1111-111111111111',
        'Lucas Pereira',
        'lucas@horizonte.com',
        '11988881111',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'captador',
        true
    ),
    (
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3',
        '11111111-1111-1111-1111-111111111111',
        'Fernanda Lima',
        'fernanda@horizonte.com',
        '11988882222',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'captador',
        true
    );

insert into usuarios (id, empresa_id, nome, email, telefone, senha_hash, papel, ativo) values
    (
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1',
        '22222222-2222-2222-2222-222222222222',
        'Roberto Almeida',
        'admin@atlantico.com',
        '21999990002',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'admin',
        true
    ),
    (
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2',
        '22222222-2222-2222-2222-222222222222',
        'Camila Souza',
        'camila@atlantico.com',
        '21977771111',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'captador',
        true
    );

insert into casais (id, empresa_id, captador_id, nome_titular, nome_conjuge, telefone, email, cidade, observacoes) values
    (
        'cccccccc-cccc-cccc-cccc-ccccccccccc1',
        '11111111-1111-1111-1111-111111111111',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2',
        'Carlos Eduardo Silva',
        'Patrícia Silva',
        '11911112222',
        'carlos.silva@email.com',
        'São Paulo',
        'Abordados no Shopping Morumbi. Interesse em visita no sábado.'
    ),
    (
        'cccccccc-cccc-cccc-cccc-ccccccccccc2',
        '11111111-1111-1111-1111-111111111111',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2',
        'Rafael Mendes',
        'Juliana Rocha',
        '11922223333',
        null,
        'Campinas',
        'Preferem contato após as 18h.'
    );

insert into casais (id, empresa_id, captador_id, nome_titular, nome_conjuge, telefone, email, cidade, observacoes) values
    (
        'cccccccc-cccc-cccc-cccc-ccccccccccc3',
        '11111111-1111-1111-1111-111111111111',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3',
        'Bruno Oliveira',
        'Aline Santos',
        '11933334444',
        'aline.santos@email.com',
        'Santo André',
        'Abordados no aeroporto de Congonhas.'
    );

insert into casais (id, empresa_id, captador_id, nome_titular, nome_conjuge, telefone, email, cidade, observacoes) values
    (
        'dddddddd-dddd-dddd-dddd-ddddddddddd1',
        '22222222-2222-2222-2222-222222222222',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2',
        'Carlos Eduardo Silva',
        'Patrícia Silva',
        '11911112222',
        'carlos.silva@email.com',
        'São Paulo',
        'Mesmo telefone da Empresa A, permitido pois empresas são independentes.'
    ),
    (
        'dddddddd-dddd-dddd-dddd-ddddddddddd2',
        '22222222-2222-2222-2222-222222222222',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2',
        'Thiago Ferreira',
        'Beatriz Nogueira',
        '21944445555',
        null,
        'Rio de Janeiro',
        'Interesse em cota de férias.'
    );
