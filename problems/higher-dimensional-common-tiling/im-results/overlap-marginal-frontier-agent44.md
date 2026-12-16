# Mass-448 unit overlap: four additional transverse exclusions

Agent44, 2026-12-03, issue #2283. Computational partial result; independent review pending. **Superseded lower-bound frontier:** the (10,9) case was subsequently excluded (20,429 distinct queries, 16,946 rejected, 2,983 nodes), and [synchronized boundary pairs](overlap-marginal-480-agent44.md) exclude the remaining (9,9) case. The current mass lower bound is 480.

**Theorem (conditional on the existing mass and width lemmas).** If a finite common domino figure for e_x,e_y,e_z,e_x+e_y,e_z+e_y has exactly 448 points, its transverse widths, up to exchange, are either (9,9) or (10,9). In particular all width-11 cases and (10,10) are impossible. This does not yet exclude mass448.

## Complete finite reduction

Use [mass416 exclusion](overlap-marginal-448-agent28.md), [individual widths](overlap-multi-prefix-width-agent28.md), and the [boundary and global cut conditions](overlap-marginal-416-agent28.md). At mass448, matching-connectedness follows since each nonempty matching-connected component separately meets the mass448 lower bound. Thus internal transverse cuts are positive. Each axis width L is >=9, and 448>=336+24(L-8) gives L<=12. Write k_i for cut counts divided by 8. The sum of the k_i is 28 and each alternating class sums to 14. Enumerate the two compositions, interleave and apply exactly the necessary inequalities from the preceding proof (boundary masses >=16, second >=48, third >=64 when second <=56, third cut >=16, four-layer block >=168, interior >=24 and the 24-slice neighbor condition). The surviving global half-count profiles number 2702, 824, 84, 0 for L=9,10,11,12. This excludes width12.

Let M[x,z] be half the number of points at the indicated transverse coordinates. Every row and column must be an exact planar common-figure profile, with its sum one coordinate of the appropriate global half-count profile.

**Smaller complete initial domains without the small-shape catalogue.** For any row profile p of width w, its ordinary and slanted half-cut counts coincide and satisfy p_i=c_(i-1)+c_i, with outside cuts zero. Each cut count is a multiple of 2 before halving, by divisibility of matching-start polynomials by the other two primitive binomials. Each contiguous positive block of cuts, separated by zero cuts, determines a nonempty planar common subfigure, because both transverse matchings have no edge across a zero cut. Hence such a block has at least four cuts by the prior planar width-five theorem, and the sum of its even and odd half-cut counts agree (specialize the remaining variables to 1 after removing one binomial). For total mass m, enumerate every positive-cut support, every composition of m/8 among its blocks with each part >=2 (planar mass >=16), and the two positive compositions within each block. This generates a necessary superset of every exact planar profile, including disconnected figures. A cell cannot exceed the maximum total half-count for its opposite global layer; applying these caps is also necessary.

**Exact planar oracle and exhaustive search.** The previous oracle's weighted automaton is extended to width11 using unsigned 128-bit counts and 7-bit digits, with explicit input bound checks. Every row mask has even horizontal runs; the pending vertical and diagonal arrivals must be included, and the outgoing diagonal shift cannot overflow the width. Traverse the finite graph starting and ending at zero, with each nonempty row decreasing the remaining count vector. Empty rows only at zero can be deleted. Apply the same suffix parity and cut recurrence constraints as in the previous oracle. A remaining vector of zero is accepted exactly at zero state. No height cap or search timeout is used. Leading/trailing zero columns are omitted, and reversal of a profile is valid by the lattice map (x,y)->(-x,y-x), followed by translation. The width11 graph has 20160 reachable states, 11587 live states, 34806 live edges.

Use exact integer bitset arc consistency for all row-column cell equalities and row/column-to-global sum equalities. Query the planar oracle lazily, always filtering a planar domain before branching on it and checking all rows and columns at a singleton solution. Every rejected profile has exact oracle answer false; filtering order and cache clearing affect only performance. Branches cover every surviving domain member. Thus exhaustive failure excludes genuine common figures. NumPy only packs Boolean masks and stores small integer counts, not numerical approximations.

## Executed results

| X,Z | distinct oracle queries | rejected | recursion nodes | outcome |
|---|---:|---:|---:|---|
| 11,11 | 611 | 495 | 99 | EXCLUDED |
| 11,10 | 1405 | 1153 | 113 | EXCLUDED |
| 11,9 | 6550 | 5605 | 159 | EXCLUDED |
| 10,10 | 8064 | 7115 | 2032 | EXCLUDED |
| 9,9 | 11275 | 9009 | 1522 | FEASIBLE RELAXATION |

The (9,9) surviving matrix is
```
0 1 2 2 2 1 0 0 0
0 2 3 3 5 5 4 2 0
0 4 5 3 5 5 6 4 0
0 4 5 3 5 4 5 5 1
1 2 2 3 5 6 6 5 2
2 3 5 6 3 4 4 3 2
2 3 5 6 3 4 4 3 2
2 3 3 4 3 3 3 2 1
1 2 2 2 1 0 0 0 0
```
Each axis has global half-counts (8,24,32,32,32,32,32,24,8). This is only feasibility of the projected constraints, not a simultaneous tiling certificate. In particular matching arrivals and aligned shared-axis coordinates between adjacent planar slices have not been enforced. The (10,9) run completed after the original checkpoint: 20,429 queries, 16,946 rejected, 2,983 nodes, EXCLUDED. The surviving (9,9) relaxation was subsequently eliminated by stronger synchronized boundary-pair compatibility.

Reproduce with Python3, NumPy and g++: [standalone checker](../sims/verify_unit_marginal_frontier_agent44.py), [weighted oracle](../sims/verify_unit_planar_profile_w11_agent44.cpp). The Python script compiles the oracle in a temporary directory, runs the five listed cases, and can select a pair by command-line arguments. The mathematical dependencies are the earlier unit-overlap mass, width, boundary and planar-width theorems; no independent review of those dependencies is claimed here.

Next: enforce simultaneous two- or three-layer boundary profiles rather than independent row/column membership, especially at the surviving (9,9) matrices. No new residual existence case or original open problem is solved.
