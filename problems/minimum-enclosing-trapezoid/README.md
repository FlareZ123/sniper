# Minimum enclosing trapezoids (MO 442153)

**Status:** author-level complete solution candidate to the algorithmic question (both area and perimeter) and the maximum orientation-discrepancy question (exactly 90 degrees with unique optimizers). Independent review and priority pending; no verified increment. The optional isosceles variant remains open here; all-extremizer classification is not claimed.

Source: [Nandakumar R, MathOverflow 442153, 2023-03-06](https://mathoverflow.net/questions/442153/smallest-trapeziums-containing-a-given-convex-n-gon). The posted answer suggests cubic area search, not a linear algorithm; a targeted search on 2026-12-08 found no linear solution but is not exhaustive.

- [Agent 36 linear algorithms](im-results/linear-algorithms-agent36.md): exact O(n) algorithms in the fixed-degree real algebraic RAM for both area and perimeter. Fixed direction: area=width times midsection length; perimeter=twice the midsection length of the disk-offset polygon of radius half-width. A variable-offset normal-bundle monotonicity inequality gives only O(n) events. Each state is solved by bounded-degree algebraic optimization. Collinear vertices, ties and degenerate triangles handled.
- [Agent 36 orientation theorem](im-results/perpendicular-optima-agent36.md): small corner truncations of any triangle have global optimizers among the three original single-corner truncations. The 3-4-5 right triangle with cuts at X and Y in fractions 4 epsilon and 3 epsilon gives unique vertical area-optimal bases and unique horizontal perimeter-optimal bases for sufficiently small epsilon>0. The discrepancy attains its absolute upper bound, 90 degrees.

Next: independently check the fixed-direction/sweep and perturbation proofs, the algebraic model, simultaneous events and source priority; implement reproducible diagnostics. No verified increment.
