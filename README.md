<div align="center">

# Minicurso de Pandas

_Pandas na prática: usando Python para análise de dados._

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)
[![Licença MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-green?style=for-the-badge)](LICENSE)

🇧🇷 Português | [🇺🇸 English](en.md)

</div>

## Sobre

Este repositório contém os arquivos utilizados no minicurso de introdução ao **Pandas**, ministrado por **Davi Reis Furtado** e **Gabriel de Almeida Dias**. O objetivo é apresentar os principais conceitos e comandos da biblioteca **Pandas**, amplamente utilizada para análise de dados em Python.

Foi dado na XIII Mostra do Conhecimento do IFF Bom Jesus do Itabapoana, em 2025.

![Caderno do minicurso aberto no Jupyter, com um DataFrame de vendas](docs/capa.webp)

## Funcionalidades

- Caderno com exemplos prontos para executar.
- Planilhas para praticar leitura, limpeza e junção de dados.
- Slides da aula.
- Resumo dos principais comandos neste README.

## Instalação

```bash
git clone https://github.com/davi-furtado/minicurso-pandas.git
cd minicurso-pandas
```

### Ferramentas

- Python 3.15 ou superior
- Visual Studio Code

### Extensões para VS Code

- Jupyter Notebook (possibilita manipular _Jupyter Notebooks_ [arquivos `.ipynb`])
- Office Viewer (opcional, possibilita visualizar arquivos `.xlsx` e `.xls`)

### Bibliotecas Python

- `pandas`
- `openpyxl`
- `ipykernel` (permite rodar o caderno no VS Code)

Crie um ambiente virtual com o `venv` e ative:

```bash
python -m venv .venv

# Windows
.venv\Scripts\activate

# Linux ou macOS
source .venv/bin/activate
```

Com o ambiente ativo, instale as bibliotecas com o `pip`:

```bash
pip install pandas openpyxl ipykernel
```

### Com Docker

Em vez dos passos acima, com o [Docker](https://docs.docker.com/get-started/get-docker/) instalado, rode na pasta do projeto:

```bash
docker build -t minicurso-pandas .
docker run --rm -p 8888:8888 -v "${PWD}:/home/app/minicurso" minicurso-pandas
```

Abra o endereço com `127.0.0.1:8888` que aparece no terminal e, no JupyterLab, o arquivo `cartilha.ipynb`. As mudanças ficam na sua pasta.

## Como usar

1. Abra a pasta no VS Code e o arquivo `cartilha.ipynb`.
2. Selecione o ambiente `.venv` como kernel do caderno.
3. Execute as células na ordem, acompanhando os slides.

## Conteúdo do minicurso

### 1. Introdução ao Pandas

- Importar a biblioteca _pandas_ e dando o apelido _pd_
  ```python
  import pandas as pd
  ```

### 2. Criação de DataFrames

- A partir de um dicionário
  ```python
  df = pd.DataFrame(dict)
  ```
- DataFrame vazio
  ```python
  df = pd.DataFrame()
  ```
- DataFrame vazio com colunas definidas
  ```python
  df = pd.DataFrame(columns=['column_x', 'column_y'])
  ```

### 3. Leitura e Escrita de Arquivos

- Ler arquivos Excel
  ```python
  pd.read_excel('file.xlsx')
  ```
- Exportar para Excel
  ```python
  df.to_excel('file_name.xlsx', index=False)
  ```

### 4. Visualização de Dados

- Exibir DataFrame no terminal
  ```python
  print(df)
  ```
- Exibir DataFrame formatado (só no Jupyter Notebook)
  ```python
  display(df)
  ```
- Ver as primeiras linhas
  ```python
  df.head(n=5)  # n é opcional, o padrão é 5
  ```
- Ver as últimas linhas
  ```python
  df.tail(n=5)  # n é opcional, o padrão é 5
  ```
- Ver dimensões do DataFrame
  ```python
  df.shape  # tupla com (altura, largura)
  df.shape[0]  # altura
  df.shape[1]  # largura
  ```
- Estatísticas descritivas
  ```python
  df.describe()
  ```

### 5. Seleção de Dados

- Selecionar uma coluna
  ```python
  df['column']
  ```
- Selecionar múltiplas colunas
  ```python
  df[['column_x', 'column_y']]
  ```
- Média dos valores de uma coluna
  ```python
  df['column'].mean()
  ```
- Valores únicos em uma coluna
  ```python
  df['column'].unique()
  ```
- Contagem de valores únicos em uma coluna
  ```python
  df['column'].nunique()
  ```
- Valores únicos e suas frequências em uma coluna
  ```python
  df['column'].value_counts()
  ```

### 6. Indexação com `.loc`

- Selecionar uma linha específica
  ```python
  df.loc[index]
  ```
- Selecionar um intervalo de linhas
  ```python
  df.loc[start_index:end_index]
  ```
- Selecionar célula específica
  ```python
  df.loc[index, 'column']
  ```
- Selecionar linha com colunas específicas
  ```python
  df.loc[index, ['column_x', 'column_y']]
  ```
- Selecionar com condição
  ```python
  df.loc[df['column'] == value]
  ```
- Selecionar coluna com condição
  ```python
  df.loc[df['column_x'] == value, 'column_y']
  ```
- Selecionar múltiplas colunas com condição
  ```python
  df.loc[df['column_x'] == value, ['column_y', 'column_z']]
  ```

### 7. Limpeza de Dados

- Remover linhas duplicadas
  ```python
  df.drop_duplicates(inplace=True)
  ```
- Substituir valores
  ```python
  df.replace(old, new, inplace=True)  # do DataFrame em geral
  df['column'].replace(old, new, inplace=True)  # de uma parte do DataFrame selecionada
  ```
- Remover linhas ou colunas
  ```python
  df.drop(index, axis=0, inplace=True)  # remove linha - axis é opcional, o padrão é 0
  df.drop('column', axis=1, inplace=True)  # remove coluna
  ```
- Tratar valores ausentes (`None`)
  ```python
  df.dropna(how='all', axis=1, inplace=True)  # remove colunas totalmente vazias
  df.dropna(how='any', inplace=True)  # remove linhas com pelo menos um valor vazio - Nesse caso 'how' é opcional, pois o padrão já é 'any'
  df['column'].fillna(value, inplace=True)  # preenche valores vazios com 'value'
  df.ffill(inplace=True)  # Preenche com o valor anterior
  ```

### 8. Manipulação de DataFrames

- Juntar/concatenar DataFrames
  ```python
  new_df = pd.concat([df1, df2], ignore_index=True)
  ```
- Mesclar DataFrames _parecidos_
  ```python
  df_merged = df1.merge(df2)
  ```
- Agrupar dados
  ```python
  grouped_x = df[['column_x', 'column_y']].groupby('column_x').function()  # alguns exemplos de .function() possíveis são: .sum()/.mean()/.max()/.min()
  ```

### 9. Dica útil

Muitas funções do Pandas aceitam o argumento `inplace=True`, que aplica a modificação diretamente no DataFrame, sem precisar reatribuir

## Desenvolvimento

### Estrutura

Gerada com o [PyleTree](https://github.com/davi-furtado/pyletree) (`pyletree -git -d -n`); os comentários foram acrescentados à mão:

```text
minicurso-pandas/
├── docs/
│   └── capa.webp
├── .dockerignore
├── .editorconfig
├── .gitattributes
├── cartilha.ipynb        # caderno com os exemplos da aula
├── Dockerfile            # imagem Docker
├── en.md                 # este README em inglês
├── ex_ffill().xlsx       # planilha usada nos exemplos
├── gerentes.xlsx         # planilha usada nos exemplos
├── LICENSE
├── README.md
├── slides.pptx           # slides da aula
├── vendas.xlsx           # planilha usada nos exemplos
└── vendas_dezembro.xlsx  # planilha usada nos exemplos
```

## Histórico de versões

Ainda não há versões publicadas. Todas as mudanças estão no [histórico de commits](https://github.com/davi-furtado/minicurso-pandas/commits/main).

## Como contribuir

Encontrou um erro ou tem uma ideia? Abra uma [issue](https://github.com/davi-furtado/minicurso-pandas/issues). Para enviar uma mudança:

1. Faça um [fork](https://github.com/davi-furtado/minicurso-pandas/fork) do repositório.
2. Crie um branch: `git checkout -b minha-mudanca`.
3. Faça o commit: `git commit -m "Descreva a mudança"`.
4. Envie o branch: `git push origin minha-mudanca`.
5. Abra um pull request.

## Autores

- [Davi Reis Furtado](https://github.com/davi-furtado)
- Gabriel de Almeida Dias

## Licença

Distribuído sob a licença MIT. Veja o arquivo [LICENSE](LICENSE).
