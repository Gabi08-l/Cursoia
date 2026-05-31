import pandas as pd

try:
    # Leitura do CSV
    df = pd.read_csv("producao_textil.csv")

    print("\n===== DADOS CARREGADOS =====")
    print(df.head())

    # Verificação de valores nulos
    print("\n===== VALORES NULOS =====")
    print(df.isnull().sum())

    # Conversão da data
    df['data'] = pd.to_datetime(df['data'])

    # Relatório por máquina
    print("\n===== PRODUÇÃO POR MÁQUINA =====")
    relatorio_maquina = df.groupby('id_maquina')['pecas_produzidas'].agg(
        ['sum', 'mean', 'max', 'min']
    )
    print(relatorio_maquina)

    # Relatório por turno
    print("\n===== PRODUÇÃO POR TURNO =====")
    relatorio_turno = df.groupby('turno')['pecas_produzidas'].agg(
        ['sum', 'mean', 'max', 'min']
    )
    print(relatorio_turno)

    # Melhor máquina
    melhor_maquina = relatorio_maquina['sum'].idxmax()

    print("\n===== INSIGHTS INDUSTRIAIS =====")
    print(f"Máquina mais produtiva: {melhor_maquina}")
    print(f"Total geral produzido: {df['pecas_produzidas'].sum()} peças")

except FileNotFoundError:
    print("Erro: arquivo CSV não encontrado.")

except Exception as e:
    print(f"Erro inesperado: {e}")