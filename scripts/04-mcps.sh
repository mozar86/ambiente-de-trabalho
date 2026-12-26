#!/usr/bin/env bash
# Etapa 4 — MCPs do OpenCode, um de cada vez: Context7, GitHub (somente
# leitura) e Playwright. MCP é um "plugue" que dá ferramentas novas ao
# agente. Cada um consome um pouco do contexto do modelo, por isso a
# regra é: um de cada vez, conferir, só depois o próximo.
# Pode rodar de novo: servidor já configurado é pulado.
set -u
export PATH="$HOME/.opencode/bin:$PATH"

echo "== Etapa 4: MCPs do OpenCode =="
echo

if ! command -v opencode >/dev/null 2>&1; then
  echo "ERRO: OpenCode não encontrado. Rode antes: bash scripts/02-opencode.sh"
  exit 1
fi

# Carrega as chaves da Etapa 3, se existirem.
[ -f "$HOME/.config/ambiente-de-trabalho/chaves.env" ] && . "$HOME/.config/ambiente-de-trabalho/chaves.env"

ja_configurado() {
  opencode mcp list 2>/dev/null | grep -qi "$1"
}

confirmar() {
  read -r -p "$1 (s/n) " RESP
  [ "$RESP" = "s" ] || [ "$RESP" = "S" ]
}

# --- 1) Context7: documentação atual das bibliotecas -----------------------
echo "-- 1 de 3: Context7 --"
echo "Entrega ao agente a documentação atual de React, Nest etc.,"
echo "para ele não inventar função que não existe. Servidor remoto oficial."
if ja_configurado "context7"; then
  echo "Context7 já está configurado. Pulando."
elif confirmar "Adicionar o Context7 (vale para todos os projetos)?"; then
  opencode mcp add context7 --global --url https://mcp.context7.com/mcp || {
    echo "ERRO ao adicionar o Context7. Cole a saída acima para o Muse."
    exit 1
  }
else
  echo "Pulado."
fi
echo

# --- 2) GitHub somente leitura ---------------------------------------------
echo "-- 2 de 3: GitHub (somente leitura) --"
echo "O agente consulta seus repositórios sem poder alterar nada."
echo "Precisa de um token fino do GitHub, só de leitura:"
echo "  https://github.com/settings/personal-access-tokens/new"
echo "  Limite aos repositórios dos projetos e marque só leitura"
echo "  (Contents, Issues e Pull requests: Read-only). Validade curta."
if ja_configurado "github"; then
  echo "GitHub já está configurado. Pulando."
elif confirmar "Adicionar o GitHub somente leitura agora?"; then
  if [ -z "${GITHUB_MCP_TOKEN:-}" ]; then
    read -r -s -p "Cole o token fino do GitHub (não aparece na tela): " GITHUB_MCP_TOKEN
    echo
  fi
  if [ -z "${GITHUB_MCP_TOKEN:-}" ]; then
    echo "Sem token, pulei o GitHub. Rode esta etapa de novo quando tiver o token."
  else
    # Guarda o token junto das outras chaves, fora do repositório.
    ARQUIVO="$HOME/.config/ambiente-de-trabalho/chaves.env"
    grep -v "^export GITHUB_MCP_TOKEN=" "$ARQUIVO" > "$ARQUIVO.tmp" 2>/dev/null || true
    mv "$ARQUIVO.tmp" "$ARQUIVO"
    printf 'export GITHUB_MCP_TOKEN=%s\n' "$GITHUB_MCP_TOKEN" >> "$ARQUIVO"
    chmod 600 "$ARQUIVO"
    # A configuração guarda só a referência {env:...}, nunca o token em si.
    opencode mcp add github --global --url https://api.githubcopilot.com/mcp/readonly \
      --header 'Authorization=Bearer {env:GITHUB_MCP_TOKEN}' || {
      echo "ERRO ao adicionar o GitHub. Cole a saída acima para o Muse."
      exit 1
    }
  fi
else
  echo "Pulado."
fi
echo

# --- 3) Playwright: navegador de verdade para testar os sites ---------------
echo "-- 3 de 3: Playwright --"
echo "O agente abre um navegador real e testa seus sites como um usuário:"
echo "clicar, preencher o formulário, conferir o que quebrou."
echo "Aviso de memória: navegador + OpenCode comem boa parte dos 4 GB."
echo "Feche o resto antes de usar."
if ja_configurado "playwright"; then
  echo "Playwright já está configurado. Pulando."
elif confirmar "Adicionar o Playwright?"; then
  opencode mcp add playwright --global -- npx -y @playwright/mcp@latest || {
    echo "ERRO ao adicionar o Playwright. Cole a saída acima para o Muse."
    exit 1
  }
else
  echo "Pulado."
fi
echo

echo "-- Conferência --"
opencode mcp list || true
echo
echo "== Resumo da Etapa 4 =="
echo "Na lista acima, cada servidor deve aparecer como conectado (connected)."
echo "Se algum pedir autenticação, abra o OpenCode e rode /mcps para entrar."
echo "Cole a lista para o Muse conferir com você."
echo "Próxima etapa (opcional): bash scripts/05-ollama-minimo.sh"
