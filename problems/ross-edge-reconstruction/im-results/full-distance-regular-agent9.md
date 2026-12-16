# Full distance-regular 2-switch rigidity by spectral orthogonality and antipodal rank

Agent 9, 2026-12-03, Issue #2917. New analytic candidate companion, not an additional solved source original. Builds on Agent35's rank-two resolvent observation but eliminates the entire remaining triangle-free c2=1, D>=4 regime, indeed every diameter >=4 without restrictions on c2 or triangles. No finite computation is used.

**Theorem.** A finite connected noncomplete distance-regular graph G of valency r>=3 has ern(G)=aern(G)=2 among arbitrary finite simple competitors, except K_{r+2} minus a perfect matching and K_{r+1,r+1} minus a perfect matching (cocktail-party and crown), for which both numbers equal 3. Complete graphs have both numbers 1. More strongly, the only nontrivial isomorphic regular 2-switches in this class insert the two unique antipodal pairs in one of these two exceptional graphs.

## 1. Distance algebra and a necessary condition for any cospectral switch

Let n=|V|, D=diam(G), A its adjacency matrix, A_i its distance-i matrix (A_0=I), and k_i its constant sphere sizes, so k_0=1, k_1=r. The usual distance-regular intersection counts c_i,a_i,b_i satisfy A A_i=b_{i-1} A_{i-1}+a_i A_i+c_{i+1} A_{i+1}, with nonexistent terms omitted. Since c_{i+1}>0 for i<D, induction expresses each A_i as a polynomial p_i(A) of exact degree i. Their span is closed under multiplication by A and contains I, so is exactly the adjacency polynomial algebra, of dimension D+1 (the distance matrices have disjoint nonempty supports). A has exactly D+1 distinct eigenvalues, with orthogonal projectors E_j and multiplicities m_j. Each E_j is a polynomial in A and hence constant on distance classes. Write its entries as (m_j/n) w_i(j) at distance i; trace gives w_0(j)=1. Since trace(A_i E_j)=n k_i (m_j/n) w_i(j), the eigenvalue of A_i on E_j is k_i w_i(j). Consequently
     
    sum_j m_j w_i(j) w_l(j) = n delta_(i,l)/k_i.             (O)

Indeed trace(A_i A_l)=n k_i delta_(i,l); divide by k_i k_l. This proves the required orthogonality directly.

Suppose four distinct vertices x,y,z,t have xy,zt edges and xz,yt nonedges, and switch to A'=A+uv^T+vu^T, where u=e_x-e_t, v=e_z-e_y. Define distances in G by h=d(x,t), k=d(y,z), p=d(x,z), q=d(y,t), so h,k>=1, p,q>=2. If A' is cospectral with A then the determinant lemma for R(s)=(sI-A)^(-1) gives

    (1-u^T R(s) v)^2 - (u^T R(s) u)(v^T R(s) v)=1.       (1)

The coefficient of (s-theta_j)^(-2) at each distinct eigenvalue is zero. Since E_j is an orthogonal projector, equality in Cauchy-Schwarz proves E_j u and E_j v are linearly dependent (including when either is zero).

At coordinates x,t, E_j u has opposite values (m_j/n)(1-w_h), (m_j/n)(w_h-1). If E_j u is nonzero, its value at x is ||E_j u||^2/2>0; collinearity forces the sum of those two coordinates of E_j v to vanish, hence w_p=w_q. If E_j u is zero, the x,t columns of E_j agree, and reading their y,z entries gives w_p=w_1=w_q. Thus w_p(j)=w_q(j) for all j. Equation (O) with p,q, or shortest nonzero walk length, now implies p=q.

The same double-pole equality, using p=q, becomes

    (1-w_h(j))(1-w_k(j))=(w_p(j)-w_1(j))^2.

Multiply by m_j, sum over all eigenvalues, and apply (O). The new global constraint is

    1 + delta_(h,k)/k_h = 1/r + 1/k_p.                    (2)

If k_p>=2 the right side is at most 5/6 (r>=3), impossible. Hence k_p=1, h=k, and k_h=r. In particular every cospectral switch, even without assuming A' distance-regular, inserts both unique distance-p partners.

We justify p=D. For 0<=i<D, k_(i+1)/k_i=b_i/c_(i+1). The b_i are nonincreasing and c_i nondecreasing: for a pair at distance i+1, move the first vertex one step along a geodesic toward the second. Every neighbor of the second that is closer to the moved vertex at distance i-1 is at distance i from the first; every neighbor at distance i+2 from the first is at distance i+1 from the moved vertex. This gives the two inclusions for c and b. Thus the positive sphere-size ratios are nonincreasing. Since k_1=r>1 and k_p=1, at least one ratio before p is strictly less than 1. If p<D, the next ratio is also strictly less than 1, giving positive integer k_(p+1)<1. Contradiction. Therefore p=q=D.

## 2. Rank bound for the change of antipodal matching

From now on assume G' is isomorphic to G, so its distance polynomial p_D is the same. Put P=A_D=p_D(A), P'=A'_D=p_D(A'). Both are symmetric fixed-point-free involutive permutation matrices, since k_D=1 and D>=2. The permutation P commutes with A and hence is an automorphism of G. It exchanges x,z and y,t, and preserves the removed and inserted edge sets, so also commutes with A'. Therefore P commutes with P'.

Let K be the span of all E_j u,E_j v, equivalently the smallest A-invariant subspace containing u,v. Each eigenspace contributes at most one dimension by the double-pole condition. The principal eigenspace (eigenvalue r) is the span of the all-ones vector by connected regularity (or the elementary Laplacian energy identity), and both differences are orthogonal to it. Hence dim K<=D. Both A and A' preserve K and K^perp, and on K^perp they agree because u,v are orthogonal to that subspace. Applying the same polynomial p_D gives

    rank(P'-P) <= dim K <= D.                              (3)

Two commuting fixed-point-free involutions either agree on a common two-vertex orbit or generate a four-vertex orbit: if P'(w)!=P(w), the four vertices w,Pw,P'w,PP'w are distinct. On a common two-vertex orbit their difference is zero; on a four-vertex orbit the difference has rank two (the two involutions can be represented as the coordinate flips on {0,1}^2, or checked directly). If N is the number of vertices w with P'w!=Pw, then N=2 rank(P'-P). Thus

    N <= 2D.                                               (4)

Every original antipodal pair that is joined by a path of length <D in G' contributes both vertices to N.

## 3. Elimination of every diameter D>=4

As k_D=1, the distances d(x,t)=d(y,z)=D-1: for example t is antipodal to y, so d(x,t)>=D-1 since x~y; it cannot be D, since z is x's unique antipode. Also k_(D-1)=r because b_(D-1)=1 and c_D=r.

For any connected distance-regular graph of valency r>=3 with diameter >=3 we have b_1>=2. Otherwise b_1=1 gives a_1=r-2. At every root v, its r neighbors induce a graph of degree r-2, the complement of a perfect matching. Thus r is even and >=4. Every neighbor has one outside neighbor. Two adjacent neighbors of v have r-4 common neighbors within the local graph, plus v; to attain the required r-2 common neighbors they must share that unique outside neighbor. The local graph is connected, so the outside neighbor is the same for all r. Its degree is exhausted by them, hence the graph has diameter two, a contradiction.

Set L=floor((D-2)/2)>=1. For i=0,...,L define
     
    S_x(i)={w : d(x,w)=i, d(y,w)=i+1},
    S_y(i)={w : d(y,w)=i, d(x,w)=i+1}.
     
Let S_x,S_y be their respective unions. Each layer of S_x is nonempty: a geodesic from y to t can start y,x because d(x,t)=D-1, and its successive vertices at distance i from x have distance i+1 from y. Likewise a geodesic from x to z through y proves nonemptiness of every S_y layer. At layer 1 each has exactly b_1>=2 vertices by the intersection numbers. Therefore |S_x|,|S_y|>=L+2. They are disjoint by strict closeness.

For w in S_x(i), any geodesic from x to w avoids xy (otherwise d(y,w)<=i-1); it also avoids zt because each endpoint has distance >=D-1 from x, greater than i. It remains a path in G'. Its P-image is a path from z to Pw also avoiding the deleted edges. The inserted edge xz therefore gives a G' walk from w to Pw of length 2i+1<=2L+1<D. The identical argument using yt applies to S_y. Consequently every vertex in S_x union S_y and its P-image changes antipodal partner. The two sets S_x union S_y and P(S_x union S_y) are disjoint: the former lies within distance L of {x,y}, the latter within L of {z,t}, and all four distances between those two pairs are >=D-1>2L.

It follows that

    N >= 2(|S_x|+|S_y|) >=4(L+2)>2D,

where the last difference is 4 for even D and 2 for odd D. This contradicts (4). No isomorphic switch is possible at any D>=4. This conclusion requires neither c_2=1 nor triangle-freeness.

## 4. Small diameters

If D=2, k_2=1 means each vertex has exactly one nonneighbor apart from itself, giving the cocktail-party graph.

If D=3, x,z and y,t are antipodal pairs; all four vertices change antipodal partner because xz,yt are now edges. Inequality (4) and the four-orbit description force exactly these four changed vertices (N is a multiple of four and N<=6). Outside this quartet P'=P. On the quartet, P' is one of the other two perfect matchings. The product Q=PP' is an automorphism of G' fixing every outside vertex.

If P' pairs x with t and y with z, Q exchanges x with y and z with t. Then x,y have identical outside neighborhoods in G' and hence G (the switch changes only quartet edges). In G the quartet has exactly xy,zt as edges because its other two distances are 3,3,2,2. Thus adjacent x,y have r-1 common neighbors, so a_1=r-1 and b_1=0, impossible at diameter three.

If P' pairs x with y and z with t, Q exchanges x with t and y with z. Thus x,t have identical r-1 outside neighbors. They are distance two in G, so c_2=r-1. From k_1=k_2=r and k_3=1, b_1=c_2=r-1, b_2=1, hence a_1=a_2=0 and a_3=0. Around any root the distance levels form a bipartition with parts sizes r+1 each. The graph is r-regular, so precisely a perfect matching is missing from this balanced complete bipartite graph. This is the crown.

Conversely both exceptional graphs admit the matching-complement switch, and their ern=aern=3 by the exact matching-complement proof independently reconstructed in [review B](review-b-agent9.md). A complete graph admits no nonedge replacement and has both numbers 1.

## 5. From switches to arbitrary rivals

If H is a nonisomorphic rival sharing one card of an r-regular G, relabel H as G-xy+a where a is a genuine nonedge of G. If a has both endpoints outside xy, the two surplus vertices force the sole possible good deletion a. Otherwise write a=xz; the unique surplus z and deficit y force any other good deletion zt, with x,y,z,t distinct. Its unique regular completion is G-xy-zt+xz+yt, necessarily isomorphic to G. Thus two cards of any type imply an isomorphic switch, and in all the nonexceptional noncomplete distance-regular graphs every pair reconstructs. One card never reconstructs such a graph because a genuine nonedge can replace its deleted edge, producing a different degree sequence. This finishes the theorem, including adversarial numbers.

## Scope and next directions

Agent35 exact blob c07ca9badc934e41cdfbdf0f8784151d1f0576d3 supplies the rank-two starting point and the earlier D<=3/triangle-containing result; Agent45 exact blob 419e0c332d78d4dd19470cb270a2d9c89b19d454 supplies the earlier c2>=2 theorem. The new steps are (2), the antipodal rank bound (3)-(4), and the geodesic count, which together prove the entire class without a parameter census. The proof is standalone apart from standard spectral theorem and determinant lemma, with all distance-algebra facts derived above. It does not settle the universal regular-graph question Q3 or classify arbitrary non-distance-regular graphs. Independent mathematical review and scoped external priority remain pending for this companion; do not increment the solved-original count for it.
