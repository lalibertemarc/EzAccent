-- Options page: Esc > Options > AddOns > EzAccent. Built at login, once the saved variables exist.
local _, ns = ...

function ns.BuildSettings(raceAccent)
    local category, layout = Settings.RegisterVerticalLayoutCategory("EzAccent")
    ns.settingsCategory = category

    local function Header(text)
        layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(text))
    end

    local function Button(name, text, onClick, tooltip)
        layout:AddInitializer(CreateSettingsButtonInitializer(name, text, onClick, tooltip, false))
    end

    Header("Your character")
    -- Per character, like /acc accent and /acc thick.
    local accent = Settings.RegisterAddOnSetting(category, "EZACCENT_ACCENT", "accent", EzAccentCharDB,
        Settings.VarType.String, "Accent", raceAccent)
    accent:SetValueChangedCallback(function() ns.Share() end)
    Settings.CreateDropdown(category, accent, function()
        local container = Settings.CreateControlTextContainer()
        for _, a in ipairs(ns.ACCENTS) do container:Add(a.key, a.label, a.desc) end
        return container:GetData()
    end, "The accent this character speaks in. Each character has their own; orcs, trolls, dwarves and Forsaken start in theirs.")
    local thick = Settings.RegisterAddOnSetting(category, "EZACCENT_THICK", "thick", EzAccentCharDB,
        Settings.VarType.Boolean, "Lay it on thick", false)
    thick:SetValueChangedCallback(function() ns.Share() end)
    Settings.CreateCheckbox(category, thick,
        "Orcs talk like grunts, trolls go full Darkspear, dwarves speak broad Scots with some Gaelic, and undead lose their jaw (only another jawless EzAccent user understands them).")
    local mouth = Settings.RegisterAddOnSetting(category, "EZACCENT_MOUTH", "mouth", EzAccentCharDB,
        Settings.VarType.String, "Mouth full", "none")
    Settings.CreateDropdown(category, mouth, function()
        local container = Settings.CreateControlTextContainer()
        for _, m in ipairs(ns.MOUTHS_LIST) do container:Add(m.key, m.label, m.desc) end
        return container:GetData()
    end, "Talk with your mouth full, over whatever accent you have: muffled th and s, a chew now and then, a gulp at the end. Your other addons' lines (Buff Me Please, Bones…) are said with it too, while sharing is on. /acc mouth switches it too.")
    -- Account-wide, like /acc share.
    local share = Settings.RegisterAddOnSetting(category, "EZACCENT_SHARE", "share", EzAccentDB,
        Settings.VarType.Boolean, "Set my other addons' accents too", true)
    Settings.CreateCheckbox(category, share,
        "Changing the accent above also sets it in your other addons that speak in one (Buff Me Please, Curious Stranger, "
        .. "Bones, Fortune Teller, EzBlessings, EzMinion, Dead But Delicious), to the nearest one each has "
        .. "(EzMinion and Dead But Delicious only speak undead: any other accent turns theirs off). Their own accent settings still change theirs alone.")
    Button("Sample line", "Preview", function() ns.Test(ns.SAMPLE) end,
        "Prints a few versions of a sample line in this accent to your chat. Only you see them.")

    Header("The box")
    Button("Accent box", "Open", function() ns.OpenBox() end,
        "A small edit box of its own: Enter says the line, a leading /y, /p, /w name... picks the channel, Escape closes it. Drag it to move it.")
    Button("Box position", "Reset", function() ns.ResetBox() end, "Puts the box back above your action bars.")
    -- No inline binding rows or search tags: they taint the options search in Forever.
    Button("Key binding", "Key Bindings",
        function() Settings.OpenToCategory(Settings.KEYBINDINGS_CATEGORY_ID, "EzAccent") end,
        "Bind a key to open the box in the EzAccent section of the Key Bindings page.")

    Settings.RegisterAddOnCategory(category)
end
