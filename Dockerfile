# Abre o caderno do minicurso no JupyterLab, na porta 8888.
FROM python:3.15-slim
RUN pip install --no-cache-dir pandas openpyxl ipykernel jupyterlab \
  && useradd --create-home app
USER app
WORKDIR /home/app/minicurso
COPY --chown=app *.ipynb *.xlsx ./
EXPOSE 8888
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser"]
