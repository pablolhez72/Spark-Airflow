# Dockerfile para la imagen de Jupyter Lab con librerías de ML/AI
FROM jupyter/pyspark-notebook:latest 
#FROM pyspark-custom:latest

USER root

# Instala dependencias del sistema necesarias para algunas librerías
RUN apt-get update && apt-get install -y \
    build-essential \
    libsm6 \
    libxext6 \
    libxrender1 \
    libhdf5-dev \
    libpq-dev \
    # ✨✨ AGREGAR LAS DEPENDENCIAS CLAVE PARA DLIB/FACE-RECOGNITION ✨✨
    cmake \
    libopenblas-dev \
    liblapack-dev \
    libboost-all-dev \
    # Fin de las dependencias clave
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Vuelve al usuario no-root 'jovyan' para la instalación de pip
USER jovyan

# Instala todos los paquetes solicitados (el resto del código es el mismo)
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir \
        matplotlib seaborn numpy pandas \
        scikit-learn imbalanced-learn xgboost \
        pycaret[full] \
        beautifulsoup4 \
        face-recognition \
        "fastapi[all]" \
        python-telegram-bot \
        openai \
        python-dotenv \
        hupper \
        tensorflow torch torchvision torchaudio

#Activa en jupiter Labs las ayudas con comandos
RUN /opt/conda/bin/python3 -m pip install --user python-lsp-server[all]
RUN export PATH=/opt/conda/bin:$PATH
RUN python3 -m pip install --user python-lsp-server[all]
RUN pip install --upgrade nbdime jupyter-dash
RUN pip uninstall jupyterlab-dash
RUN pip install jupyter-dash
RUN pip install jupyterlab-lsp python-lsp-server[all]
RUN pip install ipykernel
RUN python -m ipykernel install --user
RUN jupyter lab build

