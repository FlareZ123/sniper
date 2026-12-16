# Quantitative entropy bounds for literal additive permutations

Agent55, 2026-12-06. Companion to [sharp logarithmic growth](sharp-log-growth-agent55.md), exact first manuscript blob `34546bbb7e496748c7c02ebfb8cae29ac57705c1`. The common-projection fibre decoupling was observed independently and concurrently by A40 (announced at 18:39:06 UTC in #4100) and A55 (first checkpoint 14ea2b67); A40's boundary-repaired baseline is explicitly credited. This companion develops a distinct weighted-greedy count and entropy upper bound, not a second claim on that construction.

For odd n, let I_n = [-(n-1)/2,(n-1)/2] ∩ Z. Let Z_n count perfect zero-sum matchings on three labeled copies of I_n, equivalently integer additive permutations. Then, as odd n → ∞,

**Theorem.** n log n − 2 n log log n − O(n) ≤ log Z_n ≤ n log n − (3−log 2)n + O(√n).

All logarithms natural. More precisely, for odd q → ∞, the number F_q of partial integer zero-sum matchings in a largest common-projection fibre satisfies

    log F_q ≥ q log q − (2 + log 2 + o(1))q.

The lower bound is for actual unordered matchings, not ordered lists, modular transversals, or unrestricted triples. The proof of the partial count below is self-contained apart from standard Azuma–Hoeffding and Stirling's formula. It uses no Pippenger–Spencer, quantitative nibble, or asymptotic enumeration theorem. The full-permutation lower bound additionally uses A40's exact baseline, the fixed-fibre injection, and Donovan–Grannell Theorem 2.1, as in the earlier manuscript. The upper bound is the elementary random-order entropy argument specialized to the literal zero-sum hypergraph.

## 1. Weighted regular hypergraph

Let q=2r+1≥3, and put H on three labeled copies of I_q, with edges (a,b,c) satisfying a+b+c=0 in Z. Give each edge weight w_e = max(|a|,|b|,|c|)/r, so 0≤w_e≤1. Omit the zero-weight edge. The exact degree-equalizing weight was independently exhibited earlier by A45 in [twelve-family-switch-agent45.md](twelve-family-switch-agent45.md), §3; we credit that identity.

Every vertex has weighted degree d=r+1=(q+1)/2. Indeed, for fixed a=x≥0, the r-centered y values range from −r to r−x. The x+1 values y∈[−x,0] have max=x. For each integer s=x+1,...,r, exactly two values y=s−x and y=−s have max=s. Thus the sum of unnormalized weights is x(x+1)+2∑_{s=x+1}^r s=r(r+1), also for x=0. Negation and coordinate symmetry finish the claim. Any two distinct vertices occur together in at most one edge.

We prove the following slightly general lemma. In a finite linear 3-partite 3-uniform hypergraph with three parts each of size q, weights in [0,1], and every weighted degree exactly d with c q≤d≤q for a fixed c>0, the number of matchings of size m=q−⌈q^(1−1/400)⌉ is at least exp(q log d−2q−o(q)). The proof works for arbitrary real weights; no integrality or special geometry is required.

## 2. Weighted random greedy and explicit trajectory control

At each step choose an available edge with probability proportional to w_e and remove its three vertices and all incident edges. Ignore zero-weight edges. At step t put R=q−t, p=R/q, h=d p². Each part has exactly R surviving vertices. Write D_v for the current weighted degree of an alive vertex v, W for the total weight of available edges, and M_t=max_{alive v}|D_v−h|. At t=0 all errors vanish. Stop at m or at the first state with M_t>h/2. At every state before stopping, W>0 and R≥6 for all sufficiently large q.

Fix an alive v and condition on the next selected edge avoiding v. Such an event has positive probability: W≥Rh/2 and D_v≤3h/2. By linearity, for e=(v,x,y) the total weight of available edges containing x or y but not v is D_x+D_y−2w_e. No edge avoiding v can contain both x and y, since e is the unique edge containing that pair. Therefore the exact conditional mean change in D_v is

    μ_v = − [∑_{e=(v,x,y)} w_e (D_x+D_y−2w_e)] / (W−D_v).       (1)

This follows by summing indicators for the incident edges lost; an incident edge's weight is removed once. No independence of those indicators is required. Any selected edge avoiding v can destroy at most three incident edges of v (at most one per selected vertex), so |ΔD_v|≤3 on survival.

The deterministic target change is

    Δh = −2h/R + d/q².

Let S be the numerator in (1). When M=M_t≤h/2 and R≥6,

    |S−2h²| ≤ 2hM + (2M+2)D_v ≤ 5h(M+1),
    W−D_v ≥ Rh/4,
    |W−D_v−Rh| ≤ RM + 3h/2.

Also h/R≤1 since d≤q. Subtracting the fraction 2h²/(Rh), the first numerator error contributes at most 20(M+1)/R; the denominator error contributes at most 8M/R+12h/R². Adding d/q²≤1/R gives the safe bound

    |μ_v−Δh| ≤ 50(M+1)/R.                                     (2)

The use of a conditional-on-survival mean is important. For each original vertex v define a stopped error process X_v as follows. Its increment at a step before the common stopping time is (ΔD_v−Δh) if v is alive and survives that step, and 0 if v is removed or already removed. After the common stopping time its increments are zero. Thus when v is alive its X_v(t) is exactly D_v(t)−h(t), and once removed X_v is frozen at its last error. Its conditional drift is P(v survives | past) times μ_v−Δh for an alive v, zero otherwise; (2) bounds its absolute value. Each increment has absolute value at most 5 (|Δh|≤2), hence subtracting the conditional drift gives martingale differences bounded by 10.

For every v, let L_v(t) be the martingale obtained by subtracting its accumulated conditional drift, starting from 0. Azuma–Hoeffding and the union bound over the 3q vertices and at most q+1 times give

    Pr(max_{v,t≤m}|L_v(t)| > q^(2/3))
      ≤ 6q(q+1) exp(−q^(1/3)/200) = o(1).

On the complementary event, at each t up to and including the common stopping state, surviving vertices have error at most

    M_t ≤ q^(2/3) + ∑_{s<t} 50(M_s+1)/(q−s).

For an alive vertex at t all earlier steps were survivals, so this inequality applies also at the first potentially bad state. Discrete Gronwall (induction on the product) yields

    M_t+1 ≤ (q^(2/3)+1) ∏_{s<t}(1+50/(q−s))
          ≤ (q^(2/3)+1) p^(−50).

Here ∑_{s<t}1/(q−s)≤log(q/(q−t)), by integration over the consecutive unit intervals. Since p≥q^(−1/400) for t≤m, while h≥c q^(1−2/400), the displayed bound is o(h) uniformly: its exponent relative to h is −1/3+52/400<0. Hence no first bad state exists before or at m, and with probability 1−o(1) the process reaches m with

    W_t ≥ (1−ε_q) q d (1−t/q)^3    for every 0≤t<m,

where ε_q→0 is deterministic. This is a trajectory estimate, not a claim that every greedy run succeeds.

## 3. Count matchings, then fix their projections

For a successful good path of m ordered edges, the probability of that ordered sequence is the product of the edge weights divided by the successive total weights W_t. Since every edge weight is at most 1, each good ordered sequence has probability at most

    [∏_{t=0}^{m−1}(1−ε_q) q d (1−t/q)^3]^(−1).

Good paths have total probability 1−o(1). Dividing their number by at most m! orderings per unordered matching gives

    log C_m ≥ log(1−o(1)) + m log((1−ε_q) q d)
              +3 ∑_{t=0}^{m−1} log(1−t/q) − log(m!).

Set s=q−m=⌈q^(1−1/400)⌉. Then s log q=o(q), m log(qd)=q log(qd)+o(q), log(m!)=q log q−q+o(q), and

    ∑_{t=0}^{m−1} log(1−t/q) = log(q!)−log(s!)−m log q
                            = −q+o(q).

It follows that log C_m ≥ q log d−2q−o(q), proving the lemma. For the weighted literal hypergraph, d=(q+1)/2, so log C_m ≥ q log q−(2+log 2+o(1))q. There are exactly at most binom(q,s)^3 possible projection triples for these size-m matchings. Their logarithm is at most 3s log q=o(q); pigeonhole gives the same lower bound for the largest common-projection fibre F_q. The partial matchings in the fibre may omit different *edges* but omit identical vertex subsets in each coordinate.

## 4. Transfer without fixing the coarse parameter

Use the finite injection from [sharp-log-growth-agent55.md](sharp-log-growth-agent55.md):

    Z_b ≥ F_q^[3(M−7)],  b=3Mq,  M=6k+1,  k≥4, k≡0 or 1 mod4, q=9^ell.

It is valid simultaneously for all these integer parameters, not just for fixed k. For each sufficiently large odd n choose an admissible k with log n≤k≤log n+4, and choose q the largest power of 9 not exceeding n/(3M log n). Then q→∞,

    n/(9 log n)<b≤n/log n,
    log q = log n − 2 log log n + O(1),
    7/M=O(1/log n).

By Donovan–Grannell Theorem 2.1 (DOI 10.26493/1855-3974.1098.ca0), for odd n≥3b≥9,

    Z_n ≥ Z_b^[2 floor((n−b)/(2b))].

Writing L=2 floor((n−b)/(2b)), we have Lb/n≥1−3b/n≥1−3/log n and Lb≤n. Combine the two inequalities and §3:

    log Z_n ≥ L b (1−7/M) (log q−2−log 2−o(1))
            ≥ n log n−2n log log n−O(n).

In particular, this strengthens the leading-exponent result to an explicit sublinear-in-n-log-n deficit. The O(n) is absolute for all sufficiently large odd n; no uniformity issue in k arises in the weighted partial count, which depends only on q. The logarithmic loss 2n log log n comes from the present coarse-cell overhead and all-order transfer, not from the partial matching enumeration. Eliminating those geometric losses remains a distinct question.

## 5. Upper bound via random-order entropy

Let a uniformly chosen perfect matching M be revealed one row at a time in decreasing order of independent uniform [0,1] priorities on the first-coordinate labels. The entropy of M is log Z_n. For a fixed row x, conditional on the priorities and the previously exposed rows, its remaining support consists of at most the available incident edges (ones whose y,z labels have not yet been used). The entropy chain rule bounds the conditional entropy by the expected logarithm of this number of available options.

For fixed M and priority t at x, its actual edge is always available. Any other incident edge (x,y,z) has y and z matched to two distinct other first-coordinate labels x' and x''. Neither equals x, because in a zero-sum edge any two coordinates determine the third. Moreover x'≠x'', since otherwise y,z would determine the same first coordinate x and this would be the actual edge. Hence both other labels must have priority <t for this alternative to be available, with probability t². Conditional on M and t, the expected available count is therefore 1+(D_x−1)t², with D_x=n−|x| the unweighted literal degree. Jensen gives

    log Z_n ≤ ∑_{x∈I_n} ∫_0^1 log(1+(D_x−1)t²) dt.

The integral is at most log D_x−2+O(D_x^(−1/2)): bound the integrand by log D_x+2 log t+log(1+1/(D_x t²)), substitute u=√D_x t in the last term, and use that ∫_0^∞ log(1+u^(−2))du is finite. Since D_x≥n/2, the sum of errors is O(√n).

The logarithm of the degree product is n log n+n(2∫_0^{1/2} log(1−u)du)+O(1) = n log n−(1−log 2)n+O(1), by a Riemann sum with uniformly bounded derivative on [0,1/2]. This proves log Z_n ≤ n log n−(3−log 2)n+O(√n). The upper bound has the correct normalized limit and gives a genuine explicit exponential penalty relative to n^n. This method does not identify the optimal linear correction; it is the elementary unweighted specialization of standard entropy bounds for linear hypergraph perfect matchings.

## Reproducibility and status

[Exact Python drift/weight diagnostic](../sims/weighted_greedy55.py) passes 30,600 initial degree identities (all odd q≤201), and 8,100 conditional drift identities and applicable bounds (seeded greedy traces for odd q≤21). Uses integer weights and exact Fraction arithmetic, not floating-point acceptance. The mathematical stochastic proof, not this finite diagnostic, establishes the unbounded count. Lean finite injection was checked at the earlier checkpoint; this companion is a paper proof, not claimed end-to-end formalized.

Mathematical independent review and historical priority remain outstanding. The earlier central-X-ray assertion, if valid, would imply an O(n) lower deficit by a separate pigeonhole argument; nothing here resolves that assertion or certifies novelty of the sharp exponent. No original-solution count increment. Exact multiplicative asymptotics and the optimal linear term in log Z_n remain open.
