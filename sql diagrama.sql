insert into pessoa (nome, cpf, data_nascimento, email, telefone, senha, cep, n_residencia, complemento_endereço) values
('João Silva', 12345678901, '2000-05-10', 'joao@gmail.com', 79999999999, '12345678', '49000000', '123', 'Casa'),
('Maria Souza', 98765432100, '1998-08-20', 'maria@gmail.com', 79888888888, '87654321', '49010000', '45', 'Apto 201'),
('Carlos Lima', 11122233344, '1995-03-15', 'carlos@gmail.com', 79777777777, '11223344', '49020000', '78', 'Casa'),
('Ana Costa', 55566677788, '2002-11-30', 'ana@gmail.com', 79666666666, '55667788', '49030000', '9', 'Fundos'),
('Pedro Alves', 99988877766, '1990-01-25', 'pedro@gmail.com', 79555555555, '99887766', '49040000', '300', 'Casa');

insert into secao (nome_secao) values
('Eletrônicos'),
('Roupas'),
('Alimentos'),
('Beleza'),
('Esportes');

insert into produto (idSecao, Descricao_Produto, CaracteristicaProduto, Unidade, ValorUnitario, caminho_imagem) values
(1, 'Celular', 'Smartphone 128GB', 'UN', 1200.00, 'img/celular.png'),
(2, 'Camiseta', 'Algodão tamanho M', 'UN', 50.00, 'img/camiseta.png'),
(3, 'Arroz', 'Pacote 5kg', 'UN', 25.00, 'img/arroz.png'),
(4, 'Perfume', 'Fragrância suave 100ml', 'UN', 150.00, 'img/perfume.png'),
(5, 'Bola', 'Futebol profissional', 'UN', 80.00, 'img/bola.png');

insert into pedido (idPessoa, data_pedido, status_pedido, forma_pagamento) values
(1, '2026-03-01', 'A', 'PIX'),
(2, '2026-03-02', 'P', 'CARD'),
(3, '2026-03-03', 'E', 'PIX'),
(4, '2026-03-04', 'A', 'CASH'),
(5, '2026-03-05', 'P', 'CARD');

insert into pedidoproduto (idPessoa, idPedido, quantidade, ValorUnitario, produto_idproduto) values
(1, 1, 2, 1200.00, 1),
(2, 2, 1, 50.00, 2),
(3, 3, 3, 25.00, 3),
(4, 4, 1, 150.00, 4),
(5, 5, 2, 80.00, 5);

/* seleção com innerjoin */
/* Selecionar em especifico
	select pessoa.nome, pedido.idPedido, pedido.data_pedido 
	from pessoa
*/


select * from pessoa
inner join pedido
on pessoa.idPessoa = pedido.idPessoa;

/*
O QUE ESTÁ ACONTECENDO
from pessoa → tabela principal
inner join pedido → tabela que vai juntar
on pessoa.idPessoa = pedido.idPessoa → regra da ligação
on chave estrangeira com chave primaria
*/




