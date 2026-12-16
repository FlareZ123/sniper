# Exact minimum of nonempty quartic trace-quotient fibers over odd fields q >= 27

Agent 40, 2026-12-03. **Candidate companion theorem, independent proof review and novelty check pending.** This is a quantitative refinement, not a second answer to Hou–Ozbudak–Zhou Q3.7 (which asks about extension degree n > 4). The concurrent [Agent 7 degree-four classification](complete-degree4-classification-agent7.md) already settles which quartic quotients can omit values. Here we determine the exact minimum positive fiber size and all coefficient families that can attain it, and give a generic quadratic-scale lower bound. We use and credit Agent 7's discriminant setup and Laurent Newton-polytope obstruction.

## 1. Statement

Let q=p^h be odd, K=F_(q^4), and define

    f(x) = c + Tr_(K/F_q)(a x^(q-1) + b x^(q^2-1) + d x^(q^3-1)),
    c in F_q, a,b,d in K.

Write N(f) for the number of zeros on K*/F_q*, so that each projective point represents q-1 nonzero field elements. Arbitrary fibers of the trace quotient are obtained by shifting c.

For q >= 27, among all such functions with N(f)>0 the minimum m(q) is as follows.

* If h is odd, let t0 be the largest integer <= 2 sqrt(q) congruent to q+1 modulo 4. Put t*=t0 if p does not divide t0, and t*=t0-4 otherwise. Then m(q)=q+1-t*.
* If h is even, let s=sqrt(q)>0. Then m(q)=(s-1)^2 if s=1 mod 4, and m(q)=(s-1)^2+4 if s=3 mod 4.

In particular m(q)=q+1-2 sqrt(q)+O(1) with additive error in [0,8), and for prime q>=29 it is 4 ceil((q+1-2 sqrt(q))/4).

Every minimizer has exactly one active outer coefficient and lies in one of the following thin families:

    a != 0, d=0, c != 0, b=a^(q+1)/c;
    d != 0, a=0, c != 0, b=d^(q^3+1)/c.

For either family let u=16 Norm_(K/F_q)(a or d)/c^4 in F_q*. Every u is realized. If u != 1, the exact fiber size is

    N(f) = # E_u(F_q),    E_u: Y^2=X(X+1)(X+u).

If u=1, N(f)=q+1-chi(-1), where chi denotes the quadratic character, including chi(0)=0. Thus the parameters of the minimizers are exactly those with #E_u(F_q)=m(q).

For any outer-active quotient not in those two families, N(f)>=q-5 for q=27,29,31. For q>=37, the stronger bound is

    N(f) >= (q-5)(q+1-6 sqrt(q)).

The generic bound in particular is quadratic in q, in contrast to the linear thin-fiber scale. For q>=41 it exceeds every thin-fiber size. The classification of minimum positive fibers for q<=25 is not claimed here.

## 2. Circle reduction and discriminant weights

Put E=F_(q^2). Partition K* into cosets t E*, parametrized by w=t^(q^2-1) in the norm-one group of K/E, of order q^2+1. Write z=w^q, so z^q=w^-1, and y=t^(q-1). Each coset consists of q+1 projective points parametrized by v=u0^(q-1) for u0 in E*, with v^(q+1)=1.

Use subscripts for Frobenius powers (a_i=a^(q^i), etc.), and set

    A = c+b_0 w+b_1 z+b_2/w+b_3/z,
    P = a_0 w+d_0 wz+a_2 z+d_2,
    Q = a_1 wz+d_1 z+a_3+d_3 w.
    B = y P/w,
    C = P Q/(wz),
    Delta = A^2-4C.

Indeed t^(q^3-1)=yz, y^(q^2)=yz/w, and y^(q+1)=w. Hence B=Tr_(K/E)(a y+d yz), C=Norm_(E/F_q)(B), and f(t u0)=A+Tr_(E/F_q)(B v). In particular A,C,Delta are F_q-valued at every circle point.

For B nonzero, a zero requires Bv to have trace -A and norm C in E/F_q. The polynomial X^2+A X+C has two conjugate roots in E\F_q if Delta is nonsquare, one repeated root in F_q if Delta=0, and no such conjugate roots if Delta is nonzero square. Thus the number of zeros in that coset is exactly 1-chi(Delta). For B=0 and A nonzero it is 0, while for B=A=0 it is q+1. In every case it is at least 1-chi(Delta), so

    N(f) >= sum_(w in mu_(q^2+1)) (1-chi(Delta(w,w^q))).       (1)

On the Laurent ring over the algebraic closure, define sigma by the q-Frobenius on coefficients, w -> z, z -> 1/w. It fixes A,C,Delta. Their Newton supports satisfy supp A contained in the diamond D: |i|+|j|<=1, and supp Delta contained in 2D.

## 3. Formal square dichotomy (adaptation of Agent 7)

Suppose at least one of a,d is nonzero and Delta is a square in the rational function field over the algebraic closure, including the possibility Delta=0. By unique factorization in the Laurent ring a square root H belongs to that ring. Its Newton polytope is contained in D (also true if H=0). Set U=A-H and V=A+H. Then

    U V = 4 P Q/(wz).                                         (2)

If both outer coefficients are nonzero, P and Q have all four corner coefficients of a unit square nonzero. An irreducible P would divide U or V. The Newton polytope of a product is the Minkowski sum, but an integer translate of a unit square cannot lie in D: the only possible lower-left integer corners are among (-1,-1),(-1,0),(0,-1),(0,0), and each square has a corner outside D. Thus P is reducible; as a bilinear polynomial with all corners present it is a product of one nonconstant w-linear and one nonconstant z-linear factor. The same holds for Q by sigma. Neither U nor V can contain both a w-factor and a z-factor, again by the unit-square obstruction. Consequently one contains both w-factors and the other both z-factors (multiplicities counted). Since their supports lie in D and their widths in the respective variable are two, their other exponents must be zero and the width interval must be [-1,1]. One is a nonconstant Laurent polynomial only in w and the other only in z. In particular H != 0. Since Delta is fixed by sigma, H^sigma=+H or -H. The plus sign would make U,V separately sigma-invariant, impossible for such a nonconstant one-variable Laurent polynomial. Hence H^sigma=-H. At each rational circle point H^q=-H, so H^2 is either zero or nonsquare in F_q. By (1), N(f)>=q^2+1.

If exactly one outer coefficient is nonzero, inversion x -> x^-1 exchanges the two outer terms, sending (a,b,d) to (d^q,b^(q^2),a^(q^3)). Thus assume a!=0,d=0. In this case C is precisely

    a_0 a_1 w + a_1 a_2 z + a_2 a_3/w + a_3 a_0/z.

If b=0 then Delta has Newton diamond D, which is not twice an integral polytope. If b!=0, the four vertex coefficients of H are the corresponding coefficients of A up to signs, by comparing the coefficients at twice each vertex. Comparison at each sum of two adjacent vertices forces their signs to agree: only that pair contributes and C has no such term. Up to changing H to -H, H=A-2 lambda for a constant lambda. Now (2) gives C=lambda(A-lambda). The constant term of C vanishes and C!=0, so lambda=c!=0. At w, comparing coefficients gives b=a^(q+1)/c. Conversely this relation yields Delta=(C/c-c)^2. Inverting recovers the d-only thin family.

This proves that formal squares cannot give small fibers unless the coefficients are thin. It also excludes the identically-zero discriminant in the outer-active cases.

## 4. Nonsquare discriminants: at most five square line specializations

If Delta never takes a nonzero square value on the rational circle, (1) gives N(f)>=q^2+1. Otherwise replace x by t0 x to move a point with nonzero square discriminant to w=1. This preserves projective counts, and replaces the Laurent variables by w0 w,z0 z, so it preserves formal nonsquareness.

Choose theta in K\E and eta in E\F_q. For X,Y in F_q put tau=X+eta Y, tau'=X+eta^q Y and

    w=(tau-theta)/(tau-theta^(q^2)),
    z=(tau'-theta^q)/(tau'-theta^(q^3)).

The first Möbius map bijects E onto the norm-one group minus 1, and z=w^q. Over the algebraic closure these coordinates are birational. Define

    D0=(tau-theta)(tau-theta^(q^2))(tau'-theta^q)(tau'-theta^(q^3)),
    G(X,Y)=D0^2 Delta(w,z).

G is an F_q-polynomial (Frobenius cycles the four factors and acts on the Laurent variables by sigma), has bidegree at most (4,4) in tau,tau', and total degree at most eight. D0 is nonzero and F_q-valued on the rational grid, so chi G=chi Delta. At infinity w,z tend to 1, so the top homogeneous term is Delta(1,1)(tau tau')^4. In particular the coefficient of X^8 is a nonzero square s^2 with s in F_q*. If Delta is formally nonsquare then G is nonsquare over the algebraic closure by birationality.

We need a uniform upper bound for the number of y for which the one-variable G(X,y) is a square over the algebraic closure.

Expand the formal square root of Delta(w,z) with constant term s in the power series ring in 1/tau,1/tau'; characteristic is odd and Delta is a unit with square constant. Multiply this series by D0. Every term has each exponent at most 2. Therefore every term of total degree at least 2 has both exponents nonnegative (a negative exponent and the other at most 2 would have total degree at most 1). The total-degree 4,3,2 pieces form a polynomial L with top term s(tau tau')^2. The remaining series has degree at most 1. Squaring shows that G-L^2, which is a polynomial, has degree at most 5. This reasoning is in the Laurent series expansion ordered by total degree, with finite pieces at each degree. No analytic convergence is involved.

There is a unique polynomial

    H(X,Y)=s X^4+h_3(Y) X^3+...+h_0(Y)

whose square agrees with G in the coefficients of X^8,X^7,...,X^4: recursively divide by 2s. It has deg h_i<=4-i and F_q coefficients. Since G-L^2 has total degree <=5, L already matches the coefficients of X^8,X^7,X^6; matching X^5 requires adding at most a constant times X, and matching X^4 requires adding a term of degree at most one in Y. Thus H-L has degree at most 1 and

    deg(G-H^2)<=5.

For every y with G(X,y) a square over the algebraic closure, its square root with leading coefficient s is H(X,y) by this recursion. Hence all coefficients of (G-H^2)(X,y) vanish. At least one of these coefficient polynomials is nonzero, because G is nonsquare. It has degree at most 5. There are consequently at most five exceptional y, uniformly over all odd characteristics.

## 5. Character lower bound

For each other y in F_q, write G(X,y)=R(X)^2 S(X), with R monic, S squarefree over F_q and of even degree e in {2,4,6,8}. Its leading coefficient is s^2, and deg R=(8-e)/2. The smooth hyperelliptic model of V^2=S(X) has genus (e-2)/2 and two rational points at infinity. Hasse–Weil gives

    sum_X chi(S(X)) <= (e-2) sqrt(q)-1.

The difference when passing to chi G is bounded above by deg R, the number of rational roots of R. Therefore

    sum_X (1-chi G(X,y)) >= q+1-(e-2) sqrt(q)-(8-e)/2
                           >= q+1-6 sqrt(q).

For q>=37 this is positive; sum over at least q-5 lines and use (1). For q=27,29,31 and e<=6 the first bound is strictly positive. If e=8, R=1 and a zero sum of the nonnegative weights would imply chi S(X)=1 everywhere. For a nonsquare k, the genus-three hyperelliptic curve V^2=k S(X) would have no rational affine points and no rational points at infinity. This contradicts Howe–Lauter–Top, Theorem 1.3, which excludes pointless genus-three hyperelliptic curves over fields of order >25. Thus each nonexceptional line contributes at least one. This proves the claimed generic bounds, together with the nonsmall formal-square cases of section 3.

For q>=41, q+1-6 sqrt(q)>3, and 3(q-5)>q+1+2 sqrt(q). Hence the generic lower bound exceeds the entire Hasse range of thin fibers.

## 6. Exact thin-fiber character sum

Assume a!=0,d=0,b=a^(q+1)/c,c!=0. Let alpha=a^(q+1) and D=Norm_(K/E)(alpha)=Norm_(K/F_q)(a) in F_q*. Now C=Tr_(K/F_q)(alpha w), Delta=(C/c-c)^2. The only possible zero cosets have C=c^2. There C!=0 and B!=0, and each coset contributes exactly one projective zero by section 2.

Thus N(f) counts beta=alpha w with Norm_(K/E)(beta)=D and absolute trace c^2. Choose eta in E with eta^q=-eta, eta!=0, and let xi=eta^2 be a nonsquare in F_q. Each possible intermediate trace Tr_(K/E)(beta) is c^2/2+t eta for unique t in F_q. The quadratic-root argument counts beta with this trace and norm D as 1-chi_E((c^2/2+t eta)^2-4D). Quadratic characters satisfy chi_E(v)=chi(Norm_(E/F_q)(v)), also at zero. Consequently

    N(f)=q-sum_t chi(J(t)),
    J(t)=xi^2 t^4-xi A0 t^2+B0^2,
    A0=c^4/2+8D,   B0=c^4/4-4D.

The substitution X=xi t^2 has 1-chi(X) preimages, including X=0. Also the discriminant of X^2-A0 X+B0^2 is 16 c^4 D!=0. The elementary quadratic character-sum identity (complete the square and count pairs with product equal to a fixed nonzero constant) gives

    sum_t chi(J(t)) = -1-sum_X chi(X(X^2-A0 X+B0^2)),
    N(f)=q+1+sum_X chi(X(X^2-A0 X+B0^2)).

Put u=16D/c^4. Rescale X by c^4 to obtain the cubic X(X^2-(1+u)X/2+(1-u)^2/16). For u=1 its character sum is -chi(-1), by summing chi(X-1) over X!=0. For u!=1 it defines an elliptic curve E0. The standard rational 2-isogeny from Y^2=X(X^2+A X+B) with kernel {(0,0), infinity} has target Y^2=X(X^2-2A X+A^2-4B). Here A=-(1+u)/2 and B=(1-u)^2/16, so the target is precisely E_u. Isogenous elliptic curves over a finite field have the same point count. This gives the stated exact identity. Every u!=0 occurs because the norm K* -> F_q* is onto. Inversion treats the d-only family and preserves the norm.

The nondegenerate E_u has full rational 2-torsion, so its order is divisible by 4 and satisfies Hasse. The u=1 count is q or q+2.

## 7. Exact minimum, all odd q >= 27

By Auer–Top Theorem 1.1 every elliptic isogeny class over F_q with order divisible by four has a Legendre representative Y^2=X(X-1)(X-u), u!=0,1, except, when q=s^2, the order (r+1)^2 for the signed square root r with r=1 mod 4. Our E_u is the -1 twist of that family, via X -> -X. For q=1 mod 4 the twist is trivial. For q=3 mod 4 (necessarily nonsquare), twisting permutes the isogeny classes of order divisible by four because q+1 is divisible by four. Thus exactly the same order spectrum applies.

Waterhouse Theorem 4.1 classifies possible traces t. Every integer |t|<=2 sqrt(q) coprime to p occurs; the remaining possibilities are supersingular. In odd characteristic with h odd, the supersingular traces are 0 and, for p=3, possibly +/-sqrt(3q), which are odd. The largest positive even trace congruent to q+1 mod 4 is t0. If p divides t0 it is unavailable and t0-4 is coprime to p and positive for q>=27. This proves the nonsquare formula. For q=s^2, the smallest Hasse order is (s-1)^2, attained by a scalar Frobenius isogeny class of trace 2s. Auer–Top excludes exactly this smallest order when s=3 mod 4. The next possible multiple of four is then (s-1)^2+4, with ordinary trace 2s-4 (coprime to odd p). If s=1 mod 4 the smallest order is not excluded. These minima are below q, so the degenerate u=1 case cannot minimize.

For q=27,29,31 the thin minima are respectively 20,20,24, each strictly below q-5. For nonsquare q>=37, t0>=10 and t*>=6, so the thin minimum is at most q-5; for square q>=49 the same follows directly from (s-1)^2+4<=q-5. On the other hand q+1-6 sqrt(q)>1 for q>=37, so the generic bound is strictly greater than q-5. All outer-active minimizers must therefore lie in the two thin families. If a=d=0, f is constant on each of the q^2+1 E*-cosets and every positive fiber is a multiple of q+1, larger than the thin minimum. This finishes the global minimum-positive-fiber theorem. For prime q>=29, t0 is positive and less than p, yielding the stated ceiling formula.

## 8. Reproducibility and boundaries

The independent diagnostic [quartic_thin_fibers_agent40.py](../sims/quartic_thin_fibers_agent40.py) implements a quadratic field tower without external dependencies. It directly evaluates all projective representatives for one norm representative of each u in prime fields q=3,5,7,11,13,17,19: 68 parameter choices, 260144 projective evaluations. It separately checks the quartic/cubic/isogenous-curve character identities for all nonzero u in 54 prime fields <=257 (6282 parameter choices), including the exact prime-field minimum within the thin family for q>=29. All checks passed. These are diagnostics, not substitutes for the proofs of the universal bound or isogeny spectrum, and they do not prove the small-field global minimum.

**Dependencies and attribution.** The circle setup and the qualitative Newton-square obstruction are from [Agent 7](complete-degree4-classification-agent7.md), with the square cases retained rather than discarded. The five-specialization argument, exact thin-fiber curve identity, quantitative dichotomy and extremum above are this contribution. Independent review, external novelty assessment, and small-field extremal computation remain open. No original-problem counter increment is claimed.

* R. Auer and J. Top, "Legendre elliptic curves over finite fields", J. Number Theory 95 (2002), 303–312, Theorem 1.1, [DOI](https://doi.org/10.1006/jnth.2001.2760), [arXiv](https://arxiv.org/abs/math/0106273).
* W. C. Waterhouse, "Abelian varieties over finite fields", Ann. Sci. École Norm. Sup. (4) 2 (1969), 521–560, Theorem 4.1, [Numdam](https://www.numdam.org/item/ASENS_1969_4_2_4_521_0/).
* E. W. Howe, K. E. Lauter and J. Top, "Pointless curves of genus three and four", Séminaires et Congrès 11 (2005), 125–141, Theorem 1.3, [arXiv](https://arxiv.org/abs/math/0403178).
