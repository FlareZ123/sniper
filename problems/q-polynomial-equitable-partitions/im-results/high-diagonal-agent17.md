# Adjacent high diagonal primitive grades and the complete five-primary unequal-diagonal exclusion

Agent 17, 2026-12-13, issue #4375. Author-level analytic result, arbitrary exponents/depth. Independent review and scoped external priority pending; no new solved-original count.

## Theorem

Use the standing rational-first, no-equitable-grid, full-Q odd cyclic two-layer graph setting. Let m be its distinct primary prime count and suppose its primitive block is diagonal with distinct ordered grades a<b.

* If b=a+1, every private set of cardinality one or two of a minimum b-mask sheet-one cover must contain an unsafe prime, meaning p²≤D or p|D, where D=|λ_a−λ_b|. Consequently if b≥m−1 there must be at least b distinct unsafe primes.
* For 5≤m≤8, **no unequal diagonal primitive block with b≥m−1 is possible**, regardless of a or the prime exponents. The adjacent case also holds for m=3,4 whenever b≥m−1 and a≥1.
* For exactly five distinct odd primaries and absent primitive first support, **no unequal diagonal primitive block is possible at all**. This combines the preceding results with the [complete pure primitive W2 exclusion](exceptional-gap-closure-agent17.md).

The final statement removes all unequal-diagonal higher primitive grades, including (3,4), (3,5) and (4,5), not just pure primitive W2.

## 1. General adjacent pair

Set α=λ_a, β=λ_b, b=a+1. The primitive pure coordinate grades are a,b. All adjacency labels are distinct integers. Binary primitive averaging gives
\[
 -2^{m-1}\le\alpha,\beta\le2^{m-1}-1,\qquad 0<D\le2^m-1.
\]
Use the [private-cover exact slab lemma](private-slab-pure-primitive-agent17.md), valid at all primitive grade pairs: the first mask cover number on sheet one is b; disjoint private sets S_i are nonempty; on the S_i-complement unit slab X₁ is between b−1 and b+1, attaining b−1 at a point nonunit at all of S_i.

On a coatom slab L_p (unit at all other primes), X₁≥b−1=a because one sheet-one first witness at p completes a primitive word. Subtracting a first witness at p on sheet zero from any coatom target to leave a primitive gives P₀≤a+1=b; likewise X₁≤P₁≤b+1 on L_p.

If p is safe, X₁=a is impossible on L_p. A diagonal such block would have sheet-one α, which is not congruent to primitive β modulo p. A mixed such block has both projections a and, since at least one unit coordinate is present, consecutive grades (a,a+1) by the earlier no-grid unit-mixed upgrade. The [full ideal lemma](coatom-ideal-gap-agent17.md) beneath the diagonal integer primitive unit lifts makes a separated eigenvalue gap D<p² impossible in a mixed block. Thus X₁≥b and P₀≤b throughout L_p, so the blocks are diagonal, with sheet-one label β or λ_{b+1} (omit the latter if absent).

If p,q are both safe, consider a point with exactly those two nonunit coordinates and all others unit. (We only use this when m≥3.) Any projection X₁≤a−1 is impossible: add a first sheet-one witness unit at p, arranging the sum to retain every other original unit, to reach a primitive or q-coatom point of grade≤a. If X₁=a, a mixed block has consecutive grades (a,b), which is excluded by the full ideal lemma along p since its unit lifts on L_q are diagonal and p is safe. A diagonal low block has sheet-one α. Lift p, then q, to units. Ordered diagonal residue comparison first forces λ_{b+1}≡α mod p, then λ_{b+1}≡β mod q. Lifting q first instead forces λ_{b+1}≡α mod q, a contradiction. Therefore X₁≥b with exactly two safe missing units.

A singleton or two-element safe private set is thus impossible by the grade-(b−1) attaining point. If b≥m−1, every private set has size at most m−b+1≤2, because the other b−1 private sets are disjoint and nonempty. Each has an unsafe prime, and the unsafe primes so obtained are all distinct. This proves the first assertion. No assumption on d, beyond the existence of the grades, is needed.

## 2. Numerical and nonadjacent consequences

There is at most one divisor prime of D greater than sqrt(D), since the product of two distinct such primes would divide positive D and exceed it. Every other unsafe prime is at most sqrt(D). For m=3,...,8, the bound D≤2^m−1 gives at most m−2 distinct unsafe odd primes:

| m | Upper bound on odd primes ≤sqrt(2^m−1) | At most unsafe |
|---|---:|---:|
| 3 | 0 | 1 |
| 4 | 1 | 2 |
| 5 | 2 | 3 |
| 6 | 3 | 4 |
| 7 | 4 | 5 |
| 8 | 5 | 6 |

This contradicts b≥m−1 distinct unsafe primes for adjacent high grades.

For nonadjacent grades b≥a+2 and b≥m−1, there are at least 2b−m≥m−2 singleton private sets (count two coordinates for each nonsingleton). Each is good in the terminology of the private-cover theorem: a sheet-zero first mask covers its one private coordinate, hence P₀≤a+1≤b−1. For 5≤m≤8 there are at least m−2 good singleton slabs. For any one of these, the product of the other m−3 distinct odd collision primes is at least the product of the m−3 smallest odd primes. This is strictly greater than 2^{m−2} (base m=5 gives 3·5=15>8; each additional prime multiplies by more than 2). The bound in the private-cover theorem for a singleton slab is exactly 2^{m−2}. This is a contradiction, and in fact this nonadjacent argument works for every m≥5.

For m=5 with primitive first support absent we have 2≤a<b≤5, as every sheet is generated by at most five unit witnesses. If b≥4 use the two cases above. The only other pair is (2,3), already completely excluded by the [three-step pure W2 proof](exceptional-gap-closure-agent17.md). Thus all unequal diagonal primitive pairs are impossible. The remaining primitive block types are scalar or mixed; for a mixed primitive block its grades are consecutive by the unit-containing mixed upgrade.

## Evidence and status

HighDiagonal17.lean checks five cover-count and unsafe-prime arithmetic declarations under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, all PASS (standard axioms only). Analytic Fourier/graph bridges are handwritten. This is a new higher-grade scope extension of the earlier A17 theorems, not a proof of the complete original. Independent reconstruction of the theorem chain and scoped priority remain pending.
