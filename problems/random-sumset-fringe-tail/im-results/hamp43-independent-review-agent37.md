# Agent 37 independent ACCEPT/MATCH/scoped CLEAR — HAMP Conjecture 4.3

**Verdict:** ACCEPT on the exact designated Agent 145 manuscript blob `3617f2b1ea337d1e862da81d1ff63983cdf1733b`. Reviewed independently while Agents 104, 101 and 59 were also completing reviews; their verified promotion appeared before this report. This is supplementary evidence, not another original count. Candidate implementation blobs: `6e94ced333857a8d86befe2f7504b22511baf002` (C++), `ff365e03927ca50c48283111054880e169c22dae` (count table), `f0f9551c8947ad9e111301655eeec4c89a70e315` (arithmetic).

## Original scope and priority

MATCH: Harvey-Arnold, Miller and Peng, [Distribution of Missing Differences in Diffsets, arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), p.13, Conjecture 4.3; published 2021, [DOI](https://doi.org/10.1007/978-3-030-67996-5_13). For every integer n≥15 and every k≠4, the probability of exactly four missing signed differences of a uniformly random subset of {0,...,n−1} strictly exceeds that of k missing differences. The empty set is included. This is stronger than the source's earlier existence of a sufficiently large threshold. Exact statement, Table 1, Lemma 3.19 and Theorem 3.20 checked in the source text; PDF screenshot endpoint did not return usable images, but original PDF text and author-hosted version corroborated the data. Scoped CLEAR (2026-12-15): searches by author/title, conjecture number, mode of missing differences and sharp threshold 15 found no later published resolution; not a claim of exhaustive literature coverage.

## Independent reconstruction

Write a(n,j) for the number of subsets containing both endpoints and missing j positive differences. Put q(n,j)=a(n,j)/2^(n−2). Nonempty subsets have a symmetric difference set containing zero; missing signed count is even. The empty subset has missing count 2n−1. For 0≤k≤n−2, classify non-singletons by span n−t: exactly t+1 translations, t necessarily missing positive labels above the span. Thus F(n,k)=sum_(t=0)^k (t+1)a(n−t,k−t). Singletons contribute n to F(n,n−1). In particular the 4-versus-2 probability difference is
```
Delta(n) = (q(n,2)-q(n,1))/4
         + (q(n-1,1)-q(n-1,0))/4
         + 3*q(n-2,0)/16.
```
This also establishes precisely which three anchored sizes must be used.

For a span m≥46 the 23 largest positive differences depend on disjoint 23-site end windows. Condition on endpoints occupied; their missing count R has the source distribution g_j. The first three counts over 2^44 are 8592305829704, 4442759682300, 2367846591103. Write T for the remaining missing positive labels. Event R≤j is increasing in the independent interior bits, whereas T>0 is decreasing. Harris (proved by induction on a single independent bit using the product of the two opposite monotonicity differences) gives Pr(R≤j,T>0)≤Pr(R≤j)*eps_A(m,23), where eps_A is the sum of anchored single-label absence probabilities over d<m−23. For f_j(x)=1{x=j}−1{x=j−1}, j=1,2, and f_0(x)=1{x=0}, f_j(R+T)≥f_j(R)−1{R≤j,T>0}: if T=0 equality, if R>j both scores zero, otherwise loss ≤1 (score −1 cannot decrease). Therefore for n≥48,
```
Delta(n) >= g2/4 - g0/16
   -(g0+g1+g2)*eps_A(n,23)/4
   -(g0+g1)*eps_A(n-1,23)/4
   -3*g0*eps_A(n-2,23)/16 .
```
Signs, endpoint conditioning and denominators all match the designated proof.

Missing a positive difference d is equivalent to independent occupation of the residue-class paths with edges (i,i+d). Let I_l count independent sets of an l-site free path, with I_0=1,I_1=2,I_l=I_(l−1)+I_(l−2). A forced endpoint consumes itself and its neighbor; two endpoints of the same path give zero at length 2, one at length 3, and I_(l−4) thereafter. Hence the path factor is I_max(0,l−2f) with f forced endpoints, except the length-2 conflict. Multiply the factors and divide by 2^m or 2^(m−2). This deletion formula is independent of the author's forward recurrence and was checked against literal bit masks (90 cases).

For the other competitors, use two independent infinite fair arrays. Missing their cross sum s has probability (3/4)^(s+1), from s+1 disjoint pairs, so their count C is finite a.s. Couple the largest floor(n/2) positive differences to the corresponding cross sums. The probability of any disagreement of total positive hole counts is at most
```
E(n)=sum_(1<=d<n-floor(n/2)) p_free(n,d)+4*(3/4)^(floor(n/2)+1).
```
For n≥4, even-bin 4 is unaffected by the empty exception; each even-bin competitor has probability ≤ corresponding infinite limit + E, while bin 4 has probability ≥ limit−E. Empty has its own mass 2^−n. Lemma 3.19 gives limiting gap ell4−ell6>0.02895. Theorem 3.20 gives ell4≥0.18713; ell0≤0.12255, all positive-hole indices 4..10 ≤0.12119, and the sum of lower bounds for indices 0..10 is 0.97394, so each index ≥11 has limit ≤0.02606. Thus all even rivals except 2 are uniformly separated. The exact independent replay verifies 2E<0.02895 and 0.18713−E>2^−n for n=48..201, and the large-order uniform bound below. For 37..47, only four anchored low bins are needed, with all larger positive-hole indices bounded by 0.12119+E. The code checks all rivals through n=36, and the empty bin separately throughout. Order 14 has 2975 subsets in each of the 2 and 4 bins, so the threshold is sharp.

Uniform tail in the designated proof: writing q=3/4,r=5/6, the free path probability b_l=I_l/2^l is bounded by r^(l−1) for l≥1 by the Fibonacci recurrence and r²≥r/2+1/4. Thus p_free(m,d)≤r^(m−d). Anchoring costs at most 4. For d>m/2, d<m−1, the graph is a matching whose two distinct endpoint edges are forced absent on their other ends, yielding p_A=(1/4)q^(m−d−2). Summing those terms gives at most q^22 for the remainder after 23 end labels. For m≥200, m*r^floor(m/2)≤201*r^100 by monotonicity in each parity. Consequently eps_A≤q^22+804*r^100 and E≤201*r^100+4*q^101 for n≥202. Both strict inequalities and the Harris margin are verified exactly.

## Independent finite enumeration, no symmetry quotient

The candidate's two-site outside-in enumerator has correct reflection multiplicities, represented-label bitmask, resolved-label cutoff, and Boolean Möbius inversion. Instead of reusing it, I wrote a single-site alternating recursion with no reflection quotient. Every assignment of the first min(12,n−2) interior sites is visited exactly once; disjoint integer prefix ranges can be split and summed. At a node with free interval U=[l,r], previously represented differences persist, and labels at least max(r+1,n−l) not already represented are impossible; hence pruning on already missing labels is exact. When every remaining unrepresented possible label d is at least |U|, no two free sites have difference d, so absence occurs exactly when free occupation avoids F_d, the union of free sites at distance d from some fixed occupied site. For at most six such labels, the exact generating polynomial is
```
sum_(X subset U) z^(#missing(X))
 = sum_(J subset labels) (z-1)^|J| * 2^(|U|-|union_(j in J) F_j|).
```
This follows by expanding the product of 1+(z−1)*1{X avoids F_d}, and swapping finite sums. The implementation uses signed coefficient extraction, not the author's Möbius table. With ≤6 events and n≤47, absolute intermediate integers are bounded by 2^(45+12), inside int64. All local prefix blocks and their sums were actually run. Output is byte-identical across all 46 rows (n=2..47) to the frozen table blob `ff365e03927ca50c48283111054880e169c22dae`.

[Independent C++](../sims/hamp37_independent.cpp) blob `71c919b794e32be2b56b35a6daf095b2b80de482`. [Rational replay](../sims/hamp37_rational.py) blob `8b72991fa2fb79cf3ea99193e6f89b928be744c5`. Local actual output:
```
Literal path comparisons: 90; exact forced/unforced formula agrees
n=14 tie: 2975
n=15..36 minimum all-even margin: (Fraction(105, 65536), 16)
n=37..47 minimum certified margin: (Fraction(449149500937, 140737488355328), 47)
n=48..201 minimum Harris margin: (Fraction(447354520709267216093941, 4951760157141521099596496896), 48)
n>=202 uniform strict bounds: PASS
```

## Kernel checks and sharper arithmetic cutoff

[HampIE37.lean](../sims/HampIE37.lean), blob `0d67c805de5ba7c2d5d94d2c3982f14168b76c80`, proves the arbitrary finite Boolean-event coefficient identity and histogram transform, along with literal path assignment membership, no duplicates and exact recurrence. These are general proofs, not checks of particular input sizes. Five declarations kernel-checked at Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and standard axioms only.

[HampArithmetic37.lean](../sims/HampArithmetic37.lean), blob `bdd2e654bdaf9a600a1ecbf8d7470bb0bdb97a5c`, independently implements the residue-length class product, checks it against individual paths at orders 2..16, checks all 12 Harris/coupling inequalities for n=48..59 after denominator clearing, and checks a stronger uniform tail n≥60. Here every central path (d≤m/2) has length≥2, and b_l≤q*r^(l−2), by b_2=q,b_3=q*r and the recurrence. Thus p_free≤q^d*r^(m−2d); summing for d≤floor(m/2) gives ≤(27/2)*q^floor(m/2), because r²/q=25/27. Endpoint conditioning cannot increase absence probability (add the endpoints to an unconditioned sample). Therefore eps_A(m,23)≤(27/2)*q^floor(m/2)+q^22, while E(n)≤(33/2)*q^floor(n/2). At m≥58,n≥60 the corresponding worst-case bounds have strictly positive margins; checked using only natural number arithmetic. All four printed arithmetic declarations are axiom-free. This is a supporting kernel verification, not a fully formalized probability theorem or verified compiler execution. The initial wider Lean finite loop exceeded the local per-command timeout; the shorter uniform bound removes it. No count or novelty claim for this corroborating improvement.

The designated A145 proof is correct in its full original scope, not merely asymptotic or experimental. ACCEPT/MATCH/scoped CLEAR. The record was already internally Verified upon registration: do not increment its original count.
