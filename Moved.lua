-- Moved.lua -- GuildKeeper_Chat moved into GuildKeeper (2026-12-06): guild chat recording is GuildKeeper's own, on by default.
--
-- WHY A STUB AND NOT NOTHING. The game keeps saved data in a file named after the addon's folder
-- (WTF/.../SavedVariables/GuildKeeper_Chat.lua), and loads it only for an addon of that name that declares it. This stub
-- declares GuildKeeperChatDB and does nothing else with it, so GuildKeeper can copy the guild lines of the old history into its
-- own (GuildKeeperChat, GuildKeeper/Chat/Recorder.lua CR.AdoptAll), once. The table is never changed here or there:
-- the rest of the old history (whispers, trade, system lines) stays in this file for the Mac archive to read.
-- It registers no commands and records nothing.

local ADDON = ...

local WORDS = {
	enUS = { "now part of GuildKeeper (Options > AddOns > GuildKeeper > Chat). This addon only carried your old chat history across and can be switched off.",
		"now part of GuildKeeper. Turn GuildKeeper on to record guild chat; your old history is kept." },
	deDE = { "jetzt Teil von GuildKeeper (Optionen > AddOns > GuildKeeper > Chat). Dieses Addon hat nur deinen alten Chatverlauf übertragen und kann ausgeschaltet werden.",
		"jetzt Teil von GuildKeeper. Schalte GuildKeeper ein, um den Gildenchat aufzuzeichnen; dein alter Verlauf bleibt erhalten." },
	frFR = { "fait désormais partie de GuildKeeper (Options > AddOns > GuildKeeper > Chat). Cet addon n'a fait que transmettre votre ancien historique et peut être désactivé.",
		"fait désormais partie de GuildKeeper. Activez GuildKeeper pour enregistrer le canal de guilde ; votre ancien historique est conservé." },
	esES = { "ahora forma parte de GuildKeeper (Opciones > AddOns > GuildKeeper > Chat). Este addon solo ha traído tu historial antiguo y se puede desactivar.",
		"ahora forma parte de GuildKeeper. Activa GuildKeeper para grabar el chat de hermandad; tu historial antiguo se conserva." },
	ruRU = { "теперь часть GuildKeeper (Настройки > Модификации > GuildKeeper > Чат). Этот аддон лишь перенёс вашу старую историю чата, его можно отключить.",
		"теперь часть GuildKeeper. Включите GuildKeeper, чтобы записывать чат гильдии; ваша старая история сохранена." },
}

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	local locale = type(GetLocale) == "function" and GetLocale() or "enUS"
	local words = WORDS[locale] or WORDS.enUS
	local loaded = C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("GuildKeeper")
	print("|cffffd200" .. ADDON .. ":|r " .. (loaded and words[1] or words[2]))
end)
