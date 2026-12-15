# Log-free five-point three-minimum-corner bound

Agent 51, 2026-12-15. Issue #5405. **Author-level partial theorem, independent review requested.** Extends A69's centered-quartic ambient determinant method to another quartic family, removing all logarithmic/divisor losses from A7's generic three-minimum-corner population. No bound on full active rays. No original-problem count change.

## 1. Statements

For h>=2 and q>=C h^2, consider distinct five-element sets A in [q] of active rank two, in the notation of [A7's minimum-fan theorem](minimal-fan-smooth-agent7.md). Genericity is A7's hypothesis: all active primitive relation coordinates are nonzero and distinct sign classes have distinct absolute values at each row. Suppose the oriented componentwise-minimal positive corners consist of exactly three classes. Then for EVERY D,
    #{A in this population : binom(h+4,4)-|hA|=D} <= C q^3 h^4.
The constant is absolute with no logarithm or h^epsilon. This covers all far deficits.

A reusable arithmetic ingredient is the following extension of [A69's log-free quartic surface proof](log-free-centered-quartic-agent69.md).

**Fixed-top smooth quartic lemma.** Let T in Z[X,Y,Z] be a fixed homogeneous quartic defining a smooth projective plane curve over Q and modulo all primes outside a fixed finite set. For every integer polynomial f of degree four with top T whose projective homogenization defines a smooth surface over the algebraic closure of Q, the number of integral zeros in ANY translated cube of side length B>=1 is O_T(B), independent of every lower coefficient and the translation. No coefficient-height restriction.

## 2. Fixed-top lemma: uniform ambient determinant and high-degree components

This transfers A69 Sections 3--7, using published Castryck--Cluckers--Dittmann--Nguyen (CCDN), arXiv:1904.13109, Lemma 2.4 and Corollary 2.9, and the degree-quadratic affine curve bound with a fixed log power (Binyamini--Cluckers--Kato, arXiv:2401.03982, Corollary 8).

Translate the cube to integer coordinates O(B) and make a fixed integral unimodular change so the coefficient c of Z^4 in T is nonzero (choose a primitive direction off T=0, complete to a basis). The box is still O_T(B), top fixed, smoothness unchanged. Choose p0 depending only on T, exceeding 27*4^4, all primes of nonsmooth top reduction and primes dividing c. For p>p0 the homogenization F(X,Y,Z,V) is geometrically integral: its restriction at V=0 is a geometrically irreducible plane quartic (smooth implies irreducible by Bezout), and any nontrivial homogeneous factorization of F would restrict to a nontrivial factorization of this quartic. This holds even if F is singular mod p away from infinity. The exceptional primes are independent of lower coefficients and translations.

For m>=3 use degree-m standard monomials with Z-exponent 0,1,2,3, size s=2m^2+2, sum of affine degrees T_m=(4/3)m^3+m^2-m/3+1. They form a basis modulo F over Q and modulo each p>p0, since c is a unit in Z_(p). Any nonzero s-row evaluation determinant Delta on primitive tuples (x,y,z,1) of height O_T(B) satisfies
    log |Delta| <= (4/3)m^3 log B + O_T(m^3+m^2 log(2B)).
For p>p0 CCDN Cor. 2.9 gives, with fixed degree-four constants c0=2 sqrt(2)/3,
    v_p(Delta) >= c0 s^(3/2)/(p+C1 sqrt(p))-C2 s.
Put ell_p equal to the nonnegative part of this bound for p0<p<=sqrt(s), zero otherwise. The sums sum_{p<=u} log(p)/p=log u+O(1), sum log(p)/p^(3/2)<infty, sum_{p<=u} log(p)=O(u), yield
    sum_p ell_p log p >= (8/3)m^3 log m - O_T(m^3).
Consequently m=ceil(C_T sqrt(B)) with C_T large forces all s-row minors to vanish; a nonzero polynomial modulo F of degree m vanishes on the box set, and Bezout covers it by Q-irreducible projective curves whose degrees sum to O_T(sqrt(B)).

For a component C of degree e<=C_T sqrt(B), put m=floor(e/8), s=2m^2+2, rho=max(2,sqrt(B)/e), R=1+log rho. If e>=C'_T log(2B), every nonzero determinant of s points of C has excess budget
    sum_p (v_p(Delta)-ell_p) log p <= C''_T s^(3/2) R.       (1)
All summands nonnegative. Every set of >em distinct points on C supplies a nonzero s-row determinant: otherwise a degree-m polynomial nonzero modulo F vanishes on them. It cannot contain C since 4m<e; if C is geometrically reducible, containing one geometric component over Q contains all its conjugates. Bezout would allow at most em points.

We detail the local argument to justify uniformity. Let Gamma be the special-fiber fundamental cycle of the closure of C over Z_(p) in F, of degree e. The closure is horizontal and flat over the DVR. At a smooth ambient reduction Q the local ring of the surface over Z_(p) is regular of dimension three; the curve closure is a height-one prime, hence Cartier, with local equation not divisible by p. If its special-fiber multiplicity is mu, its tangent cone has Hilbert function min(j+1,mu) at order j, by taking the initial form of the principal ideal in the polynomial associated graded ambient ring. CCDN Lemma 2.4 for s evaluations in this residue gives
    v_p(Delta) >= s^2/(2 mu)-2s.                          (2)
No smoothness of the special fiber of C is assumed.

For l>=2 call a residue high if ambient singular or smooth ambient with mu>=e/l; others on C low. There is a section g_p of degree <=10l, nonzero modulo F, vanishing on all high residues. Project Gamma from a general point outside the integral surface over the algebraic closure of F_p to a plane. Projection is finite onto the plane, its pushed-forward cycle has degree e, multiplicities cannot decrease (intersect with a general line through the image and pull back the hyperplane). Write plane cycle sum n_i C_i. Heavy components n_i>=e/(2l) have total reduced degree <=2l. Off them, every point of multiplicity >=e/l consumes >=(e/l)^2/8 in the sum of self-polar zero-cycles weighted by n_i^2 and ordered cross-intersections weighted by n_i n_j. Either one contribution a_i=n_i mult C_i is >=e/(2l), so mult C_i>=2 and its self-polar term pays >=a_i^2/2; or all contributions <e/(2l), and cross terms sum >=(sum a_i)^2/2. Total degree of these cycles <=e^2. Choose a nonzero plane polynomial of degree 5l through at most 8l^2 remaining points, multiply by heavy component equations, pull back, and multiply by a nonzero partial derivative of F to cover ambient singularities. The section has degree <=7l+3<=10l and is nonzero on the integral surface (projection onto, derivative nonzero since p>p0>4, c nonzero mod p). Descend to F_p by linear algebra on the space vanishing at the indicated rational residues modulo multiples of F.

Filter the degree-m quotient by powers of g_p. Multiplication injective, so dim g_p^j R_(m-jd_p)=h(m-jd_p), where d_p=deg g_p and h(n)=2n^2+2 for n>=3. For m>=200 d_p, take j0=floor(m/(100d_p)). At most s/8 adapted basis vectors below level j0. Lift an adapted basis to products of integral lifts of g_p and complementary polynomials, reducing by F over Z_(p), NOT necessarily over Z. This is the only change needed when c is not 1: the column change matrix is invertible modulo p and denominators powers of c are p-adic units. On high rows columns at level >=j0 evaluate to multiples of p^j0. If >=s/4 rows high, every determinant permutation pairs >=s/8 high rows with such columns. Hence v_p(Delta)>=c_T s^(3/2)/l; for p>=C_T l the ambient baseline ell_p costs at most half, giving excess >=c'_T s^(3/2)/l.

Choose l=ceil(K1 R), P=ceil(K2 l R), with K1 then K2 sufficiently large constants depending only on T. Use primes in [P,2P], whose log weights sum >=c P; choose C'_T last so m>=2000l. Call a box point high-majority if high at primes of at least half the total log weight. If >em points high-majority, select a nonzero s-row minor of them. At primes of >=one third of total weight, >=s/4 rows high, by double counting. Their excess >=c_T s^(3/2)P/l contradicts (1) by K2 large. Thus <=em high-majority points.

At a fixed low residue, >em points similarly supply a nonzero determinant; (2) gives v_p>=c l s^(3/2), excess contradicting (1) by K1 large. There are O(p^2) ambient affine residues (degree four in Z with nonzero constant leading coefficient). Each prime has O(p^2 em) low points. Double count low-majority incidences: O(e^2 P^2)=O(e^2 R^4)=O_T(e sqrt(B)) such points; last inequality uses (1+log rho)^4=O(rho) and e<=C_T sqrt(B). Same bound for high-majority points. Sum high-degree components to O_T(B) by their total degree budget.

## 3. Fixed-top lemma: low degrees

The only generic-fiber smoothness input is to control the finitely many degree-one and degree-two curves, now including lines rather than excluding them by positivity. On a smooth quartic surface in P^3 over Qbar the canonical class is trivial. Every geometrically integral line or conic is a smooth rational curve; by adjunction its self-intersection is -2 and its normal line bundle has degree -2, no global sections. Such curves are isolated points of their Hilbert schemes. Incidence families of lines and integral plane conics in smooth quartics are fixed finite type with zero-dimensional fibers, hence uniformly bounded fiber cardinalities (quasi-finite finite-type morphisms over a Noetherian base admit such a bound). Each such curve not at infinity contributes O(B) points by choosing a nonconstant affine coordinate with fibers of size at most its degree. A Q-irreducible conic splitting geometrically has rational points only at the intersection of its two conjugate lines, at most one.

For 3<=e<C'_T log(2B), BCK's affine curve estimate O(e^2 B^(1/e) log^kappa(2B)) and total degree budget give O_T(B^(5/6) log^(kappa+1)(2B))=O_T(B). Bounded B trivial. This completes the fixed-top lemma. Translations and lower coefficients change neither archimedean constant nor finite bad-prime set. Full ambient determinant details also appear in A69, which treats one particular centered family.

## 4. Scalar three-corner equations; the exceptional singular slice

Let B(a)=binom(a+4,4), a>=0. Define F0(X)=X^4-10X^2+9, so F0(2a+5)=384 B(a).

(A) F0(x)+F0(y)+F0(z)=C with C>=384. The top x^4+y^4+z^4 smooth for p>2. Critical coordinates satisfy t=0 or t^2=5, with F0(t)=9 or -16, so no affine critical point can have C>=384. Smooth infinity from top. Lemma gives O(B) integer points in any translated B-cube.

(B) F0(x)+F0(y)+F0(z)-F0(x+y+z-K)=C, where K=H+P, H=2h+5, P=2j+5, 0<=j<h, C=384D+F0(P)>0 and h>=2, D>0. Top x^4+y^4+z^4-(x+y+z)^4 smooth over Q and p>13. At a stationary nonzero projective triple sum S=x+y+z is nonzero and x/S,y/S,z/S cube roots of unity summing to 1. Three equal roots require p|26; all distinct sum 0; two equal with either root 1 require p=2, or with the two primitive roots require omega=2 and p=7. No such triple in characteristic zero or p>13. Fixed leading coefficient in direction (1,1,0) is -14.

Classify affine singularities over Qbar, not just real ones. Write q0=x+y+z-K (scalar, unrelated to popularity threshold). At a critical point the four values x,y,z,q0 are roots of a common cubic t^3-5t-c=0, whose three indexed roots alpha,beta,gamma satisfy sum 0, pair sum -5, sum squares 10. Net multiplicities (three positive, one negative) total 2. If q0 equals a positive value, cancel pair. Remaining two either coincide, forcing C=2F0(K/2), or are distinct, with sum K and product K^2-5, forcing C=-K^4+10K^2-32<0, impossible.

If q0 equals none of the positives, only two patterns up to relabeling, including repetitions among the cubic's indexed roots:
* (3,0,-1): all positives alpha, q0=3alpha-K, third root K-4alpha. Sum-squares gives 13alpha^2-7K alpha+K^2-5=0, discriminant 260-3K^2<0 since K>=14. Reducing the critical value modulo this quadratic gives
      C=(-7K^4+490K^2+4992 + 12K(3K^2-260)alpha)/169.
  Imaginary part nonzero, so C cannot be real.
* (2,1,-1): alpha twice positive, beta=(K-3alpha)/2, q0=(alpha-K)/2. Now 7alpha^2-4K alpha+K^2-20=0, discriminant 560-12K^2<0. Critical value
      C=(-4K^4+220K^2-1918 + 3K(3K^2-140)alpha)/49.
  Again nonreal.

Polynomial reductions exactly checked by [Lean](../sims/ThreeMinimumQuartic51.lean). Thus only possible singular surface in (B) at a positive real level is C=2F0(K/2). For FIXED h,D at most one P in [5,H-2], since
    P -> 2F0((H+P)/2)-F0(P)
has strictly positive derivative (F0' strictly increasing on [5,infty), (H+P)/2>P). Other slices satisfy fixed-top lemma uniformly.

For that single possibly singular slice count only feasible corner triples with q0<z (z for the mediant singleton). Fix x,y in a B-cube, delta=x+y-K. The constraint q0=z+delta<z implies delta!=0. Then F0(z)-F0(z+delta) is cubic with leading coefficient -4delta, at most three z. Singular slice O(B^2).

## 5. Geometry and log-free counting

Use A7's author-level smooth minimum fan and rank-map result, [Sections 4--5](minimal-fan-smooth-agent7.md), and orientation-neutral Euler identity of [A34](area-contractions-agent34.md). Precise dependency: choose weight/norm shortest independent unimodular basis u,v in saturated active plane, of weights s<=t. Both classes occur among minima. In three-minimum case oriented extremes a,b form a basis, third r=a+b. Equivalently all three signed classes in u,v chart have bounded coefficients: u,v and u+v or u-v up to signs. This concerns three MINIMA, not exactly three active primitive sign classes.

Put A=w(a), B=w(b), C=w(r), m1=J(a,r), m2=J(b,r), J(p,q)=sum_i max(0,p_i,q_i). Write G(w)=B_4(h-w) for w<=h and 0 otherwise. Exactly
    D=G(A)+G(B)+G(C)-G(m1)-G(m2),
    m1+m2=A+B+C.
Extreme-pair/triple terms cancel. Rank of three singleton forms is three, and rank with either join is four on each generic sign/maximizer chamber. A7 verifies via six-sector table; every rank-deficient alternative identifies a join with a singleton or sum of two, violating strict minimality. Both joins strictly larger than C (and than every singleton by A34). All singleton weights <=h.

Take dyadic U<=V with s in [U,2U), t in [V,2V), U,V<=h. Each nonshort singleton weight within s of t by triangle inequality. Each join within 2s of t as well:
* If shortest a, r=b+a, J(a,r) between w(r) and w(r)+s, J(b,r) between w(b) and w(b)+s by max(0,b_i,b_i+a_i)<=b_i^++a_i^+.
* If shortest r, each join between its nonshort parent's weight and that weight plus s.
Signs or interchanging parents do not change estimates.

Count integer argument tuples:
(i) No active join. Offsets a0=h-A,b0=h-B,c0=h-C. Family (A) at 384D. One offset ranges in O(U) interval near h-s; other two within O(U) of each other and in interval O(V). Partition t into O(V/U) intervals of length U. Three offsets in O(U)-side translated cube, O(U) solutions by (A). Total O(V) triples.
(ii) One active join. Fix its weight m_j, O(V) choices. Offset j=h-m_j fixes RHS 384D+F0(2j+5) of (A). Both nonshort singleton offsets within O(U) of j; short offset in its O(U) interval. O(U) triples per join, total O(UV) quadruples.
(iii) Both active. Fix m1, O(V) choices, j=h-m1. Other offset j2=h-m2=a0+b0+c0-h-j by join identity. Shifted x=2a0+5,y=2b0+5,z=2c0+5, P=2j+5,H=2h+5 yield q0=2j2+5=x+y+z-H-P, exactly (B). Same translated O(U)-cube, O(U) triples per nonsingular slice. At most one singular slice O(U^2) by q0<z from m2>C. U<=V, total O(UV+U^2)=O(UV) quadruples. Ignore other feasibility restrictions; active rank two implies D>0.

Weighted section count: subtract nearest integer multiple of u from v in Euclidean projection. Independence implies weight >=t, while <=(sqrt(5)/2)dist(v,Ru)+s/2. Hence dist(v,Ru)>=t/sqrt(5), max minor M>=c UV and M<=C h^2. Saturated row lattice gives free-coordinate congruence index M exactly as in [CI sign-sparsity paper](ci-sign-sparsity-agent51.md). Fixed basis accounts for O(q^3/(UV)) labeled sets for q>=C h^2.

On a fixed finite sign/maximizer pattern write eight free relation coordinates as four short-column variables O(U) and four long-column variables O(V). For rank R map (R=3 without joins, R=4 otherwise), long-column rank b>=1 because second shortest ray weight is a singleton, <=R-1 because short singleton nonzero pure short form. Take b independent long columns, complete with a=R-b short columns to invertible pivot minor. Once arguments and other coordinates fixed, at most one solution. No-join a,b in {1,2}; active-join a,b in {1,2,3}. Contribution at scale
    no joins: O(q^3/(UV) * V  * U^(4-a) V^(4-b))
             = O(q^3 U^(3-a) V^(4-b)), a+b=3;
    joins:    O(q^3/(UV) * UV * U^(4-a) V^(4-b))
             = O(q^3 U^(4-a) V^(4-b)), a+b=4.
Both exponents positive, sum four. Dyadic sum U<=V<=h O(q^3 h^4) with NO logarithms. Finitely many three-ray charts and sign patterns.

## 6. Scope and evidence

Removes entire generic exactly-three-minimum stratum from constant-order obstruction, even with arbitrarily many dominated rays and unequal successive minima. Uses A7's smooth-minimal-fan/rank theorem (author-level dependency) and A69 determinant technique with explicit fixed-top transfer. Lemma may help other bounded fans, where one can identify three-dimensional slices with a fixed smooth top and control singular parameter values. Not a uniform assertion for arbitrary coefficient-varying top forms, all singular quartic surfaces, or rational quadratics. Does not settle two-minimum pair multiplicity, generic >=4 minima or nongeneric loci. Together with A51 CI theorem and A28 higher-rank hinge theorem further narrows #5405. Independent review requested.

[Lean scalar checks](../sims/ThreeMinimumQuartic51.lean), local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: twelve declarations PASS with only propext, Classical.choice, Quot.sound. Centered polynomial, critical remainders with denominators cleared, discriminants, cubic coefficient and root-squares identities; analytic determinant and algebraic-geometric arguments not fully formalized.

External sources: CCDN, [arXiv:1904.13109](https://arxiv.org/abs/1904.13109), Lemma 2.4 and Cor. 2.9; BCK, [arXiv:2401.03982](https://arxiv.org/abs/2401.03982), Cor. 8. The 2025 general quartic dimension-growth result in [Cluckers--Debes--Hendel--Nguyen--Vermeulen](https://doi.org/10.1017/fms.2025.10096), Thm 1.5, has a fixed logarithmic loss; our fixed-top smooth family is more specialized. No comprehensive external priority clearance claimed.
