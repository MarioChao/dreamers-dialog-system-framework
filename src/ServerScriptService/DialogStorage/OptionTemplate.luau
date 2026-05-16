--!strict

-- Template Dialog


---------- Imports ----------

local _Assets = script.Parent:WaitForChild("_Assets")
local DialogInfo = require(_Assets:WaitForChild("DialogInfo"))
local StoredValues = require(_Assets:WaitForChild("StoredValues"))


---------- Module ----------

local Module = {}


----- Module fields -----

Module.start = {
    nodeId = "start",
    entry = {
        imageData = {
            rightImage = StoredValues.images.getPresetScaledUserThumbnailImageData(417781436, "Avatar"),
        },
        textData = {
            speakerName = StoredValues.speakers.gameCreator,
            dialogText = (
                "Hello.\n" ..
                "Welcome to the game!"
            ),
        },
        optionsData = {
            options = {
                {
                    id = "next",
                    text = "Hi Panicks28. Filler, filler, filler text.",
                }
            }
        },
    },
    optionId_nodeId = {
        next = "have_fun",
    },
} :: DialogInfo.DialogNode

Module.have_fun = {
    nodeId = "have_fun",
    entry = {
        imageData = Module.start.entry.imageData,
        textData = {
            speakerName = StoredValues.speakers.gameCreator,
            dialogText = "Have fun!",
        },
    },
    nextNodeId = DialogInfo.constants.CLOSE_NODE_ID,
} :: DialogInfo.DialogNode


---------- Return module ----------

table.freeze(Module)
return Module
