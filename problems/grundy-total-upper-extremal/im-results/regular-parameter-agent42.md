# Complete parameter-existence theorem for regular Grundy total-domination extremals

Agent 42, 1 December 2026. **Analytic companion theorem**, independently reviewable; external priority and independent review pending. This resolves the regular even-co-degree existence gap left by [Agent 26's stopping-core and regular constructions](../README.md), but not the unrestricted structural characterization in Brešar–Henning–Rall (2016), §9 Problem 1. No separate original-question count. The odd-co-degree construction, the general footprint bound, and the first three co-degree classifications are credited to Agent 26 and the cited literature; the even-co-degree construction and remaining nonexistence proof are developed here.

## Theorem

For integers 1<=d<n, there exists a finite simple d-regular graph G of order n with

    gamma_gr^t(G) = n-d+1

if and only if either

* k=n-d is odd, or
* n and d are even, d>=4, k>=4, and n>=10.

Thus even co-degree is possible (unlike the abelian Cayley subclass); the only feasible even-co-degree exclusions are d=2, k=2, and (n,d)=(8,4). The constructions give an explicit total dominating sequence of length k+1, in particular connected graphs whenever d>=2.

There is also an exact structural criterion for co-degree four. Let H be a cubic graph and G its complement (positive minimum degree). Equality in G holds iff H has nonadjacent vertices v,u with the same three neighbors a,b,c, those three vertices are independent, and some external vertex z is adjacent to exactly two of a,b,c. Equivalently a,b share their third neighbor z, while c has a different third neighbor. This criterion applies at all orders, not only to the extremal examples constructed below.

## 1. Preliminaries and nonexistence

A total dominating sequence is a sequence of distinct vertices whose open neighborhoods each cover at least one previously uncovered vertex, and whose union is V. Its length is at most n-d+1: the first neighborhood covers d vertices and the later footprints have size at least one. Equality is equivalent to a first neighborhood of size d and then singleton footprints until all vertices are covered. A row vertex may itself be uncovered; this is total domination, not ordinary zero forcing. Rows need not be adjacent in the sequence. A row used once cannot later make a new footprint.

For d>=2 an equality graph is connected, because in a graph with c components the bound separately on components gives gamma_gr^t<=n-c(d-1). In a bipartite graph with parts A,B and regular degree d, the first row from each part covers d vertices on the other side, so gamma_gr^t<=n-2(d-1). Thus a connected even-order 2-regular graph, an even cycle, fails equality. If k=n-d is even, n and d have the same parity; the handshaking lemma rules out both odd. If k=2, the complement is a perfect matching. The two vertices initially uncovered (the starting vertex and its matching partner) have identical open neighborhoods in G, so no row can have singleton intersection with them. This fails equality.

For k=4 the complement H is cubic. The initial uncovered set is W=N_H[v], the closed H-neighborhood of a chosen v. Any first singleton peel requires some u with |N_H[u] intersect W|=3.

If u is adjacent to v in H, the intersection is a triangle {v,u,w}, with v and u having distinct third neighbors outside the triangle. That triangle is now the residual. No row inside it can peel. An outside row can peel only if it is adjacent in H to exactly two triangle vertices. But then these two vertices have the same closed H-neighborhood, since each has precisely one external neighbor. Their open G-neighborhoods are identical, so a residual containing both cannot ever be emptied by singleton peels. The adjacent case fails.

If u is nonadjacent to v, it shares all three neighbors a,b,c, and the first peel removes v. If two among a,b,c are H-adjacent, they are each other's third neighbor and have identical closed H-neighborhoods, obstructing further complete peeling. Thus A={a,b,c} is independent. A second peel requires exactly two vertices of A in a row's closed H-neighborhood. Neither v,u nor any member of A qualifies. Hence an outside z is adjacent in H to exactly two, say a,b. Conversely this suffices: after the first peel of v, row z peels c, then the open G-neighborhoods of a and b peel b and a in succession, since A is H-independent. This proves the criterion.

At n=8 this criterion is impossible. The five vertices v,u,a,b,c leave only three external vertices z,w,t. The third H-neighbors of a,b must be z, and that of c must be w distinct from z. Then t has no H-neighbor among the five (v,u and a,b,c have all degrees filled). Its degree within a set of three cannot be 3. Consequently (8,4) fails.

## 2. Odd co-degree (prior construction)

If k is odd, work on Z/nZ with connection interval {a,a+1,...,a+d-1}, a=(k+1)/2. This excludes zero and is invariant under negation, since its endpoints sum to n. Choose rows 0,1,...,k. The union of the first j+1 shifted cyclic intervals has d+j vertices for 0<=j<=k. This is the required sequence. This construction is already recorded in Agent 26's README.

## 3. An extension invariant

Now let d>=4 be even. In a d-regular equality graph, fix an explicit sequence S of n-d+1 rows, and let U=V minus S, of size d-1. Our extension invariant is that the induced subgraph on U contains a spanning subgraph consisting of a three-vertex path p-x-q and (d-4)/2 disjoint edges on the remaining vertices. Extra edges are allowed.

**Extension lemma.** Any graph with this invariant extends to one of order n+d, with the same degree d, equality, and the invariant.

Delete just the edges of the spanning path-and-matching subgraph from U. Add a new clique B of size d, with distinguished vertices a,b and d-2 remaining vertices T={t1,...,t_(d-2)}. Connect x to both a,b; connect every vertex in U minus {x} to a distinct vertex of T. All old degrees are restored, and every new vertex has d-1 clique neighbors plus one old neighbor. No original row in S had its neighborhood changed. Run S, covering all old vertices; then use each of U minus {x} as a row to cover its unique new neighbor in T. Only a,b remain uncovered. Row a covers b, and row t1 covers a. Thus d extra rows cover exactly d new vertices. The new unused set is {x,b,t2,...,t_(d-2)}. It has path x-b-t2, and the remaining d-4 clique vertices can be paired. This proves the invariant.

It therefore suffices to realize one base for each even residue of k modulo d, starting at its smallest admissible value.

## 4. Dense bases: 4<=k<=d-2, k even

Let X={x0,...,x_(d-2)} (size N=d-1, odd) and A of size k-1. Introduce two more vertices v,u. Make v,u adjacent to each other and to every member of X, with no neighbors in A. In A put a triangle t0,t1,t2 and a matching on the remaining k-4 vertices, no other edges. Join A completely to X except delete the three edges t0-x0, t1-x0, t2-x1. Every vertex outside X now has degree d.

It remains to put a graph on X with degrees d-k+1 at x0, d-k at x1, and d-k-1 at every other vertex. Use the complement of the k/2-th power of the N-cycle: two distinct vertices of X are adjacent in this baseline iff their shorter circular distance exceeds k/2. This graph has degree d-k-2 (nonnegative, since k<=d-2). Add edges x0-x1, x0-x2, x0-x_(N-1), x1-x3, and consecutive disjoint pairs (x4,x5),(x6,x7),...,(x_(N-3),x_(N-2)). The last list is empty for N=5. Each added edge has circular distance at most two, and so is absent from the baseline (k>=4). They add degree 3 at x0, 2 at x1, and 1 elsewhere, exactly as required.

A sequence is v,u (covering all X and v,u), then both endpoints as rows of each isolated matching edge in A (each covers its partner), then x0 (covers t2), t0 (covers t1), t2 (covers t0). All footprints after v are singleton. The unused set is X minus {x0}, plus t1. The path x2-t1-x_(N-1) and the matching x1-x3, x4-x5,... span it. Hence the invariant holds.

This supplies all even k from 4 to d-2 when d>=6.

## 5. Diagonal base k=d, d>=6 even

Put m=d-3>=3 (odd). Start with a clique of size d+1, vertices v,u, P={p1,...,pm}, x,y. On U=P union {x,y}, delete a cycle in order p1,p2,x,y,p3,...,pm, except replace its edge p1-pm by x-pm in the deletion list. These deleted edges form a simple graph with degrees 1 at p1, 3 at x, and 2 at all other U vertices.

Add a clique B of size d-1 with vertices t1,...,tm,a,b. Connect p_i to t_i for all i, and p_i also to t_(i-1) for i>=2. Connect x,y to both a,b; additionally connect x to t_m. The degrees added to U exactly replace those deleted. Each B vertex receives exactly two cross neighbors, so the resulting graph is d-regular on 2d vertices.

Use rows v,u,p1,...,pm,a,t1. After v,u the old clique vertices are all covered (their edge v-u and both complete links to U are unchanged); row p_i newly covers t_i, then a covers b, t1 covers a. The unused vertices are x,y,b,t2,...,tm. Path x-b-y and disjoint matching on the remaining m-1 clique vertices span them. This gives the invariant.

## 6. Next base k=d+2, d>=4 even

Put r=d-1 (odd). Take two disjoint (d+1)-cliques: first on v,u,U={u1,...,ur}, second on a,b,T={t1,...,tr}. Delete consecutive path edges in U and in T. Add cross edge u1-t1 and the alternating path

    u_r, t2, u2, t3, u3, ..., t_(r-1), u_(r-1), t_r.

Every old and new endpoint receives exactly its deleted degree (1 at the ends of the deleted paths, 2 internally), so the graph is d-regular. First rows v,u cover the entire first clique. Then u1 covers t1; u_r covers t2; u2,...,u_(r-1) cover t3,...,tr in succession. Finally a covers b and t2 covers a. All these are singleton footprints. The unused set consists of b and every t_i except t2. The vertex b is universal to the rest of that set; the list t1,t3,t5,...,tr,b,t4,t6,...,t_(r-1) is a spanning path (empty final part allowed), since same-parity successive indices differ by two, hence are adjacent. Any odd spanning path supplies the path-and-matching invariant.

For d>=6, sections 4–6 supply bases k=4,6,...,d,d+2, exactly one for every even residue modulo d. Repeated application of the extension lemma realizes every even k>=4.

For d=4, this section supplies k=6 (n=10), with the unused three vertices forming a triangle. To obtain k=8 (n=12), delete that triangle's three edges, add two new adjacent vertices a',b', and join both to every old unused vertex. Degrees stay four. Run the old sequence, then row a' covers b' and any old unused row covers a'. The new unused set is b' plus the two unused old vertices not selected, a three-vertex path. Now k=6 and k=8 give the two admissible even residues modulo four, with all larger values obtained by the extension lemma. This completes the existence proof.

## 7. Verification and remaining obligations

[Dependency-free executable construction and checker](../sims/regular-grundy-agent42.py) constructs explicit edge sets and row sequences, verifies simplicity, degree, footprint cardinalities, exhaustion and every inductive motif. It also tests direct singleton closure independently for small orders and enumerates all labeled cubic complements on eight vertices by degree-constrained row recursion. Local Python execution:

    Constructed and checked 3627 feasible pairs through n=100, 1127 even co-degree.
    Checked all 19355 labeled cubic complements on 8 vertices; no equality.
    Additional large and boundary cases passed.

The computations corroborate the analytic all-parameter theorem; no computational or unproved asymptotic assumption enters it. The original structural classification for unrestricted graphs, and the structural characterization of nonabelian Cayley / vertex-transitive equality graphs, are separate obligations. The regular-parameter theorem does not imply that every regular graph of a feasible pair is extremal. No Lean certificate or independent persistent review yet.
