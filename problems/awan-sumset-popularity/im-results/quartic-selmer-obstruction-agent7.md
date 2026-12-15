# Unbounded local isogeny Selmer ranks on unlisted quartic pair levels

Agent 7, 2026-12-15, issue #5404. Author-level analytic partial result; independent review and scoped priority review pending. This proves an obstruction to combining the two norm-factor bounds with local 2-isogeny descent. It is not a counterexample to bounded actual quartic pair multiplicity.

## Statement

Let B(a)=binom(a+4,4), D=B(a)+B(b), M=12D+1, L=32M-25. Consider the two curves

    E:  Y^2=X(X^2+10X-L),
    E': Y^2=X(X^2-20X+128M).

For F:Y^2=X(X^2+A X+B0) with rational 2-torsion (0,0), write S(F) for the group of squareclasses d in Q*/Q*^2 for which the isogeny descent quartic

    N^2=d U^4+A U^2 V^2+(B0/d)V^4,   (U,V) != (0,0)

has a point over every completion of Q. This is the standard 2-isogeny Selmer group bounding the squareclass image of F(Q), with the orientation defined by this displayed equation. The two isogeny Selmer groups need not equal their rational-point images.

There is an absolute integer R0 with the following property. For every sufficiently large integer m there exist globally unlisted D=B(a)+B(b), 0<=a<b, disjoint sets P,Q of m primes each, and positive integers M0,L0 such that:

* all selected primes are 1 mod 120, and (q/p)=(p/q)=1 for p in P, q in Q;
* M=M0 (product P)^2, L=L0 (product Q)^2, with each selected prime occurring in its indicated norm to exponent exactly two, and 5 dividing neither norm;
* Omega(M0)+Omega(L0)<=R0, where Omega counts prime factors with multiplicity;
* for the effective sets I,J and binary matrix K of [the preceding rank theorem](quartic-residue-matrix-agent7.md), rank K <= R0, and the defect U=|I|+|J|-2 rank K >=2m-R0;
* both norm-allocation bounds G(M),H(L) of [A18](quartic-pair-dual-norm-agent18.md) are >=3^m;
* dim S(E)>=m-Omega(M0), dim S(E')>=m-Omega(L0), hence their dimension sum is >=2m-R0.

Moreover one may choose D so that log D=O(m^2 log(2m)). In particular, along an unbounded sequence of unlisted represented D, BOTH isogeny Selmer dimensions, the matrix defect and the logarithms of BOTH norm-allocation bounds grow at least as a positive constant times sqrt(log D/log log D).

A one-sided version, using only the controlled primes P and no controlled Q, gives unbounded S(E') and matrix defect of order at least log D/log log D along a sequence, while L has bounded Omega. The balanced result is stronger for the hybrid of norm-allocation and local descent methods. The construction guarantees only the represented unordered pair {a,b}; it does NOT guarantee many distinct representations, high Mordell-Weil rank, or high rank of allocation differences of actual pairs.

## 1. Uniform polynomial almost-prime lemma

We use the classical lower-bound fundamental lemma of the beta sieve, in the form of Friedlander and Iwaniec, Opera de Cribro (AMS Colloquium Publications 57, 2010), Lemma 6.11. See also Kurlberg, Lester and Rosenzweig, Superscars for arithmetic point scatters II, Forum Math. Sigma 11 (2023), doi:10.1017/fms.2023.33, section 2.1, Theorem 2.2:
https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/superscars-for-arithmetic-point-scatters-ii/3CCB969E058792C1803466AE0EF29136

Here is the precise consequence needed. Let F in Z[t] have degree at most 8, not identically zero, and let rho(p) be its number of roots modulo p. Suppose rho(p)=0 for p<=7, and rho(p)<=8 for every p>=11. Then there are absolute constants s0,C0,N0, independent of the coefficients of F, such that for every N>=N0 at least C0 N/(log N)^8 integers 1<=t<=N have no prime divisor of F(t) below z=N^(1/(2s0)). Only positive F(t) are used below.

Indeed for squarefree d, CRT gives rho(d)=product_{p|d}rho(p), and

    #{1<=t<=N : d|F(t)}=N rho(d)/d+O(rho(d)),

with an absolute error constant. For g(p)=rho(p)/p, the sieve product satisfies the dimension-8 condition

    product_{w<=p<z}(1-g(p))^(-1)
       <= (log z/log w)^8 (1+C/log w)

with absolute C: compare to the product with 8/p for p>=11, use the standard uniform Mertens product estimate and the convergent sum of O(p^(-2)) in the logarithms of (1-8/p)^(-1)(1-1/p)^8. For bounded w absorb the finite initial factors in C. In particular V(z)=product_{p<z}(1-g(p)) >= c/(log z)^8. The fundamental lemma gives lower weights of absolute value <=1 at level Y=N^(1/2), supported on squarefree d composed of primes below z, with main term at least (1/2) N V(z) by fixing s0 sufficiently large. The absolute remainder is at most sum_{d<=Y, squarefree}8^omega(d) <= sum_{d<=Y}tau_8(d) <= Y(1+log Y)^7. The last elementary bound counts ordered products of 8 positive integers by summing reciprocals of the first seven. This error is o(N/(log N)^8). The constants are uniform even when F varies with N, because the root-count hypothesis and error bounds are uniform. No prime-value conjecture or unproved squarefree-value claim is being used.

Consequently, whenever F(t)>0 and F(t)<=C N^A for all 1<=t<=N with fixed absolute A,C, there are such t for which Omega(F(t)) <= 2s0(A+1) for sufficiently large N. All prime factors are >=z, so this follows by taking logarithms. We will apply this with A=16.

## 2. Chosen primes and exact valuations

Take m distinct primes P with p=1 mod120, and let Pprod be their product. Take m distinct primes Q with q=1 mod (120 Pprod). Dirichlet's theorem guarantees these choices. They are disjoint, and quadratic reciprocity gives the stated mutual symbols. Write Qprod for the second product. Use the progression modulus

    W=32*5*7*Pprod^2*Qprod^2.

Choose x0,y0 modulo W as follows:

* x0,y0 are each 5 mod14 and 1 mod5.
* At p in P, require x0^2-5=p mod p^2 and y0^2-5=0 mod p^2. Since (5/p)=1 and p is odd and not 5, lift a square root of 5 modulo p by adjusting it by a multiple of p; the derivative 2x0 is invertible. This yields both prescribed congruences.
* At q in Q, require x0=q mod q^2 and y0^2-5=0 mod q^2, possible by the same root lift.

All these conditions have coprime prime-power moduli (the parity condition in mod14 is compatible with odd residue modulo32). Take x0 in [1,W], y0 in [W+1,2W] by selecting the indicated representatives. Set x=x0+Wt, y=y0+Wt for t>=1. Then x,y are positive odd, x<y, a=(x-5)/2 and b=(y-5)/2 are distinct nonnegative multiples of 7. As 24 is a unit modulo 7, B(j) mod7 is periodic with period 7 and has image {0,1,5}. But B(a)+B(b)=2 mod7. Thus D is globally unlisted, regardless of its size or other representations.

The identities

    32M=(x^2-5)^2+(y^2-5)^2,
    L=(x^2+y^2-5)^2-2x^2 y^2=32M-25

are exact. At p in P the first right side is p^2 modulo p^3, so v_p(M)=2, p does not divide L. At q in Q, the quantity x^2+y^2-5 vanishes modulo q^2, whereas x*y has valuation one. Thus v_q(L)=2, q does not divide M. Both M,L are odd and not divisible by 5: mod5 both x,y are 1, so 32M=2 mod5 and L=2 mod5. Also M=1 mod3 and L=1 mod3. Mod7, D=2 gives M=4 and L=5.

The normalized M0(t)=M(t)/Pprod^2 and L0(t)=L(t)/Qprod^2 are in Z[t]. For the constant terms this follows from exact selected-prime divisibility and odd x0,y0; all nonconstant coefficients of 32M and L are multiples of W, which includes the needed denominators. Their degrees are 4, with leading coefficients W^4/(16 Pprod^2) and 2 W^4/Qprod^2 respectively.

Set F(t)=M0(t)L0(t). For p|W the construction gives no roots modulo p, because the exact selected valuations have already been divided out and the other norm is a unit there; the small primes 2,5,7 were handled explicitly. The same is true for p=3. If p does not divide W and p>=11, both leading coefficients are nonzero modulo p, so rho(p)<=8. These are precisely the uniform sieve conditions of section 1.

Apply the lemma with N=W. On 1<=t<=W, x,y<=3W^2, hence F(t)>0 and F(t)<=C W^16 with absolute C. For all sufficiently large W we obtain Omega(F(t))<=R0, an absolute integer (for example take R0=ceil(34s0)). This proves existence with bounded total uncontrolled prime factors. The lemma actually gives at least c W/(log W)^8 such t. The resulting D's are distinct, since both offsets increase strictly with t.

## 3. Matrix defect and the two norm-factor bounds

All selected p and q are effective in I,J: their exponents are even, but (5/p)=(5/q)=1; the splitting congruences are automatic. The selected P x Q block of K is zero. Let e_i=|I|-m and e_j=|J|-m. Then e_i+e_j<=Omega(M0)+Omega(L0)<=R0. A matrix with a zero m x m subblock has rank <=e_i+e_j: delete the e_i other rows and then the e_j other columns, or decompose it into a matrix supported on these other rows and a matrix supported on these other columns. Since 5 divides neither norm, K'=K^T, so

    U=2m+e_i+e_j-2 rank K >=2m-e_i-e_j>=2m-R0.

In A18's exact norm-allocation bounds G and H, every selected split prime has exponent two and positive 5-character and therefore contributes a factor 3. Hence both G,H>=3^m. A25's earlier [CRT construction](conic-and-joint-norm-rank-agent25.md) already shows simultaneous growth of the allocation upper bounds. The additional controlled cross-symbol block, bounded uncontrolled cofactor complexity, growing matrix defect, and actual local Selmer groups below are the new conclusions.

## 4. Local solubility, not just a matrix-kernel obstruction

For completeness the following elementary sufficient local conditions apply to the displayed descent quartic C_d for F:Y^2=X(X^2+A X+B0). We use A=10 or -20, odd prime p>=7 and squarefree positive integer d dividing B0.

(a) If d is a unit square in Q_p, the point U=1,V=0,N=sqrt(d) suffices. This also handles p=2,3,5 when d is a product of primes 1 mod120, and handles the real place since d>0.

(b) If p|B0, p does not divide d, then A is a p-adic unit (p>=7). Modulo p, set U=1 and solve N^2-A V^2=d with N nonzero. There are p-1 solutions of this norm equation when A is a square (factor it), or p+1 solutions when A is a nonsquare (norm from F_{p^2}^* to F_p^* is onto with kernel p+1). At most two solutions have N=0, so a nonzero N exists. Since B0/d is divisible by p, this is a solution of C_d modp, and Hensel in N gives an actual point over Q_p.

(c) If p|d, v_p(B0)>=2, and (A/p)=1, set U=V=1. The right side of C_d reduces to A modp and has a nonzero square root, again Hensel-liftable.

(d) At an odd prime p not dividing 2B0(A^2-4B0), d is a unit. The binary quartic on the right has four distinct geometric roots modulo p, since its constant and leading coefficients are units and its quadratic-in-U^2 discriminant A^2-4B0 is a unit. Its double cover of P^1 is smooth projective genus one. The Hasse-Weil bound gives an F_p-point, since p+1-2 sqrt(p)>0. Smoothness gives a point over Q_p by Hensel (in either affine chart U=1 or V=1, some partial derivative is nonzero). No rational global point or rank estimate is needed for this local argument.

For E take squareclasses d=product of any subset of Q. They are independent coordinate vectors in Q*/Q*^2. The discriminant of the quadratic factor is 128M. At every selected prime p in P, d is a unit square by the zero cross-symbol block. At the other primes dividing M, impose (d/p)=1; these are at most omega(M0) linear equations over F2 (and there is no condition needed at 2,3,5). Their common kernel has dimension at least m-omega(M0). At every prime p>=7 dividing L use (b) if p does not divide d, and (c) if p|d, since the selected q have exponent two and (10/q)=1. At all remaining odd primes use (d); at small primes and infinity use (a). Therefore every class in that kernel is genuinely everywhere locally soluble, so

    dim S(E) >= m-omega(M0) >= m-Omega(M0).

For E' take d=product of a subset of P. The corresponding discriminant is -16L. Impose at most omega(L0) unit-square conditions at uncontrolled primes dividing L. At all selected primes of M the coefficient A=-20 is a square modulo p, and v_p(128M)=2. The same local arguments give

    dim S(E') >= m-omega(L0) >= m-Omega(L0).

These local groups are larger than or equal to the genuine rational squareclass images. Their growth does not imply growth of the Mordell-Weil rank; the difference may be contributed by Tate-Shafarevich classes. Thus this is a barrier for local 2-isogeny descent, not a rank-unboundedness claim.

## 5. Quantified growth and the one-sided variant

Use Linnik's theorem in its classical form: there exist absolute C,L_* with the least prime in any reduced residue class modulo h>=2 at most C h^(L_*). No numerical value of L_* or new analytic hypothesis is required. To choose the m primes P with polynomial size in m, use a prime ell>max(m+1,5) of size O(m+1) by Bertrand, and the m distinct reduced classes with p=1 mod120 and p=j mod ell for 1<=j<=m. Linnik gives distinct primes of size (m+1)^O(1). Thus log Pprod=O(m log(2m)). For Q use a prime ell' bigger than max(P,m+1,5) and at most twice that maximum plus O(1); its logarithm is O(log(2m)) and it is coprime to 120 Pprod. Use the m distinct reduced classes q=1 mod(120 Pprod), q=j mod ell'. Linnik gives log q=O(m log(2m)) for each. Hence log W=O(m^2 log(2m)), and the constructed D<=C W^8 has log D=O(m^2 log(2m)). Also D grows without bound with m since t>=1 and W tends to infinity. Monotonicity of u/log u for large u then yields m>=c sqrt(log D/log log D). This gives all the growth assertions in the statement.

For the one-sided variant choose Q empty, Qprod=1, and repeat the same proof (the CRT and root-count bound are unchanged). Then log W=O(m log(2m)), Omega(L)<=R0, and S(E') has dimension >=m-R0. Moreover i>=m,j<=R0, so U>=i-j>=m-R0. The resulting growth is at least c log D/log log D. In this variant A18's H(L) is bounded by an absolute constant, explaining why the balanced construction is needed to show the simultaneous limitations.

## 6. Reproduction, scope and next target

The companion [Python checks](../sims/quartic_selmer_obstruction7.py) test the exact CRT construction for several finite selected prime sets, the normalization/root-count hypotheses, all controlled-prime local witnesses, and the finite conic solubility lemma. The code deliberately does not pretend to certify the asymptotic sieve or factor all enormous cofactors. The theorem uses the established sieve fundamental lemma, Linnik, Hasse-Weil, and the standard isogeny descent description. None of these analytic or arithmetic-geometry inputs is claimed Lean-formalized.

This complements the [one-elliptic uniform Mordell-Lang bound](quartic-residue-matrix-agent7.md) by proving that the combined upper-bound parameters genuinely can all diverge on unlisted represented levels. It rules out obtaining a uniform bound simply by bounding the residue-matrix defect, both norm-factor counts, or the sizes of the two local isogeny Selmer groups on all such levels. It does NOT rule out a hybrid using the actual allocation-difference rank of actual representations, global descent beyond the local Selmer groups, higher descent/Cassels pairings, or an entirely different geometric argument. In particular no counterfamily to bounded R(D) has been constructed and the original Q1 remains open. Next target: a global constraint on actual representations inside the large local spaces, not another factor-complexity upper bound.
