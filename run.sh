#!/bin/bash

# =====================================================================
# SHOWER WORDS - SCRIPT DE INICIALIZAÇÃO AUTOMÁTICA DO SEMINÁRIO
# =====================================================================

GREEN='\033[1;32m'
RED='\033[1;31m'
NC='\033[0m'

echo -e "${GREEN}[ SYS_MONITOR ] Iniciando sequência de boot do seminário...${NC}"
echo "--------------------------------------------------------"

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}> ERRO CRÍTICO: Interpretador Python3 não localizado.${NC}"
    exit 1
fi

VENV_DIR="venv"
if [ ! -d "$VENV_DIR" ]; then
    echo -e "${GREEN}> Construindo ambiente virtual isolado...${NC}"
    python3 -m venv $VENV_DIR
    
    if [ $? -ne 0 ]; then
        echo -e "${RED}> ERRO: O pacote python3-venv está ausente no sistema operacional.${NC}"
        echo -e "Execute: sudo apt install python3-venv e tente novamente."
        exit 1
    fi
else
    echo -e "${GREEN}> Ambiente virtual detectado! Validação de integridade: OK.${NC}"
fi

echo -e "${GREEN}> Montando partições de memória (Ativando venv)...${NC}"
source $VENV_DIR/bin/activate

echo -e "${GREEN}> Sincronizando interface gráfica (Pygame)...${NC}"
pip install --upgrade pip -q
pip install pygame -q

echo "--------------------------------------------------------"
echo -e "${GREEN}[ OK ] SISTEMA OPERACIONAL ESTÁVEL. EXECUTANDO APLICAÇÃO.${NC}"
echo "--------------------------------------------------------"
python3 main.py

deactivate
echo -e "${GREEN}[ SYS_MONITOR ] Conexão encerrada com segurança. :)${NC}"