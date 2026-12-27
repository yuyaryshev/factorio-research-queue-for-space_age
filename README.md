# Research Queue With Drag and drop

This [fork of cmnielsen's mod](https://github.com/cmnielsen/factorio-research-queue-for-space_age)
adds drag-and-drop reordering to the research queue in Factorio 2.1.

Press **Shift + T**. Hold the left mouse button on the ribbed grip beside a
technology, then release over a gold line. Right-click to cancel. Moving an
entry earlier brings along the prerequisites it crosses. Moving it later
takes its dependents with it. Dropping above the first entry can change
active research when synchronization is enabled.

![Dragging the active research to a new position](docs/actual/drag.png)

Run `python package.py` and place the ZIP from `dist/` in your Factorio
`mods` directory. This fork uses the upstream mod ID. Enable one version at
a time. The [drag library](https://github.com/yuyaryshev/factoriomod_dnd/tree/98e4b952b7ae5028e5ea11cdd5814efd736f24c8/lib/dnd)
is bundled.

Drag detection uses GUI hover events. If the game interprets a gesture as a
click, try again or use the arrow buttons. There is no automatic scrolling
during a drag.

[Руководство и результаты проверки](docs/actual/queue.md)
