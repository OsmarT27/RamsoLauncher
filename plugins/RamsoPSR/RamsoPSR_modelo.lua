-- RamsoLight PSR V1.2 ---------------

------------ CONFIGURACAO (gerada pelo instalador - rode o INSTALAR de novo para mudar) --------
local CONFIG = {
    MODO_AUTOMATICO = @@MODO_AUTOMATICO@@,       -- true = usa a configuracao abaixo | false = pergunta tudo (modo manual)

    -- Partial
    NOME_PARTIAL      = "@@NOME_PARTIAL@@", -- nome do show do partial (arquivo NOME.show.gz na raiz do drive)
    PERGUNTAR_PARTIAL = @@PERGUNTAR_PARTIAL@@,      -- true = pergunta o nome do partial a cada execucao (NOME_PARTIAL vira sugestao)
    DRIVE_PSR         = "@@DRIVE_PSR@@",        -- onde esta o partial: "1" = Console, "4" = USB

    -- Nomes dos backups: PREFIXO + NOME_PARTIAL (+ data/hora, se ativado)
    PREFIXO_BACKUP_ORIGINAL = "@@PREFIXO_BACKUP_ORIGINAL@@",  -- backup do show da locadora (antes do PSR)
    PREFIXO_BACKUP_FINAL    = "@@PREFIXO_BACKUP_FINAL@@",     -- backup do show ja com o PSR aplicado (depois)

    USAR_DATA_HORA     = @@USAR_DATA_HORA@@,    -- true = adiciona _DDMM_HHMM no nome dos backups (nunca sobrescreve)
    AVISAR_SOBRESCRITA = @@AVISAR_SOBRESCRITA@@,    -- true = avisa quando USAR_DATA_HORA = false (backup de mesmo nome e substituido)

    BACKUP_FINAL    = @@BACKUP_FINAL@@,       -- true = salva um backup tambem depois do PSR
    USAR_PENDRIVE   = @@USAR_PENDRIVE@@,      -- true = tambem salva os backups no pendrive (drive 4)

    -- Limpeza
    LIMPAR_ANTES    = @@LIMPAR_ANTES@@,      -- true = apaga Presets/Groups/Layouts antes do PSR
    APAGAR_DMX      = @@APAGAR_DMX@@,       -- true = apaga DmxUniverse 1 antes do PSR

    -- System Monitor
    MOSTRAR_LOG     = @@MOSTRAR_LOG@@,      -- true = mostra os comandos (>>) no System Monitor | false = so o titulo e erros

    -- Itens a importar (true = importa | false = ignora)
    IMPORTAR = {
        Groups            = @@IMP_Groups@@,
        Layouts           = @@IMP_Layouts@@,
        PresetDimmer      = @@IMP_PresetDimmer@@,
        PresetPosition    = @@IMP_PresetPosition@@,
        PresetGobo        = @@IMP_PresetGobo@@,
        PresetColor       = @@IMP_PresetColor@@,
        PresetBeam        = @@IMP_PresetBeam@@,
        PresetFocus       = @@IMP_PresetFocus@@,
        PresetControl     = @@IMP_PresetControl@@,
        PresetALL         = @@IMP_PresetALL@@,
    },
}
------------ FIM DA CONFIGURACAO ----------------------------

-- Lista de itens (nome exibido, chave da config, comando)
local ITENS = {
    { "Groups",          "Groups",         "PSR Group 1 Thru At Group 100 /o" },
    { "Layouts",         "Layouts",        "PSR Layout 1 Thru At Layout 100 /o" },
    { "Preset Dimmer",   "PresetDimmer",   "PSR Preset 1.1 Thru At Preset 1.100 /o" },
    { "Preset Position", "PresetPosition", "PSR Preset 2.1 Thru At Preset 2.100 /o" },
    { "Preset Gobo",     "PresetGobo",     "PSR Preset 3.1 Thru At Preset 3.100 /o" },
    { "Preset Color",    "PresetColor",    "PSR Preset 4.1 Thru At Preset 4.100 /o" },
    { "Preset Beam",     "PresetBeam",     "PSR Preset 5.1 Thru At Preset 5.100 /o" },
    { "Preset Focus",    "PresetFocus",    "PSR Preset 6.1 Thru At Preset 6.100 /o" },
    { "Preset Control",  "PresetControl",  "PSR Preset 7.1 Thru At Preset 7.100 /o" },
    { "Preset ALL",      "PresetALL",      "PSR Preset 0.1 Thru At Preset 0.100 /o" },
}

------------ Log (so aparece se MOSTRAR_LOG estiver ativo) ---
local log_ativo = false

local function log(msg)
    if log_ativo then gma.feedback(msg) end
end

------------ Funcao segura de execucao de comandos ----------
local function safe_cmd(cmd)
    log(">> " .. cmd)
    local ok, err = pcall(function() gma.cmd(cmd) end)
    if not ok then gma.feedback("ERRO: " .. tostring(err)) end
    gma.sleep(0.1)
end

------------ Funcao de pergunta sim/nao ---------------------
local function ask_yesno(msg)
    local resp = gma.textinput(msg, "1=SIM, 2=NAO")
    if resp and tonumber(resp) == 1 then return true end
    return false
end

local function sim_nao(v) if v then return "SIM" else return "NAO" end end

------------ Limpa o nome digitado (espacos e .show.gz) -----
local function limpar_nome(n)
    n = tostring(n or "")
    n = n:match("^%s*(.-)%s*$")
    n = (n:gsub("%.show%.gz$", ""))
    return n
end

------------ Salva backup no console (e no pendrive, se ativo)
local function salvar_backup(nome_arq, usar_pendrive)
    safe_cmd("SelectDrive 1")
    safe_cmd('SaveShow "' .. nome_arq .. '" /nc')
    if usar_pendrive then
        safe_cmd("SelectDrive 4")
        safe_cmd('SaveShow "' .. nome_arq .. '" /nc')
        safe_cmd("SelectDrive 1")
    end
end

------------ Funcao principal -------------------------------
local function main()
    gma.feedback("RamsoLight PSR V1.2")
    log_ativo = CONFIG.MOSTRAR_LOG and true or false

------------ Valida a configuracao --------------------------
    local nome = limpar_nome(CONFIG.NOME_PARTIAL)
    if nome == "" then
        return gma.gui.msgbox("RamsoPSR", "NOME_PARTIAL invalido na configuracao.")
    end
    local drive_psr = CONFIG.DRIVE_PSR
    if drive_psr ~= "1" and drive_psr ~= "4" then
        return gma.gui.msgbox("RamsoPSR", "DRIVE_PSR invalido na configuracao (use \"1\" ou \"4\").")
    end

    local prefixo_orig  = CONFIG.PREFIXO_BACKUP_ORIGINAL or "SHOW_ORIGINAL_"
    local prefixo_final = CONFIG.PREFIXO_BACKUP_FINAL or "SHOW_FINAL_"

    local usar_pendrive = CONFIG.USAR_PENDRIVE
    local limpar        = CONFIG.LIMPAR_ANTES
    local apagar_dmx    = CONFIG.APAGAR_DMX
    local usar_data     = CONFIG.USAR_DATA_HORA
    local backup_final  = CONFIG.BACKUP_FINAL
    local selecionados  = {}

    if CONFIG.MODO_AUTOMATICO then
        if CONFIG.PERGUNTAR_PARTIAL then
            local n = gma.textinput("Nome do show do partial", nome)
            if n and limpar_nome(n) ~= "" then nome = limpar_nome(n) end
        end
        for _, item in ipairs(ITENS) do
            if CONFIG.IMPORTAR[item[2]] then table.insert(selecionados, item) end
        end
    else
------------ Modo manual: todas as perguntas ----------------
        if not ask_yesno("Iniciar RamsoPSR?") then
            gma.gui.msgbox("RamsoPSR", "Cancelado pelo usuario.")
            return
        end
        local n = gma.textinput("Nome do show do partial (backup: " .. prefixo_orig .. "NOME)", nome)
        if n and limpar_nome(n) ~= "" then nome = limpar_nome(n) end

        local d = gma.textinput("Drive do PSR (1=Console, 4=USB)", drive_psr)
        if d ~= "1" and d ~= "4" then
            gma.gui.msgbox("RamsoPSR", "Drive invalido. Cancelado.")
            return
        end
        drive_psr = d

        usar_data = ask_yesno("Adicionar data e hora no nome dos backups?")
        if not usar_data and CONFIG.AVISAR_SOBRESCRITA then
            if not ask_yesno("Sem data/hora, um backup de mesmo nome sera SUBSTITUIDO. Continuar?") then
                gma.gui.msgbox("RamsoPSR", "Cancelado pelo usuario.")
                return
            end
        end

        usar_pendrive = ask_yesno("Pendrive disponivel para backup?")
        backup_final  = ask_yesno("Salvar backup final depois do PSR?")
        limpar        = ask_yesno("Deseja limpar Presets, Groups e Layouts antes do PSR?")
        apagar_dmx    = ask_yesno("Apagar DmxUniverse 1?")
        log_ativo     = ask_yesno("Mostrar comandos no System Monitor?")

        if ask_yesno("Importar TUDO (Groups, Layouts e todos os Presets)?") then
            for _, item in ipairs(ITENS) do table.insert(selecionados, item) end
        else
            for _, item in ipairs(ITENS) do
                if ask_yesno("Importar " .. item[1] .. "?") then table.insert(selecionados, item) end
            end
        end
    end

    if nome == "" then
        return gma.gui.msgbox("RamsoPSR", "Nome do partial invalido.")
    end

------------ Tela de confirmacao (modo automatico) ----------
    if CONFIG.MODO_AUTOMATICO then
        local nomes = {}
        for _, item in ipairs(selecionados) do table.insert(nomes, item[1]) end
        local lista = (#nomes == 0) and "NENHUM" or table.concat(nomes, ", ")

        local previa = usar_data and "_DDMM_HHMM" or ""
        local resumo = "Partial: " .. nome .. ".show.gz (drive " .. drive_psr .. ")\n" ..
                       "Backup original: " .. prefixo_orig .. nome .. previa ..
                           " (interno" .. (usar_pendrive and " + pendrive" or "") .. ")\n" ..
                       "Backup final: " .. (backup_final and (prefixo_final .. nome .. previa) or "NAO") .. "\n" ..
                       "Data/hora no nome: " .. sim_nao(usar_data) .. "\n"
        if not usar_data and CONFIG.AVISAR_SOBRESCRITA then
            resumo = resumo .. "ATENCAO: sem data/hora, backup de mesmo nome sera substituido.\n"
        end
        resumo = resumo ..
                       "Limpar antes: " .. sim_nao(limpar) .. "\n" ..
                       "Apagar DmxUniverse 1: " .. sim_nao(apagar_dmx) .. "\n" ..
                       "Importar: " .. lista
        gma.gui.msgbox("RamsoPSR - Configuracao", resumo)
        if not ask_yesno("Executar com essa configuracao?") then
            gma.gui.msgbox("RamsoPSR", "Cancelado pelo usuario.")
            return
        end
    end

------------ Nomes finais dos backups ------------------------
    local carimbo      = usar_data and os.date("_%d%m_%H%M") or ""
    local nome_backup  = prefixo_orig .. nome .. carimbo
    local nome_final   = prefixo_final .. nome .. carimbo

------------ Backup unico do show da locadora ---------------
    log(">> Backup do show da locadora: " .. nome_backup)
    salvar_backup(nome_backup, usar_pendrive)

------------ Limpeza opcional --------------------------------
    if limpar then
        log(">> Limpando dados...")
        safe_cmd("ClearAll")
        safe_cmd("Delete Preset 0.30 Thru 100 /nc")
        safe_cmd("Delete Group 40 Thru 100 /nc")
        for t = 1, 9 do
            safe_cmd("Delete Preset " .. t .. ".30 Thru " .. t .. ".100 /nc")
        end
        safe_cmd("Delete Layout 20 Thru 100 /nc")
    else
        log(">> Limpeza ignorada.")
    end

    if apagar_dmx then
        safe_cmd("Delete DmxUniverse 1 Thru /nc")
    end

------------ Saindo da sessao e importando -------------------
    log(">> Saindo da sessao...")
    safe_cmd("LeaveSession")
    gma.sleep(1.0)

    local importados = {}

    -- pcall garante que o JoinSession sempre sera executado, mesmo se algo falhar
    local ok, err = pcall(function()
        safe_cmd("SelectDrive " .. drive_psr)
        safe_cmd('PSRPrepare "' .. nome .. '.show.gz" /uo /nc')
        for _, item in ipairs(selecionados) do
            safe_cmd(item[3])
            table.insert(importados, item[1])
        end
    end)
    if not ok then gma.feedback("ERRO NA IMPORTACAO: " .. tostring(err)) end

------------ Voltando a sessao -------------------------------
    log(">> Voltando a sessao...")
    safe_cmd("JoinSession")
    gma.sleep(1.0)

------------ Backup final (depois do PSR) --------------------
    if backup_final then
        log(">> Backup final: " .. nome_final)
        salvar_backup(nome_final, usar_pendrive)
    end

------------ Resumo final ------------------------------------
    local final = "=== RamsoPSR Finalizado ===\n\nBackup original: " .. nome_backup .. "\n"
    if backup_final then final = final .. "Backup final: " .. nome_final .. "\n" end
    final = final .. "\nItens importados:\n"
    if #importados == 0 then
        final = final .. "Nenhum item importado.\n"
    else
        for _, nome_item in ipairs(importados) do
            final = final .. "- " .. nome_item .. " -> OK\n"
        end
    end
    if not ok then final = final .. "\nATENCAO: houve erro durante a importacao. Verifique o arquivo " .. nome .. ".show.gz\n" end
    gma.gui.msgbox("RamsoPSR", final)

------------ Menu FixtureSchedule ----------------------------
    safe_cmd("Menu FixtureSchedule")
end

return main
