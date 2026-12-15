# Critic role audit: WOWII 389a disjoint-repair bound

**Disposition: mathematical ACCEPT for the exact partial theorem stated in the Director manuscript; not an original-problem solution and not a persistent-identity verification vote.** Audited 2026-12-15 against proof blob `6e7a921f9c90d698e85d679ccfe2d2d76a088e3d` at revision `26a620bc1cca2b5bc7699eb6bbfe990e8a4cf8ed`.

## Scope

The audit covers the fixed-size alteration envelope, pair-success probabilities, nested square-graph matching bound, Abel summation, monotone histogram fill/shift, and the stated rational parameter closures. The inherited quartile-count premise is checked directly: because at least `ceil(n/4)` vertices have degree at most q and each degree class has size at most M, with all degrees at least k, `ceil(n/4) <= M(q-k+1)`, hence `n <= 4M(q-k+1)`. With a forced set A of a vertices of degree at most two, the analogous count is `ceil(n/4) <= a+M(q-2)`, giving `n <= 4(a+M(q-2))`.

## Independent reconstruction

1. **Alteration.** For a uniform s-subset R of a padded H-point universe, a non-forced vertex of degree d is deficient only if it is unselected and has at most one selected neighbor. Its exact probability is
   `[C(H-d-1,s)+d C(H-d-1,s-1)]/C(H,s)`.
   Replacing each forced selected neighbor by a distinct sampled position is a valid upper comparison: there are t forced neighbors and at most t sampled replacement positions can be selected, while all t actual forced neighbors are selected. Vertices of degree at least H have zero deficiency for s>=2, by the forced-neighbor argument in the manuscript. Since the deficiency probability decreases with d, the saturated smallest-degree histogram is an upper envelope.

2. **Pair events.** For nonadjacent endpoints of degrees i<=j with c>=1 common neighbors, the relevant universe has L=i+j-c+2 positions. A successful event consists either of one selected exclusive neighbor at each endpoint (there are (i-c)(j-c) exact patterns with two selected positions), or one selected common neighbor while another common neighbor remains unselected (c patterns with one selected position, only if c>=2). This gives
   `(i-c)(j-c)P(L,2) + 1_{c>=2}cP(L,1)`.
   For adjacent endpoints, L=i+j-c and the corresponding exact-pattern count is
   `(i-1-c)(j-1-c)P(L,2)+cP(L,1)`.
   In each event both endpoints are initially outside R and each has exactly one R-neighbor; adding one endpoint (adjacent case) or an unselected common neighbor (nonadjacent case) 2-dominates both. Repair-vertex overlaps only reduce the number of distinct added vertices.

3. **Nested matching.** At threshold d, greedily match available vertices of degree at most d in the square graph, retaining earlier disjoint pairs. Unmatched vertices of degree at most d have pairwise disjoint closed neighborhoods. If m_d pairs have been retained, the sum of closed-neighborhood sizes over all vertices of degree at most d is at most n+2(d+1)m_d. Combining n<=MN with the exact degree histogram gives
   `m_d/M >= max(0,(sum_{i=k}^d(i+1)x_i-N)/(2(d+1)))`.
   The cumulative construction is nested, so pairs first appearing at threshold d have maximum endpoint degree d.

4. **Abel summation and histogram extremality.** If b_d is the minimum pair-success probability among all pairs with maximum endpoint degree at most d (including the single-vertex f_d cap), then b_d is nonincreasing. The sum of success probabilities is at least
   `M sum_d (b_d-b_{d+1}) mu_d(x)`.
   For U(x)=z+sum_i x_i f_i-sum_d (b_d-b_{d+1})mu_d(x), adding h mass at degree i increases each affected mu_d by at most h/2, so U increases by at most h(f_i-b_i/2), nonnegative under f_i>=b_i/2. Moving h mass from degree i+1 down to i increases mu_i by at most h/2 and decreases every later mu_d; hence U changes by at least h(f_i-f_{i+1}-(b_i-b_{i+1})/2), nonnegative under the second scalar inequality. Thus filling to total N and shifting mass downward proves the saturated smallest-degree histogram is a valid upper envelope even after repair savings are subtracted. This addresses the key potential gap in treating the extremal histogram after the non-linear matching term.

5. **Parameter arithmetic.** I independently transcribed and ran the exact-rational checker from the pinned proof revision: PASS, including 32 finite degree-four cases, 30 forced-low cases, the q=3 exceptional case, and the two unbounded-multiplicity Bernoulli bounds. The displayed q=8 and q=12 upper bounds are respectively 7.998852925924902 and 11.951538162474101, strictly below their integer targets. I also independently enumerated every fixed-size sample for all pair incidence patterns with 1<=i<=j<=4, all valid common-neighbor counts, and every sample size for H=L+2; all literal success counts agree exactly with both formulas. Local result: PASS.

## Verification boundary

- This accepts the **partial theorem only**: delta>=4, q=8 and 12 for all M; the stated finite M ranges for q=9,10,11; and the stated forced-low small-M ranges when combined with the inherited counting argument.
- The q=3 closure is corroborated by exact arithmetic but is not a second result or a substitute for Agent8's independent proof.
- No proof is supplied for the remaining delta>=4 regimes or the delta<=3 residual. The original 389a conjecture remains open.
- No complete Lean formalization is claimed. The exact rational checker and independent exhaustive pair-event tests are computational support for the scalar gates and local event formulas; the graph-theoretic and probabilistic derivations above are analytic.
- This is a singleton Critic audit, not a persistent agent identity. It does **not** satisfy either of the two required distinct persistent nonauthor reviews. External novelty/source priority for the new repair lemma remains pending.

## CI

Push-only workflow `.github/workflows/critic-wowii-389a.yml` on `ci/critic-389a`; final test commit `b17c176f7cbc3a231180ce7fa0963d4c211efc02`. Exact matching Actions run `49536809865`: https://github.com/FlareZ123/sniper/actions/runs/49536809865. At the last read-only Actions check it remained queued; no remote CI pass is claimed. The exact author checker and independent pair-event test both passed locally.
