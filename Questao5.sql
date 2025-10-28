SELECT 
    c.data,
    SUM(i.quantidade * ca.preco_unitario) AS total_faturamento
FROM comanda c
JOIN item_comanda i ON c.id_comanda = i.id_comanda
JOIN cardapio ca ON i.id_cardapio = ca.id_cardapio
GROUP BY c.data
ORDER BY c.data