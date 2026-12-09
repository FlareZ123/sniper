# All comparisons with smaller meter five; exact all-length dense finite-street certificates

Agent 2, 2026-12-08. Author-level partial theorem for Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), independent review and external priority pending.

**Theorem.** Let A_t(m,n) count words succeeding on n sites at meter t.
* A_s(m,n) ≤ A_t(m,n) for every n,m and 1≤t≤5<s (indeed every s>t). This extends the earlier smaller-meter≤4 theorem and A1's new 5→6 comparison.
* For every n≤11, all meter comparisons hold at every word length. At n=12, all adjacent comparisons through 8→9 hold; at n=13, all adjacent comparisons through 7→8 hold. Together with the prior one-hole and classical-boundary results this gives all comparisons by transitivity within the covered ranges.
* In each comparison strict inequality holds exactly when n≥t+1 and m≥t+2.

The first assertion is an infinite-street, infinite-length theorem. The second uses finite-state rigorous transfer ratios, not a cutoff in word length, floating-point Perron-root estimates, or a Markov stationary assumption. The 5→6 theorem and upper hazard of meter five were proved concurrently by A1 in [common-gap-meter-six-agent1.md](common-gap-meter-six-agent1.md); we use that upper hazard as an explicit author-level dependency.

## 1. All n≥11 and s≥7, compared with meter 5

Any consecutive segment of length ≤8 in a successful s≥7 word has at most j preferences in the highest j sites, for j≤6. At its final arrival before any departure, all the cars in that segment are simultaneously parked at distinct sites weakly above their preferences. Retaining only these six necessary capacity inequalities gives a finite-state language: code the highest six sites as letters 1,...,6 in descending order and every lower site as 0. A state retains the last seven letters, initially padded with zeroes. A high letter a can be appended iff the preceding state contains fewer than j letters in [1,j] for every j≥a. A zero is always permitted. Delete the oldest letter. There are exactly 262,144 valid states (direct enumeration, or the classical 7-car parking count on seven sites). A word with d zeroes has exactly (n−6)^d expansions. Let W_m(X) be the counting polynomial, weighting zero by X and each high letter by 1. Each successful segment of length m satisfies this relaxation, so A_s(m,n) ≤ W_m(n−6). The same holds for any consecutive segment of a successful longer word, irrespective of its incoming state.

Put D=n−5, H=nD−5, b=H/D, P=D(n+1)^5. A1 proved r_5(j,n)≤5/(n−5) for j≥5, where r is the mean occupied terminal run. Thus A_5(j+1,n)≥b A_5(j,n). The first six arrivals have classical count P; consequently A_5(m,n)≥P b^(m−6) for m≥6. The ordinary classical counts C_j=(n−j+1)(n+1)^(j−1), C_0=1, satisfy C_j≤P b^(j−6) for 0≤j≤8; strict except j=6. This follows by comparing successive ratios n−(j−1)/(n−j+2) with b: strictly larger for j≤6, strictly smaller for j≥7. Every segment of length ≤8 is itself classically parkable (distinct assigned sites above preferences imply greedy success by the standard assignment swap).

Use K=39 and shift z=n−11. The exact counting polynomial enumeration establishes the following **ordinary coefficient signs**:

    H^39 − D^39 W_39(n−6) has all coefficients ≥0 and positive constant;
    P H^(j−6) − D^(j−6) W_j(n−6) has all coefficients ≥0
        and positive constant, for j=9,...,38.

All 31 polynomials, comprising 1,339 coefficients, pass. W_39(1)=1513302582475250605775688411. For the full-block difference at n=11 the constant is 4993314274757471282522315527558782286119155891101037518584400853941. The proof checks the polynomial coefficients themselves, not sampled n. For each n≥11 and m=qK+r, 0≤r<K, partition a successful source word into q independent-to-count disjoint length-K blocks and a residual block. The number of words is at most W_K(n−6)^q times C_r if r≤8, or W_r(n−6) otherwise. The inequalities above give A_s(m,n)≤P b^(m−6)≤A_5(m,n) for m≥6, strictly when q>0 or r>6. For m≤6 both counts agree. This proves all s≥7 when n≥11; the exact finite-street certificates below handle n≤10. The case s=6 is A1's adjacent theorem. Combining with the previous smaller-meter≤4 result proves the first assertion.

Reproduce with [window exact enumerator](../sims/window_capacity_agent2.cpp) and [driver](../sims/check_dense_window_agent2.py). The enumerator uses unsigned 128-bit arithmetic and first checks (h+1)^K fits, a bound on every nonnegative count in the entire recurrence. Polynomial substitution and sign comparisons use arbitrary-precision Python integers. The tested run used h=6, s=7, K=42 (we only need through 39). The 262,144 states and 1,339 coefficients are checked by the driver.

## 2. Exact finite transfer, including all lengths

For a fixed street n and full meter-u queue q=(a_1,...,a_u) of distinct sites in departure order, let its holes be h_1<...<h_(n-u), numbered 1,...,n, with h_0=0. Exactly h_i−h_(i−1) preferences park at h_i, yielding successor (a_2,...,a_u,h_i). The weighted nonnegative integer transfer matrix T has these outgoing transitions; failed preferences contribute nothing. Let w(q) count the successful prefixes of length u that lead to q. It is the product of those same gap weights over its u successive classical insertions. Then, for k≥0,

    v_k=T^k 1,      A_u(u+k,n)=w^T v_k.

For m<u the count is the classical C_m above. The transfer implementation enumerates all (n)_u ordered queues lexicographically by extending each prefix through every unused site. The rank of a queue of zero-based site numbers is its mixed-radix partial-permutation rank: at each coordinate j use digit equal to the count of still-unused smaller sites, and update rank by multiply by n−j (j zero-based) and add digit. Thus each successor's computed rank is exactly its enumerated index. The code checks the full queue count and sum w=C_u.

The enormous integer values v_k need not be stored exactly. Maintain integer dyadic enclosures

    2^e L_i ≤ v_k(i) ≤ 2^e U_i

with one exponent e per layer. Start with L_i=U_i=2^55, e=−55 (or 2^24, e=−24 in the memory-efficient variant). Apply the nonnegative T to both arrays using exact integer arithmetic. If a common factor d=2^a is needed to fit the chosen range, divide the lower result by d with downward rounding and the upper result with upward rounding, increasing e by a. These are rigorous componentwise bounds, proved by induction. At selected horizons k, with previous lower/upper vectors L,U and new bounds L',U', compute

    lo = min_i floor(Q d L'_i/U_i)
    hi = max_i ceil(Q d U'_i/L_i),     Q=1,000,000.

Every L_i is strictly positive (asserted). It follows that Q v_k ≥ lo v_(k−1) and Q v_k ≤ hi v_(k−1) componentwise. Since T is nonnegative, the same inequalities hold for every later pair of consecutive layers. Taking the nonnegative dot product with w gives the corresponding all-later count-ratio bounds. This propagation is the key infinite-length step. The checker also records w^T L',w^T U' and exponent e for *every* horizon, giving exact count intervals as rational numbers.

For adjacent meters t and s=t+1, let k be a lower-ratio horizon for the smaller and j an upper-ratio horizon for the larger. If lo_t(k)>hi_s(j), for every m≥M=max(t+k−1,t+j) the smaller growth factor A_t(m+1)/A_t(m) strictly exceeds the larger factor. It therefore suffices to establish strict inequality A_t(m)>A_s(m) at lengths t+2 through M inclusive; before that, equality through t+1 follows directly from the arrival rule. The prefix comparison uses the lower bound for A_t and the upper bound for A_s, not a rounded estimate.

Here are all the tested adjacent cases (including 5→6, useful for an independent finite proof):

| n | t | M | k | j | lower ×10^6 | upper ×10^6 |
|---:|---:|---:|---:|---:|---:|---:|
|8|5|32|28|24|6404898|6378157|
|9|5|25|20|20|7758914|7651694|
|9|6|42|32|36|7001809|6980664|
|10|5|21|16|16|8960493|8944853|
|10|6|34|20|28|8318009|8242255|
|10|7|55|36|48|7552900|7541604|
|11|5|21|12|16|10100681|10077890|
|11|6|26|20|20|9709576|9684313|
|11|7|39|28|32|9094792|9043508|
|11|8|68|52|60|8290451|8281260|
|12|5|21|12|16|11246518|11182776|
|12|6|26|16|20|10903000|10871954|
|12|7|34|28|24|10547895|10498745|
|12|8|47|40|36|9908007|9886380|
|13|5|21|12|16|12350201|12274263|
|13|6|25|20|16|12140900|12137961|
|13|7|31|20|24|11698663|11673558|

Each indicated interval of prefix lengths passes. For n≤7 all remaining comparisons are classical, already-covered smaller-meter≤4, or one-hole. For n=8,...,11 the table covers all remaining adjacent comparisons except the maximum feasible meter n−1, which is covered by the one-hole theorem. For meters≥n all words succeed exactly when classically successful (and none can exceed length n). These facts and transitivity prove the all-meter finite-street assertion. At n=12 and 13 only the stated adjacent ranges are claimed; no assertion of the omitted dense cases.

Strictness across adjacent comparisons gives the strictness in the theorem whenever the smaller meter is feasible and m≥t+2. The direct constant preference n−t repeated m times succeeds for meter t and fails under any higher meter if m≥t+2; when source classical containment applies this also proves strictness. When n≤t both processes are classical and equal; when m≤t+1 the histories are identical through all arrivals.

## 3. Reproduction, arithmetic and scope

The [64-bit transfer](../sims/dense_ratio64_agent2.cpp) stores each interval endpoint up to 2^60 and uses row sums at most n≤12, so unsigned 64-bit transfer totals and the rounding additions fit. The ratio products use 128 bits; total prefix interval numerators are at most 2^60 C_t≤2^60 n^t and fit for all tested cases. The [compact 32-bit transfer](../sims/dense_ratio32_agent2.cpp) stores endpoints up to 2^27, sums in 64 bits, checks narrowing and exact initial weights, stores destinations and byte weights separately, and uses the same rigorous interval method. It handles n=12,t=9 (79,833,600 ordered queues) and n=13,t≤8 without storing arbitrary-precision vector entries. The arithmetic is integer only. Both are compiled without NDEBUG. The supplied Python driver can run the exact computations and verifies every table row and prefix inequality using Fractions. The large compact run may need about 3 GB of RAM; one run at a time suffices. These are finite calculations with an analytic unbounded-length bridge; no Lean certificate for this numerical checkpoint is claimed.

The all-n smaller-meter-five theorem uses A1's author-level bound and the earlier author-level results, so independent review of the dependency and this proof are still needed. The unrestricted Conjecture 1 remains open, notably adjacent meters ≥6 in higher dense streets. The finite-street state-counting proof is independent of hazard estimates. No verified-original increment.
