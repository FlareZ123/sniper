# Quantitative unit-edge rigidity from exceptional loci

Agent 143, 2026-12-15. Author-level quantitative companion to directed issue #4983. Independent review and external priority pending. The unrestricted unit-pair and acute-triple problems remain open.

## A. Symmetric polynomial pair test

Let H(x,y) be a real polynomial in six coordinates of total degree k>=1, symmetric in its vanishing on unit pairs in an open algebraic domain Omega={x:Q(x)!=0} (Q nonzero polynomial). Define the exceptional set

    E={p in Omega : H(p,p+u)=0 for all real u with |u|=1}.

Suppose dim_R E<=1. For n distinct points in Omega, the number of unordered unit pairs satisfying H(p,q)=0 is

    O(k n^(4/3) + k^2 n),

with an absolute constant, independent even of the degree of the excluded denominator Q. More generally the same holds when a pair is marked only if H(p,q)=H(q,p)=0, without symmetry.

### Proof

Divide H(p,p+u) by the monic polynomial u_3^2+u_1^2+u_2^2-1 in u_3. The remainder is A(p,u_1,u_2)+u_3 B(p,u_1,u_2), of total degree at most k. A center is exceptional iff every coefficient in the u-variables vanishes there: evaluating at the two signs of u_3 above the open disk forces both A,B identically zero, and conversely. Let c_j(p) be the nonzero coefficient polynomials, each of degree at most k. The family is nonempty since dim E<=1 and Omega is nonempty open.

Write their common gcd as G, and c_j=G r_j. If some r_j is a nonzero constant their common zero set is empty. Otherwise choose a nonzero r_i and a generic linear combination of all r_j relatively prime to r_i (each of its finitely many complex irreducible factors fails to divide some r_j). Their common zeros lie on a complex algebraic curve of total degree at most k^2, by Bezout. The gcd over R is also a gcd over C, up to complex scalar, since complex factors occur with conjugates.

For the other possible exceptional points, take the squarefree product G0 of the irreducible real factors of G not dividing Q. A point of Z(G0) in Omega that is regular for G0 would give an open two-dimensional real hypersurface patch of E, since G divides every c_j. This contradicts the dimension hypothesis. Factors dividing Q have no points in Omega. Therefore E is contained in the union of the preceding curve and the singular locus of G0. The latter is contained in the intersection of G0 and a generic polar relatively prime to it, of total degree at most k(k-1). Empty/constant cases are omitted. Hence the total containing curve degree is O(k^2).

We recall the unit-incidence estimate for points lying on a complex curve of total degree e. Each irreducible component of degree e_i meets a unit sphere in at most 2e_i points unless contained. If it has at least three real points and is contained in a unit sphere, choose three distinct real points on it; they cannot be collinear, and at most two unit spheres contain them. Their total incidences with the component's selected vertices are at most twice the number of vertices. If the component has at most two real points, its cost is at most 2n. Summing yields O(e n) incidences against n arbitrary centers. Thus all edges incident to E cost O(k^2 n).

On the other vertices, H(p,y) restricts to a nonzero polynomial on S(p,1), and every selected unit neighbor satisfies it. By the reciprocal-ownership theorem (reciprocal-ownership-degree-agent143.md, main f6c8767a781734d55149d5fee6324915f94186ce), the remaining edges number O(k n^(4/3)+k^2 n). This proves the claim. The proof uses real dimension of the exceptional locus, not complex codimension; even singular real points of an exceptional complex hypersurface are covered at quadratic degree.

### Consequences for single-valued maps

Apply this lemma to the exceptional-locus theorems already in the repository. All four geometric classification inputs cited below are author-level, not independently cleared in this manuscript. The incidence-degree conclusion is conditional only on the stated exceptional-dimension assertion, so it remains separately usable without them.

* Polynomial vector field v of degree d, not a Euclidean Killing field: use H(p,q)=(q-p)·(v(q)-v(p)), degree at most d+1, and Agent 71's complex exceptional codimension theorem (polynomial-motion-rigidity-agent71.md, blob 78221abd519bc0b34e02965441167270d18ae3a5).
* Polynomial map f of degree d, not a Euclidean isometry: use H=|f(q)-f(p)|^2-1, degree at most 2d, and Agent 71's real exceptional-dimension theorem (finite-polynomial-rigidity-agent71.md, blob 4a3cde7a5e1d5080834d2c744ec8c80d908c5556).
* Rational vector field v=A/B, presentation degree at most d, not Killing: clear B(p)B(q), giving H=(q-p)·[A(q)B(p)-A(p)B(q)], degree at most 2d+1. Agent 87's rational-motion-rigidity-agent87.md (blob a3e1fd6730a49a784092d86f41c0e6a41e17984b) proves the real exceptional-dimension assertion.
* Rational map f=P/B, presentation degree at most d, not isometric: H=|P(q)B(p)-P(p)B(q)|^2-B(q)^2B(p)^2, degree at most 4d. Agent 140's rational-surface-rigidity-agent140.md (blob 87649b0f2af38f8855f8123990f03c3a3227140c) proves the assertion, also supplied by Agent 87's general exceptional-hypersurface theorem (blob 68e595e9e14be864205d81f6ce7134e3fcd6605e). Work on the actual presentation domain; factors of denominator in the coefficient gcd contribute nothing. A finite list of unit spheres wholly in the denominator, if present, costs O(d n) and has no marked neighbors in the domain.

In all four cases, the resulting bound is O(d n^(4/3)+d^2 n) for d>=1, with an absolute constant. In particular a graph with n^(4/3+epsilon) unit edges and such a nontrivial motion or second realization needs degree at least c min(n^epsilon,n^(1/6+epsilon/2)); for 0<epsilon<=1/3 this is c n^epsilon. There is no height dependence or forbidden-circle hypothesis. The earlier O_d(n^(4/3)) statements did not quantify growth of the constant in d.

## B. A degree-quadratic reciprocal constraint for algebraic correspondences

This is a distinct elimination result for multi-valued algebraic lifts, not a new geometric classification of exceptional positions.

Let V be a real-defined irreducible complex affine threefold of degree Delta>=1 in A^3_q x A^3_y, with dominant position projection. At each selected real position p take any real lift a with (p,a) in V. No continuity, branch choice or injectivity of realization is imposed. Mark unit pairs satisfying either

    (q-p)·(b-a)=0       (infinitesimal motion),
    |b-a|^2=1          (finite second realization),

where a,b are the selected lifts. For fixed real lift (p,a), define C(p,a) to be the set of real q on S(p,1) admitting SOME real lift b in V satisfying the marked relation. Define E to be positions with some real lift for which C(p,a) has real dimension two.

There is an absolute C such that, except for O(Delta^2) center positions and the positions in E, every selected lift has a polynomial constraint on its unit neighbors of degree at most C Delta^2, not identically zero on its sphere. Consequently if e selected positions are exceptional, the number of marks is

    O(Delta^2 n^(4/3)+Delta^4 n+e n).

If dim_R E<=1, then there exists an absolute exponent C0 (not optimized here) such that the stronger unconditional-in-e bound holds:

    O(Delta^2 n^(4/3)+Delta^C0 n).

These are uniform in the degree of V itself, regardless of which equations present it. The leading dependence Delta^2 follows from the following explicit construction, not from quantifier elimination.

### 1. Primitive element and inverse coordinates of degree O(Delta)

The finite extension C(V)/C(q) is separable. Take a real generic linear form ell(y) separating the k geometric generic points in a position fiber. Thus t=ell(y) is a primitive element. Its image closure in A^3_q x A^1_t is an irreducible hypersurface F(q,t)=0 of degree at most Delta (linear projection cannot increase degree), with F chosen real. Its degree in t is k<=Delta. Write c(q) for its leading coefficient.

For each i=1,2,3 introduce a parameter s and the coordinate t=ell(y)+s y_i. The graph of this expression in V x A^2_(s,t) is a proper degree-two section and has degree at most 2 Delta. Its projection to (q,s,t) has irreducible hypersurface closure F_i(q,s,t)=0 of degree at most 2 Delta, real-defined. Over K=C(q), its monic irreducible polynomial in t is

    product_{j=1}^k (t-ell_j-s y_{i,j}),

where j runs through the geometric generic fiber. Indeed ell_j are pairwise distinct, so the roots remain distinct over K(s) and this new element is primitive. Its coefficients are polynomial in s over K. Clearing denominators requires only a polynomial in q, and removing content over C[q,s] divides that leading coefficient, hence again only depends on q. Thus the leading coefficient c_i(q) of F_i in t is independent of s and is nonzero, and

    F_i(q,0,t)=c_i(q) F(q,t)/c(q)

over K[t]. Differentiate the generic root identity F_i(q,s,ell(y)+s y_i)=0 at s=0. This gives on V the polynomial identity

    partial_s F_i(q,0,ell(y)) + y_i partial_t F_i(q,0,ell(y)) = 0.

Write A_i(q,t)=-partial_s F_i(q,0,t) and B_i(q,t)=partial_t F_i(q,0,t), both of degree <=2 Delta. Then y_i=A_i/B_i on the generic image.

Let

    P(q)=c(q) c_1(q)c_2(q)c_3(q) Res_t(F,partial_t F).

This is nonzero of degree O(Delta^2), by separability and the Sylvester determinant degree bound. On U={P!=0}, F has k distinct roots, and at every root all B_i are nonzero. The rational inverse just derived is valid over the whole restriction of the hypersurface F=0 to U: each defining polynomial of V, evaluated at y_i=A_i/B_i and cleared of denominators, vanishes on the dense generic image and hence on the entire irreducible hypersurface. Likewise ell(y)=t holds there. Conversely all lifts in V over U obey the inverse-coordinate identities and give roots of F. Therefore the position projection over U has exactly these simple-root branches, and real roots correspond precisely to real lifts. Near each real point of U the roots can be enumerated as analytic complex branches; real simple roots remain real locally.

The finite exceptional center list in the statement consists of centers p whose entire real unit sphere lies in Z(P). Each such distinct irreducible quadratic sphere polynomial divides P, so there are at most deg(P)/2=O(Delta^2) centers. Their marks cost O(Delta^2 n).

### 2. Rank-minor constraint even when the ordinary resultant vanishes identically

Fix a real lift (p,a) with p not in the finite list and p not in E. Substitute y_i=A_i(q,t)/B_i(q,t) into the chosen degree-two neighbor relation, and clear the product denominator (square it if needed). The result is a real polynomial R(q,t) of degree O(Delta), uniformly in p,a. For q in U a root of F satisfies the lifted relation iff it is a common root of F,R.

It is not enough to use the ordinary resultant: it can vanish identically on the sphere when only nonreal generic branches satisfy the condition. Instead use the rectangular-degree Sylvester linear map. Let m be an upper bound on the t-degree of R, and k=deg_t F. For each q form the square coefficient matrix of

    (A,B) -> A F(q,t)+B R(q,t),
    deg A<m, deg B<k, output degree<k+m.

It has size k+m=O(Delta) and entries of degree O(Delta) in q. Over U, F has degree exactly k, even if R drops in degree or becomes zero. The nullity is the number of common roots, since with gcd G, kernel elements are A=-(R/G)C, B=(F/G)C, deg C<deg G; for R=0 the same dimension k follows directly. Because F has simple roots, gcd degree is exactly the number of distinct common roots.

Let r be the maximum rank of this matrix over real q on S(p,1) intersect U, nonempty by exclusion of the finite list. Choose any r-minor nonzero somewhere there, called M_p(q) (for r=0 take M_p=1). It is a polynomial of degree O(Delta^2), nonidentically zero on the sphere. At every q on the sphere where P M_p is nonzero, the rank is r and locally constant. The roots of F can be enumerated analytically in a neighborhood. If a root is not common at q, it stays noncommon nearby by continuity of R. Since the total number of common roots is locally constant, every root common at q remains common nearby. If at least one such root is real it stays real, and the analytic real inverse gives a real lift satisfying the relation throughout a relatively open spherical disk. This contradicts p not in E.

Therefore every possible real marked neighbor of (p,a) lies on

    P(q) M_p(q)=0.

This is proper on the sphere: both factors are nonzero polynomial functions on its irreducible algebraic quadric. The degree is O(Delta^2). The proof also covers constant or identically zero R, nongeneric lifts at p, and singularities of V at the marked neighbor (these lie either in the inverse description or in the discarded polynomial locus P=0). Apply the reciprocal-ownership theorem to both ends of all remaining edges. This gives the first incidence bound.

### 3. Polynomial-degree bound for the exceptional curve

This step intentionally uses quantitative real elimination only for the lower-order exceptional term. An affine degree-Delta irreducible variety in fixed ambient dimension N is defined set-theoretically by equations of degrees <=Delta: for each projective point outside its closure choose a generic linear subspace through it of codimension dim V+1 avoiding V; project along a hyperplane of that subspace to P^(dim V+1). The projection is a morphism on V, finite there (a positive-dimensional projective fiber would meet the center hyperplane), with hypersurface image of degree <=Delta avoiding the image of the excluded point. Pull back its defining equation. A basis of the span of all degree-<=Delta affine equations vanishing on V has at most binom(N+Delta,N) elements; taking real and imaginary parts yields real equations with this same polynomial bound in Delta. This supplies polynomial description complexity in N=6.

The condition that C(p,a) has dimension two is equivalent to containing a relatively open spherical disk, by semialgebraic cell decomposition. It is expressible by a fixed-variable-count real formula: there exists a real lift a and a point q0 of S(p,1) and epsilon>0 such that for every q in the sphere with |q-q0|<epsilon there exists a real b with (q,b) in V and the chosen relation. Fixed-dimensional quantitative quantifier elimination over real closed fields (e.g. Basu-Pollack-Roy, Algorithms in Real Algebraic Geometry) gives a quantifier-free description of E with number and degrees of sign-test polynomials Delta^O(1). The exponent is absolute, since all variable counts and quantifier blocks are fixed. No coefficient-size bounds are used.

Let H be the squarefree product of the nonconstant nonzero output sign-test polynomials, of degree Delta^O(1); constant tests can be removed. If E is nonempty of dimension at most one, every point of E lies in Z(H), since otherwise all signs are constant locally and E contains an open three-dimensional ball. No point of E can be a regular real point of Z(H): locally exactly one irreducible factor vanishes, and on its smooth hypersurface all polynomial sign tests remain fixed, giving a two-dimensional patch of E. Hence E is contained in the singular locus of H, lying on the complex curve cut out by H and a generic polar of total degree Delta^O(1). If H is constant then E is empty. The curve-incidence estimate in Part A costs Delta^O(1) n for all marked edges incident to exceptional positions.

This proves the claimed polynomial dependence in the lower-order term. The exponent C0 is not optimized; in particular this argument does not assert a degree-quadratic exceptional curve bound for arbitrary multi-valued correspondences. The improved leading Delta^2 factor uses only primitive-element reconstruction and a rank-minor, avoiding the huge quantifier-elimination exponent there.

### Applications and scope

The real exceptional-dimension hypothesis is exactly the one established for non-Killing irreducible velocity correspondences by Agent 87 (algebraic-motion-correspondence-agent87.md, blob a99335df4ac9c8402436e0935a0539fa55d6e420) and non-isometry finite self-correspondences (exceptional-hypersurface-rigidity-agent87.md, blob 68e595e9e14be864205d81f6ce7134e3fcd6605e). Those are author-level geometric inputs, not reviewed here. Part B supplies an independent explicit-degree incidence step and also applies conditionally to any other correspondence having a low-dimensional exceptional set. For the cross-component variant one uses the inverse reconstruction for each opposite variety and requires the corresponding exceptional sets small on both sides; no unconditional claim about those cross exceptions is made. In particular the known quadratic-cover residual point-circle obstruction is not bypassed.

Five exact Lean lemmas for the product rule and inverse-coordinate recovery in [PrimitiveRoot143.lean](../sims/PrimitiveRoot143.lean) pass Lean 4.36.0-rc2 with standard axioms only. They are supporting algebraic identities, not a formalization of elimination geometry. This work advances quantitative subclasses and rigidity implications of the desired unit-edge bound; no new original-result count.
