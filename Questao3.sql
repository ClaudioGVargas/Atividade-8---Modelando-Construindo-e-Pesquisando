SELECT 
c.id_comanda, c.data, c.nr_mesa, c.nome_cliente,
SUM(i.quantidade * ca.preco_unitario) AS total_comanda
FROM comanda c
JOIN item_comanda i ON c.id_comanda = i.id_comanda
JOIN cardapio ca ON i.id_cardapio = ca.id_cardapio
GROUP BY c.id_comanda, c.data, c.nr_mesa, c.nome_cliente
ORDER BY c.data