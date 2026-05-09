# Generic Civ V ModBuddy Template

This template was made from your existing Civ V mod, but all specific names/IDs were replaced with generic placeholders.

## Main things to rename for each new civ

Search/replace these across the project:

- `GenericCivTemplate` = project/mod folder name
- `CIVILIZATION_GENERIC` = civilization database ID
- `LEADER_GENERIC` = leader database ID
- `TRAIT_GENERIC_CIV` = trait ID
- `UNIT_GENERIC_UNIQUE` = unique unit ID
- `BUILDING_GENERIC_UNIQUE` = unique building ID
- `GenericTraitLua` = Lua file/context name
- `GENERIC_CIV_ATLAS`, `GENERIC_LEADER_ATLAS`, `GENERIC_UNIT_ATLAS`, `GENERIC_BUILDING_ATLAS` = icon atlases
- `PLAYERCOLOR_GENERIC_CIV`, `COLOR_GENERIC_CIV_PRIMARY`, `COLOR_GENERIC_CIV_SECONDARY` = player colours

## Files you usually edit

- `XML/Civilization.xml` - civ ID, leader link, city names, UU/UB overrides, art style, Dawn of Man image.
- `XML/Leader.xml` - leader info, trait link, flavours.
- `XML/Trait.xml` - trait row.
- `XML/Unit.xml` - unique unit and promotion placeholders.
- `XML/Building.xml` - unique building placeholder.
- `XML/DummyBuildings.xml` - invisible Lua helper buildings.
- `Text/GameText.xml` - all visible names/help text.
- `Lua/GenericTraitLua.lua` - starter trait script.
- `XML/Art.xml` - icon atlases and colours.

## Dummy art included

The template includes basic placeholder DDS files so the project has something to load:

- Civ icons: `Art/Icons/GenericCiv_256.dds`, `128`, `80`, `64`, `45`
- Leader icons: `Art/Icons/GenericLeader_256.dds`, `128`, `80`, `64`, `45`
- Unit icons: `Art/Icons/GenericUnit_256.dds`, `128`, `80`, `64`, `45`
- Building icons: `Art/Icons/GenericBuilding_256.dds`, `128`, `80`, `64`, `45`
- Dawn of Man: `Art/Civ/DOM_GenericCiv.dds`

Replace these with real Civ V style DDS files later.

## ModBuddy setup notes

The important actions are already included in the `.civ5proj`:

- XML/Text files use `OnModActivated > UpdateDatabase`.
- `Lua/GenericTraitLua.xml` is registered as an `InGameUIAddin`.
- DDS art and Lua files are marked to import into VFS.

After copying this template, rename the folder/project, then search/replace the generic IDs.
