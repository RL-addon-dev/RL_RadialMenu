--[[
    Library menus' macros now click "lib" and the library key (RLRM_libportals) instead of the menu
    id (RLRM_12). A library menu gets a new id on each computer, but its key is the same
    everywhere, and account macros follow the account to any computer, so its macros now open it
    wherever they're used. This rewrites the bodies of the macros that click a library menu's id,
    keeping their name and icon. Other menus' macros keep clicking their menu id.

    Migrations run when the saved variables load, before the macros are, and macros can't be edited
    in combat. So the rewrite waits until the player is in the world and out of combat, and the
    flag is only saved once it has run. A session that ends first tries again the next time. The
    macros are shared by every computer, so another computer may have rewritten them already, and
    then there's nothing left to do.

    It does nothing on a computer that runs the addon for the first time. The library menus there
    are new and numbered differently, so a menu id in a macro made elsewhere could name the wrong
    one. Migration 003 creates them before this runs, so it checks Seeded instead, which start-up
    only saves after the migrations.
]]

local env = select(2, ...)
local Menu_Data = env.AX_Modules:Import("@\\Menu\\Data")
local Private = env.AX_Modules:Import("@\\Menu\\Data\\Private")
local Menu_Macros = env.AX_Modules:Await("@\\Menu\\Macros")

local FLAG = "LibraryMenuMacros"
-- A menu macro's body from before, capturing the menu id it clicks.
local OLD_MACRO_PATTERN = "^#rlrm\n/click RLRM_(%d+) Macro"

--- The saved library menus, by menu id.
---@param stored table
---@return table<string, Menu>
local function GetSavedLibraryMenus(stored)
    local menus = {}
    if type(stored.Menus) ~= "table" then return menus end
    for id, menu in pairs(stored.Menus) do
        if type(menu) == "table" and type(menu.library) == "string" then menus[tostring(id)] = menu end
    end
    return menus
end

--- Rewrites the macros that click one of library menus `menus`. Keeping the name keeps each
--- macro's index.
---@param menus table<string, Menu> by menu id
local function RewriteMacros(menus)
    for index = 1, GetNumMacros() do
        local body = GetMacroBody(index)
        local menu = body and menus[body:match(OLD_MACRO_PATTERN) or ""]
        if menu then
            local name, icon = GetMacroInfo(index)
            EditMacro(index, name, icon, Menu_Macros.GetBody(Menu_Data.GetMacroId(menu)))
        end
    end
end

--- Waits until the macros can be edited, then rewrites them and saves the flag.
---@param stored table
local function Run(stored)
    if not stored.Seeded then return end
    -- The runner saved the flag already. It's saved again once the macros are rewritten.
    stored[FLAG] = nil
    local menus = GetSavedLibraryMenus(stored)
    local waiter = CreateFrame("Frame")
    waiter:RegisterEvent("PLAYER_ENTERING_WORLD")
    waiter:SetScript("OnEvent", function(self)
        if InCombatLockdown() then
            self:RegisterEvent("PLAYER_REGEN_ENABLED")
            return
        end
        self:UnregisterAllEvents()
        RewriteMacros(menus)
        stored[FLAG] = true
    end)
end

Private.RegisterMigration({ flag = FLAG, db = Private.MigrationDB.Account, run = Run })
