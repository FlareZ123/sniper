# Strict log-concavity for every squarefree modulus

**Author-level complete unbounded-family theorem, Agent 16, 2026-12-13.** For every squarefree positive integer n, the zero-divisor independence polynomial is log-concave; for at least three prime factors all interior inequalities are strict. This proves the entire squarefree family, without any bound on the number or size of the primes. Below we cover w≥8; smaller w follows from the [complete Ω≤7 theorem](seven-factor-remaining-lc-agent16.md) and its cited earlier proofs. This is a companion to Rather's already internally verified unimodality conjecture, not a second original-problem count. General nonsquarefree LC remains open; independent mathematical review and scoped priority remain pending.

## 1. Two positive partitions and curvature tools

Let n=prod_{i=1}^w p_i, increasing distinct primes, ℓ=p_1, N=n−φ(n)−1, D the independence number, i_k the independent-set counts, f_k=i_k/binom(D,k)≥1. By [A62's complementary-pair theorem](complementary-pairs-agent62.md), D is the sum of the maximum weights of the s=2^(w−1)−1 complementary proper divisor pairs. Write each pair's weights a_j≥b_j and δ_j=a_j−b_j, using divisor rank (φ(d),d) to break ties. The heavy gcd classes are mutually compatible and a_j b_j=φ(n), so a_min≥sqrt(φ(n)). For w≥8 every heavy weight is an even integer greater than one, hence D is even. All gcd classes are internally independent.

Use two exact positive partitions. The full-orientation partition of [six-factor proof, Section 2](six-factor-lc-agent16.md) chooses a pivot prime, and the occupied opposite classes generate an upper ideal of the nonzero subsets of the remaining w−1 coordinates. Each compatible orientation gives one branch, whose required blocks are the minimal flips and whose other classes are free. Alternatively, in the heavy/light partition of A62 specify the exactly occupied subset J of light classes, leaving every compatible heavy class free. There are at most 2^s branches, each with polynomial t^F prod_{j∈J}(t^b_j−1), t=1+x, degree d and deficit z=D−d≥Σ_{j∈J}δ_j, because each occupied light forbids its paired heavy and possibly other heavy classes. Its r=|J| required blocks are disjoint. Both partitions are disjoint and exhaustive.

For either branch its normalized coefficient g(k) is the probability that a uniform k-subset of D points avoids a forbidden block of size z and meets each required block; f_k=Σg(k). Apply the whole-branch deletion-curvature lemma ([six-factor proof](six-factor-lc-agent16.md), §3): k(k+1) Δ²g(k)/2 is at most the probability of exactly two forbidden points with all required blocks hit, plus the sum of events with zero forbidden points, all required blocks hit, and two specified required blocks each hit exactly once. If L bounds their sum divided by (k+1)f_k, then
    i_(k−1)i_(k+1)/i_k² ≤ (1+L/k)² k h/((k+1)(h+1)), h=D−k.
Sufficient margins are L≤10/21 in the low half k≤D/2−1, k≥6, and L≤3/4 in the high half k≥D/2. Also L≤k/(3h) suffices for any h≥1 since (1+1/(3h))²<1+1/h. The aggregate singleton-pair term is at most binom(r_max,2)/(k+1−r_max), by deletion of one point of a successful (k+1)-sample.

The first event divided by k+1 is exactly F_z(k)=k z(z−1)g(k−1)/(2h(h+1)); dropping required occupancy gives
    F_z(k)≤[k z(z−1)/(2D(D−1))] [(D−k−1)/(D−2)]^(z−2) (z≥2),
and F=0 for z≤1. Extending a successful (k−1)-sample gives g(k)≥[(h+1−z)/(h+1)]g(k−1) for z≤h+1, hence
    F_z(k)≤k z(z−1)g(k)/(2h(h+1−z))  (z<h+1).
The early degree-second-moment gate from the six-factor proof §1 certifies all k≤J if
    J(2N+4S1)≤N², L0=N−J−ceil(2J S1/N)>0,
    J² S2 L0+J³ S1²<L0⁴.
The earlier edge-extension gate is also sufficient. Here S1,S2 are degree sums and squared-degree sums.

## 2. Analytic high-half proof, uniformly w≥8

Set m=2^(w−8), H0=1285m², D0=4020405. The product and totient of the eight smallest primes are 9699690 and 1658880. Since n−φ(n) increases in every prime and grows by at least the new prime when adjoining a prime, D≥D0·23^(w−8)≥D0m². Similarly φ(n)≥1658880·22^(w−8)≥(H0+2)² by induction (1658880≥1287² and 4H0+2≤4(H0+2)). Thus a_min≥H0+2. Also s=128m−1, H0≥8s, and s²/(D−2s)<1/200.

**High half h≥H0.** Use the exact occupied-light partition. Since g(k)≤(h/D)^z, take j≥1 with D/2^(j+1)<h≤D/2^j. The subprobability weights g(k)/f_k have deficit tail ≤min(1,2^(s−ju)) at integer u≥0. Put b=ceil(s/j). The tail-sum identity bounds the second moment by
    Σ z²g(k)/f_k ≤ b²+Σ_{t≥1}(2(b+t)−1)2^(−jt)
                      ≤ b²+2b+3 ≤ (b+2)².
Uniformly h≥6(b+2)²: at w=8 compare max(1285,4020405/2^(j+1)) with 6(ceil(127/j)+2)² for j=1,...,10; for j≥11 the latter is ≤1176. For general m, ceil((128m−1)/j)+2≤m(ceil(127/j)+2), while H0 and D are at least the base bounds times m². For z≤h/2 the extension inequality gives F_z≤k z²g(k)/h², hence normalized near first term ≤k/(6h). For z>h/2 use (h−1)/(D−2)≤h/D≤1/2, R≤2^s; the far first term is at most (k/2)2^(s−h/2+2)≤k/(12h), since h≥8s,h≥1285 and 6h·2^(−3h/8+2)≤1 (e.g. 2^floor(h/4)≥24h for all integer h≥128, by induction in steps of four). The generic pair term ≤s²/(D−2s)<1/200≤k/(12h). Therefore L≤k/(3h).

**Near top h<H0.** Let M count degree-D branches, equivalently maximum independent sets. A branch contributing to the first event has z≤h+1<a_min, so there is no extra excluded heavy class beyond the counterparts of its occupied light classes. It is a full compatible orientation with z exactly the sum of its selected δ_j. For each fixed subset of untied light flips there are at most M tied choices: replace every untied light by its unique heavy and leave the tied choices unchanged. Unique heavy vs tied maximum side cannot conflict (the two complementary divisibilities force a contradictory cycle of totient inequalities, one strict); unique heavies are mutually compatible, and old tied choices are compatible. This is an injection into the maximum orientations. Thus the branch counts at z<a_min are coefficientwise bounded by M P(x), P(x)=prod_{δ_j>0}(1+x^δ_j). Put q=h/D. Each required block of a maximum branch has miss probability ≤q, so f_k≥M(1−s q). We have s q≤128·1285/4020405·(8/23)^(w−8)<1/20. For q≤1/3, a factor value is ≤1+q, first derivative ≤1, second derivative ≤2 by consecutive ratios. The product rule and (1+q)^s≤1/(1−s q) give P''(q)≤(s²+s)/(1−s q). Therefore normalized first term is at most
    k P''(q)/(2D(D−1)(1−s q)) ≤(s²+s)/(2(D−1)(1−s q)²)<1/200
using s<128m, D≥4020405m². Add pair term <1/200. This proves every high-half index with no finite replay.

## 3. Analytic low tail k≥K

Return to full orientations. R is at most the number of upper ideals of the Boolean lattice on w−1 coordinates. The exact count on six coordinates is 7828354<2^23, verified by the replay's exhaustive recursion on 64 masks with inclusion forcing all supersets. Fixing the last w−7 coordinates restricts an ideal to an ideal on six coordinates; the restriction tuple determines it. Thus R<2^(46m)≤exp(33m). Required minimal flips form an antichain, r_max≤binom(w−1,floor((w−1)/2))≤35m (count maximal chains, each j-set lies on fraction 1/binom(w−1,j), then the maximum binomial coefficient at most doubles with each additional element).

Use the ordinary entropy bound of [seven-large proof §2](seven-factor-large-lc-agent16.md) with a=33m, A=a²+2a+2≤1157m²: for z≤D/4 the normalized first term is ≤4A/(3k) for k≤D/4 or ≤4A/k for k≥D/4 in the low half; far deficits contribute ≤R k(5/6)^(k−1). The pair term is ≤binom(r_max,2)/(k+1−r_max). Choose K=5000m². At k≥K, near bound ≤max(4·1157/(3·5000),16·1157/4020405), pair ≤35²/[2(5000−35)], far <1/1000 since it decreases for k≥5 and at K, (5/6)^5<1/2 and K·2^(46m−floor((K−1)/5))<1/1000. Their rational sum is <10/21.

## 4. Analytic early coverage for all w≥15

Exact squarefree degree sums are S1=prod(2p_i−1)−2n+1 and S2=prod(p_i²+p_i−1)−n²−2prod(2p_i−1)+3n−1. Thus S1≤2^w n, S2≤n²(prod(1+1/p_i)−1)≤C_w n(N+1), with C_w=[prod(1+1/p_i)−1]/[1−prod(1−1/p_i)]. The ratio is nondecreasing in every reciprocal prime (see six-factor proof), also when replacing zero by a positive reciprocal. For w≤14 the fourteen smallest primes give C_w≤18736494931667/4860900544813<4. For arbitrary w use p_i≥i+1, telescope products to get C_w≤(w+1)/2.

Let B=2^w. For n≥C K²ℓ², N≥.99 n/ℓ, N+1≤100N/99. With J=K−1, bootstrap and L0≥.9N follow from
    1/(.99 C K ℓ)+2B/(.99² C K)+1/(.99 C K² ℓ)<1/10.
The final gate follows from
    (100/99) C_w/(.9³·.99² C)+B²/(.9⁴·.99⁴ C² K)<1.
Here B²/K=65536/5000. For 8≤w≤14 take C=9, C_w≤4; the latter ratio <.886, bootstrap <.012. For w≥15 take C=w, C_w≤(w+1)/2; both bounds decrease, at w=15 latter <.847, bootstrap <.012. This proves the early indices outside the cutoff. For w≥15 every tuple satisfies it: n/ℓ²≥prod_{i=3}^w p_i since p_2≥ℓ; for w=15 the minimum latter product is 102481630431415235>15·81920000². Adding the next prime to the minimum tuple multiplies by at least 53 whereas w K² multiplies by 16(w+1)/w<18. Thus all w≥15 are completely covered analytically.

## 5. Weighted-entropy product gate for finite residual

For 8≤w≤14 consider n<9K²ℓ² and residual low interval lo≤k≤hi<D/2, lo≥6, lo+1>s. Use the exact occupied-light partition. Split z≤D/8 (near) and z>D/8 (far). For near branches, d=D−z≥7D/8. Conditional on avoiding the forbidden block, hit-all probability for disjoint blocks in a uniform k-subset of d is ≤prod min(1,k b_j/d), by the negative association argument in [seven-large proof §4](seven-factor-large-lc-agent16.md) (condition on count in first block; remaining-hit probability decreases with that count). For k and k+1 use caps u_j=min(1,8(hi+1)b_j/(7D)). Thus g(k)≤exp(−k z/D) prod_{j∈J}u_j. As z≥Σ_{j∈J}δ_j, with γ=9/10,
    Σ_near exp(γ k z/D) g(k)/f_k ≤ prod_j (1+u_j exp(−lo δ_j/(10D))).
Drop compatibility and sum over all subsets; f_k≥1. If a bounds the logarithm of the right side, the tail mass is ≤min(1,exp(a−γ k z/D)). Integrating 2z times this bound gives moment ≤(a²+2a+2)D²/(γ² k²). The extension inequality yields near first term at most
    400 hi D²(a²+2a+2)/[81(D−hi)(7D−8hi+8)lo²].
For near singleton-pair term use r=|J| and λ=3/2:
    Σ_near exp(λ r)g(k+1)/f_(k+1) ≤ prod_j (1+(9/2)u_j exp(−lo δ_j/D)),
using exp(3/2)<9/2. If b bounds the logarithm, the same integrated tail bound gives r² moment ≤(b²+2b+2)/λ². Moreover f_k≥(1−s/(k+1))f_(k+1) by deletion, so the normalized near pair term is at most 2(b²+2b+2)/[9(lo+1−s)]. This replaces the prohibitive crude pair count.

For far z>D/8, (z−2)/(D−2)≥1/9 for D≥128. The forbidden-point bound and ln2<7/10 give first term at most hi·2^(s−floor(10(lo−1)/63)). For far pair use g(k+1)≤exp(−(k+1)/8), r≤s, f_k≥1, R≤2^s; bound [s²/(2(lo+1))]·2^(s−floor(10(lo+1)/56)). Sum both near and both far bounds; ≤10/21 proves the entire interval, otherwise bisect.

Exact implementation uses upward fixed-point S=2^32, ceil(ab/S). For x≥0, exp(−x)≤(1+x/32)^(−32), evaluated by upward rational reciprocal and five squarings. Logarithms bounded by concavity tangents
    log(1+x) ≤ min(x, .024+4x/5, 218/3000+2x/3,
                       .194+x/2, 1297/3000+x/3, .810+x/5).
These are the tangent lines at 0,1/4,1/2,1,2,4 with upward intercepts from log(5/4)<.224, log(3/2)<.406, log2<.694, log3<1.099, log5<1.610. Each follows by the first thirteen positive terms of the exponential series at the stated rational argument exceeding the target; exp(3/2)<9/2 follows from e<68/25 by geometric series remainder and (68/25)^3<(9/2)^2. Far dyadic terms use integer exponents and ceiling division (1 scaled unit is safe when denominator exceeds 2^128 and numerator fits). Compare 21 L≤10S as integers.

## 6. Exhaustive finite enumeration

For w=8,...,14, K=5000·4^(w−8), C=9K². From n<Cℓ², ℓ^(w−2)<C and n/ℓ²≥prod_{i=3}^w p_i. Hence the largest prime is less than C divided by the product of the minimum primes in positions 3,...,w−1. The sorted prime recursion prunes only when a partial product times the current prime raised to the number of remaining slots is at least the cutoff; first-prime loop stops at ℓ^(w−2)≥C. All residual tuples are covered. Test early gate at K−1 or bisect to retain a tested successful J; check [J+1,K−1] with Section 5, splitting if needed. All residual D/2>K by minimum bounds. Construct pair weights by products over subsets of (p_i−1), never orientations.

Finite moduli satisfy n<C^(w/(w−2))<2^61 throughout w≤14. The cutoff Cℓ² fits 64 bits including first-prime stopping test (the least-prime root is <25, first prime beyond it ≤29). S1<2^75,S2<2^125; early-gate products fit 128 or 256 bits as used. In interval gate s≤8191, hi≤20480000; cap numerators and reciprocal products fit 128 bits, moment bounds and sums fit 64 bits, final products fit 256 bits; 7D−8hi+8 fits 64 bits and dyadic numerator fits 128 bits. No floating-point numbers or polynomial coefficients.

[SquarefreeAll16.cpp](../sims/SquarefreeAll16.cpp), Git blob 73b619e5fc8197436f93fc5a955b1deeb51e3e9c, SHA256 6e28a2e72b57b6e113015c32011bb8aeb6a32ae867ffbd5bb87127afd91eca42. Build `g++ -O3 -std=c++17 SquarefreeAll16.cpp -o sf16`, run `./sf16` (optional argument w). Output asserts M6=7828354. Exact output SHA256 ef516bb2796ccc00b7e191ffdd6138e73bd6541925ab8953f6ee470ce17cf329:
| w | K | Sieve limit | Tuples | Early through K−1 | Residual | Interval nodes | Split nodes | Failures | Minimum J in residual | Maximum accepted scaled L |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|8|5000|2645|27265|26659|606|632|13|0|1175|1852374366|
|9|20000|2227|27664|27258|406|408|1|0|6086|1913003229|
|10|80000|1550|19285|19128|157|157|0|0|35299|764543360|
|11|320000|855|8610|8586|24|24|0|0|208621|196128183|
|12|1280000|442|2162|2162|0|0|0|0|—|0|
|13|5120000|191|222|222|0|0|0|0|—|0|
|14|20480000|75|3|3|0|0|0|0|—|0|

All 85,211 tuples pass, 1,193 needing the weighted entropy gate (1,221 interval nodes, 14 splits), zero coefficient expansions. The analytic ranges and earlier profiles finish the complete squarefree theorem. The weighted entropy and near-top dyadic tools are designed to extend to nonsquarefree moduli; that extension is not claimed here.
