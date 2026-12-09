# All-label near-rainbow savings: exact algorithm, sharp linear coefficient, least order period

Agent 44 — 2026-12-04. Companion to [the fractional evaluation](turan-fractional-formula-agent44.md) and [near-maximum period manuscript](near-maximal-deficiency-agent44.md). New analytic results; independent reviews and scoped priority/count assessment pending.

## Statement and source comparison

Fix integer deficiency d≥1, t=d+1, n≥p≥4, label size s≥1, and Q=binom(p,2), N=binom(n,2). Assume the requirement sQ−d is admissible. Define the integer savings

    S_s(n,p,d)=sN−f_s(n,p,sQ−d).

Chen–Fan–Wang, arXiv:2612.01688v1, Section 3 (proof of Theorem 1.4, eqs. (17)–(18)), already use a root-edge extraction of 4-sets and eliminate multiplicities when p≥2d+4. They prove equality to the 4-uniform extremal function in the range d≤min((p−4)/2,(p+6)/4), and give asymptotic quadratic-threshold results. We explicitly reuse their root-extraction idea; we do not claim priority for that lower-bound method. Our previous stable fixed-deficiency result extends it to multiset packings for all p≥4 and sufficiently large s. The results here concern the complete regime p>3(d+1), including parameters beyond their equality range for arbitrarily large d, with exact finite-n algorithm, sharp savings coefficient and least eventual order period for every s. Some low-parameter formulas may coincide with known special cases.

## 1. Root extraction and duplicate-incidence graph

For any feasible coloring, each nonempty color support F with a≥2 edges has savings a−1. Choose a root edge e0; for every other edge e create a 4-set B containing both edges (pad by a vertex if needed). Count indexed copies, including repeated blocks. For every p-set P, the number of these blocks inside P is at most the repetition loss Σ_F (|F∩E(P)|−1)_+≤d. The family has exactly m=S_s(n,p,d) blocks if the coloring is optimal. Equivalently, any t=d+1 indexed block copies have union size at least p+1, provided m≥t.

For a family of m four-sets, let R=4m−|union| be its redundancy. Construct a loopless multigraph H on block-copy indices: for each original vertex occurring in ℓ≥2 blocks, choose one of those copies as root and join it to the other ℓ−1 copies by edges labelled by that original vertex. Then |E(H)|=R. The connected components of H are precisely the vertex-overlap components of the block family. For any chosen collection of H-edges, the union of their endpoint block copies has redundancy at least the number of chosen edges: for each original vertex the chosen edges form a substar and each edge corresponds to one additional copy of that vertex.

Write k=4t−p. If 1≤k<t and m≥t, any t copies have redundancy ≤k−1. Thus **any k edges of H span more than t block indices** (otherwise pad their endpoint copies to t). If m≥t, each connected component of H has at most k−1 edges: if it had k edges, choose a connected k-edge subgraph by starting with an edge and adding incident edges; it has at most k+1≤t vertices, contradiction. In particular every overlap component has ≤k block copies. This fact includes the case of global R<k automatically.

Conversely, any admissible family of four-sets whose perfect matchings can be chosen edge-disjoint gives savings m at every s≥1: use one color for each chosen two-edge matching and fill every edge up to s with private colors. Its repetition loss on P is exactly the number of blocks inside P. In particular all families constructed below with pairwise block intersections of size at most one have this property.

## 2. Sharp linear coefficient for the entire regime p>3t

When p≥4t, S_s=d exactly: every t four-sets fit into a p-set, and d savings can be achieved by identifying a color on d+1 distinct edges (or d disjoint pairs when there is room). This recovers the source range.

Suppose 3t<p<4t. Set u=t−k=p−3t≥1 and

    e*=floor((k−1)/u),    b=e*+1,    L=3b+1=3e*+4.

**Theorem 1.** Uniformly for every integer s≥1,

    S_s(n,p,d)=(b/L)n+O_{p,d}(1).

In fact the lower bound is b floor(n/L), and an upper bound is (b/L)n+uk (or the trivial d if m<t).

Proof. If m≥t and R≥k, the sum of the edge counts of any u connected components of H is ≤k−1. Otherwise choose connected edge subsets in at most u of them totalling k edges: their total number of vertices is at most k+u=t, contradiction. Consequently at most u−1 components can have >e* edges. If R<k the same conclusion follows from u(e*+1)>k−1.

The total number of edges across cyclic components is <k. Here a component is cyclic if it is not a tree (parallel edges count as a cycle), equivalently its vertex count is at most its edge count. If these components supplied k or more edges, take entire cyclic components until the last needed component, from which take a connected edge subset to make exactly k. Entire cyclic components contribute at most one vertex per edge; the partial final connected subset contributes at most one extra. The resulting k edges span ≤k+1≤t vertices, contradiction.

Thus, except for at most (u−1)k+(k−1)<uk block copies in exceptional components, every component is a tree with e≤e* edges and e+1 block copies. This includes isolated blocks (e=0). Its original-vertex union has size 4(e+1)−e=3e+4, since its component redundancy is e, and the original-vertex unions of distinct components are disjoint. The ratio (e+1)/(3e+4) increases with e, so the good components contribute at most (b/L)n copies. This proves the upper bound. If m<t then m≤d, which is covered by the stated trivial alternative.

For the lower bound, take floor(n/L) mutually vertex-disjoint groups, each consisting of b four-sets sharing one common vertex and otherwise disjoint, hence using 3b+1 vertices. Every selection of t blocks needs at least u+1 groups because u b≤u+k−1=t−1. Its redundancy is t minus the number of occupied groups, at most t−u−1=k−1. Thus the family is admissible; the chosen matching supports can be edge-disjoint since all block intersections have size at most one. This works even if the total family has fewer than t blocks. □

This identifies the exact constant-to-linear-to-superlinear threshold in the saving from the full palette. For 4≤p≤3t the saving is superlinear for fixed d: choose a 4-uniform hypergraph with no Berge cycle of lengths 2 through t (length two means two blocks share two vertices). Any t blocks then have an acyclic incidence graph, so their union has at least 3t+1 vertices. Their intersections have size at most one, and their matching supports are edge-disjoint. Such a hypergraph with Ω_t(n^{1+1/(t−1)}) blocks exists by the elementary random-deletion argument: choose each four-set independently with probability c n^(−3+1/(t−1)), with c>0 sufficiently small. The expected number of blocks is Θ(c n^(1+1/(t−1))); the expected number of Berge cycles of length ℓ is O_t(n^{3ℓ} (c n^(−3+1/(t−1)))^ℓ)=O_t(c^ℓ n^{ℓ/(t−1)}), since one can choose ℓ distinct intersection vertices and at most 2ℓ other vertices. For ℓ<t the exponent is smaller, and at ℓ=t choose c small to make the coefficient less than half the block coefficient. Deleting one block per cycle proves the claim. This is a lower bound, not an asserted sharp exponent in the superlinear regime.

## 3. Exact closed forms in a broad subrange

For m≥t, the following sharper redundancy bounds hold.

**Theorem 2.** Let 1≤k<t, n≥p=4t−k. The following exact savings formulas hold for every s≥1.

* If t≥2k, then S_s=max(d, floor((n+k−1)/4)).
* If ℓ=2k−t≥1 and k≥2ℓ, then S_s=max(d, floor((2n+ℓ−1)/7)).
* For (t,k)=(4,3), then S_s=max(3, floor(3n/10)).

Proof, first case. If R≥k, choose k edges of H; they span at most 2k≤t, impossible. Thus R≤k−1 and n≥4m−k+1, giving the bound. If m=floor((n+k−1)/4)≥t, construct m blocks in k−1 disjoint intersecting pairs (each pair shares exactly one vertex) and the remaining singletons, all groups mutually disjoint. There is room for the pairs since m≥2k. Total union is 4m−k+1≤n, and every t-block subset has redundancy ≤k−1. The matchings use no repeated edge. When the displayed floor is below t, d savings suffice by identifying a color on d+1 distinct edges.

Proof, second case. For any k-edge subset E' of H, let δ(E')=2k−|V(E')|. Since these edges span more than t=2k−ℓ vertices, δ(E')≤ℓ−1. More generally δ(E)=2|E|−|V(E)| is nondecreasing on adding edges. If δ(E(H))≥ℓ, one can witness ℓ units of δ by at most 2ℓ edges: at each vertex of degree a, pick one incident edge as root and count a−1 additional incidences, each certified by the root and the corresponding incident edge. Select ℓ such additional incidences across vertices and their root edges. In the chosen subgraph each selected incidence contributes one to Σ_v(deg(v)−1)_+, hence δ≥ℓ. If R≥k, pad this selection to k edges, possible since 2ℓ≤k, contradiction. Thus for R≥k, 2R−|V(E(H))|≤ℓ−1 and R≤floor((m+ℓ−1)/2). If R<k, the same bound follows from m≥t. Hence n≥4m−floor((m+ℓ−1)/2)=ceil((7m−ℓ+1)/2).

To attain the bound when m=floor((2n+ℓ−1)/7)≥t, form one group of ℓ+1 blocks sharing a single common vertex, and groups of two sharing one vertex (plus a singleton if needed). All other vertices are distinct, groups disjoint. This realizes redundancy floor((m+ℓ−1)/2). Any subset of t blocks has redundancy at most floor((t+ℓ−1)/2)=k−1: a group of selected size g≥2 contributes g−1, and the quantity 2(g−1)−g=g−2 is zero in pairs and at most ℓ−1 in the large group. There is room for the large group since m≥t≥3ℓ. Again no two blocks share an edge. If m<t use d savings.

Proof of (t,k)=(4,3). Any three edges of H span ≥5 vertices. If R≥3, no parallel pair (adding any third edge spans ≤4) and no component with three or more edges (take connected three edges). Thus H consists of isolated vertices, isolated edges and two-edge paths, with R≤floor(2m/3). If R<3 and m≥4 the same bound holds. Therefore union size≥ceil(10m/3). The construction uses disjoint groups of three blocks sharing one common vertex, plus a pair or singleton to account for m modulo three, attaining that union size. Any four blocks occupy at least two groups and hence have redundancy at most two. The selected perfect matchings are edge-disjoint. □

The first two ranges include all k≤floor(2t/3), and extend past the source's p≥4t−10 band for arbitrarily large t. For example t=30,k=20 (p=100,d=29), the source inequality does not cover d=29, whereas the formula gives exact savings max(29,floor((2n+9)/7)) at every n≥100, s≥1.

## 4. Exact finite algorithm in the whole linear regime, every label size

**Theorem 3.** For fixed d,p with 3t<p<4t, S_s(n,p,d) can be computed exactly using O_{p,d}(n) arithmetic operations after finite precomputation, uniformly in s. It is enough to use min(s,d) in the precomputation. An optimal set-coloring can be reconstructed by backtracking.

A type is a finite multiset of nontrivial color supports (each containing ≥2 distinct edges), on v vertices all used by its supports, with total savings r=Σ_F(|F|−1) between 1 and d. Necessarily v≤4d, because a support of a≥2 edges has at most 2a≤4(a−1) endpoints. Keep only types for which each edge belongs to at most s of these supports. The number of supports is ≤d, so types stabilize once s≥d. Enumerating all labelled types on at most 4d vertices is finite and sufficient; there is no need to test isomorphism.

Every feasible coloring decomposes into vertex-disjoint such types. If its total savings m<t, put all nontrivial supports in one type (or none if m=0). Otherwise use the root-extracted block family. Every H component has ≤k blocks by Section 1. All blocks from any one support contain the root edge, so they lie in one component; their union covers every vertex used by that support. Each component therefore determines a type with savings equal to its number of block copies, at most k≤d. Remove unused padding vertices from the type if any. Distinct components have disjoint vertex sets. This proves completeness of the decomposition. Conversely any feasible family of such disjoint types extends to a set-coloring by filling edges, including cross-component edges, with private singleton colors.

For a type T, define its witness profile c_T(j), 0≤j≤t, as the minimum number of vertices whose induced nontrivial supports incur at least j repetitions; c_T(0)=0, impossible costs are infinity. Equivalently choose, in any support, either no edges or l+1 edges to witness l≥1 losses; minimize the size of the union of their endpoints with total witnessed loss j. This equivalence follows because any actual loss≥j can be split among supports and reduced to exactly j witnesses. Compute this finite profile by exhaustive subsets or witnesses. Cap every cost at p+1, including infinity.

For disjoint types, the combined witness profile is the min-plus convolution

    c_{A∪T}(j)=min_{0≤i≤j} [c_A(i)+c_T(j−i)], capped at p+1.

This follows from disjoint vertex sets and additive losses, with no cross-component nontrivial supports. Feasibility is exactly c(t)>p: any witness on ≤p vertices extends to a p-set, and conversely a violating p-set supplies t losses. Use dynamic programming on total used vertices 0..n and the capped profile vector, retaining the largest savings for each state. Initially used=0, c(0)=0, all other entries=p+1, savings zero. Add any allowed type with sufficient remaining vertices, convolve profiles, reject if c(t)≤p, and add its savings. Take the maximum over all used vertices≤n; unused vertices have only private colors. There are at most (p+2)^t profiles, finitely many types, and O(t²) work per convolution. This proves the exact algorithm and reconstruction. □

## 5. Sharp least eventual period as the vertex order varies

**Theorem 4.** In the same range, with b,L as in Theorem 1, for all sufficiently large n,

    S_s(n+L,p,d)=S_s(n,p,d)+b.

The least positive eventual affine period in n is exactly L=3b+1. The onset can be taken uniform over s≥1.

Proof. Use the finite type set in Theorem 3. Feasibility of a multiset of vertex-disjoint types is unchanged when each type multiplicity is truncated at p, since any witness on at most p vertices meets at most p copies of a type. In particular a type occurring at least p times can be repeated arbitrarily often in the same feasible configuration. Call it repeatable in that configuration. Any repeatable type has density r/v≤α=b/L by applying Theorem 1 to arbitrarily many copies alone.

For a repeatable type T of density exactly α, v≥4: a nontrivial support on at most three vertices gives one loss on at most three vertices, and t copies would give t losses on at most 3t<p vertices. Choose root-generated blocks within each copy of T, padding within its vertex set. The union of the generated blocks is exactly V(T), because every vertex is used. Repeating T gives arbitrarily many identical overlap components. The proof of Theorem 1 bounds the total exceptional block copies by a constant, so none of the components inside a repeatable T can be exceptional: all are trees with e≤e*. Their densities are (e+1)/(3e+4)≤α, and averaging over their disjoint vertex unions yields equality for T only if each has e=e*. Thus at least one such component supplies a sub-type U on exactly L=3e*+4 vertices with savings b. Its vertex union is exactly the support-vertex union: if a padding vertex were not used by a support of that component, it would be used by a different component (all vertices of T are used), contradicting vertex disjointness. Adding U to a configuration that already has p copies of T preserves feasibility, because adding a full T preserves it and deleting nontrivial supports cannot create a new loss witness. Edge capacities are preserved by disjointness.

For sufficiently large n, every optimal decomposition must contain some repeatable type of density α. Otherwise, among the finitely many type densities below α there is a uniform positive gap δ, and all repeatable types have density ≤α−δ. Nonrepeatable types occur at most p−1 times each, contributing only a bounded total number of vertices and savings. Such a decomposition would give at most (α−δ)n+O_{p,d}(1), contradicting the lower bound αn−O_{p,d}(1) of Theorem 1 for large n. (If there are no lower-density positive types, the contradiction is even immediate.) This reasoning is uniform in s because the possible type sets are finite, determined by min(s,d).

Add U to an optimum at n, obtaining S_s(n+L)≥S_s(n)+b for every sufficiently large n. The integer sequence b n−L S_s(n) is bounded by Theorem 1 and nonincreasing along each residue modulo L beyond that threshold. A bounded nonincreasing integer sequence stabilizes, proving the recurrence. If any positive period h gave a constant integer increment, its asymptotic increment must be αh=b h/L. Since gcd(b,3b+1)=1, necessarily L divides h. Thus L is least. Uniform onset follows from finitely many values min(s,d). □

## Reproduction and scope

[Exact small-parameter implementation](../sims/finite_deficiency_dp_agent44.py) enumerates restricted-growth-labelled support types and their witness profiles, then uses the proven min-plus DP. For d=1,2,3 it finds respectively 2,18,105 distinct signatures, and checks all p in the linear regime, all s≤d, and n from p through p+10 against the closed formulas: PASS. The program is a diagnostic of the exact algorithm, not a premise of the proofs.

The linear-regime integer function is fully computable, with explicit sharp asymptotic coefficient and least eventual order period. Closed formulas for all residues beyond Theorem 2, the superlinear regime p≤3t, and general finite-label requirements away from fixed near-rainbow deficiency remain open. No verified distinct-original count increment; the relationship to source Theorem 1.4 is explicit.
