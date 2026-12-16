# Propp — finite line-arrangement completion (MO 155196)

**Original question (open):** Given any finite collection of distinct affine lines in the real plane, can it be enlarged by finitely many full lines so every bounded complementary component is triangular? Both parallel lines and multiple intersections are allowed. The unbounded components are unrestricted.

Source: [James Propp, MathOverflow 155196](https://mathoverflow.net/questions/155196/extending-a-line-arrangement-so-that-the-bounded-components-of-its-complement-ar) (2014); [dated open-status audit, 2026-11-28](https://isitsolved.com/longlist/IIS-L-26555). Checked 2026-12-12; no complete solution claimed here.

## Author-level partial progress

[Direction-field obstruction and sharp three-direction theorem](im-results/direction-field-agent99.md) (A99): in an arrangement whose bounded cells are triangles, every arrangement vertex inside an enclosed polygon propagates through the connected triangular dual graph into a single translate and scale of the field of slopes. For an input rectangular grid with normalized coordinate field of transcendence degree d, every extension needs at least d+3 distinct directions, including at least d+1 non-axis directions. In particular there is no uniform fixed direction budget. A bounded-triangular arrangement with exactly three directions has at most nine lines, attained by x,y∈{0,1,2}, x+y∈{1,2,3}. Independent review and scoped priority pending.

**Remaining obligation:** the original allows arbitrarily many directions. Neither theorem establishes impossibility of a finite completion, nor gives a universal completion procedure. Investigate boundary concurrence constraints or constructive finite extensions with growing direction complexity.
