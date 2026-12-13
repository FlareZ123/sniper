# Strict log-concavity with exactly one squared prime, unbounded prime count

**Author-level complete unbounded-family theorem, Agent 16, 2026-12-13.** If n=p²q₁⋯q_r with distinct primes in arbitrary order, r≥1, the zero-divisor independence polynomial is strictly log-concave at every interior coefficient. For r=0 the prime-power polynomial has no interior coefficient. No bound on prime sizes or r. This extends the [complete squarefree theorem](all-squarefree-lc-agent16.md) beyond squarefree moduli. Together with the [complete Ω≤7 theorem](seven-factor-remaining-lc-agent16.md) and other earlier families, the open frontier is now restricted to further nonsquarefree exponent patterns. Independent mathematical review and scoped priority pending; no additional original-solution count.

## 1. Structure, definitions, and the sole clique

Write n=p²∏q, w=r+1, R₀=rad(n), ℓ=min prime, N=n−φ(n)−1, D the independence number, i_k the independent-set counts, f_k=i_k/binom(D,k)≥1. For w≤6, the earlier Ω≤7 and prime-power proofs cover all cases. Assume w≥7 below.

There are s=3·2^(w−2)−1 complementary proper divisor pairs. Write each pair's weights a_j≥b_j, δ_j=a_j−b_j, with ties broken by increasing (φ(d),d) rank as in [A62's complementary-pair theorem](complementary-pairs-agent62.md). D=Σ a_j, all heavy classes independent and mutually compatible. Every heavy weight is even (a heavy gcd class weight has at least one odd prime factor in the totient, unless its complementary divisor weight were greater); more explicitly, a_j≥sqrt((p−1)φ(R₀))>300, and the only odd totients are 1. Thus D even.

Exactly one nontrivial gcd class is a clique, the class with gcd n/p, of weight c=p−1. Its nonneighbors are precisely gcd classes with p-exponent zero, all mutually independent. Therefore all independent sets meeting this clique give a single branch c x(1+x)^U, where U is the sum of those nonneighbor class weights. This branch has one required singleton and multiplicity c. In the normalized deletion-curvature bound of [six-factor proof §3](six-factor-lc-agent16.md), its positive first-event contribution divided by (k+1)f_k is ≤c/D, since the event requires the singleton in the uniform (k+1)-sample. Its pair term is zero. In fact
    c/D ≤ 2/(R₀−φ(R₀)) ≤2/418350 <1/1000.
Use D≥N/2 and N=p(R₀−φ(R₀))−1, and (p−1)/(pL−1)≤1/L for L≥1.

The other branches avoid the clique. Both positive partitions of the [squarefree proof §1](all-squarefree-lc-agent16.md) apply unchanged to them: full compatible orientations with a singleton prime pivot, whose occupied opposite classes generate an upper ideal of [0,2]×Boolean(w−2) with the zero vector excluded; or exactly-occupied-light subsets J, with the unique clique pair's light class excluded from eligibility. The latter has at most 2^(s−1) branches, required blocks r=|J| and deficit z≥Σ_{j∈J}δ_j. The total normalized coefficient still includes the clique branch and remains ≥1. All ordinary-branch subprobability moment estimates divide by this same f_k. The full-orientation partition is justified by the same upper-ideal argument as [seven-factor proof §2](seven-factor-large-lc-agent16.md): each occupied opposite forces the corresponding upper ideal; a forbidden clique opposite cannot be occupied; all minima required and other classes free. Thus no invalid branch enters either partition.

We use the curvature lemma, F_z(k), sufficient LC margins L≤10/21 low half and L≤3/4 high half, and near-top margin L≤k/(3h) for h=D−k, as stated and derived in [squarefree proof §1](all-squarefree-lc-agent16.md). All bounds below concern the ordinary branches plus the separate c/D contribution.

## 2. Analytic high-half proof, uniformly w≥7

Set m=2^(w−7), H₀=300m², D₀=418349, s=96m−1. The seven smallest primes have product 510510 and totient 92160. Thus
    D≥D₀·19^(w−7)≥D₀m²,
    a_min≥sqrt((p−1)φ(R₀))≥sqrt(92160·18^(w−7))≥H₀+2.
For the second inequality, a complementary pair has product of weights φ(n) unless its p-exponents are both 1, in which case the product is (1−1/p)φ(n)=(p−1)φ(R₀). Since 92160≥302² and the minimum totient grows by at least 18 per added prime, the claimed square bound follows by induction. Also s²/(D−2s)<1/40.

### High half with h≥H₀

Use the exactly-occupied-light partition. Take j≥1 with D/2^(j+1)<h≤D/2^j. The subprobability deficit tail is at most min(1,2^(s−ju)), as in the squarefree proof. Put b=ceil(s/j). The integer tail-sum bound gives
    Σ z²g(k)/f_k ≤ b²+Σ_{t≥1}(2(b+t)−1)2^(−jt).
For j=1 this is ≤(b+2)²; for j≥2 it is ≤(b+1)², since the geometric sum beyond b is bounded by (2b−1)/3+8/9<2b+1. Uniformly h≥2(b+2)² if j=1, and h≥2(b+1)² if j≥2. At m=1 compare max(300,418349/2^(j+1)) with the corresponding right sides for j=1,...,9; their values are 18818,4802,2178,1250,800,578,450,338,288. For j≥10 the right side is ≤242. For general m, ceil((96m−1)/j)+1≤m(ceil(95/j)+1), and the analogous +2 inequality holds; both H₀ and D scale at least as m².

For near deficits z≤h/8, the extension estimate F_z(k)≤k z²g(k)/(2h(h+1−z)) bounds the normalized first term by (4/7)k E[z²]/h²≤2k/(7h). For far z>h/8 use (h−1)/(D−2)≤h/D≤2^(−j) in the forbidden-point bound. The total is ≤(k/2)2^(s−j(h/8−2)). Since h≥300, h/8−2≥h/10. Also jh≥16s: for j≥6 use h≥300m², and for j≤5 use h>D/64>6536m². Then s−jh/10≤−3jh/80. For j≥6 this is ≤−h/5, and for j≤5 it is ≤−h/30 with h>6500. The elementary inequalities 2^floor(h/5)≥50h for h≥300 and 2^floor(h/30)≥50h for h≥6500 follow by checking the initial 5 or 30 consecutive integers, then induction in steps of 5 or 30. Thus far first term ≤k/(100h). Ordinary pair contribution ≤s²/(D−2s)<1/40≤k/(40h); the clique first term <1/1000≤k/(1000h). Sum coefficients 2/7+1/100+1/40+1/1000<1/3, giving L≤k/(3h).

### Near top h<H₀

The first ordinary curvature event can involve only z≤h+1<a_min, so each such branch is a full compatible orientation; no additional heavy exclusion is possible. Maximum sets also avoid the clique because its required singleton would lose the complementary heavy block of weight a>1. As in the squarefree proof, for each fixed untied subset of light flips there are at most M tied choices, where M counts maximum sets: replace all untied flips by their unique heavy classes, which cannot conflict with a tied maximum side (a totient-rank cycle with a strict inequality is impossible). The resulting maximum orientation determines the original tied choices. Hence counts for z<a_min are bounded coefficientwise by M P(x), P(x)=∏_{δ_j>0}(1+x^δ_j), using only eligible ordinary pairs (or all pairs for an upper bound).

Put q=h/D. The normalized coefficient satisfies f_k≥M(1−s q), as each required block in a maximum branch has miss probability at most q. Here s q≤96·300/418349·(8/19)^(w−7)<1/14. For q≤1/3, P''(q)≤(s²+s)/(1−s q) by the factor derivative and product-rule bound of the squarefree proof. The first ordinary term is therefore at most
    k P''(q)/(2D(D−1)(1−s q)) ≤(s²+s)/(2(D−1)(1−s q)²)<1/60.
Last inequality follows from s<96m, D≥418349m². Add pair term <1/40 and clique <1/1000. Their sum is <3/4. All high indices are now proved analytically.

## 3. Analytic low tail and large-modulus early coverage

For the full-orientation partition, let R be the number of ordinary branches and r_max their maximal required count. For w=7, restriction to each of the three p-exponents gives an ideal on Boolean(5), so R≤7581³<2^39≤exp(28); r_max≤3·binom(5,2)=30 by the maximal-chain antichain bound on each layer. For w≥8 set t=2^(w−8). Restriction to fixed p-exponent and the last w−8 singleton coordinates gives Boolean(6) ideals, so R≤7828354^(3t)<2^(69t)≤exp(49t); r_max≤60t by the same layer argument and doubling bound. The replay verifies both exact ideal counts by recursive inclusion forcing supersets.

Use the entropy-deficit bound from [seven-large proof §2](seven-factor-large-lc-agent16.md) with a=28 or 49t, A=a²+2a+2≤842 or 2501t². For low-half k≤D/4, near deficits z≤D/4 have normalized first contribution ≤4A/(3k); for k≥D/4 this is ≤4A/k. Far contribution ≤R k(5/6)^(k−1). Pair contribution ≤binom(r_max,2)/(k+1−r_max). Choose K=4000 for w=7; K=12000t² for w≥8. Then near bound ≤max(4·842/(3·4000),16·842/418349) or max(4·2501/(3·12000),16·2501/(19·418349)); pair term ≤900/(2·3970) or 3600/(2·11940). Far <1/1000 since k(5/6)^(k−1) decreases after k=5, (5/6)^5<1/2, and the upper bounds at K are K·2^(39−floor((K−1)/5)) or K·2^(69t−floor((K−1)/5)), both <1/1000. With c/D<1/1000 each total is <10/21. Thus all low-half k≥K are covered.

For early indices use the degree-second-moment gate with S₁,S₂. For general prime exponents e, the exact divisor-product sums are Σ_{d|n} d φ(n/d)=∏p^(e−1)((e+1)p−e) and Σ d²φ(n/d)=n²∏(1+1/p−1/p^(e+1)). Subtract excluded gcds 1,n and correct the clique as in the earlier six-factor proof. In this one-square case let A₁ be the product of factors 2q−1 at singleton primes and 3p²−2p at the squared prime, A₂ the analogous product q²+q−1 and p⁴+p³−p. Then
    S₁=A₁−2n+1−c,
    S₂=A₂−n²−2A₁+3n−1−c(2n/p−3).
Indeed each ordinary vertex has degree d−1 and each clique vertex degree d−2. In particular S₁≤B n, B=3·2^(w−1); S₂≤C_w n(N+1) with C_w=[∏(1+1/q)−1]/[1−∏(1−1/q)]. By the monotone ratio bound of the six-factor proof, C_w≤4 for w≤15 (the first 15 primes give 905015289764029/229264958105411<4), C_w≤(w+1)/2 in general by telescoping at q_i≥i+1.

For n≥C K²ℓ² use N≥.99 n/ℓ, N+1≤100N/99. The early gate at J=K−1 follows from the same rational conditions as squarefree proof §4:
    1/(.99 C K ℓ)+2B/(.99² C K)+1/(.99 C K² ℓ)<1/10,
    (100/99) C_w/(.9³·.99² C)+B²/(.9⁴·.99⁴ C² K)<1.
Here B²/K=9.216 for w=7, 12.288 for w≥8. With C=9 for w≤15, the second ratio is <.870 and first <.011; for w≥16 take C=w, both bounds decrease with w and at w=16 are respectively <.828 and <.001. The cutoff holds for every tuple when w≥16, since n/ℓ²≥2∏_{i=3}^w q_i (sorted distinct primes, since p≥2 and q₂≥ℓ). At w=16 the latter product at minimum primes is 10863052825730014910>9895604649984000000=16 K². Adding another prime multiplies the minimum product by at least 59, versus factor 16(w+1)/w<18 for wK². This covers all w≥16 analytically.

## 4. Generalized weighted interval gate for the finite residual

For 7≤w≤15, n<9K²ℓ², the early gate may cover only k≤J<K−1. For lo≤k≤hi<D/2, apply the weighted entropy proof of [squarefree §5](all-squarefree-lc-agent16.md) to the exactly-occupied ordinary light subsets, with s'=s−1 eligible pairs and cuts ε=1/t, t∈{8,6,5,4,3}. The ordinary branch counts are ≤2^s'; f_k includes all branches, including the clique, and ≥1. Near deficits z≤D/t have d≥(t−1)D/t, so the negative-association occupancy caps are
    u_j=min(1,t(hi+1)b_j/((t−1)D)).
The entropy moment bounds are
    a=Σ log(1+u_j exp(−lo δ_j/(10D))),
    b=Σ log(1+(9/2)u_j exp(−lo δ_j/D)),
    A=a²+2a+2, B'=b²+2b+2.
Upper bounds on a,b suffice. The derivation is identical to the squarefree theorem: use deficit exponential moment γ=9/10, required-count moment λ=3/2, the latter with exp(λ)<9/2; integrate the clipped exponential tails. Every branch (including the one-clique branch) has ≤s' required blocks, so f_k≥(1−s'/(k+1)) f_(k+1). The near normalized first and pair terms are bounded by
    50t hi D² A/[81(D−hi)((t−1)D−t hi+t)lo²],
    2B'/[9(lo+1−s')].
For far z>D/t, (z−2)/(D−2)≥1/(t+1) since D≥2t²; the forbidden-point bound and ln2<7/10 give at most
    hi·2^(s'−floor(10(lo−1)/(7(t+1)))),
and the far pair term is bounded by
    [s'²/(2(lo+1))]·2^(s'−floor(10(lo+1)/(7t))).
Add the clique contribution c/D. For any cut t, sum ≤10/21 certifies the whole interval; otherwise bisect. The exact replay uses the same upward fixed-point rational exponent and log tangent bounds of the squarefree proof (S=2^32), and tries these five cuts. No orientation enumeration and no coefficient expansion.

## 5. Exhaustive finite replay and arithmetic

C=9K². Sorted distinct primes q₁<...<q_w, squared position rep arbitrary. Since n/q₁²≥2∏_{i=3}^w q_i and ≥q₁^(w−1), the largest prime is less than C divided by twice the product of minimum primes in positions 3,...,w−1; the first-prime search stops at q₁^(w−1)≥C. Enumerate sorted tuples separately for each rep, prune only when the partial product times the current prime to the remaining sum of exponents reaches the cutoff. This covers every n<C q₁² exactly once. For each, the exact early gate either certifies through K−1 or bisection returns a tested successful J; check the remaining low interval [J+1,K−1] by §4, with no gaps. All D/2>K by the minimum bounds.

The largest possible least primes for w=7,...,15 are bounded respectively by 11,7,5,5,3,3,2,2,2: use n/q₁²≥∏_{i=2}^w q_i and the product of the next w−1 primes after the next excluded least prime (13,11,7,7,5,5,3,3,3) exceeds C in each row. Thus all finite n<1.4·10^18<2^61. Prime recursion uses unsigned 128-bit intermediates, checks the final n before narrowing. A₁<2^77, A₂<2^125 (∏(1+1/q)<5 at ≤15 primes). The old edge-extension quadratic product is evaluated in 256-bit precision; the early-gate cubic and quartic products fit 256 bits because J<2^28, N<2^61. Other bootstrap terms fit 128 bits. The interval calculation has s'<24576, hi<2^28, D<2^61; all caps and rational exponent products fit 128 bits. Each fixed-point log bound is ≤.7S plus a few units for a, ≤1.711S for b (use x≤4.5 and tangent at 4), hence the moment scalars fit 64 bits. Final products fit 256 bits and (t−1)D−t hi+t fits 64 bits. Far dyadic products use 128-bit ceiling division or 1 scaled unit when denominator exceeds numerator. Exact acceptance criterion 21L≤10S. No floating-point numbers, no coefficient expansion.

Source [OneSquareAll16.cpp](../sims/OneSquareAll16.cpp), Git blob afcd20d737ba3aa07cd9bcaf364ee1451b1a43d2, SHA256 aabe9011263d3ba6a8c2dc02cb57e46288776a623bbd63ca64d0e0cf84ead6f9. Build `g++ -O3 -std=c++17 OneSquareAll16.cpp -o os16`, run `./os16` (optional w and zero-based squared position). Full output SHA256 ebfeba210c6572923fbbba01460b9d25d8a051b764c4ab54b34c41c726f60e86. Aggregated across squared positions:
| w | K | Sieve limit | Tuples | Early through K−1 | Residual | Interval nodes | Split nodes | Failures | Minimum J in residual | Max accepted scaled L |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|7|4000|14386|350693|336437|14256|15816|780|0|325|2039789440|
|8|12000|7616|255819|248179|7640|8012|186|0|1548|2044031167|
|9|48000|6414|298261|291987|6274|6378|52|0|7998|2031406562|
|10|192000|4462|240324|237065|3259|3267|4|0|46365|1992368357|
|11|768000|2462|127903|126944|959|959|0|0|274135|951125632|
|12|3072000|1271|41517|41400|117|117|0|0|1761363|186947100|
|13|12288000|550|7066|7064|2|2|0|0|11757800|34798798|
|14|49152000|215|434|434|0|0|0|0|—|0|
|15|196608000|80|2|2|0|0|0|0|—|0|

Totals 1,322,019 finite tuples, 32,507 residual low intervals, 34,551 interval nodes, 1,022 splits, zero failures. Together with §§2–3 and prior Ω≤7, this proves all one-square moduli. The next frontier includes multiple non-singleton prime exponents and the general square case.