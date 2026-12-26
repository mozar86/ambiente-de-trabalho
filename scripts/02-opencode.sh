#!/usr/bin/env bash
# Etapa 2 — OpenCode: o agente de código que roda no terminal.
# Método oficial (opencode.ai/docs): script de instalação do próprio projeto,
# que coloca o programa em ~/.opencode/bin, sem sudo.
# Pode rodar de novo: se já estiver instalado, ele só mostra a versão.
set -u

echo "== Etapa 2: OpenCode =="
echo
echo "O OpenCode é o codificador: ele lê e edita os arquivos do projeto"
echo "e executa comandos no terminal. Já vem com modelos gratuitos embutidos,"
echo "sem conta e sem cartão."
echo

# Garante que ~/.opencode/bin entra no PATH desta sessão e das próximas.
export PATH="$HOME/.opencode/bin:$PATH"

if command -v opencode >/dev/null 2>&1; then
  echo "OpenCode já está instalado: $(opencode --version 2>/dev/null | head -n 1)"
else
  echo "Vou baixar e rodar o instalador oficial: https://opencode.ai/v2/install"
  echo "Ele instala só na sua pasta pessoal (~/.opencode), sem pedir senha de administrador."
  read -r -p "Continuar? (s/n) " RESP
  if [ "$RESP" != "s" ] && [ "$RESP" != "S" ]; then
    echo "Tudo bem, nada foi instalado. Rode esta etapa de novo quando quiser."
    exit 0
  fi
  curl -fsSL https://opencode.ai/v2/install | bash || {
    echo "ERRO: a instalação falhou. Copie a saída acima e cole para o Muse revisar."
    exit 1
  }
  hash -r
fi

# Se o instalador não colocou o caminho no ~/.bashrc, adiciona uma vez só.
LINHA='export PATH="$HOME/.opencode/bin:$PATH"'
if ! grep -qF '.opencode/bin' "$HOME/.bashrc" 2>/dev/null; then
  echo "$LINHA" >> "$HOME/.bashrc"
  echo "Adicionei o OpenCode ao PATH no ~/.bashrc (vale para os próximos terminais)."
fi

echo
if command -v opencode >/dev/null 2>&1; then
  echo "Teste rápido: $(opencode --version 2>/dev/null | head -n 1)"
else
  echo "ERRO: o comando opencode ainda não foi encontrado."
  echo "Feche este terminal, abra outro e rode: opencode --version"
  echo "Se continuar falhando, cole a saída para o Muse."
  exit 1
fi

echo
echo "== Resumo da Etapa 2 =="
echo "OpenCode instalado e respondendo no terminal."
echo "Para conhecer: abra um terminal novo, entre numa pasta de projeto e rode: opencode"
echo "Dentro dele, /models troca o modelo e /connect liga um provedor com chave (Etapa 3)."
echo "Próxima etapa: bash scripts/03-chaves-gratuitas.sh"
