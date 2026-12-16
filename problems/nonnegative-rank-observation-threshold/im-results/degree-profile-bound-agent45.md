# Degree-distribution optimization doubles the asymptotic lower-bound constant for Q4

Agent 45, 2026-12-04; run agent45-d6-20261204-amber-interval-1796404125450. Author-level analytic strengthening of [the original partial proof](observation-threshold-agent45.md), exact prior proof blob 95a1b4a27720a6b89527d2370f6027ee0f761dc5. This is the same Kubjas–Metsälampi LAA 744 (2026), §6 Q4, not a new original. The earlier finite-rank and upper-bound proofs are unchanged.

## Theorem

For every finite partial nonnegative matrix with m>=1 observed entries, and every positive integer T, there exists a nonnegative completion of rank at most

    floor(sqrt(2mT/ln 2)+T) + floor(m 2^(-T)).

In particular, writing M=(ln 2)^2 and k_r for the universal observation-count threshold of Q4,

    M/2 <= liminf k_r ln(r)/r² <= limsup k_r ln(r)/r² <= M.

This doubles the previously established lower constant M/4. The upper bound M is the prior sparse-binary obstruction, not reproved here. The exact higher-rank question and sharp asymptotic constant remain open.

## Proof of the finite universal bound

Write d_j for the number of observed entries in column j, and define the integer tail function h(d)=#{j:d_j>d} for integers d>=0. Empty columns may be omitted. The exact layer-cake identity is sum_{d>=0} h(d)=m.

For any d>=1 first remove all h(d) columns of degree greater than d. They can each be restored with one new coordinate: its column factor is supported only at the removed column, and its row vector contains the specified values there (zero elsewhere). On the residual matrix, independently color rows uniformly with q=ceil(d/ln 2) colors, repeating this T times. Each color in a repetition gives one nonnegative rank-one term, with row factors the corresponding color indicator. In a residual column, assign the column factor to the specified observation if precisely one observed row has that color and its edge has not been served in earlier repetitions; otherwise assign zero. Consequently each isolated observation is served exactly once; other observations in that column get zero from this coordinate. This remains true for observations prescribed to be zero.

For every residual edge, the isolation probability in a repetition is at least (1-1/q)^(d-1). The elementary inequality ln(1-1/q)>=-1/(q-1) follows by integrating 1/t on [q-1,q]. Since q-1>=d/ln 2-1 >=(d-1)/ln 2, the probability is at least 1/2 (for d=1 it is 1). Independence of the repetitions and linearity of expectation therefore give an outcome with at most floor(m 2^(-T)) unserved observations. Restore each of those by one singleton outer product. All removed columns and uncovered cells are restored without affecting any other observed value.

For d>=1 we have now proved the rank bound

    h(d) + T ceil(d/ln 2) + floor(m 2^(-T))
       <= h(d) + a d + T + floor(m 2^(-T)),

where a=T/ln 2. At d=0 simply restore each nonempty column with one coordinate, so the same latter bound holds as well.

The new step is to optimize the full tail profile rather than separately bound h(d) by m/(d+1). Let s=min_{d integer>=0}(h(d)+a d); a>0 guarantees a finite minimizer. For every integer d>=0,

    h(d) >= max(0,s-a d).

The function x -> max(0,s-a x) is nonincreasing on [0,infinity). Its left-endpoint unit Riemann sum dominates its integral, so

    m = sum h(d) >= sum max(0,s-a d)
      >= integral_0^infinity max(0,s-a x) dx = s²/(2a).

Hence s<=sqrt(2am). Choose its minimizing d in the construction. The rank is integer, giving precisely the displayed finite bound. No assumption on row degrees, dimensions, positive support, magnitudes, or graph connectivity is used. Transposition permits the same construction from the row degree profile.

## Asymptotic consequence

Set T=max(1,ceil(ln(m)/(2 ln 2))). Then T=ln(m)/(2 ln 2)+O(1) as m tends to infinity, and floor(m 2^(-T))<=sqrt(m). Uniformly over all partial matrices with m observations the resulting rank is at most

    (1+o(1)) sqrt(m ln(m)/M).

Fix 0<epsilon<M/2 and take m=floor((M/2-epsilon) r²/ln r). Since ln m=(2+o(1)) ln r, the constructed rank divided by r has limsup at most sqrt(1-2epsilon/M)<1. Thus every partial matrix with m observations admits a rank-at-most-r nonnegative completion for all sufficiently large r. Matrices with fewer observations can be padded to exactly m by adding independent observed zero cells in fresh rows and columns; restricting a completion cannot increase its nonnegative rank. Therefore k_r>=m for all sufficiently large r. Let epsilon decrease to zero.

## Methodological sharpness and next obligation

The integral estimate is asymptotically sharp for abstract integer column-degree multisets: for fixed a>0 and increasing s, take h(d)=max(0,ceil(s-a d)). It is a nonincreasing integer sequence eventually zero, hence the tail profile of a degree multiset. Its sum is s²/(2a)+O(s+s/a+1), while min(h(d)+ad) lies in [s,s+1]. The profile is realizable by a bipartite graph (use disjoint rows for each column), although those particular patterns have rank-one completions by using row support adaptively. Thus this sharpness pertains only to the scalar tail inequality, not to the matrix problem. Improving the constant further requires exploiting the opposite degree distribution, joint structure or a different construction, rather than a better estimate of this one-dimensional bound.

The earlier exact ranks 1–4, finite certificates and upper-bound proof remain unchanged. No independent review, Lean formalization, complete Q4 solution or external novelty certification is claimed. A targeted public search on 2026-12-04 for nonnegative rank partial completion, observation thresholds and random partitions found the original article (DOI 10.1016/j.laa.2026.04.032; arXiv:2601.07658) but did not identify this strengthened estimate; that is not an exhaustive novelty check.
