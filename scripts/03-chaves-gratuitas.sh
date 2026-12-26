#!/usr/bin/env bash
# Etapa 3 — Chaves gratuitas de reserva (Gemini, OpenRouter, Groq).
# Este script NÃO cria conta nenhuma. Ele mostra onde criar cada chave,
# pede para você colar (sem mostrar na tela) e guarda num arquivo fora
# do repositório, com permissão só sua. Chave nunca vai para o GitHub.
# Pode rodar de novo: chave já guardada é mantida, a menos que você cole outra.
set -u

PASTA="$HOME/.config/ambiente-de-trabalho"
ARQUIVO="$PASTA/chaves.env"
mkdir -p "$PASTA"
touch "$ARQUIVO"
chmod 600 "$ARQUIVO"

echo "== Etapa 3: chaves gratuitas de reserva =="
echo
echo "O OpenCode já funciona com os modelos gratuitos embutidos."
echo "Estas três chaves são reserva para quando o modelo gratuito limitar,"
echo "e também servem para o Hermes parar de bater no teto."
echo "Todas são gratuitas e nenhuma pede cartão de crédito."
echo
echo "Onde criar cada uma (abra no navegador, entre com sua conta e gere a chave):"
echo "  1) Gemini (Google AI Studio): https://aistudio.google.com/apikey"
echo "  2) OpenRouter:                https://openrouter.ai/keys"
echo "  3) Groq:                      https://console.groq.com/keys"
echo
echo "Regra de ouro: chave é senha. Não cole em conversa, não coloque em"
echo "repositório, não mande para ninguém. Aqui ela fica só no seu notebook,"
echo "em $ARQUIVO, que nenhum script envia para lugar nenhum."
echo

guardar() {
  # $1 = nome da variável, $2 = nome amigável
  if grep -q "^export $1=." "$ARQUIVO" 2>/dev/null; then
    echo "$2: já existe uma chave guardada."
    read -r -p "  Quer trocar por uma nova? (s/n) " RESP
    [ "$RESP" = "s" ] || [ "$RESP" = "S" ] || { echo "  Mantida a chave atual."; return; }
  fi
  read -r -s -p "Cole a chave do $2 (não aparece na tela; Enter vazio pula): " CHAVE
  echo
  if [ -z "$CHAVE" ]; then
    echo "  Pulado. Você pode rodar esta etapa de novo depois."
    return
  fi
  # Remove a linha antiga da mesma variável e grava a nova.
  grep -v "^export $1=" "$ARQUIVO" > "$ARQUIVO.tmp" 2>/dev/null || true
  mv "$ARQUIVO.tmp" "$ARQUIVO"
  printf 'export %s=%s\n' "$1" "$CHAVE" >> "$ARQUIVO"
  chmod 600 "$ARQUIVO"
  echo "  Chave do $2 guardada."
}

guardar GEMINI_API_KEY "Gemini"
guardar OPENROUTER_API_KEY "OpenRouter"
guardar GROQ_API_KEY "Groq"

# Faz o terminal carregar as chaves automaticamente, uma vez só.
LINHA="[ -f \"$ARQUIVO\" ] && . \"$ARQUIVO\""
if ! grep -qF "ambiente-de-trabalho/chaves.env" "$HOME/.bashrc" 2>/dev/null; then
  echo "$LINHA" >> "$HOME/.bashrc"
  echo
  echo "Configurei o terminal para carregar as chaves ao abrir (~/.bashrc)."
fi

echo
echo "== Resumo da Etapa 3 =="
echo "Chaves guardadas em: $ARQUIVO (só você lê esse arquivo)."
grep -c "^export" "$ARQUIVO" | awk '{print "Quantidade de chaves guardadas: " $1}'
echo "Feche e abra o terminal para as chaves valerem nas próximas etapas."
echo "Próxima etapa: bash scripts/04-mcps.sh"
