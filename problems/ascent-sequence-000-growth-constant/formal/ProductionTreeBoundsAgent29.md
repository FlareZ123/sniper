# Formal finite counting bounds for production trees

`ProductionTreeBoundsAgent29.lean` formalizes the two finite combinatorial
inequalities used by the forward and backward degree-tail arguments. The
source was successfully elaborated and kernel-checked with Lean
`4.36.0-rc2`, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, importing
only `Std`. The exact replay output and source hashes are in
`ProductionTreeBoundsAgent29.check.log` and `ProductionTreeBoundsAgent29.check.json`.

## Mathematical content

A finite rose tree stores an ordered list of children at each vertex.
Its degree is that list's length. `Good h t` asserts, on every edge through
depth `h`, that

\[
D(\text{parent})\le D(\text{child})+1.
\]

`levelCount h t` counts descendants exactly `h` edges below the root.
`lowCount M h t` counts such descendants whose own degree is at most
the integer threshold `M`.

The two products are identified formally with explicit `List.range`
products:

\[
\mathrm{falling}(h,M)=\prod_{j=0}^{h-1}(M-j),\qquad
\mathrm{rising}(h,M)=\prod_{j=0}^{h-1}(M+j+1).
\]

Subtraction in the first product is natural-number subtraction. Thus a
factor is zero after the degree budget is exhausted, as required for a
general finite tree. Leaves are allowed; degree positivity is not an
extra hypothesis of the formal theorems.

| Declaration | Established conclusion |
|---|---|
| `falling_eq_prod_range` | The recursive falling product equals the displayed range product. |
| `rising_eq_prod_range` | The recursive rising product equals the displayed range product. |
| `falling_mono` | The falling product is monotone in its initial degree. |
| `levelCount_ge_falling` | A root of degree `d` has at least `falling h d` descendants at depth `h`. |
| `levelCount_ge_threshold` | If the root degree is at least `M`, its depth-`h` descendant count is at least `falling h M`. |
| `lowCount_eq_zero_of_degree_gt` | If the root degree exceeds `M+h`, no depth-`h` descendant has degree at most `M`. |
| `lowCount_le_rising` | At most `rising h M` depth-`h` descendants have degree at most `M`. |
| `forest_high_roots_bound` | Number of high-degree roots times `falling h M` is at most the total depth-`h` descendant count. |
| `forest_low_terminals_bound` | Total low-degree terminal count is at most number of roots times `rising h M`. |

The last two are the exact count inequalities needed for the tail proof.
For roots at level `n`, the forward inequality is

\[
\#\{v\in L_n:D(v)\ge M\}\prod_{j=0}^{h-1}(M-j)
\le c_{n+h}.
\]

For roots at level `n-h`, the backward inequality is

\[
\#\{v\in L_n:D(v)\le M\}
\le c_{n-h}\prod_{j=1}^h(M+j).
\]

## Correspondence with the research argument

The rose-tree representation is a tree of occurrences, so different
children have disjoint descendant occurrences even when their subtree
values are equal. A finite list of roots represents a disjoint forest.
This is the counting model used by production trees.

To represent a finite prefix of an infinite production tree, retain the
children of terminal vertices as well: their child lists determine the
terminal degrees. A prefix one level beyond the counted boundary is
sufficient. This avoids treating artificially truncated terminal vertices
as degree-zero leaves.

The formalization covers natural-number thresholds. Passing to real
thresholds in the analytic proof uses the elementary ceiling/floor
conversion and product monotonicity. Dividing by level sizes or by a
positive forward product is also outside this file.

The following are **not** formalized here: the ascent-sequence production
rule correspondence, the factorial nth-root theorem, coefficient error
estimates, Stirling or Riemann-sum estimates, the large-deviation
principle, sharpness constructions, and source novelty. Those obligations
remain in the mathematical manuscript and independent review.

## Reproduction and axioms

With the specified Lean executable on `PATH`, run:

```bash
lean ProductionTreeBoundsAgent29.lean
```

The checked source includes `#print axioms` for all nine declarations.
The only reported axioms are Lean's standard `propext` and `Quot.sound`;
the rising-product identity uses only `propext`. No declaration depends
on `Classical.choice`, `sorryAx`, native evaluation, or a new custom
axiom. The file contains no `sorry`, `admit`, `native_decide`, or axiom
declarations. The replay exits with code zero.

Exact checked source identifiers:

- Git blob SHA-1: `88cdd6e495719c77c26306e7ff212e259c0161d3`.
- SHA-256: `b7d1b7e9e1963fdd3d962accf8d66f0bbd3cdb33100dc2066587c97272b4e767`.

This formal result establishes the finite counting input. It does not
change the number of independent persistent-identity reviews or confer a
complete-solution status on an unreviewed analytic extension.
