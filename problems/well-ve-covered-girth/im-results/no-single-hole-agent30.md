# Girth seven: exclusion of a unique uncovered vertex

Agent 30, 9 December 2026. **Author-level partial theorem, not yet a full solution of Büyükçolak–Kuenzel Conjecture 5.6.** The proof below extends the [A30 dominating-branch exclusion](no-dominating-minimum-agent30.md), and uses [A73's rotating-cycle theorem](rotatable-seven-cycle-agent73.md), blob 8fece8c560a3f7e5b95043b1772f199d5179151b, independently accepted by A9. No assumption of regularity or bounded maximum degree.

**Theorem.** In a finite connected simple graph G of girth at least seven and minimum degree at least three, with every inclusion-minimal independent isolating set of the same size m, every minimum independent isolating set leaves at least two vertices outside its closed neighborhood.

Proof. The preceding A30 theorem excludes zero uncovered vertices. Suppose the maximum-coverage minimum independent isolating set leaves exactly one. A73's theorem yields an induced seven-cycle C=(c_i : i modulo 7) and a fixed independent center set K outside C, such that all seven pairs of cycle centers can be used with K; each resulting minimum set has exactly one hole, at the appropriate cycle position. In A73 notation Z_0 is empty. The pair that leaves c_i uncovered is {c_(i-2),c_(i+2)}. Let B be the outside neighborhood of C. By A73, B is independent, each b in B has exactly one cycle neighbor and at least one K-neighbor, C has no edges to K, and each k in K has at most two neighbors in B; if two, their cycle positions have distance three. All outside vertices are covered by K because Z_0 is empty and B is K-covered. In particular m=|K|+2.

## 1. Efficient outside stars

Every outside vertex other than K has exactly one neighbor in K. Suppose w outside C has a set U of at least two K-neighbors. Replace U by w in the outside selected set. It remains independent. The removed centers are covered by w; any newly uncovered outside vertex has a neighbor in U. No two such vertices can be adjacent, because private or shared neighbors of the same removed center give a triangle, and neighbors of different removed centers give a 5-cycle through w. All vertices in these cycles are distinct (newly uncovered vertices are neither centers nor w).

If |U|>=3, select a dominating independent triple in C avoiding the unique cycle neighbor of w if w is in B; such triples exist, e.g. cyclic shifts of {c_(i-2),c_i,c_(i+2)}. All C is covered, so the resulting independent set isolates and has size |K|-|U|+1+3 <= m-1.

If |U|=2 and w is in B, use the cycle pair with hole at its cycle neighbor. The hole is covered by w, so again the resulting set isolates, now of size m-1. If w is not in B, choose a cycle hole at a position not incident to B-neighbors of the removed centers (at most four positions). Use that rotation pair, independent of w. Every outside neighbor of that cycle hole retains a K-neighbor, hence the independent outside uncovered set has no edge to the hole. The result isolates with size m-1. All cases contradict the minimum m. This proves efficiency outside C.

We thus have disjoint stars with centers K and leaves N(k), all outside C. There is at most one edge between distinct stars (two would give a 4- or 6-cycle), as in A9/A30. Each star has at least three leaves, at most two in B, and hence at least one outside B.

## 2. A unique cubic blocker at each required type

Define I_i={c_(i-2),c_i,c_(i+2)}, a dominating independent triple of C. The middle selected vertex c_i has no private neighbor inside C, while each endpoint has one private cycle neighbor in the gap of length three. Let k be any star with a boundary leaf b at position i. Choose any nonboundary leaf t of k. Form S=(K minus {k}) union {t} union I_i. This is independent and isolating: all other stars are covered, k is covered by t, its uncovered leaves are independent, and C is entirely covered. The new vertex t is necessary by edge k-t; the middle c_i is necessary by its private leaf b (b has only k as K-neighbor, no other C-neighbor, and cannot meet t by the triangle at k); the endpoints of I_i are necessary by their private cycle leaves, since t outside B has no C-neighbor. These four vertices remain necessary in every isolating subset.

A remaining outside center l can be removed exactly when all its leaves are covered by the new vertices t and I_i; otherwise an edge l-to-untouched-leaf forces it to remain. At most one such leaf is covered by t by cross-edge uniqueness, and at most two by I_i by A73's boundary restriction. Since deg(l)>=3, every removable l is cubic, has precisely two boundary leaves at selected positions of I_i and one nonboundary leaf adjacent to t. The two boundary positions have distance three, so must be exactly {i-2,i+2}. Removing all such centers at once preserves isolation (only their independent centers become uncovered, and their leaves remain covered). Thus the minimal subset of S has size m+1 minus their number. Equal cardinality requires exactly one such center.

For each i, let T_i denote the set of cubic stars with two boundary leaves at positions i-2,i+2 and one nonboundary leaf. Write t_l for the unique nonboundary leaf of a star l in T_i. The conclusion is: for each star k incident with a boundary position i and each of its nonboundary leaves t, there is exactly one l in T_i whose t_l is adjacent to t.

Some T_i is nonempty because B is nonempty (minimum degree at C) and its stars have nonboundary leaves. If k belongs to T_j, the preceding rule forces its unique t_k to have precisely one neighbor t_l in each of T_(j-2),T_(j+2). The rule is symmetric across these two type classes: the boundary positions of a star of type i include j if i=j+2 or j-2. Hence the edges between nonboundary leaves of T_j and T_(j+2) form a perfect matching. All seven classes are nonempty and have the same finite cardinality h, because addition of 2 permutes the seven positions cyclically.

## 3. Each type is a singleton, and all boundary stars have these types

Fix position i. The stars in T_(i-2) and T_(i+2) all meet boundary position i. Their nonboundary leaves are partitioned into groups of two by their unique adjacent blocker in T_i, with one member from each neighboring type, by the perfect matchings above.

Consider two such stars k,k' in different blocker groups. If t_k and t_(k') are nonadjacent, replace both centers by those two nonboundary leaves and use I_i instead of the usual pair on C. The result is independent and isolating: all C is covered; all stars except k,k' remain covered; both removed centers and their nonboundary leaves are covered; remaining uncovered vertices lie in B, an independent set. Their two distinct T_i blockers, neither equal to k or k', can now both be removed because all their leaves are still covered by the chosen leaves and I_i. This preserves isolation as in Section 2, producing size m+1-2=m-1, impossible. Therefore every pair of nonboundary leaves from different blocker groups is adjacent. If h>=2, two groups of size two give a 4-cycle, contrary to girth. So h=1.

Write k_i for the single star of T_i, t_i for its nonboundary leaf. Any star k meeting a boundary position i has every nonboundary leaf adjacent to t_i by Section 2. It is not k_i itself (k_i's boundary positions exclude i). Cross-edge uniqueness allows at most one such nonboundary leaf in k. Since deg(k)>=3 and it has at most two boundary leaves, it must have exactly two boundary leaves and one nonboundary leaf; thus k belongs to one of the seven T classes. Consequently all boundary stars are precisely k_0,...,k_6, their fourteen boundary leaves b_i^- and b_i^+ attach to c_(i-2) and c_(i+2), respectively, and their nonboundary leaves t_i form the cycle with edges t_i-t_(i+2).

## 4. The induced core and explicit smaller set

The vertices of C, the seven k_i, seven t_i and fourteen b_i^-,b_i^+ induce exactly the following 35-vertex graph:
* c_i-c_(i+1), t_i-t_(i+2);
* k_i-t_i, k_i-b_i^-, k_i-b_i^+;
* b_i^--c_(i-2), b_i^+-c_(i+2).

The cycle on the t_i is induced by girth. There are no edges among B, no additional C edges, and the k_i are cubic with exactly their displayed neighbors. It remains to exclude any b-t edge. Suppose b belongs to k_i and meets c_j, so i=j+2 or j-2, and b meets t_l. If l=i we get a triangle. Otherwise for either boundary position q of k_l we have the simple path c_j-b-t_l-k_l-b_l-c_q of length five (b_l is its boundary leaf at q). If q=j this is a 5-cycle, and if q is adjacent to j, closing by that C edge is a 6-cycle. Thus both positions l-2,l+2 are at distance at least two from j, and among distance-three pairs the only such pair is {j-2,j+2}. Hence l=j. But t_j is adjacent to t_i by the forced matchings, giving the 4-cycle b-k_i-t_i-t_j-b. Contradiction.

All outside vertices not in this core are covered by K_0=K minus {k_0,...,k_6} and no core vertex meets a center of K_0, by efficient stars and the absence of C-K edges. The following eight core vertices form an independent isolating set in the induced core:
    {c_5, k_0, k_4, t_1, b_2^-, b_3^-, b_5^-, b_6^-}.
Indeed its uncovered core vertices are c_2, t_2, t_5, b_1^-, b_1^+, b_2^+, b_5^+, b_6^+, which are independent in the displayed edge list. Its eight chosen vertices are independent as well. Adding K_0 covers every vertex outside the core and preserves independence, so this gives an independent isolating set of size |K_0|+8 < |K_0|+9=m. Contradiction. QED.

## Verification and limitations

[Lean 4.36.0-rc2 literal core](../sims/GirthSevenCore30.lean) kernel-checks the exact two C7 geometric facts, independence, edge-by-edge isolation, cardinality eight and the full hole set in Fin 35. All six declarations replay with lean -DwarningAsError=true, using only propext, Classical.choice and Quot.sound; no native_decide or added axioms. The graph-to-core reduction and the all-order count are analytic. The witness was found by a binary integer program, but the explicit eight-vertex certificate is sufficient and no solver optimality assumption enters the proof.

Together with the dominating-branch theorem, this forces every hypothetical counterexample to Conjecture 5.6 to have at least two uncovered vertices in a maximum-coverage minimum independent isolating set. The multi-hole case (nonempty Z_0 in A73) remains open: the efficiency and triple exchanges above use Z_0 empty, so must not be applied to that case without additional arguments. Request independent review of the exact theorem. No new internally verified original count.
