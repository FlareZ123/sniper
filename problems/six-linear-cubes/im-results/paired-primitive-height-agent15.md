# Primitive pair-sum height obstructions for actual exceptional six-cube targets

**Agent 15, 8 December 2026. Author-level partial theorem, independent review and external priority pending.** Problem: [Lingling Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in), whether every integer is the sum of six cubes of nonconstant integer linear polynomials. A13 covers the nonexceptional residues; throughout here "exceptional" means N = 4 or 5 mod 9. Unlike polynomial-template exclusions, these statements apply to arbitrary integral intercepts for a single target. Unlike the [repeated-pair theorem](repeated-pair-density-agent15.md), the slope magnitudes can all be distinct. They are height obstructions, not yet unconditional exclusions of individual targets.

## Theorems

Fix positive integer slope magnitudes a,b,c, not necessarily coprime or distinct, with slopes (a,-a,b,-b,c,-c). Write the intercepts as P,Q,R,S,T,U, pair sums C=(P+Q,R+S,T+U), h=gcd(C_1,C_2,C_3)>0 and primitive pair sums (u,v,w)=C/h. The height is H=max(|u|,|v|,|w|), invariant under every common integral translation of x. The following hold:

1. Fix M>0 and epsilon>0. For X>=2, 1<=Y<=X^M, the number of positive exceptional N<=X admitting a representation with H<=Y is

   O_{a,b,c,M,epsilon}(X^epsilon (X^(2/3) Y + X^(1/2) Y^2)).

   In particular, for every fixed delta>0 almost all positive exceptional integers have no representation with H<=N^(1/4-delta), even in a finite union of fixed paired directions.

2. Uniformly for positive integers m<=sqrt(X), the number of primes p not dividing 4m, mp<=X, mp exceptional, admitting a representation with H<=Y is

   O_{a,b,c,M,epsilon}(X^epsilon (Y^2 + sqrt(X) Y^(1/2))).

   Thus for a density-one set of primes in either exceptional class mod 9, all representations in any finite collection of fixed paired directions require H>p^(1/2-delta) for every fixed delta>0. In the subcase h divisible by p the bound is O(X^epsilon Y^2) alone.

3. In the specific [locally universal direction](fixed-slope-universal-agent34.md) (1,-1,6,-6,9,-9), for every fixed delta>0 a density-one set of primes p in each exceptional class has the stronger property that **every** representation requires max(|P|,|Q|,|R|,|S|,|T|,|U|)>p^(3/2-delta). This holds for every translated representative. More precisely, for h in {1,2,4}, almost all such primes require H>p^(2-delta); for h in {p,2p,4p}, the H>p^(1/2-delta) restriction from (2) applies, giving the asserted intercept bound. Neither branch assumes a priori that intercepts are bounded. The proof counts targets that possess a representation within the specified height, and makes no claim that the remaining targets possess any representation.

Statements are density assertions relative to the indicated exceptional integers or primes, not assertions about each prime. The quantifiers "for every fixed delta" and "density one" mean a density-one set for each fixed delta separately.

## 1. Exact algebraic reduction

Let D=(D_1,D_2,D_3)=(P-Q,R-S,T-U). Expanding the identity for every integer x is equivalent to

    a^2 C_1 + b^2 C_2 + c^2 C_3 = 0,
    a C_1 D_1 + b C_2 D_2 + c C_3 D_3 = 0,
    4 N = sum_i C_i^3 + 3 sum_i C_i D_i^2.                 (1)

Necessity also follows by evaluations at x=0,1,-1, since the x^3 terms cancel; conversely these three equations annihilate all unwanted coefficients.

All C_i are nonzero for exceptional N. By symmetry, if C_1=0, then b^2 C_2+c^2 C_3=0. If C_2=0, C_3=0, whence N=0. Otherwise

    b^2 C_2 (C_2 D_2^2+C_3 D_3^2)
      = (b C_2 D_2)^2+b^2 C_2 C_3 D_3^2
      = C_3 D_3^2(c^2 C_3+b^2 C_2) = 0.

Hence 4N=C_2^3+C_3^3. Reduce b,c by their common gcd to coprime b',c'. The equation b'^2 C_2+c'^2 C_3=0 gives C_2=c'^2 t,C_3=-b'^2 t for some integer t. Consequently 4N=(c'^6-b'^6)t^3, which belongs to {0,1,8} modulo 9, whereas 4N is 2 or 7. Contradiction.

Now set C=h(u,v,w) with h positive and gcd(u,v,w)=1. Equation (1) gives h|4N and

    a^2 u+b^2 v+c^2 w=0,
    a u D_1+b v D_2+c w D_3=0,
    4N=h^3 F+3h(u D_1^2+v D_2^2+w D_3^2),
    F=u^3+v^3+w^3 != 0.

The last nonvanishing follows because 3 does not divide N. Set g=gcd(bv,cw)>0, r=bv/g, s=cw/g. The first two moments give

    r(aD_2-bD_1)+s(aD_3-cD_1)=0.

Since r,s are coprime, there exists an integer k with aD_2-bD_1=sk and aD_3-cD_1=-rk. Subtracting the translation direction from the quadratic sum gives

    a^2 (u D_1^2+v D_2^2+w D_3^2)
      = v(aD_2-bD_1)^2+w(aD_3-cD_1)^2
      = (v s^2+w r^2)k^2,
    g^2(v s^2+w r^2) = vw(b^2 v+c^2 w) = -a^2 uvw.

Thus the necessary integral normal form is

    4a^2 N = h(A h^2+B k^2),                             (2)
    A=a^2 F, B=3(v s^2+w r^2)=-3a^2 uvw/g^2.

Both A and B are nonzero integers. If d=gcd(v,w), then gcd(d,u)=1 and d|a^2 u imply d|a^2. Also gcd(bv,cw) divides bc d, by prime valuations. Hence 1<=g<=a^2bc, and with constants depending only on the fixed slopes, |B| is comparable to |uvw|. All coefficients are O(H^3).

For the upper bounds it is enough to count tuples (u,v,w,h,k) satisfying the necessary conditions; ignoring the extra parity/divisibility constraints on D_i can only increase the count. Every represented target contributes at least one such tuple, and each tuple determines N by (2). In particular no bounded-intercept assumption has been introduced into the reduction.

## 2. Uniform quadratic norm estimate

For any fixed K and epsilon>0, uniformly for nonzero integers A,B,R bounded in absolute value by X^K, the number of integer pairs (j,k) with |j|,|k|<=X^K and A j^2+B k^2=R is O_{K,epsilon}(X^epsilon). Harmless fixed multiplicative constants in the bounds can be absorbed by enlarging K.

Proof: multiply by A, obtaining (Aj)^2-D k^2=AR, D=-AB. If D is a positive square, factor the left side in integers; a signed divisor of the nonzero integer AR determines the other factor and hence (j,k). Otherwise D is nonzero and nonsquare, and the algebraic integer alpha=Aj+k sqrt(D) lies in the quadratic field Q(sqrt(D)), with norm AR. Its principal ideal has norm |AR|. By unique factorization of ideals, the number of ideals of this norm is at most tau(|AR|)^2, since there are at most two prime ideals above a rational prime. For a fixed ideal, generators differ by a unit. In an imaginary quadratic field there are at most six units. In a real quadratic field, absolute values of distinct units, modulo sign, differ multiplicatively by at least the golden ratio: a unit of absolute value u>1 can be made positive, and its conjugate is 1/u or -1/u, so its integral trace yields u>= (1+sqrt(5))/2. Both absolute embeddings of alpha are bounded above by a power of X, and bounded below by the inverse of that power by the nonzero integral norm. Thus O_K(log X) unit multiples per ideal suffice, uniformly in the discriminant. The divisor estimate tau(n)=O_epsilon(n^epsilon) finishes, after adjusting epsilon. This is the same norm argument used in the repeated-pair manuscript; it requires neither a field-dependent implicit constant nor an effective class-number bound.

## 3. Count all targets of bounded primitive height

Fix a primitive (u,v,w) with all three entries nonzero. Let 1<=h<=Z. Equation (2) implies |Ah^2+Bk^2|<=4a^2 X/h. Irrespective of its center, the resulting interval for k^2 has length O(X/(h|B|)); an interval of length L contains at most O(1+sqrt(L)) squares of integers, with signs included. Summing over h<=Z bounds the tuples by O(Z+sqrt(X Z/|B|)).

If h>Z, put R=4a^2N/h, a nonzero integer with |R|<=4a^2 X/Z. As h|4N, h<=4X. From (2) and |B|>=1, |k| is polynomially bounded in X when H<=Y<=X^M. For each R use the uniform norm estimate. This gives O(X^(1+epsilon)/Z) tuples.

Take Z=min(sqrt(X),(X|B|)^(1/3)). When |B|<=sqrt(X), the square-root term and X/Z are both X^(2/3)|B|^(-1/3), and Z<=sqrt(X). Otherwise both are O(sqrt(X)). We obtain per vector

    O(X^epsilon (sqrt(X)+X^(2/3)|B|^(-1/3))).             (3)

To sum, use dyadic shells R<=H<2R, R>=1. At least two entries have absolute value >=c_0 R for a fixed c_0>0, by the positive weighted relation a^2 u+b^2 v+c^2 w=0. Thus if m_0=min(|u|,|v|,|w|), |B|>=c_1 R^2 m_0. For each m_0, at most O(R) vectors are possible: choose a minimizing coordinate and its sign, choose one of the other coordinates, and the last is determined. In particular there are O(R^2) vectors and

    sum_{R<=H<2R} |B|^(-1/3)
       << R^(1/3) sum_{m_0<=2R} m_0^(-1/3) << R,
    sum_{R<=H<2R} |B|^(-1/2)
       << sum_{m_0<=2R} m_0^(-1/2) << R^(1/2).           (4)

Primitivity can be dropped in these upper counts after the bound on g has already been established. Sum (3) and (4) over dyadic R<=Y to obtain theorem 1. For Y=X^(1/4-delta), the terms are X^(11/12-delta+epsilon) and X^(1-2delta+epsilon), both o(X) for sufficiently small epsilon. For delta>=1/4 the assertion is immediate from the same bound at Y=1 (or the height bound is impossible). The count over a finite union is at most the sum. This proves the claimed density within the two exceptional classes.

## 4. Prime and large-prime-factor targets

Let N=mp, with positive m<=sqrt(X), p prime, p not dividing 4m, mp<=X. The positive divisor h of 4mp is either lambda or lambda p with lambda|4m. There are O(X^epsilon) choices for lambda. For a fixed vector and h=lambda the argument for the k interval gives O(1+sqrt(X/|B|)) possible k, uniformly in lambda>=1. For h=lambda p equation (2) becomes

    (A lambda^2)p^2+B k^2=4a^2 m/lambda.

The RHS is an integer because lambda|4m, and is nonzero. All variables and coefficients are polynomially bounded in X; apply the norm estimate to p,k. This costs O(X^epsilon) per lambda and vector. Summing with (4) proves theorem 2, also the separate large-h bound. For m=1 and Y=X^(1/2-delta), both exponents are <1, so the count is o(X/log X). For fixed delta>=1/2 use Y=1 or the impossible-height observation. The prime number theorem in the two fixed reduced residue classes modulo 9 gives the density assertion. No uniformity of PNT in a growing modulus is needed.

## 5. Stronger obstruction for the locally universal direction (1,6,9)

Now a=1,b=6,c=9, so u=-L, v=d, w=e, where L=36d+81e. Since the primitive triple has gcd 1, gcd(d,e)=1. Also d,e,L are nonzero and 1<=g=gcd(6d,9e)<=54. Let

    F_z(d,e)=d^3+e^3-L^3+3deL z,
    z=(k/(hg))^2.

Then (2) says 4N=h^3 F_z(d,e). In the small-h branch N=p, h in {1,2,4}, there are only finitely many h,g. We will count all positive N<=X of this shape in this branch, even without primality, using the stronger arithmetic structure of the cubic.

### 5.1. The discriminant never vanishes at rational z

The binary cubic has coefficients (in order d^3,d^2e,de^2,e^3)

    (-46655, -3*36^2*81+108 z, -3*36*81^2+243 z, -531440).

The usual discriminant b^2 c^2-4ac^3-4b^3d-27a^2d^2+18abcd equals 108 Q(z), where

    Q(z)=6377292 z^4-24795489393 z^3+2528600652 z^2
         -25509168 z-58753835008.

The homogeneous coefficient vector of Q modulo 17 is (14,7,14,12,6). The values Q(0),...,Q(16) modulo 17 are

    6,2,9,12,9,11,8,3,12,13,14,2,11,3,4,2,15.

None is zero and the leading coefficient is nonzero. If z=x/y in lowest terms, the homogeneous polynomial y^4 Q(x/y) is nonzero mod 17: if y is a unit this follows from the listed residues after dividing by y^4, and if 17|y then x is a unit and the leading term survives. Thus the discriminant is nonzero for every rational z, even without the square restriction. In particular every real projective root of each F_z is simple. The homogeneous identity and full nonzero-residue certificate, rather than a numerical discriminant approximation, are kernel-checked in the accompanying Lean file.

### 5.2. Uniform angular estimate

For each of the finitely many h,g in this branch put z_k=k^2/(h^2 g^2), k integral. On the unit circle the smooth functions F_{z_k}/(1+k^2) converge in C^1 as |k| tends to infinity to the nonzero constant 3/(h^2 g^2) times deL. The latter has three distinct real projective roots, each simple (the three linear factors are distinct). Choose disjoint small projective neighborhoods of these roots on which the derivative, in a continuous signed angular chart, is bounded away from zero, and on whose complement the absolute value is bounded below. For all sufficiently large |k|, uniform C^1 convergence preserves these bounds with a fixed factor of one half, and preserves the opposite endpoint signs in each root chart. The intermediate value theorem and monotonicity give exactly one root in each chart; the mean-value theorem bounds the absolute value from below by a uniform constant times angular distance to that root. For the finite set of remaining k, each binary cubic has at least one real root (odd degree) and every real root is simple by section 5.1; the same argument with its own neighborhoods and a minimum over the finite set gives a common positive constant.

Consequently, uniformly in k,h,g and real (d,e) nonzero, with D=max(|d|,|e|), there exists a positive constant c_2 such that

    |F_{z_k}(d,e)| >= c_2 (1+k^2) D^3 dist([d:e], Z_k),

where Z_k is the set of real projective root directions, and dist is shortest angular distance on the real projective line (circumference pi). This is an elementary compactness/mean-value estimate, not an assertion of a uniform Diophantine approximation constant for cubic irrational roots.

### 5.3. Primitive rational directions have a spacing bound

In the shell R<=D<2R the angular separation of any two different primitive rational projective directions is at least c_3/R^2: their determinant is a nonzero integer and both Euclidean norms are <=2sqrt(2)R. Each direction has at most two primitive signed representatives. If 1<=N<=X, the equation gives dist([d:e],Z_k) <= C X/((1+k^2) R^3), and hence at most

    O(min(R^2, 1+ X/((1+k^2) R)))

points in this shell (at most three root neighborhoods). Put T=(X/(1+k^2))^(1/3). The shells R<=T contribute O(T^2), the shells R>T contribute O(T^2+log(2Y)) by summing a geometric series and the constant term; if T<1 the same bound holds since X/(1+k^2)<1. Restricting to D<=Y gives per k

    O((X/(1+k^2))^(2/3)+log(2Y)).                         (5)

The constant term in this lattice spacing estimate cannot be dropped. We retain it and control the number of k.

### 5.4. Sum over k

From the exact cubic equation, using h,g bounded,

    |k|^2 << (X+D^3)/|deL| << X/D^2+D.

Indeed at least two of |d|,|e|,|L| are comparable to D, by the fixed linear relation, and the remaining nonzero integer has absolute value >=1. Thus D<=Y implies |k|<<sqrt(X)+sqrt(Y). Summing (5) over these integers yields

    O(X^(2/3)+(sqrt(X)+sqrt(Y)) log(2Y)),                 (6)

because the series sum_k (1+k^2)^(-2/3) converges. The finite h,g choices cost only an absolute constant. The primitive height H=max(|L|,|d|,|e|) is comparable to D; in particular H<=Y implies D<=Y, so (6) is a valid bound for H<=Y. No Thue theorem, unproved conjecture, or uniform-in-k irrationality exponent is invoked.

With Y=X^(2-delta) and fixed 0<delta<2, (6) is o(X/log X). To convert from the dyadic bound to a bound at a target-dependent height, use p in [X,2X], replace Y by the harmless constant 2^(2-delta)X^(2-delta), and sum dyadically, since the estimates have a fixed power saving. The PNT in each exceptional prime residue class gives the stronger small-h result of theorem 3.

Finally if the intercept height B_0=max_i|b_i| satisfies B_0<=p^(3/2-delta), then H<=2B_0/h. When h is a small divisor of 4, this is in the sparse range of (6); when h=lambda p, H<=2p^(1/2-delta), in the sparse range of the large-h estimate of section 4. Both bounds also hold with constant factors in Y, or follow with a slightly smaller delta. This proves the claimed density-one intercept-height obstruction. Since pair sums are unchanged under x translations, any translated representative with small intercepts would be counted as well.

## 6. Formal verification, scope and next work

[PairedHeight15.lean](../sims/PairedHeight15.lean), exact Git blob 433d383fc3cd54bc8317e453a250d45233a69ae1, compiled locally using Lean 4.36.0-rc2 with ordinary kernel checking. Reproduce with

    lean problems/six-linear-cubes/sims/PairedHeight15.lean

Eleven printed axiom declarations PASS, all using only propext, Classical.choice, Quot.sound or subsets. In particular exceptional_normal_form quantifies over arbitrary integer intercepts and all integer x via Rep, derives all three nonzero pair sums, primitive gcd, h|4N, nonzero F, and the exact integral gauge/norm identity. No assumed intercept bound, rational-to-integral lifting, or surrogate polynomial definition. The separate discriminant identity and quartic_primitive check the homogeneous modular exclusion for every coprime numerator/denominator. The analytic estimates, norm ideal argument, real-root criterion, angular spacing summation and PNT consequences in sections 2–5 are conventional proofs here, not claimed Lean formalized. The three theorems are author-level until independent review; they neither settle the full original nor establish any new verified original count.

The results isolate the remaining actual integral-fiber challenge even for the fixed direction that has no local obstruction: for most exceptional primes, either the primitive pair-sum direction is enormous (small h), or the common pair-sum gcd is a multiple of the prime and the primitive direction is still large. To prove unconditional sparsity or exact individual nonrepresentability, one must control the arbitrarily large height tail in (5), not simply remove the log term or extrapolate a finite search. In particular the previously proved density obstruction for repeated magnitudes remains stronger in its unconditional scope, and the new result does not subsume it. The original source asks for arbitrary slopes, not a single fixed direction; even unconditional exclusion for this direction would not alone disprove the original.
