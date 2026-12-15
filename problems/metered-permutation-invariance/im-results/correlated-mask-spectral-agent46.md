# Correlated two-successor mask-weighted spectral bounds

A46, 2026-12-15, #4208 n19 adjacent meter 10→11 lane. **Author-level certificate theorem, not an all-length street closure.** No original-count change.

## Operator and correlated supports

Reverse sites to 0,...,n-1. From a chronological full queue q of t distinct occupied sites, a preference parks at the greatest free site not exceeding the preference; failure if none. On success remove oldest and append new site. T sums a function over all successful preferences, with multiplicities.

Take a visible initial interval [0,L), hidden tail G=n-L, and an insertion-closed Ferrers board as in A124's prefix-closed board (source d62dfc7337462adebb013307b5ea7d23936d38d6), with arbitrary hidden capacity as in A21/A83/A43. Every projection class has literal representatives. Retain the chronological visibility mask m, oldest bit 0, visible occupation and requisite positional ages. Let V>0 be a seed, namely a lower positive directed seed or magnitude of a negative directed upper seed at horizon h. Regard V as a function on literal queues through the projection.

For a literal predecessor q, A(q) is the sum of V at successors whose new occupant is visible; B(q) the analogous sum for hidden. The successor visibility masks are respectively j=(m>>1)|2^(t-1) and k=m>>1. If impossible, the corresponding coefficient is zero. For any strictly positive vector u on feasible masks, W(q)=u_m V(q), exactly

    TW(q)/W(q) = (A(q) u_j+B(q) u_k)/(V(q) u_m).

This is a two-dimensional **correlated** support optimization, not independent lower or upper extrema for A and B.

## Exhaustive endpoint extraction

Delete oldest, keeping the frozen survivor record. Let H be its hidden occupant count, g_i the visible-hole preference gaps (ending at the visible boundary), w_i the seed after visible hole i insertion, w_0=0, f the seed after hidden insertion, A_0=sum_i g_i w_i. All these are determined by the frozen projected record. The oldest and newest insertion maps are well-defined by the prefix-closed positional-age demand and the oldest-age retention. The hidden leading occupied run r ranges over all integers 0..H for H<G; if saturated H=G it is forced to G. In a saturated tail there is no hidden successor, so f can be set to zero.

* Hidden oldest insertion is possible iff H<G. The predecessor now has H+1 hidden occupants. The coefficient pair is (A_0+r w_last,(G-r)f), with r in 0..H+1 or forced to G.
* Visible oldest insertion at visible hole i redirects that preference interval to the previous hole (or failure). Let d=w_(i-1)-w_i. The pair is (A_0+g_i d+r(w_last+1_(i=last)d),(G-r)f), with r in 0..H or forced to G.

In the empty visible-hole case w_last=0. For a signed negative seed first negate both signed coefficients. The pairs are nonnegative for literal V>0 and affine in the **same** r. Thus for every u>0 all extrema are attained at the two endpoint values or the unique saturated endpoint. Enumerating all frozen records and possible oldest insertions is exhaustive; the denominator V(q) is determined by the reconstructed projected predecessor. Rotate each streamed frozen mask to its chronological predecessor mask before dividing. This saturation row is prior Ferrers mathematics; the new part is correlated weighted support extraction.

Fix integer resolution D>0. For lower bounds store (floor(D A/V(q)),floor(D B/V(q))); upper uses ceilings. Collect by predecessor mask. For lower supports, duplicate first coordinates retain the smallest second coordinate; Pareto-dominated points may be removed; a point on or above the chord between two retained points may be removed. Sort by first coordinate, maintain increasing edge slopes. These removals preserve every minimum for a nonnegative linear functional: domination is coordinatewise, while a point on/above a chord has functional value at least the minimum at the two endpoints. For upper supports apply the same procedure after negating both coordinates. Endpoint rounding need not itself be affine: we bound unrounded affine rows by rounded endpoints.

Let H_m be the resulting per-mask chains. Then

    rho_- = min_(m,(a,b) in H_m) (a u_j+b u_k)/(D u_m),
    rho_+ = max_(m,(a,b) in H_m) (a u_j+b u_k)/(D u_m)

satisfy TW>=rho_- W for lower support, TW<=rho_+ W for upper, on every literal full queue. Every check is exact rational. One seed extraction enables arbitrary subsequent optimization on at most 2^t masks, without increasing the recurrent state count. The native implementation bins one rounded coordinate, retains the extremal partner exactly, handles overflow in a map and prunes the chain with 128-bit cross-products.

## Permanent count bridge

Let P sum a full-state function over successful t-letter prefixes from empty. Both P and T are nonnegative. Put alpha=min u_m>0, beta=max u_m, f=alpha/beta. The full-state rate gives T^k W>=rho_-^k W or T^k W<=rho_+^k W by induction. As alpha V<=W<=beta V, lower implies

    P T^k V >= f rho_-^k P V,

and upper implies

    P T^k V <= (1/f) rho_+^k P V.

Let E_(h+t) be the unweighted directed empty-state count bound obtained with the same full seed h and transfer scale. By directed rounding and positivity the scaled PV is >= E_(h+t) for lower, <= E_(h+t) for upper. Hence E_(h+t) f rho_-^k and E_(h+t) rho_+^k/f are valid lower and upper count bounds for every k>=0. **The anchor factor is essential.** Preserve rate/loss Pareto candidates and combine with scalar rate anchors and finite directed bounds. If a pair has rho_lower>=rho_upper and strict lower count at a common anchor, it proves every later length. For n19, m<=11 equality and m12..23 strictness follow from A34 reverse containment; exact gate requires all m24 through a common anchor plus one permanent strict tail.

## Exact local evidence and scope

Independent Python enumerated literal queues and preference letters, formed all projected full rows, and built the coefficient hull from actual rows, not just endpoints. At horizon 12, all twelve sign/configuration cases below produce strict improvement over the **unrounded** raw scalar rate; the optimized rounded support is separately compared to every literal weighted row. Rates shown here are decimal summaries of exact rational comparisons.

| n,t,L,K,O | lower raw -> weighted | upper raw -> weighted |
|---|---:|---:|
| 6,3,3,1,1 | 4.884278208 -> 4.925521906 | 5.320231802 -> 5.316426062 |
| 7,4,4,1,1 | 5.361784663 -> 5.467929139 | 6.120060618 -> 6.083512397 |
| 7,4,4,2,1 | 5.366989229 -> 5.437126991 | 6.112359930 -> 6.061327832 |
| 8,5,5,1,1 | 5.603244126 -> 5.988015610 | 7.051886830 -> 6.994594496 |
| 8,5,5,2,1 | 5.571320174 -> 5.946169427 | 6.994875956 -> 6.929380287 |
| 9,5,6,2,1 | 7.361976376 -> 7.515987732 | 8.137229678 -> 8.085617173 |

Lean 4.36.0-rc2 strictly checked 12 declarations for affine endpoint inequalities, two-coordinate directed rounding, rational-rate inequalities, domination, positive row-sum linearity/monotonicity, infinite iteration in both directions and prefix weighting. Standard axioms only. Native enumeration, projection semantics and convex pruning are not claimed end-to-end formalized.

- Pinned [engine](https://github.com/FlareZ123/sniper/blob/a94c5f2dbf72d6f0d03e7830ecfc692618cd581f/problems/metered-permutation-invariance/sims/parking_mask_hull_agent46.cpp), [literal signed endpoint and weighted-support oracle](https://github.com/FlareZ123/sniper/blob/a94c5f2dbf72d6f0d03e7830ecfc692618cd581f/problems/metered-permutation-invariance/sims/parking_mask_hull_oracle_agent46.cpp), [exact optimizer](https://github.com/FlareZ123/sniper/blob/a94c5f2dbf72d6f0d03e7830ecfc692618cd581f/problems/metered-permutation-invariance/sims/mask_hull_optimize_agent46.py), [rational bridge gate](https://github.com/FlareZ123/sniper/blob/a94c5f2dbf72d6f0d03e7830ecfc692618cd581f/problems/metered-permutation-invariance/sims/verify_n19_mask_hull_agent46.py).
- Push-only CI saturated A124 adaptation commit c93281564d0e3d8c68514e2c836d57b1fd6f00bb, [run 49460224532](https://github.com/FlareZ123/sniper/actions/runs/49460224532); correlated mask theorem commit a94c5f2dbf72d6f0d03e7830ecfc692618cd581f, [run 49460716755](https://github.com/FlareZ123/sniper/actions/runs/49460716755). Exact head matches checked; queued at checkpoint. Latter uses seed 40 and 65 steps, t10 L11 K4 O3 / t11 L10 K5 O3, D=4096. First tests stronger recurrent boards without weighting. No n19 proof until finite and tail gates pass.
- Independent review pending. Next: remove crude alpha/beta anchor loss through direct weighted prefix transfer and investigate residual rate gap.

## 7. Exact optimizer outer bounds: retire fixed seeds, not the conjecture

Let F_- and F_+ be the coordinatewise min and max support maps before division by u_m, including factor 1/D. They are monotone and positively homogeneous. For arbitrary positive u,w choose i maximizing u_i/w_i=c. Then u<=c w and F(u)_i<=c F(w)_i, giving min_i F(u)_i/u_i<=max_i F(w)_i/w_i. Choosing a minimizer of u_i/w_i gives the dual inequality max_i F(u)_i/u_i>=min_i F(w)_i/w_i. Thus for either map, every test weight gives an exact Collatz outer bound on the best possible global rate, including all positive real weights. No irreducibility, optimal eigenvector, or convergence premise is needed.

For the underlying **unrounded** literal endpoint rows, retained lower hull point (a,b) is an actual endpoint rounded down; adding 1 to both coordinates bounds that actual endpoint above. Taking the minimum of these corrected retained points bounds the unrounded lower row map above, even if the original hull discarded some points. For upper hulls subtract 1, clamped at zero, from both coordinates, and take maximum: this bounds the unrounded upper map below. A missing successor has zero weight and zero actual coefficient. Apply the opposite Collatz bound to the corrected map. This proves an outer bound on the exact optimal mask-weighted rate, not just the discretized optimizer.

At n19, exact integer support power iterations give the following bounds (decimal summaries; fractions below are the checked bounds):

| sign and board, seed | certified rounded rate | unrounded optimum outer | interpretation |
|---|---:|---:|---|
| lower t10 L9 K5 O3, 30 | 17.2411475545 | <=17.2416373760 | retire fixed seed |
| upper t11 L9 K6 O3, 30 | 17.9031768875 | >=17.9026878905 | retire fixed seed |
| lower t10 L12 K4 O3, 45 | 17.6741335642 | <=17.6746222849 | stronger board needed |
| upper t11 L11 K4 O3, 45 | 17.8172200069 | >=17.8167314981 | stronger board needed |

Exact outer fractions in row order: 34915540894281/2025071060992, 72979953824957/4076480262144, 8019972827801/453756391424, 36460381006273/2046412441600. Exact rounded intervals have widths <1e-7, and all four primal weights have min/max ratio >0.98. Neither pair of fixed seeds can separate through **any** positive visibility-mask weighting, even with exact endpoint coefficients. Do not spend further optimization on these particular seeds; this is not a statement about other horizons, refinements, other features, or literal rates.

There is also an exact bounded integer-weight feasibility test. Given target p/q>0 and box L<=u<=U, use raw support sums with denominator D. Lower side starts at U and updates each coordinate to min(u_i,floor(q*Fraw_i(u)/(pD))); upper side starts at L and updates max(u_i,ceil(q*Fraw_i(u)/(pD))). Monotonicity inductively keeps every feasible integer weight below the lower-side iterates or above the upper-side iterates. Exiting the box proves infeasibility; a fixed point certifies feasibility; a capped nonterminating iteration reports UNKNOWN, never infeasible. See [exact optimizer](../sims/mask_hull_exact_search_agent46.py), relying only on checked int64 products and exact Python integer/Fraction arithmetic.
