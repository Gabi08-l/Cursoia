# Projeto de Engenharia de Prompt - SENAI Jaú

## Descrição

Este projeto foi desenvolvido como atividade prática da disciplina de Engenharia de Prompt do SENAI Jaú.

O objetivo foi aplicar técnicas de Inteligência Artificial Generativa para criação de soluções em diferentes áreas da tecnologia, incluindo desenvolvimento web, análise de dados com Python e consultas SQL para sistemas industriais.

---

## Estrutura do Projeto

```text
atividade-engenharia-prompt/
│
├── consultas.sql
├── index.html
├── producao_textil.csv
├── README.md
└── relatorio.py
```

---

## Entrega 1 - Landing Page SENAI Jaú

Arquivo:

```text
index.html
```

### Objetivo

Desenvolver uma Landing Page moderna para divulgação dos cursos do SENAI Jaú.

### Tecnologias Utilizadas

* HTML5
* Tailwind CSS
* Design Responsivo
* Acessibilidade Web

### Técnicas de Engenharia de Prompt Aplicadas

* Persona
* Contexto

### Prompt Utilizado

Foi utilizada a persona de Desenvolvedor Front-End Sênior especialista em UX/UI e acessibilidade, juntamente com o contexto de um portal de cursos do SENAI Jaú focado em tecnologia.

---

## Entrega 2 - Relatório de Produção em Python

Arquivo:

```text
relatorio.py
```

### Objetivo

Analisar dados de produção industrial contidos no arquivo `producao_textil.csv`.

### Funcionalidades

* Leitura de arquivo CSV
* Validação de dados
* Agrupamento por máquina
* Agrupamento por turno
* Cálculo de média, máximo, mínimo e total de produção
* Geração de insights industriais

### Tecnologias Utilizadas

* Python
* Pandas

### Técnica de Engenharia de Prompt Aplicada

* Chain-of-Thought (CoT)

### Resultado Obtido

O script identificou a máquina mais produtiva e gerou relatórios estatísticos de produção por máquina e por turno.

---

## Entrega 3 - Consultas SQL Industriais

Arquivo:

```text
consultas.sql
```

### Objetivo

Gerar consultas SQL para relatórios de um sistema de estoque industrial.

### Recursos Utilizados

* SELECT
* JOIN
* GROUP BY
* ORDER BY
* SUM
* COUNT
* Subqueries

### Técnica de Engenharia de Prompt Aplicada

* Persona (DBA Sênior)

### Consultas Desenvolvidas

* Produtos com menor estoque
* Total de produtos por fornecedor
* Movimentações recentes
* Valor total em estoque
* Produtos mais movimentados
* Relatório completo de estoque

---

## Técnicas de Engenharia de Prompt Utilizadas

### Persona

Consiste em definir um papel específico para a IA, como:

* Desenvolvedor Front-End Sênior
* Engenheiro de Dados
* DBA Sênior

### Contexto

Fornece informações detalhadas sobre o cenário e os objetivos do projeto.

### Chain-of-Thought (CoT)

Estratégia que orienta a IA a resolver um problema passo a passo antes de gerar a solução final.

### Zero-Shot

Solicitação direta sem exemplos prévios.

### Few-Shot

Utilização de exemplos para orientar a geração de respostas.

---

## Como Executar o Projeto

### Landing Page

Abrir o arquivo:

```bash
index.html
```

ou executar utilizando a extensão Live Server no Visual Studio Code.

### Script Python

Instalar a biblioteca Pandas:

```bash
pip install pandas
```

Executar:

```bash
python relatorio.py
```

### Consultas SQL

Executar as consultas presentes no arquivo `consultas.sql` em um banco de dados compatível com SQL.

---

## Conclusão

A atividade permitiu aplicar conceitos fundamentais de Engenharia de Prompt para geração de código, documentação e consultas SQL utilizando Inteligência Artificial Generativa.

O projeto demonstrou como técnicas como Persona, Contexto e Chain-of-Thought podem aumentar a qualidade dos resultados produzidos pela IA.
