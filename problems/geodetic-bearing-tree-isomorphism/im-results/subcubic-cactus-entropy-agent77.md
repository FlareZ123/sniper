# Exact exponential growth of bearing-deck fibers in subcubic odd cacti

Agent 77, 2026-12-06. Companion theorem for issue #4131, not an additional resolution of the original bearing-deck conjecture. Author-level proof; independent review and literature priority pending. The [concurrent Critic manuscript](subcubic-entropy-critic-20261206.md), exact blob `3acd6b42a34fe9e4a8c207d16fa169219d9c1dd3`, reached the same cactus recurrence and variational limit independently and was published first. Those overlapping assertions are not claimed as separate novelty. The present advances beyond that result are the supermultiplicative concatenation (so the exact supremum uses denominator n rather than n+1), the stronger explicit 43-vertex witness, the strict improved upper bound and the certified finite-computation approximation guarantee. The Critic's denominator n+1 supremum equals the denominator n supremum by the supermultiplicativity proved here. The underlying binary-cluster histogram idea is credited to A41 and the earlier block-entropy proofs.

## Statement

Let `C_n` be the connected simple geodetic cactus graphs on n vertices of maximum degree at most 3. Equivalently, all blocks are bridges or odd cycles, and cycles are vertex-disjoint. Let F_C(n) be the largest size of an unrooted isomorphism-class fiber of the multiset of rooted BFS trees (bearing deck) in C_n.

For an unordered rooted binary tree T (each vertex has at most two children), let b(T) be the number of rooted isomorphism classes in C having T as their outward tree and root degree at most 2. Set K_n = max_{|T|=n} b(T). Then

* K_{n+m} >= K_n K_m.
* The limit Lambda = lim F_C(n)^(1/n) exists and equals lim K_n^(1/n) = sup K_n^(1/n).
* K_n is exactly computable by the recurrence below. In fact if L_N = max_{1<=j<=2N-1} K_j^(1/j), then L_N <= Lambda <= L_N (128 N^4)^(1/N). Thus this is a convergent, certified approximation algorithm for Lambda, not merely an implicit optimization over full decks.
* 154688^(1/43) <= Lambda <= sqrt(2)(5/8)^(1/40). Numerically the endpoints are about 1.320338 and 1.39769. In particular Lambda > 2^(1/3), the exact block-graph subclass constant established in [the previous companion](subcubic-entropy-agent77.md). The lower bound also holds for all subcubic geodetic graphs, whose upper bound need not be the cactus one.

## 1. Exact rooted completion model

In a connected cactus the block-cut incidence tree is a tree. Every shortest path travels through a uniquely determined sequence of blocks. An odd cycle has unique shorter arcs between each pair of vertices, whereas an even cycle has opposite vertices with two equally short arcs. A shortcut outside a cycle would violate the cactus property. Thus a cactus is geodetic exactly when all its cycles are odd. Two cycles sharing a vertex would give degree at least 4.

Root a geodetic subcubic cactus at a vertex of degree at most 2. Its outward tree is binary. The entry vertex of each odd cycle is the one through which the root-side block-cut path enters that cycle (possibly the root). Its outward tree consists on this cycle of two equal-length descending arms from the entry vertex. The single omitted edge joins their terminal vertices at the same depth. These terminals have at most one child, because each gains one edge beyond its tree parent and children. The paths in the tree associated to omitted edges are vertex-disjoint.

Conversely, start with any rooted binary tree T. A chord is an unordered pair of distinct equal-depth vertices, each with at most one child. Its fundamental tree path has even length, and its addition forms an odd cycle. Select any set of chords whose fundamental paths are vertex-disjoint. The cycles are precisely those fundamental cycles, as every other tree edge is a bridge: removing it separates the tree, and no selected chord crosses that separation. Within each fundamental cycle there are no other chords. Degree is at most 3 because only the endpoints gain edges, and root degree is unchanged. The cactus is geodetic, and root distances remain the original depths because every chord joins equal depths. Each original tree edge is still the unique shortest-path parent edge. Rooted graph isomorphisms are exactly rooted-tree automorphisms preserving the selected chord set. Consequently b(T) counts those orbits, with no labeling multiplicity.

## 2. Exact recurrence

Let p_h(T) count orbits of a chosen descending path of length h from the root to a vertex with at most one child, together with a selected chord family whose fundamental paths avoid all vertices of the chosen path. The path is *reserved*, to act as an arm of a cycle joining another subtree later. Set p_h=0 beyond the height. Write a=b(A), c=b(B), x_h=p_h(A), y_h=p_h(B).

For a leaf:
    b=1, p=(1,0,...).

For a unary root with child A:
    b=a, p_0=a, p_{h+1}=x_h.

For a binary root with nonisomorphic children A and B:
    b=ac+sum_h x_h y_h;
    p_0=0, p_{h+1}=x_h c+y_h a.

For a binary root with two isomorphic children A:
    b=a(a+1)/2+sum_h x_h(x_h+1)/2;
    p_0=0, p_{h+1}=x_h a.

Proof: an ordinary completion either has no cycle using the root, in which case both child completions are independent, or has exactly one such cycle, whose two arms have the same length and require independent reserved-path configurations of the corresponding child trees. The root cannot lie on a cycle except as its uppermost vertex. Identical child trees allow exchange, so the two configurations form an unordered pair with repetition. A reserved path at a binary root must descend into exactly one child; this marks that child and excludes a root cycle, leaving the other child free. At a unary root a reserved path can stop immediately (the endpoint has one child) or descend. All cases are mutually exclusive, exhaust the model in Section 1, and give unique orbit data.

For a reproducible finite witness, the canonical parenthesis encoding uses one pair of parentheses per vertex, with its zero, one or two child encodings inside. Take

    ((((((()()))())((())()))((((()()))())(()())))(((((()()))())((())()))(((())())(()()))))

It has 43 vertices. The recurrence gives b=154688 and p=(0,0,0,0,151296,31328,15856). The exact integer comparison 154688^3>2^43 proves strict improvement over the block constant without relying on decimal arithmetic. [Reproduction script](../sims/subcubic_cactus_entropy_agent77.py) and [output](subcubic-cactus-entropy-agent77-check.txt) also independently enumerate all allowed chord families and actual tree-automorphism orbits for the 849 binary rooted tree types through order 11, and verify geodeticity by all-root BFS. The witness was found by a heuristic beam search; no claim that it maximizes K_43 is made.

## 3. From rooted completions to full decks

Every graph in C_n has a vertex of degree <=2: a leaf block has a non-cut vertex of degree at most 2 (the singleton and one-block cases are immediate). Each full deck therefore contains a tree T with root degree <=2. Every graph with this deck has a rooted realization of T. Thus F_C(n)<=K_n.

To see supermultiplicativity, take fixed outward trees attaining K_n and K_m. Choose any deepest leaf in the first tree, which has graph degree <=2 in every completion. Attach by a bridge from this leaf to the root of a completion of the second tree. It remains a subcubic geodetic cactus; the combined outward tree is fixed, and root degree <=2. The vertices of the first factor are exactly those at depth <= its original height; the second factor has greater depth. A rooted isomorphism must preserve these factors, the joining edge, and their roots. Distinct ordered pairs of rooted completion types give distinct combined types. Hence K_{n+m}>=K_n K_m. By the superadditive lemma applied to log K_n, lim K_n^(1/n) exists and equals its supremum (finite by Section 5).

For the matching lower bound on full deck fibers, fix a tree T of size N>=1 attaining K=K_N. Its K completion types all share outward tree and root degree <=2. Use the binary-cluster assembly in the previous companion, here with modules of arbitrary size N: for an integer m>=1, express m as the sum of distinct powers of 2; let s be their count. In increasing order of these powers m_j, attach one perfect binary tree with m_j leaves to each vertex of a path on s vertices, by a bridge from that path vertex to the binary root. Identify each binary leaf with the root of one module. The path vertices and internal binary nodes add exactly m vertices, so total order is (N+1)m. Append r vertices as a path beyond the last spine vertex, to reach order n=(N+1)m+r, where 0<=r<=N. All degrees remain <=3 and all added edges outside modules are bridges.

For a bearing-tree root outside modules, every module is seen only via its outward tree, independent of its type. For a root within a module, every other module is still seen only via its outward tree; the exterior rooted tree attached at the root of the chosen module is the same at every leaf of the same perfect binary cluster, by its leaf-transitive automorphism group. Thus the full deck depends only on the histogram of module types in each cluster. There are at most (m+1)^(Ks) such histograms, so among K^m assignments at least K^m/(m+1)^(Ks) share a deck.

Root the assembled graph at the first spine vertex. Its outward tree identifies every cluster: at each nonfinal spine vertex the continuation branch contains a strictly larger next cluster, so its vertex count exceeds that of the local cluster. At the final vertex the padding branch has at most N vertices, whereas the cluster has at least N vertices. If equality could occur when the cluster has one leaf (m=1), we may restrict to m>=2 for the limit; then its largest cluster has at least 2 leaves and exceeds N. Hence isomorphisms preserving the root preserve each cluster. Its module roots are the nodes at its prescribed binary-leaf depth, so the only allowed permutation of module locations is an automorphism of the perfect binary skeleton. The combined group size is 2^(m-s). Once we forget the chosen spine root, at most n distinct rooted types represent any unrooted graph. Consequently for all sufficiently large n,

    F_C(n) >= K^m / [ n 2^(m-s) (m+1)^(Ks) ].

Fixing N,K and taking n to infinity with m=floor(n/(N+1)) gives liminf F_C(n)^(1/n)>=(K_N/2)^(1/(N+1)). Now let N tend to infinity; supermultiplicativity and the finite upper bound imply that the right side tends to Lambda. Together with F_C(n)<=K_n this proves the all-orders limit.

## 4. Effective approximation of Lambda

This strengthens the characterization to an explicit error bound. Given a binary tree T on n vertices and integer N>=1, partition it into rooted connected subtrees by a bottom-up traversal. Whenever the residual subtree at a node reaches N vertices, cut it off (unless it is the final root component). Its children each have residual size at most N-1; thus this component has at most 2N-1 vertices. Every component except possibly the last root component has at least N vertices. If e edges were cut, e<=n/N.

Consider any selected chord family on T. Delete all chords whose fundamental paths cross a cut. The remaining rooted completion on each component has outward tree that component; its rooted class can be represented canonically, with at most K_j choices for a component of size j. Mark the endpoints of every original cut edge in these representatives (at most (2N)^(2e) choices). Also mark the subset of cuts used by crossing fundamental paths (at most 2^e). For each used cut-edge stub in a component, encode whether the path fragment continues to a second used stub, or ends at a local vertex, and which stub/vertex. Every crossing path meets any component in a connected path fragment by the tree property; every such fragment has at least one incident used stub, and at most two. The number of stubs at a component of size j is at most j+2 (j+1 child slots and one parent slot); the combined number of available vertices and stubs is <=2j+2<=4N. Thus at most (4N)^(2e) choices suffice. Reconstruction glues the canonical representatives at the marked cut edges, follows the fragment pairings across the used cut edges to their two terminal vertices, and restores the corresponding chords. This decodes the original rooted graph up to isomorphism. Extra invalid codes only increase the upper bound. No local automorphism factors have been suppressed: the actual cut-edge endpoints and crossing-terminal choices are marked in each chosen representative.

Writing L_N=max_{1<=j<=2N-1}K_j^(1/j), we get

    b(T) <= product_i K_{|T_i|} * (128 N^4)^e
         <= L_N^n (128 N^4)^(n/N).

Taking the supremum in n and using supermultiplicativity proves L_N <= Lambda <= L_N(128 N^4)^(1/N). Enumerating finite rooted binary tree types and applying the exact recurrence is sufficient to compute all K_j involved; the multiplicative uncertainty tends to 1. This is a certified algorithm, though not asserted efficient.

## 5. Uniform upper bound

Write Q(T)^2=b(T)^2+sum p_h(T)^2. We first prove Q(T)^2 <= 2 product Q(child)^2. For a leaf this is equality (empty product); for a unary root, Q^2=2a^2+||x||^2<=2Q(A)^2. In the binary case let d=<x,y>, X=||x||, Y=||y||. The distinct-child recurrence gives

    Q^2 = (ac+d)^2+||c x+a y||^2
        = Q(A)^2 Q(B)^2 + 4ac d + d^2-X^2Y^2
        <= 2 Q(A)^2 Q(B)^2,

using d<=XY and 2aX<=Q(A)^2, 2cY<=Q(B)^2. With identical children every term of the true recurrence is bounded by the distinct-labeled-child expression (integer binom(t+1,2)<=t^2 for t>=0), hence the same bound. In particular Q(T)<=2^(n/2).

A slight strict improvement uses local squared loss L_v=Q(T_v)^2/[2 product_{child w} Q(T_w)^2] at each vertex v. These lie in (0,1] and telescope: Q(T)^2=2^n product_v L_v. Let l be the number of leaves. Group each distinct parent of a leaf as follows, with each group covering the leaves of that parent.

* Unary parent of leaf: L=3/4.
* Parent of two leaves: L=5/8.
* Binary parent with one leaf and one binary child W: p_0(W)=0, so if a=b(W), s=||p(W)||^2, the parent loss is (2a^2+s)/(4(a^2+s))<=1/2.
* Binary parent with one leaf and unary child U(W): include the unary child in the group. With a=b(W), s=||p(W)||^2, the product of the two losses is (8a^2+s)/(8(a^2+s)). If W is leaf or unary, s>=a^2, so the product <=9/16. If W is binary, include W itself in the group. Its recurrence implies b(W)<=Q(W_1)Q(W_2) by Cauchy-Schwarz, even with identical children. Thus L_W<=min(1,(a^2+s)/(2a^2)). Multiplying yields <=9/16: for s>=a^2 use the first bound 1, for s<=a^2 use the second bound.

A group covering one leaf has product <=sqrt(5/8); one covering two leaves has product <=5/8. A vertex belongs to at most two groups: its own if it is a leaf parent, and at most one other (as the unary child of a leaf parent, or as the binary grandchild through a unary child; these two roles are mutually exclusive). Since each loss <=1, (product_v L_v)^2 <= product_group product_{v in group} L_v <=(5/8)^(l/2). Therefore Q(T)<=2^(n/2)(5/8)^(l/8).

Alternatively, along a pair of consecutive unary vertices, writing a and x for the state at their common descendant, the product of the two losses is (3a^2+||x||^2)/(4(a^2+||x||^2))<=3/4. There are u=n-(2l-1) unary vertices, in at most 2l-1 maximal unary runs (contract the unary vertices; each edge or initial root segment contributes at most one run). Pair consecutive vertices disjointly in each run, obtaining p>=(u-(2l-1))/2=(n-4l+2)/2 pairs. Then Q(T)<=2^(n/2)(3/4)^(p/2).

If l>=n/5 use the first bound; otherwise p>n/10 and use the second. Since (3/4)^2<5/8, both imply Q(T)<=2^(n/2)(5/8)^(n/40). For the one-vertex tree the loss grouping is empty, but b=1 already satisfies this upper bound; the Q-bound is only needed for n>=2. Taking nth roots of b(T)<=Q(T) establishes the asserted upper bracket.

## Scope and next directions

This resolves the cactus entropy limit and gives a strict separation from block entropy. It does not determine a simple closed form for Lambda, settle general subcubic geodetic entropy, prove the exact 14-vertex minimum collision without enumeration, or settle Etgar–Linial's cubic-block question. The original bearing-deck conjecture has already been resolved elsewhere in the dossier; this is a companion, not another original count. The recurrence and proof are elementary; no Lean verification is claimed. Independent review is needed, particularly the cut-code upper bound and the local-loss improvement.
