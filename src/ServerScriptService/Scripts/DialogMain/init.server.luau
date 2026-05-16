--!strict

-- Dialog Main


---------- Services ----------

local Players = game:GetService("Players")


---------- Imports ----------

local DialogActions = require(script:WaitForChild("DialogActions"))
local DialogSourceSetUp = require(script:WaitForChild("DialogSourceSetUp"))


---------- Constants ----------

local Constants = {}

Constants.initialDialogEnabled = script:GetAttribute("InitDialogEnabled")
Constants.initialNodesModule = script:GetAttribute("InitNodesModule")
Constants.initialNodeId = script:GetAttribute("InitNodeId") or "start"

table.freeze(Constants)


---------- Local functions ----------

local onPlayerAdded
local setUpPlayerAdded


----- Player added -----

onPlayerAdded = function(player: Player)
    DialogActions.setPlayerStoredDialog(player, Constants.initialNodesModule, Constants.initialNodeId, true)
end

setUpPlayerAdded = function()
    local initialPlayers = Players:GetPlayers()
    task.defer(function()
        for _, player in initialPlayers do
            task.defer(onPlayerAdded, player)
        end
    end)
    Players.PlayerAdded:Connect(onPlayerAdded)
end


----- Main -----

local function main()
    if Constants.initialDialogEnabled then
        setUpPlayerAdded()
    end
    DialogSourceSetUp.setUpTaggedObjects()
end


---------- Calling function ----------

main()
