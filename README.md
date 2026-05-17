# dreamers-dialog-system-framework

Easily create dialog sequences using [Dreamer's Dialog System](https://github.com/MarioChao/dreamers-dialog-system).

## Terminology

The singular term "dialog node" refers to one dialog text with its potential options.

The plural term "dialog nodes" refers to a dialog "tree" containing "multiple nodes" and the connections between them.

## Usage

Make sure that the `Folders` are under the correct containers:
- `Modules` and `SoundEffects` under `ReplicatedStorage`.
- `DialogStorage` and `Scripts` under `ServerScriptService`.
- `_Instances` under `Workspace`.

### Initial dialogue

The `DialogMain` script (under `ServerScriptService` > `Scripts`)
contains [attributes](https://create.roblox.com/docs/scripting/attributes#create-attributes)
for showing dialog nodes to players upon joining.
- `InitDialogEnabled`: whether to show initial dialog nodes to players.
- `InitNodesModule`: name of the initial dialog nodes module under `DialogStorage`.
- `InitNodeId`: id of the starting node in the module.

### Activated dialogue

The `TemplateDialogSource` part (under `Workspace` > `_Instances`) contains child configs for setting up activated dialogs.
- The `ProximityPrompt` and `ContainerEventConfig` determine how the dialog is activated (see [ContainerEvent](https://github.com/MarioChao/container-event)).
- The `DialogSourceConfig` contains attributes indicating which dialog nodes will be shown.
    - `NodesModule`: name of the dialog nodes module under `DialogStorage`.
    - `StartNodeId`: id of the starting node in the module.

## Credits

Dependencies:
- [ContainerEvent](https://github.com/MarioChao/container-event) to easily detect common interactions.
- [ContainerMechanic](https://github.com/MarioChao/container-mechanic) to simplify `CollectionService` tags.
- [DialogSystem](https://github.com/MarioChao/dreamers-dialog-system) (aka Dreamer's Dialog System).
