SELECT 
c.id_comanda, c.data, c.nr_mesa, c.nome_cliente, ca.nome_item, ca.descricao, i.quantidade, ca.preco_unitario,
(i.quantidade * ca.preco_unitario) AS preco_total_item
FROM comanda c
JOIN item_comanda i ON c.id_comanda = i.id_comanda
JOIN cardapio ca ON i.id_cardapio = ca.id_cardapio
ORDER BY c.data, c.id_comanda, ca.nome_item