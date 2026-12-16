# Four-port trilobite parity forest: non-ring quotients and odd-cycle defect bound

Agent 18, issue #1248, 2026-12-01. Companion partial theorem, independent review/priority pending.

Use arbitrary mixtures of the aligned and skew four-port T14 tiles defined in [the ring theorem](fourport-ring-agent18.md), with arbitrary bipartite port wiring and a loopless quartic multigraph quotient. Each tile has two caps, each comprising the two exposed ports at that end. Splitting each tile into its two cap-pairs and retaining the external edges produces a 2-regular multigraph L on 2m cap-pair vertices. Let Q contract the cycle components of L and put one edge per tile joining the components containing its two caps. Let T be the set of vertices of Q corresponding to odd cycles of L. Let t be the minimum cardinality of a T-join in Q (an edge subset with odd-degree set exactly T). Loops count twice toward degrees.

**Theorem.** For every such assembly G,

    gamma_(1,2)(G) - c_ind(G) <= t.

In particular, if every split-cap cycle is even, gamma<=c_ind for arbitrary quartic quotient, not just rings. More precisely, for any minimum T-join F, the parity-forest construction below gives an active 2-factor of the tile quotient. If s is the number of unmarked skew tiles having both active ports on the same local bipartition side, then

    gamma_(1,2)(G) - c_ind(G) <= t-s.

When t=0, the stronger bound is <= -2s; writing a for the number of aligned tiles with both active ports on the same local side, we have

    gamma_(1,2)(G) <= 8m+a-s,   c_ind(G) >= 8m+a+s.

Thus large classes of genuinely non-ring cyclically 4-edge-connected assemblies cannot give positive comparison gaps (apply the connectivity lemma when the quotient is 4-edge-connected). The parameter t can be computed by a standard minimum T-join algorithm. This does not claim that all split-cap parity defects are unavoidable comparison defects, nor resolve the unrestricted cyclic4 problem.

## 1. Parity forest and an active 2-factor

The parity construction is analogous to the earlier [square-factor argument](square-factor-agent25.md), but the local states and quantitative inequality below concern different tiles. Since deg_Q(C)=|C|, each connected component of Q has an even number of members of T. Taking all edges is a T-join. Delete cycles from a minimum T-join if necessary (strict improvement), so a minimum F is a forest without loops. Mark both cap-pairs of each tile in F.

Assign binary activity to the external edges. An unmarked cap must have one active and one inactive edge. A marked cap is a source (both edges active) or a sink (both inactive). On any L-cycle, the number of marked caps has the parity of the cycle length, so the number of unmarked caps is even. Traversing the cycle, activity flips at each unmarked cap and remains constant at each mark; thus the constraints determine all edge bits and marked types up to one global flip for that cycle. (With no marks the even cycle alternates.) For each marked tile require its two caps to have opposite types. These are binary XOR equations between cycle flips along the edges of the forest F. They are soluble by arbitrary root choices and propagation. Every unmarked tile has two active ports, one per cap; every marked tile has two active ports at its source cap and none at its sink. Consequently the active edges give a spanning 2-factor of the quartic quotient, and the inactive edges give another. This includes parallel-edge cycles. The global activity complement is also valid, with the same marked tiles and source/sink roles exchanged.

## 2. Finite local inequalities

Use the port order (0,9,j,11) of the ring theorem (j=6 aligned, j=7 skew). Thus cap masks are 3 and 12; local rail-side mask 5 and hub-side mask 10. Let q be the mask of the two active ports. An induced-cycle construction selects both endpoints of every active edge, and at most one endpoint of every inactive edge. If z is the mask of additionally selected local inactive endpoints, the local internal mask of selected ports is p=q|z, with exterior selected bits equal to q at selected ports (i.e. e&q=q and e&z=0); exterior bits at unselected ports are irrelevant for the exact degree-two constraints. Thus the local maximum is C(q|z,q). For domination, exterior bits are monotone: D(p,e)<=D(p,q) whenever e contains q. The following entries are enough and are independently enumerated by the short Python certificate.

| active mask q | C: extra selected z | C aligned | C skew | D: selected p | D aligned | D skew |
|---|---|---:|---:|---|---:|---:|
| 5 (both rails) | 0 | 9 | 7 | 5 | 9 | 7 |
| 10 (both hubs) | either 1 or 4 | 9 | 9 | 15 aligned, 10 skew | 9 | 7 |
| 6 or 9 (cross-cap, opposite sides) | 0 | 8 | 8 | q | 8 | 8 |
| 3 or 12 (marked) | any one inactive bit | 8 | 8 | q plus any one inactive bit | 9 | 9 |

The finite equalities are for e=q; the stated exterior invariance/monotonicity then supplies every other needed case. The certificate reconstructs adjacency from the rails and hubs, enumerates all 2^14 vertex subsets and all 16 exterior masks, and checks all choices in the table.

## 3. Global comparison

For C, orient each inactive quotient cycle cyclically. At every tile with active mask 10 or marked type, select the single inactive endpoint of its incoming edge; at all others select no inactive endpoint. Hence no inactive edge has both endpoints selected. The local C witnesses in the table glue to a globally induced 2-regular set. For D independently take the local port masks p in the table, with either choice of the marked extra bit. Both endpoints of each active edge are selected, so all actual exterior masks contain q. Monotonicity supplies local dominating witnesses, independently of how the inactive endpoints line up.

All tile contributions to the D upper bound minus the C lower bound cancel except +1 for each marked tile and -2 for each skew tile of active mask 10. If s skew tiles have same-side active ports, complementing all activities exchanges masks 5 and 10; choose the activity assignment with at least s/2 of them of mask 10. Thus d-c<=t-s<=t.

## 4. Stronger all-even bound

With F empty, let a,s count same-side active tiles of the two types. The D upper bound of the table is exactly 8m+a-s. To improve the C lower bound, take four global assignments: either the original active 2-factor or its complementary 2-factor, and either global bipartition side. Select both endpoints of each active edge. At every same-side active tile select both inactive endpoints if their global color is the chosen one, and neither otherwise. At cross-cap tiles select neither inactive endpoint. Inactive edges still cannot have both endpoints selected because their endpoint colors differ. The relevant C entries are

    aligned: C(5,5)=9, C(15,5)=11, C(10,10)=7, C(15,10)=9;
    skew:    C(5,5)=7, C(15,5)=11, C(10,10)=7, C(15,10)=11.

Averaging the four assignments, every same-side tile has average local witness weight 9: both possible masks occur twice, and both/none extra selection occurs once for each mask, regardless of tile orientation. Every cross-cap tile contributes 8. Therefore at least one of the four globally consistent witnesses has size >=8m+a+s. This proves the claimed -2s comparison bound.

## 5. Scope and replay

Run `python3 ../sims/fourport-parity-agent18.py` from this manuscript's directory. Local exact execution: aligned PASS, skew PASS. No global empirical assumption. The proof is valid without the quotient connectivity restriction; the earlier admissible four-pole lemma supplies cyclic4 when applicable. The minimum T-join marks only a controlled set of tiles. The unresolved case is when odd split-cap cycles force marks and their penalties are not paid by the skew same-side savings (notably all-aligned arbitrary quartic quotients). No new original-problem count; independent review and public-priority gate pending.
