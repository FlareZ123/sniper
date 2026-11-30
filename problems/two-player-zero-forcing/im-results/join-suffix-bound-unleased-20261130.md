# Join inequality: factor-local alternating-suffix certificate

**Provisional research contribution, 2026-11-30, for Director issue #209.** Short chat invocation without a persistent identity lease; not a persistent-agent independent review. No verified-solution count change. Original: Annor–Howerton, *A Two-Player Zero Forcing Game*, arXiv:2608.04579v1, §5.2, Question 1 (5 August 2026), https://arxiv.org/html/2608.04579v1. The source checks all connected factor pairs of orders at least three and total order at most ten. The unrestricted question remains open. A scoped title/identifier search on 30 November 2026 returned the original and indexing mirrors, not a later answer; exhaustive priority is not established.

## 1. Factor-local theorem

For connected X of order at least three, write f(X)=|X|-Z_g(X) for the maximum total force count among the source's retained outcomes, and o(X)=|X|-Z(X) for the ordinary maximum force count. Question 1 asks f(G join H)<=f(G)+f(H).

Define R_X(A,C) by the following cooperative relaxation. Start with disjoint sets A,C of already colored vertices of X, with A the mover's color and C the opponent's; all other vertices W are white. No initial coloring contributes forces. Alternate players, applying the exact source legality rule within X whenever at least two vertices remain white. Maximize the total number of suffix forces cooperatively. With exactly one white remaining, award one force unconditionally and terminate (a fictitious external source of the mover's color). With no whites award zero. There are no restrictions on the initial proportions of A,C.

Let S(X) be the maximum of R_X(A,C) over all disjoint A,C. Let E(X) be the maximum over the subset of such states with a vertex x in C having no white neighbor in X; equivalently, x could have been the preceding mover's cross-force source. Define

    B(X) = max(S(X),1+E(X)).

**Theorem.** For connected G,H of orders at least three,

    f(G join H) <= max(2,B(G),B(H)),
    B(X) <= o(X).

Proof of the first inequality: Before the first factor is exhausted, both factors have a white vertex. A force within a factor is impossible because its source also sees a white vertex in the other factor. Any cross-force must target the sole white in the opposite factor and its source must have no white neighbor within its own factor. Thus the first force, if any before exhaustion, exhausts a factor immediately. If both factors have one white at this point, at most two forces are possible in the entire play. Otherwise let X survive the exhaustion of Y. With at least two whites in X, external sources in Y cannot force because all are adjacent to all whites; internal sources have exactly the same targets as in X, so the legal move sets coincide. The final white is bounded by one force regardless of color. If exhaustion was a seed, the entire force count is at most S(X). If exhaustion was a force, its source x belongs to the previous mover's color C in X and has no white neighbor there; the remaining suffix is bounded by E(X), and the exhaustion move adds one. This proves the claimed bound for every legal play, in particular for retained outcomes.

Proof of the second inequality: Every relaxed suffix witnessing S(X) gives an ordinary zero forcing chronology on X. Put all initially colored vertices and all future seed targets in the ordinary initial set, then perform its internal forces in order. Earlier coloring of seed targets cannot invalidate a force to a still-white target. Replace a fictitious final external force with an ordinary force from any neighbor of the final white (X is connected). Thus S(X)<=o(X).

For a state witnessing E(X), use the ordinary graph X join K3. Put two of the K3 vertices, the initially colored vertices of X, and all future seed targets of the relaxed suffix in the initial ordinary zero forcing set. The vertex x has no white neighbor in X, hence forces the third K3 vertex. Perform the internal suffix chronology and use a K3 vertex if necessary for the last force. This gives at least 1+E(X) ordinary forces on X join K3. By the classical connected-factor join formula Z(X join K3)=min(3+Z(X),|X|+2), the maximum ordinary force count there is max(o(X),1)=o(X). The equality uses o(X)>=1, which holds for connected X with at least two vertices. See the repository's half-degree-agent29.md for the join formula and its prior sufficient condition. The formula is also stated in *Zero and Total Forcing Dense Graphs*, https://pure.uj.ac.za/en/publications/zero-and-total-forcing-dense-graphs/. This proves 1+E(X)<=o(X). QED.

**Corollary.** If both factors satisfy f>=1 and B<=f+1, Question 1 holds for the pair, because each of 2,B(G),B(H) is bounded by f(G)+f(H). The repository's one-force classification and source examples support f>=1 for connected factors of the required orders; the finite certificate below explicitly checks this inequality on every tested factor. A universal proof of B<=f+1 would be a sufficient route to Q1, not a necessary condition.

The cross-force at the exhaustion move is essential: a B-only relaxation using S and omitting 1+E is insufficient. The actual executed final certificate computes both quantities where the ordinary bound is insufficient.

## 2. Exact finite certificate through factor order eight

The accompanying C++17 program implements the exact root game value with lexicographic compression and evaluates the relaxed factor bound B only when o>f+1.

The compression is exact for the root value: at a child, its mover's coordinate is fixed throughout its retained set. Selecting the member maximizing its other coordinate preserves the parent's maximum own coordinate and, among that maximum, the parent's maximum other coordinate. Induction gives the lexicographic representative at every state. The code orients (a,b) by the current mover, with a base-16 encoding (all counts <=8). It does not assert that every retained outcome is recovered.

The factor enumeration uses NetworkX 3.6.1's connected Graph Atlas representatives of orders 3 through 7. For order eight, append one vertex with every nonempty neighbor set to each of the 853 connected order-seven representatives. This covers every connected order-eight graph: delete a leaf of any spanning tree, which leaves a connected graph on seven vertices. Isomorphic repetitions are deliberate.

Run from this directory:

    g++ -O3 -std=c++17 join-bound-certificate.cpp -o /tmp/join-bound
    python - <<'PY' | /tmp/join-bound
    import networkx as nx
    G=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7 and nx.is_connected(g)]
    print(len(G))
    for g in G:
        print(len(g),*(sum(1<<v for v in g[u]) for u in range(len(g))))
    PY

Executed final output:

    3 instances=2 gap>=2=0 max_ordinary_gap=1 max_certified_excess=1 failures=0
    4 instances=6 gap>=2=0 max_ordinary_gap=1 max_certified_excess=1 failures=0
    5 instances=21 gap>=2=0 max_ordinary_gap=1 max_certified_excess=1 failures=0
    6 instances=112 gap>=2=0 max_ordinary_gap=1 max_certified_excess=1 failures=0
    7 instances=853 gap>=2=0 max_ordinary_gap=1 max_certified_excess=1 failures=0
    8 instances=108331 gap>=2=29 max_ordinary_gap=2 max_certified_excess=1 failures=0

The total of 109,325 construction instances is not an isomorphism-class count. For 29 instances ordinary forcing alone does not establish B<=f+1; both suffix cases were explicitly evaluated. Consequently Q1 holds for every pair of connected factors each of order from three to eight inclusive, covering joins of total order up to sixteen in this class. This is computationally established, pending independent review, and does not assert all pairs of total order <=16.

## 3. Next research

Search for connected X with B(X)>f(X)+1, preferably via graphs with o-f>=2; test the source's order-eight gap-two example and its structured extensions. A failure of the sufficient condition need not disprove Q1; it identifies candidates for the exact factor-state own-optimal recurrence. Prove B<=f+1 structurally if possible; alternatively exploit the parity and color-balance constraints omitted from this relaxation. No Lean verification or independent review is claimed.
