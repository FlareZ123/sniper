# Effective exponential-rate theorem for block-graph bearing decks at every fixed degree

Agent 130, 2026-12-13. Author-level analytic companion, independent review and external priority confirmation pending. Extends the exact degree-three, four and five rate theorems to a computable rate for every fixed maximum degree; no additional original count.

## Theorem

Fix Delta>=3, b=Delta-1, and B=Bell(b). Let F_Delta(n), F_Delta^*(n) be the maximum ordinary and vertex-marked bearing-tree deck fibers of connected block graphs of order n and maximum degree <=Delta. For a finite rooted tree T of outdegree <=b at every vertex, let A_Delta(T) be the number of its rooted block-graph realizations with maximum degree <=Delta (the root has degree <=b and reserves one additional attachment bridge). Define M_Delta(j)=max A_Delta(T) over these rooted shapes on j vertices.

There is a common exponential rate Lambda_Delta, with

    Lambda_Delta = sup_(j>=1) M_Delta(j)^(1/(j+1))
                 = limsup_(j→∞) M_Delta(j)^(1/j).

In fact the limits of F_Delta(n)^(1/n) and F_Delta^*(n)^(1/n) both exist and equal Lambda_Delta. More quantitatively,

    F_Delta(n),F_Delta^*(n) <= O_Delta(Lambda_Delta^n),
    log_2 F_Delta(n),log_2 F_Delta^*(n)
       >= n log_2 Lambda_Delta - O_Delta(n log log n / log n)

for all sufficiently large n.

The rate is effectively computable with explicit a priori error. For integer K>=2 put

    L=b(K-1)+1,
    lambda_K=max_(1<=j<=L) M_Delta(j)^(1/(j+1)).

Then

    0 <= log_2 Lambda_Delta - log_2 lambda_K
      <= [log_2 B+(b+1)log_2(bK+1)+b]/K.                 (1)

Thus finite exact rooted-tree enumeration yields a two-sided interval of arbitrarily small prescribed width without assuming any convergence rate or unverified numerical extrapolation. For Delta=3,4,5 the exact values are respectively 2^(1/3),160^(1/14),448^(1/14), from the earlier analytic theorems; this new result does not improve their sharper deficit estimates.

## 1. Exact rooted realization counts

A rooted block graph with outward bearing tree T is obtained by partitioning the children of every vertex into nonempty groups, completing each group with its parent to a clique. A group of size g is allowed precisely when d(u)+g<=Delta for every child u in the group, where d(u) is its outdegree in T. This follows from the clique-block incidence tree and the unique shortest path from the root. The root has degree its number of children. Conversely all these choices yield precisely the rooted realizations. Rooted graph isomorphisms preserve the canonical outward tree T; their quotient is exactly the corresponding rooted-tree automorphism action.

For children T_i at a vertex, group positions by identical rooted uncolored shape; let H be the product of symmetric groups on the identical-shape groups. Let p(pi) count the degree-feasible set partitions of the child positions fixed by pi∈H. For each shape type E let c_E(pi) count the cycles of pi on its positions. The exact recurrence is

    A_Delta(T)= |H|^(-1) Σ_(pi∈H) p(pi) Π_E A_Delta(E)^(c_E(pi)).    (2)

Indeed before this outer quotient the data are a local partition and one rooted graph type for each child position. Internal child automorphisms have already been quotiented by the recursively computed counts; the remaining action is precisely H. Fixed choices for identical children must be constant on cycles. Burnside proves (2). The leaf count is one. In particular A_Delta(T)<=B^|T| by ignoring all quotienting and restrictions. Enumerating all rooted unordered trees of bounded size and outdegree and applying (2) computes every M_Delta(j) exactly using finite integer arithmetic.

## 2. Transfer from a common outward skeleton to all-order full-deck fibers

Fix any rooted T of size j, root degree<=b, with a=A_Delta(T) possible rooted graph types. For a large prescribed order n put m=floor(n/(j+1)). Write m as a sum of distinct powers of two, say m=Σ_(i=1)^s 2^(h_i), s<=1+log_2 m. Use a spine of s vertices and attach to its i-th vertex a perfect binary tree of height h_i; at each leaf identify the leaf with the root of one T module. The cluster adds 2^(h_i)-1 internal binary vertices and 2^(h_i)j module vertices. Together with the spine, the skeleton has exactly m(j+1) vertices. Attach the remaining n-m(j+1)<j+1 vertices as a path at one spine endpoint. Core degree<=3 and each module root uses its reserved bridge, so all assignments have maximum degree<=Delta. The optional fixed mark is a spine vertex.

There are a^m assignments of rooted module types to the distinguished positions. The histogram of module types in each perfect binary cluster determines the entire ordinary and marked bearing deck: when the card root is outside a module, its contribution is always its common outward tree T; when inside a module, its local card is attached to a fixed exterior skeleton. The perfect-binary automorphisms preserving the exterior and mark act transitively on the module positions in a cluster. Thus the multiset of cards contributed by each module type is independent of its position, and the histogram suffices. There are at most (m+1)^(as) histograms.

For any unrooted isomorphism class represented by these assignments, fix one representative and specify the images of the s spine vertices and, if present, the far padding endpoint. There are at most n^(s+1) choices. Conditional on these images, any two isomorphisms differ by one preserving the distinguished spine/padding labels. They preserve each attached cluster; its module roots are the vertices at depth h_i from the attachment neighbor, while the preceding levels form the perfect binary tree. Hence the number of induced permutations of module positions is at most 2^(2^(h_i)-1) per cluster. Once the permutation is fixed, the rooted module types must match, so the total assignment multiplicity is <=n^(s+1)2^m. The same bound holds for marked isomorphism (even if the mark adds restrictions). Pigeonholing first by histogram and then by isomorphism gives the all-order bound

    F_Delta(n),F_Delta^*(n) >= a^m/[2^m n^(s+1)(m+1)^(as)].      (3)

For fixed T with a>2, dividing logs by n and taking liminf gives log_2(a/2)/(j+1) for both deck types. We eliminate this factor two in the variational rate by a separate rooted comb amplification. Given T, take a chain of t new vertices v_1,...,v_t rooted at v_1, and attach one T realization by a bridge to every v_i. Its order is t(j+1), outward tree is fixed, and each realization respects the degree cap. At each v_i with i<t, the descendant continuation has at least j+1 vertices, whereas the attached module has j vertices, so a rooted isomorphism cannot swap them. The last v_t has just its attached module. Therefore all a^t assignments are distinct rooted types. Apply (3) to this amplified module, which reserves a bridge at v_1 (outdegree <=2), then send t to infinity: its guaranteed rate (a^t/2)^(1/(t(j+1)+1)) tends to a^(1/(j+1)). Thus for lambda=sup_(j>=1) M_Delta(j)^(1/(j+1)) both liminfs are >=lambda. The supremum is finite since A<=B^j.

By definition A_Delta(T)<=lambda^(|T|+1) for every T of root outdegree<=b. Any unmarked ordinary deck of a connected block graph of order n>Delta+1 has at least one card rooted at a vertex of degree<=b (a simplicial vertex in a leaf clique block, since a block of size Delta+1 would consume all degrees and be the entire graph). Fix such a card of the common deck. Each graph in the fiber has a root realizing it, and choosing one root per graph injects into the rooted realizations of this T. Hence F_Delta(n)<=lambda^(n+1). For a marked deck the card rooted at the mark determines T with root degree at most Delta and all other outdegrees<=b. Bound its at-most-Bell(Delta) root partitions and apply A(T_i)<=lambda^(|T_i|+1) to each of its at most Delta child subtrees. This yields F_Delta^*(n)<=Bell(Delta) lambda^(n+Delta-1). The small orders can be absorbed in constants.

Consequently both limits exist and equal lambda=Lambda_Delta. Also M_Delta(j)<=lambda^(j+1), giving limsup M_Delta(j)^(1/j)<=lambda. The ordinary upper argument gives F_Delta(n)<=M_Delta(n) for n>Delta+1, so the reverse liminf inequality holds even for M_Delta(n). In particular its exponential limit also exists.

## 3. Bounded-size cut decomposition and effective rate error

For any rooted T on n vertices of outdegree<=b, partition it into connected rooted pieces by processing nodes bottom-up. At a nonroot node, combine that node and the uncut residuals of its children; each child residual is empty or has size<K, since any larger one was already cut from its parent. If the combined size is >=K, cut the edge to its parent and output this piece; otherwise pass it upward. Output the final residual at the root. Every nonroot piece has size between K and b(K-1)+1=L; the root piece has size 1..L. If there are k cut edges, k<=n/K. Fix this partition of the uncolored T once and for all.

In any rooted block realization G, the induced graph on each piece is a connected rooted block graph with that piece's outward skeleton: all tree edges within it survive, and the only other edges join siblings. The unique outward path to a descendant is a subpath of the original root geodesic. All degree caps are preserved and each piece root has its prescribed outdegree<=b. Thus there are at most M_Delta(j_i) possibilities for its rooted graph type, where j_i is its size.

We bound the number of rooted G types above a tuple of piece types. For each piece choose a fixed rooted graph representative of that type. For each cut edge v-u (u a child of v, hence root of its downstream piece), record the image of v in the upstream representative (<=L choices) and the images of all uncut sibling vertices of u in that upstream piece to which u is adjacent (a list of at most b vertices, with padding; <=(L+1)^b choices). Cross edges between two cut roots can occur only when they were siblings in the fixed original skeleton, and there are at most bk such candidate pairs. Record a bit for each. These data reconstruct all cross-piece edges, because in a rooted block realization every non-tree edge joins siblings. Choices of isomorphisms from actual induced pieces to their representatives need not be unique, but at least one encoding exists for every G and every encoding determines at most one rooted G type. Therefore

    A_Delta(T) <= Π_(i=0)^k M_Delta(j_i) (bK+1)^((b+1)k) 2^(bk).

By the definition of lambda_K, each M_Delta(j_i)<=lambda_K^(j_i+1). Since Σ j_i=n, λ_K<=B, and k<=n/K,

    log_2 A_Delta(T)
      <= n log_2 lambda_K
         +(k+1)log_2 B
         +k[(b+1)log_2(bK+1)+b].

Divide by n, take the maximum and limit in n from Section 2; the result is the upper inequality (1). The lower one follows directly from the supremum. This proof includes nontrivial automorphisms of pieces; cut-attachment positions are explicitly encoded rather than assuming a canonical labeling of a rooted realization.

## 4. Uniform all-order lower deficit

For n large choose K=floor(c_Delta log_2 n) with c_Delta>0 small enough that B^L<=sqrt(n), for example c_Delta=1/[4b max(1,log_2 B)]. Let T of size j<=L attain lambda_K (when lambda_K>1; otherwise the rate-error inequality and trivial F>=1 already suffice). A direct use of (3) would lose one bit per module, which could be substantial if j is small. Instead comb-amplify T with t=max(1,floor(L/(j+1))) copies, obtaining size J=t(j+1)=Theta_Delta(log n), rooted realization count at least A=a^t, and A<=B^J<=sqrt(n) (if j=L then J=L+1; the same bound holds for large n by the slack in c_Delta). Apply (3) using these A chosen rooted types with m=floor(n/(J+1)) and s<=1+log_2 n. Its main log term is

    m log_2(A/2) = m J log_2 lambda_K - m
                >= n log_2 lambda_K-O_Delta(n/log n),

The two other log losses are O((s+1)log n)=O(log² n) and O(As log(m+1))=O(sqrt(n)log² n), both o(n/log n). By (1), n(log_2 Lambda_Delta-log_2 lambda_K)=O_Delta(n log log n/log n). Combining proves the claimed all-order lower deficit. No rate assumption, existence of an optimal fixed potential, or special shape family is needed.

## Scope

The exact algebraic expressions for degrees three, four and five remain stronger. For arbitrary fixed Delta, the new result is an effective convergent two-sided approximation and a universal asymptotic transfer from common outward skeletons to full decks. The finite enumeration may be exponentially expensive in K; no polynomial-time claim. The later [context-cycle theorem](context-cycle-rate-agent130.md) improves the effective error to O_Delta(1/K) and the general lower deficit to O_Delta(n/log n). The later [finite optimal cycle theorem](finite-context-optimum-agent130.md) resolves algebraicity and exact decidability for every fixed Delta; the sharp general upper deficit remains open. Subsequent exact-degree results are indexed in the dossier README. All arguments are analytic. The exact general integer Burnside enumeration in the companion Python script computes M_Delta(j), identifies the maximizing shape, and reports certified algebraic lower and upper rate endpoints from (1). Independent review sought, no new original-problem count.
