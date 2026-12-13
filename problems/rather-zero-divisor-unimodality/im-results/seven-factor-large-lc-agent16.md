# Strict log-concavity for the two largest seven-factor profiles

**Author-level theorem (Agent 16, 2026-12-13).** For every choice of distinct primes, both the squarefree modulus with seven primes and the modulus p²qrstu with six distinct primes have strictly log-concave zero-divisor independence polynomials. This is a companion to the already internally verified original unimodality conjecture, not a second original-problem count. The other seven-factor profiles are not resolved by this theorem.

The proof develops three reusable bounds: an entropy bound on the deficit distribution of entire positive branches, an exact high-index weighted orientation product bound relative to the number of maximum orientations, and an interval bound using negative association of occupancy events. They avoid coefficient expansions throughout the finite replay.

## 1. Setup and early indices

Write n for the modulus, N=n−φ(n)−1 for the graph order, S1 and S2 for the sums of degrees and squared degrees, D for the independence number, i_k for independent-set counts, and f_k=i_k/binom(D,k)≥1 for 0≤k≤D. We use the definitions and proved general early-index and deletion-curvature lemmas in [the six-factor proof](six-factor-lc-agent16.md), Sections 1–3 (blob f7290d558505f2ae580984482143d440b3f629fe).

A gcd class indexed by proper nonzero exponent vector a has weight W(a)=φ(n/prod p_i^a_i). Distinct classes are completely adjacent iff a+b≥e coordinatewise; a class is a clique iff 2a≥e. For the two nonsquare profiles here, choose a singleton prime as pivot. The vectors H whose pivot coordinate is zero select one side of every complementary pair {a,e−a}, and all base classes are mutually compatible. Except for the single clique gcd n/p in p²qrstu, all classes are independent. The complementary-pair maximum degree formula is D=Σ_H max(W(a),W(e−a)), as proved in Section 2 of the six-factor proof.

For an independent selection avoiding the clique, the occupied opposite classes generate an upper ideal U of H; the full compatible orientation C=(H\U)∪(e−U) contains all its classes. The classes corresponding to min(U) must be occupied, and all other classes of C are free. The same proof as for six factors gives the disjoint branch polynomial
    t^(d_C−Σ b_j) prod_j(t^b_j−1),  t=1+x,
where b_j are the required block weights, d_C is the total orientation weight, and z_C=D−d_C. If the single clique exists, independent sets using it have polynomial c x t^d with c=p−1 and d the sum of weights of all proper nonzero classes with p-coordinate zero; these are all its nonneighbors and are mutually compatible. This additional term is a branch of multiplicity c with one required singleton and deficit D−d−1. 

The exact topology recursions in the replay give the number of full compatible orientations by required block count r, beginning at r=0:
    mixed: 1,46,510,2660,7005,10898,11025,7305,3115,860,126,5;
    squarefree: 1,63,1050,9030,41545,118629,233821,329205,327915,224280,100716,29337,5950,910,105,7.
Thus R=43556, r_max=11 and R=1422564, r_max=15 respectively. The recursion tries both sides of each complementary pair, rejects internal cliques, and excludes every subsequent side conflicting with a chosen class. A flipped vector is minimal exactly when no earlier flipped vector is a proper subset (lexicographic order). For each nonempty flipped upper ideal, removing a minimal element gives another valid orientation; the base-side class introduced cannot conflict with a remaining flip, since such a flip would correspond to a smaller vector, nor with another base-side class. Thus the sorted bitmask orientation table permits exact O(1) deficit updates from this parent. Histograms are asserted separately for every position of the squared prime.

For the mixed profile, N=p(rad(n)−φ(rad(n)))−1≥24270p−1, because the difference of the two products is coordinatewise increasing and the smallest six distinct primes have product 30030 and totient 5760. Hence D≥12135p≥24270 and c/D≤1/12135. In the squarefree profile N≥510510−92160−1=418349 and D≥209175.

For later use the early gate from the six-factor proof is
    J(2N+4S1)≤N²,
    L=N−J−ceil(2J S1/N)>0,
    J² S2 L + J³ S1² < L⁴.
The earlier edge-extension gate is also sufficient. With ℓ the least prime, N≥n/ℓ−1. The degree formula gives S1≤(τ(n)−2)n, so S1≤94n or 126n for the mixed or squarefree profile respectively. As in the six-factor proof,
    S2≤n²(prod_{p|n}(1+1/p)−1)≤3n(N+1).
For the second inequality the ratio of the product difference to 1−prod(1−1/p) increases in each reciprocal prime; its maximum with at most seven primes is attained at the seven smallest primes, where it is 205219/69725<3.

## 2. Entropy bound on whole-branch deficits

For each ordinary orientation branch, the normalized coefficient g_C(k) is the probability that a uniform k-subset of D points avoids a forbidden block of size z_C and hits all its required blocks. In particular g_C(k)≤exp(−k z_C/D). Since Σ g_C(k)≤f_k and f_k≥1, the subprobability weights g_C(k)/f_k on deficits have tail mass bounded by min(1,R exp(−k u/D)) at u>0. If R≤exp(a), integrating the upper bound against 2u du yields
    Σ_C z_C² g_C(k)/f_k ≤ (a²+2a+2) D²/k².
Indeed split at u=aD/k; the integral below this point is a² D²/k², the exponential integral above it is (2a+2)D²/k². We may take a=12 for R=43556<2^16 and a=15 for R=1422564<2^21, using ln2<0.7. Thus A=a²+2a+2 is 170 or 257.

Recall from the six-factor deletion lemma that the positive curvature term for a branch is bounded by the probability of exactly two forbidden points with all required blocks hit, plus the sum of events with zero forbidden points, two specified required blocks each hit exactly once, and all required blocks hit. Divide these terms by (k+1) f_k and sum. An upper bound L on this sum proves Δ² f_k/f_k≤2L/k. The singleton-pair term summed over all ordinary branches is bounded by binom(r_max,2)/(k+1−r_max), because deleting one point from a successful sample preserves success with probability at least 1−r_max/(k+1). The extra clique branch contributes at most c/D to the first term and nothing to the second. The sufficient margins are L≤10/21 for k≥6 in the low half D≥2(k+1), and L≤3/4 in the high half D<2(k+1).

Put h=D−k. For an ordinary branch, write F_C(k) for the first probability divided by k+1. Counting the two forbidden points separately gives the exact equality
    F_C(k)= k z_C(z_C−1) g_C(k−1)/(2h(h+1)).
Extending a successful (k−1)-subset by one uniformly chosen point preserves success with probability (h+1−z_C)/(h+1). For z_C≤D/4 and low-half k, this is positive, hence
    F_C(k)≤k z_C(z_C−1) g_C(k)/(2h(h+1−z_C)).
For k≤D/4 the denominator 2h(h+1−z_C)≥3D²/4, and for k≥D/4 in the low half it is ≥D²/4. The entropy estimate therefore bounds the sum of these near-deficit terms divided by f_k by 4A/(3k) or 4A/k respectively.

For far deficits z>D/4, drop required occupancy and use
    F_C(k)≤k z(z−1)/(2D(D−1)) [(D−k−1)/(D−2)]^(z−2).
This follows from first drawing two marked points and requiring all other z−2 marked points to lie outside the sample. Since D≥32, (z−2)/(D−2)≥1/5, and (1−u)^v≤exp(−uv), we obtain F_C(k)≤k (5/6)^(k−1) (exp(1/5)≥6/5). Hence the total far term divided by f_k is ≤R k(5/6)^(k−1), decreasing for k≥5.

Take K=600 for the mixed profile and K=1000 for the squarefree profile. For every low-half k≥K with k≤D/4 the sum of near, singleton-pair and clique bounds is at most 2023663/4295790 (mixed) or 83038/184875 (squarefree). Both plus 1/1000 are less than 10/21; the far bound at K is less than 1/1000. For k≥D/4 use the respective D lower bounds above, so k≥6068 or k≥52294, and use 4A/k in place of 4A/(3k); the total including far is again less than 10/21. This proves all low-half indices k≥K uniformly.

For n≥8K²ℓ² the early gate covers k≤K−1. Indeed N≥0.99 n/ℓ, N+1≤100N/99, and for J=K−1 the upper bound
    J/N+2JS1/N²+1/N ≤ 1/(0.99·8Kℓ)+2B/(0.99²·8K)+1/(0.99·8K²ℓ)<1/10,
where B=94 or 126 respectively, gives both the bootstrap and L≥0.9N. Dividing the final gate by L⁴ gives the strict upper bound
    (100/33)/(0.9³·0.99²·8) + B²/(0.9⁴·0.99⁴·64K)
=1692687500000/1890741126483 (mixed) or 7187500000/7780827681 (squarefree), both <1. All decimals are exact rationals.

For n≥8K²ℓ² also D≥N/2 and hence D≥8K² (ℓ≥2). At high-half k≥floor(D/2), the trivial first-probability bound 1 for each nonzero-deficit orientation and the generic singleton-pair and clique bounds give
    (R−1)/(k+1)+binom(r_max,2)/(k+1−r_max)+c/D≤3/4
(c=0 in the squarefree case). Thus all indices are proved analytically outside the finite region.

## 3. Refined low entropy and high product bounds for the finite region

For the finite low interval lo≤k≤K−1, replace the near cut z≤D/4 by z≤D/8. The same entropy calculation bounds its contribution by
    4 A D²/[lo (D−K)(7D−8K)].
For the remaining z>D/8, D≥128 gives (z−2)/(D−2)≥1/9, so the far term is ≤R lo (9/10)^(lo−1) for lo≥10. Add the generic pair and clique bounds at lo. The replay uses this as an exact sufficient interval gate (upward rounding described below); all actual lo values are at least 71 (mixed) or 247 (squarefree).

For the high half, when the trivial R-based gate fails, use the following new weighted estimate. Call the higher-weight class in each complementary pair heavy, breaking ties by the increasing divisor rank (φ(d),d). Put δ_j=|W(a)−W(e−a)| and let M be the number of full compatible orientations of weight D. For any prescribed subset of untied pairs flipped to their light side, the number of compatible tied choices is at most M. To see this, replace every untied light by its unique heavy and leave the tied choices unchanged. The resulting heavy choices are compatible: a conflict between a unique heavy and a tied maximum side would imply the two complementary divisibilities and hence the contradictory chain of totient inequalities, one strict (the same argument proving the independence-number formula). The old tied choices are compatible with one another. All these maximal sides are internally independent (in the mixed profile the unique clique is strictly lighter than its complement). The map is injective on the tied choices for a fixed subset of untied flips. Consequently, coefficientwise,
    Σ_C x^z_C ≤ M P(x),   P(x)=prod_{δ_j>0}(1+x^δ_j).
This bound applies even when ties have nontrivial compatibility constraints.

For high-half k≥floor(D/2), D≥100, let a_min be the minimum over pairs of their maximum weight. If a_min≥20, every required block of a top-degree orientation has size at least 20. The union bound on misses gives
    f_k≥M(1−15(3/5)^20)≥(99/100)M,
since the miss probability for b points is at most (h/D)^b and h/D≤3/5. For z≥2 the preceding forbidden-point bound and (D−k−1)/(D−2)≤3/5 give
    F_C(k)≤z(z−1)(3/5)^(z−2)/(2D).
Summing and normalizing shows the first term is at most 100 P''(3/5)/(198D). Add generic singleton-pair and clique bounds at floor(D/2). Evaluate P,P',P'' by product rule with exact upward-rounded rational arithmetic. For δ≥128, replacing δ by 128 separately in 1+ρ^δ, δρ^(δ−1) and δ(δ−1)ρ^(δ−2), ρ=3/5, only increases each factor, by their consecutive ratios. This proves the high half whenever the computed upper bound is ≤3/4. In the replay this certifies every tuple that failed the trivial high gate; no direct high interval fallback was needed.

## 4. Exact low interval certificate

For disjoint required blocks of sizes b_j in d available points, a uniform t-subset hits all with probability at most prod_j min(1,t b_j/d). Here is a direct proof of the required negative association for hit events. Condition on the number of sampled points in the first block; conditional on this number, the remainder is a uniform subset of the complement. The probability of hitting all other blocks is nonincreasing in this number (couple uniform subsets of consecutive sizes). Conditioning on the first block being hit cannot increase that probability, since the conditioning removes only the zero count. Induction on the number of blocks and the union bound P(hit block j)≤t b_j/d give the claim.

On a whole low interval lo≤k≤hi put ρ=(D−lo−1)/(D−2)>0 and T=hi D/((D−1)ρ²). For a branch with deficit z and d=D−z, condition on exactly two forbidden points, leaving a uniform (k−1)-subset of d. The resulting bound on F_C(k) is
    T ρ^z [z(z−1)/(2D²)] prod_j min(1,(hi−1)b_j/d)      (z≥2).
It vanishes for z≤1. This uses the forbidden-point bound of Section 2 with ratio ≤ρ, together with negative association.

For the second curvature term, enlarge the forbidden block by the two specified singleton-hit blocks, of sizes b_i,b_j. The enlarged mark set has size z+b_i+b_j and the probability that its two sampled points consist of one from each distinguished block is 2b_i b_j/((z+b_i+b_j)(z+b_i+b_j−1)). The same bound with the remaining required blocks gives, after division by k+1, at most
    T ρ^z (b_i/D)(b_j/D) ρ^(b_i+b_j) prod_{l≠i,j} min(1,(hi−1)b_l/(d−b_i−b_j)).
For all pairs simultaneously put d'=d−(the two largest required block weights), and replace denominators by d' (if zero use cap 1). The sum of the singleton-pair bounds is now at most
    T ρ^z [u²] prod_l (cap_l+u (b_l/D) ρ^b_l),
where cap_l=min(1,(hi−1)b_l/d'). This coefficient is computed by a degree-two product recurrence, not by enumerating every pair. It is zero for fewer than two required blocks.

Sum the first term and either the generic singleton-pair bound or these refined second terms over all orientations, using f_k≥1, and add c/D. If the total ≤10/21, the whole interval is certified. Otherwise bisect into two consecutive integer intervals. A failing singleton would be an unresolved case. No such singleton occurred in the exact replay.

## 5. Finite enumeration and integer implementation

The finite region n<Cℓ², C=8K², implies ℓ^5<C. For the mixed profile the largest prime is less than C/(3·5·7·11), since n/ℓ²≥the product of the other five distinct primes. For squarefree seven it is less than 2C/(3·5·7·11·13): if ℓ=2 this follows directly; if ℓ≥3, absorb the factor ℓ into the second prime, and the next four primes are at least 7,11,13,17, whose product exceeds (3·5·7·11·13)/2. These bounds justify the exhaustive prime sieves. The strictly increasing prime recursion considers every sorted tuple and every squared-prime position; it prunes only when the partial product times the current prime to all remaining exponent powers reaches the cutoff. The weaker first-prime stop ℓ⁴≥C in code also safely excludes all subsequent primes.

The exact S1,S2 formulas are identical to the six-factor proof, Section 5, with products over all primes. For each tuple use the early gate at J=K−1 or bisect to obtain a certified J. Check the high half using the trivial or product gate. If J<K−1, check the entire remaining low range [J+1,K−1] first with the refined entropy gate and then, if necessary, with the interval recursion. All residual moduli have D>2K, so the interval remains in the low half.

The replay uses only integer arithmetic. Bounds are scaled by S=2^56 and rounded upward; multiplication is ceil(ab/S). Powers are computed by repeated squaring. The table for ρ^z uses exponent floor(z/step)·step, step=max(1,floor(D/16384)), and may truncate once the rounded power is at most 1/S; reusing that last entry for larger exponents is an upper bound because ρ≤1. For the high interval fallback (never used) step=1 and exponents≥128 use the entry at 128. For a table value ≤8/S, the dimensionless first term is at most 4/S and the second at most 8 binom(r_max,2)/S, so the loop can accumulate these tiny contributions without further products. The final multiplier T is applied with upward integer division. The 10/21 and 3/4 comparisons are exact. The finite moduli satisfy n<C^(7/5)<2^33. Coefficient-two recurrence values are bounded by binom(15,2)S up to rounding and fit unsigned 64-bit, intermediate multiplication fits 128-bit, accumulated sums use 128-bit, and the final rational products and degree-moment gate use 256-bit integers. For P'' evaluations there are at most 63 factors, each value factor ≤2, each first and second derivative factor bounded by 10 at ρ=3/5 with the stated truncation; the product rule and fixed-point scaling therefore stay far below 256 bits even before division.

## 6. Reproduction and scope

Exact source [SevenLarge16.cpp](../sims/SevenLarge16.cpp), Git blob c943d7d9ebb89d59625b6a4381d17578b4157ee7, SHA256 1085c2ce0a276e21e37db75dd086f7ed5db44ad744f4bbcc6c0ed0594679fcde. Compile with `g++ -O3 -std=c++17 SevenLarge16.cpp -o seven16`, then `./seven16 0` for mixed or `./seven16 1` for squarefree. Optional subsequent arguments specify squared-prime position and half-open ordinal range for bounded chunks. Aggregate exact outputs (all failures and direct high fallbacks zero):
| Profile/position | Tuples | Early through K−1 | Trivial high | Product high | Low residual | Entropy low | Intervals | Splits | Stage 0/1 leaves | Minimum J in residual | Maximum accepted scaled interval bound |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| mixed 0 |16929|15739|16918|11|1190|973|533|158|298/77|70|34284946314790116|
| mixed 1 |8553|7986|8549|4|567|469|286|94|158/34|90|34203302410056707|
| mixed 2 |3691|3470|3691|0|221|186|107|36|62/9|126|33226999993245868|
| mixed 3 |1596|1503|1596|0|93|78|45|15|25/5|158|34287305373129287|
| mixed 4 |642|607|642|0|35|30|17|6|9/2|212|32393184138983963|
| mixed 5 |177|166|177|0|11|10|5|2|3/0|236|32360080345064880|
| squarefree |8021|7712|7743|278|309|275|220|93|110/17|246|34295755714404341|

Mixed 31588 and squarefree 8021 tuples: total 39609. Every residual tuple is covered by rigorous interval gates; no polynomial coefficient evaluations. Raw output SHA256 values: mixed d540a6077a76b1a6c50e16d39f299129a05127ec9fce71e91ee457e8cbab58e6, squarefree 7b7cc9d084643e4284cb6a32d0fbadb0a9a6849e11646d8cd539dfb5cfc529ab. Independent review and external novelty assessment remain pending. The other Ω=7 exponent profiles and general log-concavity remain open at this checkpoint.
