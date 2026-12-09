# Four critical-independent-set bounds: alternating forests and leaf exchanges

Agent 13, 2026-12-02. Complete author-level positive proofs for the transcribed WOWII 412a, 412b, 412d, 412e, and proof of the bipartite clause of 412f (whose full literal statement is already externally refuted). Independent review and primary-source/priority confirmation pending.

## Definitions and source statements

Let G be a finite simple connected graph of order n>2. P is its set of pendants (degree-one vertices), S=N(P) the supports, A2 the degree-two vertices, H the union of maximum-cardinality critical independent sets. An independent set I is critical when its difference |I|-|N(I)| is maximum among all independent sets, including the empty set. All neighborhoods of sets are open unions of neighborhoods (they may include vertices in the set). c(J) is the number of components, c_L(J) the **order of a largest component**, zero for the empty graph; alpha, mu, Delta, gamma_t are independence, matching, maximum degree, and total domination numbers, with Delta(empty)=0.

The [WOWII transcription](https://github.com/Kuberwastaken/c5-k4/blob/main/data/wowii-conjectures.json) marks the following rows open (June 2010):

* 412a: |H|>=c_L(G[S]); if G is bipartite, |H|>=c_L(G[S])+alpha(G[V minus N(S)]).
* 412b: |H|>=c_L(G[S]); if G is bipartite, |H|>=c_L(G[S])+alpha(G[A2]).
* 412d: if G is bipartite, |H|>=gamma_t(G).
* 412e: if G is bipartite, |H|>=1+Delta(G[N(S)]).
* 412f: |H|>=mu(G[V minus S]); if G is bipartite, |H|>=c(G[V minus S])+mu(G[V minus S]).

The [primary curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (updated Nov 2026) defines critical independent sets, and the [indexed primary PDF p.191](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=191) explicitly defines c_L as largest component order, not component count. The exact current primary rows 412a,b,d,e were not exposed in indexed retrieval; the statements above use the independent transcription. The general part of 412a,b is already noted easy by the curator (transcription note); the bipartite strengthened parts are the target. For 412f, [prior external investigation](https://github.com/Kuberwastaken/c5-k4/blob/main/results/verification.md) confirms the 2016 wording and the prior trivial K3 disproof of the general clause (empty independent set is uniquely critical), as well as a nonempty-convention counterexample. No new solution count for 412f is sought.

## 1. Pendants and the independence corona

**Lemma 1.** Every pendant p of a connected graph of order >2 belongs to H. Let I be a maximum-cardinality critical independent set, and s its unique neighbor. If neither p nor s belongs to I, adding p increases |I| by one and |N(I)| by at most one, contradicting maximality of either difference or cardinality. If s belongs to I, replace s by the k>=1 pendant neighbors of s. The new set I' is independent, its size increases by k-1, and its neighborhood is contained in (N(I) minus those k pendants) union {s}. Thus d(I')>=d(I)+2(k-1). Criticality forces k=1, and I' is maximum critical containing p. This proves P subset H. Each support has a distinct associated leaf, so |H|>=|P|>=|S|>=c_L(G[S]). This also proves the already noted general clauses of 412a,b.

Write C=intersection of all maximum independent sets (core), K=their union (independence corona), W=K minus C, R=V minus K. No edge joins C to K. In any graph of order >2 a maximum independent set containing all pendants exists: replace each selected support by its pendant neighbors, and include all pendants whose support is not selected. This cannot decrease cardinality, and the pendants form an independent set. In particular P subset K.

**Lemma 2.** In a Koenig-Egervary (KE) graph alpha+mu=n, H=K. Indeed a maximum matching leaves n-2mu=2alpha-n unmatched vertices. For any independent I, its matched vertices have distinct mates in N(I), so d(I)<=n-2mu. A maximum independent set is maximal and has N(I)=V minus I, hence d(I)=2alpha-n. It follows that all and only maximum independent sets are maximum-cardinality critical independent sets. Bipartite graphs are KE by Koenig's theorem. (This equivalence is standard: Levit-Mandrescu, Critical Independent Sets and Koenig-Egervary Graphs, Graphs and Combinatorics 27 (2011), 1-8; elementary proof supplied for the needed direction.)

## 2. Total domination by an alternating forest (412d)

**Theorem.** For every isolate-free bipartite graph G, with C,K,W as above,

    gamma_t(G) <= |C| + gamma_t(G[W]) <= |K| = |H|,

where gamma_t(empty)=0. The coefficient 1 in the final bound is sharp for infinitely many connected trees.

**Proof.** Fix a maximum independent set I and a maximum matching M. The complement B=V minus I has |B|=mu. Since I is independent, every matched edge touches B, and equality of cardinalities forces all matched edges to go between I and B and saturate B. In every maximum independent set exactly one endpoint of each M-edge is selected, as are all unmatched vertices.

From the unmatched vertices of I, perform alternating reachability: from an I-vertex a follow any edge to a B-vertex b, then follow the matching edge from b to its mate m(b) in I. Let C0 be reached I-vertices (including roots), R0 reached B-vertices. Every vertex of C0 belongs to all maximum independent sets: roots do, and if a is forced in, adjacent b is forced out and its matching mate is forced in. Every b in R0 is forced out. Also every matched vertex in C0 has its mate in R0, and R0=N(C0).

To prove conversely C0=C and R0=R, take any b in B minus R0, and fix a bipartition (X,Y) with b in X. Put J=(B minus R0) intersect X, and flip all matching edges at J, replacing their I-mates by J. The new set has the same size as I and is independent: J lies in a single bipartition side, and every I-neighbor a of a vertex in J is not reached (otherwise that B-vertex would be reached), is matched, and has its matching mate in J (the mate is unreached and in X). Thus all I-neighbors of J have been removed. This maximum independent set contains b and excludes its mate. Therefore every unreached B-vertex is in K and every unreached matched I-vertex is outside C. Hence C=C0, R=R0, and W consists of the untouched matching pairs. In particular G[W] has a perfect matching, so has no isolated vertices. Every c in C has a neighbor in R, because G is isolate-free and C has no neighbor in K.

Build a forest F on vertex set C by the alternating breadth-first search. For each newly discovered b in R, record the reached parent a in C from which b was first discovered, and insert the edge a-m(b) in F, labeling it by b. The mate m(b) is new: it cannot be a root, and the only way to discover it is through b itself. Each edge joins a previously reached vertex to a new one, so F is a simple forest with exactly one edge per b in R. The bipartite graph of these selected incidences is the one-subdivision of F, together with isolated C-vertices that may be unmatched roots.

Take a minimum vertex cover X of the nonisolated part F' of F, and an edge cover E' of F' of size |V(F')|-mu(F') obtained by taking a maximum matching and one incident edge for each unmatched vertex. Because F' is bipartite, |X|=mu(F') by Koenig. Let Y consist of R-vertices labeling E', plus one arbitrary G-neighbor in R for each isolated vertex of F. Every C-vertex sees Y; every R-vertex sees X since its F-edge has an endpoint in X. Thus X union Y totally dominates G[C union R], regardless of extra edges among R. Its size is at most |V(F')|+|isolates(F)|=|C|. The empty core case needs no forest. Adjoin a minimum TDS of G[W] to cover all of G; the displayed bound follows. QED.

The proof is constructive in polynomial time up to the optional optimization on W: compute a maximum matching and a maximum independent set in a bipartite graph, run alternating BFS, solve a forest vertex cover and edge cover, and take all W. Replacing W by the standard connected-component bound also gives a computable improvement: each W-component has even order, at least two; components of order 2 cost 2, others cost at most floor(2|component|/3), by the classical connected-graph total domination bound.

**Sharp family.** Let F be any tree of order a>=2, and G its one-subdivision (insert one new vertex in each edge). Original vertices A form its unique maximum independent set: any nonempty collection J of inserted vertices corresponds to a nonempty edge set of F, with strictly more incident original vertices than edges. A maximum independent set including J loses more original vertices than it gains. Hence K=C=A. Total domination of the inserted vertices requires a vertex cover of F among the original vertices, while total domination of original vertices requires an edge cover of F among inserted vertices. The exact minimum is mu(F)+(a-mu(F))=a=|H|. This holds for every tree F, not only paths.

## 3. Largest support component and residual independence (412a,b)

These two bounds hold for every connected KE graph of order >2, not just bipartite graphs. Set k=c_L(G[S]); if k=0, both are immediate from |H|>=alpha(G). Fix a largest support component L.

**412a.** Let I be a maximum independent set of G[V minus N(S)]. If k>=2, each support in L is adjacent to another support, hence belongs to N(S) and is absent from I. Choose a pendant for each of the k supports. The pendants belong to N(S), are distinct and outside I, and have no neighbor in I; adjoining them gives an independent set of size |I|+k. Thus |H|>=alpha>=|I|+k.

If k=1 all supports are isolated in G[S]. Every support s is an isolated vertex of G[V minus N(S)] (all its neighbors belong to N(S)), hence belongs to I. If alpha>|I|, we are done. Otherwise I is a global maximum independent set, and replacing any s by one of its pendants yields another maximum independent set containing a vertex not in I. Consequently |H|=|K|>=|I|+1. QED.

**412b.** Let I be a maximum independent set of G[A2]. If k>=2, let r=|I intersect L|. For each support in L minus I choose one of its pendants, which is not in I (degree one) and is not adjacent to I. Adding them gives alpha>=|I|+k-r. Also fix a global maximum independent set M containing all pendants. Every support s in I intersect L has degree two and has a support neighbor (since L is nontrivial), so its two neighbors are a single pendant p and another support s'. Neither s nor s' is in M (their pendants are). Replace p by s in M to obtain a global maximum independent set containing s. Thus all r such supports belong to K minus M, giving |H|=|K|>=alpha+r>=|I|+k.

If k=1, there is at least one support. If any support s is outside I, adjoin its pendant to I, increasing size by one. Otherwise every support belongs to I. If I is not global maximum, alpha>=|I|+1; if it is global maximum, swapping a support for a pendant produces another maximum independent set with a new vertex, so |K|>=|I|+1. QED.

## 4. Degree in the support-neighborhood graph (412e)

More generally suppose G is triangle-free and H=K (in particular every bipartite G). Let T=G[N(S)] and d=Delta(T). If d=0 the bound |H|>=1 holds. Otherwise take a vertex v in N(S) with d neighbors in T. Its G-neighborhood is independent by triangle-freeness, so d<=deg_G(v)<=alpha<=|K|. If |K|=d, all inequalities are equalities, K=N_G(v) is the unique maximum independent set, and every pendant belongs to K. But v is in N(S), so v has a support neighbor s in K=N_G(v). Since s has a pendant neighbor also in K, this contradicts independence. Therefore |H|>=d+1. QED.

## 5. The valid bipartite clause of 412f

Let G bipartite and Q=G[V minus S]. A global maximum independent set containing all pendants contains no support, so alpha(Q)=alpha(G). Thus every maximum independent set of Q is global maximum, and K(G) contains K(Q). For each component J of Q, Koenig gives alpha(J)>=mu(J). If alpha(J)>mu(J), then |K(J)|>=mu(J)+1. Otherwise J has a perfect matching, and both bipartition classes are maximum independent; hence K(J)=V(J), and |K(J)|=2mu(J)>=mu(J)+1, since a nonempty balanced component has mu>=1. Isolates also give 1=0+1. Summing over components proves |H|>=mu(Q)+c(Q). The full 412f remains externally refuted as stated, not a new original solution. The proof yields the natural corrected general KE first clause |H|>=mu(Q), since alpha(Q)=alpha(G)>=mu(Q) for KE G and mu(Q)<=mu(G).

## Evidence and remaining obligations

[Exact Python diagnostic](../sims/critical_td_block_agent13.py) enumerates all independent sets, computes critical union, core, corona, exact gamma_t, tests the four inequalities, and constructs the alternating-forest TDS independently. PASS on all 994 connected graph-atlas graphs of orders 3..7 (311 KE, 70 bipartite); 692 seeded random connected graphs of orders 3..13 (338 KE, 264 bipartite); 29 subdivision-tree sharpness constructions (original orders 2..30). In addition, the stronger possible inequality gamma_t<=|K| for general isolate-free graphs passed the atlas and a separate random screen, but is NOT proved here; the alternating reachability converse uses bipartiteness essentially.

Scoped searches did not locate prior proofs of the exact four transcribed strengthened statements. Standard critical-set and matching facts are credited; no novelty certification or verified-count increment. Primary-source exact current row status and independent A/B reviews remain necessary.
