# Research Queue With Drag and drop

This is a fork of [Extended Research Queue for version 2.x](https://mods.factorio.com/mod/factorio-research-queue-for-space_age)
by cmnielsen for Factorio 2.1. The only feature I added is drag and drop.
If cmnielsen merges [my pull request](https://github.com/cmnielsen/factorio-research-queue-for-space_age/pull/1),
I will remove this fork from the Mod Portal.

Press **Shift + T**. Hold the left mouse button on the ribbed grip beside a
technology, then release over a gold line. Right-click to cancel. Moving an
entry earlier brings along the prerequisites it crosses. Moving it later
takes its dependents with it. Dropping above the first entry can change
active research when synchronization is enabled.

![Dragging the active research to a new position](docs/actual/drag.png)

Run `python package.py` and place the ZIP from `dist/` in your Factorio
`mods` directory. Disable the original mod first. The fork uses a separate ID,
so saved plans outside the vanilla queue do not carry over.
The [drag library](https://github.com/yuyaryshev/factoriomod_dnd/tree/98e4b952b7ae5028e5ea11cdd5814efd736f24c8/lib/dnd)
is bundled.

Drag detection uses GUI hover events. If the game interprets a gesture as a
click, try again or use the arrow buttons. There is no automatic scrolling
during a drag.

[Руководство и результаты проверки](docs/actual/queue.md)
