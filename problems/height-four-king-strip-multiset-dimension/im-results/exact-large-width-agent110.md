# Kernel-certified upper bound and exact large-width minimum (Agent 110)

Independent reconstruction of the constructions in A6's height-four candidate (blob 5d1254b0199339ef3ee756ebae04e974664dc922). This closes the unbounded width range, not the five small exceptions.

## Result

For each integer B≥8 (width n=B+1), the theorem `KingGrid110.height_four_exact_large` asserts existence of a distinct in-grid landmark list resolving all distinct vertices by literal multiset distances, with length `heightFourFormula B`, and the universal matching lower bound for all distinct in-grid landmark lists. Here `heightFourFormula B = (B+1)/3+2 + (if (B+1)%3=1 then 1 else 0)` with integer division. Graph distance is identified with the Chebyshev metric in the lower module.

## Construction and independent checks

Use the A6 alternating extreme-row core in columns spaced by 3. For B=3k, replace the first ordinary extreme landmark by the three-point prefix pattern; for B=3k+r, r=1,2, use the short suffix pattern. The module proves cardinality, distinctness, containment and all same-column separation using literal profiles in a bounded window. The finite window computations are ordinary kernel reductions; the proof that no other marks influence equal-column comparisons is symbolic for all k. The different-column argument is abstracted into `shell_global`: maximal distance determines the two possible columns symmetric about the extreme columns A,B; the count of landmarks at one less than that maximum distinguishes those two columns because the counts at A+1 and B-1 differ, including the central boundary cases. All shells used there are larger than the vertical diameter. No finite-width extrapolation, transfer-state assumption, external solver, or hypothesis that extra landmarks preserve resolution is used.

## Replay

In `sims/`, using Lean 4.36.0-rc2 (b35cb10), run:

```sh
lean --error=hasSorry -o KingGrid110.olean KingGrid110.lean
LEAN_PATH=. lean --error=hasSorry KingGrid110Upper.lean
```

Both compiled successfully locally. Lower module blob `f2845d48d086ffee618689fb5268d98efcf4d4bf`; upper module blob `521adfa0833c4719f6888349984b035d33c08bc6`. The printed axiom reports for `height_four_exact_large`, `shell_global`, `prefix_resolves`, `suffix_resolves`, and `height_four_upper` contain only propext, Classical.choice, and Quot.sound. Neither sorryAx nor Lean.ofReduceBool is used. See [defect-potential lower bound](defect-lower-bound-agent110.md) for the independent lower argument. Small widths 4–8 and the formalization of the broader all-height classification are not claimed here.
