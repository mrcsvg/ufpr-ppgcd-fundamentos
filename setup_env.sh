#!/usr/bin/env bash
# Cria (se necessário) e ativa o ambiente virtual do projeto.
#
# Uso (precisa ser com "source" para a ativação valer no seu terminal):
#   source setup_env.sh

PYTHON_VERSION="3.12"   # versão próxima à usada no Colab
VENV_DIR=".venv"

# Garante que o script rode a partir da pasta do projeto
cd "$(dirname "${BASH_SOURCE[0]:-$0}")" || return 1

if [ ! -d "$VENV_DIR" ]; then
    echo ">> Criando ambiente virtual em $VENV_DIR (Python $PYTHON_VERSION)..."
    if command -v uv >/dev/null 2>&1; then
        uv venv --python "$PYTHON_VERSION" "$VENV_DIR" || return 1
    else
        python3 -m venv "$VENV_DIR" || return 1
    fi
fi

echo ">> Ativando ambiente virtual..."
source "$VENV_DIR/bin/activate" || return 1

echo ">> Instalando dependências de requirements.txt..."
if command -v uv >/dev/null 2>&1; then
    uv pip install -r requirements.txt || return 1
else
    pip install --upgrade pip && pip install -r requirements.txt || return 1
fi

echo ">> Pronto: $(python --version) em $VIRTUAL_ENV"
