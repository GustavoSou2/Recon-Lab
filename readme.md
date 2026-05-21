# Recon Lab Docker

Ambiente Docker baseado em Ubuntu focado em Reconhecimento, Enumeração e Análise Manual para Bug Bounty e Pentest autorizado.

O objetivo deste projeto não é automatizar vulnerabilidades, mas acelerar o processo de descoberta de superfícies de ataque e centralizar ferramentas úteis em um único ambiente portátil e reproduzível.

---

# Filosofia

A maioria dos bugs relevantes não surge de scanners automáticos.

Eles surgem de:

- entendimento da aplicação
- análise de comportamento
- lógica de negócio
- observação manual
- exploração encadeada (exploit chaining)

Este container existe para:

- reduzir setup manual
- padronizar ambiente
- acelerar reconnaissance
- facilitar coleta e filtragem
- manter workflow organizado

---

# Fluxo de Trabalho

O ambiente foi pensado para seguir um ciclo comum em bug bounty:

```text
Mapeamento de subdomínios
        ↓
Descoberta de endpoints
        ↓
Filtragem de superfícies interessantes
        ↓
Análise manual
        ↓
Identificação de comportamentos estranhos
        ↓
Exploit chaining
        ↓
Reporte responsável
```

---

# O que o container possui

## Reconhecimento

Ferramentas para descoberta de ativos:

- subfinder
- amass
- assetfinder
- findomain

Objetivo:
- encontrar subdomínios
- mapear superfícies externas
- identificar serviços expostos

---

## Descoberta de endpoints

Ferramentas:

- gau
- waybackurls
- katana
- hakrawler

Objetivo:
- descobrir endpoints antigos
- encontrar rotas ocultas
- mapear APIs
- identificar parâmetros

---

## HTTP probing

Ferramentas:

- httpx

Objetivo:
- validar hosts ativos
- identificar tecnologias
- coletar status code
- detectar aplicações web vivas

---

## Filtragem e processamento

Ferramentas:

- gf
- jq
- unfurl
- qsreplace
- grep
- ripgrep

Objetivo:
- filtrar superfícies interessantes
- identificar parâmetros vulneráveis
- organizar dados
- acelerar análise manual

---

## Fuzzing e scanners

Ferramentas:

- nuclei
- ffuf
- dalfox

Objetivo:
- automatizar verificações repetitivas
- validar hipóteses
- identificar exposições conhecidas

Importante:
Scanners não substituem análise manual.

---

## Exploração

Ferramentas:

- sqlmap
- curl
- mitmproxy

Objetivo:
- validar comportamento
- reproduzir vulnerabilidades
- explorar cenários específicos

---

# Conceito de Exploit Chain

Exploit chain significa combinar múltiplos comportamentos aparentemente pequenos até gerar impacto real.

Exemplo:

```text
IDOR simples
    +
Token reutilizável
    +
Upload inseguro
    +
SSRF interna
    =
Comprometimento total
```

Muitos reports aceitos surgem exatamente desse processo.

---

# Estrutura Mental do Workflow

## 1. Descobrir ativos

```bash
subfinder -d alvo.com
```

---

## 2. Validar ativos vivos

```bash
subfinder -d alvo.com | httpx
```

---

## 3. Coletar endpoints históricos

```bash
gau alvo.com
```

---

## 4. Fazer crawling

```bash
katana -u https://app.alvo.com
```

---

## 5. Filtrar superfícies interessantes

```bash
cat urls.txt | gf xss
```

---

## 6. Análise manual

A parte mais importante do processo.

O foco normalmente está em:

- autenticação
- autorização
- IDOR
- race condition
- cache poisoning
- upload
- GraphQL
- APIs internas
- SSRF
- lógica de negócio

---

# Build

```bash
docker build -t recon-lab .
```

---

# Execução

```bash
docker run -it --rm \
  -v $(pwd):/workspace \
  recon-lab
```

---

# Objetivos do Projeto

Este ambiente busca:

- produtividade
- portabilidade
- padronização
- aprendizado técnico
- centralização de ferramentas
- rapidez no setup

---

# Aviso Legal

Este projeto deve ser utilizado apenas:

- em ambientes autorizados
- programas de bug bounty
- laboratórios próprios
- plataformas de treinamento
- testes contratados

O uso indevido pode violar leis locais e internacionais.

O usuário é totalmente responsável pela forma como utiliza as ferramentas presentes neste ambiente.

---

# Futuras Melhorias

Possíveis evoluções:

- integração com wordlists
- aliases customizados
- tmux workflow
- automação de pipelines
- dashboards
- integração com Burp Suite
- perfis separados por tipo de alvo
- armazenamento persistente de recon

---

# Objetivo Final

Automação ajuda na velocidade.

Mas os bugs realmente relevantes normalmente surgem de:

- curiosidade
- observação
- entendimento técnico
- análise manual
- persistência

Ferramentas aceleram o processo.

Pensamento crítico encontra o bug.