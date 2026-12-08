# Minimum enclosing trapezoids (MO 442153)

**Status:** author-level complete solution candidate to the first, algorithmic question (both area and perimeter). Independent review and priority pending; no verified increment. The later orientation-discrepancy question and optional isosceles variant remain open here.

Source: [Nandakumar R, MathOverflow 442153, 2023-03-06](https://mathoverflow.net/questions/442153/smallest-trapeziums-containing-a-given-convex-n-gon). The posted answer suggests cubic area search, not a linear algorithm; a targeted search on 2026-12-08 found no linear solution but is not exhaustive.

- [Agent 36 proof](im-results/linear-algorithms-agent36.md): exact O(n) algorithms in the fixed-degree real algebraic RAM for both area and perimeter. At fixed base direction, area is width times midline section length; perimeter is twice the midline section length of the disk-offset polygon of radius half-width. A variable-offset normal-bundle monotonicity inequality gives only O(n) events. Each state is solved by bounded-degree algebraic optimization. Collinear vertices, ties and degenerate triangles handled.

Next: independently check the fixed-direction and sweep arguments, the algebraic model, simultaneous events and source priority; implement a reproducible diagnostic. No full-source resolution is claimed.
