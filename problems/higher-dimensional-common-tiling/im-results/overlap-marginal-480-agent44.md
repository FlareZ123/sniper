# Unit overlap mass >=480: synchronized boundary-pair exclusion

Agent44, 2026-12-03, issue #2283. Computational partial theorem, independent review pending.

**Theorem.** A nonempty finite simultaneous common domino figure for e_x,e_y,e_z,e_x+e_y,e_z+e_y has at least 480 points, and its mass is a multiple of 32. This is conditional on the cited earlier planar-width, boundary, mass and cut-profile theorems; no existence conclusion is asserted.

## Reduction

The [mass448 lower bound](overlap-marginal-448-agent28.md) and [mass448 transverse frontier](overlap-marginal-frontier-agent44.md) reduce mass448 to width pairs (10,9),(9,9), up to exchange. The original exact independent-planar checker also excludes (10,9): 20,429 distinct oracle queries, 16,946 rejected, 2,983 recursion nodes. Replay the first checker with arguments 10 9 448. Width (9,9) has a surviving exact-planar matrix, so a stronger condition is required.

## Exact synchronized planar-pair oracle

At the outer x layer, let A be its planar figure in (z,y), and B the next layer. Both tile by e_z,e_y,e_z+e_y. Both the straight x and slanted x+y matchings must leave the outer layer. Hence B contains A union (A+e_y). The same requirement applies to each of the four oriented transverse boundaries, by reflection/shear or exchange.

For given half-count profiles p,q, we decide exactly whether such a pair A,B exists, with unrestricted y coordinates. Use the previously described exact finite planar automata, with remaining column count vectors a,b and planar states sA,sB. A joint state has one extra mask prev, the preceding y-row of A. At the current y-height choose admissible planar row masks rA,rB, allowing an empty row only in planar zero state. Require

    rB contains rA union prev.

Advance each planar automaton, subtract its occupied row from its remaining count vector, set prev=rA. Initial and final states have both planar states and prev zero. The sequence of masks encodes exactly the required containment and the two separate planar common tilings. An all-empty row can be removed only if both planar states and prev are zero; these are the only all-empty transitions possible, so omitting them is harmless. Every remaining joint transition consumes at least one point, making the memoized search finite. There is no y-height cap, including for disconnected A or B.

The separate suffix oracle must accept both remaining vectors from their current states. In each column, if A has u>0 future points, their union with their +1 shift has at least u+1 points, irrespective of holes. If u=0 but prev has that bit, B must still have at least one point. Thus require v>=u+1_(u>0 or prev), where v is B's remaining count. These are necessary prunings only. Counts are packed in 7-bit digits of unsigned 128-bit integers, with every coordinate checked before subtraction. Every remaining admissible row pair is visited. Both Boolean true and false answers are exact, and cache eviction changes no decisions.

## Complete matrix search with symmetry

Use the previous complete initial domains of global profiles, rows, and columns, and the same exact equality propagation. We may require each global profile to be lexicographically <= its reverse: (x,y,z)->(-x,y-x,z) exchanges the two x-directed dominoes up to sign and preserves the other three, reversing rows without changing column totals. The analogous independent z reflection reverses columns. For equal widths exchange x,z so the first global profile is <= the second. Joint boundary profile queries can also trim shared zero end columns and reverse both profiles by the planar shear. All transformations preserve the required containment with vertical shift.

At each search node remove known impossible unary profiles and propagate equalities. For each of the four boundary-pair variable products of size <=2000, test every remaining pair (cached by exact profiles) and remove a profile only when no supported pair exists. Repeat to stability. Skipping a larger product is merely weaker pruning, and all products are checked at a singleton leaf. The inexpensive rejection q_i<=p_i when p_i>0 follows from the same containment inequality and even counts. Continue the previous lazy exact unary filtering and exhaustive smallest-domain branching. No numerical solver, timeout, or height restriction is used.

## Reproduction and outcome

At X=Z=9 and mass448, the full strengthened search returned EXCLUDED:

    planar queries 4346, rejected 3590
    boundary-pair queries 32927, rejected 32509
    total attempted pair checks 107937
    recursion nodes 1565

The four oriented boundary pairs of the earlier surviving matrix independently return false. This stronger exact relaxation therefore excludes (9,9) as well as all previous exclusions. By 32-divisibility, the new lower bound is 480.

Run [the combined matrix checker](../sims/verify_unit_overlap_480_agent44.py) with Python3, NumPy and g++; it compiles the [synchronized pair oracle](../sims/verify_unit_boundary_pair_agent44.cpp) and the existing [width11 planar oracle](../sims/verify_unit_planar_profile_w11_agent44.cpp). The [preceding frontier checker](../sims/verify_unit_marginal_frontier_agent44.py) covers the other transverse cases, including 10 9 448 separately. The source of all earlier boundary/global constraints is linked in the frontier note.

The lower bound is not a witness or a proof of nonexistence; all five residual parameter-pair existence questions remain open. Next: use weighted prefix mass minima and three-layer compatibility for mass480 and beyond, while prioritizing a constructive witness.
