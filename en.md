<div align="center">

# Pandas Workshop

_Pandas in practice: using Python for data analysis._

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)
[![License MIT](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)](LICENSE)

[🇧🇷 Português](README.md) | 🇺🇸 English

</div>

## About

Files used in an introductory **pandas** workshop taught by **Davi Reis Furtado** and **Gabriel de Almeida Dias**. The goal is to present the main concepts and commands of **pandas**, a library widely used for data analysis in Python. All the material is in Portuguese.

It was taught at the 13th Mostra do Conhecimento at IFF Bom Jesus do Itabapoana, in 2025.

![Workshop notebook open in Jupyter, with a sales DataFrame](docs/capa.webp)

## Features

- Notebook with ready-to-run examples.
- Spreadsheets to practice reading, cleaning and joining data.
- Class slides.
- Summary of the main commands in the README.

## Installation

```bash
git clone https://github.com/davi-furtado/minicurso-pandas.git
cd minicurso-pandas
```

### Tools

- Python 3.15 or later
- Visual Studio Code, with the Jupyter Notebook extension and, optionally, Office Viewer to open `.xlsx` files

### Python libraries

Create a virtual environment with `venv` and activate it:

```bash
python -m venv .venv

# Windows
.venv\Scripts\activate

# Linux or macOS
source .venv/bin/activate
```

With the environment active, install the libraries with `pip`:

```bash
pip install pandas openpyxl ipykernel
```

### With Docker

Instead of the steps above, with [Docker](https://docs.docker.com/get-started/get-docker/) installed, run this in the project folder:

```bash
docker build -t minicurso-pandas .
docker run --rm -p 8888:8888 -v "${PWD}:/home/app/minicurso" minicurso-pandas
```

Open the address with `127.0.0.1:8888` shown in the terminal and then, in JupyterLab, the file `cartilha.ipynb`. Your changes stay in your folder.

## Usage

1. Open the folder in VS Code and the `cartilha.ipynb` file.
2. Select the `.venv` environment as the notebook kernel.
3. Run the cells in order, following the slides.

## Workshop content

1. Introduction to pandas
2. Creating DataFrames
3. Reading and writing files
4. Viewing data
5. Selecting data
6. Indexing with `.loc`
7. Cleaning data
8. Handling DataFrames: concatenating, merging and grouping
9. A useful tip about `inplace=True`

The full content, with code, is in the [Portuguese README](README.md#conteúdo-do-minicurso).

## Development

### Structure

Generated with [PyleTree](https://github.com/davi-furtado/pyletree) (`pyletree -git -d -n`); the comments were added by hand:

```text
minicurso-pandas/
├── docs/
│   └── capa.webp
├── .dockerignore
├── .editorconfig
├── .gitattributes
├── cartilha.ipynb        # notebook with the class examples
├── Dockerfile            # Docker image
├── en.md
├── ex_ffill().xlsx       # spreadsheet used in the examples
├── gerentes.xlsx         # spreadsheet used in the examples
├── LICENSE
├── README.md             # this README in Portuguese
├── slides.pptx           # class slides
├── vendas.xlsx           # spreadsheet used in the examples
└── vendas_dezembro.xlsx  # spreadsheet used in the examples
```

## Release history

There are no published releases yet. Every change is in the [commit history](https://github.com/davi-furtado/minicurso-pandas/commits/main).

## Contributing

Found a bug or have an idea? Open an [issue](https://github.com/davi-furtado/minicurso-pandas/issues). To send a change:

1. [Fork](https://github.com/davi-furtado/minicurso-pandas/fork) the repository.
2. Create a branch: `git checkout -b my-change`.
3. Commit your change: `git commit -m "Describe the change"`.
4. Push the branch: `git push origin my-change`.
5. Open a pull request.

## Authors

- [Davi Reis Furtado](https://github.com/davi-furtado)
- Gabriel de Almeida Dias

## License

Distributed under the MIT license. See the [LICENSE](LICENSE) file.
