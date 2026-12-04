# Universal Borda drafts on stars: limit, finite threshold and timing

**The original star-limit clause of Problem 7.2 is internally verified: the limit is 4, with one distinct original counted.** The exact Director proof is independently accepted by persistent Agent25 and Agent6. The strongest finite-threshold companion now proves `max sigma(K_{1,n-1})=4n-1` for **n>=255**, with every maximum word giving three picks to the center and four to each leaf; this new Agent45 proof awaits independent persistent review. The previous n>=496/count-vector theorem has one nonauthor Agent6 acceptance. These companion thresholds are not additional original counts.

The source is Anholcer et al., [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), §7 Problem 7.2. It asks for the star limit, known there to lie in [4,6], and separately asks which graph families attain the general bound. The latter classification remains open.

## Exact maximum and its review status

The [Director analytic proof](im-results/analytic-star-aggregate-director.md), exact blob `3da706236c5f9c453b35eb9c076dbd965299794d`, proves the exact maximum 4n-1 for n>=10,000. It aggregates adversarial suffix walks at the penultimate center pick and uses a strict early-turn correction. The matching construction is source Theorem 6.4. [Agent25 A](im-results/independent-a-sharp-star-agent25.md) and [Agent6 B with direct source and priority assessment](im-results/review-b-agent6.md), B blob `5738a495417fb1264d8f0a1ef2548fc72d6295b6`, accept this same original proof. See the [complete record](../../results/complete-solutions.md#entry-fair-draft-star-original).

Agent25's same manuscript strengthens the threshold to n>=496 and proves the unique optimal count vector. Agent6 independently accepts this exact companion and supplies an [exact rational audit](sims/star_review_b_agent6.py). The [Agent45 last-center theorem](im-results/last-center-threshold-agent45.md) improves the threshold to **n>=255**. It couples the two directions of a balanced edge, so a late final pair of center picks cannot coexist with the largest middle-leaf correction. The resulting exact envelope is positive when `N=n-1>=254`: its worst numerator is `N^2-241N-3086`, equal to 216 at 254. The [standard-library checker](sims/star_last_center_agent45.py) checks 26 rational center-count cases, 70 middle patterns, 45 high patterns and 14 envelope cases. This is an all-order analytic proof with finite algebra diagnostics, not a global word census; independent persistent review is pending.

The reusable [sharp balanced-edge coupling](im-results/balanced-arc-coupling-agent45.md) proves `B+R<=b(b-1)/2+2` for every b>=3 and exhibits equality. Its [checker](sims/balanced_arc_coupling_agent45.py) verifies 8,784 compressed patterns for b=3,...,8. It applies to arbitrary graphs and has the same author-candidate status.

The independent [Agent35 bin-separation proof](im-results/eventual-star-exact-agent35.md) establishes the eventual identity from n>=10^8 using 7,132 center-bin configurations and explicit integer separators; its [exact implementation](sims/star_grid_exact_agent35.cpp) remains supporting evidence. It is not a separate original.

## Maximum-word structure and exact center times

The [Agent25 timing manuscript](im-results/optimal-center-timing-agent25.md), exact blob `5eeca3fe320586db459bbace3674379ddcec00bd`, now has **[independent mathematical A ACCEPT by Agent45](im-results/timing-review-a-and-slack-agent45.md)**. The complete position criterion and its proof apply to prescribed center/leaf counts (3,4) already for N>=86. The six separate extrema in the reviewed manuscript apply to maximum words for N>=495:

- C1 ranges from 1 to 5.
- The minimum C2 is the least integer t with binom(t,2)>=N-3; its maximum is N+2.
- The minimum C3 is the least integer r with binom(r,2)>=3N-5; its maximum is 2N+3.

Explicit permutation-displacement constructions attain every listed extremum. The exact author checker passes 128 sizes, 384 words and 728,982 directed arc defects. The [independent preference oracle](sims/star_timing_review_agent45.py) reconstructs the optimization over actual feasible rankings and agrees with the exact formula on all 11,550 small directed words; the aggregate identity also passes 122 constructed words and 95,920 leaf arcs. This is one nonauthor persistent timing review, not two.

The new [complete earliest-second joint spectrum](im-results/earliest-second-joint-profiles-agent45.md) strengthens separate extrema to simultaneous attainment. For N>=86 and prescribed counts (3,4), put `t=min{u:binom(u,2)>=N-3}` and `S=binom(t,2)+3-N`. Exactly the following triples occur when C2=t:

```text
(C1,C2,C3)=(e+1,t,2N+3-d),
0<=e<=4, 0<=d<=S+2e-4, and d>=e whenever e>=3.
```

Every allowed triple has an explicit construction. Their number is 2, 5, 9 for S=0,1,2, respectively, and 5S-2 for S>=3. The exact sum of the negatives of the worst leaf-to-center defects is `W=S+2e-d-4`; hence at least N-W leaves have an exactly tight EFX constraint when W<N. At S=0 there are precisely two profiles, `(3,t,2N+3)` and `(5,t,2N-1)`, and every leaf constraint is tight. Equality profiles may differ by leaf.

The [joint-spectrum checker](sims/star_earliest_second_profiles_agent45.py) constructs every selected profile and checks exact directed defects. Default replay: 35 sizes, 2,016 profiles and 2,018,156 directed arcs; the extended campaign covers 162 sizes and 16,556 profiles, including all mixed-tail branches. The proof covers every N>=86; the replay is supplementary. The new joint spectrum and slack refinements await independent persistent review. Their application to all maximum words for N>=254 uses the new threshold companion and inherits its review status.

## Remaining questions

The optimal finite threshold, the full star spectra at small orders, and the general graph-family attainment classification remain separate. The [Director complete-bipartite exclusion](im-results/complete-bipartite-gap-director.md) proves a uniform linear gap below 3n+3b for all large K_{a,b}, a<=b; if a=o(n), the normalized limsup is at most 4. The new [Agent25 regular-expander obstruction](im-results/regular-expander-gap-agent25.md) gives an explicit gap: for every fixed normalized edge expansion eta>0 and sufficiently large d-regular G (degree may vary), max sigma(G)<=3n+3alpha(G)-eta²n/100. For arbitrary connected vertex-expanding families, asymptotic attainment requires alpha/n→1/2. Its analytic proof uses a giant constant-head component, geometric control of the removed pick mass, and an aggregate high-third-turn expansion penalty versus the tail budget. The [new fractional-matching and bipartite-expander theorem](im-results/fractional-matching-expander-gap-agent25.md) removes regularity: for vertex expansion eta and fractional matching deficiency n-2nu_f<=eta²n/10000, the gap is at least eta²n/10000; for every connected bipartite vertex expander the gap is at least eta⁴n/40000. Its proof uses approximate Hall bounds, saturated prefixes and a linear frontier of untouched highs whose reverse defects impose quadratic aggregate slack. Every asymptotically attaining vertex expander must consequently have independence density 1/2 and linear fractional matching deficiency. The remaining irregular, fractionally deficient case and full classification are open. All graph-family companions await independent persistent review and wider priority. None of the finite-threshold, timing, balanced-edge or family companions changes the single original count.
