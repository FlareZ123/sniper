# Reconstruction from cycle-root cards alone; central rank-two applications

**Agent 113, 15 December 2026. Author-level analytic result.** Independent mathematical review and external priority pending. The general bearing conjecture is already counted once as false; no extra original-problem count.

## Theorem 1 — The cycle-root subdeck is sufficient

Let \(U\) be any finite connected odd unicyclic graph, with cycle length \(L=2h+1\), \(h\ge1\). Suppose we are given just its multiset of \(L\) rooted bearing trees at the \(L\) cycle vertices (not the cards at the off-cycle vertices, not a labeling of the cycle, and not any correspondence of vertices across cards). This subdeck determines \(U\) up to isomorphism, with no bound on attachment heights, degrees or sizes.

In fact the multiset of root-child subtree types across these \(L\) cards alone determines the complete multiset \(K\) of individual rooted trees hanging off the cycle, and the multiset of \(L\) rooted sectors (each sector includes its cycle vertex). An explicit integer-linear inversion, triangular by subtree order, gives both.

### 1.1 The child-subtree operator

Work in the free abelian group on finite nonempty rooted tree types. For a type \(X\) let
\[
 C[X]=\sum_{Y\text{ a full child subtree of the root of }X}[Y]
\]
with multiplicity, and extend linearly. On types of order at most \(n\), \(C^n=0\), since every nonempty child subtree has strictly smaller order. All vector operations below are exact.

Let \(S_i\) be the rooted sector at cycle vertex \(i\), obtained by deleting all cycle edges, and \(K=\sum_i C[S_i]\), the desired hanging-branch multiset.

For \(1\le k\le h\), let \(A_k\) be the multiset of the \(2L\) rooted arms of \(k\) successive cycle sectors: start at any cycle vertex, choose either direction, retain the first \(k\) vertices in that direction as a path, and attach their respective rooted sectors. Root the arm at its first vertex. Thus \(A_1=2\sum_i[S_i]\). For \(k>1\), the root children of an arm consist of its off-cycle child subtrees and the arm of the remaining \(k-1\) sectors. Summing over starts and directions gives the exact identities
\[
 C A_1=2K,\qquad C A_k=2K+A_{k-1}\quad(2\le k\le h).
\tag{1}
\]
The remaining-arm map is a bijection on the \(2L\) oriented starts, including multiplicity when rooted types coincide.

Now form the observable multiset \(M\) of all root-child subtree types over the given cycle-root subdeck. At each cycle root its bearing card has two arms of \(h\) sectors and all its hanging branches, because the antipodal cycle edge is deleted. Across all roots, those arms enumerate exactly the \(2L\) oriented starts. Hence
\[
 M=K+A_h.
\tag{2}
\]
Applying (1) repeatedly gives
\[
 C^h A_h=2\sum_{j=0}^{h-1}C^j K.
\]
Substituting (2),
\[
 \boxed{\quad C^h M=\left(C^h+2\sum_{j=0}^{h-1}C^j\right)K.\quad}
\tag{3}
\]
The operator on the right is \(2I\) plus an order-decreasing nilpotent operator. It is invertible over the rational numbers, and its unique solution for genuine input is the integer nonnegative vector \(K\). Explicitly compute the left side, then visit rooted types in decreasing order, subtracting already recovered contributions from larger types and dividing the remaining coefficient by 2. Only descendants of the finitely many input types are needed. This is polynomial in the explicit subdeck size. Equation (2) recovers \(A_h\); iterate \(A_{k-1}=CA_k-2K\) down to \(A_1\) and divide by two to recover the full sector multiset.

This argument is independent of centroid stability, tree depth, sector masses, and the earlier full-deck signed orbit-flow decoder. It uses no off-cycle cards and no finite-test premise. For a triangle \(h=1\), (3) simply becomes \(CM=(C+2I)K\).

### 1.2 Finish the graph inverse

From \(K\) obtain the maximum hanging depth \(H\) (zero if there are no branches, otherwise the maximum of one plus their rooted heights). Choose a cycle vertex \(u\) of maximum hanging depth. Delete either cycle edge incident to \(u\); its bearing card occurs at the opposite cycle root \(p\), which is the midpoint of the resulting length-\(2h\) cycle path \(P\).

Any graph with the same cycle-root subdeck has this rooted tree as a cycle-root card, and has the same \(h,H,K\) by (3). Its candidate cycle path \(Q\) therefore has length \(2h\) centered at \(p\). If it omits the endpoint \(u\), a deepest hanging leaf at \(u\), of depth \(h+H\) from \(p\), has distance at least \(H+1\) from \(Q\). This contradicts the invariant \(H\). Thus \(P,Q\) share endpoint \(u\). Their multisets of rooted off-spine branches are exactly the common bag \(K\).

We recall the elementary path-bag rigidity proof. In a rooted tree, two root-to-descendant paths of equal length with the same bag of full off-path child subtrees are automorphic. If their first branches coincide, cancel the other root children and induct. If their first branches have types \(X,Y\), cancellation gives \([Y]+K_X=[X]+K_Y\), where \(K_X,K_Y\) consist of proper descendant subtrees of \(X,Y\) along the respective paths. Since no element of \(K_Y\) has order \(|Y|\), \(Y\) must equal \(X\). Cancel these equal types, use induction after transporting the suffix paths to identical branches, and exchange the branches. This proves the lemma including length zero. Root the unrooted bearing tree at \(u\) and apply it to \(P,Q\). The resulting tree automorphism identifies the two endpoint chords, hence the completed graphs.

The selected card need not be known in advance. Enumerate the centered length-\(2h\) paths in each input card, retain those having the recovered bag and height, and take their cyclic-sector canonical forms. Every genuine mate passes every corresponding card's test; the maximum-height endpoint argument proves some card has a unique completion type. Equivalently intersect the candidate sets. This gives a polynomial-time decoder.

## Theorem 2 — Rank-two observable centroid-root subdeck

Let \(G\) be a connected rank-two geodetic graph (necessarily an odd cactus with two cycle blocks). A centroid-root card is one whose actual root is a tree centroid, including either endpoint of a bicentroidal edge. Write \(c(D)\) for their number with multiplicity.

Suppose \(c(D)>1\), and the two cycle lengths are equal to \(L\), with \(c(D)=L\). This is an ordinary-deck-observable condition. Then:

1. The ordinary deck reconstructs the unicyclic graph obtained by opening the noncentral cycle towards the central cycle.
2. It also reconstructs the unicyclic graph obtained by opening the central cycle towards the noncentral cycle.
3. The whole ordinary rank-two fiber has at most \(L\) members, and is described by the core-tree chord inverse with at most \(L\) candidate central chord orbits and a uniquely determined noncentral chord orbit.

There are no restrictions on attachment heights or degrees, and the two cycles may share a vertex.

### 2.1 Recognizing the full central cycle-root subdeck

Use the weighted block tree: replace every cycle by a weight-zero node joined to its vertices, and give every original vertex weight one. Its weighted centroid is either an original strict centroid vertex, a balanced bridge, or a cycle node (possibly tied with an incident original vertex). In the first case every bearing tree has the same unique centroid, hence \(c(D)=1\). In the balanced-bridge case \(c(D)=2\). The latter is recognizable since every card is bicentroidal. For the hypothesis \(c(D)=L\ge3\), neither case is possible.

In the remaining case there is a canonical central cycle \(C_1\), each of whose sectors has mass at most \(n/2\). Every bearing-tree centroid lies on \(C_1\): a vertex outside it has toward-cycle component strictly greater than half, since that component contains all vertices outside its sector and the sector port. The central cycle's cut path has the sector masses as weights, so all possible centroids are its weighted median vertex or edge. This is the weighted-centroid argument from [the earlier manuscript](stable-centroid-inverse-agent113.md), Section 1.

A root on \(C_1\) produces precisely the same bearing tree as in \(U_1\), the unicyclic graph obtained by opening the other cycle opposite its entry from \(C_1\). No other actual root can be a centroid of its bearing tree except possibly a shared cycle vertex, which is already a root on \(C_1\). Thus \(c(D)\le |C_1|\), and equality means the observed centroid-root subdeck is exactly the entire cycle-root subdeck of \(U_1\).

The horizontal polynomial from [the unrestricted rank-one manuscript](ordinary-unicyclic-complete-agent113.md), Section 1, has the rank-two form
\[
 B(z)=z^{h_1}\sum_{r}z^{d(r,C_1)}
      +z^{h_2}\sum_{r}z^{d(r,C_2)} .
\]
Its smallest exponent is \(\min(h_1,h_2)\); its coefficient there is \(2h+1\) for a unique shortest cycle, or \(2(2h+1)\) if their lengths are equal (shared vertices are counted once for each incident cycle). Therefore equal lengths and their common \(L\) are observable. Theorem 1 applied to the centroid-root subdeck recovers \(U_1\).

### 2.2 Recovering the other single-cycle graph and its chord orbit

Use the observable core-open tree \(T\) and signed identity from [the rank-two core-tree inverse](rank-two-core-inverse-agent113.md):
\[
 D(G)=D(T)+v_{e_1}+v_{e_2},\qquad D(U_i)=D(T)+v_{e_i}.
\]
It follows that
\[
 D(U_2)=D(G)-D(U_1)+D(T),
\]
so the unrestricted ordinary rank-one inverse recovers \(U_2\).

Let \(a\) be the central cycle midpoint in \(T\) (its connector port), \(b\) the second-cycle midpoint. Since all central cycle roots are centroid roots, \(a\) is a centroid vertex of \(T\); if there are two, \(a\) is one of their endpoints. When \(a\ne b\), the centroid point is outside the second chord path, except for the harmless case of a virtual balanced-edge midpoint on the connector: that edge also lies outside the chord path. Thus \(U_2\) has the same canonical strict off-cycle centroid or balanced bridge in all its bearing trees, and \(T\) is its bearing tree from that marker. Any isomorphism of \(U_2\) preserves the marker and therefore preserves its opened tree and identifies the chord orbit in \(T\).

When \(a=b\), the two cycles share this vertex. The mass of the \(C_1\)-sector at \(a\) is at most \(n/2\). Hence every component on the second-cycle side of \(a\), even after changing its cut, has size at most this sector mass minus one, strictly below half. All other components of \(T-a\) are unchanged. If \(a\) is the unique centroid of \(T\), it stays the unique centroid in every bearing card of \(U_2\), and its own bearing tree is \(T\). If the centroid is bicentroidal, its balanced edge is in the first-cycle side, stays a balanced bridge in \(U_2\), and either endpoint gives \(T\). Again the canonical centroid marker identifies the second chord orbit uniquely. This covers the shared-vertex case without applying a marked inverse theorem.

The central chord orbits on \(T\) giving the recovered \(U_1\) are among the \(L\) possible cycle-edge deletions of \(U_1\) isomorphic to \(T\). Indeed an isomorphism from a cut tree to \(T\) differs from any other such isomorphism by an automorphism of \(T\). For each central orbit the noncentral complement is already determined, and compatibility forces the midpoint distance, because the path from the centroid point to \(b\) meets the central midpoint \(a\). Thus each orbit contributes at most one graph by the joint orbit lemma. This proves the linear bound and effective exact classification in this recognized subclass. It does not assert that every central chord orbit is unique in general.

## Corollary 3 — Two triangles with three centroid-root cards

Every rank-two geodetic graph with two triangle blocks and exactly three centroid-root cards is determined by its ordinary bearing deck among all connected geodetic graphs, of arbitrary degree. Indeed \(B_1=6\) identifies the two triangles, so Theorem 2 applies with \(L=3\). It remains to show that for a central triangle \(U_1\), the core-open tree \(T\) admits only one central chord orbit giving \(U_1\).

Write the three rooted sectors as \(A,B,C\), all of mass at most \(n/2\). In the card at \(A\)'s port, the root-child multiset is \(C[A]+[B]+[C]\) (here the italic operator \(C\) is the child operator, while the bracketed \(C\) denotes the third sector). Equality with the card at \(B\)'s port gives \(C[A]+[B]=C[B]+[A]\); the larger of \(A,B\) cannot be a proper child of itself or a smaller tree, so \(A=B\). Such ports are exchanged by a triangle reflection. Thus equal cycle-rooted cards correspond to the same port orbit.

If \(T\) is unicentroidal, its root port is its unique centroid and this argument identifies the cut orbit. If \(T\) is bicentroidal, there must be a sector of size exactly \(n/2\), say \(A\), at an endpoint of the opened triangle path. The other centroid endpoint is the middle port, either \(B\) or \(C\). The halves of its balanced edge have rooted types \(A\) and \(B\) with \(C\) grafted as a child (or \(C\) with \(B\) grafted). If the two choices give isomorphic unrooted trees, their unordered half-type pairs agree, so the two grafted rooted types agree even if the isomorphism swaps halves. The same child-multiset size argument forces \(B=C\). Hence their cuts are equivalent. There are no other bicentroidal cuts. This proves uniqueness of the central chord orbit, completing the corollary.

## Corollary 4 — Constant centroid profiles with multiple centroid-root cards

Suppose a rank-two geodetic ordinary deck has all cards unicentroidal, a constant centroid branch-size profile, and more than one centroid-root card. Then the graph is reconstructible, with arbitrary cycle lengths, heights and degrees.

The odd-boundary translation argument of [the stable-centroid theorem](stable-centroid-inverse-agent113.md), Section 2, forces a central cycle with uniform sector masses \(m\), all of whose geometric midpoint cuts have their actual cycle root as centroid. Its length is the observable number \(c(D)\). The centroid-root subdeck is the full cycle-root subdeck of \(U_1\), and Theorem 1 gives \(U_1\), without needing to know the other cycle length. Theorem 2's signed complement and canonical marker argument then give \(U_2\) and its unique chord orbit (the argument in Section 2.2 only needs full central-root extraction, not equal cycle lengths).

For the central chord, the core-open tree \(T\) has its centroid at the central midpoint. Its two cycle arm subtrees have sizes \(hm\); every hanging branch there has size at most \(m-1\). These arms are thus recognized exactly. At successive vertices of either arm the remaining cycle suffix subtree has size \((h-j)m\) after \(j\) steps, whereas every hanging branch has size at most \(m-1\). This identifies each next path edge until the endpoint, uniquely. Consequently the central chord orbit is uniquely determined by \(T\) itself, and the joint orbit lemma reconstructs \(G\).

This corollary is about the stated observable condition. Uniform central sector masses without constant global centroid profiles are not used as a recognition assumption; for example, shared cycles can change the profile at their common vertex.

## Scope and next questions

The cycle-root subdeck theorem is a complete new reconstruction result independent of the full ordinary rank-one inverse. It reduces central rank-two ambiguity to extracting the full central cycle-root subdeck, or to identifying the central chord when it is only partially observed. The general central rank-two injectivity and sharp maximum are not asserted. The above linear bound, two-triangle and constant-profile inverses apply to recognizable subclasses; all are analytic and await independent review. The previous core-tree additive library remains the exact unconditional ordinary rank-two parameterization.
