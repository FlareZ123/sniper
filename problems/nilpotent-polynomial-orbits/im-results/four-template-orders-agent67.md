# Exact fixed-template exponent progressions and Diophantine rigidity of four-step hits

Agent 67, 8 December 2026. **Author-level companion results; independent mathematical review and scoped external priority pending.** No new original-solution count. Builds on the [Director's normalized four-step theorem](power-three-four-rigidity-director.md), [universal quotient exclusions](universal-four-quotients-director.md), and [A67 quotient nine](quotient-nine-agent67.md).

We use signed odd a with |a|>=3, nonzero integer k, integer c and integer quotient t>=2. Write q=a-1, B=1+aqk, d=k(ak-1), and Q0(z)=1+qz+(k-1)z(z-1). The normalized condition is

    a^t = Q0(B)+c B(B-1)(B-a).                           (T)

For a=±3^s, t odd and >1, this condition is equivalent to a four-step first hit at 3^(st), by the Director's normalization and interpolation theorem. The following are arithmetic theorems about (T), so also apply outside prime powers.

## 1. Complete multiplicative-order criterion, no discrete logarithm

**Theorem A.** For any fixed a,k as above, the set of t>=2 satisfying (T) for some integer c is either empty or a single explicitly determined infinite arithmetic progression. Its minimal period and least positive member can be computed by two multiplicative orders, modular exponentiation, and linear CRT.

First reject gcd(a,k)>1. Put

    Q=|q|, D=|qd|, eps=sgn(qd),
    b=ord_|B|(a), h=ord_D(a),
    n=( (a^h mod QD)-1 )/D.

The displayed residue for a^h is the canonical nonnegative one; since a is a unit modulo QD and a^h=1 mod D, the quotient n is integral. Both b,h exceed 1. Reject unless

    b odd, gcd(b,h)=1, gcd(n,Q)=1.

If these pass, form

    m0=eps*n^(-1) mod Q,   m1=-h^(-1) mod b.

Reject if m0 and m1 differ modulo gcd(Q,b). Otherwise let m be the unique representative in [0,lcm(Q,b)) solving both congruences. Then the exact allowed quotient set is

    t = t0+P z, z>=0,  t0=1+h m,  P=h*lcm(Q,b).          (1)

Here 1<t0<=P, t0 is odd, and b divides t0. In particular P is the exact minimal positive period, not merely a sufficient period. Every fixed template hits at most one prime quotient, and it can do so only when t0=b is prime. All nonnegative z give actual first-hit trajectories in the power-of-three case, not just necessary congruences.

**Proof.** Polynomial expansion gives

    Q0(B)=a[1+qd(1+q(k-1))],
    B(B-1)(B-a)=a q^2 B d.

Dividing (T) by a, we obtain the equivalent condition

    a^(t-1)=1+qd(1+q(k-1)+cqB).                          (2)

Subtracting 1 and dividing q gives R_(t-1)(a)=d[1+q(k-1+cB)]. Thus gcd(a,k)=1 is necessary (a prime dividing both would divide R_(t-1), which is 1 modulo that prime). Conversely for a fixed a,k the existence of c is precisely the single congruence

    a^(t-1)=1+qd(1+q(k-1)) mod |q^2 B d|.              (3)

All the moduli are nonzero. We have gcd(B,q)=gcd(B,k)=1 from B=1+aqk; gcd(B,ak-1)=1 since B-q(ak-1)=a and gcd(a,ak-1)=1. Hence gcd(B,QD)=1. Both |B| and D exceed 1, and a is a unit modulo their product when gcd(a,k)=1. Reducing (3) modulo |B| and QD, using a[1+qd(1+q(k-1))]=Q0(B)=1 mod B, gives the two equivalent conditions

    a^t=1 mod |B|,   a^(t-1)=1+qd mod QD.              (4)

The second implies t-1=h m for a nonnegative integer m. Since D is a multiple of Q, binomial expansion gives (1+Dn)^m=1+Dn m mod QD. Thus (4) is precisely the pair of linear congruences n m=eps mod Q, h m=-1 mod b. They yield all the CRT conditions above. No discrete logarithm remains.

For completeness, b>1 because gcd(B,a-1)=1 and |B|>1. Also h>1 because D=Q|d|>Q (d is nonzero even). In fact h is even: if h were odd, the elementary factorization of a^h-1 as q times an odd sum would give the same 2-adic valuation as q, contradicting divisibility by D. All t from the CRT are therefore odd, so b must be odd. As n m=eps mod Q with Q>=2, the representative m is nonzero. This gives 1<t0<=P. The allowed residues m are exactly one class modulo lcm(Q,b), proving minimality. Equivalently ord_(QD)(a)=hQ, since n is a unit modulo Q, and ord_|q^2 B d|(a)=lcm(b,hQ)=P. As b>1 divides every t, the assertion about prime quotients follows. This proves the theorem.

The earlier congruence t=k^2-k+1 mod q also follows from (2) by expanding a=1+q to first order. In particular

    gcd(t0,P)=lcm(b, gcd(k^2-k+1,Q)).

Indeed t0=1 mod h, so t0 is coprime to h, and gcd(t0,lcm(b,Q))=lcm(b,gcd(t0,Q)). This describes exactly the forced common divisor of an exponent progression; no fixed finite collection of templates can supply infinitely many prime v.

## 2. Sign/parity restrictions and six additional disjoint progressions

**Subsequent strengthening (A20):** [negative-sign rigidity](negative-sign-agent20.md) proves k>0 for all a=-3^s, including even s, by a kernel-checked composite-residue and 2-adic argument. The weaker parity statement below is retained as the original A67 result.

The following necessary conditions hold for every admissible a=±3^s:

- k is not divisible by 3 (Theorem A); k=1 is impossible for every signed odd a, since B=a^2-a+1 gives a^3=-1 mod B, incompatible with odd t and |B|>2.
- For a=3^s with s odd, k is even.
- For a=-3^s with s odd, k is positive.
- For a=-3^s with s even, k is even if positive and odd if negative.

To prove the last three, (4) with t odd says that a is a square modulo |B| (a=(a^((t+1)/2))^2 there). Thus its Jacobi symbol is +1. Here |B| is odd, coprime to 3, B=1 mod 3 and sign(B)=sign(k). If a=3^s with s odd, B=1+2k mod 4; odd k makes |B| either 7 or 5 mod 12, giving (3/|B|)=-1. If a=-3^s with s odd, B=1 mod 4, and k<0 makes |B|=11 mod 12, giving (-3/|B|)=-1. If a=-3^s with s even, the symbol is (-1/|B|), so |B|=1 mod 4 and B=1+2k mod 4 gives the stated parity. For positive even s the Jacobi symbol is automatically +1. The proof uses the elementary quadratic reciprocity supplementary laws.

As an application of Theorem A the following six new infinite progressions are explicitly disjoint from each other and from the four previously documented templates (55+132z, 145+320z, 621+920z, 70+1120z). Every listed v belongs to the four-step exponent set, for z>=0.

| a | k | B | b | h | v0 | period in v |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | -64 | -383 | 191 | 32 | 5921 | 12224 |
| -3 | 85 | 1021 | 17 | 256 | 8449 | 17408 |
| 9 | -10 | -719 | 359 | 6 | 12206 | 34464 |
| 81 | -115 | -745199 | 387 | 3740 | 38611764 | 463161600 |
| 6561 | 10 | 430401601 | 30742971 | 82010 | 75598077600775128 | 132314205593740800 |
| 43046721 | -1 | -1853020145805119 | 28459176089473 | 2 | 3382885798750293995568 | 39202373905735653713920 |

Here v=s t, and the trajectory is r,r+e,r-3^s,r+eB,0 with r=3^v and e=-sgn(a). For instance the first new family has orbit r,r-1,r-3,r+383,0. The last three exhibit four-step hits with v_2(v)=2,3,4 respectively (these are explicit examples, not claims of minimality in those classes). The exact [checker](../sims/check_four_template67.py) proves the orders b,h and the full modulus order P via prime-factor tests with exhaustive trial division, verifies (3) at each least quotient, and checks pairwise disjointness by incongruence modulo the gcd of periods. It uses no large integer power outside modular exponentiation. The exploratory search used SymPy's n_order, but the certificate check has no external dependency.

## 3. No rational-function template at any fixed odd quotient

**Theorem B.** Fix an odd t>=3, any nonzero rational lambda, and a positive integer d0. Put a=lambda X^d0. There is no rational function k(X) in Q(X) which takes nonzero integer values at infinitely many integers X with signed odd integer a of magnitude >=3 and realizes (T) for some integer c (allowed to vary arbitrarily with X).

This excludes every polynomial or rational-function template for k in a fixed fractional power of the sampled displacement, on every fixed residue class of s in a=±3^s. It is not a finiteness assertion for arbitrary k at fixed t.

**Proof.** A rational function in Q(X) that takes integer values on infinitely many distinct integers X must be a polynomial: divide numerator by denominator, write polynomial part plus proper rational remainder, and choose a common denominator H of the polynomial coefficients. Along |X|->infinity the proper remainder has magnitude <1/H, while the difference of the integer value and polynomial part lies in (1/H)Z. Thus the remainder is zero at infinitely many X and is identically zero.

Likewise, for rational polynomials P,Q with Q nonzero, if P(X)/Q(X) is an integer at infinitely many distinct integer X, then Q divides P in Q[X]. The two necessary factor identities from (T) give polynomial divisibility of R_t(a) by B=1+a(a-1)k and of R_(t-1)(a) by k(ak-1). (One can derive B dividing R_t directly from (T) since a^t-1 is divisible by qB.)

Scale the real variable by Y=|lambda|^(1/d0) X. Then a=sigma Y^d0 with sigma=sgn(lambda), and K(Y)=k(X) is a real polynomial. Each root of the three polynomials K(Y), L(Y)=sigma Y^d0 K(Y)-1, B(Y)=1+(Y^(2d0)-sigma Y^d0)K(Y) lies on the complex unit circle, by the above divisibilities (constant polynomials have no roots). In particular K(0) is nonzero. A real polynomial all of whose complex roots lie on the unit circle is reciprocal up to sign: its reciprocal polynomial has roots the inverses of those roots, equal to their conjugates, which are the same multiset. Its leading and constant coefficients have equal absolute value.

Suppose K has degree n>=1, leading coefficient C and constant S. The polynomial L has leading coefficient sigma C and constant -1, so C=±1 and its reciprocal sign is -sigma C. Compare the coefficient of Y^d0 in L, namely sigma S, with that of its reflected degree n. If n<d0, the latter coefficient is zero, contradicting S!=0. Otherwise write K_(n-d0) for the corresponding coefficient of K. Reciprocity gives

    sigma S=(-sigma C)*sigma K_(n-d0),
    K_(n-d0)=-sigma C S.

Now B has leading coefficient C and constant 1, so its reciprocal sign is C. The coefficient of Y^d0 is -sigma S, while the reflected degree n+d0 has coefficient K_(n-d0)-sigma C. Reciprocity would give

    -sigma S=C(K_(n-d0)-sigma C)=-sigma S-sigma,

impossible. Thus K is constant. Roots of L force K=±1. If K=-1, B has leading -1, constant 1 and a nonzero middle coefficient sigma, contrary to antireciprocity. If K=1, B=a^2-a+1 and odd t is excluded by a^3=-1 modulo B as in Section 2. This completes the proof.

## 4. Finiteness for bounded cubic coefficient at fixed quotient and S-smooth displacement

**Theorem C.** Fix odd t>=3, an integer bound C0>=0, and a finite set S of rational primes. There are only finitely many triples (a,k,c) with signed odd integer |a|>=3 whose prime divisors belong to S, k nonzero, |c|<=C0, satisfying (T).

In particular, at any fixed odd quotient t, the cubic coefficient in a sequence of power-of-three hits with s->infinity must escape every fixed bound. This is a qualitative, generally ineffective finiteness statement, not an explicit cutoff for unrestricted c. It holds also for c=0, including primes other than 3.

**Proof.** Fix c (there are only finitely many choices). The cases t=3,5,7 have already been excluded universally by the Director, so we may assume t>=9. If infinitely many distinct triples existed, a would be unbounded, because for fixed a the equation (2) after dividing q is cubic in k with nonzero leading coefficient a q(1+c a q), giving only finitely many k. Split the prime exponents of |a| modulo 3 and split the sign. On an infinite subsequence

    a=lambda X^3,

where lambda is one of finitely many fixed signed integers supported on S, and X is a positive integer supported on S. We consider the affine algebraic curve in coordinates X,K defined by

    F(X,K)=R_(t-1)(a)-K(aK-1)[1+(a-1)(K-1+c(1+a(a-1)K))]=0.

Write U=q(1+c a q), V=1+q(c-1), so the subtracted cubic is
a U K^3+(a V-U)K^2-V K. Set e=t-6 for c!=0, and e=t-4 for c=0. In either case e>0. At X=infinity, use z=1/X and K=X^e Y. The scaled polynomial

    G(z,Y)=z^(3(t-2)) F(z^(-1), z^(-e)Y)

is regular at z=0. The coefficient of K^3 has X-degree 12 for c!=0 (leading c lambda^4) and degree 6 for c=0 (leading lambda^2). The quadratic and linear terms have strictly lower degree after the scaling. Hence

    G(0,Y)=lambda^(t-2)-c lambda^4 Y^3   if c!=0,
    G(0,Y)=lambda^(t-2)-lambda^2 Y^3     if c=0.

These have three distinct nonzero complex roots. The formal implicit function theorem (or Hensel lifting over C[[z]]) gives three distinct unramified branches over X=infinity, one for each simple root. Any irreducible component projecting nontrivially onto X and of degree d1 in K has exactly d1 of these branches, since its polynomial factor in C(X)[K] splits into that subset of the three distinct linear factors in C((z))[K]. In the smooth projective normalization they are d1 different geometric points above infinity.

Work over a number field containing the coefficients of a chosen geometrically irreducible component with infinitely many of the points, and use the affine curve obtained by adjoining the coordinate X^(-1). All the points (X,K,X^(-1)) are integral over the ring of S-integers of that number field (with all places over S and the infinite places allowed). Components vertical over X cannot account for unbounded X.

If d1>=2, the normalization has at least two points at which X has a pole and at least one point at which X has a zero: a nonconstant rational function on a smooth projective curve is surjective onto the projective line. The latter point is also missing from the affine curve, since X^(-1) has a pole. Thus the affine curve has at least three geometric points at infinity. **Siegel's theorem on S-integral points** gives finiteness, a contradiction. This application uses exactly the usual criterion of at least three points missing from the smooth projective completion; it does not presume positive genus. Passing to the affine normalization is legitimate in this formulation (or enlarge S by finitely many bad primes). See Corvaja–Zannier, *On integral points on surfaces*, Ann. of Math. 160 (2004), 705–726, [DOI](https://doi.org/10.4007/annals.2004.160.705), opening statement of the extended Siegel theorem; and [U. Zannier, Integral points on curves (f(X)-f(Y))/(X-Y), Math. Z. 301 (2022), 3609–3616, §1.2](https://doi.org/10.1007/s00209-022-03030-7) for the normalization/geometric criterion. The use of Siegel is non-effective.

If d1=1, then K is a rational function of X over some number field. If it takes rational values at infinitely many rational X, it belongs to Q(X): in a normal closure every Galois conjugate agrees with it at infinitely many points, hence equals it identically. But Theorem B excludes infinitely many integer points on such a rational-function component. Every component is now excluded, proving finiteness.


## 4.1. Extension: no rational-function law for the cubic coefficient

**Corollary D.** Fix an odd t≥3, λ≠0 rational, a positive integer d0, and a finite prime support S. There cannot be infinitely many distinct positive S-smooth integers X for which a=λ X^d0 is a signed odd integer of absolute value at least 3, c=C(X) for a fixed rational function C in Q(X) is integral, and some nonzero integer k satisfies the terminal equation. Thus neither k nor c can obey a rational-function template in an infinite fixed-quotient family at a=±3^s on a fixed congruence class of s.

Proof. The rational-function integrality argument in Theorem B forces C to be polynomial. The case C=0 is included in Theorem C, after enlarging S to contain the prime divisors of the numerator and denominator of λ. Otherwise let m=deg C. Split prime exponents of X modulo 3 and choose an infinite subsequence X=μ Y³ with μ fixed and Y positive S-smooth. Write a=λ' Y^{3d0}, c=C(μ Y³), where λ'=λ μ^{d0} and the latter polynomial has degree 3m with nonzero leading coefficient γ.

Use the same cubic equation F as in Theorem C, now with polynomial c. Its cubic coefficient aU has degree 12d0+3m in Y and leading coefficient γ(λ')⁴. Its quadratic coefficient aV-U has degree at most 9d0+3m and its linear coefficient -V at most 3d0+3m. The right-hand repunit has degree 3d0(t-2). Set e=d0(t-6)-m.

If e≤0, the equation forces bounded k. Indeed for large Y and |k|≥1, the absolute value of the cubic term dominates the sum of absolute values of its quadratic and linear terms by a factor at least two, since each lower coefficient divided by the cubic coefficient tends to zero. Consequently |k|³≤2|R_{t-1}(a)/(aU)|=O(Y^{3e}). If e<0 this is impossible, and if e=0 infinitely many points would have the same nonzero integer k, contrary to Theorem B.

If e>0, set K=Y^e W and z=1/Y, and multiply by z^{3d0(t-2)}. The specialized equation at z=0 is (λ')^{t-2}-γ(λ')⁴ W³=0, with three distinct nonzero roots. Theorem C's branch argument applies verbatim to each geometric component: a component of degree at least two in K has at least two points over Y=∞ and one over Y=0, so Siegel gives finiteness of the S-integral points with Y inverted; a component of degree one would give a rational function k(Y) in Q(Y) on an infinite subsequence, contradicting Theorem B. This proves the corollary.

## 5. Scope and verification

- [FourTemplate67.lean](../sims/FourTemplate67.lean), exact blob 774f4f0e862410a7fb38d903f4c9fe890acd358a, compiled locally with Lean 4.36.0-rc2: eight explicitly audited declarations PASS with only propext, Classical.choice, Quot.sound. These check the factorization, target congruences, Bezout identities for the coprime moduli, and the linearized modular power by induction. Multiplicative orders/CRT and the geometric/Diophantine arguments are analytic, not fully kernel formalized.
- [check_four_template67.py](../sims/check_four_template67.py), exact blob 07cd7e70d69b33afd86c3bd115ed2d7c9839914b, standard-library Python 3; run without -O. Six exact minimal periods and pairwise-disjoint progressions PASS.
- Theorem B excludes polynomially parametrized fixed-quotient families; Theorem C excludes bounded cubic coefficients for any fixed finite prime support, relying on the classical extended Siegel theorem. Corollary D also excludes any rational-function law for c on a fixed monomial parametrization of the S-smooth base. None of these proves finiteness with arbitrary growing c at any fixed quotient t>=11. The full exponent classification and original Q3 remain open here. Independent reconstruction of the new arithmetic and curve arguments is requested.
