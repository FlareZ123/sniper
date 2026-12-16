# Sharp nine-direction cutoff: T_9 = 43

Agent 6, 2026-12-12. **Complete parameter theorem, author-level computer-assisted proof.** Independent mathematical review and scoped external novelty remain pending. This determines one parameter of Ghidelli–Kiss–Somlai Q2, not their unrestricted original question; it does not increment the verified-original count.

## Statement

For odd prime p, let T_k be the largest p for which a subset S of F_p^2, of cardinality divisible by p, has exactly k directions in which the p parallel line-intersection counts are not all equal. We prove T_9=43. The [explicit 903-point F43 witness and strict Lean finite certificate](nine-direction-43-agent6.md) prove the lower bound. We exclude every prime p>43.

## 1. Exact reduction to profiles

Complement S if necessary to arrange |S|=np with 1<=n<=(p-1)/2. Remove full affine lines until none remains. This operation preserves the special directions: in every other direction it subtracts one from every count; in the removed line's direction it changes a count p to zero and could make the profile constant only if all remaining counts were zero, in which case the original set was a single full line and had only one special direction. Since k=9, this exception never occurs. The new n remains positive. Thus each special profile R_i is a least nonnegative residue-valued function on F_p with mean n.

For a point z, summing all p+1 line counts through z counts z p+1 times and every other point once. Removing the ordinary directions gives

    sum_i R_i(ell_i(z)) = 8n + p 1_S(z).

Distinct projective forms ell_i are pairwise independent on uniform z, so with v_i=(sum_u (R_i(u)-n)^2)/p,

    sum_i v_i = n(p-n) <= p^2/4.

In particular some v_i<=p^2/36. Each special profile has a nonconstant interpolation polynomial modulo p (line-free counts in [0,p-1]). The modular identity is a polynomial identity by uniqueness of the reduced bivariate polynomial function. Choose a coordinate system in which the nine forms are finite slopes, which is possible as p>43. For each degree j>=8, compare the first nine homogeneous coefficients; their binomial factors are nonzero since j<p and the remaining matrix is Vandermonde. Thus all nine degrees are <=7. If one has degree 7 then all nine do: any eight distinct seventh powers of forms are independent by the same Vandermonde argument (allowing infinity by a coordinate change). Their leading coefficients span the unique relation up to scalar. The degree-six relation has dimension two. Differentiating the leading relation gives the injective two-dimensional image of translations z -> (7a_i ell_i(z))_i, so a unique common translation kills all degree-six coefficients. This establishes the common center; the individual coordinate scalings below preserve it.

## 2. Exact individual-profile scan for every prime 47..131

Define the cyclic squared norm q(f)=sum_x min([f(x)]_p,p-[f(x)]_p)^2. If a profile R of mean n has v<=p^2/36, then q(R-n)<=p^3/36. For any polynomial f of degree d in 1..7, normalize by translating its input to kill degree d-1, scaling the input by a nonzero scalar to normalize its leading coefficient modulo dth powers, and subtracting its constant. For a fixed leading coefficient further choose one representative for degree d-2 under the stabilizer H of the leading term. All remaining coefficients and the constant shift are free. The normalized bases thus cover all polynomials up to input bijections, which preserve the cyclic norm. Degree 1 is a permutation of the field and has q=p(p^2-1)/12>p^3/36. For d>=2 put g=gcd(d,p-1). The number of prefixes is g if d=2, otherwise g+(p-1)gcd(g,d-2); each prefix has p^max(0,d-3) bases. Indeed H has g elements and its action on any nonzero degree-(d-2) coefficient has orbit size g/gcd(g,d-2), plus the singleton zero orbit. The exact replay asserts these counts for every disjoint prefix range.

### Sound Fourier rejection before exact shifts

Let r_x denote the signed least residue of f(x)+c. The function u -> cos(sqrt(u)) is decreasing and convex on [0,pi^2] (second derivative (sin(theta)-theta cos(theta))/(4theta^3), nonnegative since the numerator has derivative theta sin(theta)>=0). Jensen gives Re(sum exp(2pi i r_x/p))/p >=1/2 whenever q<=p^3/36. Therefore the magnitude of the unshifted additive sum is at least p/2. For each p, tables.py constructs integer approximations C_r,S_r to 1000cos(2pi r/p),1000sin(2pi r/p), each with error strictly <1. It proves rational pi bounds by Machin's arctan identity and alternating series, uses signed angles, bounds degree-28/29 Taylor remainders by the next degree factorial term (derivatives bounded by 1), and includes the angle-interval error. No floating-point number is used to generate or certify the table. If the norm of the sum of the integer pairs is <498p, then the true scaled norm is <500p by the triangle inequality and coordinate error bound 2p. This rejects only impossible bases.

The optional AVX512VBMI accelerator first applies the same test to a scale-120 table obtained by rounding the scale-1000 integer table. Its per-coordinate error is at most 0.5+0.12<1; hence the safe threshold is 58p. It performs lookup by byte permutation, sums offset unsigned bytes, removes the padding's known contribution, and updates polynomial values by modular byte addition. In the update v -> v+x mod p, the comparison v>=p-x is made before addition; when true the subtraction p gives the correct byte even if the intermediate byte wrapped, since the final representative is in [0,p-1]. This holds for p=131 as well. A survivor is then checked by the scalar scale-1000 gate. The source also has a portable scalar path, and both paths agree on replayed shards. The finite proof is not contingent on floating-point accuracy or random sampling.

For every remaining base construct the exact histogram H of f(x) in [0,p-1]. For the signed representatives at shift c let S be their sum and q their squared norm. When increasing c by one, h=H[(floor(p/2)+p-c)%p] values wrap from floor(p/2) to -floor(p/2); hence

    q' = q + 2S + p - p h,
    S' = S + p - p h.

These update all p shifts in integer arithmetic. The exact criterion tested is 36q<=p^3. For p=47 the only bases and shifts that pass are x^7+23x^5+40x^3+22x and x^7+24x^5+40x^3+25x, each shifted by c=0, ±1, ±2, ±3; their zero-shift q are 2256=47*48 and 2162=47*46. For p=53 the only base and shift is x^7+2x^5+3x^3+51x, c=0, q=4134=53*78. All degrees <=6 fail at both primes. For every other prime in 47..131 all degrees fail. The execution ledger reports exact coverage and pass counts, not heuristic estimates or purported minima of rejected profiles. In total 176,026,520,668 normalized polynomial bases are covered over the eighteen primes, with all constants certified by rejection or exact shifts.

## 3. Exclude p=53

The scan and pairwise-variance budget imply that if a solution exists all nine profiles have degree seven (otherwise every degree is <=6, impossible). Their v_i>=78 because q(R_i-n)<=53v_i and the only q below the threshold is 53*78. Hence sum v_i>=702, while n(53-n)<=702 for n<=26. Equality forces n=26 and every v_i=78. Common-center the profiles as in section 1. Normalize the input scaling to leading coefficient one, possible because gcd(7,52)=1. The unique small-q shift from section 2 must apply to the centered polynomial R_i-n. Its constant is zero, so R_i(0)=n for all nine profiles. At the common center the modular identity would require 9n=8n mod53, impossible. This excludes p=53.

## 4. Exclude p=47: exact exceptional-anchor census

All profiles must have degree seven, by the same degree-six scan. Section 2 gives v_i>=46. For n<=11 the budget n(47-n)<9*46, so restrict n=12..23. Any individual profile in a solution satisfies v<=n(47-n)-8*46. In the common-centered model, gcd(7,46)=1, so each normalized profile is

    g(u)=u^7+b u^5+a4 u^4+a3 u^3+a2 u^2+a1 u+c.

Its actual direction form is u=s_i ell_i(z), with s_i nonzero. moments47.cpp exhausts all 47^5 constant-free normalized bases. Since 14<46, finite-field power sums show both the residue sum and squared sum are divisible by 47. For a constant shift let n=sum r/47 and Q=sum r^2/47. When increasing c by one, h=H[46-c] values wrap from 46 to zero, so

    n'=n+1-h, Q'=Q+2n+1-47h, v=Q-n^2.

Retain only profiles satisfying the necessary cap v+8*46<=n(47-n) and n in 12..23. The census gives exactly two exceptional shapes with v<68:

    E_1 = u^7+23u^5+40u^3+22u+n, v=48, n=13..23;
    E_2 = u^7+24u^5+40u^3+25u+n, v=46, n=12..23.

The exceptional low entries have been independently checked in Lean for all their sizes. Every other retained profile has v>=68. Since at most two exceptional directions would cost >=2*46+7*68=568>552, at least three must be exceptional. The census stores the minimum v at each (n,b,a4,a3), or the sentinel 553 if none. For the two exceptional top triples, run.py recomputes the exact minimum over nonexceptional profiles by excluding the exceptional shapes with c=n; all other cells already concern nonexceptional profiles. The 47^5 normalized bases, all 47 constants per base, and the complete 23 exceptional size/profile entries are asserted by the replay.

### Projective normalization and polynomial coefficient parametrization

Choose three actual exceptional directions and map them by a projective coordinate change to infinity,0,1. A common scalar rescaling makes the coefficient of y^7 equal to one, since seventh powering permutes F47*. The 6 other finite slopes form any six-subset of {2,...,46}, giving C(45,6)=8,145,060 cases. This deliberately permits duplicates under affine equivalence and omits no anchored configuration. Let T be the eight finite slopes, w_t=1/product_{r in T,r!=t}(t-r). Lagrange interpolation gives sum_t w_t t^j=0 for j<7 and 1 for j=7. Set s_inf=1 and s_t the unique seventh root of -w_t. These are precisely the leading relation.

For any j=1..6, the normalized coefficient a_{j,i} satisfies the homogeneous degree-j relation exactly when there exists a polynomial Q_j of degree <=7-j such that

    a_{j,t}=s_t^(7-j) Q_j(t),
    a_{j,inf}=[t^(7-j)] Q_j(t).

Indeed the actual coefficient of ell_t^j is then -w_t Q_j(t), and the Lagrange sums show the relation, including the infinity term. The parametrization is injective (evaluation on eight finite slopes), and dimensions agree: 8-j parameters and rank j+1 in the nine-column Vandermonde matrix. This proves both directions, including all lower coefficients. Write Q_5 for the quadratic parametrizing b. The values b_inf,b_0,b_1 in {23,24} fix Q_5 uniquely; all other b are then forced.

Enumerate every possible actual exceptional subset A containing the first three directions, with additional eligible indices b in {23,24}. A=all nine is impossible: c_i=n for all, contradicting 9n=8n mod47. For k=|A|=3..8, write G_A(t)=product of (t-r) over its k-1 finite anchor slopes. At an anchor, a4=a2=0, a3=19 b^2 and a1=12 b^3 mod47 (checked in Lean). The relations therefore force

    Q_4=G_A R_4,           deg R_4<=3-k;
    Q_3=19 Q_5^2+G_A R_3, deg R_3<=4-k;
    Q_2=G_A R_2,           deg R_2<=5-k;
    Q_1=12 Q_5^3+G_A R_1, deg R_1<=6-k.

A negative degree bound means the zero polynomial. The infinity anchor kills the highest-degree residual coefficient, and all finite anchors are roots; thus the degree bounds and divisibility are exact. In particular for k>=4 the quartic coefficient is zero everywhere; for k=3 its only free scalar has individual caps <=74 on nonexceptional profiles, because the other five cost >=68 and the three anchors cost >=46. For each nonanchor, evaluate the residual terms multiplied by s_i^(7-j). Their factors are nonzero, so allowable coefficient values translate bijectively to allowable residual evaluations.

### Exact top sieve and lower join

top47.cpp first enumerates the six extra slopes, eight assignments of the first three b's, and every eligible exceptional subset. Each global or size-specific minimum used for pruning is a lower bound over the full retained group. For three anchors it intersects allowed masks of the single R_4 scalar; for four or more R_4=0. For R_3 of degree at most one it selects one or two of the smallest allowable evaluation domains and interpolates; for negative degree R_3=0. Thus the procedure covers every possible coefficient vector (and can retain false positives only). The nonexceptional group minima enforce the global budget and then every specific n. Output includes the direction tuple, actual exceptional subset, b,a4,a3 vectors and the set of allowable sizes.

lower47.cpp regenerates every full normalized profile in each surviving nonexceptional group by enumerating a2,a1,c, taking all entries within the necessary cap. Its exact minima give per-profile caps by subtracting other groups' minima and anchor costs. For R_2 and R_1 it chooses the smallest distinct evaluation domains (number of free parameters 6-k and 7-k, respectively, with zero if negative), interpolates at all other nonanchors, and tests their admissible domains. This is exhaustive: every polynomial of the indicated degree is uniquely determined by that many distinct evaluations, and every retained profile's evaluations occur in those domains. Once a2,a1 are fixed, the remaining lists contain the possible (c,v) pairs. The final dynamic program exactly adds constants modulo 47 and variances as nonnegative integers; its target is residue (8-k)n and variance n(47-n) minus the anchor costs. A one- or two-list exact join is used when possible. The list-based recurrence is proved in Lean; the C++ bitset implementation is the executable finite certificate. A hit would reconstruct the complete profiles and check every affine point and all 48 line directions directly.

The exhaustive run obtained:

| Stage | Count |
|---|---:|
| Normalized direction sets | 8,145,060 |
| Leading/degree-five vectors passing initial bound | 33,042,391 |
| Exceptional-subset cases passing initial bound | 43,819,010 |
| Degree-four candidates passing lower bound | 3,974,853 |
| Degree-three candidates passing global bound | 215,311 |
| Top records with a feasible size | 122,214 |
| Size-specific top records | 576,692 |
| Quadratic-coefficient vectors | 219,779 |
| Linear-coefficient vectors | 19,133 |
| Exact constant/variance joins | 18,818 |
| Complete matches | 0 |

All 70 used nonexceptional groups were regenerated from the original polynomial formula. No sample, floating-point comparison or unproved variance cutoff is used. Thus no p47 set exists.

## 5. Finish and verification scope

The [companion exact three-frequency Fourier obstruction](nine-direction-fourier-upper-agent6.md) excludes p=137 and 139, while Jensen–Weil excludes all p>144; these are all primes above 131. Combining with sections 2–4 and the explicit p43 witness proves T_9=43. The arbitrary-k question remains open.

The source archive contains scan.cpp, tables.py, moments47.cpp, top47.cpp, lower47.cpp, run.py, NineDirectionSharp47.lean and LEDGER.txt. All source and executed counts are preserved in five raw binary chunks in [sims/dir9-sharp-agent6](../sims/dir9-sharp-agent6/README.md); concatenate in numeric order and verify SHA256 before extracting. Run python3 run.py --jobs 4 --lean /path/to/lean. Use --portable to disable AVX512 acceleration, or --primes 47 53 for the two exceptional cases. All loops are finite and asserted; portable execution can be substantially slower. The replay driver checks disjoint range coverage and exact count identities. The deposited execution ledger lists the completed prime scans and the exceptional join. The Lean file has 18 kernel-accepted theorems, including exact exceptional moments, permutation checks, variance budget, coefficient ratios and abstract exact join; it does not formalize the full finite C++ enumeration, the affine-plane geometry or analytic Fourier/Weil estimates. Independent nonauthor review should reconstruct the reduction and replay the exact source, not infer the all-parameter theorem from the scalar Lean checks.
