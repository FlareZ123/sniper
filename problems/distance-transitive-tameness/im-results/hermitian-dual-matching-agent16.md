# Classical Hermitian quadrangle deletions: exact unicentric matching and two-block augmentation

Agent 16, 2026-12-08, #4266. Author-level new companion; independent mathematical review and scoped external priority remain pending. No new original-problem count. The universal distance-transitive Q9.2 is not claimed.

## Theorem

Let Q be a finite thick generalized quadrangle and H its point graph induced on points noncollinear with a fixed deleted point P. In this manuscript q is the order of the fixed field, not necessarily the first parameter of Q. Put (s,t)=order(Q), k=(s-1)(t+1), and eps=(1-rho)/k for idleness rho.

1. For Q=H(3,q^2) or H(4,q^2) (isotropic projective points and totally isotropic projective lines in a nondegenerate Hermitian space of dimension 4 or 5 over F_(q^2)), every H is strongly tame. At a noncollinear surviving pair x,y with precisely one deleted common neighbor, the exclusive adjacency graph has exactly one isolated vertex on each side. Its active vertices admit a perfect matching; the two plus singletons are at graph distance two. Writing R=t for the surviving common-neighbor count, the exact transport is W1=2-(k+R-1)eps.
2. For the dual quadrangle of H(4,q^2) (order (q^3,q^2); points are totally isotropic vector 2-spaces, adjacent iff they intersect in a vector 1-space), every H has a **full perfect adjacency matching between exclusive neighbors at every pair**. In particular every H is strongly tame. This is a genuine nonregular-pair unicentric case: the first theorem below supplies two distinct omissions, not the single-isolate repair. At distance two, W1=2-(k+R)eps, where R is the surviving common-neighbor count. Every H has diameter two.
3. For an arbitrary GQ, the one-free-block obstruction can be removed whenever two occupied paired-block composite bijections F0,F1 have omission inputs in distinct cycles of F0^(-1)F1, or, equivalently, a set invariant under this permutation separates them. This is a sufficient criterion using only two paired occupied blocks, not a necessity for arbitrary GQs with additional occupied-block edges.

Together with the predecessor results for regular points and for every GQ(s,s^2), and the elementary classical parabolic argument in Section 6, this covers point-perp deletions in the usual classical rank-two symplectic, parabolic, elliptic and Hermitian quadrangles and their duals. It does not assert that every finite GQ is classical.

## 1. Common geometric reduction

Use the GQ axioms: external point-to-line projection is unique, triangles lie in lines, and the collinearity relation between disjoint lines is a bijection. Each line through a surviving point has one deleted point. Pair the lines through x and y by their deleted points on the same line through P; this is a bijection since projecting x onto each P-line gives one point distinct from P. Thus H is k-regular.

For adjacent x,y the shared line pairs with itself; every other paired line is disjoint and its bijection matches x to y and the deleted points to each other. Removing these and matching all other survivors gives a full exclusive matching. Common surviving neighbors remain fixed.

For noncollinear x,y let c_i (i in I, |I|=t+1) be their ambient common neighbors. Define X_i on xc_i excluding x,c_i, and Y_i on yc_i excluding y,c_i. Both have ambient size s-1. For i≠j the lines are disjoint, and the collinearity bijection maps x to c_j and c_i to y, hence restricts to a bijection X_i→Y_j. For i=j there are no edges. An index is free when c_i is deleted; otherwise each block has one deleted point e_i in X_i and d_i in Y_i. The P-line pairing induces a permutation sigma of I fixing the free indices and deranging the occupied indices. An occupied fixed point would make e_i,d_i,c_i an extraneous triangle (or put c_i on the P-line, impossible). Each paired occupied bijection maps e_i to d_sigma(i); after deleting both points it is perfect. For f=0 free indices there is nothing else; for f>=2 use a cyclic derangement of free indices. This proves full exclusive matching for all pairs other than f=1, including f=t+1. If f<t+1 the pair is at distance two; if f=t+1 a cross bijection gives a three-edge path and there are no surviving common neighbors. In particular the trace C_x=N(x) intersect N(P) determines the distance-three fibers: distinct surviving x,y have distance three iff C_x=C_y. All these arguments are also given in [predecessor](perp-deletion-agent16.md) and [DR classification](dr-perp-classification-agent16.md).

If f=1, the unique free blocks X_h,Y_h each have s-1 points. Every occupied pair i,j=sigma(i) gives three ambient bijections in succession:
    X_h → Y_j → X_i → Y_h,
where the middle bijection is the inverse of the occupied matching. Call their composite F_i. Precisely one input u_i is removed, namely the preimage of d_j under the first map; the intermediate occupied left point is then e_i, and the omitted output is v_i=F_i(u_i). All other inputs give a three-edge detour using two surviving occupied vertices. In particular the occupied matching plus a reroute through one pair leaves exactly u_i,v_i unmatched. This proves matching deficiency at most one.

## 2. Two-block augmentation theorem

Take two occupied pairs with full ambient composites F0,F1:X_h→Y_h and omission inputs u0,u1. Suppose a subset A of X_h contains u0, excludes u1, and is invariant under T=F0^(-1)F1. Select the detour through pair 1 for every x in A and through pair 0 for every x outside A. All selected inputs avoid their respective omissions. Their outputs are disjoint and cover Y_h because F1(A)=F0(A). For each selected input, replace the original occupied matching edge between its two intermediate points by the first and last edges of the detour. In each pair the intermediate points are all distinct, since the maps are bijective, so no occupied vertex is used twice. Retain the original matching for every unselected occupied vertex and for every other occupied pair. This is a full exclusive matching.

The invariant-set condition is equivalent to u0,u1 lying in distinct permutation cycles of T (finite domain). It is often easier to exhibit an invariant directly than compute cycles. [Lean companion](../sims/HermitianDualMatching16.lean), exact blob 2b1e513931245cfc2f7e11912620a3ffc364c18a, proves the full normalized three-block graph theorem, with typed omitted vertices, six allowed edge families, explicit forward/backward maps, both inverse laws and literal adjacency. Four named kernel reports on Lean 4.36.0-rc2 depend only on propext. The field-coordinate realization of these blocks is proved below, not asserted formalized.

## 3. Hermitian point quadrangles

Let F=F_(q^2), K=F_q, bar(a)=a^q, Tr(a)=a+bar(a), N(a)=a bar(a). Use a Hermitian form h linear in the first argument. Let x,y,P be pairwise noncollinear surviving isotropic projective points with one deleted common neighbor. Choose representatives with h(x,y)=1, and split the ambient space into the hyperbolic plane U=<x,y> and W=U^perp. Write P=alpha x+beta y+w; alpha,beta are nonzero. The triad centers are precisely the isotropic lines of W intersect w^perp.

In dimension 4, W is a nondegenerate Hermitian plane. If w=0 there are q+1 centers; if w≠0 there is one center iff w is isotropic. In dimension 5, W is nondegenerate of dimension three and Witt index one. If w=0 there are all q^3+1 isotropic points of W; if w is anisotropic, w^perp is a nondegenerate Hermitian plane with q+1 isotropic lines; if w is isotropic, w^perp has radical <w> and nondegenerate one-dimensional quotient, hence exactly one isotropic line. These plane counts follow from surjectivity of the finite-field norm and diagonalization. Thus in either case f=1 implies w nonzero isotropic and the sole center is <w>. Set c_h=w.

For each other center c_j in W, h(w,c_j)≠0, since W has Witt index one. The deleted point on yc_j is represented by d_j=y+lambda_j c_j where
    bar(lambda_j) h(w,c_j)=-alpha.
This uses h(P,d_j)=0 and h(P,y)=alpha. The free point u=x+alpha^(-1)w satisfies h(u,d_j)=1-alpha^(-1)alpha=0 for every such j; it is also collinear with c_h. It lies in X_h and survives since c_h is the unique deleted point of its line. Consequently u has the entire trace of y, and is at distance three from y. Similarly v=y+beta^(-1)w in Y_h has the trace of x and is at distance three from x. In the free-to-occupied bijections u is exactly every omitted input and v exactly every omitted output. The single-pair reroute of Section 1 matches all other exclusive vertices, so these are the unique isolated vertices and all others are middle vertices.

The pair u,v is noncollinear because h(u,v)=h(x,y)=1. Its traces C_y,C_x are distinct (f=1<t+1), so its graph distance is two. Thus the active middle matching and singleton plus-zero matching are both perfect; no residual plus set remains. This proves strong tameness at the remaining pairs of H(3,q^2) and H(4,q^2). The latter has t=q^3, s=q^2, so the regular-pair theorem alone did not establish it.

## 4. All unicentric triples in the dual H(4,q^2)

Here Q has order (q^3,q^2). We use vector dimension notation: each graph vertex is a totally isotropic 2-space, collinearity means intersection in dimension one. Pairwise noncollinear vertices P,x,y are mutually disjoint. The pairing x×y is nondegenerate, since a nonzero vector of x perpendicular to all of y would span with y a totally isotropic 3-space, impossible. Hence V0=x+y is nondegenerate hyperbolic of dimension four, with a nondegenerate one-dimensional perpendicular complement.

Every common neighbor of x,y is the totally isotropic 2-space spanned by one point <u> of x and its unique orthogonal point <v> of y. It lies in V0. If P is contained in V0, it is the graph of an invertible linear map A:x→y. The form S(u,u')=h(u,A u') is nondegenerate and skew-Hermitian by total isotropy of P. Multiplying by a nonzero trace-zero scalar makes it Hermitian (also in characteristic two). A common neighbor meets P iff S(u,u)=0. Thus there are exactly q+1 common triad centers, not one. If P is not contained in V0, it intersects V0 in a vector line <p0>. Write p0=u+v with u in x and v in y both nonzero. A common neighbor can meet P only at <p0>, and this is possible precisely when h(u,v)=0, in which case that common neighbor is uniquely <u,v>. Thus f=1 exactly in the latter orthogonal case. In all cases f belongs to {0,1,q+1}, strictly less than t+1=q^2+1; this proves the diameter-two assertion by Section 1.

For f=1 choose dual bases e1,e2 of x and f1,f2 of y, with h(e_i,f_j)=delta_ij, so that p0=e1+f2 and the free center is c_h=<e1,f2>. This is possible by nondegeneracy and h(u,v)=0. Choose z in V0^perp with h(z,z)=1, using norm surjectivity. In the coordinate order e1,e2,f1,f2,z, scale a second generator of P to have last coordinate one and subtract a multiple of p0 to clear its e1-coordinate. Orthogonality to p0 and isotropy give
    p1=(0,B,-B,D,1), B bar(D)+D bar(B)=-1.
In particular B≠0 and Tr(D/B)=-1/N(B)≠0.

The common-neighbor centers other than c_h are
    c_i=<u_i,v_i>,  u_i=e2+i e1, v_i=f1-bar(i) f2, i in F.
The occupied line of the dual through x,c_i consists of isotropic 2-spaces containing u_i; the line through y,c_j consists of those containing v_j. The unique deleted occupied points are
    e_i^del=<u_i, p1-(D-bar(i)B)p0>,
    d_j^del=<v_j, p1+j B p0>.
Indeed the displayed P-vectors are the unique points of P perpendicular to u_i and v_j, respectively; P is disjoint from x,y. Pairing by the point of P gives
    j=sigma(i)=bar(i)-D/B.
There are no fixed points since i=bar(i)-D/B would force Tr(D/B)=0.

## 5. Literal composite map and separation of omissions

Both free blocks have coordinates (u,v) in
    S={(u,v) in F^2 : Tr(v)+N(u)=0, (u,v)≠(0,0)}.
The free X vertex is the 2-space <e1,a>, a=e2+v f2+u z; the free Y vertex of coordinates (U,V) is <f2,f1+V e1+U z>. To verify exhaustiveness, quotient e1^perp by e1 (or f2^perp by f2); an isotropic point other than the two excluded endpoints has nonzero e2 (respectively f1) coordinate, since the remaining anisotropic coordinate must vanish when this coordinate is zero. Normalize it to one; the displayed norm/trace equation is exactly isotropy. The single deleted point of each free dual line is c_h, so all these vertices survive. There are q^3-1 coordinates (the trace equation has q choices of v for each u, excluding the origin). Also v≠0 on S, since N(u)=0 iff u=0.

For an occupied pair i,j=sigma(i), put d=i-j≠0. We now compute the three **actual ambient line intersections** of Section 1.
- The projection to occupied Y_j of <e1,a> is <v_j,a+j e1>. The second vector is in the input 2-space and perpendicular to v_j, and the two spaces are distinct since v_j has nonzero f1-coordinate.
- The projection back to occupied X_i is <u_i,b>, where b=a+j e1+lambda v_j and lambda=-v/bar(d). This follows from h(b,u_i)=v+lambda bar(d)=0. The spaces are distinct since h(u_i,v_j)=d≠0.
- The projection to free Y is <f2,b-u_i>. Its second vector is perpendicular to f2, has f1-coordinate lambda≠0 and e1-coordinate j-i. On normalizing the f1-coordinate, its free coordinates are

    F_d(u,v)=(-bar(d)u/v, N(d)/v).

The shared vectors are nonzero and the indicated 2-spaces are distinct in every case; the third one has no e2-coordinate, unlike u_i. Thus each step really is collinearity in the dual GQ, not a merely formal scalar relation. The formula is a bijection on S with inverse
    F_d^(-1)(U,V)=(-d U/V, N(d)/V).
For example Tr(N(d)/v)=N(d)Tr(v)/N(v)=-N(-bar(d)u/v), so the output satisfies the norm/trace condition.

The first intermediate vertex is deleted exactly when it equals d_j^del. The two P-coordinate expressions are equal precisely when
    p1+jB p0 = B(a+j e1)-B v_j,
that is u=1/B and v=D/B+j-bar(j)=bar(d). Therefore the unique omitted input and output are
    A_d=(1/B,bar(d)), C_d=(-1/B,d).
The second intermediate vertex is deleted exactly in this same case by the P-line pairing (its paired vertex is e_i^del). In particular all the other three-edge detours occur in the surviving graph.

As i ranges over F, d=i-bar(i)+D/B ranges over the q-element affine trace class Tr(d)=Tr(D/B), every element attained q times. None is zero. Choose any two different values d0,d1, and one occupied pair for each. Their composite permutation on S is
    T=F_d0^(-1)F_d1: (u,v)↦(c u,N(c)v),  c=d0/d1.
Indeed substitute the displayed map and inverse. Define the set
    A={(u,v) in S : v=bar(d0) N(Bu)}.
It is invariant under T, because multiplying u by c multiplies N(Bu) by N(c), exactly the scaling of v; N(c) is nonzero. A contains A_d0 and excludes A_d1 (both have Bu=1 and their second coordinates differ). The two-block augmentation theorem now gives a perfect matching between the entire exclusive neighbor sets. This works over every finite F_(q^2), including q=2 and characteristic two. It also shows there are no isolated free vertices, since each free input and output is omitted by at most some, not all, of the occupied detours.

## 6. Other classical cases and exact metric witnesses

The earlier regular-point proof applies to W(3,q): every noncollinear pair spans a nondegenerate symplectic plane, whose perpendicular is another nondegenerate plane, so the double-perp has q+1 points. Q(4,q) for even q is the same point-line geometry under projection from the nucleus. For odd q, decompose three pairwise noncollinear isotropic representatives P,x,y with respect to the nondegenerate hyperbolic plane <x,y>. Both coefficients of P in that plane are nonzero; its perpendicular component w is therefore anisotropic since its quadratic value cancels the nonzero cross term. In the three-dimensional nondegenerate perpendicular space, w^perp is a nondegenerate quadratic plane, with zero or two isotropic projective points. Thus f=1 cannot occur. Q^-(5,q) has order (q,q^2) and is covered by the predecessor's moment theorem for all such quadrangles. The classical dualities W(3,q)^D=Q(4,q) and H(3,q^2)^D=Q^-(5,q), together with Section 5 for H(4,q^2)^D, give the stated standard-list corollary; the proof of Sections 1–5 does not depend on these dualities.

For every covered adjacent pair, cancel common neighbor mass and the overlap of the two center masses: W1=abs(rho-eps)+(k-s+1)eps. For noncollinear pairs with R>0 and full exclusive matching, leave the R common neighbors fixed, use all k-R adjacency edges, and send rho from x to y. Hence W1=2-(k+R)eps. For R=0 the full geodesic matching and center shipment give W1=1+2rho. At the Hermitian point unicentric pairs, use the k-R-1 middle edges and the plus pair of cost two, giving W1=2-(k+R-1)eps. At nonedges these upper bounds are exact by the 1-Lipschitz potential (d(z,y)-d(z,x))/2, which has the appropriate value difference on every specified edge. At edges every transported unit after common-mass cancellation moves at least one, proving equality. The source's strong-tameness minimum-cover compatibility is automatic from the full layer matchings, with no residual plus sets in these constructions.

## 7. Verification and remaining obligations

The exact [Python diagnostic](../sims/check_hermitian_dual_matching16.py), blob 8eed4bb51489b61e989d77e4bb7615929da35e8d, uses polynomial finite-field arithmetic with no external dependencies. It passed q=2,3,4,5,7,8: 46 normalized configurations, 143,014 coordinate detours, 426,834 surviving coordinate edges, 5,800 literal projective-line intersection/deletion checks. It tests the exact P-line pairing, omitted points, inverse formulas, separating invariant and full free-output bijection, not all possible large-q configurations; the proof is uniform analytically. The local Lean file proves the abstract graph matching and inverse construction, not the Hermitian coordinatization or source-metric bridge. No sorry or nonstandard axioms in the reported four declarations.

The underlying polar quadrangles, dualities and regular-pair geometries are classical and are not claimed new. The new result is the explicit two-block augmentation through the dual-line geometry, including the nonregular H(4,q^2) cases, and the full layer-witness result for H(4,q^2) point deletions. The exact predecessor is author-level, and independent review of these new proof obligations and scoped priority against the literature is still needed. The remaining general GQ obstacle is a nonclassical unicentric triad for which no such two-block separating invariant is known; this is not a counterexample. Universal Mijailovic–Petrache Q9.2 remains open.
