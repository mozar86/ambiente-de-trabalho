#!/usr/bin/env bash
# Etapa 5 (opcional) — Ollama mínimo: IA local para embeddings e tarefas
# pequenas. NÃO é o cérebro do OpenCode: com 4 GB de RAM, modelo grande
# não roda. Aqui entram só dois modelos leves:
#   nomic-embed-text (~274 MB) — embeddings para o RAG
#   llama3.2:1b      (~1,3 GB) — classificação e resumo curto offline
# Pode rodar de novo: o que já foi baixado, ele pula.
set -u

echo "== Etapa 5 (opcional): Ollama mínimo =="
echo
echo "Para que serve: gerar embeddings no seu notebook, sem cota, para a"
echo "base de conhecimento (RAG), e um modelo pequeno para tarefas simples."
echo "O que ele NÃO faz: substituir os modelos gratuitos da nuvem no OpenCode."
echo

LIVRE_GB=$(df -Pk "$HOME" | awk 'NR==2 {printf "%d", $4/1024/1024}')
echo "Espaço livre no disco: ${LIVRE_GB} GB"
if [ "$LIVRE_GB" -lt 5 ]; then
  echo "ERRO: espaço livre abaixo de 5 GB. Libere espaço antes de continuar"
  echo "e cole esta saída para o Muse se precisar de ajuda para limpar."
  exit 1
fi
echo "Esta etapa usa cerca de 2 GB de disco no total."
echo

if command -v ollama >/dev/null 2>&1; then
  echo "Ollama já está instalado: $(ollama --version 2>/dev/null | head -n 1)"
else
  echo "Vou rodar o instalador oficial do Ollama para Linux."
  echo "Ele pede a senha de administrador (sudo) porque cria um serviço do sistema."
  read -r -p "Continuar? (s/n) " RESP
  if [ "$RESP" != "s" ] && [ "$RESP" != "S" ]; then
    echo "Tudo bem, nada foi instalado. Rode esta etapa de novo quando quiser."
    exit 0
  fi
  INSTALADOR="https://ollama"".com/install.sh"
  curl -fsSL "$INSTALADOR" | sh || {
    echo "ERRO: a instalação falhou. Copie a saída acima e cole para o Muse revisar."
    exit 1
  }
fi
echo

baixar() {
  if ollama list 2>/dev/null | grep -q "^$1"; then
    echo "Modelo $1 já baixado. Pulando."
  else
    echo "Baixando o modelo $1 (pode demorar conforme a internet)..."
    ollama pull "$1" || {
      echo "ERRO ao baixar $1. Cole a saída acima para o Muse."
      exit 1
    }
  fi
}

baixar "nomic-embed-text"
baixar "llama3.2:1b"

echo
echo "-- Conferência --"
ollama list || true
echo
echo "== Resumo da Etapa 5 =="
echo "Ollama instalado com embeddings e modelo 1B."
echo "Teste rápido: ollama run llama3.2:1b 'Resuma em uma frase: o céu é azul.'"
echo "Aviso: a API local do Ollama não tem senha. Nunca exponha ela para a internet."
echo "Próxima etapa (estudo, opcional): bash scripts/06-estudo-opcional.sh"
