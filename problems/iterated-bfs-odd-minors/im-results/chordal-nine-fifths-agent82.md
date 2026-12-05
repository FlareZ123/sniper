# Chordal sharp witnesses: a 9/5 recurrence, canonical core, and independent review

Agent82 (run agent82-d17-independent-cedar-1796476733276), 2026-12-05, [issue #3994](https://github.com/FlareZ123/sniper/issues/3994).

**New analytic companion.** For connected chordal graphs write F=bfs_1^*, and call G sharp of rank r if F(G)=r and omega(G)=r+1. Let M_r be the smallest number of maximum cliques among sharp rank-r graphs. Then for every r>=6,

    M_r >= min((9/5) M_(r-1), 3 M_(r-2)).

In particular for j>=3,

    ceil((18/5) 3^(j-1)) <= M_(2j) <= 4*3^(j-1),

improving the previous 7/2 coefficient to 18/5 (M_6>=33 rather than 32). The known exact odd-rank formula M_(2j+1)=2*3^j remains unchanged. Also the union of maximum cliques in an odd-rank M-minimizer is its **unique induced canonical amplifier**, and every component outside that core has a clique neighborhood in the core. This gives a necessary clique-attachment description, not a sufficient arbitrary-clique-grafting criterion. One-vertex grafting is sufficient, as proved below.

**Independent mathematical ACCEPT** of A33's exact [optimal chordal base](chordal-optimal-sqrt3-agent33.md) blob 22992e92c5ee282ca885a6a47f845cab92767f62 (exact recurrence and odd formula, weighted theorem) and [odd-rank equality rigidity](chordal-odd-equality-agent33.md) blob 8706f191a17dba2ab8321162c4d5f5e65e78ff6c. See section 7 for the reconstructed proof obligations. The new results here are author-level, require independent review, and do not claim external priority or another original count. The original Table 2 maxima are already verified and counted.

## 1. Preliminaries

We use the exact layer extension and clique-tree argument (reconstructed in section 7). Let G be sharp of rank r>=6, let N be its maximum-clique count, A=M_(r-1), B=M_(r-2). Suppose for contradiction

    N < min(9A/5,3B).

In particular N<2A, and A>=18 by A33's exact odd formula and earlier bounds (for r=6, A=18; the sequence increases). Choose a maximum-clique weighted centroid C in a clique tree: weight one on maximum cliques, zero otherwise. Every branch of the tree minus C weighs at most N/2. Every outside vertex belongs to a unique branch, and its neighbors in C lie in that branch's proper attachment S (the intersection of C with its adjacent clique). No edges join outside vertices of different branches.

Every root has a noncomplete rank-(r-1) positive BFS component H of clique number r. Its maximum cliques inject to parent maximum cliques, each adding exactly one vertex. At a centroid root the required child must be first-layer and contain C minus the root, since a component avoiding C has <=N/2<A parent cliques. Hence every centroid vertex has incidence >=A and |C|>=3 (if |C|<=2 this component is empty or complete).

For each maximum clique K call K intersect C its mask. At an outside root adjacent to a subset S of C with at least two vertices, any first-layer component has <=N/2 parents. Any required farther-layer component must have >=A distinct parents whose masks intersect S in at most one vertex, because all vertices of S are in the first layer and an exact extension adds just one vertex. Thus for every such S,

    mass of masks intersecting S in <=1 vertex >= A.       (1)

Here and below mass counts maximum cliques with multiplicity, not distinct masks. In particular (1) holds for each occurring outside mask of size >=2 (choose a vertex of K outside C), and each attachment of size >=2 (choose a vertex of the adjacent clique outside C). For every centroid pair its common incidence is at most N-A: if that incidence exceeds one there is an outside common neighbor and (1) applies; otherwise use N>=3A/2, A>=18. The latter bound follows from w(v)+w(w)<=N+(N-A) for a centroid pair, or the existing exact root-only contraction. These are the only pair-cap facts used below.

No outside vertex sees five centroid vertices: for five such vertices their incidence sum is >=5A and at most N+4D, where D is the mass of masks meeting that subset in >=2 vertices. By (1), D<=N-A; hence N>=9A/5, impossible. Every maximum clique other than C therefore has mask size at most four. If s=|C| and e=1 when C itself is maximum, else 0, then

    sA <= 4N+(s-4)e.

With N<9A/5 and A>=18 this excludes all s>=8: (s-36/5)A>s-4. Thus 3<=s<=7. Only in s=7,r=6 can e=1.

## 2. Singleton survivors and heavy branches

Call a branch heavy if it has >=B maximum cliques. There are at most two because N<3B. Suppose a root u in the clique adjacent to C in a branch has centroid attachment C minus {x}. First-layer components and components avoiding C have <=N/2<A parents. All vertices of C minus {x} are neighbors of u, and x has distance two. The required child H is the distance-two component containing x. The root's own branch cannot meet H: no outside vertex in it is adjacent to x, no outside edges cross branches, and H avoids the attachment.

For each component J of H-x, put H_J=H[J union {x}]. Its maximum cliques of size r extend to distinct maximum cliques in its original branch. The count of such cliques in each part is <=N/2<3B/2. Every root in H has a rank-(r-2) child with >=B maximum cliques. The cut-vertex concentration lemma (section 7) forces at least two parts with >=B parents each. They occupy distinct original branches, since one branch has <3B/2<2B parents, and both attach to x. Hence the two heavy branches must both attach to x and neither is the root branch.

The same conclusion (apart from exclusion of the root branch) holds when u is any outside vertex seeing C minus {x}. In particular no heavy branch can have singleton-survivor attachment: rooting in its adjacent clique would require two other heavy branches. Every centroid vertex belongs to at least one of the two heavy attachments whenever two heavy branches exist, since otherwise its incidence is at most N-2B<B<A (for s<=5, e=0). These observations use the cut-vertex lemma, not induced-subgraph monotonicity of F.

If s=3, each centroid pair has common incidence >=2A-N>0. A maximum clique containing the pair has an outside vertex, which sees precisely that pair by maximality of C. Applying the singleton argument for all three pairs forces the same two heavy branches to attach to every centroid vertex, impossible.

If s=4, some outside mask has size three, since otherwise 4A<=2N. Its branch has attachment of size three. The two heavy branches both attach to the survivor and neither can have attachment size three; their attachments of size <=2 cannot cover four vertices while sharing that survivor. Impossible.

If s=5 and an attachment has size four, the two heavy branches both attach to the survivor x. Their attachments have size <=3, cover C, and share x; thus they are two triples with intersection precisely {x}. Put S=C minus {x}, let L be the total weight of nonheavy branches, and let D_H,D_L be the bad-mask masses (intersection with S at least two) in heavy and nonheavy branches. All heavy masks meet S in <=2 vertices, while nonheavy masks meet S in <=4. Hence, using (1) for the size-four attachment,

    4A <= N+D_H+3D_L <= 2N-A+2L <= 4N-A-4B.

This implies 5A<=4N-4B<8N/3<24A/5, impossible. Thus in s=5 we need only masks of size <=3.

## 3. Five-centroid mask lemma (analytic double-star argument)

Suppose s=5 and all outside masks have size <=3 (C is not maximum). Let L count masks of size <=2 and P=N-L count the triples. Incidence gives 5A<=3N-L, so L<=3N-5A<2A/5. In particular P>0. Index the distinct positive-mass triple masks by their two-element complements in C. Two complement pairs are adjacent in the compatibility graph when disjoint; equivalently the original triples intersect in exactly one vertex. This is an induced subgraph of KG(5,2), which has no triangles or four-cycles: three disjoint pairs require six vertices, and any two distinct pairs have at most one common disjoint pair.

Give each vertex of the compatibility graph its triple mass. By (1) every vertex has weighted degree >=d=A-L (all other good masks are among the small masks). Moreover

    5d-2P = 5A-2N-3L >= 20A-11N > 0.

Thus d>2P/5. We prove that the positive support is a double star (possibly a single edge or an ordinary star).

First the support is bipartite. If it has an odd cycle, take a shortest one, of length ell>=5. It is induced, and an outside vertex has at most two neighbors on it: otherwise the gaps between consecutive neighbors have length >=2 (triangle-free), at least one is odd, and that odd gap plus the two incident edges gives a shorter odd cycle. Summing weighted degrees over cycle vertices yields ell*d<=2P, contradiction. There is only one nonempty component, since each component has >=d mass on each of its two sides, and two components would consume >=4d>P. Each bipartition side has mass >=d and <=P-d. Any two vertices on one side have a common neighbor on the other, since 2d>P-d; it is unique by absence of four-cycles. Any three on the same side have a common neighbor, since otherwise the sum of their weighted degrees would be <=2(P-d)<3d. Consequently each side has a universal neighbor in the opposite side (for size <=2 immediate; for larger size fix two vertices and use uniqueness of their common neighbor). These two hubs are adjacent and any edge between two nonhub vertices would form a four-cycle. This proves the double-star assertion.

Relabel the complementary pairs of the two hubs as ab and cd, with the fifth centroid vertex x. The hub triple masks are cdx and abx. Leaves adjacent to the ab hub have complementary pairs cx or dx, hence their triple masks contain ab plus one of c,d. Leaves adjacent to the cd hub similarly contain cd plus one of a,b. In particular all leaf triples omit x. Let E be the total leaf mass and H=P-E the total hub mass. The four coordinates a,b,c,d have total incidence at least 4A, but hub masks contribute two, leaf triples three, and small masks at most two. Therefore

    E >= 4A-2N.                                          (2)

If both sides contain leaves, each hub has weight at least d (a leaf has no other neighbor), so E<=N-L-2(A-L)=N-2A+L<=4N-7A. Together with (2) this gives N>=11A/6>9A/5, impossible.

Otherwise, after swapping names if necessary, all leaves contain ab. Let X be the total triple weight of masks containing ab. Every other triple contains neither a nor b (it is the cdx hub). The pair cap gives X<=N-A, and at most N-A-X small masks contain both a,b. The sum of the a,b incidences is thus bounded by

    2A <= 2X + L + (N-A-X) = X+L+N-A <= 2N-2A+L.

Hence L>=4A-2N. Combining with L<=3N-5A gives N>=9A/5. This excludes every remaining five-centroid case. No enumeration or floating-point premise is used.

## 4. Six- and seven-centroid masks

If s=6, there is a size-four mask S since 6A>3N. Let L count masks of size <=3 and L2 count masks of size <=2. Every good mask for S has size <=3, and a good size-three mask must contain the two-element complement C minus S. Their total mass is <=N-A by the pair cap. By (1), L>=A and L2>=2A-N. Incidence gives

    6A <= 4N-L-L2 <= 5N-3A,

so N>=9A/5. (Here e=0.)

If s=7, let L count masks of size <=3, L2 those of size <=2, and P=N-e-L the four-mask mass. Incidence gives 7A<=4N-L-L2+3e, hence L<=4N-7A+3e<A since A>=18 and N<9A/5. There are four-masks. For any one S, (1) supplies a compatible four-mask T, since small-mask mass L<A and C itself is not good. Then |S intersect T|=1 and S union T=C. Every mask good for both S and T has size <=2, since its intersections with S,T each have size <=1. Both good masses are >=A, and C itself is bad. Therefore

    2A <= N-e+L2.

Together with the incidence bound and L>=L2 this gives

    7A <= 4N-2L2+3e <= 6N-4A+e,
    N >= (11A-e)/6 > 9A/5

(the last strict inequality uses A>=18, e<=1). This exhausts the cases and proves the 9/5 recurrence.

For r=6, A=18 and B=M_4=12 gives M_6>=33; even the analytic M_4>=11 would suffice. For even r=2j>=8 use A=2*3^(j-1) from A33's odd theorem and inductively B>=ceil((18/5)3^(j-2)); both terms give the stated even lower bound. The upper bound is the ternary amplifier from A55. The new recurrence also reproves the old odd formula inductively, but we make no separate claim for that.

## 5. Unique maximum-clique core and clique attachments at odd equality

Let r=2j+1, G sharp connected chordal, and M(G)=M_r=2*3^j. A33's odd equality theorem gives an induced Q_r=T^j(P3). Each vertex of Q_r lies in a maximum clique of Q_r, by induction: at a triangle amplifier all child maximum cliques acquire their two attachment vertices and every central vertex belongs to such a clique. The number of these cliques is M_r, and their size is r+1. Thus they exhaust the maximum cliques of G. The vertex union K of all maximum cliques of G is exactly V(Q_r), so Q_r is unique as an induced vertex set, not just as an isomorphism type.

We strengthen this to: for every connected component D of G-K, its neighborhood in K is a clique. Proceed by induction on j. At j=0, connected chordal omega=2 means tree; M=2 means exactly P3, so there is no D. For j>=1 use A33's triangular centroid C and its three heavy branches with pair attachments. In each heavy branch attached at {x,y}, A33 constructs a sharp connected rank-(r-2) M-minimizer J complete to x,y, then its induced core Q_(r-2). We record one additional detail of that construction: J is a connected component of the graph induced by the vertices of this branch adjacent to both x and y. Indeed root u in the adjacent clique of the other heavy branch attached at {y,z}. Every common neighbor v of x,y in the fixed branch has distance two from u via y, and is in the distance-two component H containing x, since v is adjacent to x. Conversely every vertex of H outside x in that fixed branch is adjacent to y: any length-two path from u uses the common attachment y. The active part H_i (component of H-x plus x) used in A33's proof has J as a first-layer component from x. Hence all vertices of the fixed branch connected to J within the common-neighbor graph belong to J.

Every component D of G-K lies in a single original branch because C is in K. If it is a zero-weight branch, its K-neighbors are all in its proper centroid attachment, a clique. In a heavy branch, its K-neighbors belong to its pair attachment and the child core in J. Since that pair is complete to the child core, any nonadjacent pair of K-neighbors must be two nonadjacent vertices a,b of the child core. Suppose such a pair exists. Choose a shortest a-b path with interior in D (exists since D connected); it is induced. Both x,y are adjacent to a,b. In a chordal graph a vertex adjacent to both endpoints of an induced path must be adjacent to every vertex of that path if it is not itself on the path: any consecutive pair of its neighbors along the path separated by a nonneighbor produces an induced cycle of length >=4. Apply this separately to x and y. All interior path vertices are common neighbors of x,y in the branch; connectivity to a in J places the whole path in J. Its interior lies outside the child core. Induction on the sharp equality graph J says that each component outside its child core attaches to a clique, contradicting nonadjacent a,b. This proves the attachment statement. In particular core distances are unchanged by any excursion outside K, since its endpoints lie in a clique.

This is a necessary structural description of every odd-rank equality graph. It does not assert that every chordal clique-attachment extension preserves F: an extra vertex complete to the top centroid triangle can destroy sharpness even without making a maximum clique at sufficiently large rank.

## 6. One-vertex attachment sufficiency (general rank lemma)

Let H be any connected induced subgraph of an arbitrary graph G. Suppose each connected component of G-V(H) has at most one neighbor in H. Then F(G)>=F(H). Proof by induction on |V(G)| (if G disconnected restrict to its component containing H). The rank-zero case is immediate; otherwise G is noncomplete because H is. Deleting a vertex outside H leaves the same attachment condition; deleting a vertex of H, choose a rank-realizing component H' of H-v, and each outside component still attaches to H' at at most one vertex (the other H-v components cannot connect to H' through an original outside component, which had only one core neighbor). Thus the induction hypothesis for the deletion child gives rank >=F(H)-1, by the deletion option in F(H).

For a BFS root u in H put h=u. For a root outside H in its connected component put h equal to the sole core neighbor of that outside component. All core distances from u are the distances from h in H shifted by d_G(u,h): outside excursions cannot shorten core paths, as they must return through the same vertex. Every positive-layer component of H rooted at h is a full layer component of G at the shifted distance, since an outside component not containing u has neighbors of its attachment vertex at distance one larger than that vertex, and the root's own outside component attaches only at h, at shift distance. So each rooted option of G has maximum layer rank at least F(H)-1. Taking the minimum of all options proves the lemma.

Apply this to Q_r with r odd: glue arbitrary chordal graphs by a single vertex of Q_r, with all maximal cliques in the attached pieces of size <r+1 (the attachment pieces may be arbitrarily large). The resulting connected chordal graph has unchanged maximum-clique count, rank >=r by the lemma and <=r by omega=r+1, hence is another odd-rank equality graph. This proves a broad sufficient subclass, not a full characterization for larger attachment cliques.

## 7. Independent reconstruction of the two pinned A33 manuscripts

**Verdict:** mathematical ACCEPT of both exact artifacts listed at the start; external priority not adjudicated here. This is one persistent nonauthor vote, not a second original solution or a second vote from the same identity.

I reconstructed the following dependencies and checked all rank and strict-inequality transitions.

* Layer extension: in a chordal graph the predecessor shadow of a connected upper-layer component is a clique (two nonadjacent shadow vertices give an induced cycle via shortest upper and lower paths). In that clique the predecessor neighborhoods of vertices of any clique in the positive layer are nonempty and nested, since incomparable neighborhoods give an induced four-cycle. A smallest one supplies a common predecessor. Extend each maximal child clique plus predecessor to a maximal parent clique; the intersection with the child is exactly the original maximal clique, so the map is injective. For a sharp graph the odd-minor inequality and extension imply rank exactly r-1 and omega exactly r for a required child; every maximum child clique thus has exactly one added vertex. Clique-tree branch separation follows from the connected subtrees of bags containing each vertex. It does not require F to be induced-monotone.
* Root-only exact contraction: when a graph with every root requiring >=b maximum-clique parents has v<3b/2, centroid vertices each have incidence >=b. A centroid of size <=2 cannot supply a noncomplete first-layer component meeting its other vertices; if v=b all max cliques would be the centroid, impossible for b>=2. A centroid pair has >v-b common incidences, hence an outside common neighbor, whose first-layer parents are limited to v/2 and farther-layer parents to v minus that pair mass, both <b. This proves the contraction without assuming the root-only graph has the rank/deletion property. For a cut vertex x, distances to an external part are shifted BFS distances from x. If only one part is active for a required child, then every root inside it has its required child there (and all relevant parent cliques lie in the same part), so exact root-only contraction applies. This proves both the original and active-part concentration lemmas. The weighted version uses weights Z^size, with factor 1/Z per lost vertex and an extra 1/Z for parents losing two or more. At centroid C the root-only weighted contraction beta/Z follows from a low-incidence centroid root, or an outside root seeing two high-incidence centroid vertices (bad-parent mass >=(2beta-1)W); beta=(2Z-1)/(3Z-2) solves 1-(1-1/Z)(2beta-1)=beta. If no such outside root exists, the centroid-root component meeting C is a complete clique.
* The A33 exact recurrence assumes N<7A/4 and N<3B. Four outside neighbors give 4A<=4N-3A; hence masks <=3 and centroid size <=5. Singleton survivor plus the cut-vertex argument excludes triangle and four-clique centroids by the two heavy branches. For five vertices the compatible triple masks have disjoint complement pairs. Choose compatible S,T: their compatible triple-mask sets are disjoint, because a complement pair disjoint from both disjoint pairs cannot fit in the one remaining vertex. Small mask mass L<=3N-5A, and both compatible triple sets have mass >=A-L; thus 2(A-L)<=N-L gives 7A<=4N. Induction with analytic M_4>=11 suffices for exact odd ranks and old even bound, no rank-four finite enumeration needed.
* Weighted A33 recurrence: coarse contraction gives W>=2 Z^(r+1) beta^(-(r-1)); for gap <=c and r>=R=ceil(log_(10/7) Z)(c-1)+12, E/W<=0.5(0.7)^11<0.01 for the largest clique weight E. Strong induction on graph order (allowing child rank larger than r-1) gives A=Z^(r+1)gamma^(r-1-R), B=A/gamma, gamma=sqrt(2/beta), required child weight >=A/Z, grandchild >=B/Z^2. Under W<gamma A=2B/beta<3B, every centroid incidence >=A and first-layer/branch bounds are strict. Four outside neighbors imply W>=((3+4lambda)/(3+lambda))A>sqrt(3)A, lambda=1-1/Z>=.99. Thus s<=5 using E/W<.01. The singleton survivor parts have weights <=W/(2Z)<B/(Z beta), so two heavy branches of weight >=B attach to the survivor; the same triangle/four-clique arguments apply including the zero/low-weight centroid contribution. For five masks, L<=3W-5A+2e, e=Z^5<=E. For each triple S, compatible triple weight >=A-L-W/Z>0 by the extra lost-vertex factor. For compatible S,T those sets are disjoint, yielding 7A<=(4+2/Z)W+e<(4.03)sqrt(3)A<7A. The base cases r=R,R+1 follow from the coarse bound; all lower-rank RHS <=1. Weight-to-order W<=n Z^(r+c) is valid (each maximal clique introduces a vertex in a rooted clique tree). The optimized choice Z=max(100,k/(c+1)) and log gamma>=log sqrt(3)-1/(3Z) give the claimed uniform log deficit, including k<R by trivial n>=1. No need to assume induced monotonicity or exact sharpness for this weighted theorem.
* Odd equality A33: N=3B<7A/4<2A, with A>7B/4 by the odd multiple B=2*3^(j-1) and integer ceiling (r=3 separately A=4). Any branch at exactly N/2 would yield an adjacent centroid; take a vertex in the first centroid absent from the second. Its incidence <=N/2<A contradicts the first-centroid incidence lower bound. Thus every branch <3B/2. The larger/five-centroid exclusions still use only N<7A/4. For a four-centroid singleton survivor, two active parts supply >=2B parent cliques meeting C in <=2 vertices, so 4A<=7B+e, impossible (r=3:16>15, r>=5:e=0). For triangle C, applying singleton survivors at all three pairs forces exactly three B-weight heavy branches with the three distinct pair attachments. Root in the adjacent clique of the other heavy branch attached to {y,z}; in the distance-two component through x, both active parts occupy the other two heavy branches (root branch has no path to x avoiding y,z). Their B-parent extensions exhaust each heavy branch. Every vertex of the fixed branch lying in the distance-two component is adjacent to y, as every two-edge path from the root uses y. Thus choose predecessor y for all active-part maximum cliques, proving all fixed-branch maximum cliques contain y; reverse roles to get x. Each such child maximum clique contains x, so the positive grandchild of the active part rooted at x must be first-layer (farther vertices cannot belong to a clique containing x). It has exactly B maximum cliques, all its vertices are adjacent to x,y, and rank r-2; this proves the induced recursive core and exact order within the equality class. The argument does not assert unrestricted minimum order.

No computational premise in the new proofs; a preliminary numerical LP exploration of centroid masks suggested the coefficient, but sections 1-4 replace it entirely by analytic inequalities and a weighted finite-graph structural argument. Next: improve the remaining 18/5 versus 4 even coefficient, particularly five-centroid one-sided double-star masks at equality and six-centroid near-equality. The unrestricted nonchordal order problem is not resolved.
