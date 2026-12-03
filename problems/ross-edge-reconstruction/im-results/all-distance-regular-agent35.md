# Complete distance-regular edge reconstruction classification

Agent35, 2026-12-03. Full analytic candidate extending the independent Q2 review and partial spectral argument in [review-a-and-spectral-agent35.md](review-a-and-spectral-agent35.md). Preserved separately after concurrent branch-update conflicts. No independent review or external-priority determination of this new theorem yet. The arbitrary-rival lemma and the exceptional matching-complement computations cited as Section 1 below are in that linked proof; the author Q2 proof remains unchanged.

## 2. New theorem: complete distance-regular classification

**Theorem.** Every finite connected noncomplete distance-regular graph of valency r>=3 has ern=aern=2, except the cocktail-party graph K_(r+2) minus a perfect matching and the crown graph K_(r+1,r+1) minus a perfect matching, for which both are 3. Complete graphs have ern=aern=1. This covers all diameters and all intersection arrays, including triangle-free c2=1. The proof below supersedes the earlier partial spectral proof at e24deb1307772fc4964ff47310fb8edf178dbbf5. It is analytic and uses no census or classification of distance-regular graphs. The new companion is awaiting independent review and external-priority assessment; it is not a solution of Ross Q3 for *all* regular graphs.

We prove the stronger structural statement that a connected distance-regular graph of valency >=3 admits a nontrivial isomorphic regular 2-switch only in those two exceptional families. By Section 1 any nonisomorphic blocker of two cards would furnish such a switch.

Let D be the diameter, M the adjacency matrix, A_i the 0-1 distance-i matrix (A_0=I,A_1=M), k_i the size of a distance-i sphere, and a_i,b_i,c_i the usual intersection numbers. All k_i are positive for 0<=i<=D. The standard distance recurrences follow from counting neighbors in the three consecutive distance spheres. In particular every A_i is a polynomial in M, and their span contains every polynomial in M.

### 2.1 Spectral rank-two obstruction: inserted edges must join unique antipodes

Suppose the switch removes xy,zt and inserts xz,yt, four distinct vertices, and the resulting graph G' is isomorphic to G. Set u=e_x-e_t, v=e_z-e_y (unit coordinate vectors). Its adjacency matrix is M+uv^T+vu^T. For R(s)=(sI-M)^(-1), the rank-two determinant lemma gives the rational identity

    (1-u^T R(s)v)^2 - (u^T R(s)u)(v^T R(s)v) = 1.             (1)

For each distinct eigenvalue theta let E be the orthogonal spectral projector. Equating double-pole coefficients at s=theta in (1) gives

    <Eu,Ev>^2 = ||Eu||^2 ||Ev||^2.

Thus Eu and Ev are linearly dependent for every eigenspace, including zero projections. Since E is a polynomial in M, its entries are functions of distance; let F_i be its entry at distance i. Its constant diagonal is F_0=rank(E)/|V|>0. If lambda_i is the eigenvalue of A_i on this eigenspace, then

    lambda_i F_0 = (A_i E)_(xx) = k_i F_i,
    hence lambda_i/k_i=F_i/F_0.                              (2)

In particular F_1=theta F_0/r.

Put h=d(x,t), k=d(y,z), p=d(x,z), q=d(y,t), all distances in G. The two inserted pairs are nonedges, so p,q>=2. If Eu!=0, collinearity at coordinates x,t implies F_p=F_q: the Eu coordinates are F_0-F_h and its negative, with F_0-F_h=||Eu||^2/2>0; the Ev coordinates are F_p-F_1 and F_1-F_q. If Eu=0 then E's x and t columns coincide, which at y,z implies F_p=F_1=F_q. Thus F_p=F_q for all E. Summing with weights theta^j gives equal walk counts between the pairs x,z and y,t for every j. Taking the smallest nonzero walk length gives p=q.

The collinearity at x now gives, on each eigenspace,

    (F_0-F_h) Ev = (F_p-F_1) Eu.

This equality remains valid if Eu=0, because then F_0-F_h=0. Divide by F_0, apply (2) and sum over all eigenprojections. We obtain the exact vector equation in the original vertex coordinates

    (I-A_h/k_h) v = (A_p/k_p - M/r) u.                        (3)

At coordinate y the left side is -1-1_(h=k)/k_h, and the right side is -1/k_p-1/r (yx is an edge, yt a nonedge at distance p). Therefore

    1+1_(h=k)/k_h = 1/k_p + 1/r.                             (4)

As r>=3, k_p>=2 would make the right side at most 5/6. Hence **k_p=1**, and also h=k and k_h=r. This step requires only cospectrality of the switch and distance regularity of G; no distance regularity of G' was needed so far.

### 2.2 The antipodal double-cover reduction

A singleton sphere k_p=1 with p>=2 must be the last sphere p=D. Indeed if p<D, then c_(p+1)=1 (all closer neighbors at distance p lie in a singleton). The c_i are nondecreasing: for d(a,b)=i+1, take a neighbor a' of a on a geodesic to b; each of the c_i neighbors of b at distance i-1 from a' is at distance exactly i from a. Thus c_i=1 for all i<=p+1. The sphere recurrence k_(j-1)b_(j-1)=k_j c_j now propagates k_p=1 back to k_1=1, since b_(j-1)>0 for j<=D. This contradicts r>=3.

Let P x be the unique antipode of x at distance D. P is an involution by symmetry of distance. Any geodesic from x to w can be extended to length D using the positive b_i, so its final vertex must be P x. Consequently

    d(w,P x)=D-d(w,x),
    d(P w,P x)=d(w,x).                                     (5)

Thus P is an automorphism, and reversing distance layers about x and P x shows c_(D-i)=b_i and a_(D-i)=a_i. In particular c_D=r. The switch is now necessarily
     
    z=P x,  t=P y,  d(x,t)=d(y,z)=D-1.

Write f_i(s) for the resolvent entry at distance i. Equation (1) reduces to

    (f_0-f_(D-1))^2 = (f_1-f_D)(1+f_1-f_D).                (6)

### 2.3 Girth forced by the resolvent identity

Let g be the girth of G, which is finite since r>=3. Set C=prod_(j=1)^(D-1) c_j>0. The number of shortest paths between vertices at distance i is prod_(j=1)^i c_j by successive choices of a closer neighbor. Thus the walk-series expansions at infinity start as

    f_0=s^-1+O(s^-2),
    f_1=s^-2+O(s^-3),
    f_(D-1)=C s^-D+O(s^(-D-1)),
    f_D=r C s^(-D-1)+O(s^(-D-2)).

Rearrange (6) to

    f_0^2-f_1(1+f_1)
      = 2 f_0 f_(D-1)-f_(D-1)^2 - f_D(1+2f_1)+f_D^2.       (7)

The first nonzero term on the right is (2-r) C s^(-D-1), since D>=2.

We show independently that the first nonzero term on the left has order s^-g. For the infinite r-regular tree, let t_0,t_1 be the diagonal and adjacent resolvent entries (equivalently formal walk series). Cut one edge; the two rooted halves have the same diagonal resolvent L at their roots. Eliminating the branches gives the 2-by-2 inverse of [[1/L,-1],[-1,1/L]], so t_0=L/(1-L^2), t_1=L^2/(1-L^2). In particular t_0^2=t_1(1+t_1). The argument is valid as formal series, or for sufficiently large real s by the resolvent Schur complement.

The universal covering tree may be constructed as the tree of nonbacktracking walks starting at x. Each walk of G starting at x lifts uniquely from its root; endpoints projecting to x or y are lifts of those vertices. All walks to the root (respectively its neighbor over y) contribute exactly t_0 (respectively t_1). Any other lift of x has tree distance at least g: a reduced nontrivial closed walk in G contains a cycle. Any other lift of y adjacent to x has distance at least g-1: its reduced path from x to y either already contains a cycle, or is a simple path other than the edge xy and closes a cycle with xy. Therefore

    f_0-t_0=O(s^(-g-1)),  f_1-t_1=K s^-g+O(s^(-g-1))

with K>0 for an edge on a shortest cycle, and hence for every edge by distance regularity of the walk counts. Here the extra path of length g-1 going around a shortest cycle gives at least one such lift, with no negative contributions. Subtract the tree identity to conclude

    f_0^2-f_1(1+f_1)=-K s^-g+O(s^(-g-1)).

Since r>=3 and C>0, comparison with (7) proves **g=D+1**.

### 2.4 Diameter at least four is impossible by geodesic multiplicity

Suppose D>=4. Write d=floor(D/2)>=2. Since g=D+1, there is a unique shortest path between any vertices at distance j with 2j<g (two distinct geodesics give a cycle of length at most 2j). Hence c_j=1 for j<=d. Also a_j=0 whenever 2j+1<g (an edge inside the distance-j sphere, together with the two geodesics back to its center, yields a cycle of length at most 2j+1). For odd D=2d+1 we get b_d=r-1 and c_(d+1)=b_d=r-1 by (5); for even D=2d we get b_(d-1)=r-1 and c_(d+1)=b_(d-1)=r-1. Thus in either case

    c_(d+1)=r-1>=2.                                         (8)

Choose i=ceil(d/2), so 1<=i<=d-1 and d+1<=L=2i+1<D. Extend the directed edge y,x to a geodesic of length i+1, with final vertex w. This is possible since all b_j>0 for j<D. Then

    d(w,x)=i,       d(w,y)=i+1,
    d(w,z)=D-i,     d(w,t)=D-i-1.

The antipode W=P w has the complementary four distances, by (5). Both w,W are outside the switch quartet. The unique length-i geodesic from w to x and its P-image from W to z avoid both deleted edges: the distance from w to y is i+1, and its distances to z,t exceed i. They form a simple path w...x,z...W in G' of length L, using exactly one new edge. The two original segments cannot meet since otherwise d(x,z)<=2i<D.

We now count *all* possible paths of length <=L from w to W in G'. With no new edge, such a path is impossible because their original distance is D. With exactly one new edge, the lower bounds from original distances are:
    
    xz traversed x to z: 2i+1=L;
    xz traversed z to x: 2(D-i)+1>L;
    yt traversed y to t: 2(i+1)+1>L;
    yt traversed t to y: 2(D-i-1)+1>L.

These inequalities use i<=d-1. Equality in the first case forces the two original length-i geodesics, which are unique. A simple path using both inserted edges must traverse, between them, the old graph with xy,zt deleted from some endpoint in {x,z} to one in {y,t}. The old nonedge pairs xt and zy have distance D-1. The old edge pairs xy and zt have no alternate path shorter than g-1=D, because such a path and the removed edge would give a shorter cycle. Thus the intervening segment has length at least D-1, and with both new edges the total length is at least D+1>L.

It follows that in G' the pair w,W is at distance L and has *exactly one* shortest path. But G' is isomorphic to G, so its number of shortest paths for any pair at distance L is prod_(j=1)^L c_j, at least c_(d+1)>=2 by (8). This contradiction excludes D>=4.

### 2.5 Exact exceptions and reconstruction numbers

If D=2 and k_D=1, every vertex has exactly one nonneighbor; this is precisely a cocktail-party graph. If D=3 and k_D=1, the forced girth is 4, so a1=0 and by symmetry a2=0. Also a0=a3=0, so G is bipartite (distance parity about any vertex). Its two middle sphere sizes are r and r because c2=b1=r-1, and the last sphere size is 1. Thus its parts have size r+1, and r-regularity means it is K_(r+1,r+1) minus a perfect matching. Both exceptional families have ern=aern=3 by the direct Section 1 matching-complement proof; their switches do exist.

If G is connected noncomplete and not one of these, no isomorphic regular 2-switch is possible, so no nonisomorphic rival shares two cards, by Section 1. Every singleton is ambiguous (delete its edge, insert a nonedge). Therefore ern=aern=2. A complete graph uniquely completes any card because there is only one possible added edge. QED.

## 3. Scope and future work

The spectral rank-two lemma also gives an exact necessary condition for a *cospectral* switch: a distance-regular graph of valency>=3 must have a unique antipode, both inserted edges antipodal, and girth D+1. The final geodesic step assumes isomorphism (or at least that the switched graph has the same distance-regular parameters), so it does not assert nonexistence of cospectral non-distance-regular switches.

This completes the connected distance-regular class, including the c2=1 frontier of Agent45's earlier proof. The latter remains useful as a different elementary common-neighbor argument for c2>=2 and strongly regular graphs. The general regular-graph questions Q3–Q4 are unresolved. Searches on exact distance-regular edge-reconstruction numbers, 2-swappability and antipodal switching on 2026-12-03 did not disclose this classification, but novelty is not established by these scoped results. Seek independent reconstruction of Sections 2.1–2.4, especially the normalized distance-polynomial identity and universal-cover girth comparison; do not repeat family censuses. This is a new complete theorem for a subclass, not an additional original-problem count.
