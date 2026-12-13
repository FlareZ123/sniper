# Exact exponential base for maximum-degree-four block-graph bearing-deck fibers

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic theorem and exact finite integer checks; independent review and external priority pending. The original Gorovoy–Zmiaikou Conjecture 1 is already resolved in the repository; this is a distinct quantitative companion, not another original count.

## Theorem

Let F_4(n) be the maximum size of a bearing-tree deck fiber among unrooted connected block graphs of order n and maximum degree at most four. Let F_4^*(n) denote the analogous maximum for vertex-marked graphs and marked bearing decks (each rooted bearing tree carries the same distinguished vertex mark). Then

    lim_(n→∞) F_4(n)^(1/n) = lim_(n→∞) F_4^*(n)^(1/n)
                           = 160^(1/14) = 1.43693506096....

In fact F_4(n), F_4^*(n) = O(160^(n/14)), and log F_4(n), log F_4^*(n) ≥ (n/14)log 160 - O(n/log n) at every sufficiently large order. The proof uses an exact local partition potential and an asymmetric amplification with 160 independent alternatives per 14 added vertices. This is separate from the sharp subcubic base 2^(1/3) (A77) and its sharp second-order deficit (A130).

## 1. Rooted inverse and local choices

A connected block graph has an incidence tree of its clique blocks and vertices, and it is geodetic. Fix a vertex root r. In its bearing tree T all vertices of a child block other than its parent vertex appear as siblings. Conversely, at every vertex of an outward rooted tree, partition its children into nonempty groups; turn the parent and each group into a clique. The resulting block graph has T as its bearing tree at r. Every rooted block realization is obtained this way. Two choices give the same rooted graph type exactly when they are related by a rooted-tree automorphism: the bearing tree is canonical from the rooted graph, and its sibling edges determine the partition.

Write d(v) for the number of children of v in T. A nonroot child u lying in a sibling group of size g has degree d(u)+g, independent of choices among its own children. The root has degree d(r). Thus the degree-four condition is local: every group g at every vertex must satisfy d(u)+g≤4 for all its children u, and the root has at most four children. For a tree with all outdegrees ≤3 let A(T) be the number of rooted degree-four block realizations; all have root degree ≤3, reserving one extra incident bridge.

For a child-degree multiset c=(c_1,...,c_d), d≤3, let p(c) bound the number of valid local partitions after identifying permutations of leaf children only. Nonleaf children are treated as distinguishable even if their rooted shapes coincide. Since every leaf has exactly one realization, the following inequality is valid:

    A(T) ≤ p(c) ∏_i A(T_i).

For d=0,1 take p=1. For d=2, p=1+1[max c≤2]. For d=3 with at most one leaf, p=1+binom(k,2)+1[max c≤1], where k=# children with c_i≤2. With two leaves and third degree a>0, p=2+1[a≤2]+1[a≤1]. With three leaves, p=3 (the partitions have size patterns 111,21,3). These formulas enumerate respectively the singleton partition, admissible pairs, and admissible triple. Ignoring symmetry among nonleaf subtrees only overcounts. In particular a binary cherry B_1 (root and two leaves) has A=2.

## 2. A sharp monomial upper potential

Put x=160^(1/14)>1 and define

    C_0=x^(-1), C_1=x^3/5, C_2=2x^(-3), C_3=x^4/5,
    C'_2=4x^(-5).

We claim, simultaneously for every rooted T of outdegree ≤3 and n vertices,

    A(T)≤C_d x^n (root degree d),
    A(T)≤C'_2 x^n if d=2 and T is not the binary cherry.

The leaf and cherry are exact. For unary roots, all four local inequalities C_a/x≤C_1 hold. For binary roots except the cherry, all nine local inequalities p(c) C_a C_b/x≤C'_2 hold; also C'_2≤C_2. For ternary roots all 19 child-degree multisets other than (0,2,2) satisfy p(c) C_a C_b C_c/x≤C_3. These are finite scalar comparisons: replace a comparison of positive monomials r x^e≤s x^f by (r/s)^14·160^(e-f)≤1. The accompanying exact rational generator verifies every comparison, and the Lean file checks the resulting integer inequalities by kernel reduction.

In the exceptional case (0,2,2), if at least one binary child is not the cherry, use its refined bound:

    4 C_0 C_2 C'_2/x = 32/x^10 = x^4/5 = C_3.

If both are cherries, they are identical shapes with two rooted types each. There are exactly 10 choices modulo their interchange: three multisets of cherry types when all three children are singleton groups, three when the two cherries form a pair, and four when one cherry pairs with the leaf and the other is singleton. A triple is disallowed by degree. Here n=8, and 10/x^8≤C_3. This finishes the induction. In particular the unmarked rooted realization maximum grows at most as a constant times x^n.

For ordinary full decks of connected degree-four block graphs of order n>5, choose a card rooted at a vertex of degree at most three. Such a vertex exists: a leaf block in the block-cut tree has a simplicial vertex, and K_5 cannot be a proper block under the degree cap. All graphs of the same deck have a root realizing this same tree T. Choosing one such root per unrooted type gives an injection into the rooted realizations of T. Thus F_4(n)≤max C_d x^n. For marked decks, take the card rooted at the distinguished vertex; it has at most four children, each subtree outdegree≤3. The root partitions give at most Bell(4)=15 possibilities, hence A(T)≤15(max(1,C_0,C_1,C_2,C_3))^4 x^(n-1). This proves the claimed marked upper as well.

## 3. Exact asymmetric amplification

Let B_j be the binary comb with j binary vertices: B_1 is the cherry and B_j for j>1 has children a leaf and B_(j-1). It has 2j+1 vertices and exactly 2^j rooted realizations. Each root has degree 2; its children can form a pair or two singleton groups, and for j>1 their shapes are distinct. At j=1 the two choices remain distinct.

Let S have a ternary root with children a leaf, B_1 and B_2. Its order is 10. The three child shapes are distinct, all children are pairable, and a triple is forbidden because the two binary children have outdegree two. Thus A(S)=4·1·2·4=32.

For a ternary-rooted tree U different from S, define W(U) to have a ternary root with children a leaf, a unary vertex above S, and a unary vertex above U. The three child shapes are distinct; every partition is allowed because their outdegrees are (0,1,1). Therefore

    |W(U)|=|U|+14,   A(W(U))=5·32·A(U)=160A(U).

Start U_0 with the ternary star (order 4, A=3), and set U_(t+1)=W(U_t). The sizes 4+14t are never 10, so each step is genuinely asymmetric. This gives exact common outward skeletons

    N_t=4+14t,   a_t=3·160^t.

Every realization reserves a bridge at its root because its root degree is exactly three. This sequence saturates the exponential upper potential without assuming that a finite symmetric branching construction can avoid its automorphism loss.

## 4. All-order transfer from a common skeleton to a full deck

Fix t (or allow t to grow slowly as below). Write m=floor(n/(N_t+1)) and express m as a sum of distinct powers of two 2^h, h in H; s=|H|≤1+log_2 m. Use a spine of s vertices and attach to each spine vertex one perfect binary tree with 2^h leaves, by an edge to its root. Replace the leaves of each such tree by rooted U_t modules (identify each leaf with a module root). The skeleton has N_t m+(m-s)+s=(N_t+1)m vertices. Attach a padding path with r=n-(N_t+1)m<N_t+1 vertices at the end of the spine. Mark the first spine vertex if a mark is required. Core degrees are at most three; each module root obtains just one extra bridge and has degree four. All graph types are connected degree-four block graphs.

There are a_t^m assignments of rooted module types to the distinguished positions. The whole ordinary or marked bearing deck is fixed by the histogram of module types within each perfect binary branch. Indeed, from any outside root every module is traversed from its attachment root, giving the fixed U_t outward skeleton. A card rooted within a module consists of its local bearing tree attached at the entry to the fixed outside skeleton. Perfect-tree symmetries fixing the spine and mark act transitively on its leaves, so the outside skeleton is the same at every position in that branch. There are at most (m+1)^(a_t s) histogram choices. Some histogram thus has at least a_t^m/(m+1)^(a_t s) assignments.

A fixed unrooted isomorphism class accounts for at most n^s·2^(m-s) assignments, up to a further harmless n factor. To see the bound, fix one representative assignment. For any isomorphism into it, specify the images of the s spine vertices and the ordered padding path's initial endpoint, using at most n^(s+1) choices. Conditional on these images, compare any two isomorphisms by composition: the resulting automorphism fixes the spine vertices and padding endpoint, preserves their attached branches, and preserves the perfect binary skeleton within each attached branch (vertices at distance at most h from its branch root). For h=0 the module is directly attached. The induced leaf permutation in a branch has at most 2^(2^h-1) choices; the product is 2^(m-s). Internal automorphisms do not change a rooted module type. The same bound holds for marked isomorphism. Consequently

    F_4(n), F_4^*(n) ≥ a_t^m/[n^(s+1)·2^m·(m+1)^(a_t s)].

For fixed t, let n→∞, then t→∞. The lower exponential rate is at least lim_t (a_t/2)^(1/(N_t+1))=x. For a quantitative all-order version take t=floor(log n/(2 log 160)); then a_t=O(sqrt n), N_t=Θ(log n), m=Θ(n/log n), s=O(log n), and the histogram and image-count losses are O(sqrt n(log n)^2)+O((log n)^2)=o(n/log n). The constant per-module cost and padding contribute O(n/log n). Since log a_t=N_t log x+O(1), the asserted deficit follows. No converse to the histogram sufficiency is used.

## 5. Certificates and scope

The standard-library Python certificate enumerates the local partition orbits, checks 36 exact rational monomial inequalities, compares the closed realization-count recurrence against literal recursive canonical clique-group sets for all 372 rooted shapes through order 9 with outdegree≤3, and tests 20 exact amplification steps. The Lean certificate checks the 36 integer comparisons; it does not formalize the graph inverse, counting, or asymptotic transfer. The base is therefore an exact analytic result, not a numerical guess. The sharp degree-four second-order deficit and general degree ≥5 bases remain open in this manuscript.

Dependencies: elementary clique-block incidence-tree decomposition; the common-outward-skeleton-to-full-deck idea in A41, [entropy-transfer-agent41.md](entropy-transfer-agent41.md), and A77, [subcubic-entropy-agent77.md](subcubic-entropy-agent77.md), adapted here to preserve degree four. No external-priority clearance is claimed.
