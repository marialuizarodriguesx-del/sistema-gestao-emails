import datetime
import mysql.connector
import pandas as pd
import streamlit as st
from database import get_connection, tratar_erro_mysql
from migracao_dao import MigracaoDAO

st.set_page_config(page_title="Gestão de Migração de E-mails - Interlegis", layout="wide")
dao = MigracaoDAO()

TIPOS_DNS = ["MX", "TXT", "CNAME", "A", "AAAA", "NS"]
STATUS_CHAMADO_OPCOES = ["Aberto", "Fechado"]

st.title("Sistema de Gestão de Migração de E-mails")

# Verifica a conexão antes de executar as consultas de todas as abas.
try:
    conexao = get_connection()
    try:
        cursor_inicio = conexao.cursor()
        try:
            cursor_inicio.execute("SELECT 1 FROM vw_painel_migracoes LIMIT 0")
            cursor_inicio.fetchall()
        finally:
            cursor_inicio.close()
    finally:
        conexao.close()
except mysql.connector.Error as erro:
    st.error("Não foi possível acessar o banco de dados da aplicação.")
    st.error(tratar_erro_mysql(erro))
    st.info("Confira o MySQL, execute 'python configurar_banco.py' e importe 'banco_inicial_corrigido.sql' caso ainda não tenha preparado o banco.")
    st.stop()
except (OSError, ValueError) as erro:
    st.error(f"Erro na configuração do banco: {erro}")
    st.info("Execute 'python configurar_banco.py' para rever as configurações.")
    st.stop()

# Exibe a confirmação após o rerun, em vez de perdê-la no redesenho da página.
def concluir_operacao(mensagem):
    st.session_state["ultima_operacao"] = mensagem
    st.rerun()

mensagem_pendente = st.session_state.pop("ultima_operacao", None)
if mensagem_pendente:
    st.success(mensagem_pendente)

(
    aba_painel,
    aba_camaras,
    aba_dns,
    aba_processos,
    aba_chamados,
    aba_oficios,
) = st.tabs(
    [
        "Painel (View)",
        "Câmaras e Contatos",
        "Domínios e DNS",
        "Processos (FK + Procedure)",
        "Técnicos e Chamados (Trigger)",
        "Ofícios PDF (LONGBLOB)",
    ]
)

with aba_painel:
    st.subheader("Painel Consolidado de Migrações (vw_painel_migracoes)")
    try:
        dados_view = dao.listar_painel_view()
        if dados_view:
            df = pd.DataFrame(dados_view)
            c1, c2 = st.columns(2)
            status_opcoes = ["Todos"] + sorted(df["Status_Atual"].dropna().unique().tolist())
            uf_opcoes = ["Todas"] + sorted(df["UF"].dropna().unique().tolist())
            filtro_status = c1.selectbox("Filtrar por status", status_opcoes, key="filtro_status_view")
            filtro_uf = c2.selectbox("Filtrar por UF", uf_opcoes, key="filtro_uf_view")
            if filtro_status != "Todos":
                df = df[df["Status_Atual"] == filtro_status]
            if filtro_uf != "Todas":
                df = df[df["UF"] == filtro_uf]
            st.dataframe(df, use_container_width=True, hide_index=True)
        else:
            st.info("Nenhum processo cadastrado.")
    except mysql.connector.Error as e:
        st.error(tratar_erro_mysql(e))

with aba_camaras:
    st.subheader("Câmaras Municipais")
    camaras = dao.listar_camaras()
    if camaras:
        st.dataframe(pd.DataFrame(camaras), use_container_width=True, hide_index=True)
    else:
        st.info("Nenhuma câmara cadastrada.")

    col_nc, col_ec = st.columns(2)

    with col_nc:
        st.markdown("#### Nova Câmara")
        with st.form("form_nova_camara", clear_on_submit=True):
            nome_c = st.text_input("Nome *", max_chars=150)
            mun_c = st.text_input("Município *", max_chars=100)
            uf_c = st.text_input("UF (2 letras) *", max_chars=2)
            cnpj_c = st.text_input("CNPJ (14 dígitos numéricos) *", max_chars=14)
            if st.form_submit_button("Cadastrar Câmara"):
                if not nome_c.strip() or not mun_c.strip() or not uf_c.strip() or not cnpj_c.strip():
                    st.warning("Preencha todos os campos obrigatórios.")
                else:
                    try:
                        dao.criar_camara(nome_c.strip(), mun_c.strip(), uf_c.strip(), cnpj_c.strip())
                        concluir_operacao("Câmara cadastrada.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

    with col_ec:
        st.markdown("#### Editar ou Excluir Câmara")
        if camaras:
            mapa_cam = {f"{c['ID']} - {c['Nome']} ({c['UF']})": c for c in camaras}
            cam_label = st.selectbox("Selecione a câmara", list(mapa_cam.keys()), key="sel_edit_camara")
            cam_sel = mapa_cam[cam_label]
            cid = cam_sel["ID"]

            with st.form(f"form_editar_camara_{cid}"):
                ed_nome = st.text_input("Nome *", value=cam_sel["Nome"], max_chars=150, key=f"c_nome_{cid}")
                ed_mun = st.text_input("Município *", value=cam_sel["Municipio"], max_chars=100, key=f"c_mun_{cid}")
                ed_uf = st.text_input("UF *", value=cam_sel["UF"], max_chars=2, key=f"c_uf_{cid}")
                ed_cnpj = st.text_input("CNPJ *", value=cam_sel["CNPJ"], max_chars=14, key=f"c_cnpj_{cid}")
                b1, b2 = st.columns(2)
                salvar_c = b1.form_submit_button("Salvar Alterações")
                excluir_c = b2.form_submit_button("Excluir Câmara")

                if salvar_c:
                    if not ed_nome.strip() or not ed_mun.strip() or not ed_uf.strip() or not ed_cnpj.strip():
                        st.warning("Preencha todos os campos obrigatórios.")
                    else:
                        try:
                            dao.atualizar_camara(cid, ed_nome.strip(), ed_mun.strip(), ed_uf.strip(), ed_cnpj.strip())
                            concluir_operacao("Câmara atualizada.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

                if excluir_c:
                    try:
                        dao.deletar_camara(cid)
                        concluir_operacao("Câmara excluída.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

    st.divider()
    st.subheader("Contatos Institucionais")
    contatos = dao.listar_contatos()
    if contatos:
        st.dataframe(
            pd.DataFrame(contatos)[["ID", "Nome", "Cargo", "Telefone", "Email_Contato", "Camara"]],
            use_container_width=True,
            hide_index=True,
        )
    else:
        st.info("Nenhum contato cadastrado.")

    col_nct, col_ect = st.columns(2)

    with col_nct:
        st.markdown("#### Novo Contato")
        if camaras:
            mapa_cam_id = {f"{c['ID']} - {c['Nome']}": c["ID"] for c in camaras}
            with st.form("form_novo_contato", clear_on_submit=True):
                ct_cam = st.selectbox("Câmara *", list(mapa_cam_id.keys()))
                ct_nome = st.text_input("Nome *", max_chars=150)
                ct_cargo = st.text_input("Cargo *", max_chars=100)
                ct_tel = st.text_input("Telefone *", max_chars=20)
                ct_email = st.text_input("E-mail de Contato *", max_chars=150)
                if st.form_submit_button("Cadastrar Contato"):
                    if not ct_nome.strip() or not ct_cargo.strip() or not ct_tel.strip() or not ct_email.strip():
                        st.warning("Preencha todos os campos obrigatórios.")
                    else:
                        try:
                            dao.criar_contato(
                                ct_nome.strip(),
                                ct_cargo.strip(),
                                ct_tel.strip(),
                                ct_email.strip(),
                                mapa_cam_id[ct_cam],
                            )
                            concluir_operacao("Contato cadastrado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

    with col_ect:
        st.markdown("#### Editar ou Excluir Contato")
        if contatos and camaras:
            mapa_ct = {f"{ct['ID']} - {ct['Nome']} ({ct['Camara']})": ct for ct in contatos}
            ct_label = st.selectbox("Selecione o contato", list(mapa_ct.keys()), key="sel_edit_contato")
            ct_sel = mapa_ct[ct_label]
            ctid = ct_sel["ID"]
            cam_opcoes = [f"{c['ID']} - {c['Nome']}" for c in camaras]
            cam_ids = [c["ID"] for c in camaras]
            idx_cam = cam_ids.index(ct_sel["ID_Camara"]) if ct_sel["ID_Camara"] in cam_ids else 0

            with st.form(f"form_editar_contato_{ctid}"):
                ed_ct_cam = st.selectbox("Câmara *", cam_opcoes, index=idx_cam, key=f"ct_cam_{ctid}")
                ed_ct_nome = st.text_input("Nome *", value=ct_sel["Nome"], max_chars=150, key=f"ct_nome_{ctid}")
                ed_ct_cargo = st.text_input("Cargo *", value=ct_sel["Cargo"], max_chars=100, key=f"ct_cargo_{ctid}")
                ed_ct_tel = st.text_input("Telefone *", value=ct_sel["Telefone"], max_chars=20, key=f"ct_tel_{ctid}")
                ed_ct_email = st.text_input(
                    "E-mail de Contato *",
                    value=ct_sel["Email_Contato"],
                    max_chars=150,
                    key=f"ct_email_{ctid}",
                )
                b1, b2 = st.columns(2)
                salvar_ct = b1.form_submit_button("Salvar Contato")
                excluir_ct = b2.form_submit_button("Excluir Contato")

                if salvar_ct:
                    if not ed_ct_nome.strip() or not ed_ct_cargo.strip() or not ed_ct_tel.strip() or not ed_ct_email.strip():
                        st.warning("Preencha todos os campos obrigatórios.")
                    else:
                        try:
                            dao.atualizar_contato(
                                ctid,
                                ed_ct_nome.strip(),
                                ed_ct_cargo.strip(),
                                ed_ct_tel.strip(),
                                ed_ct_email.strip(),
                                cam_ids[cam_opcoes.index(ed_ct_cam)],
                            )
                            concluir_operacao("Contato atualizado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

                if excluir_ct:
                    try:
                        dao.deletar_contato(ctid)
                        concluir_operacao("Contato excluído.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

with aba_dns:
    st.subheader("Domínios (.leg.br) — 1 domínio por câmara")
    camaras = dao.listar_camaras()
    dominios = dao.listar_dominios()
    if dominios:
        df_dom = pd.DataFrame(dominios)
        df_dom["Status_DNSSEC"] = df_dom["Status_DNSSEC"].astype(bool)
        st.dataframe(df_dom[["ID", "URL", "Status_DNSSEC", "Camara"]], use_container_width=True, hide_index=True)
    else:
        st.info("Nenhum domínio cadastrado.")

    col_nd, col_ed = st.columns(2)

    with col_nd:
        st.markdown("#### Novo Domínio")
        if camaras:
            mapa_cam_d = {f"{c['ID']} - {c['Nome']}": c["ID"] for c in camaras}
            with st.form("form_novo_dominio", clear_on_submit=True):
                d_cam = st.selectbox("Câmara (UNIQUE) *", list(mapa_cam_d.keys()))
                d_url = st.text_input("URL (UNIQUE) *", max_chars=255)
                d_dnssec = st.checkbox("Status DNSSEC ativo", value=False)
                if st.form_submit_button("Cadastrar Domínio"):
                    if not d_url.strip():
                        st.warning("Informe a URL do domínio.")
                    else:
                        try:
                            dao.criar_dominio(d_url.strip(), d_dnssec, mapa_cam_d[d_cam])
                            concluir_operacao("Domínio cadastrado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

    with col_ed:
        st.markdown("#### Editar ou Excluir Domínio")
        if dominios and camaras:
            mapa_dom = {f"{d['ID']} - {d['URL']}": d for d in dominios}
            dom_label = st.selectbox("Selecione o domínio", list(mapa_dom.keys()), key="sel_edit_dominio")
            dom_sel = mapa_dom[dom_label]
            did = dom_sel["ID"]
            cam_opcoes = [f"{c['ID']} - {c['Nome']}" for c in camaras]
            cam_ids = [c["ID"] for c in camaras]
            idx_cam = cam_ids.index(dom_sel["ID_Camara"]) if dom_sel["ID_Camara"] in cam_ids else 0

            with st.form(f"form_editar_dominio_{did}"):
                ed_d_cam = st.selectbox("Câmara *", cam_opcoes, index=idx_cam, key=f"d_cam_{did}")
                ed_d_url = st.text_input("URL *", value=dom_sel["URL"], max_chars=255, key=f"d_url_{did}")
                ed_d_dnssec = st.checkbox(
                    "Status DNSSEC ativo",
                    value=bool(dom_sel["Status_DNSSEC"]),
                    key=f"d_dnssec_{did}",
                )
                b1, b2 = st.columns(2)
                salvar_d = b1.form_submit_button("Salvar Domínio")
                excluir_d = b2.form_submit_button("Excluir Domínio")

                if salvar_d:
                    if not ed_d_url.strip():
                        st.warning("Informe a URL do domínio.")
                    else:
                        try:
                            dao.atualizar_dominio(
                                did,
                                ed_d_url.strip(),
                                ed_d_dnssec,
                                cam_ids[cam_opcoes.index(ed_d_cam)],
                            )
                            concluir_operacao("Domínio atualizado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

                if excluir_d:
                    try:
                        dao.deletar_dominio(did)
                        concluir_operacao("Domínio excluído.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

    st.divider()
    st.subheader("Registros DNS (CK_Registro_Tipo)")
    registros = dao.listar_registros_dns()
    if registros:
        st.dataframe(
            pd.DataFrame(registros)[["ID", "Tipo", "Valor", "Dominio"]],
            use_container_width=True,
            hide_index=True,
        )
    else:
        st.info("Nenhum registro DNS cadastrado.")

    col_nr, col_er = st.columns(2)

    with col_nr:
        st.markdown("#### Novo Registro DNS")
        if dominios:
            mapa_dom_id = {f"{d['ID']} - {d['URL']}": d["ID"] for d in dominios}
            with st.form("form_novo_dns", clear_on_submit=True):
                r_dom = st.selectbox("Domínio *", list(mapa_dom_id.keys()))
                r_tipo = st.selectbox("Tipo *", TIPOS_DNS)
                r_valor = st.text_area("Valor *")
                if st.form_submit_button("Cadastrar Registro DNS"):
                    if not r_valor.strip():
                        st.warning("Informe o valor do registro DNS.")
                    else:
                        try:
                            dao.criar_registro_dns(r_tipo, r_valor.strip(), mapa_dom_id[r_dom])
                            concluir_operacao("Registro DNS cadastrado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

    with col_er:
        st.markdown("#### Editar ou Excluir Registro DNS")
        if registros and dominios:
            mapa_reg = {f"{r['ID']} - [{r['Tipo']}] {r['Dominio']}": r for r in registros}
            reg_label = st.selectbox("Selecione o registro DNS", list(mapa_reg.keys()), key="sel_edit_dns")
            reg_sel = mapa_reg[reg_label]
            rid = reg_sel["ID"]
            dom_opcoes = [f"{d['ID']} - {d['URL']}" for d in dominios]
            dom_ids = [d["ID"] for d in dominios]
            idx_dom = dom_ids.index(reg_sel["ID_Dominio"]) if reg_sel["ID_Dominio"] in dom_ids else 0
            idx_tipo = TIPOS_DNS.index(reg_sel["Tipo"]) if reg_sel["Tipo"] in TIPOS_DNS else 0

            with st.form(f"form_editar_dns_{rid}"):
                ed_r_dom = st.selectbox("Domínio *", dom_opcoes, index=idx_dom, key=f"r_dom_{rid}")
                ed_r_tipo = st.selectbox("Tipo *", TIPOS_DNS, index=idx_tipo, key=f"r_tipo_{rid}")
                ed_r_valor = st.text_area("Valor *", value=reg_sel["Valor"], key=f"r_valor_{rid}")
                b1, b2 = st.columns(2)
                salvar_r = b1.form_submit_button("Salvar Registro")
                excluir_r = b2.form_submit_button("Excluir Registro")

                if salvar_r:
                    if not ed_r_valor.strip():
                        st.warning("Informe o valor do registro DNS.")
                    else:
                        try:
                            dao.atualizar_registro_dns(
                                rid,
                                ed_r_tipo,
                                ed_r_valor.strip(),
                                dom_ids[dom_opcoes.index(ed_r_dom)],
                            )
                            concluir_operacao("Registro DNS atualizado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

                if excluir_r:
                    try:
                        dao.deletar_registro_dns(rid)
                        concluir_operacao("Registro DNS excluído.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

with aba_processos:
    st.subheader("Processos de Migração (FK + CK_Processo_Datas + Procedure)")
    processos = dao.listar_processos()
    camaras = dao.listar_camaras()
    contatos = dao.listar_contatos()
    provedores = dao.listar_provedores()
    status_lista = dao.listar_status()

    if processos:
        st.dataframe(
            pd.DataFrame(processos)[
                ["ID", "Camara", "Contato", "Provedor", "Status", "Data_Inicio", "Data_Conclusao", "Observacoes"]
            ],
            use_container_width=True,
            hide_index=True,
        )
    else:
        st.info("Nenhum processo cadastrado.")

    col_np, col_sp = st.columns(2)

    with col_np:
        st.markdown("#### Novo Processo de Migração")
        if camaras and contatos and provedores and status_lista:
            mapa_c = {f"{c['ID']} - {c['Nome']}": c["ID"] for c in camaras}
            mapa_ct_proc = {f"{ct['ID']} - {ct['Nome']} ({ct['Camara']})": ct["ID"] for ct in contatos}
            mapa_p = {p["Nome_Provedor"]: p["ID"] for p in provedores}
            mapa_s = {s["Descricao"]: s["ID"] for s in status_lista}

            with st.form("form_novo_processo", clear_on_submit=True):
                c_sel = st.selectbox("Câmara (UNIQUE) *", list(mapa_c.keys()))
                ct_sel_p = st.selectbox("Contato Solicitante *", list(mapa_ct_proc.keys()))
                p_sel = st.selectbox("Provedor de E-mail *", list(mapa_p.keys()))
                s_sel = st.selectbox("Status *", list(mapa_s.keys()))
                dt_ini = st.date_input("Data de Início *", value=datetime.date.today())
                usar_fim = st.checkbox("Informar Data de Conclusão", value=False)
                dt_fim = st.date_input("Data de Conclusão", value=datetime.date.today())
                obs = st.text_area("Observações (opcional)")

                if st.form_submit_button("Criar Processo"):
                    try:
                        dao.criar_processo(
                            dt_ini,
                            dt_fim if usar_fim else None,
                            obs.strip() or None,
                            mapa_c[c_sel],
                            mapa_ct_proc[ct_sel_p],
                            mapa_p[p_sel],
                            mapa_s[s_sel],
                        )
                        concluir_operacao("Processo criado.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))
                    except ValueError as e:
                        st.warning(str(e))

    with col_sp:
        st.markdown("#### Atualizar Status via Stored Procedure")
        if processos and status_lista:
            mapa_proc_sp = {f"Processo #{p['ID']} - {p['Camara']} ({p['Status']})": p for p in processos}
            proc_sp_label = st.selectbox("Selecione o processo", list(mapa_proc_sp.keys()), key="sel_sp_proc")
            proc_sp = mapa_proc_sp[proc_sp_label]
            spid = proc_sp["ID"]
            st_opcoes = [s["Descricao"] for s in status_lista]
            st_ids = [s["ID"] for s in status_lista]
            idx_st = st_ids.index(proc_sp["ID_Status"]) if proc_sp["ID_Status"] in st_ids else 0

            with st.form(f"form_procedure_status_{spid}"):
                novo_st = st.selectbox("Novo Status *", st_opcoes, index=idx_st, key=f"sp_st_{spid}")
                nova_obs = st.text_area(
                    "Observações",
                    value=proc_sp["Observacoes"] or "",
                    key=f"sp_obs_{spid}",
                )
                if st.form_submit_button("Executar sp_atualizar_status_migracao"):
                    try:
                        dao.executar_procedure_status(
                            spid,
                            st_ids[st_opcoes.index(novo_st)],
                            nova_obs.strip() or None,
                        )
                        concluir_operacao("Procedure executada com sucesso.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

    st.divider()
    st.markdown("#### Editar Completo ou Excluir Processo")
    if processos and camaras and contatos and provedores and status_lista:
        mapa_proc_ed = {f"Processo #{p['ID']} - {p['Camara']} ({p['Status']})": p for p in processos}
        proc_ed_label = st.selectbox("Selecione o processo para editar/excluir", list(mapa_proc_ed.keys()), key="sel_edit_proc")
        proc_ed = mapa_proc_ed[proc_ed_label]
        pid = proc_ed["ID"]

        cam_opcoes = [f"{c['ID']} - {c['Nome']}" for c in camaras]
        cam_ids = [c["ID"] for c in camaras]
        ct_opcoes = [f"{ct['ID']} - {ct['Nome']} ({ct['Camara']})" for ct in contatos]
        ct_ids = [ct["ID"] for ct in contatos]
        prov_opcoes = [p["Nome_Provedor"] for p in provedores]
        prov_ids = [p["ID"] for p in provedores]
        st_opcoes = [s["Descricao"] for s in status_lista]
        st_ids = [s["ID"] for s in status_lista]

        idx_cam = cam_ids.index(proc_ed["ID_Camara"]) if proc_ed["ID_Camara"] in cam_ids else 0
        idx_ct = ct_ids.index(proc_ed["ID_Contato"]) if proc_ed["ID_Contato"] in ct_ids else 0
        idx_prov = prov_ids.index(proc_ed["ID_Provedor"]) if proc_ed["ID_Provedor"] in prov_ids else 0
        idx_st = st_ids.index(proc_ed["ID_Status"]) if proc_ed["ID_Status"] in st_ids else 0

        with st.form(f"form_editar_processo_{pid}"):
            c1, c2 = st.columns(2)
            ed_p_cam = c1.selectbox("Câmara *", cam_opcoes, index=idx_cam, key=f"p_cam_{pid}")
            ed_p_ct = c2.selectbox("Contato Solicitante *", ct_opcoes, index=idx_ct, key=f"p_ct_{pid}")

            c3, c4 = st.columns(2)
            ed_p_prov = c3.selectbox("Provedor *", prov_opcoes, index=idx_prov, key=f"p_prov_{pid}")
            ed_p_st = c4.selectbox("Status *", st_opcoes, index=idx_st, key=f"p_st_{pid}")

            d1, d2 = st.columns(2)
            ed_dt_ini = d1.date_input(
                "Data de Início *",
                value=proc_ed["Data_Inicio"] or datetime.date.today(),
                key=f"p_ini_{pid}",
            )
            ed_usar_fim = d2.checkbox(
                "Possui Data de Conclusão",
                value=proc_ed["Data_Conclusao"] is not None,
                key=f"p_ufim_{pid}",
            )
            ed_dt_fim = d2.date_input(
                "Data de Conclusão",
                value=proc_ed["Data_Conclusao"] or datetime.date.today(),
                key=f"p_fim_{pid}",
            )
            ed_p_obs = st.text_area("Observações", value=proc_ed["Observacoes"] or "", key=f"p_obs_{pid}")

            b1, b2 = st.columns(2)
            salvar_p = b1.form_submit_button("Salvar Alterações do Processo")
            excluir_p = b2.form_submit_button("Excluir Processo")

            if salvar_p:
                try:
                    dao.atualizar_processo(
                        pid,
                        ed_dt_ini,
                        ed_dt_fim if ed_usar_fim else None,
                        ed_p_obs.strip() or None,
                        cam_ids[cam_opcoes.index(ed_p_cam)],
                        ct_ids[ct_opcoes.index(ed_p_ct)],
                        prov_ids[prov_opcoes.index(ed_p_prov)],
                        st_ids[st_opcoes.index(ed_p_st)],
                    )
                    concluir_operacao("Processo atualizado.")
                except mysql.connector.Error as e:
                    st.error(tratar_erro_mysql(e))
                except ValueError as e:
                    st.warning(str(e))

            if excluir_p:
                try:
                    dao.deletar_processo(pid)
                    concluir_operacao("Processo excluído.")
                except mysql.connector.Error as e:
                    st.error(tratar_erro_mysql(e))

with aba_chamados:
    st.subheader("Chamados de Suporte (Triggers BEFORE INSERT e BEFORE UPDATE)")
    chamados = dao.listar_chamados()
    processos = dao.listar_processos()
    tecnicos = dao.listar_tecnicos()

    if chamados:
        st.dataframe(
            pd.DataFrame(chamados)[
                ["ID", "Data_Abertura", "Camara", "Descricao_Problema", "Status_Chamado", "Tecnico"]
            ],
            use_container_width=True,
            hide_index=True,
        )
    else:
        st.info("Nenhum chamado cadastrado.")

    tec_opcoes = ["Sem técnico responsável"] + [f"{t['ID']} - {t['Nome']}" for t in tecnicos]
    tec_ids = [None] + [t["ID"] for t in tecnicos]

    col_nch, col_ech = st.columns(2)

    with col_nch:
        st.markdown("#### Abrir Chamado")
        if processos:
            mapa_proc_ch = {f"Processo #{p['ID']} - {p['Camara']}": p["ID"] for p in processos}
            with st.form("form_novo_chamado", clear_on_submit=True):
                p_ch = st.selectbox("Processo *", list(mapa_proc_ch.keys()))
                t_ch = st.selectbox("Técnico Responsável (opcional)", tec_opcoes)
                st_ch = st.selectbox("Status *", STATUS_CHAMADO_OPCOES, index=0)
                desc_ch = st.text_area("Descrição do Problema *")
                if st.form_submit_button("Registrar Chamado"):
                    if not desc_ch.strip():
                        st.warning("Informe a descrição do problema.")
                    else:
                        try:
                            dao.criar_chamado(
                                desc_ch.strip(),
                                st_ch,
                                mapa_proc_ch[p_ch],
                                tec_ids[tec_opcoes.index(t_ch)],
                            )
                            concluir_operacao("Chamado registrado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

    with col_ech:
        st.markdown("#### Editar ou Excluir Chamado")
        if chamados and processos:
            mapa_ch = {f"Chamado #{c['ID']} - {c['Camara']} ({c['Status_Chamado']})": c for c in chamados}
            ch_label = st.selectbox("Selecione o chamado", list(mapa_ch.keys()), key="sel_edit_chamado")
            ch_sel = mapa_ch[ch_label]
            chid = ch_sel["ID"]

            proc_opcoes = [f"Processo #{p['ID']} - {p['Camara']}" for p in processos]
            proc_ids = [p["ID"] for p in processos]
            idx_proc = proc_ids.index(ch_sel["ID_Processo"]) if ch_sel["ID_Processo"] in proc_ids else 0
            idx_st = (
                STATUS_CHAMADO_OPCOES.index(ch_sel["Status_Chamado"])
                if ch_sel["Status_Chamado"] in STATUS_CHAMADO_OPCOES
                else 0
            )
            idx_tec = tec_ids.index(ch_sel["ID_Tecnico"]) if ch_sel["ID_Tecnico"] in tec_ids else 0

            with st.form(f"form_editar_chamado_{chid}"):
                ed_ch_proc = st.selectbox("Processo *", proc_opcoes, index=idx_proc, key=f"ch_proc_{chid}")
                ed_ch_tec = st.selectbox("Técnico Responsável", tec_opcoes, index=idx_tec, key=f"ch_tec_{chid}")
                ed_ch_st = st.selectbox("Status *", STATUS_CHAMADO_OPCOES, index=idx_st, key=f"ch_st_{chid}")
                ed_ch_desc = st.text_area(
                    "Descrição do Problema *",
                    value=ch_sel["Descricao_Problema"],
                    key=f"ch_desc_{chid}",
                )
                b1, b2 = st.columns(2)
                salvar_ch = b1.form_submit_button("Salvar Chamado")
                excluir_ch = b2.form_submit_button("Excluir Chamado")

                if salvar_ch:
                    if not ed_ch_desc.strip():
                        st.warning("Informe a descrição do problema.")
                    else:
                        try:
                            dao.atualizar_chamado(
                                chid,
                                ed_ch_desc.strip(),
                                ed_ch_st,
                                proc_ids[proc_opcoes.index(ed_ch_proc)],
                                tec_ids[tec_opcoes.index(ed_ch_tec)],
                            )
                            concluir_operacao("Chamado atualizado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

                if excluir_ch:
                    try:
                        dao.deletar_chamado(chid)
                        concluir_operacao("Chamado excluído.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

    st.divider()
    st.subheader("Técnicos Interlegis")
    if tecnicos:
        st.dataframe(pd.DataFrame(tecnicos), use_container_width=True, hide_index=True)
    else:
        st.info("Nenhum técnico cadastrado.")

    col_nt, col_et = st.columns(2)

    with col_nt:
        st.markdown("#### Novo Técnico")
        with st.form("form_novo_tecnico", clear_on_submit=True):
            t_nome = st.text_input("Nome *", max_chars=150)
            t_mat = st.text_input("Matrícula (UNIQUE) *", max_chars=30)
            t_email = st.text_input("E-mail de Acesso (UNIQUE) *", max_chars=150)
            if st.form_submit_button("Cadastrar Técnico"):
                if not t_nome.strip() or not t_mat.strip() or not t_email.strip():
                    st.warning("Preencha todos os campos obrigatórios.")
                else:
                    try:
                        dao.criar_tecnico(t_nome.strip(), t_mat.strip(), t_email.strip())
                        concluir_operacao("Técnico cadastrado.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

    with col_et:
        st.markdown("#### Editar ou Excluir Técnico")
        if tecnicos:
            mapa_t = {f"{t['ID']} - {t['Nome']} ({t['Matricula']})": t for t in tecnicos}
            t_label = st.selectbox("Selecione o técnico", list(mapa_t.keys()), key="sel_edit_tecnico")
            t_sel = mapa_t[t_label]
            tid = t_sel["ID"]

            with st.form(f"form_editar_tecnico_{tid}"):
                ed_t_nome = st.text_input("Nome *", value=t_sel["Nome"], max_chars=150, key=f"t_nome_{tid}")
                ed_t_mat = st.text_input("Matrícula *", value=t_sel["Matricula"], max_chars=30, key=f"t_mat_{tid}")
                ed_t_email = st.text_input("E-mail de Acesso *", value=t_sel["Email_Acesso"], max_chars=150, key=f"t_email_{tid}")
                b1, b2 = st.columns(2)
                salvar_t = b1.form_submit_button("Salvar Técnico")
                excluir_t = b2.form_submit_button("Excluir Técnico")

                if salvar_t:
                    if not ed_t_nome.strip() or not ed_t_mat.strip() or not ed_t_email.strip():
                        st.warning("Preencha todos os campos obrigatórios.")
                    else:
                        try:
                            dao.atualizar_tecnico(tid, ed_t_nome.strip(), ed_t_mat.strip(), ed_t_email.strip())
                            concluir_operacao("Técnico atualizado.")
                        except mysql.connector.Error as e:
                            st.error(tratar_erro_mysql(e))

                if excluir_t:
                    try:
                        dao.deletar_tecnico(tid)
                        concluir_operacao("Técnico excluído.")
                    except mysql.connector.Error as e:
                        st.error(tratar_erro_mysql(e))

with aba_oficios:
    st.subheader("Ofícios em PDF (Armazenamento Binário LONGBLOB — 1 ofício por processo)")
    processos = dao.listar_processos()
    oficios = dao.listar_oficios()

    col_up, col_down = st.columns(2)

    with col_up:
        st.markdown("#### Enviar Novo Ofício (PDF)")
        if processos:
            mapa_proc_of = {f"Processo #{p['ID']} - {p['Camara']}": p["ID"] for p in processos}
            with st.form("form_upload_pdf", clear_on_submit=True):
                proc_pdf = st.selectbox("Vincular ao Processo (UNIQUE) *", list(mapa_proc_of.keys()))
                arquivo = st.file_uploader("Selecione o arquivo PDF *", type=["pdf"])
                if st.form_submit_button("Salvar PDF no Banco"):
                    if arquivo is None:
                        st.warning("Selecione um arquivo PDF antes de enviar.")
                    else:
                        conteudo = arquivo.read()
                        if not conteudo:
                            st.warning("O arquivo PDF selecionado está vazio.")
                        elif not conteudo.startswith(b"%PDF-"):
                            st.warning("O arquivo selecionado não possui a assinatura de um PDF válido.")
                        else:
                            try:
                                dao.inserir_oficio_pdf(
                                    arquivo.name[:255],
                                    conteudo,
                                    mapa_proc_of[proc_pdf],
                                )
                                concluir_operacao("PDF armazenado no MySQL.")
                            except mysql.connector.Error as e:
                                st.error(tratar_erro_mysql(e))

    with col_down:
        st.markdown("#### Baixar ou Excluir Ofício")
        if oficios:
            mapa_of = {
                f"#{o['ID']} - {o['Nome_Arquivo']} ({o['Camara']})": o["ID"]
                for o in oficios
            }
            of_label = st.selectbox("Selecione o ofício", list(mapa_of.keys()), key="sel_oficio")
            of_id = mapa_of[of_label]
            reg_pdf = dao.obter_oficio_pdf(of_id)

            if reg_pdf and reg_pdf["Arquivo_PDF"]:
                st.download_button(
                    label="Baixar PDF do Banco",
                    data=bytes(reg_pdf["Arquivo_PDF"]),
                    file_name=reg_pdf["Nome_Arquivo"],
                    mime="application/pdf",
                )

            if st.button("Excluir Ofício Selecionado", key="btn_del_oficio"):
                try:
                    dao.deletar_oficio(of_id)
                    concluir_operacao("Ofício excluído.")
                except mysql.connector.Error as e:
                    st.error(tratar_erro_mysql(e))

    if oficios:
        st.dataframe(pd.DataFrame(oficios), use_container_width=True, hide_index=True)
    else:
        st.info("Nenhum ofício cadastrado.")
