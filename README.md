# 📚 Exercício de Banco de Dados – ETEC

## 👩‍🏫 Professora: Tuji

### 👨‍🎓 Aluno: [Williamda S.Costa]
### 🏫 Turma: [2°modulo, turma B]
### 📅 Data: 16/03/2026

---

## 📋 Sobre o Projeto

Este repositório contém a solução de um exercício de **Banco de Dados** desenvolvido no curso técnico da **ETEC**, sob orientação da **professora Tuji**.

O exercício consiste em criar um banco de dados relacional para cadastro de clientes, com tabelas de **Estado**, **Cidade** e **Clientes**, incluindo relacionamentos, inserções, atualizações e exclusões.

---

## 🗄️ Estrutura do Banco

- **Estado** – Código, nome, capital e sigla
- **Cidade** – Código, nome e referência ao estado
- **Clientes** – Dados pessoais com referência à cidade e estado

---

## 🚀 Como Executar

```bash
# 1. Clone o repositório
git clone https://github.com/SEU_USUARIO/exercicio-banco-william.git

# 2. Entre na pasta
cd exercicio-banco-william

# 3. Execute o script
mysql -u root < William.sql
