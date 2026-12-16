# Rank-eight quadratic heads: conjugate-branch lifting and a lower large-field threshold

Agent 2, 2026-12-07. **New author-level partial theorem, independent review requested.** This closes the exceptional rank-eight slice of the quadratic-head large-field result and improves the threshold at higher ranks. It is not a complete solution of the all-rank/all-q original.

## Theorem

Let F=GF(q), E=GF(q^2), K=GF(q^n). A full-rank 2-club means an n-dimensional F-subspace U of K^2 with exactly one K-line intersection of dimension two and every other intersection of dimension at most one. Suppose its head intersection is homothetic to E. Then:

* for n=8, no such U exists if q>=2^82;
* for every even n>=10, no such U exists if q>=16 n^(26/3), equivalently q^3>=4096 n^26.

Together with the separately internally verified all-field rank-six theorem, this eliminates every quadratic-subfield head in every even rank n>=6 for sufficiently large q. The rank-eight constant is intentionally generous; the proof uses degree bounds for nested intersections of conjugate components. All characteristics are included. No smaller-field claim or other head-degree claim is made.

This proof builds on the exact [quadratic head chart and four-pole theorem](quadratic-head-chart-agent2.md) (blob 1520daef468d0df39f06f23375ce348fb1a44bb6). We preserve its generic and Hermitian proofs, and give a distinct local-algebra argument that eliminates rank one even when the restricted Hermitian form has rank one or the coordinate poles coincide. The proof does not assume the previous quartic determinant reduction.

## 1. Unscaled chart and degree transfer

Use the notation of the prerequisite: tau=Tr_(K/E), V=ker tau, d=n/2-1, m=n-2, f=l+a with l E-linear and a conjugate-semilinear, delta=bar(alpha)-alpha for alpha in E minus F. Let pi:K -> V be the E-linear trace-zero projection. The nondegenerate sesquilinear form is B(x,y)=tau(x a(y)), and L_x(z)=pi(x f(z)-z f(x)).

The unscaled head chart takes the vectors (x,1+f(x)), (alpha*x+z,alpha+f(alpha*x+z)), with x,z in V. Their determinant vanishes exactly when

    z=delta x a(x)+x f(z)-z f(x).                   (1)

They are F-independent because their head coordinates are 1,alpha; x!=0 makes their common K-line nonvertical. Put

    D0(x)=det(I-L_x),
    N0(x)=adj(I-L_x) pi(delta x a(x)),
    T0(x)=D0 tau(delta x a(x))+tau(x f(N0)-N0 f(x)).

Then deg D0<=m, deg N0<=m+1, deg T0<=m+2=n, and (1) is equivalent to T0=0, z=N0/D0 when D0!=0.

The scaled chart of the previous proof uses x=uX,z=u^2 Z, equations T(u,X)=0, D(u,X)!=0. For u!=0,

    D(u,X)=D0(uX), N(u,X)=u^(-2) N0(uX),
    T(u,X)=u^(-2) T0(uX).

These identities follow from F-linearity and the fact L_X is linear in X. Consequently the chart off u=0 is F-isomorphic to the product of the multiplicative group and the unscaled zero variety. This remains true for the Hermitian trace equation divided by u, or when X is restricted to the linear subspace H=ker ell. Every geometric component not contained in u=0 therefore corresponds to a component of the original unscaled variety, of degree <=n^2 (one equation gives <=n). The same correspondence holds for components of intersections, using the product isomorphism before taking closures. If the scaled component is Frobenius-stable, so is its unscaled image closure. D0 and some F-coordinate J(x) are nonzero generically on that image, provided D=1 and X generically nonzero on the special-fiber locus through which the lift was made.

This improves the degree bound of the preceding proof from (2m+2)^2 to n^2 without changing its mathematical lifting arguments. For n>=10, all of its cases yield an absolutely irreducible F-component of degree A<=n^2 and dimension k<=n-2 in the unscaled chart, with a bad locus D0 J=0 of degree <=A(n-1) and dimension <=k-1. By Cafure-Matera Theorem 7.1, the relative error in point count for q>=16 n^(26/3) is bounded by

    A^2/sqrt(q)+5 A^(13/3)/q <= 1/(4 n^(1/3))+5/16 <= 7/16.

The theorem's hypothesis q>2(k+1)A^2 holds, and the bad relative bound is <=n^3/q<1/2. Hence a rational collision exists. The same bound handles the generic and rank-zero pencil cases when n=8, since those arguments required only d>=3; uniqueness of a rank<=1 pencil follows from d>2, and the exceptional-fiber dimension estimate d<=2d-3 still holds.

It remains to handle rank one when d=3. We do so next without any condition on the E-linear skew form S.

## 2. A local factorization lemma

Work over an algebraic closure L of F. Let Y be smooth near the generic point of an irreducible subvariety W contained in the fiber u=0. Suppose u is a smooth parameter there (Y intersect {u=0} is smooth of codimension one). Write R for the regular local ring of Y at the generic point of W, and R0=R/(u), also regular. Both are unique factorization domains, by the standard factoriality theorem for regular local rings.

Let f in R have reduction in R0 equal to a unit times pq, where p,q are distinct nonassociate prime elements defining smooth divisors through W. Then f is not divisible by u, and at most two geometric irreducible hypersurface components of f=0 contain W. Indeed each nonunit irreducible factor of f in R reduces to a nonunit nonzero factor of pq in R0. Thus there is either one factor, necessarily of multiplicity one, or two, each of multiplicity one, reducing to p and q up to units. In the latter case both components are smooth at the generic point and transverse to u=0, since each factor is a regular parameter modulo u. If p,q have independent gradients in R0, their two components intersect smoothly and transversely to u=0 there. No such component is contained in u=0.

We use this lemma at a Frobenius-stable W inside a Frobenius-stable smooth germ. A unique geometric component through W is Frobenius-stable. If two components occur, Frobenius either fixes each or swaps them. A fixed component already suffices. If swapped, their intersection is F-defined, and a unique smooth geometric component of that intersection through W is Frobenius-stable. The degree bound for that component can be taken from the product of the degrees of the two global components. The same reasoning may be applied to an intersection that is itself a hypersurface in one of the smooth branches: even if that ambient branch is not F-defined, the intersection is F-defined and Frobenius permutes its local components through W.

All assertions here concern the regular local rings of actual algebraic varieties (not merely formal power series). The derivative criterion can be checked on a dense open part of W. If the two components occur, their local ideals are generated by the corresponding factors; the intersection inside one branch is the other factor's restriction. In particular its reduction modulo u is determined exactly by the special-fiber equations. This is what enables the second use of the lemma below.

## 3. Rank-one special fiber

By the generic-pencil and Hermitian arguments of the prerequisite, after rescaling f by an E-scalar we need only consider

    B(x,y)-bar(B(y,x))=c ell(x) bar(ell(y)),          (2)

where c!=0, bar(c)=-c and ell is nonzero E-linear. Let H=ker ell. On H x V the adjoint defect vanishes; B|H is Hermitian of rank at least d-2. When d=3 this rank is either two or one.

In the split coordinates X=(X0,X1), let Q be the first E-coordinate of B(X,X), Q' the second. They differ by a nonzero constant times p q, where p=ell_0(X0), q=ell_1(X1). (The letter q in these local equations means a linear coordinate, not the field size.) Choose an F-linear h:E -> F nonzero on the anti-Hermitian line and let tr=Tr_(E/F). The scaled equations are

    h(T)=0, tr(T)=0.

At u=0 their reductions are

    h(T)=a Q+b p q,  tr(T)=c0 p q,                 (3)

with a,c0 nonzero. This follows from T(0,X)=delta B(X,X), delta conjugate to -delta, and (2); a=h(delta)!=0. These equations and their common zero set are F-defined. Let Y be the unique local component of h(T)=0 through the special-fiber locus to be specified. Whenever the gradient of aQ+b p q in X is nonzero, Y is smooth there and u=0 is a smooth parameter. In particular D=1 there, and we will choose a locus with X nonzero generically.

### Rank two of B|H

Here the common special-fiber intersection W={p=q=0,Q=0} is geometrically irreducible (bilinear rank two), Frobenius stable and generically smooth. At a generic point, dQ restricted to H0 x H1 is nonzero. Thus Y is smooth, u is a smooth parameter, and p,q are independent smooth local parameters on Y intersect {u=0}. Equation (3) and Section 2 yield either a fixed geometric component of the full two-equation system or an intersection component of two conjugate components that is smooth at the generic W and transverse to u=0. In either case it is absolutely irreducible over F and not contained in u=0. The unscaled component degree is at most n^2 if no intersection is needed, at most n^4/4 if a swapped pair is intersected (their equal degrees have sum <=n^2).

### Rank one of B|H: the remaining rank-eight obstruction

Let R_H be the E-line radical of B|H. Since B is nondegenerate, the two radicals in the split H blocks are one-dimensional, interchanged by Frobenius. The locus W0=R_H,0 x R_H,1 is a Frobenius-stable irreducible plane. At its generic point both radical coordinates are nonzero. Choose bases (radical vector, nonradical H vector, vector outside H) in each block. Write coordinates (a,b,p) and (a',b',q). The form Q has EXACT shape

    Q=c1 a q+c2 p a'+d0 b b'+e1 b q+e2 p b'+f0 p q,     (4)

where c1,c2,d0 are nonzero. Indeed restriction to H0 x H1 is rank one d0 b b', and nondegeneracy of the full 3-by-3 matrix forces both radical-to-outside coefficients nonzero. No other terms are possible. At W0, a,a'!=0 generically and b=b'=p=q=0. Thus dQ=c1 a dq+c2 a' dp has both coefficients nonzero. Y is smooth and u=0 is a smooth parameter. On its special fiber, p and q individually define smooth divisors, although they have proportional gradients at W0.

They are distinct prime divisors: on p=0, the equation a_const Q+b_const p q=0 in (3) becomes exactly Q=0, whence

    q= -d0 b b'/(c1 a+e1 b).                       (5)

The denominator is a unit at generic W0. The coordinates b,b' are independent local parameters on this smooth p=0 divisor, so q does not vanish identically on it. Similarly q=0 is smooth. Thus the hypotheses of Section 2 apply to tr(T) modulo u, which is exactly a nonzero scalar times p q.

If the full two-equation system has a unique geometric component through W0, or two each fixed by Frobenius, we are done. Otherwise it has a swapped pair C0,C1, smooth at W0 and transverse to u. On C0, whose special fiber is p=0, the local equation of C1 specializes to q times a unit. By (5) its reduction modulo u is a unit times b b'. These are distinct prime regular parameters with independent gradients. Apply Section 2 AGAIN, now to C0 intersect C1 inside the smooth local ring of C0. The intersection is Frobenius-stable (the original components are swapped).

If it has one component through W0, or two fixed components, choose a fixed one. Otherwise two components D0',D1' are swapped; their intersection is smooth through generic W0 and transverse to u=0 by the independence of b,b'. Its unique local component through W0 is Frobenius-stable. This last component has dimension three in the scaled chart, hence two in the unscaled chart; in all earlier alternatives the dimension is higher. It is not contained in u=0, D=0 or X=0. This exhausts rank one, with no need for the four-pole distinctness hypothesis or a nonzero skew cubic.

## 4. Degree and rational points for rank eight

All global component degrees here are measured in the unscaled x-space, using Section 1. The original two coordinate equations have degree <=8. By the affine Bezout degree inequality (sum of degrees of intersection components bounded by product of degrees), the sum of degrees of the relevant codimension-two components is <=64. If a conjugate pair C0,C1 is intersected, their equal degrees are <=32, so their intersection has sum of component degrees <=1024. If a second conjugate pair is intersected, their equal degrees are <=512 and the final component degree is <=512^2=2^18. This also bounds all earlier cases. These degree estimates apply to the geometric global components containing the selected local loci: a larger component containing one of them would contain that locus and contradict its local component property. The product isomorphism off u=0 ensures the component/intersection correspondence in unscaled space.

For the resulting absolutely irreducible F-component of degree A<=2^18, dimension k<=6, the bad locus D0 J=0 has degree <=7A and dimension <=k-1. For q>=2^82, the hypothesis q>2(k+1)A^2 holds and the relative error in the Cafure-Matera estimate is bounded by

    A^2/sqrt(q)+5 A^(13/3)/q <= 1/32+5/16=11/32.

The bad relative bound 7A/q is less than 1/2. A rational point off the bad locus therefore exists. By (1) this gives a nonhead collision. The rank-eight proof is complete.

## 5. Evidence and limits

[Lean algebraic core](../sims/ClubQuadraticBranches2.lean), Lean 4.36.0-rc2: twelve local kernel-checked declarations, standard axioms only (one numerical check axiom-free). These verify the exact rank-one special-fiber matrix restrictions, nonzero radical coefficient, exact product formula (5) and zero alternatives, extra defect cancellation, scaled/unscaled determinant identities, and conjugate-degree/point-count arithmetic. The prior [chart core](../sims/ClubQuadraticChart2.lean) supplies sixteen further standard-only declarations. Neither file formalizes regular-local-ring factoriality, finite-field descent, affine Bezout or the explicit point bound end-to-end. The proof is analytic and uses no finite-field census.

The original source is Napolitano-Polverino-Santonastaso-Zullo, [Clubs and their applications](https://arxiv.org/abs/2209.13339), Section 9, p.26; original indexed text explicitly asks all n>=5. The theorem here resolves only the sufficiently-large-field degree-two head slice. Its external priority is provisional; independent reviewers should check the local UFD specialization argument, branch intersection at the rank-one radical plane, global component/degree transfer, and exact statement fidelity. No complete original count. The technique of intersecting conjugate components rather than insisting on one smooth component of the original equations may be useful for other head degrees.
