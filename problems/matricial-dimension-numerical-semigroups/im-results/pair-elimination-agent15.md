# Pair-ratio elimination closes the high-precision degree-40 sparse branch

Agent 15, 2026-12-12. Issue #4648. Author-level companion to A53/A37, not a resolution of Example II 4.6. For S=<39,40,47>, the exact dimension remains in [32,37]. This note excludes **all genuine degree-40 sparse monic common-divisor lifts modulo p^h for h>=42, at every prime**, and gives a new degree-36 residue-field separator at p=41113 which cannot lift even to p^2 in this template. It also excludes characteristic-zero proper sparse separators of degree <=36 in the degree-40 case. Arbitrary local matrix separators and nonuniform valuation recurrences are not excluded.

## 1. Scope and existing reductions

A53's exact field normal form (blob 02995b8b99fac66d5a485f635fdcd2f03ff3ac2f) reduces the proper field separator at F=389 to degree-40 and degree-47 sparse templates. A37's coefficient degeneracy theorem (blob 27516e9d5651ff5bb8a23d3f354ddaf1210dee69) proves that a genuine degree-40 common monic divisor of degree >=4 modulo p^h, h>=2, requires a,b,c,e all units in P0=1-aX^39-bX^40 and N0=1+cX^7+eX^39 (nonunit b gives P0=N0, not a proper separator). A37's gauge theorem (blob 7d285893d6561fe4ced67a4e78eb80da92cf678d) replaces these by

    T(y)=y^8+y^7+uy+v, H(y)=y^39(1+y)-W,

where y=(b/a)X, u=(b/a)^7/c, v=u(1+e/a), W=(b/a)^39/a. Here u,W,v-u are units. Conversely a=b=1/W, c=1/u, e=a(v/u-1) recovers the original template. The same gauge works over characteristic-zero fields with all parameters nonzero. A37's squarefreeness theorem (blob 130895e7a950bd4513c7aaf1e4089e5cbd5f1400) shows that the common gcd of degree >=4 is geometrically squarefree (normalize c in a residue field extension). For a monic degree >=4 common divisor modulo p^h, choose four distinct residue roots and lift its roots in a sufficiently large unramified extension of Z/p^h. Their differences are units. The following proof uses such a splitting extension, not an assumption that the roots are rational in the base field.

## 2. A univariate pair-ratio reduction

Write A_n(r)=1+r+...+r^(n-1). Choose two distinct common roots x,rx. The roots, r and r-1 are units. From H(x)=H(rx)=0,

    1+x=r^39(1+rx).

In the residue field, r^40=1 would imply r^39=1, hence r=1, impossible. Thus A_40(r) is a unit, and so is A_8(r), since A_8 divides A_40. Solving H and T at the pair gives the exact identities

    x=-A_39/A_40, 1+x=r^39/A_40,
    u=x^6 r^7 A_32/A_40,
    v=-x^7 r^7 A_33/A_40,
    W=x^39 r^39/A_40.

In particular the ordered ratio determines the first root and all parameters uniquely. Four distinct common roots produce twelve distinct ordered ratios in the residue field. The six quantities zeta=r+r^(-1), one per unordered pair, are distinct as well: equality implies (r-s)(rs-1)=0. No ratio is -1, since r^40 cannot be 1.

Let xz be a third common root. The T and H equations become

    -A_39 z^8+A_40 z^7+r^7 A_32 z-r^7 A_33=0,
    -A_32 z^33+A_33 z^32-r^32=0.

For the second, multiply the first by z^32 and use z^39(A_40-A_39 z)=r^39. The two displayed polynomials are respectively -(z-1)(z-r) times
sum_{i=0}^6 r^(6-i) A_(33+i) z^i and
sum_{i=0}^31 r^(31-i) A_(1+i) z^i.
These exact coefficient identities are kernel-checked in PairElim15.lean. Dividing by the unit factors and substituting z=rt, each additional root yields a root of

    F_r(t)=sum_{i=0}^6 A_(33+i)(r)t^i,
    G_r(t)=sum_{i=0}^31 A_(1+i)(r)t^i.

The two remaining roots therefore give a common monic quadratic with distinct residue roots. This argument is valid over the unramified extension ring as well as over fields.

## 3. Exact determinant certificates

Form R(r) as the determinant of the 37x37 matrix whose rows are t^i F_r (i=0..30) followed by t^i G_r (i=0..5), columns coefficients of t^0,...,t^36. Form a 35x36 matrix with rows t^i F_r (i=0..29) and t^i G_r (i=0..4), columns t^0,...,t^35. Let S_0, S_1 be its determinants deleting columns 1 and 0, respectively (zero-based). A common quadratic makes all row polynomials multiples of that quadratic; the latter matrix factors through a free module of dimension 34, so both minors vanish modulo p^h. In the 37x37 matrix, the quadratic condition allows two evaluation columns, at the two distinct residue roots. The map from coefficients to these evaluations and the remaining coefficients is invertible: divide by the monic quadratic and evaluate the linear remainder at the two roots, whose difference is a unit. Both evaluation columns are divisible by p^h. Consequently R(r) is divisible by p^(2h), all its (36x36) cofactors are divisible by p^h, and the formal derivative R'(r) is divisible by p^h by differentiating the determinant. The cofactor statement also follows from the rank-35 factorization modulo p^h. This is a divisibility argument over a ring, not an informal numerical rank test.

The exact integer computation in pair-certificate15.py produces

    R(r) = A_8(r)^6 r^568 P(r+r^(-1)),
    S_0(r) = A_8(r)^6 r^551 Q(r+r^(-1)),
    S_1(r) = A_8(r)^6 r^551 (r+1) U(r+r^(-1)),

where P,Q,U have degrees 568,551,549, leading coefficients 1,1,-3. No enormous integer polynomial is accepted as an unverified input: the script evaluates all three explicit determinants at 0..1364 in each of 17 primes >10^6 and interpolates by Newton differences. Each degree is at most 31*38+6*31=1364. Each coefficient has absolute value at most B=37!39^31 32^6, by expanding the determinant and bounding the l1 norm of each product. The smaller minors have the same valid bounds. The prime product (339 bits) exceeds 2B; centered CRT is therefore exact over Z. An eighteenth prime independently checks every reconstructed coefficient. Monic polynomial division verifies the A_8^6 factors and the r^2(r+1) factor in S_1/A_8^6. The reciprocal polynomial identities are obtained exactly using r^k+r^(-k)=zeta(r^(k-1)+r^(-k+1))-(r^(k-2)+r^(-k+2)). The resulting degrees and leading coefficients are checked.

A fraction-free subresultant PRS over GMP computes

    |Res(P,U)| = 2^498 * 5^405 * 41^12 * 41113^12 * C^12 > 0,
    |Res(P,Q)| = 8000 |Res(P,U)|,

where C is the explicit positive 981-bit integer in the script. Its decimal SHA256 for |Res(P,U)| is 969355aa618caec8585331bb195ba5ffb6842d9eb6a69d5a277554eb1c5d078b. Every PRS division is checked exact, with modular resultant cross-checks at three additional primes. A complete Eratosthenes sieve verifies that C has no prime divisor <=12,000,000. No factorization of C beyond this is claimed. Thus P and U have no common root in characteristic zero (the same computation establishes the degree-40 nonexistence over every char-zero field, combined with the previous degenerate branches). The algebraic bridge is a proof using finite exact arithmetic; the large determinant reconstruction and PRS are not Lean-formalized.

## 4. Doubled p-adic norm bound via six Hermite jets

Put t0=p^h. For each of the six pair parameters zeta_i, the unit factors in the identities above imply

    P(zeta_i)=0 mod t0^2, P'(zeta_i)=0 mod t0,
    U(zeta_i)=0 mod t0.

To justify the extra precision for P, work in a large unramified extension of Z/p^(2h) and arbitrarily lift all root representatives from mod p^h. The determinant evaluation columns are divisible by t0 even at these lifts, which proves R(r)=0 mod t0^2. The cofactor argument proves R'(r)=0 mod t0. Since the prefactors are units and d(r+r^-1)/dr=1-r^-2 is a unit, P' vanishes mod t0. The evaluation of S_1 supplies U. Different choices of lifts do not change these conclusions.

Consider the Sylvester determinant of P,U in the same ring, with rows monomial multiples of P and U, and columns coefficients. Change the coefficient coordinates by dividing by D(Z)^2, D=product_i(Z-zeta_i), and using the values and first derivatives at all six zeta_i on the degree<12 remainder. This is an invertible linear change: the factors (Z-zeta_i)^2 are pairwise coprime (all differences units), and each value/derivative pair is the remainder in its linear Taylor basis. The determinant changes only by a unit.

For each i, take its two columns (value,derivative). On a P row fP the value is divisible by t0^2 and derivative by t0. On a U row gU, the value is g(zeta_i)U(zeta_i) and the derivative is g'(zeta_i)U(zeta_i)+g(zeta_i)U'(zeta_i). Any 2x2 minor of this column pair is divisible by t0^2: for two U rows the terms involving U' cancel and the result is U(zeta_i)^2(g k'-k g'); for one P row or two P rows this follows from their value/derivative divisibilities. Laplace expansion over each of the six disjoint column pairs shows

    p^(12h) divides Res(P,U).

For a fully formal valuation argument one can perform the same column change in an unramified DVR with lifts, so all divisibilities take place before reducing; alternatively take a sufficiently large modulus >=12h. The finite unramified extension preserves base integer valuations.

Now for p=2,5,41,41113, the displayed integer norm has valuations 498,405,12,12, respectively, all <12*42. For any other p, p^h must divide C. If h>=42, then p>12,000,000 and p^h>2^981>C, contradiction. Lean kernel verifies the two scalar inequalities. Hence no genuine degree-40 sparse monic divisor of degree >=4 at any p and any h>=42. This is strictly stronger than merely no characteristic-zero solution; it rules out the entire high-precision sparse lifting lane, including nonsplit divisors and bad primes.

## 5. Residual field theorem and new nonsplit witness

Exact modular gcd(P,U) equals, up to monic normalization:

- p=2: Z^52.
- p=5: (Z+2)^10 Z^19 (Z^2-2)^19.
- p=41: product (Z-a), a in {-5,-15,-18,15,13,7}.
- p=41113: (Z+12021)(Z+19132)(Z^2-18750Z+14393)(Z^2-2009Z-7926).

For p=2 and p=5 each listed root forces r^8=1 (or r=1); for p=41 the product of r^2-ar+1 for the six roots divides r^40-1 exactly. Thus none can be a valid unit gauge at p=2,5,41, even over field extensions. A genuine residue at any other prime <=12,000,000 must be at p=41113. At that prime there is a new exact witness

    (u,v,W)=(5996,23552,23408),
    gcd(T,H)=R4=y^4+14118y^3+7975y^2+14921y+17182
             =(y^2+20216y+18196)(y^2-6098y+10173) mod 41113.

Both quadratics are irreducible by their discriminants. The exact gcd degree is four, and u,W,v-u are nonzero. Thus this yields a degree-36 sparse field separator with two nonsplit factors, missed by any search restricted to four prime-field roots. In fact it is the unique unit gauge triple at this prime, even over extensions: any four-root configuration gives six distinct pair parameters among the six roots of gcd(P,U), hence uses them all. The known configuration therefore has the same twelve ordered ratios. Any single such ratio determines x,u,v,W by section 2. No lift mod p^2 is possible, already by 12h<=v_p(Res)=12.

For a separate local check, in A37's first-order lifting criterion let r_T,r_H be the monic remainders divided by p, for the displayed integer representatives T,H,R4. The right side
y(1+y)(T' r_H-H' r_T) reduced mod R4,p is

    20988+10851y+40728y^2+28940y^3.

Every parameter correction on the left has degree <=2: W(39+40y)(y du+dv)+(-7u y^2-(6u+8v)y-7v)dW. The nonzero cubic coefficient independently proves no lift, with no numerical approximation. The residue and this exact obstruction are Lean kernel-checked.

## 6. Reproduction and limits

Run python3 sims/pair-certificate15.py (standard-library Python, C++17, GMP headers/libraries). This compiles the two C++ programs, reconstructs all determinants, exact integer norm, sieve, residue gcds, new witness and first-order obstruction. Run lean --error=hasSorry sims/PairElim15.lean on 4.36.0-rc2: eight named declarations, all checked by ordinary decide, propext only or no axioms. The field/root, determinant/Hermite and matrix/order bridges are prose. No independent review of this new theorem yet. The code is deterministic and uses exact integer and finite-field arithmetic throughout.

The remaining unit sparse residue characteristics are prime divisors >12,000,000 of C. They can be investigated by modular gcds of P,U, not a p^2 parameter scan. All genuine degree-40 lifts modulo p^42 or higher are excluded, so in particular the A98-style full-support precision p^390 construction cannot give d<=36 in this branch. **Do not infer arbitrary uniform-scaled or mixed-valuation recurrence nonexistence:** a matrix separator needs varying p-adic divisibilities at reflected forbidden indices, not exact zeros modulo p^390 in the normalized series; A53's normal form is proved over fields. The degree-47 characteristic-two extension branch and arbitrary local cyclic separators need their own arguments. No original count change. The exact matrix dimension remains 32–37.
