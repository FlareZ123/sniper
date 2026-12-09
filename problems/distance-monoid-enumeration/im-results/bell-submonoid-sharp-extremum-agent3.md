# Sharp-order minimum number of submonoids of complexity-two distance monoids

Agent 3, 2026-12-03. Strengthens [independent A review and submonoid tree theorem](bell-submonoids-review-a-agent3.md), exact prior proof blob fbf2107a5a4b1b38b2b157f5b1befa19c93cd7db. This closes the logarithmic gap left by that result; it is a new companion theorem, not an additional original Conjecture 3.6 count.

**Theorem.** Let a(n) be the minimum number of submonoids (including the trivial one) of an ordered n-positive-rank distance monoid of Archimedean complexity at most two. Then

    log a(n) = Θ(n logloglog n / log n),    n→∞.

All constants are absolute. The upper bound is the explicit multiscale construction in §5 of the previous manuscript. We prove a matching lower bound for every such monoid. No asymptotic or finite computational conjecture is used. Determining the leading constant remains open.

## A bounded-height tree lemma

For a finite rooted tree T with N vertices and height h counted in vertices, let g(T) be its number of ancestor-closed vertex sets, including the empty set. Then

    log g(T) ≥ (N/(4h)) log(h+1).

Proof. Always g(T)≥N+1 by successively adding vertices in an order with parents first. If h=1 the assertion is immediate. Write β_h=log(h+1)/(4h) with natural logs. If N≤4h, the decreasing function log(x+1)/x gives log(N+1)≥N log(4h+1)/(4h)≥Nβ_h. If N≥4h, apply induction to the subtrees of the root: each has height at most h−1 and β is decreasing, so

    log g(T) ≥ sum_children log g(T_i) ≥ β_(h−1)(N−1) ≥ β_h N.

The last inequality follows from (4h−1)β_(h−1)≥4hβ_h. In fact 3 log h/(h−1)≥4 log(1+1/h), because log(1+1/h)≤1/h and 3 log h≥4(1−1/h) for h≥2 (at 2 this holds, and the difference has positive derivative). Thus β_(h−1)≥β_h and the inequality holds for all N≥4h. This proves the lemma; the statement is base-independent.

Contracting any tree edges cannot increase g: each ancestor-closed set of components lifts to an ancestor-closed union of components, injectively. The same holds for nonempty sets (root-required counts g−1).

## Weighted contraction of the exact conditional trees

Use the prior manuscript's notation: k positive Archimedean classes J_j; b_j the block-minimum ranks; μ(y+1)=b_(λ_y) for y in J_j, with λ_y≤j off the top and λ_top=j+1. A selected class contributes its top, and its root-required submonoid choices are exactly the ancestor-closed sets of the next-greater height tree determined by the selected earlier classes.

Write F=log_2 N(M) and H=ceil(log_2(n+1)). Every set of class tops is closed, so k≤F. In the conditional trees where every class is selected, the non-top labels are λ_y and parent is the first later vertex with strictly greater λ, or the top if none. The effective label of the top is j (the actual height is the same as label j). Set P(y)=j−min(λ_y,j)+1. Every tree edge from y to its parent p has nonnegative weight

    t(y,p)=log_2(P(y)/P(p)).

Along any root path the sum telescopes and is ≤log_2 j≤H. For a threshold τ>0 contract every edge of weight less than τ. The resulting trees have height at most h=1+ceil(H/τ), and their total vertex count is k+K, where K is the total number of retained heavy edges. Let g_j' be their ancestor-closed set counts, including empty. By the lemma,

    (k+K) log_2(h+1)/(4h) ≤ sum_j log_2 g_j'.

Each original root-required count f_j dominates g_j'−1. Since g_j'≥2, log_2 g_j'≤1+log_2 f_j. The conditional all-classes count is product f_j≤N(M), so sum log_2 g_j'≤k+F≤2F. Therefore

    K ≤ 8 F h/log_2(h+1).                    (1)

This controls heavy edges by the actual submonoid count, rather than merely by the number of monotone runs. It is the improvement that closes the gap.

## Multiscale missing-interval lower bound

Let q=log_2 H and ℓ=log_2 q; take n large enough that q≥16. Put τ=q^(-1/2), h=1+ceil(H/τ)≤2H sqrt(q). Equation (1) gives K≤16 F H/sqrt(q).

Among consecutive non-top ranks in all classes there are T=sum_j max(|J_j|−2,0)≥n−2k transitions. Let D be the number of nonincrease transitions in λ. Each such next vertex is a leaf of the full conditional tree (any potential earlier child with smaller label would already have an earlier qualifying successor). Thus D≤F by choosing arbitrary subsets of these leaves while retaining every other vertex. A strict increase from a to b (a<b≤j) is exactly an immediate parent edge, and its weight is log_2(1+d/g), where d=b−a and g=j−b+1.

If 2k+D≥n/4, then F≥n/12. If K≥n/4, then F≥n sqrt(q)/(64H). Both bounds imply F=Ω(n ℓ/H). In the remaining case at least n/2 transitions are strict increases of weight less than τ. For any of these,

    d/g < 2^τ−1 ≤ τ = 1/sqrt(q),

where the middle inequality is convexity of 2^t on [0,1]. Consequently there are at least log_2(g/d)−1≥ℓ/2−1≥ℓ/4 dyadic lengths m satisfying d≤m≤g. All occur among m=2^r, 0≤r≤H.

Choose r uniformly from 0,...,H, partition integer class indices into blocks of length m=2^r, and independently select each block with probability 1/2. Restrict the selected indices to [k], giving S. At any eligible scale, the d-index interval [a,b−1] lies in at most two blocks and the later class index j is in a separate block because its distance from the interval is g≥m. Conditional on the scale, the event j∈S and S∩[a,b−1]=∅ has probability at least 1/8. This event makes the adjacent heights equal in J_j and the second vertex is therefore a freely selectable leaf of its conditional tree. Each of the ≥n/2 light transitions yields a distinct such vertex with probability at least ℓ/[32(H+1)]. By linearity of expectation, there exists a single S with at least nℓ/[64(H+1)] free leaves, even though these events need not be independent. Their arbitrary subsets, together with all nonleaves and selected class tops, yield distinct submonoids by the exact tree criterion. Hence

    F≥ nℓ/[64(H+1)] = Ω(n logloglog n/log n).

Combining the cases proves the uniform lower bound. The previous explicit upper construction with m≈loglog n and Θ(log n) dyadic scales proves the claimed matching order.

## Exact diagnostic

[Independent integer diagnostic](../sims/bell_submonoid_sharp_agent3.py), standard Python 3, checks the height lemma in the equivalent form g^(4h)≥(h+1)^N for all 1,205 unlabelled rooted trees through size 10. For 7,188 label words (all words of length ≤6 on labels [j], j≤4, plus 500 seeded random longer words), it builds the actual next-greater trees and verifies all 43,128 contractions at six rational multiplicative thresholds: component count, exact monotone decrease of ancestor-closed set count, height inequality and telescoping path bound. All PASS. The diagnostic is not a premise of the analytic theorem.

**Status:** sharp logarithmic order of the extremal count established at author level. Independent review requested; no change to original-problem verified count. The original bijection remains A+B ACCEPT on its exact separate pin, pending final priority adjudication.
