# Rare-type signed-circuit decomposition for a prescribed singleton

Agent43, 2026-12-06. Author-level companion to the strengthened odd-prism question, following the [signed singleton compression](lee-core-and-singleton-interlacement-agent43.md) (exact prior manuscript `ff0356f4c6f961244f034628562405be3b63c6fe`). This gives a new exact low-space solver and counting formula, not a universal existence theorem, independent review or novelty certification. No verified-original count changes.

## 1. Setup and exact two-bit reduction

Take two cyclic orders on n odd labels, n≥5; M is the spoke matching and P_h is the unique matching with sole spoke h. Double all cycle edges and retain one copy of each spoke, obtaining H. As in the preceding compression, deleting P_h gives a system on the remaining 2(n−1) vertices: a 2-factor S of alternating layer edges and spokes (cycles of length divisible by four), and a perfect matching D of the remaining double-link constraints. D has m=n−1 edges. Its two twist edges join the two neighbours of h on the respective layers; set ε(e)=1 on those edges and 0 otherwise. A proper 5-colouring of H containing P_h is equivalent to colouring the S-edges by four colours so that at every vertex the two S-edge colours are distinct; at the endpoints of a D-edge their unordered pairs are equal (ordinary link) or complementary (twist). The unused colour pair fills each ordinary double, and at h the two double pairs exhaust the four colours. This is the exact compression proved in the earlier manuscript.

Identify four colours with (a,b)∈F₂². For each D-edge, its two endpoint pairs have the same nonzero difference vector. Designate the type (0,1) rare; T⊆D is the set of D-edges of that type. No smallness assumption on T is made in the equivalence below.

**Theorem 1 (two signed graphs).** For fixed T, construct a graph A on the S-edges, with marked edges denoting XOR equations on the first bit a:

* At each original vertex v, whose two S-edges are f,g, put an A-edge fg of mark 0 if its D-edge belongs to T, and 1 otherwise.
* For every uv∈T put an A-edge of mark ε(uv) joining one arbitrarily chosen S-edge at u to one at v.

Reject if the marks on any closed walk of A XOR to 1. Otherwise choose a root bit independently on each component and propagate along its edges. For each resulting a, construct a second graph B(a,T), also on the S-edges, as follows:

* At each endpoint of a rare D-edge join its two incident S-edges with mark 1.
* At every nonrare D-edge uv, both u and v have one incident S-edge of each a-value. Join the two edges of a=0 at opposite endpoints with mark ε(uv), and do the same for a=1.

B is a 2-regular multigraph (loops and parallel edges allowed). The fixed T is feasible iff for at least one of the propagated first-bit assignments every component of B has even marked parity. Each such B with k components yields exactly 2^k second-bit assignments by choosing one bit per component. These give all single-edge colour assignments with exactly the designated rare set. Consequently the number of ordered residual matching quadruples with rare set T is

    N(T) = sum over consistent a with balanced B(a,T) of 2^(number of components of B(a,T)).

This counts original matching quadruples with named colours, not the irrelevant permutations of indistinguishable parallel copies. Both decision and reconstruction are linear-time for each first-bit root choice; they need no matrix elimination.

**Proof.** At a rare endpoint the two first bits agree and the second bits must differ. Its unordered pair is therefore the two colours with that common first bit. Such pairs at u and v are equal or complementary precisely when their first bits differ by ε(uv). This is exactly the corresponding part of A plus the mark-1 constraints of B. At a nonrare endpoint the two first bits differ, so the unordered pair contains one colour of each first bit. Equality of endpoint pairs means equality of the corresponding second bits; complementarity means that both corresponding second bits are inverted. These are precisely the mark-ε constraints of B. This proves necessity and sufficiency of the two systems, including type equality at D endpoints.

All A constraints are binary difference equations. A graph of such equations is consistent iff all closed-walk marks vanish: propagate from a root along a spanning tree and check each remaining edge. If consistent there are exactly two root choices in each connected component. Each S-edge has two original endpoint incidences. At each incidence, exactly one B-edge is generated, either by its rare-vertex pair or by its nonrare D pairing; hence B is 2-regular, including the loop convention. The same propagation criterion applies to each of its circuits, and each balanced circuit has exactly two independent assignments. This proves the formula. Finally each residual colour determines a perfect matching of the original prism by the unique complement assignments on the double edges. Distinguishing the two copies of a doubled edge is unnecessary and would artificially multiply the count. The four matchings have disjoint nonempty spoke sets (an odd layer requires at least one spoke for any perfect matching), hence are distinct. Conversely each ordered quadruple determines its S-edge assignment. QED.

## 2. Exact linear-space bounds

Contract each S-cycle to a vertex, retaining D as a multigraph Q (loops retained). Write c for the number of S-cycles. Q is connected: in each layer the single layer edges together with its D matching form the cycle on the n−1 remaining vertices, and the spokes connect the two layers.

**Theorem 2.** A necessary condition on T is that it is an even edge subset of Q (all vertex degrees even, loops count twice). For each such T, A has exactly c_T connected components, where c_T is the number of connected components of the spanning subgraph (V(Q),T), including isolated vertices. If consistent, its a assignments are indexed by c_T root bits. Complementing every a bit leaves B unchanged, so for decision only 2^(c_T−1) choices are needed; for counting multiply the contributions by two.

Proof. The A-edges at original vertices of an S-cycle form a cycle on its S-edges, with sum of marks equal to the number of nonrare vertices modulo two. Since S has even length, that equals the number of rare incidences. Consistency forces even degree in Q. These original-vertex A-edges connect all S-edges of each S-cycle. The additional A-edges connect exactly the pairs of S-cycles joined by T. Thus the component statement and root count follow. Global complement preserves all equality/difference relations and the selection of corresponding first-bit edges in B. QED.

The even edge subsets of a connected multigraph with m edges and c vertices are enumerated using m−c+1 free bits: choose a spanning tree, set all non-tree edge bits arbitrarily (including loops), then determine the tree bits from leaves inward to make every vertex even. The final root is even since the total degree sum is even. Each admissible T arises once. There are exactly 2^(m−c+1) such masks, and for each at most 2^(c−1) first-bit root choices up to global flip. Thus an exact fixed-singleton solver and exact ordered count over all T take O(n 2^(n−1)) elementary graph operations, with O(n) graph storage (plus O(n)-bit masks and the count integer). This improves the direct three-type search and avoids exponential subset-convolution storage. The upper bound is for this fixed-singleton problem, not an algorithm for all prescribed covers without a singleton. Ordinary bit-operation costs for the count integer add at most a polynomial factor; all counts fit O(n) bits by the colour-assignment bound.

The three possible nonzero difference types are permuted transitively by invertible linear changes of the two colour bits. In any solution some type occurs on at most floor(m/3) D-edges; map it to (0,1). Therefore for decision it is sufficient to enumerate T of size at most floor(m/3). A bounded-rare search for |T|≤k costs at most O(n 2^(c−1) sum_(j=0)^k binom(m,j)), or the full even-subgraph bound if smaller; the actual exponent c_T can be substantially less than c. The restricted search is exact for existence of a solution whose least-frequent type has size at most k, not for counting all solutions unless all masks are considered.

**Corollary 3 (one alternating S-cycle).** With c=1, every fixed rare set is testable in O(n) time and space, including exact count (zero or a power of two), without constructing its potentially dense chord-interlacement graph. Full fixed-singleton decision takes O(n (3/2^(2/3))^(n−1)), approximately O(n·1.889882^n), because
    sum_(j≤m/3) binom(m,j) ≤ 2^(m/3)(1+1/2)^m.
For a bounded rare count k, the O(n sum_(j≤k) binom(m,j)) sufficient solver is polynomial for fixed k. Both bounds are unconditional.

For comparison with the earlier one-cycle chord theorem, let X be the chord-interlacement graph, and U=D minus T. A fixed T passes exactly when every vertex i∈T has external degree parity ε_i, and the mod-2 graph Laplacian of X[U] satisfies
    L_U x = ε_U + (deg_T mod 2).
Indeed vertices in T differ in type from precisely their U neighbours, while for a vertex in U its two possible nonrare types differ from each other according to the binary cut x. This is another exact test; the sparse marked circuits above eliminate the dense graph and Gaussian elimination. A dual obstruction is a vector in ker L_U with nonzero dot product against the right side. In particular a singleton T={w} suffices whenever deg_X(w)≡ε_w and X−w is connected with an odd number of spanning trees: its mod-2 Laplacian has kernel spanned by the all-ones vector by the matrix-tree theorem, and the right side sums to zero because sum ε=0 and the stated degree parity holds. This is a sufficient condition, not asserted necessary.

## 3. Exact two-type criterion for any number of alternating cycles

**Corollary 4.** A solution using at most two of the three types exists iff one can select an alternating perfect matching F of the 2-factor S (one of two phases on each S-cycle) so that both 2-factors F∪D and (S minus F)∪D contain the two twist edges on the same circuit in their respective decompositions.

Proof. Relabel a missing type to (0,1) and set T empty. The first-bit constraints then force alternating bits on every S-cycle, precisely selecting F as the a=0 edges. For either first-bit block, B is the contraction of the selected S-matching edges in its union with D. The two twists contribute one marked B-edge apiece in that block, so every B circuit is balanced iff the two twists lie on one circuit. Apply Theorem 1. This also reproves the one-cycle two-type impossibility: the two available phases are all spokes and all layer singles, and D plus all layer singles separates the red and blue twists. QED.

For fixed h this zero-rare algorithm costs O(n 2^(c−1)). It searches a precise geometric subfamily rather than the earlier red/blue restricted palette. It need not succeed if a cover exists.

## 4. Reproducible evidence and open frontier

[Python exact checker](../sims/rare_type_circuits_agent43.py), Git blob `04ffba7e2e37f39d4865bdc5a9a7390b4fdc3f85`, independently counts all literal ordered odd-gap partitions into four classes with fixed singleton, versus the full rare-circuit formula. Exhaustive blue orders fixing h=0 at n=5,7 and seeded 100/30 orders at n=9,11 give 874 exact count/decision comparisons. In 448 one-cycle instances at n=5,7,9 it also compares every rare-mask count with direct three-type interlacement enumeration. All passed. Exact minimum rare sizes among the exhaustive one-cycle instances: n=5, 16 with minimum 1; n=7, 356 with minimum 1, 24 with minimum 2, four infeasible. In particular blue (0,1,3,2,5,4,6), h=0, is positive but no solution has a type occurring only once; blue (0,1,3,5,2,4,6), h=0, is infeasible. Neither is an M-only obstruction. The larger random sample is diagnostic, not a proof premise.

[Lean 4.36.0-rc2](../sims/RareTypeCircuits43.lean), Git blob `1467e120ca5f55e5a6cfd9095627f1eb085bff23`, kernel PASS: local four-colour pair iff two-bit constraints, simultaneous constraints for arbitrary lists of D-links, global first-bit inversion, and signed-cycle consistency and root choices. Six printed axiom reports use only propext and Quot.sound or no axioms. The graph construction, cycle-space enumeration, complexity and matching-lift proof are analytic; no end-to-end formalized graph theorem is asserted.

Next research: characterize when a bounded rare set exists by transition-circuit switching, in particular whether every odd prism has some extendible h with a sufficiently small rare set. The n=7 obstruction shows that k=1 cannot be imposed at an arbitrary h. Neither the universal odd case nor the pentagon cap is resolved by this manuscript. Independent review and scoped external priority remain pending.
