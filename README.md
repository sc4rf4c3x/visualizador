# 🔥 Projeto Final 1.4 — Pipeline de Processamento de Dados  
### 🐧 Linux • 🛠️ Shell Script • 🔍 grep • 🧩 awk • ✂️ sed • 🔗 Pipelines

Este projeto faz parte da minha jornada de 50 projetos **Linux + Shell Script + Ferramentas de Processamento de Texto**.  
O objetivo é desenvolver um **processador de logs web**, utilizando apenas comandos de terminal e pipelines poderosos.

---

## 📌 Sumário
- [Sobre o Projeto](#-sobre-o-projeto)
- [Funcionalidades](#-funcionalidades)
- [Fluxo do Script](#-fluxo-do-script)
- [Tecnologias Utilizadas](#-tecnologias-utilizadas)
- [Como Executar](#-como-executar)
- [Saída Esperada](#-saída-esperada)
- [Aprendizados](#-aprendizados)
- [Código Completo](#-código-completo)

---

## 📖 Sobre o Projeto

O **Processador de Logs Web** simula um arquivo `access.log` contendo requisições HTTP e executa análises automáticas usando:

- `grep` para filtragem,
- `awk` para extração e manipulação,
- `sed` para transformação,
- `sort` e `uniq` para agregação,
- e **pipelines** para conectar tudo.

É um mini-pipeline profissional de análise de logs — exatamente como um **SysAdmin** ou **Pentester** faria no mundo real.

---

## ⚙ Funcionalidades

✔ Criar um arquivo `access.log` simulado  
✔ Contar total de requisições  
✔ Filtrar e contar status **200**  
✔ Listar IPs únicos que acessaram  
✔ Mostrar URLs com erro **404**  
✔ Contar métodos **GET** e **POST**  
✔ Detectar IPs com mais de **3 acessos**  
✔ Anonimizar IPs internos com `sed`  
✔ Limpar arquivos temporários automaticamente  

---

## 🔁 Fluxo do Script

```mermaid
flowchart TD
    A[Gerar access.log] --> B[Contar linhas]
    B --> C[Filtro 200]
    C --> D[IPs únicos]
    D --> E[URLs 404]
    E --> F[GETs e POSTs]
    F --> G[IPs com 3+ acessos]
    G --> H[Anonimização com sed]
    H --> I[Remover arquivos temporários]
```

---

## 🧪 Tecnologias Utilizadas

- 🐧 **Linux**
- ⚙️ **Bash / Shell Script**
- 🔍 **grep**
- 🧩 **awk**
- ✂️ **sed**
- 🔗 **Pipelines**
- 🧹 **uniq / sort / wc**

---

## ▶ Como Executar

```bash
chmod +x pipeline.sh
./pipeline.sh
```

---

## 📤 Saída Esperada

Trechos do resultado:

```
=== TOTAL DE REQUISIÇÕES ===
10

=== REQUISIÇÕES COM SUCESSO (200) ===
5

=== IPs QUE ACESSARAM ===
192.168.1.101
192.168.1.105
192.168.1.106
192.168.1.107
...
```

---

## 🧠 Aprendizados

Este projeto reforçou:

- domínio de **grep**, **awk**, **sed** e **sort/uniq**  
- pensamento em **pipelines**  
- manipulação e análise de logs reais  
- técnicas essenciais de automação Linux  
- lógica usada em **SysAdmin**, **DevOps** e **Hacking**  
- boas práticas de scripts (limpeza de temporários, fluxo organizado)  
✔ Finalizado  
🚀 Parte da jornada dos **50 projetos Linux Mastery**
