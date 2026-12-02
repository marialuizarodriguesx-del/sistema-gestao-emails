from database import get_connection


class MigracaoDAO:
    def listar_painel_view(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            cursor.execute("SELECT * FROM vw_painel_migracoes ORDER BY ID_Processo DESC")
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def listar_camaras(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            cursor.execute("SELECT ID, Nome, Municipio, UF, CNPJ FROM camara ORDER BY ID DESC")
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def criar_camara(self, nome, municipio, uf, cnpj):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "INSERT INTO camara (Nome, Municipio, UF, CNPJ) VALUES (%s, %s, %s, %s)",
                (nome, municipio, uf.upper(), cnpj),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_camara(self, id_camara, nome, municipio, uf, cnpj):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "UPDATE camara SET Nome = %s, Municipio = %s, UF = %s, CNPJ = %s WHERE ID = %s",
                (nome, municipio, uf.upper(), cnpj, id_camara),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_camara(self, id_camara):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM camara WHERE ID = %s", (id_camara,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_contatos(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            query = """
                SELECT
                    ci.ID,
                    ci.Nome,
                    ci.Cargo,
                    ci.Telefone,
                    ci.Email_Contato,
                    ci.ID_Camara,
                    c.Nome AS Camara
                FROM contato_institucional ci
                INNER JOIN camara c ON ci.ID_Camara = c.ID
                ORDER BY ci.ID DESC
            """
            cursor.execute(query)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def criar_contato(self, nome, cargo, telefone, email_contato, id_camara):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            query = """
                INSERT INTO contato_institucional
                    (Nome, Cargo, Telefone, Email_Contato, ID_Camara)
                VALUES (%s, %s, %s, %s, %s)
            """
            cursor.execute(query, (nome, cargo, telefone, email_contato, id_camara))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_contato(self, id_contato, nome, cargo, telefone, email_contato, id_camara):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            query = """
                UPDATE contato_institucional
                SET Nome = %s,
                    Cargo = %s,
                    Telefone = %s,
                    Email_Contato = %s,
                    ID_Camara = %s
                WHERE ID = %s
            """
            cursor.execute(query, (nome, cargo, telefone, email_contato, id_camara, id_contato))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_contato(self, id_contato):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM contato_institucional WHERE ID = %s", (id_contato,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_dominios(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            query = """
                SELECT
                    d.ID,
                    d.URL,
                    d.Status_DNSSEC,
                    d.ID_Camara,
                    c.Nome AS Camara
                FROM dominio d
                INNER JOIN camara c ON d.ID_Camara = c.ID
                ORDER BY d.ID DESC
            """
            cursor.execute(query)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def criar_dominio(self, url, status_dnssec, id_camara):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "INSERT INTO dominio (URL, Status_DNSSEC, ID_Camara) VALUES (%s, %s, %s)",
                (url, int(bool(status_dnssec)), id_camara),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_dominio(self, id_dominio, url, status_dnssec, id_camara):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "UPDATE dominio SET URL = %s, Status_DNSSEC = %s, ID_Camara = %s WHERE ID = %s",
                (url, int(bool(status_dnssec)), id_camara, id_dominio),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_dominio(self, id_dominio):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM dominio WHERE ID = %s", (id_dominio,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_registros_dns(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            query = """
                SELECT
                    r.ID,
                    r.Tipo,
                    r.Valor,
                    r.ID_Dominio,
                    d.URL AS Dominio
                FROM registro_dns r
                INNER JOIN dominio d ON r.ID_Dominio = d.ID
                ORDER BY r.ID DESC
            """
            cursor.execute(query)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def criar_registro_dns(self, tipo, valor, id_dominio):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "INSERT INTO registro_dns (Tipo, Valor, ID_Dominio) VALUES (%s, %s, %s)",
                (tipo, valor, id_dominio),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_registro_dns(self, id_registro, tipo, valor, id_dominio):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "UPDATE registro_dns SET Tipo = %s, Valor = %s, ID_Dominio = %s WHERE ID = %s",
                (tipo, valor, id_dominio, id_registro),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_registro_dns(self, id_registro):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM registro_dns WHERE ID = %s", (id_registro,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_provedores(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            cursor.execute("SELECT ID, Nome_Provedor FROM provedor_email ORDER BY ID")
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def listar_status(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            cursor.execute("SELECT ID, Descricao FROM status_migracao ORDER BY ID")
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def listar_processos(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            query = """
                SELECT
                    pm.ID,
                    pm.Data_Inicio,
                    pm.Data_Conclusao,
                    pm.Observacoes,
                    pm.ID_Camara,
                    c.Nome AS Camara,
                    pm.ID_Contato,
                    ci.Nome AS Contato,
                    pm.ID_Provedor,
                    pe.Nome_Provedor AS Provedor,
                    pm.ID_Status,
                    sm.Descricao AS Status
                FROM processo_migracao pm
                INNER JOIN camara c ON pm.ID_Camara = c.ID
                INNER JOIN contato_institucional ci ON pm.ID_Contato = ci.ID
                INNER JOIN provedor_email pe ON pm.ID_Provedor = pe.ID
                INNER JOIN status_migracao sm ON pm.ID_Status = sm.ID
                ORDER BY pm.ID DESC
            """
            cursor.execute(query)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    @staticmethod
    def _validar_contato_da_camara(cursor, id_camara, id_contato):
        cursor.execute(
            "SELECT 1 FROM contato_institucional WHERE ID = %s AND ID_Camara = %s",
            (id_contato, id_camara),
        )
        if cursor.fetchone() is None:
            raise ValueError("O contato solicitante deve pertencer à câmara selecionada.")

    def criar_processo(self, data_inicio, data_conclusao, observacoes, id_camara, id_contato, id_provedor, id_status):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            self._validar_contato_da_camara(cursor, id_camara, id_contato)
            query = """
                INSERT INTO processo_migracao
                    (Data_Inicio, Data_Conclusao, Observacoes, ID_Camara, ID_Contato, ID_Provedor, ID_Status)
                VALUES (%s, %s, %s, %s, %s, %s, %s)
            """
            cursor.execute(
                query,
                (data_inicio, data_conclusao, observacoes, id_camara, id_contato, id_provedor, id_status),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_processo(
        self,
        id_processo,
        data_inicio,
        data_conclusao,
        observacoes,
        id_camara,
        id_contato,
        id_provedor,
        id_status,
    ):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            self._validar_contato_da_camara(cursor, id_camara, id_contato)
            query = """
                UPDATE processo_migracao
                SET Data_Inicio = %s,
                    Data_Conclusao = %s,
                    Observacoes = %s,
                    ID_Camara = %s,
                    ID_Contato = %s,
                    ID_Provedor = %s,
                    ID_Status = %s
                WHERE ID = %s
            """
            cursor.execute(
                query,
                (
                    data_inicio,
                    data_conclusao,
                    observacoes,
                    id_camara,
                    id_contato,
                    id_provedor,
                    id_status,
                    id_processo,
                ),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_processo(self, id_processo):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM processo_migracao WHERE ID = %s", (id_processo,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def executar_procedure_status(self, id_processo, id_status, observacao):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.callproc("sp_atualizar_status_migracao", [id_processo, id_status, observacao])
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_tecnicos(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            cursor.execute("SELECT ID, Nome, Matricula, Email_Acesso FROM tecnico_interlegis ORDER BY ID DESC")
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def criar_tecnico(self, nome, matricula, email_acesso):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "INSERT INTO tecnico_interlegis (Nome, Matricula, Email_Acesso) VALUES (%s, %s, %s)",
                (nome, matricula, email_acesso),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_tecnico(self, id_tecnico, nome, matricula, email_acesso):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "UPDATE tecnico_interlegis SET Nome = %s, Matricula = %s, Email_Acesso = %s WHERE ID = %s",
                (nome, matricula, email_acesso, id_tecnico),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_tecnico(self, id_tecnico):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM tecnico_interlegis WHERE ID = %s", (id_tecnico,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_chamados(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            query = """
                SELECT
                    cs.ID,
                    cs.Data_Abertura,
                    cs.Descricao_Problema,
                    cs.Status_Chamado,
                    cs.ID_Processo,
                    c.Nome AS Camara,
                    cs.ID_Tecnico,
                    ti.Nome AS Tecnico
                FROM chamado_suporte cs
                INNER JOIN processo_migracao pm ON cs.ID_Processo = pm.ID
                INNER JOIN camara c ON pm.ID_Camara = c.ID
                LEFT JOIN tecnico_interlegis ti ON cs.ID_Tecnico = ti.ID
                ORDER BY cs.ID DESC
            """
            cursor.execute(query)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def criar_chamado(self, descricao, status_chamado, id_processo, id_tecnico):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            query = """
                INSERT INTO chamado_suporte
                    (Descricao_Problema, Status_Chamado, ID_Processo, ID_Tecnico)
                VALUES (%s, %s, %s, %s)
            """
            cursor.execute(query, (descricao, status_chamado, id_processo, id_tecnico))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def atualizar_chamado(self, id_chamado, descricao, status_chamado, id_processo, id_tecnico):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            query = """
                UPDATE chamado_suporte
                SET Descricao_Problema = %s,
                    Status_Chamado = %s,
                    ID_Processo = %s,
                    ID_Tecnico = %s
                WHERE ID = %s
            """
            cursor.execute(query, (descricao, status_chamado, id_processo, id_tecnico, id_chamado))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def deletar_chamado(self, id_chamado):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM chamado_suporte WHERE ID = %s", (id_chamado,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def listar_oficios(self):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            query = """
                SELECT
                    oa.ID,
                    oa.Nome_Arquivo,
                    oa.Data_Inclusao,
                    OCTET_LENGTH(oa.Arquivo_PDF) AS Tamanho_Bytes,
                    oa.ID_Processo,
                    c.Nome AS Camara
                FROM oficio_anexo oa
                INNER JOIN processo_migracao pm ON oa.ID_Processo = pm.ID
                INNER JOIN camara c ON pm.ID_Camara = c.ID
                ORDER BY oa.ID DESC
            """
            cursor.execute(query)
            return cursor.fetchall()
        finally:
            cursor.close()
            conn.close()

    def inserir_oficio_pdf(self, nome_arquivo, arquivo_bytes, id_processo):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute(
                "INSERT INTO oficio_anexo (Nome_Arquivo, Arquivo_PDF, ID_Processo) VALUES (%s, %s, %s)",
                (nome_arquivo, arquivo_bytes, id_processo),
            )
            conn.commit()
        finally:
            cursor.close()
            conn.close()

    def obter_oficio_pdf(self, id_oficio):
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        try:
            cursor.execute(
                "SELECT Nome_Arquivo, Arquivo_PDF FROM oficio_anexo WHERE ID = %s",
                (id_oficio,),
            )
            return cursor.fetchone()
        finally:
            cursor.close()
            conn.close()

    def deletar_oficio(self, id_oficio):
        conn = get_connection()
        cursor = conn.cursor()
        try:
            cursor.execute("DELETE FROM oficio_anexo WHERE ID = %s", (id_oficio,))
            conn.commit()
        finally:
            cursor.close()
            conn.close()
