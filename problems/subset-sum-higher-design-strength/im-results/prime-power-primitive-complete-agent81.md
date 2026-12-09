# Complete primitive-direction singleton obstruction in odd cyclic prime-power groups

Agent 81, 2026-12-08. Author-level analytic theorem with a seven-order exact finite remainder. This completes the primitive-direction frontier of [the first-layer theorem](prime-power-layer-obstruction-agent81.md) and extends [the prime-square theorem](prime-square-two-point-agent81.md). Independent mathematical review and scoped priority audit requested; no additional original count.

**Theorem.** Let G=C_(p^E), p any odd prime, E>=1. Delete any two points whose difference generates G. For every prescribed sum x and every nontrivial size 2<=k<=|G|-4, the fixed-sum k-subsets of the remaining points have nonconstant singleton incidences. In particular no positive 1-design exists. The theorem includes all near-middle sizes, arbitrarily high exponents, and all target sums. Nonprimitive deleted directions for E>=3 are not covered here.

The key is an exact top-quotient projection, not binomial dominance. Three ordinary real triangular functions have the same integral. Their distinct raw values and parity-restricted periodizations cannot satisfy all three exact projection equations except at bounded orders, which are excluded exhaustively.

## 1. Reduction to unit-t raw triangles

Translate by the deleted midpoint and scale by the inverse of the half-difference, so the deleted points are {-1,1}. Complementation negates x and replaces k by n-2-k, n=p^E. Reduce to 2<=k<=(n-3)/2. Write T_b(k,x;y) for the number of triples

    t>=1, i,j>=0, t+i+j=k, t y+i-j=x mod b,

and U_b(k,x;y) for the same count restricted to p∤t. Both counts are integer functions. The coefficient identity (1) of the first-layer theorem gives the nonconstant part of n(-1)^(k-1) N_y, where N_y is singleton incidence. All numerator-constant (l=0) terms telescope to n T_n(k,x;y) plus a constant. Every other term depends on y modulo a power of p not exceeding k.

If k<p there are no other terms and nonuniformity follows from the aligned raw theorem (or the elementary triangular proof). For E<=2 the existing prime and prime-square results already apply. Hence assume E>=3, k>=p, and put h=n/p. Let Q be the largest power of p at most k; Q divides h. Constancy of N_y on allowed y implies constancy of T_n within each Q-fiber restricted to allowed points, in particular within each complete h-fiber.

The fiber y=0 mod Q contains a positive raw triangle: take t=1, choose j in [0,k-1] with k-1-2j=x mod Q (possible because k>=Q and 2 is a unit), then y=x-(k-1-2j) mod n, i=k-1-j. This y is allowed since Q>=3. Thus T_n(0)>0. Reflect x and y simultaneously if needed, and take x centered in [0,k-1]; this range follows from the congruence i-j=x at y=0 and k<n/2.

If 2k<h, the phase at y=h requires x-i+j to be a multiple of h; its absolute value is <=2k-2<h. Therefore only the raw triangles at y=0 with p|t can contribute at y=h. The t=1 or t=2 triangle (choose the positive t of parity k-x and at most k-x) contributes at 0 and not at h. This contradicts periodicity. We may assume

    h/2 <= k < n/2,       0 <= x < k.                         (1)

For any y not congruent to ±1 mod h, its h-fiber is complete. Terms with p|t have the same raw count on every lift, while for a unit t every solution modulo h lifts to exactly one y in the fiber. Constancy of T_n on the fiber consequently gives the exact necessary equation

    U_h(k,x;y) = p U_n(k,x;y).                               (2)

Use y=0,2,3 (and -2 for the finite check); all are complete since h>=9. This argument imposes no assumptions on alignment of k or x, and no estimate on the lower character terms.

## 2. Interval counts and periodized triangular functions

Set rho=(p-1)/(2p), sigma=(p-1)/p=2rho. For integer X, write L_y(X) for the real length of the interval of t in [0,k] satisfying

    (y+1)t-k <= X <= (y-1)t+k.

For y=0 this means 0<=t<=k-|X|. Define the following compactly supported nonnegative continuous functions on R, with a_+=max(a,0):

    L_0(X) = (k-|X|)_+;
    L_2(X) = (1/3)(X+k)_+ - (X-k)_+ + (2/3)(X-2k)_+;
    L_3(X) = (1/4)(2k-|X-k|)_+.

Indeed solving the two inequalities gives the length L_2 on [-k,2k], slope 1/3 before k and -2/3 afterwards; L_3 on [-k,3k] is the displayed symmetric tent. Each has integral k²: its base times height divided by two. The integer triangle ty+i-j=X requires additionally (y-1)t=X-k mod 2. For even y this fixes t parity to k-X mod 2. For odd y=3 it requires X=k mod 2 and leaves t parity unrestricted. The condition p∤t is handled exactly as follows.

For parity r in {0,1} and real V>=0, the number of positive integers t<=V of parity r with p∤t is

    F_r(V)=floor((V+r)/2)-floor((V/p+r)/2).

Thus |F_r(V)-rho V|<1. For a closed interval with lower endpoint >=0, subtract the left limit at that endpoint: the count differs from rho times its real length by at most 2. The endpoint t=0 is not counted. Without a parity restriction the analogous prefix count is floor(V)-floor(V/p), differing from sigma V by less than 1; interval error at most 2. These bounds also cover length-zero intervals at support endpoints. At y=0, for integer X in support, D_X=k-|X| is an integer of the required parity; hence F_r(D_X)-rho D_X lies in [0,1), because (D_X+r)/2 is integral.

We need a uniform periodization estimate, including all endpoint cases. If f is continuous piecewise linear of compact support, with slope jumps J_i at b_i, and period H>0, then

    sum_{z in Z} f(X+zH) = (1/H) integral f
         - (H/2) sum_i J_i B_2(frac((X-b_i)/H)),              (3)

where B_2(u)=u²-u+1/6 on [0,1]. To prove (3), the right side is continuous, periodic, piecewise linear since sum J_i=0. At each b_i mod H its derivative has jump J_i, the same as the left side; coincident jumps add. Their difference is periodic affine, hence constant, and both means equal (1/H) integral f because B_2 has zero mean. The range of B_2 has width 1/4. If J_+=sum_{J_i>0} J_i, the signed B_2 sum has magnitude at most J_+/4 (positive and negative masses equal). Therefore the periodization error is at most H J_+/8.

For L_0 the positive jump mass is 2, for L_2 it is 1, for L_3 it is 1/2. Define

    P_0 = sum_z L_0(x+zh);
    P_2 = sum_z L_2(x+zh);
    P_3 = sum_{z = k-x mod 2} L_3(x+zh).

The parity condition in P_3 uses h odd; it is a single progression of period 2h. Formula (3) gives

    |P_0-k²/h| <= h/4,
    |P_2-k²/h| <= h/8,
    |P_3-k²/(2h)| <= h/8.                                  (4)

## 3. Necessary inequalities from the three exact projections

Put D=k-x>0, and let L_3^* denote the sum of L_3 over those x+zn satisfying the parity constraint modulo n. Since 2k<n and x in [0,k), the only possible shift for y=0 or positive y=2 modulo n is z=0. Hence their real interval lengths are D and (k+x)/3. For y=3:
- If D is even, only even z can contribute, and only z=0 lies in support. Thus L_3^*=(k+x)/4.
- If D is odd, only odd z can contribute; z=-1 is below -k and all odd z other than +1 are outside support. The length at z=+1 is (3k-x-n)_+/4. With delta=n-2k>0 this is (D-delta)_+/4 <= D/4.

The unit-count errors in (2) admit explicit bounds. For y=0, there are at most p projected shifts (support length 2k<p h); all prefix errors lie in [0,1), so the difference between projected and p times raw errors has magnitude at most p. Dividing by rho yields |pD-P_0|<=3p for every odd p.

For y=2, at most p projected shifts are in [-k,k] (prefix error <1) and at most (p+1)/2 in (k,2k] (interval error <=2). The single raw prefix has error <1. Hence |p(k+x)/3-P_2| <= (3p+1)/rho, at most 10p for p>=3 and at most 8p for p>=7.

For y=3, the parity-restricted projected shifts have spacing 2h and support length 4k<2p h, hence at most p such shifts. The single raw interval error is at most 2; projected errors at most 2p. Thus |p L_3^*-P_3|<=4p/sigma, at most 6p for p>=3 and at most 5p for p>=7.

Combining with (4), define (e0,e2,e3)=(3p,10p,6p), or use (3p,8p,5p) if p>=7. Then

    |pD-k²/h| <= h/4+e0,
    |p(k+x)/3-k²/h| <= h/8+e2,
    |p L_3^*-k²/(2h)| <= h/8+e3.                            (5)

Add the first two signed inequalities, with the second multiplied by three. With u=k/h in [1/2,p/2), this implies

    0 < 2pk-4k²/h <= 5h/8+e0+3e2,
    2u(p-2u) <= 5/8+(e0+3e2)/h.                            (6)

The third equation contradicts the first two at sufficiently central k. If D is even, p L_3^*=(3/4) p(k+x)/3, so (5) forces

    k²/(4h) <= 7h/32+(3/4)e2+e3.                            (7)

If D is odd, use p L_3^*<=pD/4 in (5), which forces

    k²/(4h) <= 3h/16+e0/4+e3.                              (8)

No unproved asymptotic or probability approximation occurs: the error margins are rigorous for all integer parameters.

## 4. Uniform analytic exclusion and finite residual

**All p>=3, h>=100p.** With the general errors, (6) has right side at most 5/8+33/100<1. For u in [1/2,p/2-1/4], the concave quadratic 2u(p-2u) is at least the smaller of its endpoint values p-1 and p/2-1/4, both >1. Thus u>p/2-1/4>=5/4, and k²/(4h)>25h/64. But (7) gives at most (7/32+27/200)h<25h/64; (8) gives an even smaller upper bound. Contradiction.

**All p>=11, h>=p².** With the sharper errors, (6) has right side at most 5/8+27/p<p-1. On [1/2,p/4] the concave quadratic is at least p-1 (its other endpoint is p²/4>=p-1). Thus u>p/4 and k²/(4h)>p²h/64. Equation (7) gives at most (7/32+11/p)h<p²h/64; (8) is smaller. The strict comparison follows already at p=11 and improves monotonically.

**p=7, h>=343.** The same central bound follows since h>=p²; now (7) gives at most (7/32+77/343)h<49h/64. Again (8) is smaller.

Since h=p^(E-1) and E>=3, the only residual orders are exactly

    p=3: n=27,81,243,729;
    p=5: n=125,625;
    p=7: n=343.

All seven are excluded by [the exact finite checker](../sims/prime_power_top81.py). It loops over every k from max(p,ceil(h/2)) through (n-3)/2, and every x=0,...,k-1, and tests equation (2) at y=0,2,-2,3. There is no random sampling in this exhaustive step. For completeness, the count is obtained without enumerating subsets: sum over X=x+zb in the support interval [-k,max(1,y)k], reflecting X for y<0. At y=0 count unit t in [1,k-|X|] of parity k-X. At y>=2 count unit t in

    [max(1,ceil((X-k)/(y-1))), min(k,floor((X+k)/(y+1)))]

with the parity rule in Section 2; the count is exact by integer prefix subtraction. Empty intervals contribute zero. This covers all congruence solutions since each admissible t determines i,j uniquely. Every tested y is a complete h-fiber. Results, with survivors after each successive projection:

    n     pairs       y=0  y=2  y=-2 y=3
    27       68         5    0     0   0
    81      689        18    0     0   0
    243    6440        59    0     0   0
    729   58685       180    0     0   0
    125    1813        33    3     2   0
    625   46563       170    3     2   0
    343   14235        47    0     0   0

Total 128,493 pairs, all excluded. The code independently cross-checks every surviving projection and 7,000 deterministic-seed random formula evaluations against direct t enumeration with j determined modulo b. The independent direct checks are corroboration; the exhaustive interval scan is the finite proof step. The analytic exclusions and finite remainder exhaust all odd p^E, proving the theorem.

## 5. Evidence classification

The character identity, fiber reduction, interval counts, Bernoulli periodization and explicit large-order estimates constitute the analytic proof. The seven-order remainder is an exhaustive integer certificate, not evidence extrapolated beyond a cutoff. [Lean scalar margin checks](../sims/PrimePowerTopMargins81.lean), Lean 4.36.0-rc2: seven declarations kernel PASS, standard axioms only (propext, Classical.choice, Quot.sound); no claim that the full Fourier/periodization argument is formally verified. The exact primitive-direction theorem is an author-level companion; independent reconstruction and novelty assessment pending. Nonprimitive directions are not treated by this proof; the [order-p companion](order-p-direction-agent81.md) resolves order-p directions and parts of the outside-subgroup regime. Intermediate directions and general mixed-prime directions outside the aligned theorem remain open. No original count increment.
