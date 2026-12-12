# Changelog

## 2.1.4

- We've fixed the addon's description at the top of the settings window running under the search box when several of our addons are installed: it now stops short of it, in a smaller font on two lines when it's long.

## 2.1.3

- We've replaced "the game's" with Blizzard in the settings and chat (Position: Blizzard (Default), bottom right; Look: Style: Blizzard; Lines: Blizzard's column).

## 2.1.2

- We've fixed Spell IDs and Item IDs missing on macros on your action bars: a macro's tooltip now shows the ID of the spell or item it casts or uses.
- `/jtt macro`: what the game said about the last macro you hovered, for bug reports.

## 2.1.1

- We've added a Changelogs tab to the settings window (the note icon at the end of the icon row): the latest changes to each of our addons you have installed.

## 2.1.0

- A new settings window in Blizzard's own Settings design, the same with any UI installed: the pages down the left (Position, Look, Show, Lines, Profiles, Status), gold setting names with Blizzard's checkboxes, sliders (with arrows) and buttons, white section headings, a search box that jumps to any setting. Hover a setting for what it does.
- Position: the cursor and own-spot settings grey out when they don't apply (they were hidden).
- The Bugs & Feedback window matches it.
- JTT style on the tooltip itself still follows FlareUI and EllesmereUI.
- Tidied: the settings' old FlareUI / EllesmereUI styling is gone.
- With several of the author's addons installed, each settings window shows them all as icon tabs at its top left: click one for its settings, in the same place.

## 2.0.0 (the development plan: Milestones 1-6)

The first release of the development plan. 1.6.0 to 1.10.0 below were test builds of its
milestones (not published); 2.0.0 is all of them, plus Milestone 6:

- New `/jtt lifecycle`: the last tooltips, where each was placed, what it showed, and what closed
  it (Just the Tooltip!'s reason, or the game).
- New `/jtt api`: every game function Just the Tooltip! uses, whether this client has it, and how
  far it's verified.
- `/jtt compat` shows the versions of Questie, NeedRoll, Auctionator, FlareUI and EllesmereUI.
- `/jtt report` includes the last tooltips and the API summary.
- The source data is checked before every release.

## 1.10.0 (Milestone 5: expanded information and the source data; test build)

- New, off by default: NPC IDs on creatures, and how many of an item you have with what they sell
  for ("You have 20 (sell for 1s 20c)"). Both also show while you hold the detail key.
- With the detail key held:
  - spells say whether you know them;
  - sources out in the world show where in the zone they are ("Westfall 52, 64").
- The source data names up to 12 creatures, vendors or chests per item (6 before), so far fewer
  items end in "+N more".
- The source data is rebuilt from WoW: Forever's current game build. It's checked before every
  release, and `/jtt report` says which build and date it was made from.

## 1.9.0 (Milestone 4: customization and presentation; test build)

- New in the settings: choose where each line shows: on Blizzard's tooltip, on chat links, on
  comparisons (Item ID, Spell ID, Item level, Where gear comes from). Everything is on as before
  until you change it.
- Put the lines on items in your own order (Up / Down).
- More detail (off by default): pick Alt or Ctrl. Hold it over a tooltip to see every source (not
  only three), each tagged with where Just the Tooltip! learned it, and IDs and item level even
  where they're turned off.
- At 100% size, tooltips keep their own size, so one another addon sizes is no longer reset.
- Profiles: keep several sets of settings and pick one per character. Your current settings are
  the shared ones every character uses until it picks a profile.
- `/jtt source` says which of its drop lines NeedRoll's newer line replaces on the tooltip.

## 1.8.0 (Milestone 3: information engine; test build)

- Each tooltip's item, spell or unit details are read once and shared by every line and colour,
  so fewer questions go to the game for each tooltip.
- An item's kind is known before the game has its full details. The item level still appears once
  they arrive.
- Each kind of information works on its own: if one runs into an error, the rest of the tooltip
  still appears. The error is said once and listed in the new `/jtt info`.
- An item level or target line another addon already shows isn't added a second time, and Just the
  Tooltip!'s own lines never appear twice on one tooltip.
- New `/jtt source <item>`: every place an item comes from, where Just the Tooltip! learned it
  (its data, Questie, NeedRoll), and how far to trust it. Drops are marked as ordered by Classic
  1.12 drop chances. The tooltips themselves stay as they were.

## 1.7.0 (Milestone 2: tooltip lifecycle and compatibility; test build)

- Each tooltip starts with a clean slate. Nothing about the tooltip before it (a unit, a thing in
  the world, the frame you were over) carries over.
- A frame's tooltip is hidden when you move off the frame only if you were on it. A tooltip an
  addon or the keyboard shows for a frame you're not over stays up. A frame that hides takes its
  tooltip with it.
- Blizzard's look puts back the tooltip border's own transparency and colour, so a border another
  addon tinted or faded stays as that addon set it.
- Comparison and other tooltips the game makes after login get JTT's look too.
- New `/jtt compat`: other tooltip addons, whether anything moves tooltips after JTT places them,
  which tooltips are styled, and what JTT does with NeedRoll, Auctionator and Questie. It's in
  `/jtt report` too.

## 1.6.0 (Milestone 1: tooltip accuracy and reliability; test build)

- Fixed: a Spell ID or Item ID could be left out when the tooltip already showed a longer number
  containing it (Spell ID 1234 next to "Item ID: 12345"). IDs are now matched as whole numbers,
  and other addons' ID lines are recognised in their own wordings.
- Fixed: with the tooltip following the cursor, its distance from the cursor grew and shrank with
  the Size slider. It's now the distance you set at any size. Changing the size moves the tooltip
  at once, even with the mouse still.
- Fixed: a unit detail the game hides (or that fails to read) could stop a tooltip's target line
  and colours with an error. Now that detail is just left out.
- Fixed: hovering new gear in the first seconds after login, before Questie was ready, could stop
  Questie's sources from showing for the rest of the session.
- `/jtt report` also shows the source data's and Questie's state.

Earlier versions: README.md, "Recent changes".
