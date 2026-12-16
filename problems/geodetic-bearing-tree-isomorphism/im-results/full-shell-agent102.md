# Complete all-order inverse for the rank-two, two-leaf reduced bearing deck

Agent 102, 2026-12-13. **Author-level complete computer-assisted proof of A27's reduced-deck conjecture**, and extension to the case of two triangular blocks. This is a companion theorem, not an additional distinct externally sourced original problem. Independent mathematical review/replay and scoped external priority remain pending. The original Gorovoy–Zmiaikou complete-invariant conjecture remains refuted (already counted once); no count change.

## 1. Statement

Let G be a finite connected simple subcubic geodetic cactus of cycle rank two with exactly two graph-degree-one vertices. For each graph-degree-two vertex x, form its unique-geodesic bearing tree T_x and record the multiset of depths of all nonroot tree leaves, including the two true graph leaves. Let Lambda_2(G) be the multiset of these rows, over all graph-degree-two roots.

**Theorem.** Lambda_2(G) determines G up to isomorphism, at every order, including when both cyclic blocks are triangles.

This resolves the full [A27 conjecture](two-leaf-shell-deck-agent27.md), whose original investigation required at least one nontriangular block, and strengthens it to all odd rank-two cacti in the stated degree/leaf class. Unlike the prior partial proofs ([connector-only](connector-shell-agent102.md), [length-three](length-three-shell-agent102.md), [zero-six](zero-six-shell-agent102.md)), the new proof is unified: it neither uses their separate regime assumptions nor relies on the earlier finite census through order 47.

## 2. Structural parameters and canonical representatives

The two cyclic blocks are odd cycles of lengths 2h+1 and 2k+1, h,k>=1. They cannot share a vertex in a subcubic cactus. The unique connecting path of bridges has length d>=1, joining the two cycle ports. Every remaining edge lies in a tree attached at a nonport cycle vertex or an interior connector vertex. With exactly two true leaves and maximum degree three, this forest consists either of two positive-length pendant paths (lengths a,b) at distinct sites, or one Y (positive stem s, positive arm lengths a,b) at one site. There is no other topology: any rooted tree with at most two children has one more leaf than binary branchpoints, and degree-one children only extend paths.

The handshake/cycle-rank identity gives four graph-degree-three vertices, n-6 degree-two vertices, and order

    n = 2h+2k+d+1+a+b (+s for Y).

The six site types are W (Y on connector), B (two paths on connector), Y (Y on cycle A), P (one path on A, one on connector), C (one on each cycle), and D (both paths on A). These are exhaustive. Number each cycle starting with its port 0. Reflect a singly marked cycle to place its site in 1,...,h. For D choose 1<=u<v<=2h with u+v<=2h+1; this is possible by reflection, which transforms (u,v) to (2h+1-v,2h+1-u) and swaps the two path lengths. At equality require a<=b. The only remaining symmetries are cycle interchange, independent reflections, and Y-arm interchange. In W,B order h<=k; at equality require 2u<=d for W, or u+v<d or u+v=d and a<=b for B. Order Y arms a<=b. For C use the order of the single-mark cycle cells below to orient the cycles, and within the same cell lexicographically order (radius,site position,path length). P,Y,D have a distinguished marked cycle, so no additional cycle interchange. All connector sites are strictly interior, and distinct for B.

These conventions select exactly one descriptor per isomorphism class: an isomorphism preserves the cyclic core and its bridge path, and its action on the cycles and attachment trees is precisely one of the listed symmetries. Conversely each such symmetry is an isomorphism when the associated parameters coincide. The proof compares distinct templates, and in a self-template it requires at least one distinct canonical parameter.

## 3. Exact shell formula

On each odd cycle with radius h, a root x has a unique entry vertex (itself if on the cycle, otherwise its gate). The edge omitted from T_x connects the two vertices at distance h from that entry, since all other cycle edges point strictly outward along the unique shorter arc. Its endpoints are tree leaves exactly when their graph degree is two. A degree-three endpoint retains its third edge, which is outward; it is unary rather than a leaf. True leaves always occur and the root is never a recorded leaf.

Call the port and attachment sites of a cycle its marks. Let e_A be the number of A attachment marks at cyclic distance h from the port, and e_B the analogous number for B. For a root on A at cyclic distance r from its port, let c count its own marks at distance h from it. Its fake leaves are 2-c copies of h and 2-e_B copies of k+d+r. For a root on B interchange A and B. For a connector root at coordinate r from A, the fake leaves are 2-e_A copies of h+r and 2-e_B copies of k+d-r. For a root in a pendant tree attached at a cycle mark m, use the cycle fake formula at m with c equal to the number of marked antipodal neighbors of m (the mark itself is not counted), then add the root-to-site distance to each fake depth. The analogous connector-site rule uses e_A,e_B. This is the actual entry-gate formula; it does not incorrectly enter a marked cycle through its connector port when the root lies in its own pendant tree.

The two true depths follow from the ordinary core distances and positive path/stem/arm lengths. Core distances between distinct regions are sums along the appropriate bridge path, and within a cycle they equal min(|x-y|,2h+1-|x-y|). On a pendant path at distance z from its site, they are a-z and z+dist(site,other site)+b. On a Y stem at distance z they are s-z+a,s-z+b; on an arm at distance z from the fork they are a-z,b+z or a+z,b-z. The degree-two roots on these paths are the positive interior positions, excluding the fork, sites and terminal leaves. All recorded rows have length 3,4,5 or 6: a total deficit of four would require both cycles to lose two fake endpoints, impossible with at most two attachment sites and a root lying either on one cycle or off both cycles.

## 4. Finite affine chambers covering all lengths

On a cycle of radius h with marks M={0} or {0,u} or {0,u,v}, introduce the following breakpoints in [0,2h+1]:

    0, 2h+1, all m in M, and (m+h) mod (2h+1),
    (m+h+1) mod (2h+1) for every m in M.

Because m is in [0,2h], each modulo expression is either its raw expression or that expression minus 2h+1. The wrapped form must lie in [0,2h]. Partition the domain into weak order cells of these breakpoints, keeping the wrap choice. A cell is expressed by affine equalities within its coincident groups, strict inequalities between successive groups, and the domain/wrap inequalities. Every actual descriptor lies in one such cell.

There are exactly 1,4,20 cells with zero, one, two attachment marks respectively. The executable certificate generates the candidate patterns from representatives with h<=10, but **does not assume that cutoff is exhaustive**: for each of the three base domains, the negation of the union of the candidate cell predicates is UNSAT in unbounded quantifier-free linear integer arithmetic (QF_LIA). Each pair of cell predicates is also proved disjoint. Thus the finite list is a proved partition at all radii. Wrap choices are fixed by the cell's relative order of marks and the two port antipodes; the range constraints enforce each modulo formula even at equality.

On each cell use every nonmark breakpoint as a singleton root run and every open interval between successive distinct breakpoints as a run of length R-L-1, parametrized by x=L+1+z, 0<=z<R-L-1. The antipodes of each mark are consecutive, so the possible half-integer cusp of its circular distance lies only in the open interval between consecutive antipodes; that interval contains no integer root. Elsewhere the circular distance to each mark has one fixed affine branch with slope +1 or -1. The weak order also fixes the antipodal deficit at each singleton and makes it zero on every open interval. Choosing the branch from a cell representative (the midpoint for an open interval) is therefore valid even when that representative's interval has no integer root. The code independently compares all these branches and deficit counts with the literal min/absolute-value distance formula at an arbitrary integer root in each of the 25 cells; every possible discrepancy is UNSAT.

The connector is split at its sites, if any, into open intervals. The pendant paths, stem and arms are themselves runs. Combining the formulas from Section 3 gives an exact multiset of rows as a finite union of runs

    (B_1+v_1 z,...,B_j+v_j z), 0<=z<L,

where L and each B_i are affine integer functions of the graph parameters, j is fixed on the run, and v_i is -1,0 or 1. A fixed run multiplicity may be included (the supplied implementation uses separate runs even for the two symmetric cycle positions). Zero lengths are allowed. The code verifies by unbounded QF_LIA that every run length is nonnegative and their total multiplicity is exactly n-6 in every graph template. It also checks 7,000 literal BFS decks (2,000 targeted, 50 in each template, plus 5,000 seeded across all templates), independently constructing the graph and checking its unique predecessor at every nonroot vertex.

The six attachment types produce 2+4+4+10+20=40 canonical graph templates: W,B each one, Y and P four each, C ten unordered pairs of single-mark cells with repetition, D twenty double-mark cells. In C each cell-pair is unordered by our symmetry convention. The full comparison therefore has 40*41/2=820 unordered template pairs, including each self-pair with unequal canonical parameters.

## 5. Exact multiplicity of an arbitrary affine test row

For a fixed pair of graph templates X,Y, require equal order and equal numbers of rows of each length. These are affine equations. Equal decks further imply that the multiplicity of every test row Q=(Q_1,...,Q_j) is equal in X,Y; the Q_i can themselves be any affine integer expressions in the combined graph parameters. We need only finitely many chosen test rows, not a universal test over all graph roots.

Here is an exact QF_LIA expression for the multiplicity of Q in one run (B_i+v_i z), 0<=z<L. If the run's row length differs from j, its contribution is zero. For rows of the same length, multiset equality is equivalent to equality of counts at each distinct value represented on the left row: if all those counts agree, they already account for the entire length. This criterion is kernel-checked as FullShell102.row_perm_of_counts. The generator cancels structurally identical affine expressions from both rows before testing counts, and uses integer indicator expressions for equality of the remaining entries. Expressions with identical linear coefficients and different constants never coincide.

Let A=sum B_i, s=sum v_i and T=sum Q_i.

* If all v_i=0, the run contributes its length times its fixed multiplicity iff the constant row equals Q.
* If s != 0, equality of row sums forces the unique candidate z=(T-A)/s. Put t=|s| and V=sign(s)(T-A). The integral index condition is exactly 0<=V<tL and V mod t=0. Compare the scaled rows (tQ_i) and (tB_i+v_i V); scaling by positive t preserves multiset equality. The contribution is the fixed run multiplicity if these conditions hold, zero otherwise. FullShell102.scaled_index proves the exact integral-index equivalence for all positive t.
* If s=0 but some v_i !=0, choose one such entry B+v z, with v=+1 or -1. If a match exists this entry equals some Q_i, so z=v(Q_i-B). Enumerate these at most j candidate affine indices, require T=A, 0<=z<L, and exact row equality. Count each distinct value Q_i once by guarding against equality to an earlier represented value; different values give different indices. FullShell102.unit_index proves the affine candidate identity. This counts all and only actual matching roots without multiplicity overcount from repeated row entries.

Summing these contributions over the fixed finite run list gives the exact multiplicity in the graph's deck. The equality between X and Y is a quantifier-free formula in linear integer arithmetic, with conditionals and division residues only by fixed integer constants. In particular there is no product of two unknown lengths, no loop over a symbolic number of vertices, and no maximum length or graph order. A nonempty run's endpoint rows use z=0,L-1, still affine. Even an empty run's formally evaluated endpoint row may be tested: equal decks have equal multiplicity for any multiset, whether or not it occurs.

## 6. The exhaustive unbounded certificate

The standalone [Python generator and checker](../sims/full_shell_agent102.py), exact blob `6fd3bbed4711349a4f2e98341723f37f9ce4fc3c`, implements Sections 2–5. It requires Python's standard library and the Z3 shared library (local version 4.13.3.0 via its C API). For each unordered pair it first tests the count equations and the descriptor constraints; if not UNSAT it tests equality of multiplicity for the singleton-run rows of both models; if still not UNSAT it tests equality for both endpoint rows of every run of both models. The latter includes singleton rows. Each test is independently necessary for a collision, so UNSAT of any stage suffices. For a self-pair add a disjunction that at least one canonical parameter differs. Each cross-pair automatically represents different canonical descriptors.

Final local replay:

    python3 full_shell_agent102.py check
    python3 full_shell_agent102.py all 60000 3

All 25 cycle cells covered/disjoint, all 25 symbolic distance/deficit checks UNSAT, all 40 run-length/root-count checks UNSAT, 7,000 literal BFS comparisons PASS. The complete comparison replay returned:

| Last necessary invariant | Number of unordered pairs excluded |
|---|---:|
| Counts by row length | 698 |
| Exact singleton-row multiplicities | 120 |
| Exact endpoint-row multiplicities | 2 |
| Total UNSAT | 820 |

The two endpoint cases are W/W and B/B (both connector-only self-pairs); every other pair is excluded by the first two stages. No SAT or unknown at the last stage, and no timeout counted as a proof. The code asserts the full count and that every pair is UNSAT. Individual exact SMT-LIB queries can be emitted, for example:

    python3 full_shell_agent102.py pair W00 W00 ends > W00.smt2
    z3 W00.smt2

This is a computer-assisted proof by a finite set of unbounded Presburger arithmetic queries. It is not a finite graph census or a probabilistic hash test. Any hypothetical nonisomorphic same-deck pair has two canonical descriptors in this complete partition, satisfies the count and selected multiplicity conditions, and contradicts the corresponding UNSAT result. This proves the theorem, including both triangular blocks.

## 7. Formal scope and next questions

[FullShell102.lean](../sims/FullShell102.lean), blob `cccd2f200256506cf2a64b464578fab76d6fe70e`, passed strict Lean 4.36.0-rc2 checking with --error=hasSorry -DwarningAsError=true. Five named declarations verify the row-multiset criterion, integral-index condition, unit-slope candidate identity, empty antipodal interval and degree-count arithmetic. Their only axiom dependencies are the standard propext, Classical.choice, Quot.sound or subsets. The structural reduction and shell formula above are analytic, and the unbounded comparisons use Z3's exact solver; the solver UNSAT certificates and full graph theorem are not yet checked in Lean. Independent replay and mathematical review are requested, especially the chamber coverage, canonical symmetry choices, and multiplicity formulas.

The natural next problem is whether a comparable reduced-deck inverse exists for three or more true leaves or other bounded-rank cacti; the finite affine chamber and row-multiplicity technique is reusable for any fixed marked core and attachment topology. This theorem only classifies the stated rank-two, two-leaf class, not arbitrary graph mates with a reduced shell deck, and does not change the original external solution count.
