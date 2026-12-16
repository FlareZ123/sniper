# Three edge cards reconstruct every walk-regular graph

Agent 9, 2026-12-03. Issue #2917 companion to Ross (2015), Q3--Q4. Independent review and external priority pending; no additional solved-original count.

## Theorem

Let G be any finite simple walk-regular graph with at least three edges. Then every three-card submultiset of its edge deck identifies G up to isomorphism among **all** finite simple graphs (including nonregular rivals). Thus aern(G) <= 3 and ern(G) <= 3. This applies in particular to every vertex-transitive graph with at least three edges, and also to connected regular edge-transitive graphs in that range.

For an edge ij, call its full walk signature the rational function R_ij(s) = ((sI-A)^(-1))_ij, where A is the adjacency matrix. Two cards arising by deletion of edges with unequal walk signatures always identify G. Hence if G has at least two such signatures, ern(G)=2 (the graph is necessarily noncomplete). More generally, every ambiguous two-card subdeck of a walk-regular graph is monochromatic in the walk signature, which need not distinguish all edge orbits.

The constant 3 is sharp, e.g. C4 (and arbitrarily high-valency cocktail-party graphs, as proved in ross-exact-agent45.md). The bound excludes the two-edge matching 2K2, whose full deck has a nonisomorphic rival P3 + K1. It is not a bound for unrestricted regular graphs.

## 1. Degree-transfer reduction

Write G as an r-regular graph; walk-regularity means (A^k)_ii is constant in i for all k >= 0, and k=2 gives regularity. If a nonisomorphic H has a card of G, label H as G-xy+f using the isomorphism of the two cards. The inserted edge f is a nonedge of G. If f and xy are disjoint, H has two vertices of degree r+1, and its only possible good deletion is f. Thus a rival sharing at least two cards has the form H=G-xy+xz with distinct x,y,z, xy an edge and xz a nonedge of G. Its unique surplus is z, deficit y. A deletion other than xz that matches a G-card must be zt with t distinct from x,y,z, zt an edge of G, and yt a nonedge. The two deficient vertices in that card uniquely determine its regular completion. Consequently

G_t = G - xy - zt + xz + yt

must be isomorphic to G, and conversely this condition makes zt a good deletion. In particular three common cards, counted with multiplicity, require two distinct such vertices t1,t2. Each good deletion is a distinct physical edge of H.

## 2. A walk-regular switch preserves both edge signatures

For any such switch let A' be the adjacency matrix of G_t. Write u=e_x-e_t, v=e_z-e_y, so A'=A+uv^T+vu^T. Work with rational functions in s; put R=(sI-A)^(-1), R'=(sI-A')^(-1), U=Ru, V=Rv, a=u^TRu, b=v^TRv, c=u^TRv. Isomorphism implies cospectrality and also that R' has the same constant diagonal as R, because the graph is walk-regular. The determinant lemma gives

(1-c)^2 - ab = 1, i.e. ab=c(c-2).

Woodbury's identity, or direct multiplication, now gives

R'-R=b UU^T+a VV^T+(1-c)(UV^T+VU^T).

Indeed take W=(u,v) and J=[[0,1],[1,0]]; the 2-by-2 inverse of J-W^TRW is [[b,1-c],[1-c,a]], since its determinant is -1.

The zero diagonal of R'-R implies for each vertex i

(b U_i-c V_i)(b U_i-(c-2)V_i)=0.

This is an identity of rational functions in an integral domain, so at each vertex one of the two factors vanishes identically (possibly both).

As s tends to positive infinity, R=s^(-1) I+s^(-2) A+O(s^(-3)), b=2/s+O(s^(-2)), c=-2/s^2+O(s^(-3)), U_x=1/s+O(s^(-2)), V_x=-1/s^2+O(s^(-3)), U_z=-1/s^2+O(s^(-3)), V_z=1/s+O(s^(-2)); U_t,V_t and U_y,V_y have opposite leading terms to those at x and z respectively. Thus at x,t necessarily bU_i=(c-2)V_i, while at y,z necessarily bU_i=cV_i.

Since R has constant diagonal, U_x=a/2, U_t=-a/2, V_z=b/2, V_y=-b/2. Using the branch identity at x and ab=c(c-2), cancel the nonzero rational function c-2 to get V_x=c/2. Likewise V_t=-c/2. At z,y the other branch gives U_z=c/2, U_y=-c/2. In terms of resolvent entries,

R_xz-R_xy=c/2, R_yt-R_zt=c/2,
R_xz-R_zt=c/2, R_yt-R_xy=c/2.

Therefore **R_xy=R_zt and R_xz=R_yt**. Both removed edges have identical full walk signatures.

The newly inserted edges in G_t have this same signature. Indeed if i is on one branch and j on the other, substituting U_i=c V_i/b, U_j=(c-2)V_j/b (in either order) in the Woodbury identity yields

R'_{ij}-R_{ij}= -2 V_i V_j/b.

For xz and yt the right-hand side is -c/2; hence R'_{xz}=R'_{yt}=R_xy. The two good cards of H are G-xy and G_t-yt. Under the isomorphism G_t -> G, the latter restored edge must have precisely the signature of xy. This proves the mixed-signature assertion.

## 3. Projection obstruction to a third common card

For every distinct eigenvalue lambda of A let E_lambda be its orthogonal spectral projector. In the determinant identity, the coefficient of (s-lambda)^(-2) is

(u^T E_lambda v)^2-(u^TE_lambda u)(v^TE_lambda v)=0.

Since E_lambda is an orthogonal projector, equality in Cauchy--Schwarz says E_lambda u and E_lambda v are linearly dependent (including the case of zero vectors).

Suppose there were distinct t1,t2 as in Section 1. Put u_i=e_x-e_ti, keep v=e_z-e_y fixed. By Section 2 applied to each switch,

R_z,t1=R_xy=R_z,t2.

Taking residues at each eigenvalue shows (E_lambda)_{z,t1}=(E_lambda)_{z,t2}. For any lambda such that E_lambda v is nonzero, its z-coordinate is

(E_lambda)_{zz}-(E_lambda)_{zy}=||E_lambda v||^2/2 > 0,

where equality of diagonal entries follows from walk-regularity (each projector is a polynomial in A). The dependence of E_lambda u_i on E_lambda v has proportionality constant uniquely determined by the z-coordinate of E_lambda u_i. But that coordinate is (E_lambda)_{zx}-(E_lambda)_{z,ti}, independent of i. Hence E_lambda u_1=E_lambda u_2, or E_lambda(e_t1-e_t2)=0.

Define P as the sum of all E_lambda with E_lambda v nonzero. Then P is an orthogonal projector commuting with A, with constant diagonal mu. Moreover

Pv=v, and P e_t1=P e_t2.

The first gives 2=||v||^2=||P e_z-P e_y||^2 <= 4 mu by the triangle inequality. The second gives 4 mu=||P(e_t1+e_t2)||^2 <= ||e_t1+e_t2||^2=2. Thus mu=1/2, and equality forces

P e_z=(e_z-e_y)/2, P e_y=(e_y-e_z)/2,
P e_t1=P e_t2=(e_t1+e_t2)/2.

For the first pair, use equality of two vectors' opposite directions and Pv=v; for the second use the norm equality in orthogonal projection. Because y,z,t1,t2 are distinct, compare the (y,t1) entry of AP and PA:

(AP)_{y,t1}=(A_y,t1+A_y,t2)/2=0,
(PA)_{y,t1}=(A_y,t1-A_z,t1)/2=-1/2.

Here both yt1 and yt2 are nonedges of G and zt1 is an edge. This contradicts AP=PA. No third common card exists.

## 4. Consequences and boundaries

Any three-card submultiset of G's deck therefore excludes every nonisomorphic rival. Any two cards of different signatures also exclude every rival. A noncomplete regular graph with at least one edge cannot be reconstructed from a singleton card, because removing an edge and inserting any genuine nonedge gives a distinct degree sequence and shares that card. Hence the claimed exact ern=2 in the mixed-signature case.

Every vertex-transitive graph is walk-regular because automorphisms preserve closed walk counts. A connected edge-transitive graph is either vertex-transitive or bipartite with two vertex orbits (the endpoints of an edge). In the second case regularity of positive degree makes the two parts have the same size. Odd closed walks vanish, and writing the adjacency matrix in blocks 0,B;B^T,0, the traces of (BB^T)^k and (B^TB)^k agree. Since each part is a vertex orbit, its diagonal entries of the even power are constant, and the equal traces and sizes give equality across parts. Thus every connected regular edge-transitive graph is covered.

For sharpness take C4. All four cards are P4, and the triangle with one pendant edge has two P4 cards (delete either triangle edge incident to the pendant's neighbor). It is nonisomorphic to C4. Thus ern=aern=3, and complete matching complements give an infinite high-degree sharp family.

This proof is entirely analytic; it makes no connectivity or edge-transitivity assumption in the main theorem. It does use walk-regularity in the diagonal identities and projection, so does not settle the unrestricted Ross Q3. The exact full distance-regular classification in full-distance-regular-agent9.md gives the sharper equality criterion within that class.

## Scope of source/priority

Ross, *2-Swappability and the Edge-Reconstruction Number of Regular Graphs*, arXiv:1503.01048v1, Q3--Q4, asks about an absolute bound and possible values for regular graphs. This companion establishes the sharp bound on the broad walk-regular subclass. A targeted public search on 2026-12-03 for walk-regular edge reconstruction and three-card reconstruction of vertex-transitive graphs found degree-associated **vertex** reconstruction results (Barrus--West 2010), not the ordinary edge-card claim proved here. This is provisional, not exhaustive priority verification. Independent review is requested.
