#!/usr/bin/env bash
# Etapa 1 — Base: conferir a máquina e instalar o mínimo (git, curl, unzip).
# Não instala nada pesado. Pode rodar de novo: o que já existe, ele pula.
set -u

echo "== Etapa 1: base do ambiente =="
echo

echo "-- Sua máquina --"
free -h | awk 'NR==2 {print "Memória RAM total: " $2 " (livre agora: " $7 ")"}'
df -h "$HOME" | awk 'NR==2 {print "Espaço livre no disco: " $4 " de " $2}'
echo

echo "-- Programas básicos --"
for prog in git curl unzip node npm python3; do
  if command -v "$prog" >/dev/null 2>&1; then
    echo "OK   $prog -> $($prog --version 2>/dev/null | head -n 1)"
  else
    echo "FALTA $prog"
  fi
done
echo

# Instala só o que falta entre git/curl/unzip, pedindo confirmação antes do sudo.
FALTANDO=""
for prog in git curl unzip; do
  command -v "$prog" >/dev/null 2>&1 || FALTANDO="$FALTANDO $prog"
done

if [ -n "$FALTANDO" ]; then
  echo "Faltam estes programas básicos:$FALTANDO"
  read -r -p "Instalar agora com sudo apt? (s/n) " RESP
  if [ "$RESP" = "s" ] || [ "$RESP" = "S" ]; then
    sudo apt update && sudo apt install -y $FALTANDO || {
      echo "ERRO: a instalação falhou. Copie a saída acima e cole para o Muse revisar."
      exit 1
    }
  else
    echo "Tudo bem, nada foi instalado. Rode esta etapa de novo quando quiser."
  fi
else
  echo "git, curl e unzip já estão instalados. Nada a fazer aqui."
fi
echo

# Node: só confere e avisa. A instalação do Node fica para você decidir com o Muse.
if command -v node >/dev/null 2>&1; then
  NODE_MAIOR=$(node -v | sed 's/^v//' | cut -d. -f1)
  if [ "$NODE_MAIOR" -ge 20 ] 2>/dev/null; then
    echo "Node $(node -v): versão boa para os projetos."
  else
    echo "Node $(node -v): versão antiga. Para os projetos, o ideal é Node 20 ou mais novo."
    echo "Não instalei nada agora. Cole esta saída para o Muse e a gente decide o melhor caminho."
  fi
else
  echo "Node não encontrado. Ele é necessário para os projetos (React/Nest)."
  echo "Não instalei nada agora. Cole esta saída para o Muse e a gente decide o melhor caminho."
fi

echo
echo "== Resumo da Etapa 1 =="
echo "Conferi memória, disco e programas básicos."
echo "Confira: se apareceu algum FALTA ou aviso de Node antigo, cole a saída inteira para o Muse."
echo "Se está tudo OK, a próxima etapa é: bash scripts/02-opencode.sh"
