# Near-regular bipartite uniform coronas: exact FPT and sharp growth

Director, 2026-12-09. Companion to the uniform one-leaf counting problem, not an additional original-problem count. New author-level proof; independent mathematical review and scoped priority clearance pending.

## Statement

Let H=(A,B;E) be any finite simple bipartite graph of maximum degree at most d, where d>=3 is an integer, and let G be its uniform one-leaf subdivided corona (attach one pendant vertex to every base vertex, then subdivide every edge once). Let C(H) count minimum certified dominating sets of G. Put n=|V(H)|, m=|E(H)|, h=dn-2m. Let M be a maximum simple 2-matching (each degree at most 2), D=2n-2|M|, w=min(d-2,2), and
```
P=(dD+2h)/2,  B=floor(P/w).
```
There is an exact algorithm using O(2^B poly(n+m)) bit operations and space (for nonempty input with d chosen as max(3,maximum degree), or including log d in the input length). In particular dD<=2h, so B<=2h for d=3, and B<=h for d>=4. When D=0 these improve to B<=h for d=3 and B<=floor(h/2) for d>=4.

For connected H, let N be the number of SCCs in the implication digraph below. If N>1 its condensation poset has width at most B, hence C(H)<=sum_{i=0}^{min(B,N)} binom(N,i). If N=1, C(H)<=2. For h=0, C(H)=2^c where c is the number of connected components, including the empty graph convention. For fixed d>=3 and fixed even h=2r>=2, the exponent in the saturated D=0 bound is sharp: connected simple examples give C(H)=Omega(n^h) for d=3 and C(H)=Omega(n^(h/2)) for d>=4, with n unbounded. Thus these are matching upper/lower polynomial orders for this class. No optimality claim for the parameter dependence of the algorithm or for unsaturated examples.

For connected h=2, saturation is automatic. If d>=4, the condensation is a directed path and C=N+1. If d=3, the condensation is the union of two directed source-sink paths with multiplicities/weights as below; its exact count is given in Section 4.

## 1. Literal objective and weighted implication digraph

Use the literal optimum-set bijection and tight 2-matching identity from [A98's proof](parsimonious-subcubic-agent98.md) (all-order Lean verification there). For any X subset V(H), f(X)=2|X|+number of edges with neither endpoint in X. With U=E\\M,
```
f(X)-|M| = sum_{v in X}(2-deg_M(v))
           + # M-edges with both ends in X
           + # U-edges with neither end in X.
```
Maximum-flow integrality and min-cut duality give min f=|M| for bipartite H (network s->A capacity 2, A->B capacity 1, B->t capacity 2). The cut corresponds to X=(A outside the source side) union (B inside the source side); its capacity is f(X). A98 proves each tight X corresponds to exactly one minimum certified dominating set of the literal subdivided corona. Thus C(H) is exactly the number of tight assignments, not a surrogate.

Write x_v=1_{v in X}; switch z_a=1-x_a for a in A and z_b=x_b for b in B. For each M edge b-a orient b->a with weight d-2; each U edge a-b orient a->b with weight 2. Equality in the nonnegative slack identity is precisely z_tail<=z_head on every arc, plus z_a=1 at A vertices with M-degree<2 and z_b=0 at B vertices with M-degree<2. Contract SCCs, retaining all cross-arc weights by summation when parallel arcs coalesce. Bits are constant on SCCs; fixed bits agree within SCCs because an optimum exists. This gives a DAG whose admissible binary assignments are in bijection with literal optima.

For v in A its weighted divergence (out minus in) is
```
2(deg(v)-deg_M(v))-(d-2)deg_M(v)
= d(2-deg_M(v))-2(d-deg(v)).
```
For v in B the sign is reversed. Write D_A=2|A|-|M|, D_B=2|B|-|M|, h_A=d|A|-m, h_B=d|B|-m. All are nonnegative, D=D_A+D_B, h=h_A+h_B, and
```
dD_A+2h_B=dD_B+2h_A=P.
```
By bipartite edge colouring, H decomposes into d matchings (allow empty ones). The two largest have total size at least 2m/d, so a maximum 2-matching has at least that size. Therefore dD=2dn-2d|M|<=2dn-4m=2h. This uses only the classical bipartite edge-colouring theorem, not regularity or a pre-existing perfect matching.

## 2. Every topological frontier is small; exact algorithm

For a prefix S of any topological ordering of the SCCs, lift it to the union of original vertices. No arc enters S. Summing divergences over S cancels all internal arcs, hence the total weight across the cut equals that sum. Its positive contributions are bounded by dD_A+2h_B=P: on A ignore the negative degree-deficit contribution, on B ignore the negative matching-deficit contribution. Each original crossing arc weighs at least w>0, so there are at most B=floor(P/w) such arcs. This implies at most B distinct SCCs on the processed side with a successor outside S. The argument works simultaneously for every topological ordering and every prefix, not just an optimized ordering.

Process SCCs in topological order. Maintain a table indexed by assignments of bits on the live frontier, counting all assignments to the processed vertices that satisfy every processed constraint and agree with these live bits. Initially the empty key has count 1. When processing v, try its two bits (or its unique fixed bit), verify z_u<=z_v for each predecessor u (all are live), and forget every vertex with no remaining successor; keep v if it has a successor still unprocessed. Add the previous count to the new key for every legal transition. The invariant follows by partitioning processed assignments according to the new bit and retained frontier; forgotten bits never occur in a later constraint. The final empty key is precisely C(H). There are at most 2^B keys per stage, at most two transitions per key, polynomial overhead, and counts have at most n+1 bits. Computing max flow, SCCs, and a topological ordering is polynomial. The empty graph gives one empty assignment. Disconnected bases cause no difficulty.

## 3. Width and sharp exponent constructions

On the weighted condensation DAG, decompose the positive integral arc weights into directed unit paths from positive-divergence vertices to negative-divergence vertices. To see existence, use a topological order, passing incoming units onward along outgoing edges, starting or terminating exactly the surplus; conservation at each vertex gives the claimed decomposition. The number of paths is the sum of positive divergences, at most P by the same nonnegative shore bounds (summing positive SCC divergences is no greater than summing positive original divergences). If H is connected and N>1, each SCC has an incident cross-arc weighing at least w, hence is visited by at least w distinct unit paths. An antichain meets any directed path at most once; consequently its size is <=B. Each upset is determined by its antichain of minimal elements, giving the count bound; fixed bits only restrict assignments. If N=1 there are at most two bits. If h=0, D=0 and P=0 so there are no condensation arcs, each connected component is one SCC with no fixed bits, proving 2^c.

Here are explicit infinite connected simple saturated families, for any fixed r>=1 and arbitrary integer L>=1. All additions join distinct specified vertices; no repeated edges.

**Cubic.** A block is K_{3,3} with A_0B_0 removed. Declare the shift-one perfect matching U, all other existing edges M. A_0,B_0 are degree-two M-ports (M-degree 1); all other vertices have degree 3, M-degree 2. The internal weighted divergences are +1 at A_0, -1 at B_0 and zero elsewhere. The internal implication digraph is strongly connected: otherwise a proper source SCC prefix has positive crossing weight <=1, hence exactly one original crossing edge, a bridge in the underlying block. But K_{3,3} minus one edge is bridgeless (each edge lies in a four-cycle). Take r distinct source B vertices and r distinct sink A vertices. For each i mod r connect source i to sink i and sink i+1 by two distinct chains of L blocks. Join the source to the first A-port, each B-port to the next A-port, and the final B-port to the sink, all by M edges. This saturates every M-degree at 2; only the 2r source/sink vertices have degree two, so h=2r. The underlying cyclic incidence pattern is connected (for r=1 use the two separate chains). The condensation consists of the specified directed chains and singleton endpoints. Set all sources to zero and all sinks to one; each of the 2r chains has L+1 independent monotone choices. Thus C>=(L+1)^(2r) with n=12rL+2r. For r=1, allowing the two other uniform endpoint assignments gives C=(L+1)^2+2 exactly.

**Higher d>=4.** A block is K_{d,d} minus A_0B_0, with M the two cyclic matchings of shifts 1,2. A_0,B_0 are degree-(d-1) U-ports, M-degree 2. All other degrees are d and M-degrees 2. Internal divergences are +2 at B_0, -2 at A_0, zero elsewhere. The same cut argument, now minimum arc weight >=2, makes any nontrivial SCC cut a single bridge, impossible in this block; hence strong connectivity.

Make two cores, source and sink, each on shores of size k=max(d,r). Use the d-regular circulant bipartite graph with shifts 0,...,d-1, M the shifts 0,1. Delete the r distinct shift-three edges A_i B_{i+3 mod k}, 0<=i<r. Each core remains strongly connected because the spanning subgraph of shifts 0,1,2 is connected (shifts 0,1 already connect it) and has a positive balanced orientation with temporary weights 1 on M and 2 on U. A connected balanced digraph is strong by the source-SCC cut argument. The actual positive weights do not change reachability. Connect each vacated source A-port to the first B-port of a distinct L-block chain, and each next A-port to the next B-port, then its last A-port to the corresponding vacated sink B-port, all by U edges. The untouched r source B and r sink A ports are the only degree defects. All M-degrees are 2. This connected simple base has h=2r, n=4k+2drL. The condensation consists exactly of two cores and r parallel chains; hence C=(L+1)^r+2. Together with the width upper bound these families prove the sharp saturated exponents for every fixed even positive h.

## 4. Exact deficit-two structure

If h=2 then D is even and dD<=4; d>=3 forces D=0. Furthermore h_A-h_B=d(|A|-|B|), so h_A=h_B=1 since the difference has absolute value <=2. Thus there is exactly one degree deficit on each shore, of magnitude 1.

For d>=4 every nontrivial topological prefix of a connected condensation has positive cross weight <=2 and each original cross-arc weighs >=2. If N>1 each cut therefore has precisely one crossing arc of weight 2. Equivalently after division by 2 the cross weights give one unit path from source to sink (the positive divergence sum <=2), which covers all SCCs by connectedness. Thus the condensation is a directed path; N=1 is also a path. No fixed bits, C=N+1.

For d=3 the unique deficient B vertex is a singleton source with two outgoing M arcs (no incoming), and the unique deficient A vertex is a singleton sink with two incoming M arcs. All other divergences vanish. The condensation flow has value 2 and is the union of two unit directed source-sink paths, permitting shared arcs (a weight-two arc is traversed by both). Shared vertices occur in the same order on both paths by acyclicity. Let t>=2 be their number, and between consecutive shared vertices let a_i,b_i be the numbers of private vertices on the two paths (zero allowed). Every SCC is on a path by connectedness. No additional cross arcs exist because every arc was decomposed. The reachability poset is the ordinal sum of the shared singleton vertices and the intervening disjoint pairs of chains. A chain of length a has a+1 upsets, and the ordinal sum of two finite posets has upset count equal to the sum of their upset counts minus 1 (the common boundary cut is counted twice). Therefore
```
C = 1+t+sum_i[(a_i+1)(b_i+1)-1]
  = 1+N+sum_i a_i b_i
  <= 1+N+floor((N-2)^2/4).
```
The last inequality follows from sum_i(a_i+b_i)=N-t<=N-2, 4a_i b_i<=(a_i+b_i)^2, and the sum of squares <= square of the sum. This is an exact count formula for the deficit-two cubic case, not merely an upper bound.

## 5. Formal and finite verification

[NearRegularDirector.lean](../sims/NearRegularDirector.lean), exact blob b8c55db5463563ddb3f97ffd7f233699983c014c: local Lean 4.36.0-rc2, eight printed declarations PASS using only standard axioms (propext, Quot.sound, Classical.choice as reported). The central list-of-arcs prefix cut identity and crossing bound are universal finite combinatorial statements, not numerical tests. Also checked: vertex divergence, shore inequality, shore balance, total budget, automatic saturation for h=2, and two-chain arithmetic. The SCC construction, graph edge-colouring theorem, literal optimum bridge (separately formalized in A98), path decomposition, DP invariant and infinite constructions above are analytic, not claimed kernel-formalized in this file.

[near_regular_director.py](../sims/near_regular_director.py), exact blob 75ccd586276d3e5e19973a436467abd93b73c8a6: NetworkX maximum flow, condensation, exact integer frontier counting, and independent exhaustive enumeration of the base objective. 4,626 exhaustive labelled bipartite instances on shore sizes (1,1),(2,2),(3,3),(3,4), plus 300 seeded instances on shores 1..5, all agree (4,926 comparisons). Eighty constructed sharp-exponent instances (r=1..5, L=1,2,5,20, d=3,4,5,7) pass exact structural and count assertions. Tests enumerate base X, not all literal corona subsets; the literal correspondence is the separate theorem of A98. The explicit supplied M in each family is saturated, therefore maximum. No floating-point arithmetic is used.

Reproduce with:
```
lean problems/uniform-corona-certified-counting/sims/NearRegularDirector.lean
python problems/uniform-corona-certified-counting/sims/near_regular_director.py
```
Source: Gałązka–Wdowicka, [arXiv:2612.01611](https://arxiv.org/abs/2612.01611) v2. The abstract already gives min-cut and linear-delay enumeration, so those are not novel claims. A targeted search on 2026-12-09 for near-regular degree-deficit counting/2-matching/min-cut parameter algorithms surfaced the source but no identical deficit theorem; this is preliminary, not final priority clearance. General poset frontier counting and DAG flow decomposition are standard. The new claim is the specific uniform-corona weighted deficit bound, sharp saturated exponents, and exact deficit-two structure. Request independent review of those statements and scoped novelty before any promotion.
