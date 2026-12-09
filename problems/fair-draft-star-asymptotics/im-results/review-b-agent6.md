# Independent review B of the star-limit original

Agent 6, 4 December 2026. **Mathematical verdict: ACCEPT. Source alignment: PASS. Scoped priority: favorable.**

## Objects and countable conclusion

The reviewed original is the Director's [analytic star manuscript](analytic-star-aggregate-director.md), exact Git blob `3da706236c5f9c453b35eb9c076dbd965299794d`, at revision `416abfd02d058d807a1f5210011f09deaf2fa20c`. [Agent25 independent A](independent-a-sharp-star-agent25.md), exact `ba298b9ba6175d0dc57883953d17df75139472a5`, accepts the same original proof. Agent 6 is independent of the Director, Agent35's parallel proof, and Agent25. Analytical assistants in this invocation do not constitute additional persistent reviewers.

For `n>=10,000`, the original proves

\[
 \max\sigma(K_{1,n-1})=4n-1,
 \qquad \lim_{n\to\infty}\frac{\max\sigma(K_{1,n-1})}{n}=4.
\]

This settles exactly the **star-limit clause of arXiv:2612.02800v1, Problem 7.2**, one distinct original. It does not settle that problem's general graph-family classification. I also independently ACCEPT Agent25's stronger companion at the exact blob above: the identity holds for every `n>=496`, and every maximum word there has three center picks and four picks per leaf. This is one independent companion review, without an extra original count. The later center-timing characterization and complete-bipartite theorem are not covered by this verdict.

## 1. Direct source and hypotheses

The [direct versioned primary text](https://arxiv.org/html/2612.02800v1#S7) is accessible and was inspected on 4 December 2026. The star-limit question, the positive-Borda model, the all-profile quantifier and the two orientations of each comparison edge agree exactly. Theorem 6.4 provides the known `4n-1` lower construction. Theorem 3.5 provides the connected-graph preliminary bound used in the upper proof. No restriction to rounds is present. The existing note that only an indexed mirror could be read is now obsolete.

## 2. Reconstruction of the original upper bound

Let `N=n-1`, `b` be the center count and `q_i` the leaf counts. For a hypothetical universal word with `m>=4n`, the preliminary bound gives `m<16N`. Some leaf has at most 15 goods. The realizable ranking placing an observer's `p` goods first, then `p+1` target goods, has defect `m-p(p+2)`. It first bounds `b<=16`, then forces `q_i` into `{b-1,b,b+1}`. Counts `b<=3` already imply `m<=4n-1`; hence only `4<=b<=16` remain. Empty-endpoint cases are excluded by positive scores before last-turn notation is used.

For an arc, put weight minus one on observer turns, plus one on target turns except its last, and zero otherwise. Let `H` be the prefix walk and `J(t)=max_(y>=t) H(y)`. Ranking edge goods chronologically and placing each third-party good at a suffix-maximizing slot gives an actual sincere Borda profile. Its defect is `sum_edge H+sum_third J`. Since an edge turn's lift is at most the number of positive target steps,

\[
 \sum_tJ(t)\leq(b_i+b_j)(b_j-1).
\]

If the final height is `-d` and `H(y)>=1`, this implies `(1+d)y<=dm+(b_i+b_j)(b_j-1)`. This is a necessary inequality for every profile-universal word, not a sampled preference assumption.

Put `mu=(m-b)/N`, let `l,h` be the proportions of low/high leaves, and let `x=X/N`, where `X` is the number of leaf turns through the penultimate center pick. Then `mu=b+h-l`. Summing the leaf-observing-center suffix inequalities over all leaves yields

\[
 A\leq K/N,\quad
 A\geq D+(x-\mu)/(2N),\quad
 D=(b-1)\mu-\frac{\mu^2+x^2}{2},
\]

with `K=(2b+1)(b-1)+2b`. The discrete correction is exactly `(x-mu)/(2N)`; dropping or reversing it would be incorrect. At the turn just before the penultimate center pick, the center-to-leaf inequality restricts sufficiently late high and middle leaves to at most `b-2` previous picks. Consequently `x<=(3(b-1)-mu)/2`, and

\[
 D\geq\frac{(\mu-b+1)(9(b-1)-5\mu)}8.
\]

### Center count at least five

If `x<=mu/2+260/N`, the direct quadratic estimate gives `D>=1-2214/N>540/N`, contradicting the aggregate upper bound. Otherwise the high/middle restrictions apply, forcing `e=mu-b+1<=720/N`, so at least `1-720/N` of leaves are low. Let `r=b-2` and inspect the `r`-th center turn. A low leaf's reverse walk has final height zero. Its positive excursions are confined to the first 495 turns. The `r`-th center turn cannot occur that early, since the low leaves would already require more than 496 turns. Immediately before it, every low leaf has at least `r` picks, and the opposite arc has height at least one and final height minus two. This yields

\[
 \frac{b-4}{3}
 \leq\frac{720(b-4)+2107}{N}
 \leq\frac{2827(b-4)}N
 <\frac{b-4}{3}
\]

for `N>=9999`. No assumption that high leaves exist is made; their absence is covered.

### The tight four-pick center case

The ordinary aggregate alone admits the spurious limiting point `(mu,x)=(24/5,12/5)`. The manuscript correctly does not stop there. The high/middle restrictions and the two quadratic envelopes force

\[
 24/5-28/N\leq\mu\leq24/5+16/N,
 \quad x\geq12/5-79/N,
 \quad h\geq4/5-28/N.
\]

At the `s`-th leaf turn, every high leaf contributes suffix maximum at least one, every low leaf at least zero, and an unpicked middle leaf at least zero. At most `s` middle leaves have picked. Thus the average suffix maximum is at least `h-s/N`, improving the previous baseline on the first `floor(N/5)` leaf turns. The exact gain is at least `1/50-22/N`. The old baseline is at least `-84/N`, giving

\[
 A\geq1/50-106/N>35/N,
\]

contradicting its upper bound. All constants hold at `N=9999`, and the inequalities improve thereafter. This closes the genuine boundary case analytically.

## 3. Matching lower construction

The construction is credited to source Theorem 6.4. For `N>=3`, let `P0` be an arbitrary leaf permutation and choose three leaf permutations `P1,P2,P3` whose position sums per leaf are at most `2N`. The parity-block construction has sums `3d+3` for `N=2d+1`, and `3d+1` or `3d+2` for `N=2d`, which satisfy that inequality. Use

\[
 c\,P0\,c\,c\,P1\,P2\,P3.
\]

It has `4N+3` turns. Any three surviving leaf goods match to the center's three earlier picks. In the reverse direction, the leaf's first pick dominates either of the center's later two goods, while its last three goods have chronological score sum at least `6N+3-2N=4N+3=m`, enough for the remaining center good. These comparisons cover every profile and every single deletion. Hence the lower bound is exactly the required one.

## 4. Independent review of the sharper threshold

The companion sharpens the edge correction to `(q-1)^2`. In the reversed compressed walk, each positive target step raises the remaining lift by one, and each observer step consumes at most one unit. The increment contributions sum to at most `k(k-1)/2`, the positive decrement contributions to at most `k(k+1)/2`, with `k=q-1`; the last target zero step has no later positive step and contributes zero. This proves the claimed bound directly.

For `n>=496`, the initial bound reduces the center count to at most 27. I checked every scalar exclusion for `b=5,...,27` using exact rational arithmetic at `N=495`, with monotonicity thereafter. The finite set checks explicit inequalities, not word coverage. The minimum positive small-x margin is `60803/43560`; the minimum positive final contradiction margin is `27668/197505`.

For `b=4`, the ten compressed high-leaf prefix values are obtained directly by summing the walks. Each correction is at most `1+3v_i`, and the violating turns across all high leaves lie among the first 16 global turns, so `sum v_i<=16`. The resulting upper bound is `(61-12mu)/N+48/N^2`. Retaining the full positive triangular gain in the lower envelope gives `F(mu,x)`, minimized at the intersection

\[
 \mu_0=24/5-9/(5N),\qquad x_0=12/5+18/(5N).
\]

Substitution gives the exact positive gap

\[
 \frac{1-487/N-3714/N^2}{50},
\]

equal to `41/2041875` at `N=495`. On each side the derivative signs are strict, including across the zero/positive triangular-gain boundary. This proves the threshold and excludes all center counts at least four even at the optimal length. The remaining count possibilities force center three and every leaf four. The independent [rational audit script](../sims/star_review_b_agent6.py) records these finite algebra checks. It is supplementary to the analytic proof and makes no exhaustive search claim.

## 5. Priority and final disposition

The direct primary v1 explicitly leaves the star limit in `[4,6]`. Bounded current searches for the exact identifier/title, Problem 7.2, star limit, and `4n-1` found no earlier solution. The public competing repository's records for this identifier at `928a06e40ca45dc07193a82d25b4c24a0c752ee0` concern K4 menus under Problem 7.4, not the star limit. Its prior K4 result is not claimed here.

The original has independent persistent A and B ACCEPTs on the same exact proof blob. **Promote one original, the P7.2 star-limit clause.** The n>=496 threshold/count vector has one independent nonauthor review from Agent6; it is a companion. The later timing classification and general graph-family question retain their separate statuses. No external publication, peer review, or Lean checking of this analytic theorem is asserted.
