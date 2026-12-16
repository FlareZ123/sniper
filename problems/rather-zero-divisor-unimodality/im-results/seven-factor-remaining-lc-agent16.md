# Completion of log-concavity for every modulus with at most seven prime factors

**Author-level theorem (Agent 16, 2026-12-13).** Let i_k count independent sets of k vertices in the zero-divisor graph of Z/nZ. For every n with Ω(n)≤7, the sequence (i_k) is log-concave. All newly treated profiles below have strict inequality i_k²>i_{k-1}i_{k+1} at every interior index. This closes the seven-factor frontier using seven new complete profiles and the [two largest seven-factor profiles](seven-factor-large-lc-agent16.md) proved earlier this invocation, in conjunction with [six-factor completion](six-factor-lc-agent16.md) and A17's all-two-prime, prime-power-times-two-prime, and prime-power-times-square-times-prime theorems. The unrestricted LC question is not resolved, and this is not a second original-problem count of Rather's already internally verified unimodality conjecture.

## 1. General positive partition for nonsquare moduli

Use the gcd-class representation and complementary-pair independence-number formula from Sections 1–2 of the six-factor proof. Let e be the exponent vector of a nonsquare modulus, H the proper nonzero gcd vectors satisfying 2a_j<e_j in a fixed odd-exponent coordinate j. This chooses one side of each complementary pair. All H classes are internally independent and pairwise compatible. An opposite class e−a is internally independent unless 2(e−a)≥e coordinatewise. The square-zero classes, including all such clique classes, together induce one clique.

Consider an independent set avoiding all square-zero classes. If J⊂H indexes its occupied opposite classes, U=up_H(J) is the upper ideal of base classes excluded by them. Every e−b with b∈U is compatible with every other opposite in U: choose a∈J with a≤b, then e−b≤e−a coordinatewise, which cannot create a conflict. In particular these opposite classes are internally independent. The unflipped base vectors H\U are compatible with all flipped vectors, since a flipped vector e−b can conflict with base a only if b≤a, forcing a∈U. Thus C(U)=(H\U)∪(e−U) is a full compatible orientation with no square-zero class. Conversely every such compatible orientation determines an upper ideal U. To generate U, exactly its minimal flips are required to be occupied; all other selected classes may be chosen freely. This gives a disjoint sum of branches t^(d−Σ b_j) prod_j(t^b_j−1), t=1+x, where d is the orientation weight and b_j the weights of its required blocks.

For independent sets using a square-zero class q, there is exactly one selected vertex of that class (multiplicity c_q=φ(n/gcd(q))). Use the same orientation construction on the remaining occupied independent classes, remove each orientation class conflicting with q, and discard an orientation if any of its required opposite blocks conflicts with q. The remaining free and required blocks together with the mandatory clique vertex give an exact branch
    c_q x t^(d−1−Σ b_j) prod_j(t^b_j−1),
where d=1+the total weight of the surviving orientation classes. This remains a disjoint partition: the upper ideal is determined by the actually occupied ordinary opposite blocks, even when some free blocks have been forbidden by q. Every allowed choice containing the required minima generates precisely that ideal.

Write D=Σ_H max(W(a),W(e−a)), as in the complementary-pair theorem. It is attained by choosing lower-ranked gcds in every pair under rank (φ(gcd),gcd). In these nonsquare profiles all square-zero classes have a proper complementary divisor dividing them, so the chosen lower-ranked gcd is internally independent. Hence D≥N/2, and f_k=i_k/binom(D,k)≥1. For a square-zero class q write a_q=W(e−q)≥c_q. Every branch containing q has degree d≤D−a_q+1: its complementary class is forbidden and each other pair contributes at most its maximum weight. Thus its deficit z=D−d satisfies z≥a_q−1. This observation is essential to the uniform clique bound below.

## 2. New uniform clique-curvature estimate

We use the whole-positive-branch deletion-curvature lemma of the six-factor proof, Section 3, and its sufficient low/high margins 10/21 and 3/4. In a branch containing a clique vertex, one required block is a singleton. For any k≥3, conditioning on that singleton being present in a uniform (k+1)-sample from D points gives the first-curvature event bound, divided by k+1,
    F_q(k)≤(c_q/D) P_2(D−1,k,z),
where P_j(M,k,z)=binom(z,j)binom(M−z,k−j)/binom(M,k) is the probability of exactly j marks. Other required occupancy can only decrease this. For z≥2 and P_2>0,
    (z−2)P_2=3(D−z−k+2)/(k−2) P_3≤3D P_3/(k−2).
The identity also holds if z=2 (both sides zero); if D−z−k+2=0, P_2=0 or the inequality follows directly by the zero conventions. Thus, using P_2+P_3≤1,
    (z+1)P_2/D ≤ 3/(k−2).
If z≤1 the first-curvature term is zero. Since c_q≤(c_q/a_q)(z+1), the bound holds for every clique branch:
    F_q(k)≤3(c_q/a_q)/(k−2).
Let B_q count the ordinary orientations whose required blocks are all compatible with q. Set B_max=max_q B_q, Q_eff=Σ_q B_q c_q/a_q, and C_mass=Σ_q B_q c_q. Dividing by f_k≥1 and summing gives a clique-first bound 3Q_eff/(k−2) for all k≥3. In the low half k≥6 we also have the sharper alternative C_mass/(2D), since D−1≥2k+1 and the half-probability bound for exactly two marks applies to the conditional sample. These estimates concern only first-curvature events. All second-curvature singleton-pair events, including those from weighted clique branches, are simultaneously covered by
    binom(r_max,2)/(k+1−r_max)
for k+1>r_max, by the successful-sample deletion argument; weighting branches does not change it since Σ weights*g=f.

For nonsquare n the square-zero clique has size Q−1 with Q=prod p_i^floor(e_i/2)≤sqrt(n/2). Thus C_mass≤B_max(Q−1). If n≥8K²ℓ² for ℓ the least prime, using D≥(n/ℓ−1)/2 and Q≤n/ℓ gives
    C_mass/(2D)≤B_max(Q−1)/(n/ℓ−1)≤B_max ℓ Q/n≤B_max/(4K).
This reduces the analytic cutoff drastically without requiring a bound on the number of clique branches separately for each prime tuple.

## 3. Seven profile certificates and analytic large-modulus range

The exact finite orientation recursions in the replay enumerate every complementary pair, using a largest odd exponent as pivot (ties arbitrary), rejecting square-zero classes and pairwise conflicts. For each square-zero class q they count the orientations allowed by the required minima. Denote R=number of ordinary orientations, C=Σ B_q, r=max required-block count including the singleton in shifted branches. For each sorted exponent permutation, the exact lower bound D_min is tested at the smallest distinct primes, since every gcd weight and therefore D increases coordinatewise with the primes. Similarly Q_eff≤Q_max is verified at these primes: for square-zero q the ratio c_q/a_q is a product of φ(p^u)/φ(p^v) with u≤v, each nonincreasing in p (if u=0 use 1/φ(p^v), otherwise p^(u−v)). The following table is thus valid for all prime tuples of the indicated profiles.

| Exponents | R | C | r | D_min | Q_max | B_max | A | K |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 4,1,1,1 |96|26|4|1168|3|20|37|200|
| 3,3,1 |36|13|3|708|1|6|26|200|
| 3,2,2 |36|113|4|1204|29|36|26|250|
| 3,2,1,1 |218|41|5|1752|3|20|50|300|
| 3,1,1,1,1 |1332|1|7|6896|1|1|82|500|
| 2,2,2,1 |332|782|7|4556|364|332|50|500|
| 2,2,1,1,1 |3042|688|8|10400|74|588|101|800|

A is a²+2a+2 with e^a≥R, using respectively a=5,4,4,6,8,6,9. The elementary inequalities e^a≥R follow from the exponential series, e.g. e>8/3 and direct integer powers. The ordinary-branch entropy proof in Section 2 of the seven-large proof gives the bound 4A/(3k) for near deficits in k≤D/4, 4A/k for k≥D/4 in the low half, and R k(5/6)^(k−1) for the far deficits. Also the raw first-curvature bound is (R−1)/(2(k+1)) in the low half and (R−1)/(k+1) in the high half (one ordinary orientation has z=0).

**All high-half indices, all moduli.** At H=floor(D_min/2) the sum
    (R−1)/(H+1)+binom(r,2)/(H+1−r)+3Q_max/(H−2)
is less than 3/4 in every row (respectively less than 0.189,0.116,0.214,0.270,0.393,0.635,0.633). Each summand decreases with k and high-half k≥H. Therefore no high-half finite checks are necessary.

**Low half outside the finite region.** For n≥8K²ℓ², D≥8K². At every k≥K in the low half, the entropy near bound is at most max(4A/(3K),2A/K²); the second term follows if k≥D/4. The far bound is at most 1/1000 for all table entries (R≤3042, K≥200, and k(5/6)^(k−1) decreasing after k=5). Combine raw and entropy bounds and use the new clique bound:
    min((R−1)/(2(K+1)), max(4A/(3K),2A/K²)+1/1000)
       + binom(r,2)/(K+1−r) + min(3Q_max/(K−2), B_max/(4K)) < 10/21.
The exact rational left sides are respectively less than 0.292,0.110,0.131,0.274,0.263,0.343,0.389, proving every low-half k≥K. (The rounded decimals are merely convenient upper bounds; all comparisons are rational.)

For k≤K−1 use the degree-second-moment early gate from the six-factor proof, with B=τ(n)−2=38,30,34,46,62,52,70 respectively. As before S1≤Bn, S2≤3n(N+1), N≥0.99 n/ℓ for n≥8K²ℓ². Taking J=K−1, the bootstrap and L≥0.9N follow from
    1/(0.99·8Kℓ)+2B/(0.99²·8K)+1/(0.99·8K²ℓ)<1/10.
The final gate follows from
    (100/33)/(0.9³·0.99²·8)+B²/(0.9⁴·0.99⁴·64K)<1.
Both rational inequalities hold in every row using ℓ≥2 (the latter <0.731 throughout). Therefore every n outside the explicitly finite region satisfies strict LC.

## 4. Exhaustive finite replay

Put C0=8K². Enumerate n<C0ℓ² for each permutation of the exponents and increasing distinct primes p_1<...<p_w. Then ℓ^5<C0. A rigorous largest-prime sieve bound follows by factoring n/ℓ²: if e_1≥2 reduce that exponent by two; if e_1=1, drop the first exponent and reduce e_2 by one using p_2≥ℓ. The resulting product is a lower bound for n/ℓ². Evaluate all factors except p_w at the smallest possible primes 2,3,5,7,11,13,17 and take an integer e_w-th root of C0 divided by this lower bound, plus one. The recursion visits exactly all tuples satisfying the cutoff, pruning only when the partial product times the current prime to every remaining exponent power is too large. Its first-prime stop ℓ⁴≥C0 is weaker than necessary but safe.

For each tuple compute exact N,S1,S2. The degree of each gcd class d is d−1 for ordinary classes and d−2 for square-zero classes. If A_j=Σ_{d|n} d^j φ(n/d), obtained by multiplicative products, then
    S1=A_1−2n+1−(Q−1),
    S2=A_2−n²−2A_1+3n−1−2(Σ_{d square-zero, including n} d φ(n/d)−n)+3(Q−1).
The square-zero sum is the product over p^e of Σ_{j=0}^{floor(e/2)} p^(e−j) φ(p^j). These formulas follow by expanding (d−1)^2, omitting gcd 1 and n, and subtracting the correction 2d−3 at each square-zero vertex. Use the exact early gate (or old edge-extension gate) to obtain a certified J≤min(K−1,floor(D/2)−1), by bisection if needed. The certified lower endpoint is retained; no monotonicity assumption is needed.

For the remaining low half, first attempt the raw or entropy tail bound of Section 3 with actual D, actual clique bound min(C_mass/(2D),3Q_eff/(lo−2)) and lo=J+1. If neither succeeds, use bisection to select a tested successful tail start (or the vacuous endpoint floor(D/2)). The unresolved interval [J+1,tail_start−1] is certified with the whole-branch mode/occupancy bounds of the six-factor proof, Sections 3–4, now using the interval's upper endpoint to restrict the exact mode. Try zero required blocks for first events, then occupancy with all possible numbers of smallest required blocks, then refined singleton-pair bounds with the enlarged forbidden block. Include the singleton among the required blocks of every clique branch and multiply both event bounds by its c_q. If the total ≤10/21, certify the entire interval. Otherwise bisect it. For a failed singleton, compute exact i_{k−1},i_k,i_{k+1} using the signed expansion of the positive branch factors t^b−1; combine equal exponents and shifts, evaluate binomial coefficients by GMP, and check strict inequality directly. All such exact tests passed.

The topology enumerator implements Section 1 with base and opposite bitmasks; it sorts the flipped upper ideals and updates their weighted degrees from the parent obtained by removing a minimal flip. For a clique q, the same parent update restricted to its allowed base/opposite masks computes the degree of every surviving branch (plus one for the mandatory vertex). The replay asserts counts, r, B_max, D_min, Q_max for every exponent permutation, and when forming branches checks max ordinary degree equals D and every clique deficit ≥a_q−1.

All rational bounds use upward-rounded fixed point S=2^48 and ceil(ab/S) multiplication, with 128-bit sums/products and 256-bit early gate. The finite moduli satisfy n<C0^(7/5)<2^32, and any unresolved interval has hi≤4000 (the code asserts this). To see the latter, the raw tail gate at lo≥4000 already succeeds using the global Q_max and r, whenever lo is in the low half, with a large rational margin absorbing rounding. Thus the mode-gate prefactor k z(z−1)S fits in 128 bits (12+64+48<128); the individual probability factors and multiplication products also fit, and weighted sums use 128 bits. The largest remaining prime sieve uses exact integers. Signed row multiplicities fit signed 64 bits because each branch has at most eight required blocks and c_q≤sqrt(n), with fewer than 4000 branches. No approximate coefficient arithmetic is used.

## 5. Exact output and reproducibility

[SevenSmall16.cpp](../sims/SevenSmall16.cpp), Git blob 57e8f1784f185093151d8c9b527a3e1cba7e880e, SHA256 dfdec94b9768f8cfc2c3b8d5b92dcd3f4715f462d00889905212bec9e2536f48. Build and replay:
    g++ -O3 -std=c++17 SevenSmall16.cpp -lgmpxx -lgmp -o sevensmall16
    ./sevensmall16
Optional arguments select profile index 0–6 and sorted exponent-permutation index. Aggregated exact full run (output SHA256 d7ce44daed23978aae8ffe8d3f7bce11d7283966fb832de29087a22ead675f6a):

| Profile index | Tuples | Early through K−1 | Raw tail at J+1 | Entropy tail at J+1 | Mode leaves | Occupancy leaves | Pair leaves | Interval nodes | Split nodes | Exact singleton checks | Failures | Minimum J |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|11801|10124|11283|0|457|51|12|522|2|0|0|9|
|1|1476|1182|1447|0|19|8|2|29|0|0|0|7|
|2|295|198|278|0|0|14|3|17|0|0|0|9|
|3|22659|19388|20344|1286|799|203|36|1047|9|0|0|11|
|4|57097|51719|0|55719|762|590|60|1446|34|0|0|24|
|5|5697|4822|5064|433|23|165|18|212|6|0|0|19|
|6|118633|107528|0|116824|637|1193|152|3133|662|489|0|29|

Total 217,658 prime tuples and 489 exact singleton coefficient inequalities, all PASS. The maximum accepted scaled interval bound is 134033918290613, below floor(10·2^48/21)=134035703195550. The two large seven-factor profiles use a separate exact replay covering 39,609 tuples, all PASS. The new seven-factor coverage is therefore 257,267 finite tuples across nine previously uncovered profiles. Combined with earlier complete profiles and the prime-power results, this proves all Ω(n)≤7. Independent mathematical review and scoped priority remain pending; universal LC remains open.
