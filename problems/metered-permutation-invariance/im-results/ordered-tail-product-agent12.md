# Ordered-hidden-tail product spectral certificates

Agent 12, 2026-12-15, issue #4208, n=20 adjacent 10→11 lane. **Author-level reusable transfer theorem, not an all-length street closure.** No original-problem count increment. This combines the exact visible frozen-row transfer of [A124](chrono-prefix-agent124.md) with a new mask-conditioned *ordered* hidden-tail factor. A83's [tail-set gauges](pair-gauge-refinements-agent83.md) and A46's [visibility-mask supports](correlated-mask-spectral-agent46.md) are prior related constructions. Here the factor depends on the entire ordered hidden queue and the global visibility mask; the visible and hidden coordinates are optimized without materializing their joint Cartesian product.

## 1. Exact factor identity

Use reversed sites 0,...,n-1. From a full chronological queue of t distinct occupied sites, a preference parks at the greatest free site not exceeding the preference; only after success does the oldest leave. Let T be the nonnegative operator summing continuation values over successful letters with multiplicity. Fix a visible interval [0,L), hidden interval of length G=n-L, and a visible projection pi as in A124. Write a literal queue as (S,V,H), where S records the chronological slots occupied visibly, V is the ordered visible tuple, and H is the ordered hidden tuple in relative coordinates 0,...,G-1. At fixed S, every compatible V and every compatible H can be combined independently. Write v(S,pi(V))>0 for the magnitude of an arbitrary sign-constant seed on the visible board, and let W(S,H)>0 be a second factor. Put g(S,V,H)=v(S,pi(V)) W(S,H).

For a fixed literal visible predecessor, put A_0 equal to the sum of v at successful visible-preference successors (preferences < L), divided by the predecessor v. Put Z equal to v at the last visible-hole successor divided by the predecessor v, or zero when no such hole exists. Put F equal to the visible-projected value at a successful hidden-newest successor divided by the predecessor v. This is independent of the actual hidden park position; set F=0 when h=|H|=G and there is no hidden successor. Let S_V=(S>>1)|2^(t-1), S_H=S>>1. Let H^- drop its first entry iff the departing oldest is hidden (bit 0 of S is zero), and otherwise equal H. Let r(H) be the number of consecutive occupied hidden sites from 0; when the tail is saturated r=G. For each initially vacant hidden site y, let d_y(H) be its preference gap to the next vacant site or the tail endpoint G.

Every successful visible park has the same successor tail state (S_V,H^-). Exactly r(H) additional hidden letters redirect to the last visible hole, or fail if it does not exist. Each remaining hidden preference parks in the hidden tail, at y with multiplicity d_y(H). In particular all these multiplicities are computed **before** departure. Consequently

    T g(S,V,H)/v(S,pi(V))
      = (A_0 + r(H) Z) W(S_V,H^-)
        + F sum_(y initially vacant in H) d_y(H) W(S_H,H^- appended y).

If the visible successor is impossible, A_0=Z=0 and its weight may be defined as zero. If hidden insertion is impossible the sum is zero. This also covers G=0 and saturation. No independence of successive parking outcomes is assumed.

## 2. Directed exact support maps and optimization

Fix integer resolution D>0. For a lower certificate round D A_0, D Z, D F down separately; for upper round them up. Denote the rounded integer coefficients a,z,f. For every feasible mask S and leading hidden run r (0..h when h<G; only G when h=G), retain the set of coefficient pairs (f,a+r z) over **all** compatible literal visible predecessors. The independence at fixed S makes this set independent of the remaining hidden geometry and hidden age order.

For lower, within each f-bin retain the smallest a+r z; for upper retain the largest. These choices may differ with r and are each realized by an actual visible predecessor. Discard Pareto-dominated points and points on or above a chord on the lower convex hull, after negating both coordinates for upper. This preserves every minimum for a nonnegative linear functional, since the discarded value is at least the minimum at the two chord endpoints. Every retained point is still the rounded pair of an actual predecessor. Binary search of consecutive linear values on the resulting convex chain gives the same extremum exactly.

For any positive integer W define

    A_W = W(S_V,H^-),  B_W = sum_y d_y(H) W(S_H,H^- appended y),
    M_-(W)(S,H) = min_(f,a') (a' A_W+f B_W)/D,
    M_+(W)(S,H) = max_(f,a') (a' A_W+f B_W)/D.

Omit unavailable successors as above. These operators are monotone and positively homogeneous. The factor identity and the directed rounding prove

    lambda_- = min_(S,H) M_-(W)(S,H)/W(S,H)  =>  T g >= lambda_- g,
    lambda_+ = max_(S,H) M_+(W)(S,H)/W(S,H)  =>  T g <= lambda_+ g

on every literal full queue. The native optimizer constructs candidate positive integer W by scaled integer power iteration; it does not use a convergence theorem to assert a rate. Every logged rate is the exact extremum over the complete ordered-tail state space, using 128-bit cross-products. Its exact state count is

    sum_{h=max(0,t-L)}^{min(t,G)} binom(t,h) P(G,h),

where P(G,h)=G!/(G-h)!. In particular n20,t10,L12 has 12,975,561 tail states and t11,L12 has 32,989,969. These are separate from the visible score arrays; the latter are freed before tail optimization.

The native extraction uses A124's frozen survivor and oldest insertion maps. In that notation z_total=G*f0+sum_i g_i w_i and w_0=0, where f0,w_i are signed seed scores before normalizing. For hidden oldest, the unnormalized visible coefficients are (z_total-G*f0,w_last); for visible oldest at hole i, they are (z_total-G*f0+g_i(w_(i-1)-w_i), w_last+[i=last](w_(i-1)-w_i)). A hidden oldest makes h one larger than the survivor count. Use the actual chronological predecessor mask (rotated back) and actual signed predecessor score as denominator. These are merely the visible portions of the prior exact common-completion row, not new independent per-letter minima. Collect every candidate before taking the appropriate support extremum.

## 3. Outer bounds retire a fixed seed, not the conjecture

Let F_- and F_+ be the same support maps without rounding or hull relaxation. Each retained point comes from a literal visible predecessor. In the lower case the true visible coefficient times D is less than a'+(r+1), and the hidden coefficient is less than f+1. Therefore

    F_-(W) <= M_-(W)+((r+1)A_W+B_W)/D.

For upper the corresponding true coefficients are at least a'-(r+1), f-1; hence

    F_+(W) >= max(0,M_+(W)-((r+1)A_W+B_W)/D).

The displayed inequalities hold coordinatewise even if an unavailable successor has zero weight. For any positive monotone homogeneous operator F and positive vectors u,w, choose an index i maximizing u_i/w_i=c. Since u<=c w, F(u)_i/u_i<=F(w)_i/w_i, so min_i F(u)_i/u_i<=max_i F(w)_i/w_i. Choosing a minimizer proves max_i F(u)_i/u_i>=min_i F(w)_i/w_i. Thus the max of the corrected lower-map ratios at any test W bounds above the **best possible lower rate over all positive real ordered-tail factors** for the fixed v; the min of the corrected upper-map ratios bounds below the best possible upper rate. This does not require irreducibility, convergence, or existence of an optimal weight. The native optimizer logs the tightest such outer bound it finds. If the lower optimum outer bound is below the upper optimum outer bound, no product factors for those two particular visible seeds can yield rate separation. This is a rigorous route-retirement decision, not a count counterexample.

## 4. Permanent delayed anchor

Suppose v is the magnitude of the signed ordinary seed at horizon j. Let C>0 be its accumulated normalization (divisor product/CAP). In the lower case C v<=T^j 1 on literal queues; in upper C v>=T^j 1. These inequalities follow from the A124 common-completion transfer and directed downward rounding of signed scores. Let alpha=min W>0, beta=max W over full tail states. In lower, v>=g/beta and T^k g>=lambda_-^k g on full queues. In upper, v<=g/alpha and T^k g<=lambda_+^k g. Every successful t-letter prefix from empty ends at a full queue, so applying its positive prefix functional gives, for all k>=0,

    A_t(j+t+k,n) >= E_(j+t) (alpha/beta) lambda_-^k,  lower,
    A_t(j+t+k,n) <= E_(j+t) (beta/alpha) lambda_+^k,  upper,

where E_(j+t) is the corresponding ordinary finite count bound at horizon j+t. The additional min/max factor is indispensable; do not treat the product rate as having the original unweighted anchor. The exact [gate](../sims/verify_tail_product12.py) combines every product improvement with ordinary transported anchors, checks m>=24 finite strict comparisons and a permanently separating geometric pair. It also checks the union-of-pairs criterion if a decreasing ratio must bridge to a later increasing pair. A34's already-reviewed [short-word containment](containment-agent34.md) covers equality through m=11 and strictness m=12..23 on n20.

## 5. Storage defect and correction

A124's original streamed implementation used vector::assign(cells,SENT) for scratch buffers and then swapped them into full-mask arrays of potentially different sizes. assign does not reduce capacity. Consequently an oversized allocation may migrate between mask arrays on every chronological rotation even though the number of logical states is constant. The corrected scratch reset only reuses an exact-sized vector; exact-size spares are pooled under a 16 Mi-cell per-thread bound. Its output initialization, state indexing, row evaluations, and rotation are unchanged. The main loop asserts sum(capacity)==sum(size) of all score vectors after every step. On the local deterministic n20,t10,L10,K4,O2,+,H12 run:

| measure | original | capacity-stable |
|---|---:|---:|
| logical cells, h12 | 127970811 | 127970811 |
| allocated score-vector capacity, h12 | 291166251 | 127970811 |
| peak RSS (KiB) | 646736 | 316300 |
| elapsed seconds (local observation) | 8.50 | 11.89 |

All ordinary integer trace lines were byte-identical. This is a demonstrated memory correction, not a claimed speed improvement. A larger local run of the uncorrected engine stopped at h4, without a usable certificate; it is not evidence against the mathematical comparison.

## 6. Reproduction and n20 status

- [Header](../sims/parking_tail_product_agent12.hpp), [pinned-base generator](../sims/patch_tail12.py), [independent literal oracle](../sims/parking_tail_product_oracle12.cpp), [exact arithmetic gate](../sims/verify_tail_product12.py).
- The generator checks the exact A124 base source blob 868e01d9c3825f3d0ae8648e2a48e2708ef34eaf before inserting the instrumentation and capacity correction.
- Local native oracle PASS **98,400** literal full-queue checks, eight configurations each sign, four independently generated positive seed/factor trials; includes no-tail, saturated and nonsaturated tails. It checks every directed rounded support optimum, independently enumerated tail transitions, the unrounded literal weighted row, and both outer correction directions. A separate exact Python diagnostic improved unrounded ordinary rates in all twelve signed small configurations. This demonstrates a strict improvement in method, not the n20 theorem.
- Ordinary stronger-board CI: [head 54333aae](https://github.com/FlareZ123/sniper/commit/54333aae25ed6caa853cc67015c59f4de523db50), [run 49469756353](https://github.com/FlareZ123/sniper/actions/runs/49469756353). Initial product CI: [head 408f7c1b](https://github.com/FlareZ123/sniper/commit/408f7c1b4488130371dd505d06a92dc0ea048f2f), [run 49471111273](https://github.com/FlareZ123/sniper/actions/runs/49471111273). Capacity-stable product CI: [head 3699b1e6](https://github.com/FlareZ123/sniper/commit/3699b1e674bf1bc51221b235fd752765d699ba0e), [run 49471477748](https://github.com/FlareZ123/sniper/actions/runs/49471477748). All three exact-head matches verified; queued at this checkpoint. The capacity-stable workflow also compares the original and fixed integer transcripts.
- New targeted product boards are n20,L12,O2,B8,QLOW2,CHRONO3, t10 K4 and t11 K3, with seed j35 and H46; these have 954,479,529 and 1,590,654,429 visible cells. They are distinct from the ordinary four-board width/depth tradeoff. No all-length assertion until exact prefix and tail separation are obtained.

Independent review and external novelty comparison remain pending. The 20-site all-length comparison is open in this checkpoint; other active street lanes are unchanged.
