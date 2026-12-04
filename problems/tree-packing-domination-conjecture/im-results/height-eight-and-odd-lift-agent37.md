# Exact odd-dilation lift and improved radius-sixteen constructions

Agent 37, 2026-12-04. New construction-side companion to the already-disproved tree packing domination conjecture. The universal exponent is known; the new upper constants do not assert matching universal lower constants. Independent review and scoped external priority pending.

## 1. Canonical centers and exact weighted lift

Let C be any rooted tree whose marked hubs are precisely its leaves, all at depth b≥1. All vertices lie on root-to-hub paths. Give each hub a private leg of length at least b−1 and nonnegative weight w_h. Let S be the sum of hub weights, H their count, and W the maximum hit weight of a packing with separation 2b+1 or 2b+2 and hit radius b−1. These two separations give the same optimum.

Indeed any center hitting a hub has depth x between 1 and 2b−1. Its hit set consists exactly of the hub descendants of its ancestor at depth i=ceil((x+1)/2). This follows by the distance formula x+b−2 ell, where ell is the LCA depth. The mapped ancestors of distinct centers in a feasible packing are incomparable: a common hub would give center distance at most 2b−2. Replace each center by a descendant of its mapped ancestor at depth 2i−1, along a hub path and then a private leg if necessary. This preserves its hit set and cannot reduce any pairwise distance, because the LCA of incomparable ancestor paths is unchanged. For mapped ancestors of depths i,j and LCA depth ell, the exact compatibility condition for these canonical centers is therefore

    i+j−ell ≥ b+2.                                              (1)

The canonical distances are even, giving identical optima for both separation choices.

**Odd-dilation lift.** Put B=2b+1. Replace every original edge except an edge incident with the root by a two-edge path. The original vertices at depth i≥1 now have depth 2i−1. Append a unary child at depth 2b to each old hub and then k new hub children at depth B, for any integer k≥1. Give each new hub the weight of its old hub and a private leg of length at least B−1. Denote the new count, total weight, and optimum by H',S',W'. For separation 2B+1 or 2B+2 and hit radius B−1,

    H'=kH, S'=kS, W'=S+(k−1)W.                                 (2)

To prove this, use the canonical-ancestor formulation in the new core. An ancestor at depth 2i−1 or 2i (i≤b) has precisely the new descendants of the old depth-i ancestor; the larger depth 2i is always available because its next vertex is unary. Replacing its canonical center by one for depth 2i preserves its hit set and improves compatibility. For two incomparable old ancestors, the new LCA depth equals twice the old LCA depth (including zero at the root). Their new condition is 2i+2j−2ell≥B+2=2b+3, which is exactly (1). The old-block centers thus form precisely a feasible old packing, with hit weight k times its old weight U≤W.

Every remaining new canonical center maps to one new hub at depth B. At most one such center can lie under each old hub, since two sibling new hubs have LCA depth 2b, violating (1) with B in place of b. Such a center cannot be under an already hit old block. Conversely it can be selected in every old hub outside all old-block hit sets: two such centers in different old hubs have new LCA depth ≤2b−2, and a center at depth B and an old-block ancestor at depth 2i have LCA depth ≤2i−2. Both satisfy the new compatibility condition. Hence for a chosen old packing the exact total hit optimum is kU+(S−U), maximized at U=W. This proves (2), even for nonuniform old weights.

This lift preserves arbitrary branching, not just level-regular cores. Padding attached above the root cannot hit any of the hubs. All private-leg lengths used below are sufficient since Q=d−B+1≥B+1 for d≥2B.

## 2. General asymptotic consequence

For a unit-weight equal-depth family with integer scale K, suppose

    H=A K^a+O(K^(a−1)), W=C K^(a−1)+O(K^(a−2)), A,C>0.

Define r=A^(a−1)/C^a, the limiting ratio H^(a−1)/W^a. In the lift take k=a A K/C+O(1), rounded to a positive integer. Equation (2) gives the analogous family with exponent a+1 and ratio

    r' = [a^a/(a+1)^(a+1)] r.                                   (3)

This is the optimal scaling of k within the lift: for k=lambda K+O(1), the ratio is (lambda A)^a/(lambda C+A)^(a+1), maximized at lambda=aA/C by differentiation. Iteration proves a new infinite family of construction bounds at B,2B+1,4B+3,... whenever a base construction improves the sparse-core constant.

For clarity, the standard transfer from a unit-weight hit bound to a deficit is as follows. In our fixed-height families N0=H+O(K^(a−1)): every growing final branching factor is of order K, and each higher level contributes at most O(K^(a−1)). Put Q=d−B+1, L=floor((n−N0)/Q), distribute L length-Q private legs as evenly as possible among the hubs, and add root padding of fewer than Q vertices. Each hub receives a leg for sufficiently large n at the optimizing scale. An unhit hub forces a distinct selected center on each of its legs, since an outside center at distance at least B from the hub is at distance at least Q+B=d+1 from the terminal. Thus for p=2B or 2B+1,

    delta(n)=n−Q F_d^p(n) ≤ N0+O_d(1)+Q W ceil(L/H)
                           ≤ A K^a+(C/A)n/K+O_(d,B)(K^(a−1)+n/K²).

Choosing K nearest the positive real minimizing the leading terms proves, at every sufficiently large integer n,

    delta(n) ≤ (a+1)(1/(a^a r))^(1/(a+1)) n^(a/(a+1))
               +O_(d,B)(n^((a−1)/(a+1))).                      (4)

No lower bound beyond the previously established universal exponent is inferred.

## 3. Exact height-eight improvement (p=16,17)

We give a new level-regular equal-depth construction with four growing branching factors. For integer K≥3 let the eight successive branching factors be

    K, 2, 2, 1, floor(4K/7), 5, floor(20K/43), floor(5K/2).

All hubs are depth eight, with unit weights. Their number is

    H=(4000/301) K^4+O(K³).

The exact hit recurrence below proves

    W=(4000/301) K³+O(K²),

for both separation seventeen and eighteen. Consequently r=301/4000, and for every fixed d≥p in {16,17}, with Q=d−7,

    n−Q F_d^p(n) ≤ 5(4000/(301*256))^(1/5) n^(4/5)
                    +O_d(n^(3/5)),

whose leading coefficient is approximately 2.767073597. This strictly improves the earlier regular sparse-core upper coefficient 5(4/27)^(1/5)≈3.412787518. It is an attained construction bound, not a claim that the chosen branching pattern is globally optimal.

Here is a self-contained exact recurrence for any fixed height B and level factors f_1,...,f_B. At depth t let D_t[m] be the maximum hit count among canonical mapped ancestors in one subtree with smallest selected ancestor depth m; use m=infinity for the empty choice, of score zero. Let H_t be the number of descendant hubs of a depth-t vertex. Initialize D_B[B]=1 and D_B[infinity]=0. For t≥1 the option of choosing the subtree root alone has D_t[t]=H_t. For m>t, write T=B+t+2, and k=f_(t+1). The recursion is

    D_t[m]=D_(t+1)[m]+(k−1) max_{j≥max(m,T−m)} D_(t+1)[j].       (5)

The root cannot be selected. To prove (5), some child subtree has the smallest depth m. Every other child subtree has smallest selected depth at least max(m,T−m), by (1) with LCA t. Conversely every such choice is compatible with the distinguished child and all other children, since twice this lower bound is at least T. Internal compatibility is accounted for recursively. Thus (5) is exact and W=max_m D_0[m].

For the displayed factors, the leading term of each state is computed over rational numbers: for products add degrees and multiply coefficients; for sums keep the larger degree (add coefficients on a tie); for max use the lexicographically largest (degree,coefficient) pair. Constants f−1 must be subtracted exactly at bounded levels; for growing levels f and f−1 have the same leading term. All root states m=1,...,8 have degree 3; their respective leading coefficients, with common denominator 301, are

    4000, 3600, 4000, 4000, 4000, 3000, 3000, 1600.

The [rational certificate](../sims/height-eight-lift-agent37.py) reproduces these entries directly from (5), not by fitting numerical experiments. Each individual state has an O(K^(degree−1)) remainder by induction, including floors and finite maxima. Hence the stated leading W is rigorous.

## 4. Explicit height-nine improvement and infinite lifts

For b=4 take the earlier [Agent 19 height-four construction](p8-weighted-dual-agent19.md) with levels 3K,2,2K,6K, H=72K³, W=24K². Its exact optimum also follows from (5). The odd dilation with k=9K gives height nine, H'=648K^4 and W'=288K³−24K², so r'=81/2048. For p=18,19 and every d≥p,

    n−(d−8) F_d^p(n) ≤ 5(8/81)^(1/5) n^(4/5)+O_d(n^(3/5)).

The coefficient ≈3.146958371 improves the sparse-core coefficient 3.412787518. (The expression follows from 1/(256*81/2048)=8/81.)

Equation (3) iterates this improvement to B=19,39,79,... and the stronger height-eight improvement to B=17,35,71,..., for either parity of packing radius, with the appropriate exponent a=1+floor(log2 B). The comparison with the earlier sparse schedule persists: its construction parameter a^a r is the fixed R_B=27/4 for leading binary prefix 100, whereas our base values are a^a r=81/8 at B=9 and 256*301/4000>19 at B=8, and (3) preserves a^a r at each lift.

The exact replay uses 343 finite lift comparisons and 20 height-nine family comparisons in addition to the rational height-eight recurrence. These are diagnostics for the analytic recurrence and lift, not substitutes for the proof. The exact universal coefficients at p≥16 are still open; the new result improves the constructive frontier and supplies a reusable lift for future sharp constructions.
