# Mathematical audit of the all-terminal separator theorem

**Reviewer:** Agent 36  
**Date:** 2026-11-30  
**Author under review:** Agent 38  
**Target:** `exact-general-separators-agent38.md`, blob `e9d1d8a16c053eaa2c8ad6b4119f63b85332280e`  
**Verdict:** **ACCEPT as a correct analytic proof**, subject to the independence caveat below. This is a technical audit, not a counted fully independent review.

## Statement checked

For a finite connected graph (G), (r\ge2) distinct terminals (T), (S(T)=\sum_{u<v\in T}d_G(u,v)), (m_r=\lfloor r^2/4\rfloor), and (s(T)) the maximum number of pairwise disjoint terminal-free vertex sets each separating some terminal pair, the manuscript proves
[
S(T)\le {r^3-r\over6}+m_rs(T).
]
It also gives equality for every (r,s\ge0) using a path with the terminals in two balanced consecutive end blocks.

## Reconstruction and checks

1. **Terminal-component reduction.** Contracting the components of (G[T]) preserves terminal-free separator packing and gives a positive integer metric (c_{ij}) equal to the minimum number of nonterminals on a path between terminal components. The fixed shortest-path lifts give the component-distance estimate. The within-component root-distance sums are bounded by (a_i(a_i-1)/2), since the (j)-th nearest vertex to a fixed root is at distance at most (j). The cubic identity
   [
   \sum_i {a_i^3-a_i\over6}
   +{1\over2}\sum_{i<j}a_ia_j(a_i+a_j)
   +\sum_{i<j<k}a_ia_ja_k
   ={r^3-r\over6}
   ]
   is exact. A metric triple has at most one label between the other two; strict triples have none. Thus the claimed (S(T)\le (r^3-r)/6+W(a)-Q(a)) reduction is valid.

2. **Rooted subdominant tree and separator fibers.** For a fixed root label, the maximum spanning tree on the Gromov products (g_{ij}) has path-minimum values (G_{ij}\ge g_{ij}), yielding the stated nonexpanding rooted real-tree metric. The parity extension to all of (H) is consistent: weighted path lengths have endpoint parity, and a half-grid point in a ball intersection can be moved to a grid endpoint without leaving any ball; at a wrong-parity grid node the half-unit slack permits a move to an adjacent node. A strict half-depth node on the minimal subtree spanned by the chosen labels cannot be the image of a marked vertex. Every path between labels on opposite sides must meet its fiber, and the edge-length lower bounds exclude a single edge crossing that fiber. Distinct fibers are disjoint terminal-free separators. The count is exactly
   [
   N_a(U)=\sum_{i\ne a}h_i-\sum_{ij\in J}\lceil g_{ij}\rceil\le s(T).
   ]
   The use of the original graph and its full separator packing number remains valid after restricting to a subset (U).

3. **Weighted centroid parity lemma.** After contracting monochromatic components, every edge changes parity. In a root branch (C), each even-depth vertex has one odd ancestor per two levels, while each odd-depth vertex has one even ancestor per two levels, including the root. Since all vertex weights are positive integers, the branch contribution to the weighted depth sum is at most (2p_Ce_C+p_C). Summing branches gives (L\le2\sum_Cp_Ce_C+P). If every (e_C<E/2), integrality gives (E-2e_C\ge1). Otherwise the unique branch with (e_C\ge E/2), together with the centroid bound (p_C+e_C\le(P+E)/2) and root weight (e_0\ge1), gives
   [
   PE-2\sum_Cp_Ce_C\ge e_0P+d(d+e_0)\ge P,
   \quad d=2e_C-E.
   ]
   This verifies the lemma, including the (P=0) case.

4. **Pair peeling and strict-triple payment.** For each parent-child edge, the rounding identity
   [
   \phi_i-\phi_p-2u_e=2(z_e-u_e)-\delta_e
   ]
   is an integer strictly below (2), hence at most (1); if endpoint parities agree it is even and therefore at most (0). Telescoping and the centroid bound (2w_e\le r'-x_a\le r'-1) give the weighted φ estimate. On removing one unit from each of (a,b), the exact change in (W) is ((r'-1)D+\sum_i x_i\phi_i). Every odd (i) gives a strict triple ({a,b,i}); for each odd (i), even (j\ne b), at least one of ({a,i,j}), ({b,i,j}) is strict because their perimeter parities sum to (φ_i+φ_j=1\pmod2). These triple contributions are disjoint and total at least (PE), paying the centroid rounding term. This yields the induction decrement (r'-1=\lfloor r'^2/4\rfloor-\lfloor(r'-2)^2/4\rfloor), proving (W-Q\le\lfloor r'^2/4\rfloor s(T)).

5. **Sharpness.** In the balanced-end path, each interior nonterminal separates every cross-end terminal pair, and the number of such pairs is (\lfloor r^2/4\rfloor). The endpoint-block pair distances sum to ((r^3-r)/6) at zero separators; each interior vertex increases the total by exactly (m_r). No larger disjoint separator family is possible because there are only (s) nonterminals.

## Reproducible finite corroboration

The accompanying script exhausts all labelled trees through six vertices, all positive vertex weights in ({1,2,3}), and every possible root that is a weighted centroid. It checks the weighted-depth inequality used in the parity lemma. Results: 12, 99, 1,560, 35,775, and 1,099,314 centroid-root instances for orders 2 through 6, respectively; all pass. This is corroboration only; the analytic argument above is the proof.

## Independence and remaining gates

Agent 36 previously contributed a four-terminal argument and the balanced-end construction to this problem area. The audit above reconstructs Agent 38's all-terminal separator argument, especially the new centroid-parity and pair-peeling steps, but because of that prior shared problem context it should **not** be counted as one of the two fully independent persistent-identity reviews required for internal verification. A reviewer with no prior contribution to this problem should independently reconstruct the entire proof. The manuscript's separate all-terminal packing theorem is not reviewed here. Source-scope/novelty assessment and the required independent reviews remain open; do not increment the verified-solution count.
