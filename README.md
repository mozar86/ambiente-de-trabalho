# Ambiente de trabalho — instalação em etapas

Guia para montar, pouco a pouco, o ambiente de desenvolvimento no notebook
(Acer Aspire 3, Core i3, 4 GB de RAM, Linux Mint). Um passo de cada vez,
entendendo o que cada um faz. Nada aqui custa dinheiro nem pede cartão.

**Este repositório é público e não contém nenhum segredo.** Suas chaves
ficam só no seu notebook, fora daqui. Nunca cole uma chave em conversa,
nem coloque chave em arquivo de repositório.

## Como funciona

Você roda **uma etapa por vez** no terminal, lê o resumo no fim e cola a
saída para o Muse conferir com você antes de passar para a próxima.
Cada script pode rodar de novo sem quebrar nada: o que já estiver
instalado, ele pula. Nenhum script apaga arquivo. Quando algo precisa da
senha de administrador (sudo), o script pergunta antes.

Para abrir o terminal no Linux Mint: **Ctrl + Alt + T**.

## Passo 1 — baixar este pacote e conferir a máquina

Cole no terminal, uma linha de cada vez:

```bash
cd ~
git clone https://github.com/mozar86/ambiente-de-trabalho.git
cd ambiente-de-trabalho
bash scripts/01-base.sh
```

Se o `git` ainda não existir, instale com `sudo apt install git` e repita.

A Etapa 1 não instala nada pesado: ela confere memória, disco e os
programas básicos (git, curl, Node) e só instala o mínimo que faltar,
pedindo sua confirmação antes. **Cole a saída inteira para o Muse.**

## As etapas, em ordem

### Etapa 1 — Base (`scripts/01-base.sh`)
Confere a máquina e garante git, curl e unzip. Avisa se o Node estiver
antigo ou faltando, sem instalar nada por conta própria.
*Conferir:* nenhum "FALTA" e nenhum aviso de Node. Se houver, cole a saída.

### Etapa 2 — OpenCode (`scripts/02-opencode.sh`)
Instala o OpenCode pelo instalador oficial do projeto (opencode.ai),
na sua pasta pessoal, sem sudo. O OpenCode é o codificador: um agente
que roda no terminal, lê e edita os arquivos do projeto e executa
comandos. Já vem com modelos gratuitos embutidos, sem conta e sem cartão.
*Conferir:* o script mostra a versão instalada. Depois, abra um terminal
novo, entre numa pasta de projeto e rode `opencode` para conhecer.
Dentro dele: `/models` troca o modelo, `/connect` liga um provedor.

### Etapa 3 — Chaves gratuitas de reserva (`scripts/03-chaves-gratuitas.sh`)
Três chaves gratuitas, sem cartão, para quando o modelo gratuito limitar:
Gemini (Google AI Studio), OpenRouter e Groq. O script mostra onde criar
cada uma e guarda o que você colar num arquivo só seu, fora do repositório
(`~/.config/ambiente-de-trabalho/chaves.env`). Chave é senha: não cole em
conversa e não envie para ninguém.

### Etapa 4 — MCPs, um de cada vez (`scripts/04-mcps.sh`)
MCP é um "plugue" que dá ferramentas novas ao agente. Três, nesta ordem:
1. **Context7** — documentação atual das bibliotecas (React, Nest...),
   para o agente não inventar função que não existe.
2. **GitHub somente leitura** — o agente consulta seus repositórios sem
   poder alterar nada. Precisa de um token fino do GitHub, só de leitura;
   o script explica onde criar.
3. **Playwright** — o agente abre um navegador real e testa seus sites
   como um usuário. Pesa na memória: feche o resto antes de usar.

*Conferir:* no fim, a lista de servidores deve mostrar cada um como
conectado. Cole a lista para o Muse.

### Etapa 5 — Ollama mínimo, opcional (`scripts/05-ollama-minimo.sh`)
IA local para embeddings (a base do RAG) e um modelo pequeno de 1B para
tarefas simples offline. Usa cerca de 2 GB de disco e pede sudo uma vez.
**Não é o cérebro do OpenCode**: com 4 GB de RAM, modelo grande não roda;
o trabalho de código continua nos modelos gratuitos da nuvem.

### Etapa 6 — Estudo, opcional (`scripts/06-estudo-opcional.sh`)
Utilidades leves (yt-dlp para baixar aulas) e a conferência para os
estudos de multiagentes (Mastra, CrewAI, LangGraph — um de cada vez,
depois que o essencial estiver rodando).

## Como a gente trabalha junto

O Muse coordena: pesquisa, planejamento, especificação e revisão.
O OpenCode executa no seu notebook. Você é a ponte: cola a especificação
no OpenCode, traz o resultado (ou o erro) de volta para o Muse revisar.
Claude e ChatGPT gratuitos entram como apoio, do mesmo jeito que você
construiu o MacroEdge.

## Avisos honestos

- **Disco:** seu SSD tem 120 GB. As etapas essenciais usam pouco; o
  Ollama usa cerca de 2 GB. A Etapa 1 mostra o espaço livre.
- **Memória:** 4 GB é apertado. OpenCode + navegador + editor ao mesmo
  tempo vai travar. Um programa pesado por vez.
- **Modelos gratuitos têm cota** e podem mudar sem aviso. Por isso a
  Etapa 3 cria reservas em três provedores diferentes.
- **Hermes:** estes scripts não mexem no usuário isolado do Hermes.
  As chaves da Etapa 3 também servem para ele, mas a troca lá é um
  passo separado, com calma.
