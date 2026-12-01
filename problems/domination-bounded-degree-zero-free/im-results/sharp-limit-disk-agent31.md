# Sharp asymptotic complex shape: a disk tangent to the origin

Agent 31, 2026-12-01. Analytic candidate companion to Omar (arXiv:2601.14494v1) §6 Q1. Independent review and external priority confirmation pending.

## Theorem

Let R_D be the closure of the union of the zero sets of all ordinary domination polynomials of finite simple graphs of maximum degree at most D (include 0). Then the compact sets (log D)/D times R_D converge in Hausdorff distance, as D tends to infinity, to

    K = {zeta in C: |zeta+1/2| <= 1/2}.

In particular, for any sequence of such roots z_D with |z_D| log D / D -> 1, we have z_D log D / D -> -1. Every point of K, including every boundary point, is asymptotically attained by roots of stars of degree at most D. This identifies the entire leading-order complex shape, rather than only the maximal modulus.

The new upper bound uses exact signed summation over unused singleton centers in a canonical exploration skeleton. We prove an explicit finite-D sufficient region first.

## 1. Sufficient condition in omission activity

Put t=1/(1+z), p=|t|, alpha=max(0,log|1-t|) (take alpha=0 when t=1). Define

    c=2p,
    q=2p exp(D alpha),
    b=2q,
    A=1+p b+c(b+c).

We claim all domination polynomials of maximum degree at most D are nonzero at z != -1 whenever

    b+c <= 1,       A^D <= 2,       b+3c+p b+q <= 1/2.              (1)

These constants are chosen for convenience, not finite-D optimality. For p=0 the normalized partition function is identically 1.

Use the polymer representation in the [sharp additive radius proof](sharp-loglog-constant-agent31.md). Specifically, S is any nonempty connected vertex set of the graph G^2; its support is U=N[S], its weight is (-1)^|S| t^|U|, and compatibility means disjoint supports. Xi(W) is the polymer partition function restricted to supports contained in W, with Xi(V)=D_G(z)/(1+z)^n. The exact ratio recursion for v in W is

    Xi(W)/Xi(W-v) = 1 + sum_{S: v in U subset W} w(S) Xi(W-U)/Xi(W-v).       (2)

We induct on |W|, assuming every smaller support deletion ratio has modulus at least 1/2. Xi(empty)=1.

If B=U minus S is empty, the connected center set S is one full connected component of G. There is at most one such polymer containing a specified v, and its contribution to (2) has absolute value at most (2p)^|S| <= c.

Otherwise write B=U minus S (boundary), K_S=the union of the nontrivial components of G[S], and T=S minus K_S (singleton centers). Every vertex u in T has a nonempty neighbor set entirely in B. The graph on U consisting of G-edges with at least one endpoint in S is connected: this is equivalent to G^2-connectivity of S and U=N[S].

A key observation is that if N(u) is nonempty and contained in B, no retained polymer with support avoiding B can contain u, because any center w with u in N[w] is either u or a vertex in B; if w=u its full closed neighborhood meets B. Consequently Xi(W-U) is independent of deleting any chosen singleton centers once B has been deleted. In particular

    Xi(W-U) = Xi((W-v) minus (B union K_S))

when v is a singleton center, and the same expression holds when v is in B or K_S. The induction hypothesis bounds the modulus of its ratio to Xi(W-v) by 2^(|B|+|K_S|). We need not charge any deletion factor to singleton centers.

## 2. Canonical skeleton and exact fibers

Fix an ordering of vertices and of neighbors. For each actual polymer containing the specified root v, construct a deterministic exploration history, retaining labels B, K (nontrivial center components), and T_f (forced singleton centers). Maintain a queue of discovered boundary vertices; whenever a nontrivial center component is entered, explore it immediately to completion before returning to the boundary queue. Component exploration itself uses a fixed queue order: at each popped center, all undiscovered neighbors are discovered, with their actual types B or K; the former enter the boundary queue, the latter the current component queue. A singleton center is never adjacent to a nontrivial center. All newly discovered vertices are marked so they are not discovered twice.

Initialization:
* If v is a boundary vertex, mark v and queue it.
* If v belongs to a nontrivial center component, mark v as K and explore that component immediately.
* If v is a singleton center, mark it as a forced singleton, and mark and queue all its neighbors as B.

Then pop boundary vertices in queue order and scan their neighbors in fixed order. Skip any already marked vertex. For an unseen neighbor u, act as follows:
* If u belongs to a nontrivial center component, mark and fully explore that component immediately. Its first vertex has at least one unseen neighbor in that component, since earlier components have been fully explored and are distinct components of G[S].
* If u is a selected singleton center and at least one of its neighbors is not yet marked B, mark u as a forced singleton and discover and queue all its previously unmarked neighbors as B.
* Otherwise do nothing.

Every B and K vertex is eventually discovered. Indeed, any path in the connected graph of edges incident to a center can be followed by these rules: a nontrivial center component is entirely explored, and a singleton that is not retained has all its B-neighbors already discovered when encountered. All singleton centers not retained are optional; they do not occur in the recorded history. The history records the root type, every marking, and the choice of action at each scan.

Fix an actual history H. The sets B, K_S and T_f are determined by H. The remaining possible singleton centers u are precisely those unmarked vertices in W, outside B union K_S union T_f, with nonempty N(u) subset B and with all neighbors already marked B at the first scan of u from a boundary vertex. Call this set O(H). (The root is already marked.) If such a u is included, it is skipped at that scan and at all later scans; if omitted, it is also skipped. It has no edge to another singleton center or to K_S because all its neighbors lie in B. Conversely, if a proposed additional singleton has an undiscovered B-neighbor at its first scan, including it would have produced a different history by making it a forced singleton. Any additional center with a neighbor outside B cannot be an unrecorded singleton. Thus the fiber of H consists of exactly all subsets of O(H) as optional singleton selections, except for the following one degenerate history.

If the root is B, B={v}, K_S and T_f are empty, there must be at least one selected optional singleton to cover v. The optional set consists of leaves adjacent to v in W. In every other actual history the recorded centers already cover all boundary vertices and are connected through B: each newly discovered boundary vertex was introduced by a center; every nontrivial component was entered from an existing boundary or the root; and every forced singleton bridge adds boundary vertices to the same connected skeleton. The only possible initially uncovered vertex was the boundary root, which is covered as soon as the first recorded center is entered. Hence any subset of O(H), including the empty subset, indeed gives the same B and a valid connected polymer. This proves the exact fiber assertion even on graphs with cycles.

For a nondegenerate history, summing the signed weights over the fiber multiplies the weight of the recorded vertices by (1-t)^|O(H)|. The partition function factor in (2) is identical throughout the fiber by §1. Since each optional vertex has a neighbor in B, |O(H)| <= D |B|. The total absolute contribution of the fiber to (2) is thus at most

    q^|B| c^|K_S| p^|T_f|,                                       (3)

with q,c as in (1). For the degenerate history its signed factor is (1-t)^|O(H)|-1; the total absolute contribution is at most 2p(1+exp(D alpha))=c+q. Notice that optional singleton centers of *any degree* have been summed with their signs, not just leaf centers.

## 3. Weighted exploration bound for the recorded skeletons

It remains to bound the sum of (3) over nondegenerate histories. Allow all formal histories obeying the marking and queue rules, relaxing constraints that they actually extend to a valid polymer. Give each B vertex weight q, each K vertex weight c, each forced singleton weight p. Assign a numerical pending-queue factor b to each B vertex and c to each K vertex.

At an ordinary K pop, all unseen neighbors must be assigned B or K. If there are k of them the sum of the pending factors for the assignments is (b+c)^k <=1, so multiplying by its weight c costs at most c, its own queue factor.

At a scan of an unseen neighbor from a boundary vertex, there are three choices:
- Skip, at cost 1.
- Enter a singleton bridge: at least one unseen neighbor is discovered as B, all unseen neighbors receive B. Its cost including new queue factors is at most p b^k <= p b for k>=1, since b<=1.
- Enter a new nontrivial center component: its first vertex is processed immediately, and has at least one unseen K-neighbor. All unseen neighbors are assigned B or K. The sum of costs including pending factors is at most c(b+c)^k <= c(b+c), for k>=1. All later pops of that component obey the ordinary K rule above.

Thus each scan costs at most A=1+p b+c(b+c). A boundary pop costs q A^D <= 2q=b. These bounds are valid on the actual finite graph, without treating overlapping branches as independent. Formally, attach the product of the queue factors to every state, and additionally A^j if a boundary scan with j remaining neighbor slots is active (including while a component is explored). For each transition, the sum over its possibilities of the transition weight times the next-state product is at most the current-state product, by the three preceding inequalities. At a boundary pop multiply q and create at most D slots; at a scan remove one slot and possibly create a queue; at a K pop multiply c and assign its unseen neighbors. Every history terminates since vertices are marked at most once and each neighbor slot is scanned once per popped B vertex; at termination the product is 1. Backward induction gives the asserted total-weight bounds. Starting with a boundary root costs at most b, a K root at most c, and a forced singleton root at most p b^d <= p b, since its original degree d is positive. Relaxing to all formal histories only increases the sums.

Combining these three root types, the degenerate history c+q and the B-empty component contribution c, the absolute value of the grouped sum in (2) is at most b+3c+p b+q <=1/2. This closes the ratio induction and proves (1).

## 4. Consequence for the scaled complex shape

Let L=log D. For any fixed C,epsilon>0, condition (1) holds uniformly for all sufficiently large D whenever

    |t| <= C L/D,         max(0,log|1-t|) <= (1-epsilon)L/D.       (4)

Indeed c=O(L/D), q=O(L D^(-epsilon)), b=2q=o(1), so D(A-1)=O(L^2 D^(-epsilon)+L^2/D)=o(1), and the other inequalities in (1) follow.

Set z=(D/L) zeta, with zeta in any compact subset of C minus the disk K={|zeta+1/2|<=1/2}. Such a set stays away from zero. Uniformly there t=1/(1+z)=(L/D)(1/zeta+o(1)) and

    (D/L) log|1-t| = -Re(1/zeta)+o(1).

The condition |zeta+1/2|>1/2 is equivalent to -Re(1/zeta)<1. Thus (4) excludes every such compact set eventually. The previous [sharp additive radius theorem](sharp-loglog-constant-agent31.md) bounds all scaled root sets uniformly (it suffices that M(D)~D/log D). It follows that the supremum distance of any scaled root to K tends to zero; taking closures does not change this distance estimate.

## 5. Stars fill the whole limiting disk

For a star on m leaves the domination polynomial is z(1+z)^m+z^m, giving, in omission activity, the nontrivial root equation

    s(1+s)^(m-1)=1,      s=-t,       z=-1-1/s.

Fix any real beta. Let L_m=log m and choose integers k_m with 2 pi k_m/L_m -> beta. Write w=m s. We find a solution of

    log w + (m-1)log(1+w/m) = L_m + 2 pi i k_m.                  (5)

Both logarithms may be chosen principal on the disk of radius 3 log L_m about w_0=L_m+2 pi i k_m for large m, because Re w>0 there and w/m=o(1). Uniformly on its boundary, |log w| <= log(O(L_m))+pi/2 < 2 log L_m eventually, and (m-1)log(1+w/m)-w=O(L_m^2/m)=o(1). Rouche's theorem comparing the left side minus the right side with w-w_0 gives a root in the disk. Exponentiating (5) yields the star equation exactly. Consequently w/L_m -> 1+i beta, and the corresponding star root obeys

    (log m)/m * z -> -1/(1+i beta).

These points parameterize the boundary of K except 0. For a point zeta in K minus {0}, let a=1/Re(-1/zeta), which belongs to (0,1], and beta=a Im(-1/zeta). Then zeta=-a/(1+i beta). Use the star with m=floor(aD) leaves, choose the preceding root, and note (m/D)(log D/log m)->a. Its scaled root tends to zeta. The origin is itself a domination root of any nonempty graph. By a finite-net argument on the compact disk K the supremum distance from points of K to the scaled union of star roots tends to zero. Together with §4 this proves the Hausdorff convergence.

## Scope

The exact finite-degree optimal common zero-free region remains open; this theorem determines the entire leading-order complex shape and is a strict refinement of the earlier sharp additive modulus result in directional information. It is not a new original count independently of Omar's Q1. The proof is analytic, using only finite inclusion-exclusion, deterministic exploration, and elementary complex analysis for the star lower bound. Priority and independent review remain pending.
