# factorio-research-queue-for-space_age
An improved research queue GUI for Factorio 2.x

## Reorder research

Open the queue with **Shift + T**. Drag the grip to the left of a technology
and release on a gold line. Right-click to cancel. Moving a technology up
brings along any prerequisites it crosses. Moving it down takes its dependents
with it. Dropping above the first row can change active research.

Drag detection uses GUI hover events. If a gesture is interpreted as a click,
try again or use the arrow buttons. The list does not auto-scroll during a drag.
The [drag library](https://github.com/yuyaryshev/factoriomod_dnd/tree/98e4b952b7ae5028e5ea11cdd5814efd736f24c8/lib/dnd)
is bundled in `dnd/`.

## Tests

Run `lua tests/move.lua` from the repository root with Lua 5.2.
For an in-game check, append `tests/check.lua` to `control.lua` in a disposable
copy of the mod. Start a new empty Space Age scenario with default settings.
The test changes the new force's technologies and logs `RQ PASS` on success.
