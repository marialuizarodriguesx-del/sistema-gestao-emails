import json
import os
from pathlib import Path

import mysql.connector


ARQUIVO_CONFIG = Path(__file__).resolve().parent / "config_db.json"


def carregar_configuracao():
    config = {}
    if ARQUIVO_CONFIG.is_file():
        try:
            config = json.loads(ARQUIVO_CONFIG.read_text(encoding="utf-8"))
        except (ValueError, OSError) as erro:
            raise ValueError(f"config_db.json inválido: {erro}") from erro
    try:
        porta = int(os.environ.get("MYSQL_PORT", config.get("port", 3306)))
    except (TypeError, ValueError) as erro:
        raise ValueError("Porta MySQL inválida (deve ser um número).") from erro
    return {
        "host": os.environ.get("MYSQL_HOST", config.get("host", "localhost")),
        "port": porta,
        "user": os.environ.get("MYSQL_USER", config.get("user", "root")),
        "password": os.environ.get("MYSQL_PASSWORD", config.get("password", "")),
        "database": os.environ.get("MYSQL_DATABASE", config.get("database", "sistema_migracao")),
        "connection_timeout": 5,
    }


def get_connection():
    return mysql.connector.connect(**carregar_configuracao())


def tratar_erro_mysql(erro):
    codigo = getattr(erro, "errno", None)
    mensagem = getattr(erro, "msg", str(erro))

    if codigo == 1644:
        return f"Bloqueado pelo Trigger do MySQL (Erro 1644): {mensagem}"

    if codigo == 1062:
        if "UQ_Camara_CNPJ" in mensagem:
            return "Regra UQ_Camara_CNPJ: já existe uma câmara cadastrada com este CNPJ."
        if "UQ_Dominio_URL" in mensagem:
            return "Regra UQ_Dominio_URL: esta URL de domínio já está cadastrada."
        if "UQ_Dominio_Camara" in mensagem:
            return "Regra UQ_Dominio_Camara: esta câmara já possui um domínio cadastrado."
        if "UQ_Processo_Camara" in mensagem:
            return "Regra UQ_Processo_Camara: esta câmara já possui um processo de migração."
        if "UQ_Oficio_Processo" in mensagem:
            return "Regra UQ_Oficio_Processo: este processo já possui um ofício PDF anexado."
        if "UQ_Tecnico_Matricula" in mensagem:
            return "Regra UQ_Tecnico_Matricula: já existe um técnico com esta matrícula."
        if "UQ_Tecnico_Email" in mensagem:
            return "Regra UQ_Tecnico_Email: já existe um técnico com este e-mail de acesso."
        return f"Registro duplicado — violação de UNIQUE (Erro 1062): {mensagem}"

    if codigo == 1451:
        return (
            "Exclusão bloqueada por integridade referencial — ON DELETE RESTRICT (Erro 1451): "
            "existem registros vinculados em outra tabela."
        )

    if codigo == 1452:
        return f"Chave estrangeira inválida — FOREIGN KEY (Erro 1452): {mensagem}"

    if codigo == 3819:
        if "CK_Camara_CNPJ" in mensagem:
            return "Regra CK_Camara_CNPJ: o CNPJ deve conter exatamente 14 dígitos numéricos."
        if "CK_Camara_UF" in mensagem:
            return "Regra CK_Camara_UF: a UF deve conter exatamente 2 caracteres."
        if "CK_Registro_Tipo" in mensagem:
            return "Regra CK_Registro_Tipo: o tipo deve ser MX, TXT, CNAME, A, AAAA ou NS."
        if "CK_Processo_Datas" in mensagem:
            return "Regra CK_Processo_Datas: a data de conclusão deve ser maior ou igual à data de início."
        if "CK_Chamado_Status" in mensagem:
            return "Regra CK_Chamado_Status: o status do chamado deve ser Aberto ou Fechado."
        return f"Violação de restrição CHECK (Erro 3819): {mensagem}"

    return f"Erro no MySQL ({codigo}): {mensagem}"

