-- 1 
select cliente.nome, veiculo.placa
from cliente inner join veiculo on cliente.id_cliente = veiculo.id_dono
where cliente.nome like '%João%';


-- 2 
select cliente.nome, veiculo.modelo, servico.descricao, ordem_servico.data_abertura
from cliente
inner join veiculo on cliente.id_cliente = veiculo.id_dono
inner join servico on veiculo.id_veiculo = servico.id_veiculo
inner join ordem_servico on servico.id_servico = ordem_servico.id_servico;

-- 3 
select servico.id_servico ,descricao as servico, nome as peca, servico_peca.quantidade from servico
inner join servico_peca on servico.id_servico = servico_peca.id_servico
inner join peca on servico_peca.id_peca = peca.id_peca
order by servico.id_servico, peca.id_peca ;

-- 4 
select cliente.nome, count(veiculo.id_veiculo)
from cliente
left join veiculo on cliente.id_cliente = veiculo.id_dono
group by cliente.nome;

-- 5
select peca.nome from peca left join servico_peca on peca.id_peca = servico_peca.id_peca
where servico_peca.id_peca  is null;

-- 6 
select mecanico.especialidade, count(servico.id_servico)
from mecanico
inner join servico on mecanico.id_mecanico = servico.id_mecanico
group by mecanico.especialidade;

-- 7 
select peca.nome, SUM(servico_peca.quantidade) as Quantidade from peca
inner join servico_peca on peca.id_peca = servico_peca.id_peca
group by peca.nome having SUM(servico_peca.quantidade) > 3;

-- 8 
select cliente.nome, veiculo.modelo, veiculo.placa
from cliente
inner join veiculo on cliente.id_cliente = veiculo.id_dono
where veiculo.id_veiculo not in (
   select servico.id_veiculo from servico
);

-- 9 
SELECT servico.id_servico, servico.descricao, servico.preco
FROM servico, (SELECT AVG(preco) AS media_preco FROM servico) AS media
WHERE servico.preco > media.media_preco;
