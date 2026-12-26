#!/usr/bin/env bash
# Etapa 6 (estudo, opcional) — utilidades leves e conferência para os
# próximos estudos. Nada aqui é necessário para começar a trabalhar.
# Pode rodar de novo: o que já existe, ele pula.
set -u

echo "== Etapa 6 (estudo, opcional) =="
echo

# yt-dlp: baixar aulas e materiais pelo terminal (respeitando direitos autorais).
echo "-- yt-dlp --"
if command -v yt-dlp >/dev/null 2>&1; then
  echo "yt-dlp já está instalado: $(yt-dlp --version 2>/dev/null | head -n 1)"
else
  read -r -p "Instalar o yt-dlp (baixar aulas/materiais pelo terminal)? (s/n) " RESP
  if [ "$RESP" = "s" ] || [ "$RESP" = "S" ]; then
    if command -v pipx >/dev/null 2>&1; then
      pipx install yt-dlp || echo "ERRO ao instalar com pipx. Cole a saída para o Muse."
    elif command -v python3 >/dev/null 2>&1; then
      python3 -m pip install --user -U yt-dlp || echo "ERRO ao instalar com pip. Cole a saída para o Muse."
    else
      echo "Python não encontrado. Rode a Etapa 1 e cole a saída para o Muse."
    fi
  else
    echo "Pulado."
  fi
fi
echo

# Conferência para multiagentes (Mastra pede Node 22.13 ou mais novo).
echo "-- Conferência para estudos futuros --"
if command -v node >/dev/null 2>&1; then
  echo "Node: $(node -v)  (Mastra, o framework multiagente em TypeScript, pede Node 22.13+)"
else
  echo "Node não encontrado."
fi
echo "Multiagentes (Mastra, CrewAI, LangGraph) entram depois, um de cada vez,"
echo "quando o essencial estiver rodando. Não instale os três juntos."
echo

echo "== Resumo da Etapa 6 =="
echo "Utilidades de estudo conferidas. O ambiente essencial já está pronto"
echo "nas Etapas 1 a 4; Ollama (5) e esta etapa são opcionais."
echo "Cole a saída das etapas para o Muse e a gente começa o primeiro projeto."
