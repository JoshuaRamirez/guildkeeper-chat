-- Chat.lua
-- GuildKeeper Chat: a GuildKeeper plugin. GuildKeeper holds the recorder (Chat/Recorder.lua, Chat/API.lua,
-- UI/ChatFrame.lua); this folder switches on chat (GuildKeeper.Activate, GuildKeeper/Core/Core.lua) and owns the
-- saved variable the history lives in, GuildKeeperChatDB, which the core reads at PLAYER_LOGIN. Design:
-- docs/design/2026-11-28-guildkeeper-fat-core-thin-shells.md, section 5.

local ADDON = ...
local GK = rawget(_G, "GuildKeeper")
if not (type(GK) == "table" and type(GK.Activate) == "function") then return end -- no GuildKeeper: nothing to switch on

for _, capability in ipairs({ "chat" }) do
	GK.Activate(capability, ADDON)
end
