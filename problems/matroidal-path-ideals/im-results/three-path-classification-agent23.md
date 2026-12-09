# Three-path matroidality and the full higher-length spectrum of its graphs

## Source and scope

Nasernejad–Khashyarmanesh–Qureshi, *On the matroidal path ideals* (arXiv:2105.05910v2, 2022), end of §2 (PDF p.9), explicitly asks (1) for fixed t>2 characterize graphs with matroidal t-path ideal, and (2) which graphs have the upward persistence property for path-ideal matroidality. The source also gives a counterexample to unrestricted one-step persistence. Its complete multipartite positive result is prior. The present theorem answers (1) completely at t=3 and gives an exact all-length criterion and persistence characterization within that class; general arbitrary-t graphs remain open. We work with nonzero path ideals (a zero ideal is marked separately, not called a nonempty basis family). Source PDF text and v2 record inspected December 2, 2026; page-image request failed. Scoped search for subsequent three-path matroidal classification located the original but no matching later theorem; this is not exhaustive novelty clearance.

For a finite simple graph G, B_t is the family of t-element sets supporting a simple path (not necessarily induced). A nonempty B_t is the basis family of a matroid exactly when the squarefree equigenerated ideal I_t is matroidal. Equivalently, for A,B in B_t and every x in A minus B, some y in B minus A has A-x+y in B_t.

## Theorem 1 (complete t=3 classification)

Ignore components on at most two vertices, whose vertices are loops for t>=3. The nonzero I_3 is matroidal iff there is exactly one remaining component H and either

* H is the four-vertex path P4; or
* H is a complete join of at least two nonempty blocks, each inducing a disjoint union of edges and isolated vertices.

In the second case the canonical blocks are connected components of the complement. The basis matroid is the rank-three truncation of the partition matroid with block capacities min(2, block size).

Proof. Two active components give bases in different components and immediate exchange failure. Suppose H is connected on at least three vertices. A triple is a basis iff it has at least two edges. All vertices are nonloops, and a pair is independent iff its graph distance is at most two: adjacent vertices can be extended to a triple by connectedness; distance two uses their common neighbor. Thus any parallel pair u,v has distance >=3. If u has two neighbors a,b, the triple {u,a,b} is a basis, while replacing u by its parallel element v is impossible (v is adjacent to neither a nor b). Both u and v therefore have degree one. Let their respective neighbors be a,b, distinct. For each neighbor z of a other than u, {u,a,z} is a basis; replacing u by v forces z=b. Connectedness implies a has such a neighbor, and the same argument at b yields N(a)={u,b}, N(b)={a,v}. Hence H=P4, which indeed has the two bases {1,2,3}, {2,3,4}.

Otherwise the rank-three matroid is simple. If two nonbasis triples on a common four-set share a pair, the pair has rank two and its closure contains both remaining vertices, so all four triples are nonbases. The induced graphs P4, P3 plus an isolated vertex, and K3 plus an isolated vertex have respectively two, three and three nonbasis triples and are impossible. Their complements are P4, the paw (triangle with a pendant vertex), and the claw.

A connected (P4,paw)-free graph is complete multipartite. Indeed, failure of transitivity of nonadjacency produces an induced edge ab plus a third vertex v nonadjacent to both. Take a shortest path from v to {a,b}; its length is >=2. If >=3 its first four vertices induce P4; if length two, its middle vertex x is adjacent to one or both of a,b. Exactly one yields P4 on v,x,a,b, both yields a paw. This contradiction proves the assertion. If such a complete multipartite connected component is also claw-free, all its independent parts have size at most two (a singleton component is harmless). Applying this to complement components shows that each corresponding block of H induces a matching and isolates, and all cross-block edges are present. There are at least two blocks since H is connected and has >=3 vertices. Conversely, in any such complete join a triple is a basis precisely when it meets at least two blocks: a same-block triple has at most one edge, a mixed triple has at least two. This is exactly the claimed partition matroid truncation. QED.

The recognition algorithm uses graph and complement components and block internal degrees, hence O(N^2) time in adjacency-matrix representation.

## Theorem 2 (all t in the join-of-matchings class)

Suppose the unique active component is such a complete join. In block i let e_i be its number of edges, l_i its number of isolated vertices, n_i=2e_i+l_i, and O_i=N-n_i (outside vertices in the active component only). Set T=t+1, c=floor(T/2), L_i=max(0,t-O_i). Define

    R(n,e,T)=min(n, floor((T+e)/2), floor(2T/3)).

Then B_t is nonempty iff sum_i R(n_i,e_i,T)>=t. If nonempty, it is nonmatroidal iff some block i admits nonnegative integers p,u,v with p+u<=e_i, v<=l_i, s=2p+u+v>=c, w=2s-p, satisfying either

(A) w=T, s>=L_i, R(n_i,e_i,T)>s;

(B) w=T-1, and either s>=L_i or (s=L_i-1 and u>0), and R(n_i-u,e_i-u,T)>s.

Here p counts full selected edges, u singly selected edges, v selected isolated vertices. The algorithm tests O(sum_i (e_i+1)^2(l_i+1)) tuples per t.

Proof of path criterion. For any t-set F, put f_i=|F intersect block i| and p_i=number of block edges with both endpoints selected. Then

    F in B_t iff 2 f_i-p_i<=T for every i.

Necessity: along the path each block occurs in runs of one or two vertices, at least f_i-p_i runs, with at most t-f_i+1 runs separated by outside vertices. Sufficiency: if all f_i<=c, the selected complete multipartite subgraph has minimum degree >=floor(t/2); adjoining a universal vertex and applying Dirac gives a Hamiltonian path. Otherwise there is a unique dominant block. All outside vertices may be used as singleton separators. Merge sufficiently many complete selected edges in the dominant block to get at most t-f_i+1 runs, and at least t-f_i-1 runs if needed (indeed f_i>c implies f_i>=t-f_i+1, so choose exactly t-f_i+1 runs). Alternate them with the outside singletons. This constructs a path. For a block with n vertices and e available complete edges, the largest possible number of full selected edges for a given size a is min(e,floor(a/2)); attaining it is possible by selecting those pairs then filling any remainder. The inequality for a becomes a<=n, 2a-e<=T and ceil(3a/2)<=T. This proves R and all sizes from zero through R are feasible. Combining blocks proves nonemptiness.

Proof of exchange criterion. Suppose A,B are bases and x in A minus B has no replacement. For every candidate y in B minus A, the only inequality that can fail in (A-x)+y is that for y's block. Such a block already has at least c vertices in A-x (any set of <=c vertices is feasible). As |A-x|=t-1<2c, there is only one possible blocking block i, containing every vertex of B minus A. Write S=(A-x) intersect i. Then |B intersect i|>|S|: if x is in i, the difference follows from all additions in i and deletion of x; otherwise at least one removal outside i is x. Write the parameters p,u,v,s,w for S. Its weight is <=T; if <=T-2, every addition is legal, contradiction. At weight T, no new vertex can be added (even a partner has cost one), so x is outside i, s>=L_i and the larger feasible B intersect i implies (A). At weight T-1, the only legal additions are the u missing partners of singly selected edges. B intersect i avoids all of these: they are not in S, if one is x it is not in B, and otherwise its presence in B would give a legal replacement. Deleting these partners leaves n_i-u vertices and e_i-u complete edges. Consequently R of that reduced block exceeds s. Also s>=L_i unless x is in i and s=L_i-1, when its legal insertion forces u>0. This gives (B).

Conversely, construct S with the specified tuple. In (A), choose a larger feasible set U in the block. In (B) choose it in the block with missing partners removed. We may choose size s+1 by heredity. If s>=L_i, take A=S together with t-s outside vertices, and B=U together with t-s-1 of those same outside vertices. All outside subsets are legal since s>=c, so their total size is <=c. Choose the unique outside vertex x in A minus B; every replacement candidate is in the block, and illegal at S (in (B) none is a missing partner). If s=L_i-1 in (B), choose x a missing partner and A=S+x+all O_i outside vertices. Take B=U plus the same O_i outside vertices; x is not in B and again all candidates are illegal. All sizes are valid (R<=t-1 for t>=4, R<=t-1 also at t=3 by the floor bound). This constructs failure in every stated case. QED.

## Corollary 3 (two consecutive lengths suffice within the I_3-matroidal class)

For a graph with nonzero matroidal I_3, I_4 being matroidal or zero is equivalent to every nonzero I_t for t>=3 being matroidal. For the join-of-matchings class this happens iff no block satisfies any of

(i) e>=1, l>=2, O>=2;
(ii) e>=2, l>=1, O>=1;
(iii) e>=3, O>=1.

The P4 exception is automatically persistent (one 4-path).

Proof. Case (A) of Theorem 2 gives T=2s-p. The two inequalities from R>s imply e>=p+2 and s-2p=u+v>=3 (use 2T>=3s+3). Moreover O>=t-s=p+u+v-1>=2. Thus e>=2 and e+l>=3, giving (ii) or (iii). In case (B), T=2s-p+1. R(n-u,e-u,T)>s implies e>=p+u+1 and u+v>=1. Since t=3p+2(u+v)>=3, p=0 forces u+v>=2. Also O>=p+u+v, except that u>0 allows one less. If p=0 and u=0, we get (i); if u=1, (ii); if u>=2, (iii). If p>=1 and u>0 we get (iii); if p>=1 and u=0, then v>=1 and (ii). Hence a failure at any length forces one of the conditions. Conversely, at t=4 take (p,u,v)=(0,0,2),(0,1,1),(0,2,0), respectively, in case (B), with s=2,w=4. Each condition ensures R(n-u,e-u,5)>=3 and the outside constraint, so constructs two 4-paths violating exchange. QED.

## Exact diagnostic and boundaries

The replay sims/path_matroid_agent23.py (NetworkX graph atlas) independently computes all path supports by endpoint/subset dynamic programming and all basis exchanges. It tests all 1,253 atlas graphs through seven vertices; 169 have nonzero matroidal I_3. All 704 higher-length tests in the classified atlas family and 1,198 further join-length tests through nine vertices agree with the arithmetic criterion and persistence corollary. A separate atlas exploratory search finds no failure after two consecutive matroidal lengths, but no general theorem follows. These checks are diagnostic, not the proof. NetworkX 3.6.1.

The unrestricted fixed-length characterization for t>=4, and unrestricted persistence (including graphs whose first matroidal length exceeds three), remain open. The source's already-known failure of unrestricted one-step persistence is not claimed new. No original-problem verified count increment. Independent review and wider source-priority checks remain necessary.
