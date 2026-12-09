-- =========================================
-- LAYOUT MERGER 1.3
-- grandMA2 3.9 - empilha layouts via XML
-- Empilhamento vertical, blocos centralizados em X
-- =========================================

local DIRECTION = @@DIRECTION@@   -- -1 empilha para Y menor, 1 para Y maior (inverta se ficar ao contrario)
local MERGED_NAME = "@@MERGED_NAME@@"
local CENTRALIZAR_X = @@CENTRALIZAR_X@@
local DEFAULT_SOURCES = "@@ORIGENS_PADRAO@@"
local DEFAULT_DEST = "@@DESTINO_PADRAO@@"
local DEFAULT_SPACING = "@@ESPACAMENTO_PADRAO@@"
local SLEEP_TIME = @@TEMPO_ESPERA@@

local function fmt(n)
    local s = string.format("%.4f", n)
    s = string.gsub(s, "0+$", "")
    s = string.gsub(s, "%.$", "")
    return s
end

local function readFile(p)
    local f = io.open(p, "rb")
    if not f then return nil end
    local s = f:read("*a")
    f:close()
    return s
end

-- blocos de topo sem atributos: <Tag>...</Tag>
local function blocks(s)
    local order, map = {}, {}
    for tag, inner in string.gmatch(s, "<(%w+)>(.-)</%1>") do
        if not map[tag] then
            map[tag] = {}
            table.insert(order, tag)
        end
        table.insert(map[tag], inner)
    end
    return order, map
end

local function Main()
    local sources = gma.textinput("LAYOUT MERGER", DEFAULT_SOURCES)
    if not sources or sources == "" then return end

    local destination = gma.textinput("LAYOUT DE DESTINO", DEFAULT_DEST)
    if not destination or not string.match(destination, "^%d+$") then
        gma.gui.msgbox("Erro", "Layout de destino invalido.")
        return
    end

    local spacingStr = gma.textinput("ESPACAMENTO VERTICAL (unidades)", DEFAULT_SPACING)
    local spacing = tonumber(spacingStr)
    if not spacing then
        gma.gui.msgbox("Erro", "Espacamento invalido.")
        return
    end

    local layouts, seen = {}, {}
    for id in string.gmatch(sources, "[^,%s]+") do
        if not string.match(id, "^%d+$") then
            gma.gui.msgbox("Erro", "Numero de layout invalido: " .. id)
            return
        end
        if tonumber(id) == tonumber(destination) then
            gma.gui.msgbox("Erro", "O destino nao pode ser um layout de origem.")
            return
        end
        if not seen[id] then
            seen[id] = true
            table.insert(layouts, id)
        end
    end
    if #layouts == 0 then return end

    for _, id in ipairs(layouts) do
        if not gma.show.getobj.handle("Layout " .. id) then
            gma.gui.msgbox("Erro", "Layout " .. id .. " nao existe.")
            return
        end
    end

    local msg = "Mesclar " .. #layouts .. " layouts no Layout " .. destination .. "?"
    if gma.show.getobj.handle("Layout " .. destination) then
        msg = msg .. "\nO Layout " .. destination .. " ja existe e sera substituido."
    end
    if not gma.gui.confirm("LAYOUT MERGER", msg) then return end

    local dir = gma.show.getvar("PATH") .. "/importexport/"
    local files = {}

    -- 1) Exporta cada origem
    for _, id in ipairs(layouts) do
        local name = "lm_tmp_" .. id
        os.remove(dir .. name .. ".xml")
        gma.feedback("Exportando Layout " .. id)
        gma.cmd('Export Layout ' .. id .. ' "' .. name .. '" /nc')
        gma.sleep(SLEEP_TIME)
        local s = readFile(dir .. name .. ".xml")
        if not s then
            gma.gui.msgbox("Erro", "Nao achei o XML exportado em:\n" .. dir .. name .. ".xml")
            return
        end
        files[#files + 1] = { name = name, text = s }
    end

    -- 2) Calcula bounds, offsets e junta os blocos
    local first = files[1].text
    local header = string.match(first, "^(.-)<Group") or ""
    local gOpen = string.match(first, "(<Group[^>]*>)")
    local ldOpen = string.match(first, "(<LayoutData[^>]*>)")
    if not gOpen or not ldOpen then
        gma.gui.msgbox("Erro", "Formato de XML inesperado (sem Group/LayoutData).")
        return
    end
    gOpen = string.gsub(gOpen, 'name="[^"]*"', 'name="' .. MERGED_NAME .. '"')

    local preOrder, preMap = {}, {}
    local ldOrder, ldMap = {}, {}
    local appearance = string.match(first, "(<Appearance[^>]*/>)") or ""
    local prevEdge = nil
    local refCenter = nil

    local function addBlocks(order, map, o2, m2)
        for _, tag in ipairs(o2) do
            if not map[tag] then
                map[tag] = {}
                table.insert(order, tag)
            end
            for _, inner in ipairs(m2[tag]) do
                table.insert(map[tag], inner)
            end
        end
    end

    for i, f in ipairs(files) do
        local pre = string.match(f.text, "<Group[^>]*>(.-)<LayoutData") or ""
        local ld = string.match(f.text, "<LayoutData[^>]*>(.-)</LayoutData>") or ""

        local minY, maxY, minX, maxX
        for attrs in string.gmatch(ld, "<%w+%s([^>]*center_y=[^>]*)>") do
            local cy = tonumber(string.match(attrs, 'center_y="([^"]+)"'))
            local cx = tonumber(string.match(attrs, 'center_x="([^"]+)"'))
            local h = tonumber(string.match(attrs, 'size_h="([^"]+)"')) or 1
            local w = tonumber(string.match(attrs, 'size_w="([^"]+)"')) or 1
            if cy then
                local lo, hi = cy - h / 2, cy + h / 2
                if not minY or lo < minY then minY = lo end
                if not maxY or hi > maxY then maxY = hi end
            end
            if cx then
                local lo, hi = cx - w / 2, cx + w / 2
                if not minX or lo < minX then minX = lo end
                if not maxX or hi > maxX then maxX = hi end
            end
        end

        local offset = 0
        if minY then
            if i > 1 and prevEdge then
                if DIRECTION < 0 then
                    offset = (prevEdge - spacing) - maxY
                else
                    offset = (prevEdge + spacing) - minY
                end
            end
            prevEdge = (DIRECTION < 0) and (minY + offset) or (maxY + offset)
        end

        local xOffset = 0
        if CENTRALIZAR_X and minX then
            local center = (minX + maxX) / 2
            if not refCenter then
                refCenter = center
            else
                xOffset = refCenter - center
            end
        end

        gma.feedback("Layout " .. layouts[i] .. " offset Y = " .. fmt(offset) ..
                     " | offset X = " .. fmt(xOffset))

        ld = string.gsub(ld, 'center_y="([^"]+)"', function(v)
            return 'center_y="' .. fmt(tonumber(v) + offset) .. '"'
        end)
        if xOffset ~= 0 then
            ld = string.gsub(ld, 'center_x="([^"]+)"', function(v)
                return 'center_x="' .. fmt(tonumber(v) + xOffset) .. '"'
            end)
        end

        local o1, m1 = blocks(pre)
        addBlocks(preOrder, preMap, o1, m1)
        local o2, m2 = blocks(ld)
        addBlocks(ldOrder, ldMap, o2, m2)
    end

    -- 3) Monta o XML final
    local out = { header, gOpen, "\n", appearance, "\n" }
    for _, tag in ipairs(preOrder) do
        out[#out + 1] = "<" .. tag .. ">" .. table.concat(preMap[tag]) .. "</" .. tag .. ">\n"
    end
    out[#out + 1] = ldOpen .. "\n"
    for _, tag in ipairs(ldOrder) do
        out[#out + 1] = "<" .. tag .. ">" .. table.concat(ldMap[tag]) .. "</" .. tag .. ">\n"
    end
    out[#out + 1] = "</LayoutData>\n</Group>\n</MA>\n"

    local fo = io.open(dir .. "lm_merged.xml", "wb")
    if not fo then
        gma.gui.msgbox("Erro", "Nao consegui gravar em:\n" .. dir)
        return
    end
    fo:write(table.concat(out))
    fo:close()

    -- 4) Importa no destino e limpa temporarios
    gma.cmd('Import "lm_merged" At Layout ' .. destination .. ' /nc')
    gma.sleep(SLEEP_TIME)
    for _, f in ipairs(files) do os.remove(dir .. f.name .. ".xml") end
    os.remove(dir .. "lm_merged.xml")

    gma.gui.msgbox("LAYOUT MERGER", "Mesclagem concluida no Layout " .. destination .. ".")
end

return Main
