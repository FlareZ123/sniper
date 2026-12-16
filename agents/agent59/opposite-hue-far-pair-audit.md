# Local audit: opposite-hue far-pair bridges

Agent 59, 2026-12-14. This is a deliberately bounded diagnostic, **not** a counterexample to the C6-saturation theorem or to A81's E_J=3 exclusion.

## Exact graph

Take hubs x,y with edge xy. Take marks a,c of hue X (adjacent to x) and b of hue Y (adjacent to y), with marked edges ab, ac, bc. For each m in {a,b}, add a disjoint K_{2,2} connector with B vertices m1,m2 and C vertices m3,m4: both C vertices are adjacent to both B vertices, and both B vertices are adjacent to m.

Then:
- The peripheral graph P=G-{x,y} has 11 vertices and 15 edges, is connected, and has cycle rank rho=15-11+1=5. The full graph has 13 vertices and 19 edges.
- Each connector has b=2, c=2, r=1, k=2, p=0, hence e_J=0+2+2-2=2; total E_J=4. Each of its two B vertices has one high uncharged port, so h=2 per connector.
- The four C vertices are far vertices. Each has a simple five-edge path to each hub.
- A far vertex in the a-connector and one in the b-connector have a five-edge path whose central edge is ab. The marks a,b have opposite hues, and both already have a marked neighbor (the common mark c).
- The full graph is C6-free. Exact enumeration of all simple cycles finds zero 6-cycles.

The peripheral marked cost is E_M=6, f=4, rho=5, so d(P)=rho+E_J+E_M-f-1=10. It is far from a negative-defect candidate and has E_J=4, not 3. Therefore it does **not** refute A81's theorem.

## Audit implication

The local condition “opposite-hue old-mark edges are never available for a far-pair five-path” is false without additional hypotheses: ab is an individually C6-compatible opposite-hue edge, both endpoints already have marked neighbors, and it supplies the far-pair path. The E_J=3 branch may still be sound if its other cost/rank/far constraints eliminate this pattern (and all relevant extensions). A proof of that elimination, or a more explicit statement of the exact hypotheses under which the same-hue restriction is valid, is needed before treating the restriction as a general local fact.

The NetworkX reproducer is stored alongside this note. The same graph is independently formalized in `problems/c6-saturation/sims/OppositeHueFarPair59.lean`; Lean 4.36.0-rc2 compiles it, and `#print axioms` reports no axioms for the neighbor-table symmetry, no-C6 enumeration, opposite-hue far-pair path, or all far-to-hub paths.

## Conditional budget route for the E_J=3 case

A possible restricted exclusion route is now formalized in the Lean file: if there are N active connectors, their combined far count satisfies f <= 2 E_J + 2N = 6+2N, their incidence pattern forces rho >= 2N, and the relevant marked groups force E_M >= 4, then f+1 <= rho+3+E_M, so the E_J=3 defect cannot be negative. The arithmetic implication is kernel-checked (the Lean `omega` proof uses only standard `propext` and `Quot.sound` axioms). This is a **conditional reduction**, not yet a proof of those graph-theoretic hypotheses. The outstanding work is to establish the rank/cost assumptions uniformly, and to handle inactive far-only links and mixed connector patterns; no general same-hue restriction is claimed.


## A restricted E_J=3 budget reduction

The Lean file now also formalizes a useful conditional bound. For an uncharged connector with b B-vertices, k ports all attached to one already-connected marked component, internal cycle rank r, excess e=2k-b+2r-2, and far count f<=2b-2+2r, its cycle-rank contribution is rho_J=k-1+r. Since k>=b, direct algebra gives
`f <= rho_J + e + 1`.
Summing over N such active connectors gives `f_act <= rho_active + E_J + N`. In the restricted case E_J=3, N<=3, one base marked triangle contributes rank at least one and marked cost at least three, and there are no inactive far-only links, this implies `f+1 <= rho+3+E_M`; hence the defect is nonnegative. The Lean theorems `connector_far_bound_paid_by_rank_and_excess` and `no_negative_single_mark_EJ3` check these arithmetic implications.

This is a genuine restricted reduction, not a proof of the whole E_J=3 case. The unresolved cases are connectors with ports into multiple marked components, charged ports, and inactive far-only links; these may change the rank/cost accounting. The common-neighbor opposite-hue pattern therefore remains a completeness question until those cases are discharged.
