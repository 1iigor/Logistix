# 🚗 Logistix — Gestão Inteligente para Motoristas Autônomos

> Sistema web de gestão financeira e operacional desenvolvido como Projeto de Extensão do curso de **Ciência da Computação** — **Universidade Nove de Julho (UNINOVE)**

---

## 📋 Sobre o Projeto

O **Logistix** resolve um problema real enfrentado por motoristas autônomos: a dificuldade de controlar a rentabilidade real da operação. Muitos profissionais confundem faturamento bruto com lucro líquido e não conseguem identificar quais rotas ou tipos de serviço são mais rentáveis.

A plataforma permite registrar receitas e despesas, cadastrar veículos e gerar automaticamente **indicadores-chave de desempenho (KPIs)** como:

- 💰 Lucro líquido do mês
- 📍 Custo por KM rodado
- 📈 Receita por KM rodado
- ⛽ Detalhamento de despesas por categoria (Gasolina, Manutenção, Seguro)

---

## 🖥️ Telas do Sistema

| Login | Dashboard |
|-------|-----------|
| Autenticação segura com e-mail e senha | Visão geral com KPIs e gráficos do mês |

| Cadastro de Veículo | Novo Lançamento |
|---------------------|-----------------|
| Registro de Moto, Carro ou Caminhão | Receitas e despesas com formulário dinâmico |

| Relatórios ||
|------------|--|
| KPIs completos, gráficos de análise e tabela detalhada de despesas ||

---

## 🛠️ Tecnologias Utilizadas

| Camada | Tecnologia |
|--------|-----------|
| **Front-end** | HTML5, CSS3, JavaScript, Chart.js |
| **Back-end** | Java (Jakarta Servlets), WildFly 26+ |
| **Banco de Dados** | MySQL 8.0 |
| **Conector JDBC** | mysql-connector-j 9.6.0 |
| **IDE** | Apache NetBeans |
| **Build** | Apache Ant |

---

## 📁 Estrutura do Projeto

```
Logistix/
├── src/
│   ├── java/
│   │   ├── controle/
│   │   │   ├── ControleLogin.java
│   │   │   ├── ControleUsuarios.java
│   │   │   ├── ControleVeiculos.java
│   │   │   ├── ControleLancamentos.java
│   │   │   └── ControleRelatorios.java
│   │   └── modelo/
│   │       ├── Conexao.java
│   │       ├── DAOLogin.java
│   │       ├── DAOUsuarios.java
│   │       ├── DAOVeiculos.java
│   │       ├── DAOLancamentos.java
│   │       └── DAOAnalytics.java
│   └── conf/
│       └── MANIFEST.MF
├── web/
│   ├── assets/
│   │   └── logo.png
│   ├── index.html
│   ├── cadUsuario.html
│   ├── cadVeiculo.html
│   ├── cadLancamento.html
│   ├── dashboard.jsp
│   ├── relatorios.jsp
│   ├── mensagens.jsp
│   └── style.css
├── nbproject/
└── build.xml
```

---

## ⚙️ Pré-requisitos

Antes de rodar o projeto, certifique-se de ter instalado:

- [x] **Java JDK 11+** → [Download](https://www.oracle.com/java/technologies/downloads/)
- [x] **Apache NetBeans IDE 17+** → [Download](https://netbeans.apache.org/front/main/download/)
- [x] **WildFly 26+** → [Download](https://www.wildfly.org/downloads/)
- [x] **MySQL Server 8.0+** → [Download](https://dev.mysql.com/downloads/mysql/)
- [x] **MySQL Workbench** (recomendado) → [Download](https://dev.mysql.com/downloads/workbench/)

---

## 🚀 Como Rodar o Projeto

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/logistix.git
```

Ou baixe o ZIP pelo GitHub e extraia na pasta de sua preferência.

---

### 2. Crie o banco de dados

Abra o **MySQL Workbench** (ou o terminal MySQL) e execute:

```sql
-- Cria o banco com suporte a UTF-8
CREATE DATABASE logistix
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE logistix;

-- Tabela de usuários
CREATE TABLE usuarios (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  nome      VARCHAR(100) NOT NULL,
  email     VARCHAR(100) NOT NULL UNIQUE,
  senha     VARCHAR(100) NOT NULL,
  categoria VARCHAR(50)  NOT NULL
);

-- Tabela de veículos
CREATE TABLE veiculos (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  categoria VARCHAR(50)   NOT NULL,
  modelo    VARCHAR(100)  NOT NULL,
  consumo   DECIMAL(5,2)  NOT NULL
);

-- Tabela de lançamentos
CREATE TABLE lancamentos (
  id                INT AUTO_INCREMENT PRIMARY KEY,
  tipo              VARCHAR(10)    NOT NULL,
  categoria_despesa VARCHAR(50),
  tipo_veiculo      VARCHAR(50)    NOT NULL,
  valor             DECIMAL(10,2)  NOT NULL,
  km_rodado         DECIMAL(10,2)  DEFAULT 0,
  data_lancamento   DATE           NOT NULL,
  usuario_id        INT            NOT NULL,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
```

---

### 3. Configure a conexão com o banco

Abra o arquivo `src/java/modelo/Conexao.java` e ajuste as credenciais para as da sua máquina:

```java
public static Connection conectar()
        throws ClassNotFoundException, SQLException {

    Class.forName("com.mysql.cj.jdbc.Driver");

    String url = "jdbc:mysql://localhost:3306/logistix"
               + "?useUnicode=true"
               + "&characterEncoding=UTF-8"
               + "&useSSL=false"
               + "&serverTimezone=America/Sao_Paulo";

    String usuario = "root";      // ← altere para seu usuário MySQL
    String senha   = "sua_senha"; // ← altere para sua senha MySQL

    return DriverManager.getConnection(url, usuario, senha);
}
```

> ⚠️ **Importante:** nunca suba o arquivo com sua senha real para o GitHub. Veja a seção [Segurança](#-segurança) abaixo.

---

### 4. Configure o WildFly no NetBeans

1. Abra o NetBeans e vá em **Services** (aba lateral) → **Servers**
2. Clique com o botão direito → **Add Server**
3. Selecione **WildFly Application Server** e clique em **Next**
4. Aponte para a pasta onde o WildFly foi instalado (ex: `C:\wildfly-26.0.0`)
5. Clique em **Finish**

---

### 5. Adicione o driver MySQL ao WildFly

Copie o arquivo `mysql-connector-j-9.6.0.jar` (disponível na pasta `build/web/WEB-INF/lib/`) para dentro do WildFly:

```
wildfly-26.0.0/
└── standalone/
    └── deployments/
        └── mysql-connector-j-9.6.0.jar  ← cole aqui
```

---

### 6. Execute o projeto

1. No NetBeans, clique com o botão direito no projeto **Logistix**
2. Selecione **Clean and Build**
3. Depois clique em **Run** (ou pressione `F6`)
4. O navegador abrirá automaticamente em `http://localhost:8080/Logistix/`

---

## 🔒 Segurança

O arquivo `Conexao.java` contém credenciais do banco de dados. Para protegê-las no GitHub:

**Opção 1 — Adicionar ao `.gitignore`** (mais simples):

Crie um arquivo `.gitignore` na raiz do projeto com o seguinte conteúdo:

```
# Credenciais sensíveis
src/java/modelo/Conexao.java

# Arquivos de build do NetBeans
build/
dist/
nbproject/private/

# Arquivos de sistema
.DS_Store
Thumbs.db
```

**Opção 2 — Substituir por variável de ambiente** (mais profissional):

```java
String usuario = System.getenv("DB_USER");
String senha   = System.getenv("DB_PASS");
```

---

## 👥 Integrantes

| Nome | RA | 
|------|----|
| Igor Ferreira Leite | 923116868 |
| Everton Dias Silvestre da Silva | 923116577 |
| Matheus Braga Oliveira | 922202515 |
| Pedro Paulo Pontes de Almeida | 923105318 |
| Igor do Rosário José Baptista | 923205157 |

**Instituição:** Universidade Nove de Julho — UNINOVE  
**Curso:** Ciência da Computação  
**Disciplina:** Desenvolvimento de Aplicações Multiplataforma  

---

## 📄 Licença

Este projeto foi desenvolvido para fins acadêmicos. Todos os direitos reservados aos autores.
