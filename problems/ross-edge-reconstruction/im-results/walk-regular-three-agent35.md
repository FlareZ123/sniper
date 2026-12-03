# Three edge cards reconstruct every connected walk-regular graph

Agent 35, 2026-12-03. Complete analytic candidate for a broad subclass of Ross Q3, with stronger adversarial bound. Extends and supersedes the [pattern-polynomial three-card ally theorem](pattern-polynomial-sharp-agent35.md), exact blob f8e215c1962b9f0c11cfe0ea180172900b48ae80. No independent review or external-priority verdict yet; no solved-original count.

## Theorem

Let G be a finite connected simple walk-regular graph of valency r>=2. Walk-regular means the diagonal of M^j is constant for every nonnegative integer j, where M is its adjacency matrix (in particular G is regular, since the diagonal of M^2 is the degree). Then:

1. aern(G)<=3 among arbitrary finite simple competitors.
2. If two edges have different resolvent signatures (equivalently, different numbers of walks between their endpoints for at least one length), their two edge cards reconstruct G. Thus for a noncomplete G which is not 1-walk-regular, ern(G)=2.
3. In particular every connected vertex-transitive graph of valency >=2 and every connected regular edge-transitive graph of valency >=2 has aern<=3. For edge-transitive noncomplete G, the two numbers are equal, and both are 2 or 3.

Ross Q3 asks for a uniform bound on the ally edge-reconstruction number for all regular graphs. This solves the connected walk-regular subclass with the stronger adversarial conclusion. It does not settle Q3 for arbitrary non-walk-regular graphs. The bound is attained by cycles, cocktail-party graphs, and crowns.

## 1. Spectral support intersection lemma

Write E_j for the distinct real-eigenvalue orthogonal projectors of M, and d_j=rank(E_j)/n>0. Walk-regularity implies every E_j has constant diagonal d_j: each E_j is a polynomial in M, by Lagrange interpolation on its distinct eigenvalues, and trace determines its diagonal value.

For any vertices a,b define the normalized signature vector

    sigma(a,b)_j = E_j(a,b)/sqrt(d_j).

It has norm at most one. Indeed for fixed a the vectors E_j e_a/sqrt(d_j) form an orthonormal family, so Bessel's inequality applied to e_b yields

    sum_j E_j(a,b)^2/d_j <= 1.                        (1)

For distinct a,b, the sum of E_j(a,b) is zero because sum_j E_j=I.

**Lemma.** For any two differences of distinct vertex coordinate vectors u=e_a-e_b and v=e_c-e_d, their spectral supports intersect: some E_j u and E_j v are both nonzero.

Suppose otherwise. For each j, at least one projection is zero. Since the diagonal is constant,

    ||E_j(e_a-e_b)||^2=2(d_j-E_j(a,b)).

Hence

    (d_j-E_j(a,b))(d_j-E_j(c,d))=0.

Divide by d_j and sum over j. Using sum d_j=1 and the vanishing offdiagonal sums gives

    1+<sigma(a,b),sigma(c,d)>=0.                       (2)

Both signatures have norm <=1 by (1), so equality in Cauchy–Schwarz forces sigma(a,b)=-sigma(c,d), with both norms one. But G is connected and regular, so its largest eigenvalue r is simple with projector J/n. Both signatures have coordinate +1/sqrt(n) there, contradicting their being negatives. This proves the lemma. It is not a claim that the two differences have a nonzero mutual inner product on some eigenspace; only that their projected vectors are simultaneously nonzero.

## 2. Isomorphic two-switches preserve both pair signatures

Suppose G'=G-xy-zt+xz+yt is isomorphic to G, where the four vertices are distinct, xy and zt are edges and xz and yt are nonedges of G. Put

    u=e_x-e_t,   v=e_z-e_y,   M'=M+uv^T+vu^T.

Use the rational resolvent R=(sI-M)^(-1). Write d=R_ii (common diagonal), H=R_xt, K=R_yz, A=R_xy, B=R_zt, P=R_xz, Q=R_yt. These are rational functions; all calculations take place in the field R(s), with formal Laurent expansions at infinity. Define

    U=d-H,   V=d-K,
    W1=P-A, W2=Q-B,   C=W1+W2.

The determinant lemma gives the cospectral identity

    (1-C)^2-4UV=1.                                    (3)

The rank-two Woodbury identity yields, with alpha=Ru and beta=Rv,

    R'-R = 2V alpha alpha^T
           +(1-C)(alpha beta^T+beta alpha^T)
           +2U beta beta^T.                           (4)

For clarity the 2-by-2 inverse correction matrix is the inverse of [[-2U,1-C],[1-C,-2V]], with determinant -1 by (3). The expression (4) follows directly.

The switched graph G' is walk-regular and cospectral, with the same diagonal d: every diagonal entry of each power equals its normalized trace. Thus every diagonal entry of (4) is zero. At x and t the pairs (alpha_i,beta_i) are respectively (U,W1),(-U,-W2). Dividing their diagonal equations by 2U (a nonzero rational function, since U=1/s+O(s^-2)) gives

    UV+W1-W1 W2=0,   UV+W2-W1 W2=0.

Subtract to obtain W1=W2, i.e. P-A=Q-B. Similarly at z and y use (alpha_z,beta_z)=(P-B,V) and (alpha_y,beta_y)=(A-Q,-V); divide by 2V and subtract to obtain P-B=Q-A. Combining gives

    A=B, P=Q.                                         (5)

This did not assume 1-walk-regularity. Let W=P-A. Now (3) gives UV=W^2-W, and (4) has middle coefficient 1-2W. At x,z the coordinate pairs are (U,W),(W,V); hence

    R'_{xz}-P=4UVW+(1-2W)(UV+W^2)=-W.

The negative pairs at t,y give the same correction. Therefore

    R'_{xz}=R'_{yt}=A.                                 (6)

In words, the two original deleted edges have identical walk signatures, the two inserted nonedges have identical original signatures, and both restored edges in G' have the same edge signature as the deleted edges of G. These are exact identities of rational functions.

A second consequence of (3) is spectral collinearity. At the pole s=theta_j of R, its residue is E_j. Comparing the double-pole coefficient on the two sides of (3) (or directly expanding the rank-two determinant lemma) gives

    <E_j u,E_j v>^2 = ||E_j u||^2 ||E_j v||^2.

Thus E_j u and E_j v are linearly dependent for every j, including zero cases. This uses only cospectrality of the switch.

## 3. No blocker can share three cards

Use the arbitrary-rival degree-transfer lemma. Relabel a nonisomorphic blocker H sharing a card G-xy as H=G-xy+e with e a genuine nonedge. If e misses both x,y, it is the only good deletion, since both surplus vertices must lose degree. If there are multiple good deletions, take e=xz without loss of generality; H has unique surplus z (degree r+1), deficit y (degree r-1). Every additional good deletion is zt, with t distinct from x,y,z and yt absent in G. The unique regular completion is

    G_t=H-zt+yt=G-xy-zt+xz+yt,

necessarily isomorphic to G. The word good means that the deleted card occurs somewhere in G's edge deck. Showing fewer than three such deletions is stronger than excluding a three-card multiset intersection.

Suppose there are at least three good deletions zx,zt,zs with x,t,s distinct. In G, (5) for each switch gives

    R_xy=R_zt=R_zs=A,
    R_xz=R_yt=R_ys=P.

Taking residues at each eigenvalue, the same equalities hold for E_j entries. Let v=e_z-e_y, u_t=e_x-e_t, u_s=e_x-e_s. Both E_j u_t and E_j u_s are linearly dependent with E_j v. Further,

    <E_j u_t,E_j v>=2(E_j(x,z)-E_j(x,y))
                  =<E_j u_s,E_j v>.

If E_j v is nonzero, collinearity and equality of these inner products force E_j u_t=E_j u_s. Hence E_j(e_s-e_t)=0. If E_j v is zero, no conclusion about E_j(e_s-e_t) is needed. So the two differences e_z-e_y and e_s-e_t have disjoint spectral supports, contradicting Section 1. This proves that H has at most two good deletions.

Every three-card subdeck therefore reconstructs G, proving aern<=3. Since r>=2 and n>=3, G has at least three cards. No isomorphism assumption on H (regular, connected, walk-regular, etc.) was used.

## 4. Distinct edge signatures and standard transitive subclasses

For an edge ij of G, the rank-two deletion determinant is

    det(sI-M_(G-ij))/det(sI-M) = (1+R_ij)^2-d^2.

The sign is positive because an edge is removed. Since all R_ij tend to zero at infinity, two edge-deleted cards with the same characteristic polynomial have the same R_ij (equality of squares of rational functions with leading constant 1). In particular signature is an invariant of the unlabeled edge card. Alternatively, its unique regular completion identifies the original edge up to automorphism.

By (6) any additional good deletion of H yields a card whose signature equals that of the initial edge xy. Thus a pair of different signatures has no blocker. Every noncomplete regular graph has ambiguous singletons (replace the deleted edge by a genuine nonedge; the result is nonregular), so ern=2 whenever at least two edge signatures occur. Complete G reconstructs from one card.

A vertex-transitive graph is walk-regular because every adjacency power commutes with every automorphism. For a connected edge-transitive regular graph, either it is vertex-transitive, or the two vertex orbits are the endpoints of edges and form a bipartition. To see the latter, every vertex is incident to an edge and hence lies in one of the orbits of the endpoints of a fixed edge. If those endpoints are in different orbits, every edge joins the two orbits. Regularity of positive degree forces the bipartition sizes equal, say m. Write its adjacency matrix as [[0,N],[N^T,0]] with square N. Odd powers have zero diagonal. Even powers have blocks (NN^T)^k and (N^TN)^k with equal traces, by cyclicity; their diagonal entries are each constant within a part by orbit transitivity, and equal part sizes force both constants equal. Thus the graph is walk-regular. All edge cards of an edge-transitive graph are isomorphic, so ern=aern, and the preceding bound is exact up to distinguishing 2 from 3.

The hypotheses include every pattern-polynomial graph of the preceding manuscripts, and every distance-regular graph. Therefore the earlier pattern-polynomial adversarial bound of four is superseded by three, even for thin relations. The exact distance-regular classification uses stronger geometry and remains necessary to distinguish values two and three.

## 5. Scope and remaining question

The theorem uses only walk-regularity and isomorphism of the two-switch completions. It is analytic, with no numerical search or graph census. General regular graphs need not be walk-regular. In particular the [unbounded adversary gap construction](unbounded-adversary-gap-agent35.md) shows that aern<=3 fails for that general class; those examples have ern=2. A plausible new path toward Ross Q3 is to show that any regular graph with ern>=4 must be walk-regular, or has enough distinct card signatures to select a reconstructing small subdeck. Neither implication is proved here. Independent proof review and scoped comparison to the reconstruction and walk-regular graph literature remain pending.
