-- =========================================
-- RELATÓRIO DE PRODUTOS COM MENOR ESTOQUE
-- =========================================

SELECT
    p.id_produto,
    p.nome_produto,
    e.quantidade
FROM produtos p
JOIN estoque e
    ON p.id_produto = e.id_produto
ORDER BY e.quantidade ASC;

-- =========================================
-- TOTAL DE PRODUTOS POR FORNECEDOR
-- =========================================

SELECT
    f.nome_fornecedor,
    COUNT(p.id_produto) AS total_produtos
FROM fornecedores f
JOIN produtos p
    ON f.id_fornecedor = p.id_fornecedor
GROUP BY f.nome_fornecedor
ORDER BY total_produtos DESC;

-- =========================================
-- MOVIMENTAÇÕES RECENTES
-- =========================================

SELECT
    m.id_movimentacao,
    p.nome_produto,
    m.tipo_movimentacao,
    m.quantidade,
    m.data_movimentacao
FROM movimentacoes m
JOIN produtos p
    ON m.id_produto = p.id_produto
ORDER BY m.data_movimentacao DESC;

-- =========================================
-- VALOR TOTAL EM ESTOQUE
-- =========================================

SELECT
    SUM(e.quantidade * p.preco) AS valor_total_estoque
FROM estoque e
JOIN produtos p
    ON e.id_produto = p.id_produto;

-- =========================================
-- PRODUTOS MAIS MOVIMENTADOS
-- =========================================

SELECT
    p.nome_produto,
    SUM(m.quantidade) AS total_movimentado
FROM movimentacoes m
JOIN produtos p
    ON m.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY total_movimentado DESC;

-- =========================================
-- RELATÓRIO COMPLETO INDUSTRIAL
-- =========================================

SELECT
    p.nome_produto,
    f.nome_fornecedor,
    e.quantidade,
    p.preco,
    (e.quantidade * p.preco) AS valor_estoque
FROM produtos p
JOIN fornecedores f
    ON p.id_fornecedor = f.id_fornecedor
JOIN estoque e
    ON p.id_produto = e.id_produto
ORDER BY valor_estoque DESC;