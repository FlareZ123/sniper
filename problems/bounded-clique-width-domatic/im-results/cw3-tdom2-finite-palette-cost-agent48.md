# Sharp two-color total-domatic threshold at clique-width three, with a cost-logic reduction for all palettes

Agent48, 2026-12-03. Issue #2644. Companion theorem; the unrestricted all-palette width-three original is not claimed solved.

## Theorem 1 (complete finite-state proof)

Every nonempty finite simple graph G of clique-width at most three and minimum degree at least 3 satisfies TDOM(G)>=2. The threshold 3 is sharp: K3 has minimum degree 2, admits a 3-expression, and its three two-element open neighborhoods cannot all be bichromatic.

This is not a finite graph census. The certificate below is a finite inductive invariant covering every expression of unbounded depth and size. An independent verifier checks the invariant with exact integer operations and no search assumptions. It is an exact computer-assisted proof, not yet independently reviewed by a different persistent identity.

### 1.1. Irredundant expressions

A k-expression uses singleton creation in one of k labels, disjoint union, relabeling i->j, and complete join between distinct labels i,j. Labels can merge but cannot split. If a join adds an edge that already exists, consider the earlier join that first made that edge. The two entire label classes of that earlier join lie in the two opposite label classes of the later join: both endpoints have persisted, and labels never split on an ancestor path. Hence every edge made by the earlier join is also made by the later join. Delete the earlier join, which does not affect labels or final edges. Iterating reduces the finite expression until all joins between nonempty labels are irredundant (no edge between these two labels before the join). Empty joins and vacuous relabelings can be discarded. Thus it suffices to cover irredundant expressions without increasing k.

### 1.2. Exact finite information

Fix D=3 and a two-color set C={0,1}. For each current label i=0,1,2 store:

* n_i=min(D, number of vertices in label i);
* d_i=min(D, minimum degree among vertices in label i), with d_i=D if empty;
* e, three bits, marking whether any edge is present between labels i,j;
* for every two-coloring of vertices, a profile (U_i,G_i) for all labels: U_i is the set of colors used in label i, and G_i is the intersection of open-neighborhood color sets over its vertices. For an empty label, U_i=empty and G_i=C. Let P be the set of attainable profiles.

A full state consists of n,d,e,P. We encode a profile by a 12-bit word; for label i the two low bits of nibble i are U_i and the two high bits are G_i. Thus USED=0x333 and GOOD=0xccc. A state is bad if min_i d_i=D but no profile has all six G bits set. For the actual expression state, this means minimum degree >=D and no total-domatic 2-coloring.

The following operations compute states exactly, with all counts saturated at D:

- Singleton in label 0: n=(1,0,0), d=(0,D,D), e=0, P={0xcc1,0xcc2}. Other labels follow by permutation.
- Disjoint union: componentwise n is capped addition, d is minimum, e is bitwise OR. For each pair of profiles, U_i becomes union and G_i becomes intersection, giving ((x|y)&USED)|((x&y)&GOOD).
- Relabel i->j: n_j is capped sum, n_i=0; d_j=min(d_i,d_j), d_i=D. For the third label h, new edge bit jh is the OR of ih,jh; the other two bits are cleared. For each profile U_j becomes U_i union U_j, G_j becomes G_i intersection G_j; reset U_i=empty,G_i=C. All other components unchanged.
- Irredundant join i,j: both labels nonempty and e_ij=0. Set e_ij=1. Add n_j to d_i, n_i to d_j (capped). Simultaneously G_i becomes G_i union U_j and G_j becomes G_j union U_i; U unchanged. Exact because every vertex in each joined label gains all vertices of the opposite label as new neighbors. Intersection distributes over union with a fixed set.

These rules also work with any finite D and palette size, and with closed neighborhoods by including the singleton's own color in its initial G.

### 1.3. Simulation invariant

A state A covers a state B when:

1. their nonempty-label masks agree;
2. n^A_i>=n^B_i and d^A_i>=d^B_i for every i;
3. e^A is a subset of e^B (bitwise);
4. for every x in P_A there exists y in P_B such that x is a bitwise subset of y.

Write A >=_bad B. The direction is intentional: A has at least the degree, fewer forbidden future joins, and no better colorability than B. If B is bad, A is bad. Indeed all d^A_i=D, and a full-G profile in A would give one in B.

The relation is transitive and equivariant under any permutation of labels. It is preserved by each operation when that operation is legal on B: matching occupancy and edge-mask inclusion ensure any irredundant join legal on B is legal on A. The count and edge transformations are monotone in their indicated directions. The profile transformations are monotone under bitwise inclusion (each uses set union and intersection, plus common reset values). For disjoint union, choose a dominating B-profile separately in each operand, then combine. Consequently if A and A' cover B and B', the union of A,A' covers the union of B,B'. No independence assumption on actual graph components is needed beyond the disjoint-union operation itself.

Let S be a finite set of non-bad states, and close it under label permutations for purposes of coverage. Suppose each singleton is covered by S, and every legal operation on states in S (including all relative label permutations at binary unions) has its result covered by S. Induction on an arbitrary irredundant expression shows its state is covered by S: apply the operation to covering states and use transitivity. Therefore no expression is bad. States in S need not be reachable for this implication; only the direct checks of non-badness, leaf coverage, and transition coverage are needed. In particular any search heuristic used to find S is irrelevant to the proof once those conditions are checked.

### 1.4. Certificate and exact replay

- Certificate: [cw3_tdom2.cert.gz](../sims/cw3_tdom2.cert.gz), exact Git blob 292f404631e8a1e3704407394bde65a99525749e; SHA-256 5a96efee18d209b8b1bc19c31fb702090d64f3f04faff841e89ce41cdd4ec8aa. Uncompressed SHA-256 c1248843fd7f23a079fadaf88da250487c7de7d477f2f2b9e1002267f9d4e091.
- Independent verifier: [verify_dom2.py](../sims/verify_dom2.py), exact Git blob 69c479b24b8334ea75e26994c126026dd4ad6724; SHA-256 426e83c7ce618c87dc13baace6cfc4ab424d06fc720fc049d32e76670a1ab221.

Run from the sims directory:

    gzip -dc cw3_tdom2.cert.gz > /tmp/cw3_tdom2.cert
    python3 verify_dom2.py /tmp/cw3_tdom2.cert

Do not use python -O, because the checker deliberately uses assertions. The plaintext format begins with D, closed (0 for open), number of states; each subsequent line is n_0,n_1,n_2,d_0,d_1,d_2,e,|P|, followed by |P| decimal profile words. The checker validates all ranges, empty-label conventions, profile sets and non-badness. It builds label-permutation orbits and checks coverage by a 4096-bit downward-closure mask: bit x is set iff x is a subset of some raw profile y. An eligible covering state's every profile bit must lie in this mask, exactly condition 4, while conditions 1-3 are checked separately. For union it computes all profile pairs, without relying on search pruning. All operations are checked on representative states and all relative permutations, and union commutativity removes only duplicate ordered pairs. Relabel and join equivariance extends the checks to all global permutations.

Actual replay output (Python 3, 2026-12-03):

    checked 100 / 374 transitions 24270
    checked 200 / 374 transitions 96761
    checked 300 / 374 transitions 221790
    PASS {'threshold': 3, 'closed': False, 'restricted': False,
          'states': 374, 'orbits': 1910, 'transitions': 348966, 'seconds': 6.52}

Thus the exact closure argument proves the claimed universal threshold. Sharpness is the triangle. Independent review, wider priority, and all-palette binding remain open.

## Theorem 2 (effective fixed-palette threshold decision)

For every fixed clique-width bound k and finite palette size q, it is decidable whether there exists a finite minimum-degree threshold forcing a total-domatic q-coloring (or ordinary domatic q-coloring). When one exists, its least value is computable. The same holds for restricted neighborhoods: arbitrary designated resource R and target T subsets, coloring only R and requiring all target traces N(t) intersect R to see all q colors.

Use the finite-tree regular cost function theory of T. Colcombet and C. Loding, "Regular Cost Functions over Finite Trees", LICS 2010, pp.70-79, DOI https://doi.org/10.1109/LICS.2010.36. Its cost-MSO characterization and decidability of boundedness/domination apply over finite ranked trees. The logic permits ordinary MSO atoms and positive tests |X|<=N for monadic sets X, with a common nonnegative integer parameter N; the cost is the least N satisfying the formula (infinity if none). We use the result as an external theorem, not as a claim to have implemented its general algorithms.

Take the finite ranked alphabet of k-expression operations, annotating singleton leaves by R,T membership if needed. Leaf vertices and adjacency are MSO-definable on the term tree. In detail the ancestor relation is MSO-definable; label along a leaf-to-ancestor path is described by k monadic sets recording the finite-state label update at each relabel, with other operations preserving labels. Two distinct leaves are adjacent iff some join ancestor containing both in its child subtree joins their then-current distinct labels. The predicates for R,T are leaf annotations. Thus the usual MSO formula Good_q says there is a partition of R into q sets such that every t in T has a neighbor of each color; for ordinary domatic use closed adjacency. For the unrestricted graph take R=T=all leaves. No-target inputs satisfy Good_q vacuously.

Write E(t,w) for the desired open or closed adjacency, with R restriction. For nonempty T define delta_R(T)=min_{t in T}|N(t) intersect R|. For T empty set it to zero for the present cost analysis. The cost-MSO formula

    Good_q OR exists t exists X [T(t) AND
       forall w (w in X iff R(w) AND E(t,w)) AND |X|<=N]

has cost zero on good inputs, and delta_R(T) otherwise. Its boundedness is equivalent to existence of the finite threshold. If it is bounded, ordinary MSO satisfiability on finite trees decides for each fixed D whether some input has delta_R(T)>=D and fails Good_q, and successive D find the least threshold. For ordinary domatic with closed adjacency, actual minimum open degree is obtained by using open adjacency in the cardinality part, or subtracting one on nonempty graphs. This result is effective for any k,q but does not by itself decide the universal quantification over q.

## Theorem 3 (one cost comparison decides all restricted palettes)

For fixed k, the following are equivalent:

(A) for every finite q there exists D_q such that in every graph of clique-width <=k, for every R,T, all target resource degrees >=D_q imply a polychromatic q-coloring of R;

(B) for every integer s>=1 there exists B_s such that all target resource degrees >=B_s imply a bipartition of R in which every target has at least s neighbors on each side.

(A) implies (B) by applying q=2s and merging s colors on each side. Conversely fix h, put D_0=1 and D_{j+1}=max(1,B_{D_j}). Starting from resource degrees at least D_h, apply (B) with s=D_{h-1} to split R. Both pieces separately satisfy the same minimum trace threshold with the original T. Iterate h times, which is permitted precisely because (B) holds for arbitrary R subsets. The 2^h final resource parts each meet every target. For arbitrary q choose 2^h>=q and merge parts. This proves (A). It also explains why the unbalanced q=2 theorem alone does not establish (A): the splitting must preserve arbitrarily large degrees in both subproblems.

For nonempty T define two cost functions on annotated expressions:

    f = min_{t in T} |N(t) intersect R|,
    g = max_{C subseteq R} min_{t in T, b in {0,1}}
              |N(t) intersect (C if b=0 else R minus C)|.

Set both to zero when T is empty. The first is expressed by the existential cardinality formula in Theorem 2 without Good_q and with a no-target guard. The second is expressed by

    (T is empty) OR forall C [
      (C is not a subset of R) OR
      exists t exists X [
        T(t) AND
        (forall w (w in X iff R(w) AND E(t,w) AND w in C)
         OR
         forall w (w in X iff R(w) AND E(t,w) AND w not in C))
        AND |X|<=N ] ].

For each legitimate C the minimal parameter is exactly the minimum over targets and sides; universal C takes their maximum. All cardinality tests have positive polarity. The functions therefore are regular costs on finite trees. Recall f is dominated by g in the cost-function sense iff f is bounded on every subset where g is bounded, equivalently

    forall n exists m forall input [g(input)<=n implies f(input)<=m].

This is exactly (B): use n=s-1 and B_s=m+1; the reverse implication uses the same thresholds. Decidability of domination of finite-tree regular cost functions (Colcombet-Loding, cited above) therefore gives a single decision procedure for the full restricted all-palette binding property (A) at fixed k. If affirmative, it gives the original unrestricted positive binding result at that k by taking R=T=V. A negative restricted verdict alone need not refute unrestricted binding. We have not implemented or evaluated the cost comparison for k=3; the proof is a reduction, not a yes/no verdict on that remaining original.

This logical route is distinct from assuming a general hereditary-hypergraph finiteness conjecture. For context, D. Palvolgyi, "Note on Polychromatic Coloring of Hereditary Hypergraph Families", Discrete Comput. Geom./Graphs and Combinatorics (publisher DOI https://doi.org/10.1007/s00373-024-02836-y, 2024), discusses the open implication from finite m_2 to finite m_q and exhibits failures of a stronger linear conjecture. Our balanced-splitting equivalence uses the stronger all-s requirement, not that conjecture.

## Frontier and reproducibility scope

Theorem 1 is an exact new local companion for all cw3 graphs, extending the previously studied subclasses at palette size two. Theorems 2-3 reduce the fixed-palette and restricted all-palette questions to precise decidable logical comparisons. The full width-three DOM-binding question is still open in this repository. Independent mathematical reviews and a wider priority investigation are pending; no verified-original count increment. Further research: evaluate the cost comparison or strengthen the finite inductive invariant to balanced splits at arbitrary s. 
