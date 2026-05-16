--!strict

-- Dialog Actions


---------- Services ----------

local ReplicatedStorage = game:GetService("ReplicatedStorage")


---------- Imports ----------

local _Modules = ReplicatedStorage:WaitForChild("Modules")
local DialogSystem = require(_Modules:WaitForChild("DialogSystem"))

local _DialogStorage = script.Parent.Parent.Parent:WaitForChild("DialogStorage")
local _Assets = _DialogStorage:WaitForChild("_Assets")
local DialogInfo = require(_Assets:WaitForChild("DialogInfo"))


---------- Local functions ----------

local setPlayerDialog
local setPlayerStoredDialog


----- Set dialog -----

setPlayerDialog = function(player: Player, dialogNodes: {DialogInfo.DialogNode}, startId: string)
    DialogSystem.storeDialogNodesForPlayer(player, dialogNodes)
    DialogSystem.setDialogNodeIdForPlayer(player, startId)
end

setPlayerStoredDialog = function(player: Player, nodesModuleName: string, startId: string, willOverwriteExisting: boolean)
    -- If not overwriting, check if already in dialog
    if not willOverwriteExisting and DialogSystem.getIsPlayerInDialog(player) then
        return
    end

    -- Set dialog
    local _Nodes = _DialogStorage:FindFirstChild(nodesModuleName)
    if _Nodes then
        local Nodes = require(_Nodes) :: {DialogInfo.DialogNode}
        setPlayerDialog(player, Nodes, startId)
    else
        warn(`[Dialog Actions]: No dialog nodes module found with name '{nodesModuleName}'.`)
    end
end


---------- Module ----------

local Module = {}


----- Module fields -----

Module.setPlayerStoredDialog = setPlayerStoredDialog


---------- Return module ----------

table.freeze(Module)
return Module
