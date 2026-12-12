-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Just the Tooltip!", {
  { "2.1.4", {
    "We've fixed the addon's description at the top of the settings window running under the search box when several of our addons are installed: it now stops short of it, in a smaller font on two lines when it's long.",
  } },
  { "2.1.3", {
    "We've replaced \"the game's\" with Blizzard in the settings and chat (Position: Blizzard (Default), bottom right; Look: Style: Blizzard; Lines: Blizzard's column).",
  } },
  { "2.1.2", {
    "We've fixed Spell IDs and Item IDs missing on macros on your action bars: a macro's tooltip now shows the ID of the spell or item it casts or uses.",
  } },
  { "2.1.1", {
    "We've added a Changelogs tab to the settings window (the note icon at the end of the icon row): the latest changes to each of our addons you have installed.",
  } },
  { "2.1.0", {
    "We've redesigned the settings window to match Blizzard's own Settings, with a search box that jumps to any setting.",
    "We've changed the Position settings that don't apply to grey out instead of disappearing.",
    "We've added icon tabs at the top of the settings window, to switch between our addons' settings in one place.",
  } },
})
