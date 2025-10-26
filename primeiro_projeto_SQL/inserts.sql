-- Inserir Clientes
-- (idClient, Fname, Minit, Lname, Address)
insert into Clients (Fname, Minit, Lname, Address) 
	   values('Maria','M','Silva', 'rua silva de prata 29, Carangola - Cidade das flores'),
			 ('Matheus','O','Pimentel', 'rua alemeda 289, Centro - Cidade das flores'),
			 ('Ricardo','F','Silva', 'avenida alemeda vinha 1009, Centro - Cidade das flores'),
			 ('Julia','S','França', 'rua lareijras 861, Centro - Cidade das flores'),
			 ('Roberta','G','Assis', 'avenidade koller 19, Centro - Cidade das flores'),
			 ('Isabela','M','Cruz', 'rua alemeda das flores 28, Centro - Cidade das flores');

-- Inserir Registros (Desafio 1 - Movendo os CPFs para cá)
-- (idClient, CPF, CNPJ)
insert into RegistrationClient (idClient, CPF, CNPJ) values
	(1, '123456789', NULL),
    (2, '987654321', NULL),
    (3, '45678913', NULL),
    (4, '789123456', NULL),
    (5, '98745631', NULL),
    (6, '654789123', NULL);

-- Inserir Produtos (Sem mudança)
-- (idProduct, Pname, classification_kids, category, avaliação, size)
insert into product (Pname, classification_kids, category, avaliação, size) values
							  ('Fone de ouvido',false,'Eletrônico','4',null),
                              ('Barbie Elsa',true,'Brinquedos','3',null),
                              ('Body Carters',true,'Vestimenta','5',null),
                              ('Microfone Vedo - Youtuber',False,'Eletrônico','4',null),
                              ('Sofá retrátil',False,'Móveis','3','3x57x80'),
                              ('Farinha de arroz',False,'Alimentos','2',null),
                              ('Fire Stick Amazon',False,'Eletrônico','3',null);

-- Inserir Pagamentos (Necessário para os pedidos)
-- (idclient, idPayment, typePayment)
insert into payments (idclient, idPayment, typePayment) values
	(1, 1, 'Boleto'),
    (2, 1, 'Cartão'),
    (3, 1, 'Boleto'),
    (4, 1, 'Cartão');

-- Inserir Pedidos (Refatorado com idPayment)
-- (idOrder, idOrderClient, idPayment, orderStatus, orderDescription, sendValue, paymentCash)
insert into orders (idOrderClient, idPayment, orderStatus, orderDescription, sendValue, paymentCash) values 
							 (1, 1, default,'compra via aplicativo',null,1),
                             (2, 1, default,'compra via aplicativo',50,0),
                             (3, 1, 'Confirmado',null,null,1),
                             (4, 1, default,'compra via web site',150,0);
-- IDs dos pedidos criados: 1, 2, 3, 4

-- Inserir Entregas (Desafio 3)
-- (idOrder, deliveryStatus, trackingCode)
insert into OrderDelivery (idOrder, deliveryStatus, trackingCode) values
	(1, 'Pedido Realizado', NULL),
    (2, 'Pedido Realizado', NULL),
    (3, 'Pedido Saiu Para Entrega', 'BR123456789AA'),
    (4, 'Pedido Realizado', NULL);

-- Inserir Itens nos Pedidos (Corrigido para IDs 1 e 2)
-- (idPOproduct, idPOorder, poQuantity, poStatus)
insert into productOrder (idPOproduct, idPOorder, poQuantity, poStatus) values
						 (1, 1, 2, null), -- 2x Produto 1 no Pedido 1 (Maria)
                         (2, 1, 1, null), -- 1x Produto 2 no Pedido 1 (Maria)
                         (3, 2, 1, null); -- 1x Produto 3 no Pedido 2 (Matheus)

-- Inserir Estoque (Sem mudança)
-- (storageLocation,quantity)
insert into productStorage (storageLocation,quantity) values 
							('Rio de Janeiro',1000),
                            ('Rio de Janeiro',500),
                            ('São Paulo',10),
                            ('São Paulo',100),
                            ('São Paulo',10),
                            ('Brasília',60);

-- Inserir Localização no Estoque (Sem mudança)
-- (idLproduct, idLstorage, location)
insert into storageLocation (idLproduct, idLstorage, location) values
						 (1,2,'RJ'),
                         (2,6,'GO');

-- Inserir Fornecedores (Com aspas)
-- (idSupplier, SocialName, CNPJ, contact)
insert into supplier (SocialName, CNPJ, contact) values 
							('Almeida e filhos', '123456789123456','21985474123'),
                            ('Eletrônicos Silva','854519649143457','21985484123'),
                            ('Eletrônicos Valma', '934567893934695','21975474123');
                            
-- Inserir Produtos/Fornecedor (Sem mudança)
-- (idPsSupplier, idPsProduct, quantity)
insert into productSupplier (idPsSupplier, idPsProduct, quantity) values
						 (1,1,500),
                         (1,2,400),
                         (2,4,633),
                         (3,3,5),
                         (2,5,10);

-- Inserir Vendedores (Com aspas e NULL)
-- (idSeller, SocialName, AbstName, CNPJ, CPF, location, contact)
insert into seller (SocialName, AbstName, CNPJ, CPF, location, contact) values 
						('Tech eletronics', null, '123456789456321', null, 'Rio de Janeiro', '21994628712'),
					    ('Botique Durgas',null, NULL,'12345678312','Rio de Janeiro', '21956789512'),
						('Kids World',null,'456789123654485',null,'São Paulo', '11986574841');

-- Inserir Produtos/Vendedor (Sem mudança)
-- (idPseller, idPproduct, prodQuantity)
insert into productSeller (idPseller, idPproduct, prodQuantity) values 
						 (1,6,80),
                         (2,7,10);


-- 1. Quantos pedidos foram feitos por cada cliente?
select concat(Fname,' ',Lname) as nome_completo, count(idOrder) as pedido_cliente
	from clients c, orders o
    where c.idClient = o.idOrderClient
    group by nome_completo
    having pedido_cliente > 0;
    

-- 2. Algum vendedor também é fornecedor?
select se.SocialName from seller se, supplier su 
	where se.CNPJ = su.CNPJ;



-- 3. Relação de produtos fornecedores e estoques;
select Pname, s.idSupplier, s.SocialName, pso.storageLocation
	from product p
    inner join productSupplier as pS on pS.idPsProduct = p.idProduct
	inner join supplier as s on s.idSupplier = pS.idPsSupplier
    inner join storageLocation as stl on p.idProduct = stl.idLproduct
    inner join productStorage as pso on stl.idLstorage = pso.idProdStorage
    ;
    
-- 4. Relação de nomes dos fornecedores e nomes dos produtos;
select s.SocialName, p.Pname
	from supplier s
    inner join productSupplier as pS on s.idSupplier = pS.idPsSupplier
    inner join product as p on pS.idPsProduct = p.idProduct;
    

-- Quais fornecedores fornecem mais de um produto? 
-- Mostrando o nome do fornecedor e a contagem de produtos.
select s.SocialName, count(idPsProduct) as contagem_produtos
	from Supplier as s, productsupplier as pS
    where pS.idPsSupplier = s.idSupplier 
    group by s.SocialName
    having contagem_produtos > 1;
-- OU
select s.SocialName, count(idPsProduct) as contagem_produtos
	from Supplier as s
    inner join productsupplier as pS on pS.idPsSupplier = s.idSupplier 
    group by s.SocialName
    having contagem_produtos > 1;
