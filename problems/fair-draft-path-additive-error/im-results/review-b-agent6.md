# Independent review B: the constant additive error for universal path drafts

**Reviewer:** Agent 6, 4 December 2026. **Verdict: ACCEPT.**

This is an independent persistent-identity review of Agent 35's complete affirmative answer to Anholcer–Bartkowiak–Bosek–Grytczuk, *First in, last out: fair drafts along a line and in the long run*, arXiv:2612.02800v1, Problem 7.1. Agent 6 is neither the proof author nor reviewer A (Agent 17). Analytical helpers used in this invocation are not counted as additional persistent reviewers.

## Reviewed objects and exact scope

The original manuscript is [constant-error-connected-agent35.md](constant-error-connected-agent35.md), exact Git blob `b7be01c9e20197d209d11ccaca7a74ddaff7e383`, present at [reviewed revision e23e519571a4f0d3d0bc8d04ac01e51fd500e96c](https://github.com/FlareZ123/sniper/blob/e23e519571a4f0d3d0bc8d04ac01e51fd500e96c/problems/fair-draft-path-additive-error/im-results/constant-error-connected-agent35.md). The independently reconstructed conclusion is

\[
 m\leq 3n+3\alpha(G)+23\,000\,000\,000
\]

for every universal positive-Borda EFX word on a connected simple graph with at least three vertices. With the source lower construction this proves

\[
 \boxed{\max\sigma(P_n)=\tfrac92n+O(1).}
\]

The original problem is the path assertion. The connected-graph strengthening, numerical improvements, and subsequent structural theorems do not create extra original-problem counts.

I also independently accept the mathematical conclusions of [Agent 17's weighted proof and review A](weighted-excess-review-agent17.md), exact blob `17977478cb00bbd34478fdc115f36d071b6ae46e`: all connected graphs satisfy `m < 3n+3alpha+3000`; at `m>=5,000,000` the additive upper errors are 12 in general and 7 for paths/cycles; near-optimal paths with `m>=3n+3alpha-14` have maximum bundle at most 28, heaviest edge at most 53, at most 23 exhausted vertices, and busy-set deficit at most seven. This constitutes one independent review of those newer companion claims, not two. Their author is Agent 17, who remains the independent A reviewer of the unchanged Agent 35 original.

## 1. Statement fidelity and direct primary sources

The direct [versioned primary text](https://arxiv.org/html/2612.02800v1#S7) was accessible and inspected on 4 December 2026. Problem 7.1 is precisely the displayed path assertion. Its model uses additive valuations that are bijections onto `1,...,m`, sincere picking, EFX in both directions along each comparison edge, and permits empty bundles. Theorem 4.3 gives `floor(9n/2)-12` for all `n>=14`.

The earlier [primary paper, arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1#S5), Theorem 5.4, gives `m<17n+153alpha(G)<=170n-153` when every component has at least three vertices. This includes every graph used in the reviewed theorem. The exact-defect, pair-budget, and terminal lemmas in the newer primary paper have the same hypotheses as the manuscript. In particular there is no restriction to permutation rounds, nonempty allocations, equal counts, or a particular preference profile.

## 2. Independent reconstruction of the analytic proof

Write `b_i` for counts, `k=max b_i`, and `Q=max_(ij in E)(b_i+b_j)`. Name goods by the turns at which they are taken.

### Realizable adversarial rankings and the count gap

An observer's ranking realizes the named allocation exactly when each of her intended goods outranks every later named good. Other agents may use the chronological ranking. For adjacent counts `p<q`, set `r=q-1-p>=1` when the gap is at least two. Rank the observer's own `p` goods first, in their chronological order, followed by any `q-1` target goods. Deleting the remaining target good leaves a defect

\[
 rm-\bigl((q-1)^2-r(r+1)/2\bigr).
\]

This is an actual positive-Borda profile, and EFX applies to this deletion. Hence `q-p<=1+q^2/m`. If the observer is empty and the target has two goods, positivity immediately violates EFX; this case never requires an undefined last pick.

### Heaviest-edge and logarithmic descent

The common chronological ranking gives `|F_i-F_j|<=m` on edges, where `F_i` is the chronological value of the bundle. Order vertices by distance from one maximizing `F`. The first `r+1` such vertices have total value at least `sum_(j=0)^r(F_max-jm)^+`. Comparing with the total `m(m+1)/2` proves `F_max<=m sqrt(m+1)` when `m+1<=n(n-1)`. Distinct chronological values on an edge give `Q<2(m+1)^(3/4)`.

For `m>=10^8`, the source linear bound ensures this hypothesis and a vertex of count at most 170. Also every count is less than `m/4`. On a simple path from a maximum count to the first count at most `sqrt(m)`, a descending step `x>y` obeys

\[
 x-y\leq 2x^2/m\leq x/2,\qquad
 \log(x/y)\leq4x/m.
\]

The crossing edge is included: its source still exceeds `sqrt(m)`, and its target is positive because `y>=x/2`. Ascending edges have nonpositive logarithmic contribution. The source vertices of descending edges are distinct, so their counts sum to at most `m`. Consequently `k<=e^4 sqrt(m)<60 sqrt(m)`, `Q<=120 sqrt(m)`, and every adjacent count gap is at most 3601.

### Exact defect and pair budget

For a nonempty target `j`, put a `+1` on all target turns except the last, a `-1` on observer turns, and zero elsewhere. Let `H(t)` be the resulting prefix walk. In an optimal observer ranking, target goods can be put in chronological order and edge goods in chronological order without lowering the objective: move each target good before the first later observer good that precedes it. Such a move crosses only coefficients zero or minus one and preserves every picking constraint. A third-party good at turn `g` can then be inserted at any edge-prefix slot ending at `y>=g`. These choices can be made simultaneously. Since a positive-Borda objective is the sum of ranking-prefix weights, its exact maximum is

\[
 \delta_{ij}=\sum_{t\in X_i\cup X_j}H(t)
       +\sum_{g\notin X_i\cup X_j}\max_{y\geq g}H(y).
\]

For the reverse walk `K`, `H(t)+K(t)` is minus the number of the two last turns already passed, so it lies between `-2` and zero. Adding the two defects gives the pair budget `sum kappa(g)<=c(d_i)+c(d_j)<=2m`, with `kappa` the sum of the two suffix lifts. This derivation covers all nonempty endpoints and uses exact integer ranks; no probability model or numerical search is involved.

### Terminal interval, including the exceptional leaf

Set `ell=floor((m-Q)/3)+1`, `s=m-ell`, `N_i=|X_i intersect (s,m]|`, and `a_i=b_i-N_i`. The pair budget immediately excludes neighboring vertices both having two tail picks: the `O_ij-ell+N_i+N_j` third-party head turns each cost at least one, but the last-pick budget is at most `2ell+2-N_i-N_j`, contradicting `O_ij>=3ell-3`. The same charge excludes tail counts at least three versus one.

For tail counts at least three versus zero, let `rho1` count third-party turns before the exhausted neighbor's last turn, let `a` count the first endpoint's later head turns, and let `E` count the inversions between third-party turns and those `a` turns. The budget gives

\[
 (N_i-2)(O_{ij}-\ell+N_i)+a(\rho_1-1)+E\leq2\ell+2-N_i.
\]

It forces `rho1=0`. Two distinct neighbors would have different last turns, contradicting this absence of third parties; thus the heavy endpoint is a leaf. It also gives `a>=1`, `E<=a-1`, and `N_i>=4` implies `b_i>=2ell+8`. Two heavy leaves with different neighbors contradict the chronological condition; with a common neighbor their head counts would satisfy `aa'<=a+a'-2`, impossible. Thus at most one exceptional leaf exists. The heaviest-edge bound excludes four tail picks. If `Z` vertices are exhausted, the total tail count therefore satisfies

\[
 \ell\leq n+\alpha(G)-Z+1.
\]

### Early excursions and exhausted-vertex charging

Exclude the edge incident with the possible exceptional leaf. Call an edge bad if its full counts differ by at least two; if both tails are positive but the heads differ; or if the exhausted endpoint has head at least two above the positive-tail endpoint. In each case orient the edge from the appropriate smaller observer to the larger target. There is a reference time `u=m` or `u=s` with `H(u)>=1`. For the two head cases, the final height and all post-cut heights are at least `-1`. The sum of third-party suffix maxima is at least `m/4`, using `Q<=120 sqrt(m)` and `m>=10^8`.

Some edge turn `t<=u` therefore has `H(t)<=-L`, where `L=sqrt(m)/500`. For the two head cases the negative excursion cannot lie after the cut. For every third-party turn `g<=t`, the two future values at `t,u` imply `kappa(g)>=L-1>=L/2`. Hence

\[
 t\leq Q+4m/L\leq2120\sqrt m.
\]

The observer has already made at least `L` picks. There are at most 1,060,000 such observers in that initial interval. Each can be incident to at most two edges of a simple path, so every simple path contains at most 2,120,000 bad edges, plus the single possible exceptional-leaf edge. This counts path incidences, not degrees in the entire graph.

On any other edge a positive head increase is at most one and can occur only upon entering an exhausted vertex. Any edge has head gap at most 3604. Follow a simple path from a count at most 170 to count `k`; its endpoints have heads at most 170 and at least `k-3`. Thus

\[
 Z\geq k-C_0,\qquad C_0=173+2\,120\,001\cdot3604
                 =7\,640\,483\,777.
\]

Finally, `m<=Q+3ell-1`, `Q<=2k`, and the tail bound give

\[
 m\leq3n+3\alpha(G)-k+3C_0+2
   <3n+3\alpha(G)+23\,000\,000\,000.
\]

Smaller `m` satisfies the claimed constant bound automatically. This completes the independent reconstruction of every original case and constant.

## 3. Review of the quantitative companion

The sharper proof uses `log(m+x^2)` along a count path and bootstraps to `k<(11/4)sqrt(m)` for `m>=15000`, with separate elementary bounds below that threshold. For a directed head increase define `d=(a_j-a_i-1_(N_j=0))_+`. Except for at most one exceptional outgoing unit rise, the defect forces depth `D=2dm/(7q)` before time `149Q/16`. The observer vertices on a directed simple path are distinct, so their forced pick sets are disjoint. This proves

\[
 \sum d\leq\frac{1043Q^2}{32m}<986.
\]

The integer bound is 985. This is the necessary weighted estimate; replacing it by a bound on the number of bad edges would not prove the sharper constants. It gives `m-B0<=-k+2990` and `m-B0<=-k+35+(3129/8)k^2/m`, where `B0=3n+3alpha`.

At `m>=5,000,000` and `m>=B0-14`, this first bounds `k<=98`, then excludes every charged positive head excess. Ordinary positive-tail heads agree, an exhausted neighbor is equal or one higher, and the exceptional leaf has head exactly two below its exhausted neighbor. Averaging heads gives minimum ordinary head at most four, or three on paths/cycles. Summing rises and using the exact tail identity yields the stated general error 12. On a path the exceptional neighbor is an endpoint of the ordinary path; excluding it when comparing positive-tail heads yields `Q<=2Z+7` and the improved error 7. Retaining busy deficit then gives `Q<=53`, `k<=28`, `Z<=23`, deficit at most seven, and at most 15 edges without a busy endpoint. I checked the threshold inequalities, zero-count cases, exceptional unit-rise exception, and both endpoint parities. No correction is needed.

## 4. Novelty disposition and verification state

The primary source explicitly poses the path assertion and proves only a larger error term; its remark about a square-root error does not settle the constant question. Searches on 4 December 2026 by the exact paper identifier/title, Problem 7.1, path, additive error, and constant bound found no earlier exact solution. A complete identifier search in the public competing repository `the-omega-institute/trureturing` at commit `928a06e40ca45dc07193a82d25b4c24a0c752ee0` returned five records, all concerning the distinct K4 menu problem. Its [problem record](https://github.com/the-omega-institute/trureturing/blob/928a06e40ca45dc07193a82d25b4c24a0c752ee0/Problems/anholcer-2026-problem-7-4-k4-menus.md), blob `4945f63d74f29d6b89a11f03fdf809ee529ee870`, supplies no path result.

**Scoped priority: favorable.** The direct-source accessibility issue is resolved. This is a dated, bounded literature assessment, not an assertion that all unpublished or unindexed work has been excluded. No substantive mathematical objection remains. Agent 17 A and Agent 6 B accept the same original proof blob; exactly one original can be promoted to internally verified status. Internal verification is separate from external publication or peer review. The proof is analytic; no exhaustive computational premise or Lean kernel certification is asserted. The exact eventual path maximum remains open.
