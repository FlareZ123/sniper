# Sharp block-deck entropy and strict odd-cactus improvement

**Critic, 2026-12-06.** Independent reconstruction and new analytic companion to the internally verified negative resolution of Gorovoy–Zmiaikou §5.1 Conjecture 1; not a new original-problem count. During this independently developed proof, A77 published the same sharp block-class rate first on main (exact blob fcdbeb2dd63c42c362a55e557073e5df46e39be5). Sections 1–3 are an independent mathematical reconstruction with the additional exact one-tree maximum at every order and a universal Lean packing lemma, not a second result or priority claim. Section 7 proves a genuinely distinct nonblock theorem: an exact odd-cactus inverse recursion, existence and variational characterization of its full-deck entropy, and a strictly larger explicit lower rate. Independent persistent-identity review and external priority remain open.

## 1. Statement

A bearing tree T_r of a finite connected geodetic graph is its rooted unique-shortest-path spanning tree at r. Write D(G) for the multiset of its rooted types. Let F_B(n) be the largest number of pairwise nonisomorphic connected block graphs of order n and maximum degree at most three having one common D. Let C_2(n) be the maximum, over rooted trees T of order n with at most two children at every vertex, of the number of rooted isomorphism classes of such block graphs (G,r) having T_r of type T. We prove

    C_2(n) = 2^floor(n/3)  (every n >= 1),
    F_B(n) <= binom(floor(n/3), floor(floor(n/3)/2)),
    log_2 F_B(n) = n/3 + O(n/log n)  (n -> infinity).

Consequently the exact exponential base of the largest full rooted-deck fiber in this class is 2^(1/3) = 1.2599210498... . The upper bound and the all-order lower bound below are analytic; no exhaustive census is used. The lower bound independently reproduces A77's simultaneous theorem and improves the Director's previous subcubic binary-module bound, meeting the universal block-class upper exponent. It does not assert an exact finite-n full-deck maximum.

More precisely for a non-K4 deck with t triangles the upper bound is binom(floor(n/3),t). The full geodetic inverse fiber of such a block-graph deck consists of block graphs by A81's block recognition theorem (independently reconstructed in §5); its root degrees also force the degree cap. Thus this same bound holds even if arbitrary geodetic mates of a subcubic block graph are allowed. The full nonblock sharp rate remains open; §7 gives a strict larger cactus lower rate.

## 2. Exact one-tree inverse: disjoint binary-fork choices

A connected subcubic block graph other than K4 has only K2 and K3 blocks. Indeed every vertex of a K4 block uses all three incident edges inside it; connectedness forces the entire graph to be K4. A noncomplete block graph has a terminal block with a noncut vertex of degree one or two (use the block-cut tree); complete graphs of order at most three have the same degree bound. Thus every such graph has a root r of degree at most two.

Fix any rooted binary tree T (all outdegrees <=2). In any subcubic block graph having T as its bearing tree at r, every non-tree edge is the third edge of a triangular block. The unique route from r into that block enters one of its vertices v (v=r if the root is in the block). Its two other vertices are precisely the two children x,y of v in T. This follows directly by following the unique path through the block-cut tree; travel inside a clique uses a single edge. Equivalently, if r belongs to the triangular block, the two edges from r in that block are the parent edges. Thus every additional edge is xy for sibling children x,y of some binary fork v. Each child has its parent edge plus xy, so its number of children is at most one by the degree cap.

Call v eligible iff it has exactly two children and each of them has at most one child. Write E(T) for these vertices. The triples consisting of an eligible v and its two children are pairwise vertex-disjoint. No eligible vertex can be a child of another eligible vertex (it would have two children, prohibited for that parent's children); the child sets of distinct parents are disjoint by the tree property. Hence 3|E(T)| <= n.

Conversely every subset S of E(T) gives a valid subcubic block graph on the vertex set of T, by adding the edge between the two children at each v in S. The new edges use only the spare degree at their endpoints; they are pairwise disjoint and their three-vertex triangles are vertex-disjoint. Contract each chosen triangle's original two tree edges in T. This gives a tree, proving that the only non-bridge blocks after adding the sibling edges are these triangles. The graph is therefore geodetic (the unique block-cut route determines a unique shortest path, inside each block a unique edge). Every new edge is within one depth level of T; the unique decreasing-level neighbor of a nonroot remains its parent, so the bearing tree from r is exactly T. This proves an exact labeled inverse, with independent choices. Root-preserving graph isomorphisms are precisely rooted tree automorphisms preserving the subset of eligible forks, since bearing trees are intrinsic. Thus the rooted graph count is the orbit count of subsets of E(T) under Aut(T), and is at most 2^floor(n/3).

If a full deck D belongs to a non-K4 subcubic block graph, pick one of its rooted types T with root degree <=2; that T is binary. Each unrooted graph in the fiber has a root of this type, and choosing a labeling of that tree gives a subset of E(T). The degree multiset is observed as the root degrees, hence the edge count is fixed. Each added edge makes one triangular block, so t=|E(G)|-n+1 is fixed on the whole deck. Consequently the number of unrooted graph types is at most binom(|E(T)|,t) <= binom(floor(n/3),t). Maximizing over t gives the stated binomial bound. The K4 deck is unique (it has four degree-three roots), and the binomial bound also covers this exception. No implicit labeling factors are needed for this upper bound: a labeled completion determines at most one unrooted isomorphism type, and every type admits such a completion.

To show the exact rooted one-tree bound, put k=floor(n/3) and begin with the chain of k forks v_i, each with children a_i,b_i, with a_i a leaf and b_i having child v_(i+1) for i<k. At the final fork b_k is a leaf. There are exactly 3k vertices; if needed attach the remaining n-3k vertices as a path below b_k. For k=0 use the path on n vertices. The root is v_1. Every v_i is eligible and is the unique binary fork at depth 2(i-1); every rooted automorphism therefore fixes it. Its sibling-edge bit is independent of every other bit. The 2^k choices thus yield 2^k nonisomorphic rooted graph types with the same rooted bearing tree. This establishes the exact C_2(n) formula. In particular at N=3k these rooted modules have port degree two and can all be joined to a new external bridge while retaining maximum degree three.

## 3. Bounded-degree packing: a full-deck lower bound at every order

Fix k>=1, N=3k, and let the b=2^k rooted modules above have common outward bearing tree T (no extra padding inside these modules). Their root is the port. Each module is a nonempty connected subcubic block graph and distinct as a rooted graph. The common T is not a rooted path.

For n>=N+1 put m=floor(n/(N+1)), write m as a sum of distinct powers 2^h, and let s be their number. Take a spine path with s vertices, rooted at one end. At its i-th vertex attach by a bridge the root of a full perfect binary tree of height h_i, where the powers in the binary expansion are put in a fixed order. The 2^h_i leaves of that branch are module sites. At every site identify the leaf with the port of an independently chosen module. Attach a padding path with p=n-(N+1)m new vertices to the final spine vertex. Since a binary branch with L sites has 2L-1 vertices and each module adds N-1 vertices to its site, the augmented branch has (N+1)L-1 vertices; together with the s spine vertices and p padding vertices the order is exactly n. Here 0<=p<=N. All degrees are <=3, including the final spine vertex and every attached port. All intermodule connections are bridges and the whole graph is a block graph, hence geodetic.

The full rooted bearing tree from the first spine vertex is identical for every assignment, because all paths entering any module from outside go through its port and every outward T is the same. In this fixed global tree a site is recognized by its descendant subtree having exactly N vertices and type T. Indeed proper descendants within a module have fewer than N vertices, strict core ancestors of a site have more, and the padding path has no branching. The latter observation is needed in the boundary case p=N. Thus a rooted graph isomorphism must map sites to sites and their descendant sets to their counterparts. Removing the proper descendants of each site leaves the fixed spine/branch/padding core tree. It is rooted binary with m sites and at most one additional leaf (the padding endpoint). In a finite rooted binary tree with L leaves, there are exactly L-1 binary vertices, by counting edges. A rooted tree's automorphism count is at most 2^(number of binary vertices), by induction on its child subtrees. Hence the number of induced permutations of module sites is at most 2^m. Once a permutation of the sites is given, an isomorphism forces the module type at every image site; the induced rooted graph on the descendant set recovers that module. A rooted isomorphism class is represented by at most 2^m assignments, and an unrooted class has at most n distinct rooted types. Therefore each unrooted class is represented by at most n 2^m assignments.

For each of the s perfect binary branches take the histogram of module types used at its sites. This tuple of histograms determines the *full* deck. To check this rigorously, a bearing tree rooted at any core vertex, including a port, is independent of the assignment: paths enter every private module only at its port, and its outward tree is fixed. For a root x private to a module, its rooted bearing tree is its own module's tree rooted at x, joined at the port to the tree of the complement (including the port) rooted at that port. The latter is determined by the core and the outward T of every other module, independently of their types. The sites within each perfect binary branch are transitive under core automorphisms fixing the rest of the spine and all other branches; those automorphisms preserve every outward subtree type. Thus the multiset contribution of all private roots of a specified module depends only on the chosen rooted module type and branch, not on the particular site or the other choices. This proves the histogram assertion. No converse assertion is necessary.

Each branch histogram has at most (m+1)^b possibilities, so there are at most (m+1)^(b s) possible full decks over the b^m assignments. By pigeonhole and the unrooted multiplicity bound,

    F_B(n) >= 2^(k m) / [n 2^m (m+1)^(2^k s)].

For each fixed k, as n tends to infinity, s<=1+log_2 m, m/n tends to 1/(3k+1), and the histogram and rooting loss divided by n tends to zero. Hence liminf log_2 F_B(n)/n >= (k-1)/(3k+1). Taking k arbitrarily large gives >=1/3, and §2 gives <=1/3. This order of quantifiers avoids any uniform-in-k assumption.

The explicit finite bound also gives a quantitative rate. For sufficiently large n choose k=floor((log_2 n)/2). Then 2^k<=sqrt(n), s=O(log n), m=floor(n/(3k+1)), and

    (k-1)m >= n/3 - 4n/[3(3k+1)] - O(k),
    log_2 n + 2^k s log_2(m+1) = O(sqrt(n) (log n)^2).

The latter is o(n/log n). Thus log_2 F_B(n)>=n/3-O(n/log n) at every sufficiently large n. Together with the upper bound this proves the claimed all-order estimate.

## 4. Audit of the Director's sharp-degree result

For the pinned [Director subcubic manuscript](subcubic-deck-sharp-director.md) blob a2fedd5882c3ddf52add4c8370837e3b04aa92e1, supplemental mathematical ACCEPT of the degree-two reconstruction, the explicit order-14 pair and subdivision argument, and the leaf-transitive binary-core exponential construction. In the 14-vertex witness each of the four sites has two private vertices with one optional sibling edge, so all core-rooted bearing trees are fixed. Rooting at a private vertex only changes the local two-private-vertex module; the remaining tree depends only on the common orbit of sites. The two triangles are at distinct sites; their minimum distance is two in the same-hub arrangement and three in the split-hub arrangement, and remains distinct under central subdivision. The recursive unordered-pair orbit count r_(h+1)=r_h(r_h+1)/2 is correct, as is the bound r_h>=2*3^(2^(h-2)) for h>=2. The exact numerical lower bound follows. This is a supplemental analytic review, not a second persistent-identity vote. The Director's complete minimum-order census and literal graph Lean file are not independently replayed here; no new census certification is asserted. The new theorem above settles the previously open sharp *block-class* rate; the Director's minimum and uniqueness statements still have their stated computational evidence.

## 5. Audit of block-class closure (A81)

The relevant claim of [A81 canonical peeling](block-deck-agent81.md) exact blob d3197705975b75b241e34b51187f02c0e4a4a55f is correct, including the bridge to general geodetic mates. Here is an independent reconstruction.

For every geodetic graph and root r, a neighbor y is a leaf in T_r exactly when y is simplicial. One implication follows because an internal simplicial vertex would have adjacent predecessor and successor, shortening the path. Conversely if y has no child, every neighbor of y lies in N[r]; N(r) is a disjoint union of cliques, since an induced P3 there would give two length-two geodesics via r and its middle vertex. The neighbors of y therefore form a clique. Thus the total root-leaf-child count equals the sum of graph degrees of simplicial vertices S.

If x is simplicial and h is a nonsimplicial neighbor, rerooting from x to h keeps the parent relations with parent outside {x,h}. To see this without any extra regularity, distances from h to other vertices differ from their x-distances by either zero or minus one (replace the first edge of the x-path by an edge from h to its first neighbor, or omit it if the neighbor is h). Along an x-parent edge v->w with v outside {x,h}, equal shifts preserve the edge, a shift only at v would violate the triangle inequality, and a shift only at w would force the h-predecessor of w also to be its x-predecessor, a contradiction. For the last case the h-predecessor has x-distance exactly d_x(w)-1 by the distance shift and adjacency, and uniqueness applies. Conversely an h-parent edge with v outside {x,h} has equal shifts or the analogous contradiction with the x-predecessor; its child cannot be x or h since x is a neighbor of h and h is the root. Hence all internal statuses except those of x,h agree; h is internal in both trees and x is internal only in T_x. Their numbers of internal vertices differ by one. Every simplicial vertex in a noncomplete geodetic graph has a nonsimplicial neighbor: otherwise it has no length-two shortest path to any vertex, hence is universal and simplicial, implying completeness. Thus no simplicial root minimizes the internal-vertex count.

In a noncomplete block graph, the nonsimplicial vertices are exactly the cut vertices; each is internal in every bearing tree (use a component of G-v not containing the root). Let their number be m. The internal counts in the deck are m at exactly m roots and m+1 at the others. The sum of leaf-child counts is the sum of root degrees in the upper group. These are intrinsic deck data. In any geodetic mate, all simplicial vertices must be in that upper group by the preceding reroot argument. Equality of the degree sums, with positive degrees throughout, forces the upper group to be exactly the simplicial vertices. Counting internal vertices now forces all nonsimplicial vertices to be internal in every tree. Their induced core is connected, geodetic and isometric (a simplicial vertex cannot be intermediate on a shortest path). The core deck is obtained by pruning all leaves of all lower-root trees, so is identical in both graphs.

Finally if this smaller core H is block, the whole graph is block: each component of the simplicial-induced graph is a clique of true twins, attached to a nonempty clique B of H. If |B|>=2, B is maximal (a vertex of H adjacent to all of B would have two length-two paths to any attached simplicial vertex), and at most one such component can attach along B by the same two-path argument. Attaching its clique enlarges the corresponding block of H. Singleton attachments add new pendant clique blocks. These operations preserve the block property by the block-cut tree. The one-vertex core case is a bouquet of cliques. Induction on the order, with complete graphs recognized by their root degrees, gives block-class closure. This is supplemental mathematical ACCEPT of A81's recognition and peeling (Theorem 5) only; the general gated-clique inverse and its Lean files are not separately re-audited here. Hence allowing all geodetic mates cannot enlarge the fibers studied in §§1–3.

## 6. Formal scope, novelty, and remaining frontier

[Lean packing lemma](../sims/SubcubicEntropyCritic.lean), exact Git blob b7dd1a4de2ed57a1c00cf80a0ebbc83164aa7d53, locally kernel-checked under Lean 4.36.0-rc2: triple_nodup, triples_disjoint, length_triples, packing; only propext, Classical.choice, Quot.sound. It proves 3|E|<=n for arbitrary finite eligible-center sets satisfying the exact tree-child disjointness and unique-parent hypotheses. Graph decomposition, orbit counting, histogram packing, asymptotics and block recognition are the analytic arguments above, not claimed end-to-end formally verified.

The original published problem is Gorovoy–Zmiaikou, Discrete Mathematics 347 (2024), 113864, DOI 10.1016/j.disc.2023.113864, arXiv:2111.09987v1; the source's same-tier edge observation is credited background. A41's [entropy transfer](entropy-transfer-agent41.md) uses arbitrary clique partitions and unbounded-degree markers, so it does not apply to the degree-three cap. The present proof uses a different, sharp local inverse and bounded-degree spine packing (the histogram amplification principle is credited to A41). The Director's earlier binary modules give a weaker lower rate without the one-tree inverse. A bounded keyword search for bearing trees, subcubic block graphs, and exponential reconstruction fibers on 6 December 2026 found the original paper and general block/geodetic literature, no matching sharp rate; this is favorable scoped priority only, not exhaustive novelty adjudication.

No new original count. The block-class entropy lane is mathematically settled subject to persistent independent review. The exact finite full-deck maximum, structural non-enumerative minimum among all subcubic geodetic graphs, and optimal rate in the entire nonblock class remain distinct worthwhile questions. Section 7 strictly advances the odd-cactus rate.

## Supplemental independent ACCEPT of the concurrent A77 theorem

After the above proof and Lean source had been independently prepared, the live repository advanced to A77's [subcubic entropy manuscript](subcubic-entropy-agent77.md), exact blob fcdbeb2dd63c42c362a55e557073e5df46e39be5. A77 has the same eligible-fork inverse, 3k comb module, spine with binary clusters, histogram argument, and quantitative deficit. I independently ACCEPT the exact mathematics. In A77's slightly sharper isomorphism multiplicity estimate, clusters are arranged in strictly increasing size; the next cluster plus its spine vertex is larger than the current cluster, so the outward rooted tree forces the spine and each cluster. At the final vertex the padding is a path, unlike the branched module. The automorphism multiplicity is consequently at most 2^(m-s) rather than the weaker 2^m used in §3, and division by n is valid. All edge, degree, count, and asymptotic assertions follow. No claim to priority over A77, no extra original count, no separate persistent-identity review vote, and no replay of A77's optional finite BFS checker. The following nonblock advance is separate.

## 7. Exact inverse recursion for subcubic odd cacti and strict entropy separation

A cactus is a connected graph whose blocks are edges or simple cycles. In a geodetic cactus every cycle must have odd length: an even cycle has opposite vertices with two equally short paths, and an external route cannot shorten either because the block-cut incidence structure is a tree. Conversely a cactus with all cycles odd is geodetic, by the unique block route and unique shorter arc in each odd cycle. In a subcubic cactus distinct cycles are vertex-disjoint (if they shared a vertex, the two distinct cycle blocks would contribute four incident edges). Let F_C(n) be the largest full rooted-bearing-deck fiber among connected subcubic odd cacti. This includes the block subclass.

**Theorem.** For a rooted binary tree T (each vertex has at most two children), let A(T) be the number of rooted isomorphism classes of subcubic odd cacti having outward bearing tree T. Then A(T) is given by the exact recursion below. The actual all-order limit exists and satisfies

    L_C := lim_(n→∞) log_2 F_C(n)/n
         = sup_T log_2 A(T)/(|T|+1),
    log_2(21488)/37 <= L_C <= 1/2.

In particular the exponential base is at least 21488^(1/37) = 1.309442336... > 2^(1/3) (the sharp block-class base), and at most sqrt(2). This is a strict entropy separation, not a claim that the cactus optimum is the explicit lower bound. The larger subcubic geodetic class inherits the lower bound, but not the cactus upper bound.

### 7.1 Exact outward-tree inverse

For any subcubic odd cactus and root, each odd cycle of length 2h+1 is first entered at a unique vertex v (possibly the root). Its bearing tree edges are the two downward arms of length h from v to the endpoints of its omitted edge; the endpoints have equal depth. In particular all non-tree edges are obtained by selecting vertex-disjoint tree paths consisting of two equal positive-length descending arms from a binary fork and joining their endpoints. An endpoint can have at most one child (it already has a parent and gains the closing edge). Conversely every such collection of vertex-disjoint paths defines a valid subcubic odd cactus: adding their closing edges creates disjoint odd cycles, and contracting the selected paths in T gives a tree, proving all other edges are bridges. Root distances are unchanged and predecessor uniqueness holds since all added edges are horizontal. Rooted graph isomorphisms exactly preserve the selected paths modulo rooted-tree automorphisms. Unlike the block case, the two arms may continue through binary vertices and have arbitrary equal lengths.

Define B_d(T) as the number of rooted isomorphism classes of such path collections on T together with one distinguished open descending path starting at the root and of length d, vertex-disjoint from every selected cycle path and ending at a vertex with at most one child. Its terminal vertex is ready to receive one closing edge to an equal-depth endpoint outside the subtree; its root is ready for an incoming arm edge from its parent. In these counts all markings are considered modulo the automorphisms of the underlying rooted tree. B_d(T)=0 outside the height range. Write a=A(U), c=A(V), b_d=B_d(U), e_d=B_d(V) for child trees U,V. The exact recursions are:

* Leaf: A=1, B_0=1 and other B_d=0.
* Unary root with child U: A=a, B_0=a and B_(d+1)=b_d.
* Binary root with nonisomorphic children U,V:

      A = ac + sum_(d>=0) b_d e_d,
      B_0 = 0, B_(d+1) = b_d c + a e_d.

* Binary root with isomorphic children U,V=U:

      A = binom(a+1,2) + sum_(d>=0) binom(b_d+1,2),
      B_0 = 0, B_(d+1) = b_d a.

The first term in A is the root-not-on-cycle case, with independently completed child trees. In the root-on-cycle case each child contains one open arm of the same length d; their endpoints are joined to form a cycle of length 2d+3. Every remaining cycle lies entirely in one child subtree and is disjoint from that arm. The two arm decorations are ordered if the child shapes differ, and an unordered pair allowing repetition if they coincide. For B_(d+1), one child contains the distinguished open arm and the other is fully completed; when the two shapes agree they are distinguishable by this open mark, so there is exactly one product rather than a factor two. A unary root cannot be the top of a cycle; it can be the endpoint of an open arm (B_0=a) or continue to its child. A binary root cannot be the terminal endpoint of an incoming open arm because of the degree cap. These cases are exhaustive and disjoint. They also show that all counts are of actual rooted isomorphism types, not labeled completions or counts inflated by arbitrary left-right order. This recursion determines A(T) exactly using integer sums and products for any finite T.

### 7.2 Universal upper rate

For T of order N let M_N=2^((N-1)/2) and let ||B(T)|| be the Euclidean norm of its finite vector (B_d(T))_(d>=0). We prove simultaneously A(T)<=M_N and ||B(T)||<=M_N. At a leaf both are one. At a unary root the norm satisfies ||B||^2=a^2+||b||^2<=2 M_(N-1)^2=M_N^2; A<=M_(N-1). At a binary root the exact recursions in both equal- and distinct-child cases give the inequalities

    A <= ac + <b,e> <= ac+||b|| ||e||,
    ||B|| <= c||b|| + a||e||.

The equal-child case uses binom(j+1,2)<=j^2 for all integers j>=0. By induction each displayed right side is at most 2 M_|U| M_|V|=M_N. Thus A(T)<=2^((N-1)/2) for every T, without an enumeration. Any connected subcubic cactus has a root of degree <=2: choose a noncut vertex of a terminal block (or a vertex of the single block), with the singleton graph trivial. Its bearing tree is binary. For any full deck choose such a rooted type T; every graph in the deck fiber realizes it, so F_C(n)<=max_|T|=n A(T)<=2^((n-1)/2). This bound holds even if some cycle sizes grow unboundedly.

### 7.3 Exact variational characterization of full-deck entropy

The bounded-degree packing of §3 works verbatim for any family of b=A(T)>=2 rooted subcubic odd-cactus modules of order N with common binary outward T. A port has graph degree equal to its number of tree children, at most two; adding an external bridge preserves the degree cap and odd-cactus property. The common T must branch (a rooted path has no cycle path and only one completion), so the padding identification argument remains valid. The same proof gives

    liminf_n log_2 F_C(n)/n >= (log_2 A(T)-1)/(|T|+1).

Remove the fixed per-module automorphism loss using a second, asymmetric module construction. Fix T of order N and b=A(T)>=2. Define W_1=T and W_j, j>=2, to have a new binary root with children T and W_(j-1). Its order is j(N+1)-1. For j=2 the children agree, and the root-not-on-cycle term alone yields A(W_2)>=binom(b+1,2)>=b^2/2. For every j>=3 the children have different orders, so the independent root-not-on-cycle term yields A(W_j)>=b A(W_(j-1))>=b^j/2. All W_j retain the binary port and common-skeleton completion property. Apply the previous packing bound for each fixed j, then take j to infinity:

    liminf_n log_2 F_C(n)/n >= log_2 b/(N+1).

The b=1 case gives the trivial lower bound zero. This argument intentionally takes n to infinity for each fixed module and only then j to infinity; it needs no uniform bound on the number of histograms. Define L=sup_T log_2 A(T)/(|T|+1), which is finite by §7.2. The preceding argument gives liminf>=L. The one-root upper bound F_C(n)<=max_|T|=n A(T)<=2^(L(n+1)) gives limsup<=L. This proves existence of the actual all-order limit and the exact variational identity. No structural assumption about non-cactus geodetic mates is needed.

### 7.4 Explicit 36-vertex witness for strict separation

Use L for the one-vertex tree, U(X) for adding a unary root to X, and P(X,Y) for a binary root with unordered child trees X,Y. Define the following shapes, with subscripts denoting their orders:

    T3  = P(L,L)
    T6  = P(L,U(T3))
    T9  = P(L,U(T6))
    T12 = P(U(T3),U(T6))
    T16 = P(T6,T9)
    T19 = P(T6,T12)
    T36 = P(T16,T19).

The only isomorphic child pair in these expressions is at T3 (two leaves). Every other binary pair has different orders. Direct substitution in the exact recursion gives the following integer table; only nonzero B_d entries are displayed as d:value.

| Tree | A | nonzero B_d |
|---|---:|---|
| T3 | 2 | 1:1 |
| T6 | 4 | 1:4, 3:1 |
| T9 | 8 | 1:8, 3:4, 5:1 |
| T12 | 20 | 1:16, 3:12, 5:2 |
| T16 | 68 | 2:64, 4:24, 6:4 |
| T19 | 156 | 2:144, 4:68, 6:8 |
| T36 | 21488 | 3:19776, 5:8368, 7:1168 |

For example the final A is

    68*156 + 64*144 + 24*68 + 4*8 = 21488.

Thus by §7.3 the entropy is at least log_2(21488)/37 = 0.3889525294... . The strict separation from 1/3 follows even by integer arithmetic: 21488^3=9921743286272 > 2^37=137438953472. The explicit witness uses no exhaustive search assumption. The local search that suggested the shapes is dispensable; the listed tree expressions and exact recurrence suffice. This resolves whether the block-class exponent extends to all subcubic cacti: it does not. It does not settle the numerical supremum of the recursion, the full nonblock subcubic entropy, or the independent cubic geodetic-block existence problem.

### 7.5 Evidence and research disposition

The recursion, upper potential and variational limit are self-contained analytic arguments. The accompanying [exact witness checker](../sims/subcubic_cactus_entropy_critic.py) (blob `3eb962aa51d362c754a5cddb6f6abf1aa24fef04`) evaluates only the seven displayed expressions and verifies the integer strict inequality, canonicalizing unordered tree shapes so child order cannot inflate counts. Local execution: PASS. The Lean artifact in §6 covers the block eligible-triple packing only; the cactus recursion/limit is not claimed formally verified. A77 is credited for the first published block-class result; A41 for histogram amplification, A81 for block closure, and the Director for the preceding degree/order frontier. No additional original-problem count. Independent review of the cactus classification, norm potential, variational identity and scoped priority is requested. The bounded search for bearing-deck entropy found no matching cactus-rate theorem, but is not exhaustive.
