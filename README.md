# Sistema de Gestão de Migração de E-mails 

Aplicação web em **Python + Streamlit**, com persistência em **MySQL 8**. 

## Preparar o ambiente (Windows / PowerShell)

1. Faça um backup do seu banco se já existir. **O SQL fornecido contém `DROP TABLE` e recria tabelas. Execute somente em um banco destinado a testes.**
2. Inicie o serviço MySQL 8, abra o **MySQL Workbench**, conecte ao servidor e abra o arquivo `banco_inicial_corrigido.sql` como script SQL. Execute todo o script. O próprio arquivo cria/seleciona `sistema_migracao`.
3. No VS Code, abra **esta pasta como pasta raiz**, e execute:

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe configurar_banco.py
.\.venv\Scripts\python.exe -m streamlit run app.py
```

4. Durante `configurar_banco.py`, informe a senha do seu MySQL; os outros campos têm padrões `localhost`, `3306`, `root`, `sistema_migracao`. A conexão é verificada antes de salvar.
5. A interface será aberta em um navegador. Se necessário, visite `http://localhost:8501`.

**Importante:** não tente iniciar com `python app.py`; é uma aplicação Streamlit. Para depurar com F5 no VS Code, selecione o interpretador `.venv` em **Python: Select Interpreter** e escolha a configuração **Executar Streamlit**. O arquivo `.vscode/launch.json` já está incluído.

Se o comando `py` não existir, use `python`. Ao voltar a trabalhar, basta abrir a pasta, garantir o MySQL ligado e repetir o comando `-m streamlit run app.py`; não é necessário reinstalar a cada execução.

### Comprovar o banco no Workbench

```sql
USE sistema_migracao;
SELECT COUNT(*) AS total_camaras FROM camara;
SELECT COUNT(*) AS total_processos FROM processo_migracao;
SELECT COUNT(*) AS total_oficios FROM oficio_anexo;
SELECT * FROM vw_painel_migracoes LIMIT 5;
SHOW PROCEDURE STATUS WHERE Db = 'sistema_migracao';
SHOW TRIGGERS FROM sistema_migracao;
```

As quantidades iniciais esperadas são **12 câmaras, 12 processos e 2 ofícios**. A view, procedure e duas triggers também devem existir.

## Arquivos

- `app.py`: interface Streamlit.
- `migracao_dao.py`: consultas e alterações SQL.
- `database.py`: conexão MySQL e mensagens de erro.
- `configurar_banco.py`: configuração guiada da conexão.
- `banco_inicial_corrigido.sql`: dados iniciais e estruturas MySQL; PDFs preservados em hexadecimal para manter o SQL legível em UTF-8.
- `oficio_exemplo.pdf`: arquivo fictício pronto para testar o upload/download.
- `tests/test_sistema.py`: testes unitários/simulação da interface, **sem** servidor MySQL.

## Testes automatizados

```powershell
.\.venv\Scripts\python.exe -m unittest discover -s tests -v
```

Os testes automatizados verificam lógica, SQL gerado, tratamento de erros e renderização simulada. **Não substituem testes reais de conexão e operações no MySQL**, que devem ser feitos com o roteiro.

### Segurança

- Não envie `config_db.json` a outras pessoas: ele contém a senha de acesso.
- Use conta MySQL com privilégios apropriados; prefira não expor a instância à internet.
- A interface não possui login/autorização e destina-se a uso local, demonstração ou ambiente controlado.
- O script SQL tem dados de demonstração; não o execute em uma base de produção.

## O que a aplicação faz com PDFs?

**Armazena, lista, baixa e exclui** PDFs no banco (`LONGBLOB`). Não cria PDFs nem relatórios de texto automaticamente. Um processo pode ter **um único ofício** associado (restrição `UNIQUE`).
