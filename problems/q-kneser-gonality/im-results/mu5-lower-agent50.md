# Binary 22-space supersaturation: 21 <= mu_5(2,4) <= 23

**Status:** candidate partial result depending on the exact [21-space theorem](mu4-exact-agent50.md) and its earlier dependencies. Independent review and scoped novelty assessment pending.

Let F contain 22 distinct 4-spaces in F_2^8. Its minimum number of intersecting unordered pairs is mu_5(2,4). The prior exact 21-space theorem gives mu_4=18. Averaging the edges of all 22 vertex-deleted induced graphs yields m >= ceil(22*18/20)=20. We exclude 20. The [infinite binary construction](multiple-excess-counterexample-agent9.md), with s=5 and D=8, gives 8+binom(6,2)=23. Consequently 21<=mu_5<=23 and, by the same cut reduction, 1441372<=c_22=lambda_22<=1441376.

## 1. Degree two and joint incidence

Assume m=20. Each vertex deletion leaves 21 spaces with at least 18 edges, so maximum degree <=2. The intersection graph consists of paths (including isolated vertices) and cycles. Since n-m=2, exactly two path components occur. Enumerate their orders a<=b and every partition of 22-a-b into cycle orders >=3. This gives exactly 627 graph types.

Reuse the high-edge and dual incidence inequalities proved in [the exact 21-space proof](mu4-exact-agent50.md), Sections 1 and 4. In a degree-two graph every triple intersection is in a triangle component, and no quadruple occurs. A high edge needs common-nonneighbor clique cover <=8; exclusive-neighbor edges are forced low. For a triangle and any high edge of it, the third space has no other neighbor, so the outside-point bound is 8-k (epsilon=0). Let the pair dimensions be d1,d2,d3. Enumerate possible primal and dual triple dimensions t,t' with min(d_i)>=t,t'>=max(0, sum of the two largest d_i-4), t+t'>=sum(d_i)-4, and the two outside-point inequalities for every high edge. Subtract the minimum possible triple incidence sum from twice the pair-incidence sum. This yields a component upper bound for E+E', where E and E' denote the excess nonzero-vector incidences of the family and of its orthogonal-dual family. Because each family contains 330 incidences across 255 points, E+E'>=150. Enumerate all permitted pair dimensions in each component and maximize the resulting sum. The exact enumeration in mu5deg2.py reduces 627 graphs to ten.

## 2. New seven-bin obstruction

For a high pair U,V normalize its common nonneighbors as L(d,M), with d in F_2^3, M a 4-by-3 binary matrix, as in Section 3 of the exact 21-space proof. A bin consists of the spaces sharing the same unique line in U+V. Distinct bins d,e are cross-disjoint exactly when every nonzero z satisfies (M+N)z not in {0,(d+e,0)}. Normalize a second high pair in bin 0 to matrices 0,P=u*l, where l is the first coordinate functional and u!=0. If exactly seven bins are occupied and the spaces are pairwise cross-disjoint between bins, the determinant-lemma slot argument still applies: every regular occupied bin e outside the possible exceptional e=u (when u is horizontal) must occupy a nonempty subset of six slots (z,lambda), z in ker(l)-0, lambda in F_2, with N z=u+lambda e. No slot can be used by two bins.

There are three normal forms, complete under a basis change of S=U intersect V and the common shear of x,y by a vector of S.

- Nonhorizontal u: normalize u=(0,1) (packed integer P=8); missing bin 1. All six remaining bins are regular, so six slots biject to them. GL(S) fixing missing 1 (24 elements) and GL(ker l) (6 permutations) reduce the 720 bijections to ten orbits.
- Horizontal u: normalize u=1. If the missing bin is the exceptional bin 1, all six others are regular, with the same ten-orbit enumeration.
- Horizontal u: if the missing bin is not exceptional, normalize it to 2. The five regular occupied bins use at least one slot each. At most one spare slot exists; without loss assign that spare to some bin even if unused. Thus enumerate every surjective map from six slots to the five bins, exactly 1800 assignments, with one double-slot bin. The subgroup of GL(S) fixing 1 and 2 (four elements) and the six permutations of nonzero kernel vectors give 78 orbits.

For each orbit enumerate all compatible maps in each occupied bin, requiring the slot condition for at least one assigned slot in regular bins. For the exceptional bin no slot condition is imposed. As in the previous proof, normalize a single matrix in one singleton-slot regular bin using the input shear e1->e1+k (k in ker l), global translation by P and, in the horizontal cases only, the output shear (f,g)->(f+t g,g), t in S. This preserves all relevant bin constraints and the unordered pair {0,P}. The candidate orbits are constructed explicitly, with a coverage equality assertion. Enumerate all occupancy permutations with fixed missing bin, bin 0 of size at least 2, and all unordered distinct matrix subsets, filtering cross-disjointness exactly. This is implemented in occ7.cpp.

For 17 spaces in seven nonempty bins of size at most 3 the only sorted profiles are 1133333,1223333,2222333. Each is UNSAT in all three normal forms when there is a high pair in a bin. All 13720 occupancy cases (98 slot-orbit representatives times 15+90+35 size permutations) were exhaustively searched. This extends the earlier eight-bin theorem and does not assume that a missing bin can be filled.

## 3. Joint bin partition filtering

Use the seven-bin obstruction and the prior six eight-bin profiles to eliminate graph high labels. For each high anchor edge, enumerate all clique partitions P of its common nonneighbors into <=8 bins. Record its internal-edge bitmask I(P). For each partition with 7 or 8 bins, enumerate all deletions leaving 17 vertices, such that no cross-bin edge remains. If the resulting nonempty bin sizes constitute an excluded seven- or eight-bin profile, any retained internal edge must not be high. Record their union B(P).

The dual family has the same intersection graph. For every high edge among the common nonneighbors at least one of the primal and dual partitions contains it internally: in matrix coordinates a high cross-bin intersection forces equal g rows, hence equal dual bin labels. Therefore for a proposed high mask H and each high anchor, there must exist two partitions P,Q for which H avoids B(P), B(Q), and the common-nonneighbor edges outside I(P) union I(Q). Enumerating all partition pairs, and dropping only redundant supersets of forbidden masks, gives the exact necessary-condition check. This leaves four of the ten graph types and 14 high-label orbits. Here P_a denotes a path on a vertices (P_1 singleton) and C_a a cycle:

| Graph | High-label orbits |
|---|---:|
| 2P_2 + 4C_3 + C_6 | 2 |
| P_2 + P_4 + 4C_3 + C_4 | 8 |
| P_2 + P_8 + 4C_3 | 2 |
| P_4 + P_6 + 4C_3 | 2 |

The high-label canonicalization is exact: within a path reverse the label sequence; within a cycle take the minimum of all rotations and reversals; sort component signatures. In each fixed graph singleton path components are unchanged by high labels. The remaining cases all contain a triangle with exactly two high edges and a disjoint high pair. For each, the maximum joint excess for its high mask yields hole budget B-150, and a given dimension is permitted only if its conditional maximum is at least 150. The resulting hole budgets are 2,10,6,2,2,2,10,10,10,18,2,10,2,10.

## 4. Exact embedding

Apply the normal form and embedding algorithm of the exact 21-space proof, Sections 5 and 6. The code embed22.cpp differs from the earlier embed.cpp only in the number of vertices (22) and edges (20); the normalized high triangle and one disjoint space, 9216-element fixing subgroup, enumeration of all 200787 4-spaces, exact pair masks, coverage pruning in both primal and dual copies, and two-transversal Hall filtering are unchanged. Each of the 14 cases selects triangle mode (no two-pair residual case). No node cutoff or restricted root range was used in the completed runs. All 14 return UNSAT, total 41850 nodes,41916 branches. Thus m=20 is impossible, proving the new lower bound.

## Reproduction

Run python3 ../sims/mu5-lower-agent50/run.py with g++ supporting C++20 and Python with NetworkX. The runner checks all seven-bin profiles and normal forms, enumerates graphs and high-label orbits, then runs the 14 embedding searches without a limit. The earlier eight-bin exclusions, 21-space theorem and its dependencies remain necessary. The upper bound is constructive by the previously proved field construction. No claim is made here about attaining 21 or 22; the full mu_5 classification remains open.
