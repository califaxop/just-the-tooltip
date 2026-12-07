# Just the Tooltip!: API compatibility (WoW: Forever, Interface 16001)

Status labels:
- **Verified in WoW Forever**: seen working in the game (the author's reports, screenshots,
  `/jtt debug`, `/jtt trace`, `/jtt report`), or read the same way by another of the author's
  addons that is verified in game.
- **Verified by source / documentation**: Blizzard's API documentation, or the source of the
  addon or code that uses it; not yet observed on Forever.
- **Inferred but untested**: assumed from behaviour or from other clients.
- **Unsupported**: not available, or not used.

Every call whose answer can be hidden goes through `ns.Safe` (1.6.0): missing, erroring or secret
values become nil. Since 1.8.0, each information category lists the functions it needs
(`Facts.CATEGORIES`); `/jtt info` shows which this client lacks.

## Tooltip system

| API | Use | Status |
|---|---|---|
| `TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item / Spell / UnitAura / Unit, fn(tip, data))`, `data.id`, `data.hyperlink` | lines after the game's: IDs, item level, sources, target line, colours | Verified in WoW Forever (these lines show) |
| `Enum.TooltipDataType.Corpse`, `.Object` | hide a corpse's or an object's tooltip when the mouse leaves | In use since 1.3.x; that it fires for every corpse and object: Inferred (M2) |
| `GameTooltip_SetDefaultAnchor(tip, parent)` (hooked) | follow the cursor, your own spot | Verified in WoW Forever |
| `GameTooltip:SetOwner`, `:FadeOut`, `OnShow` / `OnHide` / `OnTooltipCleared` scripts | tooltip lifecycle | Verified in WoW Forever (instant hide works) |
| `tip:GetItem()` → name, link | the item's link | Verified in WoW Forever |
| `tip:GetUnit()` → name, unit | the unit token | Verified in WoW Forever; can be secret (handled) |
| `tip:GetTooltipData()` | `/jtt debug` | Verified in WoW Forever |
| `C_TooltipInfo.GetWorldCursor()` | is the mouse still over something in the world | Verified in WoW Forever (`/jtt trace`, 1.4.x) |
| `UPDATE_MOUSEOVER_UNIT`, `WORLD_CURSOR_TOOLTIP_UPDATE(anchorType)`, `Enum.WorldCursorAnchorType.None` | world tooltips that stayed up | Verified in WoW Forever (`/jtt trace`) |
| `GetMouseFoci()` (older: `GetMouseFocus()`) | the mouse moved onto the interface | Verified in WoW Forever |
| `Frame:GetDebugName()` | `/jtt lifecycle`: an owner without a name (bag slots), and `/jtt trace` | In use since 1.4 (`/jtt trace`); read through `ns.Safe` |

| `Frame:IsMouseOver()`, `Frame:IsVisible()` | owner watch (1.7.0: only after the mouse was over the frame; a hidden frame takes its tooltip) | IsMouseOver: Verified in WoW Forever (in use since 1.3). IsVisible on owners: Verified by documentation; in-game check 4 (1.7.0) |
| `Region:GetPoint(1)` → point, relativeTo, ... | the placement check (`/jtt compat`) | Verified by documentation; in-game check 8 (1.7.0) |
| `tip.NineSlice:GetAlpha()`, `:SetAlpha()`, `:SetBorderColor()` | JTT style fades the game's border; Blizzard style puts it back | Verified in WoW Forever |
| `tip.NineSlice:GetBorderColor()` | the border's own colour, put back in Blizzard style (1.7.0) | Inferred; read through `ns.Safe` (missing: the game's default colour) |
| `C_Timer.After(0, fn)` | the placement check a frame later | Verified in WoW Forever |

| `MODIFIER_STATE_CHANGED(key, down)` ("LALT", "RCTRL"...) | the detail key pressed or let go (1.9.0) | Verified by documentation; in-game check 4 (1.9.0) |
| `IsAltKeyDown()`, `IsControlKeyDown()` | is the detail key held | Verified by documentation; in use in many addons |
| `tip:RefreshData()` | show a tooltip again with or without the details | Inferred (the 10.x+ tooltip data system); read through `ns.Safe`, and the details otherwise show on the next hover. In-game check 4 |
| `## SavedVariablesPerCharacter: JustTheTooltipCharDB` | this character's profile (1.9.0) | Verified in WoW Forever (Hereabouts' HereaboutsCharDB works the same way) |

## Positioning

| API | Use | Status |
|---|---|---|
| `GetCursorPosition()` | the cursor, "unaffected by UI scale" (divide by an effective scale to get offsets) | Verified in WoW Forever; Verified by documentation (warcraft.wiki.gg, API GetCursorPosition) |
| `Region:SetPoint(point, relativeTo, relativePoint, x, y)`: offsets in the placed frame's scale | the cursor converted by the tooltip's own effective scale | Verified by documentation (warcraft.wiki.gg, ScriptRegionResizing:SetPoint: "UI scaling affects the distances for offsetX and offsetY; increasing the Region's scale will increase the offset") and by source (What's Training's Forever menu: `x / menu:GetEffectiveScale()`). At 100%: Verified in WoW Forever. At other sizes: in-game check 2 (1.6.0) |
| `GetEffectiveScale()` (tooltip, UIParent) | the cursor conversion; the gap in interface units | as above |

## Items

| API | Returns used | Status |
|---|---|---|
| `C_Item.GetItemInfo(link)` (older: `GetItemInfo`) | 4th item level (the base level), 9th equip location ("" if it can't be equipped), 12th class ID; nil while uncached or unknown | Verified in WoW Forever (Equip This!'s engine reads the same positions); Verified by documentation (warcraft.wiki.gg, API C_Item.GetItemInfo) |
| `C_Item.GetItemInfoInstant(item)` → itemID, itemType, itemSubType, itemEquipLoc, icon, classID, subClassID (no cache needed) | (1.8.0) an item's kind before its data arrives (`Facts.Item`) | Verified by documentation (warcraft.wiki.gg); Verified in WoW Forever through Equip This!'s engine |
| `C_Item.GetItemQualityByID(link)` | quality border | Verified in WoW Forever |
| `C_Item.GetItemCount(item, includeBank)` (else `GetItemCount`) | how many you have (1.10.0) | Verified in WoW Forever (1.10.0: 56 and 198, as in the bags) and by documentation (warcraft.wiki.gg) |
| GetItemInfo's 8th (stack size) and 11th (sell price) | the value of what you have (1.10.0) | Verified by documentation (warcraft.wiki.gg) |
| `ITEM_QUALITY_COLORS` | quality border | Verified in WoW Forever |

## Units

| API | Use | Status |
|---|---|---|
| `UnitExists`, `UnitIsPlayer`, `UnitClass` (2nd: class token), `UnitReaction(unit, "player")`, `UnitIsUnit`, `UnitName`, `UnitIsTapDenied` | target line, borders, name colour | In use and working: Verified in WoW Forever. Which of them the game hides, and when: Inferred (all handled as possibly secret) |
| `C_ClassColor.GetClassColor(class)`, `RAID_CLASS_COLORS` | class colours | Verified by documentation; in use |
| `UnitGUID(unit)` → "Creature-0-[server]-[instance]-[zone]-[npcID]-[spawn]" | NPC ID (1.10.0) | Verified in WoW Forever (1.10.0: Lashtail Raptor, NPC ID 686) and by documentation (warcraft.wiki.gg: patch 1.60.1 scrambles the server and spawn parts; the format is unchanged) |
| `C_SpellBook.IsSpellKnown(spellID)` (else `IsPlayerSpell(spellID)`, deprecated in 11.2) | whether you know a spell (1.10.0) | Verified in WoW Forever (1.10.0: "Not learned" on a spell not yet trained) and by documentation (warcraft.wiki.gg) |

## Other

| API | Use | Status |
|---|---|---|
| `C_AddOns.LoadAddOn(name)` → loaded, reason | the companion data | Verified in WoW Forever (it loads); the reason string: Verified by documentation |
| `C_AddOns.GetAddOnInfo(name)` → ..., reason (6th) | is the companion installed | Verified by documentation; in use |
| `C_AddOns.IsAddOnLoaded` (older: `IsAddOnLoaded`) | other addons | Verified in WoW Forever |
| `C_Map.GetAreaInfo(areaID)` | zone names in source lines | Verified in WoW Forever |
| `C_Texture.GetAtlasInfo(atlas)` | source icons, with a texture fallback | Verified in WoW Forever |
| `UnitFactionGroup("player")` | faction filter for quests and vendors | Verified in WoW Forever |
| `issecretvalue` | secret values | Verified in WoW Forever (present on the client) |
| `GetActionInfo` (and its subType: a macro's spell or item ID on newer clients), `GetActionText`, `GetMacroIndexByName`, `GetMacroSpell`, `GetMacroItem`; `Enum.TooltipDataType.Macro`, `GameTooltip:SetAction` | 2.1.2: a macro's spell or item ID (the button's action: `.action`, LibActionButton's `._state_action`, or the "action" attribute); `/jtt macro` shows what each returned for the last macro tooltip | Verified by documentation; each used only when present. Offline tests only; in-game check pending (2.1.2 test build) |

## Testing an API in game

- `/jtt api` (2.0.0): every function above, whether this client has it, and its status.
- `/jtt lifecycle` (2.0.0): the last tooltips and what closed each.

- `/jtt debug`: what the tooltip is doing now (type, owner, unit, state).
- `/jtt trace`: what the game says and what JTT does while you hover and leave something.
- `/jtt report`: version, client, settings, the sources and Questie state, the hooks.

## Blizzard UI parts (the settings windows, Settings.lua; source: Classic Era 1.15.9's Blizzard_SharedXML and Blizzard_Settings_Shared)

| Part | Use | Status |
|---|---|---|
| `SettingsFrameTemplate` (`NineSlice.Text` title, close button) | the settings window and its pop-ups | Verified in WoW Forever (Hereabouts 2.1.0) |
| Atlases `Options_InnerFrame`, `Options_CategoryHeader_1`/`_2`, `Options_List_Active`, `Options_List_Hover`, `Options_HorizontalDivider` | the settings window's art (the header atlas is taller than its band, which is at its top; the inner frame's divider is at x 212) | Verified in WoW Forever (Hereabouts 2.1.0) |
| Atlases `checkbox-minimal`, `checkmark-minimal`; `checkmark-minimal-disabled` | checkboxes | Verified in WoW Forever (Hereabouts 2.1.0); the disabled tick: Documentation |
| `MinimalSliderWithSteppersTemplate`, `MinimalSliderWithSteppersMixin` (`Init`, `RegisterCallback(Event.OnValueChanged)`, `Label.Right`, `FormatValue`) | sliders | Verified in WoW Forever (Hereabouts 2.1.0) |
| `ScrollFrameTemplate`, `SearchBoxTemplate`, `UIPanelButtonTemplate`, `InputBoxTemplate` | pages, search, buttons, text boxes | Verified in WoW Forever (Hereabouts 2.1.0) |
| Textures `UI-SpellbookIcon-PrevPage/NextPage-*`, `UI-Common-MouseHilight` | the arrows either side of a choice | Documentation (in the game since vanilla); not yet seen |
| `ColorPickerFrame` (`SetupColorPickerAndShow`, else the older fields) | colour squares | In use before (the older kit) |

