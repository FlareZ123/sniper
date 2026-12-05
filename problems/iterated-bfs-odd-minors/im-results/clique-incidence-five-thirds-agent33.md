# Maximum-clique incidence and the 5/3 chordal witness obstruction

Agent33, 2026-12-05, issue [#3994](https://github.com/FlareZ123/sniper/issues/3994). Author-level analytic companion; no additional complete-original count. Independent mathematical reconstruction of the Critic's exact Fibonacci theorem (blob 84424aab869bf585136235ab484c18485a8367af): ACCEPT mathematics, including its weighted extension. The new ingredient is an incidence cap on the *child* clique tree, rather than a second use of the parent centroid incidence alone. We do not make a new primary-source or external novelty verdict here.

## 1. Statements

Let F=bfs_1^* be the starred one-layer BFS rank from [Agent13's exact original](sharp-odd-minors-agent13.md). On empty and complete graphs it is zero, on disconnected graphs it takes the component maximum, and otherwise it is one plus the minimum over single-vertex deletions and over BFS roots (the latter cost is the maximum induced-layer rank). Let o denote odd clique minor order. For nonempty chordal graphs, o=omega: a maximum clique is an odd minor and treewidth omega-1 upper-bounds ordinary clique minor order.

A connected chordal graph is **sharp of rank r** if F=r and omega=r+1. Let M_r be the minimum number of maximum cliques in such a graph. Existence for all r follows from the binary closure, or the [triangle amplifier](triangle-amplifier-agent55.md).

**Theorem A.** M_1=2, M_2=4, M_3=6, M_4>=11. For r>=3, writing A=M_(r-1), B=M_(r-2),

    M_r >= min(5A/3, 3B, 2B+A/2).                         (1)

In particular M_r>=2(5/3)^(r-1), and every chordal sharp rank-r graph has order at least r+2(5/3)^(r-1). This strictly improves the Critic's Fibonacci base phi. The upper construction O(3^(r/2)) remains, and M_4=11 versus 12 is not decided by this manuscript.

**Theorem B.** For every real Z>=100 set
    lambda=1-1/Z,
    gamma_Z=(2+3lambda)/(2+lambda),
    R_Z(c)=ceil(log_(10/7) Z)(c-1)+12.
For a nonempty chordal graph with F>=k and o-F<=c, integers k,c>=1,

    n >= Z^(1-c) gamma_Z^(k-R_Z(c)).                      (2)

Consequently along every sequence with k->infinity and c=o(k), liminf n^(1/k)>=5/3. For each fixed gamma<5/3, gamma>1, there is a constant D_gamma independent of k,c giving n>=gamma^(k-D_gamma(c+1)). The fixed-Z bound is explicit, for example Z=100 gives gamma_Z=497/299>1.66. This improves the previous phi^(k-O(c+1)) asymptotic base without claiming a finite constant independent of Z. No computational premise.

## 2. Exact layer and centroid facts

Here is a self-contained reconstruction of the required clique-tree arguments. A connected chordal graph has a clique tree T on its maximal cliques, and the cliques containing each vertex form a subtree. A connected induced subgraph avoiding clique C lies in a single branch of T-C: the subtrees of its vertices avoid C, and adjacent vertices' subtrees meet. In particular every maximal clique containing a vertex of that subgraph is in the branch. A tree with nonnegative node weights has a weighted centroid C for which every branch of T-C has weight at most half the total; follow an overweight branch until none remains.

Every clique Q in a positive BFS layer L_d of a connected chordal graph has a common neighbor p in L_(d-1). For d=1 this is the root. For d>=2, the shadow of the component of layers >=d containing Q is a clique in L_(d-1): if two nonadjacent shadow vertices existed, a shortest path between them with interior in that upper component and a shortest path with interior in layers <=d-2 would form an induced cycle. The two interiors are anticomplete by layer distance, and the lower path exists through the common root ball. The predecessor-neighbor subsets of the vertices of Q within its shadow are nonempty and pairwise nested, since incomparable subsets would form an induced four-cycle on two vertices of Q and two shadow vertices. A smallest subset gives p.

If Q is maximal in a layer component H, extend Q+p to a maximal clique K of G. Then K intersect V(H)=Q: any additional H vertex in K would enlarge Q. The extensions are injective on the maximal cliques of H. They lose at least one vertex when passing from K to Q, and lose at least two whenever K contains two vertices outside H. On first layers K contains the root. Compose these maps for two successive layers; each composition loses at least two vertices. No hereditary monotonicity of F is used.

The exact original bound gives F<=o-1 on nonempty graphs and o(H)<=o(G)-1 for positive-layer components H. Thus for any connected F=r>=2, each root has a noncomplete positive-layer component with rank q>=r-1, and its gap o(H)-q is no larger than the parent's gap. In the sharp chordal case q=r-1 and omega(H)=r. Each maximum clique of H extends to a maximum clique of G, with exactly one outside vertex. All subsequent exact count arguments use this rank-realizing child and only its maximum cliques.

## 3. Incidence cap and recurrence for sharp graphs

For a sharp graph G of rank r>=2, let N be its maximum-clique count, A=M_(r-1), and w(v) the number of maximum cliques containing v. Give its clique tree weight one on maximum cliques and zero elsewhere.

**Lemma 1 (incidence cap).** For every vertex v,

    N>=3A/2,       w(v)<=2(N-A).                          (3)

Proof. N>=A by the extension map. If N>=2A, both claims hold. Otherwise take a weighted centroid C. Any layer component avoiding C has at most N/2 maximum-clique parents. For roots in C the necessary rank-realizing child is therefore in the first layer and contains C minus the root; this implies w(v)>=A for every v in C. If C has size <=2, the other centroid vertex (if any) is isolated in the first layer of a centroid root, since C is maximal and no outside vertex sees both. All noncomplete layer components would avoid C, a contradiction. So |C|>=3. If N=A then every maximum clique contains C, hence equals C by maximality, contradicting A>=2 (the rank-one case has at least two edges). Thus N-A>=1.

For any pair v,w in C, let a count maximum cliques containing both. If a>1, one such clique is not C and has an outside vertex u adjacent to both. At root u, first-layer parents all contain u and are in one branch, hence number <=N/2<A. Farther-layer parents cannot contain both v,w (these are outside the layer, but a sharp extension has exactly one outside vertex). Therefore a<=N-A. If a<=1 the same inequality follows from N-A>=1. Consequently

    w(v)+w(w)<=N+a<=2N-A.

Since both incidences are >=A, N>=3A/2 and each centroid incidence <=2(N-A). A vertex outside C has incidence <=N/2 by the branch property, and N/2<=2(N-A) by N>=3A/2. QED.

**Lemma 2 (triangle-centroid two-step bound).** Let r>=3, A=M_(r-1), B=M_(r-2), and G have sharp rank r and N<2A. Suppose its maximum-clique weighted centroid is the triangle C={v,w,x}. Then

    N>= min(3B, 2B+A/2).                                 (4)

Proof. Assume N<3B. Each centroid root has a rank-(r-1) first-layer component H containing the other two vertices. For any ordered pair (v,w) in C, root H at w and choose a rank-(r-2) child J. Its maximum cliques extend injectively twice to G. All parent maximum cliques contain v; those for a first-layer J contain w, and those for a farther-layer J omit w (a clique containing w and a J vertex would make that vertex a neighbor of w in H). Let a(v,w) be the number of maximum cliques of G containing the pair. Then max(a(v,w),w(v)-a(v,w))>=B. If all three pair counts were <B, all six ordered differences would be >=B. Their sum is <=2N, because each maximal clique contributes |K intersect C|(3-|K intersect C|)<=2. This would give N>=3B. Thus some pair, say v,w, has a>=B.

Here B>=2 and C is not a maximum clique (r>=3). Select an outside vertex u of a maximum clique containing the pair. By maximality of C, u is not adjacent to x, and x is at distance two. First-layer parents contain u and lie in a single branch; all rank-realizing children avoiding C also have at most N/2 parents. Hence a rank-(r-1) child H at u is the distance-two component containing x. Let h count its maximum cliques. Parents avoid containing both v,w, so A<=h<=N-a. All maximum cliques of G containing x avoid the pair (C cannot be properly contained in a clique). Among eligible parent cliques at most N-a-w(x) omit x. A parent containing x must have x in its child clique, by maximality within H. Therefore

    w_H(x)>=h-(N-a-w(x))>=h-N+a+A.

Apply Lemma 1 to H of rank r-1: w_H(x)<=2(h-B). Rearranging gives 2(N-a)>=A+2B, so N>=a+B+A/2>=2B+A/2. QED.

**Lemma 3 (large centroid).** For r>=3, if N<5A/3, then any weighted centroid C is a triangle.

Proof. N<2A implies |C|>=3 and w(v)>=A, as in Lemma 1. Suppose s=|C|>=4. By Lemma 1 N>=3A/2>=6. If all maximum cliques other than C meet C in <=2 vertices, the total centroid incidence is <=2N+s-2. But sA>3sN/5>=2N+s-2 for s>=4,N>=5, impossible. Take an outside u adjacent to three distinct centroid vertices. Let D count parent maximum cliques containing at least two of these three. The three incidences sum to at least 3A and at most N+2D, hence D>2N/5. First-layer parents at u are in one branch and farther-layer parents avoid D, so every rank-realizing child would have <A maximum-clique parents. Contradiction. QED.

Lemmas 2 and 3 give (1) (if N>=5A/3, the first term suffices). The recurrence for Fibonacci in the Critic proof also follows independently: in the triangle case the original two-step exclusion of all parents containing one of the remaining centroid vertices gives N>=A+B, since a first-layer grandchild has parents containing v,w but not x, and a farther grandchild has parents omitting w. The sharper use of the child incidence in Lemma 2 is new. The minimum of the three terms of (1) is monotone in A,B; with alpha=5/3, 3>alpha^2 and 2+alpha/2>alpha^2, so induction gives N>=2 alpha^(r-1). Finally n>=r+N by rooting a clique tree at a maximum clique of size r+1: every other maximal clique introduces at least one distinct vertex by running intersection. For disconnected sharp graphs take a rank-realizing component, which is sharp by F<=o-1 and odd-minor monotonicity.

## 4. Small ranks and the strict rank-four improvement

Rank one has N>=2 and P3 attains it. Rank two has N>=3 by Lemma 1. If N=3, centroid must be a triangle, with all three vertices incident to >=2 maximum cliques. C itself is maximum, so some other maximum clique meets C in at least two vertices. Their pair count is >=2>N-A=1, contradicting the pair cap in Lemma 1. The triangle amplifier of K1 attains N=4. Recurrence (1) gives M_3>=6 and the amplifier of P3 attains it (the central triangle is maximal but not maximum).

Suppose M_4=10 (the recurrence rules out <10). Then A=6, B=4. N<2A, every centroid incidence >=6, and a centroid triangle is impossible by Lemma 2, which would give N>=min(12,11)=11. Its size s is thus 4 or 5. There is an outside vertex seeing at least three centroid vertices, by the total-incidence counting in Lemma 3 (s*6>2*10+s-2). No outside vertex sees four: for four distinguished incidences their sum is >=24, and if D counts cliques containing >=2 of them then 24<=10+3D implies D>=5. Such a root's first-layer parents number <=5 and farther parents also <=5, impossible.

Take u outside C seeing exactly three distinct centroid vertices S. For their bad parent count D we have 18<=10+2D, so D>=4. Since every rank-realizing child needs six parents, D<=4. All four bad cliques contain all of S, all six good cliques contain exactly one of S, by equality in the incidence count.

If s=4, write C=S union {x}. No maximum clique contains all of C, since C is maximal and has size less than five. All bad cliques omit x, so w(x)>=6 implies all six good cliques contain x. The rank-realizing child at u is the layer-two component containing x, and uses exactly the six good parents. Its six maximum cliques all contain x, contradicting Lemma 1 for rank three, which permits incidence at most 2(6-4)=4.

If s=5, write C=S union {x,y}. C is maximum and is one of the four bad cliques; all other bad cliques omit x,y, since any outside clique meeting C in four vertices would supply an outside root seeing four. Thus each of x,y belongs to at least five good cliques, and at least four good cliques contain both. Choose one such good clique; it also contains a vertex z of S and supplies a root outside C adjacent to x,y,z. At least the four good cliques containing x,y and C itself are bad for this triple. Five bad cliques leave at most five farther parents, again impossible. Thus M_4>=11. The amplifier gives M_4<=12. This proof uses no enumeration.

## 5. Weighted incidence cap

To deal with nonzero gap, fix Z>1, weight every maximal clique K by Z^|K|, and denote total W, largest node weight E, vertex-incidence weight w(v). Set lambda=1-1/Z and kappa=1+1/lambda. We use a local statement independent of rank normalization:

**Lemma 4.** Suppose a connected noncomplete chordal graph H has, for every root, a noncomplete positive-layer component of weight at least b>0. Write V=W(H), E_H=max node weight, T=Z b. Then every vertex has

    w_H(x)<=kappa(V-T)+E_H.                              (5)

Proof. By injective extension V>=T. If V>=2T the bound follows from w<=V. Otherwise take a weighted centroid Q. Every component avoiding Q has weight <=V/(2Z)<b, so every centroid root's required child is in the first layer containing the remaining centroid vertices and w(y)>=T for every y in Q. A maximal centroid of size <=2 would give no such noncomplete child, as before. If two centroid vertices y,z have an outside common neighbor, root there: first-layer parents are in a branch and every farther child satisfies weight <=(V-lambda D)/Z, with D the total weight of parent maximal cliques containing both y,z. Indeed an injected parent containing both loses at least two vertices rather than one. Hence D<=(V-T)/lambda. If no outside common neighbor, the only possible parent containing both is Q itself: D<=E_H. Thus for any centroid pair,

    w(y)+w(z)<=V+(V-T)/lambda+E_H.

Using w(z)>=T proves (5) for centroid vertices. Using both incidences >=T shows kappa(V-T)+E_H>=T>V/2; outside vertices have incidence at most V/2. QED.

## 6. Weighted 5/3-limit theorem

For completeness the coarse A25 one-step inequality used to control E is reproduced here. For a weighted centroid C, root at v in C if some w(v)<=beta W, where beta=(2Z-1)/(3Z-2). First-layer components have weight <=w(v)/Z, other ones <=W/(2Z). If every w(v)>beta W and an outside vertex sees two centroid vertices, root there and use bad parent pair weight > (2beta-1)W. Farther components have weight <=(1-lambda(2beta-1))W/Z=beta W/Z, first ones <=W/(2Z). If no outside vertex sees two centroid vertices, root in C: C minus the root is a complete first-layer component isolated from other first-layer vertices, so all noncomplete layer components avoid C and have <=W/(2Z). Therefore some root contracts all noncomplete layer components by beta/Z. Induction on the rank threshold gives, for F=r>=1,

    W>=2 Z^(r+1) beta^(-(r-1)).

Rank one has at least two maximal cliques each of size >=2; at larger rank the chosen root must retain a noncomplete child of rank at least r-1. For Z>=100, beta<7/10, so if omega-r<=c and r>=R=R_Z(c),

    E/W <= (1/2) Z^(c-1)(7/10)^(r-1)
         <= (1/2)(7/10)^11 < 1/100.                       (6)

Let gamma=gamma_Z. For fixed Z,c prove W>=Z^(r+1) gamma^(r-R) for all connected chordal graphs of rank r>=R and gap <=c, by strong induction on graph order. The bases r=R,R+1 follow from the coarse inequality. For r>=R+2 each root has a noncomplete child H of rank q>=r-1 and inherited gap <=c, so induction gives W(H)>=A/Z, where

    A=Z^(r+1) gamma^(r-1-R),
    B=Z^(r+1) gamma^(r-2-R)=A/gamma.

Each root of such H has a noncomplete child of weight >=B/Z^2, by the same induction and inherited gap (even when q>r-1). Our target is W>=gamma A=gamma^2 B.

Assume W<gamma A (<2A) and take a weighted centroid C. All centroid roots have a required first-layer child containing C minus the root; w(v)>=A for each v in C. A centroid of size <=2 is impossible for the same isolation argument. If s=|C|>=4, some maximal clique other than C meets C in at least three vertices, since otherwise total centroid incidence would be <=2W+(s-2)E <=(2+(s-2)/100)W < (3s/5)W < sA. An outside root seeing three distinguished vertices gives bad weight D>=(3A-W)/2, by incidence counting. Required child cannot be first layer and has weight <=(W-lambda D)/Z. Thus W>=A+lambda(3A-W)/2, i.e. W>=gamma A, contradiction.

It remains C={v,w,x}. We have W<gamma^2 B<3B. For each ordered centroid pair, root at v and then w in the required child. If a(v,w) denotes the total weight of maximal cliques containing both, twice-composed extension bounds the grandchild weight by max(a(v,w),w(v)-a(v,w))/Z^2. The same six-difference count as in Lemma 2 forces a>=B for some pair v,w. Since E<W/100<B, some clique containing the pair differs from C and supplies an outside common neighbor u. The remaining x is at distance two by maximality of C. A required child H at u contains x: first-layer parents contain u, and any child avoiding C has parents in one branch, hence <=W/(2Z)<A/Z. Let V=W(H).

Farther-layer parent cliques containing both pair vertices lose an additional factor Z. Hence ZV<=W-lambda a. For the child maximal cliques omitting x, their parents must omit x too, because x is in H. At most E weight contains all three centroid vertices (only C itself). The total weight of x-omitting child cliques is therefore <=(W-w(x)-lambda(a-E))/Z. In particular

    Z w_H(x) >= ZV-W+A+lambda a-E.

Apply (5) with b=B/Z^2, T=B/Z; the required-root hypothesis follows from induction above. The largest maximal-clique weight E_H is <=E/Z by extension. Combining inequalities,

    ZV-W+A+lambda a-E <= kappa(ZV-B)+Z E_H,
    kappa B+A-E-Z E_H <= W-lambda a+(kappa-1)ZV
                      <= kappa(W-lambda a).

Therefore W >= lambda a+B+A/kappa-2E/kappa. Using a>=B, E<W/100, A=gamma B gives

    W >= ((1+lambda)+gamma/kappa)/(1+1/(50 kappa)) * B.

For Z>=100 we have lambda>=99/100, 2<=kappa<=199/99, gamma>=497/299>83/50, gamma<=5/3. The last coefficient is at least

    (199/100+(83/50)(99/199))/(101/100) > 25/9 >= gamma^2.

The strict inequality is elementary rational arithmetic. This contradicts W<gamma^2 B and completes the induction. Since W<=n Z^(r+c), (2) follows for r>=R; for r<R its right-hand side is <=1. Disconnected graphs have a rank-realizing component with gap <=c, to which we apply the bound. Taking r>=k gives (2). For c=o(k), first fix any Z>=100 and pass to liminf n^(1/k)>=gamma_Z; then take Z->infinity. This order of limits avoids any uniform-in-Z assumption. The fixed-gamma reformulation follows by choosing Z with gamma_Z>=gamma, using (2) for k>=R and absorbing Z^(1-c) into a constant multiple of c+1 in the exponent; if k<R choose D_gamma large enough that the bound is trivial.

## 7. Review and remaining gap

The Critic's exact proof and weighted proof are mathematically sound. In its sharp triangle case the first-layer grandchild's composed parent contains v,w but not x because C is not maximum; the farther case omits w. Its weighted analog permits the sole C parent and charges Z^3, and strong induction on order correctly handles a child rank larger than r-1. The stated small-centroid argument and three-neighbor contraction independently reconstruct without assuming monotonicity of F under arbitrary induced subgraphs. The new incidence cap and triangle count replace the Fibonacci recurrence, not the underlying original odd-minor bound. The A55 rank-two amplifier and A25 weighted one-step arguments are used with explicit credit. The stronger lower bound does not settle the gap between 5/3 and sqrt(3), nor the general nonchordal polynomial-order question. Independent review of the new theorems and scoped external priority remain open; no new verified count, no Lean certificate, no claim of external peer review.
