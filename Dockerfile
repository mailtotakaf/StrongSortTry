FROM ubuntu:22.04

# 環境変数設定
ENV DEBIAN_FRONTEND=noninteractive

# パッケージリストの更新
RUN apt-get update && apt-get upgrade -y

# 必要なパッケージのインストール
RUN apt-get install -y \
    sudo \
    wget \
    curl \
    git \
    unzip \
    nano \
    software-properties-common \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Python 3.10 は Ubuntu 22.04 に標準搭載されている
RUN apt-get update && \
    apt-get install -y \
    python3.10 \
    python3.10-dev \
    python3.10-venv \
    python3-pip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Python のデフォルトバージョンを 3.10 に設定
RUN ln -sf /usr/bin/python3.10 /usr/bin/python && ln -sf /usr/bin/pip3 /usr/bin/pip

# Colab でよく使われる Python ライブラリをインストール
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir \
    numpy \
    scipy \
    pandas \
    matplotlib \
    seaborn \
    scikit-learn \
    tensorflow \
    torch torchvision torchaudio \
    # jupyterlab \
    ipython \
    ipywidgets \
    tqdm \
    opencv-python-headless \
    requests \
    beautifulsoup4 \
    plotly \
    sympy \
    networkx \
    pillow \
    && rm -rf /root/.cache/pip

# 追加
RUN python -m pip install moviepy

# Jupyter Notebook のポートを開放
EXPOSE 8888

# JupyterLab を起動
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
