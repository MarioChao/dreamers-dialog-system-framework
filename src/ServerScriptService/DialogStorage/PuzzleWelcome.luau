--!strict

-- Puzzle Welcome Dialog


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
            speakerName = "???",
            dialogText = "Hello.\nWelcome to the game!",
        },
    },
    nextNodeId = "default2",
} :: DialogInfo.DialogNode

Module.default2 = {
    nodeId = "default2",
    entry = {
        imageData = {
            rightImage = StoredValues.images.getPresetScaledUserThumbnailImageData(417781436, "AvatarBust"),
        },
        textData = {
            speakerName = StoredValues.speakers.gameCreator,
            dialogText = "To start, vote for a puzzle by stepping on one of the plates with red outlines!",
        },
        optionsData = {
            options = {
                {
                    id = "how_to_play",
                    text = "How to play the game?",
                },
                {
                    id = "i_got_it",
                    text = "I got it!",
                },
            },
        },
    },
    optionId_nodeId = {
        how_to_play = "option1",
        i_got_it = "have_fun",
    },
} :: DialogInfo.DialogNode

Module.option1 = {
    nodeId = "option1",
    entry = {
        imageData = Module.default2.entry.imageData,
        textData = {
            speakerName = StoredValues.speakers.gameCreator,
            dialogText = (
                "In a new server, each game will start at the easiest difficulty.\n" ..
                "You can learn more about the games by searching up the name of the games online!"
            ),
        },
    },
    nextNodeId = "repeated",
} :: DialogInfo.DialogNode

Module.repeated = {
    nodeId = "repeated",
    entry = {
        imageData = Module.default2.entry.imageData,
        textData = {
            speakerName = StoredValues.speakers.gameCreator,
            dialogText = "Any more questions?",
        },
        optionsData = Module.default2.entry.optionsData,
    },
    optionId_nodeId = {
        how_to_play = "option1",
        i_got_it = "have_fun",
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
