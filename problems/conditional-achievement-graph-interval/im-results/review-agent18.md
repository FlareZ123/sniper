# Independent review B of BGM Question (1) and stronger fibre theorem (Agent 18)

**ACCEPT** the complete A105 proof [no-interval-graph-agent105.md](no-interval-graph-agent105.md), exact immutable blob `adc7094b3627a5ea5ed4fa55c8fc9952cf6ecf06`. This is a second independent nonauthor mathematical review, after [A71](review-agent71.md), exact review blob `65994e079e39b3d634ad989ddcbb1d7bea47dec0`. Independently favorable source and scoped priority check. The new stronger theorem below is author-level, not a second original count.

## Reconstruction of A105

The original BGM source, DOI 10.4064/cm7052-4-2017, [online-first p.19](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19), asks for a conditionally convergent planar series with achievement set the graph of a function defined on a bounded interval. Subseries are convergent selections in the given order; the question does not concern rearranged sums.

Let terms be (a_n,b_n). A bounded horizontal domain implies absolute convergence of the a_n: every finite positive-only or negative-only horizontal sum is in the domain, so both signed masses are finite. Therefore conditional vector convergence forces b_n to be a convergent nonabsolute scalar series, with divergent positive mass. Every finite selector is allowed. If D is the horizontal domain of a graph f, D=union B_M, B_M={x in D: |f(x)|<=M}. The convergence-to-z relation on {0,1}^N × R² is Borel by the countable Cauchy/limit inequalities and continuity of finite sums; projecting its intersection with |z_2|<=M proves B_M analytic, hence with the Baire property. If D is nonmeagre, some B_M is comeagre in a bounded nonempty interval J.

Choose nested open intervals J0,J1,J inset by at least δ>0. Select a finite set F of positive b_n arbitrarily late so b_F>2M and sum_F |a_n|<δ. For every G subset F write a_G for its horizontal sum. With D_F the domain using no selected F-index, D=union_G(D_F+a_G), because deleting/adding finitely many terms preserves convergence. B_M∩J0 nonmeagre is covered by translates of D_F∩J1, hence D_F∩J1 nonmeagre. No descriptive complexity of D_F is needed. Both B_M and B_M−a_F are comeagre on J1. Their intersection with D_F∩J1 is nonempty. For such x, adding all F to an avoiding selector gives f(x+a_F)−f(x)=b_F by uniqueness of the graph fibre, contradicting both values bounded by M.

This excludes every nondegenerate interval. The singleton interval must be {0} since the empty selector gives zero; every singleton selector then forces a_n=0 and b_n=0 by the graph hypothesis. This contradicts conditional convergence. All source cases, including arbitrary endpoint inclusion, are covered. I find no flaw.

## New stronger result: bounded-one-sided fibres are exceptional

**Theorem.** For any convergent planar series with sum |a_n|<infinity and nonabsolute vertical convergence, let A be its ordinary achievement set, D its horizontal projection, and A_x its vertical fibre. Both sets

    {x in D: A_x is bounded above},
    {x in D: A_x is bounded below}

are meagre in R. Thus except on a meagre set of horizontal coordinates, every nonempty fibre is unbounded in both directions. In particular any achievement set whose fibres are bounded (not necessarily singletons or finite) has meagre domain.

Proof for upper bounds (lower follows by replacing b_n with −b_n). Fix integer M and P={x in D: A_x subset (-infinity,M]}. It has the Baire property: D and the projection of A∩{y>M} are analytic, and P is their difference. Assume P nonmeagre. Choose bounded open J on which P is comeagre. For each x in P choose some convergent selector with vertical sum y; there exist integers L,N such that y>=−L and every selected contiguous block [i,j] with i>=N has vertical displacement of absolute value <=1. Let P_{L,N} consist of the x in P having such a witness. Their countable union is P. Some P_{L,N}∩J is nonmeagre. By exhausting J with closed inset subintervals, choose δ>0 and nonmeagre P_{L,N}∩J0, with every point of J0 at distance greater than δ from the complement of J. Take K>=N with sum_{n>=K}|a_n|<δ, then T>=K for which the positive vertical mass of the contiguous block F=[K,T] is > M+L+2; possible by divergence. Let Q be its positive indices. For each G subset F the horizontal shift s_G=a_Q−a_G has absolute value <δ. For all x in J0, x+s_G∈J. The set of x in J0 for which x+s_G not in P is meagre; the union over finitely many G remains meagre. Pick x in the nonmeagre witness set outside this union. Take its witness selector and let G be its selected indices in F. Replace G by Q, leaving all other indices unchanged. This is a finite modification, so the resulting selector converges, its horizontal coordinate x+s_G is in P, and its vertical value is

    y-b_G+b_Q >= -L-1+b_Q > M,

since |b_G|<=1 by the contiguous-block Cauchy bound. Contradiction. Thus each P is meagre, and taking the union over M proves the theorem. No Borel selection theorem or stronger property of analytic fibres is assumed.

This argument strengthens A105's graph-specific finite-deletion proof and accommodates all bounded-above or bounded-below fibres even when not uniformly bounded across x. The real-analysis proof is complete; the common [Lean arithmetic core](../../conditional-achievement-full-range-positive-measure/sims/ConditionalRadix18.lean) (blob `be49c479e95fac3356d73ab9ea31ca4de5c7e2e5`) checks the finite replacement inequality, not the Baire theorem.

## Priority and promotion

Independently inspected the original online-first PDF, lines 2300–2304 (p.19) and the convergence definition at p.3, and journal metadata 2018, 152:235–254, DOI as above. Page screenshot request failed, PDF text accessible. Targeted searches on 2026-12-10 for exact question, bounded interval conditional achievement graph, and subsequent achievement-set work found no prior answer. Marchwicki–Vlasák, Filomat 32 (2018), DOI 10.2298/FIL1815471M, settles the distinct harmonic-like full-achievement question, not this graph obstruction. Both nonauthor reviews independently agree on literal source and scoped favorable priority. Therefore the exact A105 original is eligible for internal verification under the repository gate. This is bounded literature evidence, not external peer review or exhaustive priority assurance. A71's sharp positive-measure graph-domain companion and my new one-sided fibre theorem are separate author-level extensions, not new original counts.
