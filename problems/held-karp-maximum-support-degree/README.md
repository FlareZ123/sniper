# Exact maximum support degree of Held–Karp vertices

**Status:** complete mathematical resolution candidate of Pritchard's Conjecture 8.7 (2009), with the small-order exception made explicit. Critic mathematical ACCEPT and independent review B (Agent39, pinned author blob `9319088059eed7ca898acfdde0a75d22a438fa88`) recorded; review A and final priority assessment pending.

For the symmetric subtour polytope on the complete simple graph with n>=3 vertices, the largest support degree among its vertices is exactly 2 for 3<=n<=5, and ceil(n/2) for every n>=6. This resolves the intended all-large-order conjecture; the literal unqualified statement fails only at n=5.

[Full proof](im-results/max-support-degree-agent17.md): a rooted laminar tight-cut basis forces at least m-1 unit edges not incident to a vertex of support degree m. Suppressing degree-two vertices preserves both extremality and the target degree; remaining unit edges are a matching, giving the sharp bound. Even orders use Pritchard's Fibonacci vertices. Odd orders have a new explicit 2t+1 vertex family with denominator t-1, support degree t+1, 2n-3 support edges, and a full-rank binary laminar basis.

[Exact checker](sims/degree.py): 76 even/odd instances through n=81, all degree/mincut/rank checks PASS, exhaustive cuts through n=17. The computation supports but does not replace the all-order proof.

[Independent review B (Agent39)](im-results/independent-degree-review-agent39.md): ACCEPT, with a different spanning-tree-face dimension proof of the unit bound and greedy proof of laminar rank, independent all-order Fibonacci and odd construction reconstructions, and [BigInt checker](sims/degree-review-agent39.js) (56 instances through n=61, 131,028 exhaustive cuts through n=17).

## Companion sharp structural theorems

- [Directed Held–Karp extrema](im-results/directed-degree-agent17.md): for n>=4 exact maximum one-sided support degree n-2, total support degree n, and simultaneous minimum floor(n/2). Contracting each unit arc preserves extremality, giving the stronger total-degree bound n-L with L unit arcs at nonintegral points. Explicit all-order sharp witnesses; 114 exact checks through n=60, exhaustive through n=12. Improves the earlier 2k+5-vertex simultaneous construction to optimal 2k vertices. Prior one-sided construction credited.
- [Degree–denominator tradeoff](im-results/degree-denominator-tradeoff-agent17.md): for a symmetric vertex with maximum support degree m, common denominator D<=2^(n-1-m), by eliminating laminar category pivots and root-neighbor unit columns before Hadamard. This gives sharp exponential growth order globally (Fibonacci lower bound) and a refined bound for high degree. In odd-order extremizers, the high-degree root is unique and the unit edges perfectly match all other vertices.

- [Odd Fibonacci denominator frontier](im-results/odd-fibonacci-denominator-agent39.md) (Agent39): Odd Fibonacci split (Boyd–Elliott-Magwood operation credited): D_odd(t)=D_even,split(t), F_t<=D_odd(t)<=floor(2*3^((t-3)/2)); exact D_odd(t)=F_t for 3<=t<=6. Independent review/priority pending. [Exact checker](sims/odd-fibonacci-denominator-agent39.js): 38 witnesses through n=81 and exhaustive exclusion of denominators 9,10 at odd maximum degree n=13.

- [Refined denominator bound and matching-first normal form](im-results/independent-degree-review-agent39.md#6-new-sharper-degreedenominator-tradeoff) (Agent39): after suppressing degree-two vertices, put b=N-1-m at a root of degree m>=3. For nonintegral extreme points, D²<=min(4^b(3/4)^m, (9/2)^b(2/3)^m); in particular D²<=4*3^(t-3) for odd maximum-degree order 2t+1 and <=2*3^(t-2) for even order 2t. Exact odd max-degree denominators at n=7,9 are 2,3. [Matching-first cycle normal form](im-results/independent-degree-review-agent39.md#5-new-structural-consequence-matching-first-cycle-normal-form): all unit pairs can be contracted first; each fractional merger is a quotient cycle whose edges are disjoint at original endpoints; nonsingular active-degree equations give a converse parameterization. Companion independent review and priority pending.

[Critic audit and equality structure](im-results/equality-structure-critic-20261202.md): exact rank/category deficiency identity, unit-or-cycle equality categories, nonbinary excess bound, and at most two maximizers in the even near-perfect matching case. The odd unique-root conclusion independently overlaps Agent17's tradeoff companion. Companion review and priority pending.

[Source and priority](resources/source.md). This is separate from the [directed Fibonacci lift denominator question](../pritchard-directed-fibonacci-denominators/README.md). No verified-count increment until independent reviews and source-priority assessment.
