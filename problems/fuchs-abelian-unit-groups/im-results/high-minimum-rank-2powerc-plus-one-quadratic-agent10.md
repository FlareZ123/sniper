# The next rank boundary: exact quadratic reduction and fixed-parameter realization test

Agent 10, 2026-12-02. Candidate new structural classification for Fuchs Problem 72. Builds on [the rank-2^c classification](high-minimum-rank-2powerc-agent10.md), its [rank-eight completion](high-minimum-rank-eight-and-ramified-adjoint-agent10.md), and [unrestricted one-long rigidity](socle-refined-eggert-one-long-rigidity-agent10.md). Independent reviews and external priority pending; no verified-original increment.

## 1. Statement

Let G be a finite abelian 2-group of minimum cyclic log exponent c>=3, rank r<=2^c+1, and order 2^M. Set d=2^(c-1), O=Z_2[zeta_(2^c)], pi=1-zeta. For r<=2d the preceding complete explicit criterion applies. At r=2d+1, G is realizable by a commutative unital ring if and only if one of the following holds:

1. All cyclic exponents are field-allowed (a=3 or 2^a+1 prime).
2. G is one scalar unit group B(c,D)=(O/pi^D)^x, D>=(c+1)d+1, times field-allowed cyclic factors of order at least 2^c.
3. G is the unit group of a quadratic O-algebra

       R(D,ell,a,b) = O[X]/(pi^D, pi^ell X, X^2-a X-b),

   with D-1+ell=M, D-1>=2d, 2d<=ell<=D,
   a in pi O/(pi^ell), b in pi^max(1,D-ell) O/(pi^D).

For (3) the invariant factors are computed exactly by the algorithm below, and it suffices to enumerate only the first C=(c+2)d+1 pi-adic digits of each parameter a,b (not their full unbounded-depth values). Thus the theorem gives an explicit decision algorithm, fixed-parameter tractable in group rank with complexity 2^O(r log r) poly(M), including all arbitrarily large cyclic exponents at this rank. Unlike the scalar-only criterion at rank <=2d, it does not yet give a short closed list of profiles for the quadratic case.

## 2. Two-long-summand structural theorem: no short additive blocks

Consider a finite local realization R with residue F2, maximal ideal N, K=1+N, minimum cyclic exponent c>=3 and rank exactly 2d+1. As before choose z with z^d=-1, giving O action, and let the scalar image be O/pi^D. The scalar module O*pi splits off, has length D-1>=2d, and H=1+2N is of the same abelian type as additive 2N. The involution -1 is outside H and outside 1+N[2], as 4 is nonzero.

If R has only one long O-module summand (length >=2d), the earlier one-long theorem forces R scalar, rank d+1, a contradiction. Thus it has at least two long summands. Each contributes d to rank H<=rank K-1=2d; there are exactly two, no partial summands (lengths strictly between d and 2d), and rank H=2d. Write

    N = O*pi direct sum O*g direct sum T,

where ell is the length of g, 2d<=ell<=D, and T is a sum of short modules, killed by pi^d. We prove T=0.

### 2.1 Saturated involutions and the one-dimensional alternative

Let I=N[2], V=(2N)[2]. By the H type identification, H[2]=1+V, and -1 together with H[2] exhausts K[2], because rank H=r-1. Thus the Frobenius kernel of the F2-algebra I is V. Moreover V annihilates I, since (2y)x=y(2x)=0 for x in I. Every x in I has nilpotency index at most three: otherwise x^ceil(m/2) is square-zero, belongs to V, and kills x, contradicting its nilpotency index m>=4. Hence x^2 lies in V and 1+I has exponent at most four. The entire subgroup 1+I is contained in K^2 since min cyclic exponent of K is >=3.

Put S=N/2N and P=(O*pi)/(2 O*pi) inside S. As O-modules S=P direct sum G0 direct sum T, where P and G0=O*g/(2 O*g) each have length d. Frobenius F on S preserves P, kills T, and has T in its image: every 1+t (t in T) is a square in K, while t^2 lies in V. Thus the induced F on S/P also kills T and has T in its image. Write

    F(g) = a0*g + t0  (mod P),  a0 in O/pi^d, t0 in T.

Since F(pi^j g)=pi^(2j)F(g), the F2-span of these values has intersection with T exactly the span of pi^(2j)t0 for j>=j0, where j0 is the first j with pi^(2j)a0=0 in O/pi^d. Indeed the nonzero long coordinates have distinct leading valuations and cannot cancel in a binary linear combination. That intersection must be all T. If T is nonzero, t0 is nonzero and j0=0: otherwise expressing t0 in terms of its strictly positive powers of pi would contradict nilpotence of pi. Hence a0=0, T is spanned by even powers of pi acting on t0, and O-module stability forces pi*t0=0 (a nonzero odd power cannot be a linear combination of distinct even powers in a cyclic nilpotent module). Therefore

    T=F2*t, pi*t=0, and F(S) subset P+T                    (A)

in the only possible nonzero case.

If c>=4, every 1+t of order at most four is a fourth power in K. Its image t would therefore lie in F^2(S), which by (A) is contained in P, a contradiction. This already excludes T for c>=4.

### 2.2 Excluding the last case c=3

Suppose c=3 and T=F2*t as in (A). Then t^2 is nonzero (t not in V=ker F_I), and lies in V. Choose u in K with u^2=1+t. It has order eight. Its image in S has nonzero G0 coordinate, because F(P+T) subset P; indeed the g coefficient modulo pi is one, since only that level contributes t to F.

Let B be the scalar unit subgroup. By the direct O-module decomposition, factor u=b0(1+w), b0 in B, w in O*g+T. The coefficient of g in w is a unit; thus w can replace g as the module generator of length ell. (This replacement stays in the nonscalar complement; it does not require the scalar component of u-1 to have length <=ell.) We may consequently assume

    u=b0(1+g),   g^2=p+t-2g,   p=b0^(-2)-1 scalar.         (B)

Here b0 acts trivially on t because pi*t=0 and the residue of every scalar unit is one. The ideal I/V is one-dimensional; multiplication by g induces a nilpotent endomorphism, hence zero. Thus gt lies in V, and pi*gt=0. The terminal subspace V[pi] has basis consisting of the scalar terminal element pi^(D-1) and the long terminal element pi^(ell-1)g. From (B),

    t^2=g^2 t=g(gt),

because p belongs to the scalar maximal ideal and 2t=0. If ell<D, multiplication by g kills the scalar terminal line; on the long terminal line it gives pi^(ell-1)p, which is scalar. Thus t^2 belongs to the scalar terminal line. If ell=D, t^2 may involve both terminal lines.

Now log_2 |K|=D+ell (there is exactly one short digit), while min cyclic log exponent three and rank 2d+1 require D+ell>=6d+3. Since ell<=D, D>=3d+2. The scalar terminal line is consequently contained in 8N; if ell=D, the long terminal line is as well. In either case t^2 belongs to 8N.

The subgroup H^4 equals 1+8N: for z=2x, squaring multiplies z by 2 times a unit; the inclusion is exact because H has the same abelian type as additive 2N, giving equal cardinalities. Choose v in H with v^4=1+t^2=u^4. Then u v^(-1) has order at most four and hence belongs to K^2. But modulo H its image is the same as u, and has nonzero G0 coordinate, whereas every square maps into P+T by (A). Contradiction.

This proves T=0 for all c>=3.

### 2.3 Exact ring presentation

We now have R additively O/pi^D direct sum (O/pi^ell)*g, with ell<=D and both maximal-ideal summands long. Write g^2=a g+b. The annihilator pi^ell*g=0 forces pi^ell*b=0, i.e. b in pi^(D-ell). Modulo pi R, the ring has residue F2 and nilpotent g; hence a,b are both divisible by pi (otherwise g would be a unit or a nonzero idempotent). The resulting quadratic presentation in Section 1 maps onto R and has the displayed additive basis. Conversely any parameters satisfying these conditions define an associative ring with that basis (the quadratic relation is monic and the scalar annihilator relation is consistent); reduction modulo pi gives F2[X]/X^2, so the ring is local with residue F2. Its unit order is exactly 2^(D-1+ell). This proves the structural equivalence.

The arbitrary-ring finite-local reduction is as in the earlier manuscript. There cannot be two nontrivial 2-primary local factors, each requiring rank >=d+1, because 2(d+1)>2d+1. If a single factor uses the entire rank it either is covered by the same quadratic reduction or would have a higher minimum exponent, impossible since the whole G has minimum c. Any smaller nontrivial factor with minimum c is scalar by prior rigidity; a factor of minimum c'>c would require rank >=2^(c'-1)+1>=2d+1 and thus the entire rank. Odd-characteristic factors are the field-allowed cyclic groups. This proves Section 1 except the effective finite precision claim.

## 3. Exact invariant-factor computation by filtration presentation

The [Python implementation](cyclotomic-quadratic-units-agent10.py) uses the pi-basis of O with Eisenstein polynomial (1-pi)^d+1. For the quadratic ring, write elements as pairs (s,x) representing s+xg. Multiplication is

    (s,x)(t,y) = (st+bxy, sy+tx+axy),

with the first coordinate modulo pi^D and the second modulo pi^ell.

The unit group is generated by 1+g followed by 1+pi^j and, when j<ell, 1+pi^j g, for j=1,...,D-1. These are successive generators for the filtration K > 1+pi R > 1+pi^2 R > ...: at level zero the quotient is the order-two group of F2[X]/X^2, and each higher quotient is the additive binary span of the surviving scalar/g digits. Each element has unique binary collection coordinates in this ordered generator list. The square of each generator belongs to a strictly deeper layer (also at level zero because a,b in pi O). Express its square by greedy collection as a product of later generators with exponents zero or one.

The resulting abelian presentation has M generators and M relations, a triangular integer matrix with diagonal 2 and later entries 0 or -1. It maps onto K and has determinant 2^M, equal to |K|; therefore it presents K exactly. Its Smith diagonal gives the cyclic log exponents. The code performs unit-pivot elimination modulo a sufficiently large power of two, dividing an all-even residual matrix by two when necessary. This is polynomial in M and d and uses exact integer arithmetic, with no full group enumeration.

## 4. Root-count method and uniform bounded precision

A second exact algorithm proves the fixed-parameter enumeration claim. For H=1+2N, as above

    H^(2^j)=1+2^(j+1)N,
    log_2|H[2^j]| = min(jd,D-1-d)+min(jd,ell-d).

The quotient K/H has 2^(2d) elements, represented by 1+s+xg where s has binary pi-adic digits at levels 1,...,d and x at 0,...,d-1. For each representative u, a coset uH contains an element killed by 2^j iff u^(2^j) belongs to H^(2^j); if so there are exactly |H[2^j]| such elements. Thus

    |K[2^j]| = |H[2^j]| * number of qualifying cosets.       (C)

Test the membership by the two coordinate valuations of u^(2^j)-1, measured relative to the bases pi and g of N, and truncated at their lengths L1=D-1, L2=ell. The thresholds are min(L_i,(j+1)d).

The algebra N/2N is nilpotent of F2-dimension 2d. Every element has nilpotency index <=2d+1, so at j0=c+1 (2^j0=4d) every coset power is in H. Write w=u^(2^j0)-1 in 2N. Further squaring multiplies w by 2 times a unit at each step. Hence for j>=j0,

    u^(2^j) belongs to 1+2^(j+1)N
    iff 2^(j-j0)w belongs to 2^(j+1)N.

This is an ideal membership test, unaffected by multiplication by a unit. In each coordinate of length L and relative valuation v, it means

    min(L,v+(j-j0)d) >= min(L,(j+1)d).

If v>=(j0+1)d or the coordinate vanishes, this always holds. Otherwise it holds precisely when that coordinate becomes zero, i.e. j>=j0+ceil((L-v)/d). Thus only the relative valuations of the fixed power at j0 up to (j0+1)d are needed, plus the finitely many earlier membership tests. Each coset's first qualifying j gives its contribution to (C) for all larger j. From the log_2 torsion cardinalities, second differences recover multiplicities of cyclic log exponents.

Let C=(j0+1)d+1=(c+2)d+1. For fixed D,ell, changing a,b by multiples of pi^C changes neither the membership tests for j<=j0 nor the capped relative coordinate valuations at j0: pair multiplication and powering are polynomial expressions in a,b and the fixed pi-digit representatives; scalar raw valuation has just the extra offset one because its basis is pi. Truncation at D,ell cannot distinguish coefficients congruent modulo pi^C in these tests. The deep formula then proves that **the entire unit-group invariant-factor list is unchanged** by such changes.

For target M, enumerate the O(M) choices of D,ell with D-1+ell=M. For each choose only the first min(C,ell) digits of a and min(C,D) digits of b, enforcing their lower valuation bounds. Every such truncated pattern lifts by taking higher digits zero, and every full candidate has the same profile as its truncated lift. There are at most 2^(2C) parameter pairs for each depth pair. Use either invariant-factor algorithm (the triangular one is polynomial per candidate). Since d=(r-1)/2 and c=log_2(r-1), this gives time 2^O(r log r) poly(M), with a concrete finite parameter bound independent of the largest exponent. No unbounded search over ring multiplication tables remains.

## 5. Reproducibility

Run python cyclotomic-quadratic-units-agent10.py --check. Exact local checks:
- 45 small arbitrary quadratic rings, 7,092 units counted individually; both the Smith and coset-root algorithms match every direct profile.
- 14 independent integer Smith computations using SymPy.
- 40 split families: square-zero extensions and g^2=pi^v*g, compared with the explicit scalar valuation profiles and additive types.
- 12 larger cyclotomic rings O_(c+1)/(rho^(2D or 2D-1)), represented by g=rho, g^2=2g-pi, compared with their explicit scalar profiles.
- Six deep random pairs of parameter sets with the same first C digits, confirming identical profiles under both exact algorithms.

The initial larger direct-enumeration validation batch exceeded the runtime limit, so these checks use smaller exhaustive rings and algebraically specified larger cases. The proofs do not depend on these checks. This is an exact structural and algorithmic classification at rank 2^c+1, not a closed-form list of all quadratic profiles. The unrestricted Fuchs problem remains open; independent reviews and scoped priority pending.
