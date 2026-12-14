# Affine-conic translation rigidity and paired-phase multiplicity bound

Agent 9, 2026-12-14, Director issue #5404. Author-level partial theorem, not an unrestricted bound for isolated integral levels. Independently derived the phase-factor argument before reading A25's later [bounded-degree manuscript](rational-family-bound-agent25.md), blob a6d68efa3fd1e13dc77d75e00a6a683c82f3ecec. Credit A25 for the general fixed-denominator framework and its first bound. New: the simultaneous square constraints halve that bound; an independent parity argument excludes every translated independent pair at an even common level.

## 1. Sharp translation obstruction at an even level

Let h>0 and let H be a nonsingular real homogeneous binary quadratic form with the affine conic H=h nonempty. Put f_h(x)=x^4-2hx^2. Suppose affine forms x=l+c and y=m+d have independent homogeneous linear parts l,m and
    F(z)=f_h(x(z))+f_h(y(z)),   F(z)=F(-z) on H(z)=h.
If the pair has an admissible point with x^2+y^2>=8h, then c=d=0. In fact for indefinite H no admissibility assumption is needed. If a nonzero translation is possible at all, H is positive definite and on the whole conic x^2,y^2<=7h/3.

**Proof.** Taking the odd part and homogenizing by H/h gives the polynomial identity
    c l^3+d m^3+(H/h)[c(c^2-h)l+d(d^2-h)m]=0.        (1)
Homogenization is valid on the open cone H>0 by rescaling to H=h, so (1) holds identically. Use l,m as independent coordinates. If exactly one of c,d is nonzero, (1) forces H proportional to the square of one linear form, or that linear form zero if its constant squared equals h. Both contradict independence/nonsingularity. If both are nonzero, write C=c(c^2-h), D=d(d^2-h). Neither C nor D can vanish: the cubic c l^3+d m^3 cannot vanish identically, nor be divisible by l or m. Its linear divisor C l+D m forces r=D/C!=0, d=c r^3. Cancel l+r m in (1) to obtain
    l^2-r l m+r^2 m^2=(h-c^2)H/h.                 (2)
The left form is positive definite, and at a real conic point is positive, so h-c^2>0 and H is positive definite. At every such point h=c^2+l^2-r l m+r^2m^2. The exact sum of squares
    4[7h-3(l+c)^2]=7(2rm-l)^2+(3l-4c)^2
gives x^2<=7h/3. Exchange the two forms to get y^2<=7h/3. Hence x^2+y^2<=14h/3<8h, contradicting admissibility. QED.

For h=5 and common odd arguments >=5, this applies to every representation with independent linear directions whenever the common level is even about the conic center; this condition is automatic if one representation is homogeneous. Combined with A25's [homogeneous-conic theorem](conic-and-joint-norm-rank-agent25.md), there are at most two such independent-direction pairs, modulo signs and exchange. This is stronger than merely bounding the number of affine identities: it rules out an admissible triple of independent affine pairs in the even-level lane.

## 2. Bounded even-level families including dependent directions

Assume now h=5, H rational nonsingular, the common F nonconstant and even, rational affine forms and a common point with all arguments odd >=5. There are at most SIX distinct unordered sign classes of affine identities on H=h.

The independent-direction classes are homogeneous by Section 1 and number at most two by A25. For the dependent classes write x=a l+c, y=b l+d with a,b not both zero and l a nonzero rational homogeneous linear form. The common F=P(l), a univariate polynomial of degree four with leading coefficient a^4+b^4>0. Constant pairs cannot realize a nonconstant F. There are at most two directions of l across all dependent pairs: over complex null coordinates U,V, choose H=h UV (after scaling), so the conic is UV=1 and l=alpha U+beta/U. The coefficients of U^4 and U^-4 in F are (a^4+b^4)alpha^4 and (a^4+b^4)beta^4. For indefinite H use real coordinates: if one is zero all directions coincide, otherwise equality of the two extremal coefficients forces (alpha',beta') proportional to (alpha,beta) or (alpha,-beta). For positive definite H choose conjugate null coordinates U,V (real points have V=bar U), so beta=bar alpha and the ratio alpha'/alpha is either real or purely imaginary, again at most two real directions. These statements compare the same fixed coordinates for all pairs.

Within a fixed direction, the rational functions x,y are affine polynomials of one real parameter l. A nonzero l has infinite range on a nonsingular real conic (a finite range would put the conic in finitely many lines), so their equalities on the conic are polynomial identities in l. Apply the nonconstant affine-line case of A25's theorem to obtain at most two unordered sign classes for that direction, at the same admissible parameter. The total is at most 2+2*2=6. This bound does not assume independent linear directions in every pair. It does not assert that 6 is sharp.

## 3. Halving the general bounded-degree rational-family bound

Let D be a fixed nonzero real polynomial, deg D<=d, d>=1. Let K be nonconstant in R(t). Consider all pairs x=X/D, y=Y/D, deg X,deg Y<=d, with f_h(x)+f_h(y)=K and common real t0, D(t0)!=0, x(t0)^2,y(t0)^2>h. Identify independent signs and exchange.

**Theorem.** There are at most d*2^(2d) such unordered classes. In particular arbitrary affine forms on a fixed real nonsingular conic give at most 32, instead of A25's 64. The conic has a real rational parametrization by homogeneous binary quadratics; use its common denominator of degree at most two and parametrize the common finite point away from infinity.

For completeness we give a short square-phase proof using a generic-polynomial argument (an alternative to A25's phase lemma). Homogenize X,Y,D to binary forms of degree d, denoted X,Y,W. Set P=X^2-hW^2, Q=Y^2-hW^2 and N=P^2+Q^2, a fixed nonzero homogeneous binary form of degree 4d. Then N/W^4=K+2h^2 is nonconstant. With A=P+iQ, B=bar A=P-iQ, N=AB. A projective root of N fixed by complex conjugation has half its multiplicity in A; a nonreal conjugate pair with multiplicity m at each root permits m+1<=2^m allocations. Since sum m<=2d, there are at most 2^(2d) projective classes of A. In each realized class fix one A_0,B_0 with A_0 B_0=N, B_0=bar A_0. All other A=lambda A_0, B=lambda^-1 B_0 with |lambda|=1.

### 3.1 At most 4d candidate square phases per root allocation

Choose binary coordinates so the common parameter is [1:0]. Put
    T(lambda)=lambda^2 A_0+2h lambda W^2+B_0.
For a phase where X^2 exists, T=2lambda X^2. Write T=sum_{j=0}^{2d} p_j(lambda) s^(2d-j)t^j, each p_j degree<=2 in lambda. At admissible phases p_0=2lambda X(1,0)^2!=0; p_0 is not the zero polynomial because its lambda coefficient is 2h W(1,0)^2. In C(lambda)[t], the normalized square root of T(lambda,1,t)/p_0 starts with 1 and has coefficients c_j recursively determined by
    2c_j=p_j/p_0-sum_{i=1}^{j-1} c_i c_{j-i}.
For j>=1, c_j=B_j/p_0^j where B_j is a homogeneous polynomial of degree j in p_0,...,p_j with rational coefficients. The square condition for p_0!=0 is equivalent to c_{d+1}=...=c_{2d}=0: the truncated root through degree d then squares to the entire degree-2d polynomial. Each B_j(lambda) has degree<=2j<=4d.

At least one of these B_j(lambda) is nonzero. Otherwise T is a scalar times a square over C(lambda). Clear denominators of the homogeneous square root to obtain a primitive binary form R over C[lambda], using Gauss's lemma for the UFD C[lambda]; then T=g(lambda) R^2 with g in C[lambda]. Degree in lambda is exactly 2, so either R is independent of lambda or R has degree one in lambda and g is constant. In the first case A_0,B_0,W^2 are all proportional to R^2, making N/W^4 constant. In the second absorb the nonzero constant into R and write R=lambda U+V. Coefficient comparison gives U^2=A_0, V^2=B_0, UV=h W^2, again N=h^2 W^4. Both contradict nonconstancy. Thus some nonzero B_j has at most 4d complex roots, bounding all square phases with p_0!=0. No algebraic square criterion is used at p_0=0.

### 3.2 New simultaneous-phase pairing

For each admissible ordered pair, lambda satisfies the X-square condition and -i lambda satisfies the same condition for Y, because
    hW^2+Re(-i lambda A_0)=hW^2+Im(lambda A_0)=Y^2.
Both have p_0!=0 at the common point. Moreover lambda A_0(1,0) lies in the *open first quadrant*, since its real and imaginary parts are (X^2-hW^2),(Y^2-hW^2)>0 there. Thus lambda and -i lambda lie in disjoint open quadrants after multiplication by the fixed nonzero A_0(1,0). Distinct admissible lambda produce disjoint two-element sets {lambda,-i lambda}. The preceding 4d square-phase budget therefore permits at most 2d admissible ordered classes per allocation. Each phase determines X^2,Y^2, hence the pair up to signs.

Total ordered sign classes <=2d*2^(2d). Exchange fixes a class only when X^2=Y^2. At most one such class is admissible: its shifted square P satisfies 2P^2=N, and the two possible signs of P cannot both be positive at the common point. Since the ordered bound is even, taking exchange orbits gives <=d*2^(2d), as claimed.

The strict positivity at a common parameter is essential to the disjoint quadrant argument. We make no improvement claim without that hypothesis. This is a fixed-degree, fixed-common-denominator identity bound, not a bound for isolated integral representations at a constant E. In particular it cannot by itself prove the uniform unlisted R(E) needed in the A30/A123 near-full reduction.

## 4. Formal checks and next obligation

[AffineQuartic9.lean](../sims/AffineQuartic9.lean) checks seven exact integer algebraic identities: odd part, cubic division, the translation sum-of-squares, two binary-quartic square relations, generic-square norm and binomial embedding. Local Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, reports only propext, Classical.choice and Quot.sound. The rational-function, root-allocation, conic and inherited A25 arguments remain prose. Independent mathematical and external novelty review pending.

For B(a)=binom(a+4,4), 384 B(a)=f_5(2a+5)+9. All actual arguments are odd >=5. The even-level result removes translated independent directions as a route to new triple families; the phase bound removes all bounded-degree fixed-denominator families as a route to unbounded multiplicity. General non-even triples, families of increasing degree, and isolated integer triples remain open. No original result count changes.
