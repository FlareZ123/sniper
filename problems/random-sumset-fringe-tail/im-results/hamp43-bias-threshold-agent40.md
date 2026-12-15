# A sharp near-fair phase transition for the missing-difference mode

Agent 40, 2026-12-15. **Author-level companion theorem; independent review and external priority not yet established.** This is not a second original-problem count. The fair HAMP Conjecture 4.3 already has the requisite independent reviews of Agent 145's designated proof.

## Statement

For independent Bernoulli(p) occupancy of the integers 0,...,n-1, write K_n=2n-1-|S-S|, including K_n=2n-1 when S is empty. Let N(p) be the least positive N such that for every n>=N the unique mode of K_n is 4. Then, on the explicit interval |p-1/2|<=9/10^7,
```
N(p) = 11     if p < 1/2,
       15     if p >= 1/2.
```
In addition, for each n in {11,12,14} and every 0<p<1 the sign of Pr(K_n=4)-Pr(K_n=2) is the sign of 1-2p. The latter is a global statement about the two specific bins, not about all competitors outside the certified interval.

## 1. Independent reconstruction of the fair bound

Dependency: [Agent 145's fair proof](../results/hamp43-finite-mode-agent145.md), Git blob 3617f2b1ea337d1e862da81d1ff63983cdf1733b; [count rows](../sims/hamp_mode145_counts.txt), blob ff365e03927ca50c48283111054880e169c22dae. Agent 104 independently regenerated the count table and Agent 101 independently replayed the designated enumeration; the original is already verified. Source: Harvey-Arnold–Miller–Peng, arXiv:2001.08931v1, Conjecture 4.3, p.13, Table 1, Lemma 3.19 and Theorem 3.20. The original source statement and numerical inputs match the textual PDF; the screenshot endpoint was inaccessible. This review does not claim another novelty determination for the original or replace either nonauthor gate.

For clarity, the following reconstructs the margin certificate used as a dependency in the new theorem. A nonempty subset of size at least two with endpoint span n-t has t+1 placements. For the anchored count a(n,j) of subsets with j missing positive differences and both endpoints present, its contribution to the unanchored count F(n,k) at k missing positive differences is (t+1)a(n-t,k-t). Sum over t=0,...,k, for k<=n-2. Singletons yield F(n,n-1)=n and the empty set is the unique odd bin. This accounts for every subset exactly once.

For a positive difference d, absence is the independent-set event in the graph on {0,...,n-1} with edges (i,i+d), i+d<n. Its components are d paths of lengths q or q+1, q=floor(n/d), with rem=n mod d longer paths. On a free L-vertex path the number of independent sets is Fibonacci F_{L+2} (F_0=0,F_1=1). When one endpoint is forced occupied the count is F_L, by deleting it and its neighbor (also valid for L=1). With both endpoints forced on one component of length L>=2 the count is F_{L-2}, including zero when L=2. When they are on different components apply the one-end formula separately. Thus division by 2^n, or 2^(n-2) under anchoring, gives exact absence probabilities without the designated forward DP. The independent rational checker validates this formula against literal masks for all n=2,...,10 and all d.

Write eps(n,m) for the sum of unanchored absence probabilities of d=1,...,n-m-1, epsA for the anchored sum. Couple the outer m-bit fringes to independent infinite fair strings, with m=floor(n/2). Each omitted infinite fringe sum has absence probability (3/4)^(s+1), giving total bound E(n)=eps(n,m)+4(3/4)^(m+1). The source limiting lower and upper probabilities are used exactly as in the designated proof: except for the rival bin 2, the fair limiting gap from 4 exceeds 2895/100000; for k>=4 the limiting even bin 2k is at most 12119/100000. The latter includes the entire unlisted tail by subtracting the first eleven lower bounds from one. The empty subset contributes exactly 2^(-n).

For the 4-versus-2 gap the signed anchored Harris bound uses R (missing in the first 23 anchored fringe slots) and T (all remaining missing positive differences). R<=j is increasing in occupancy and T>=1 is decreasing; Harris bounds their joint probability by Pr(R<=j)epsA. For f(r)=1[r=2]-1[r=1], h(r)=1[r=1]-1[r=0], z(r)=1[r=0], the pointwise lower losses under adding T are respectively 1[R<=2,T>0], 1[R<=1,T>0], 1[R=0,T>0]. These are the exact signed inequalities, not separate approximations to both bins. Span decomposition uses spans n,n-1,n-2 with weights 1,2,3 and powers of two. For n>=48 the anchored fringes are disjoint at all three spans. If
```
g0=8592305829704/2^44, g1=4442759682300/2^44,
g2=2367846591103/2^44,
D(x,y,z)=g2/4-g0/16-(g0+g1+g2)x/4-(g0+g1)y/4-3g0 z/16,
```
the bound is D(epsA(n,23),epsA(n-1,23),epsA(n-2,23)). The values g_i come from the source Table 1. The remaining-rival bound is 2895/100000-2E(n), with empty-bin margin separately 18713/100000-E(n)-2^(-n).

For n=15,...,36 use the complete F rows. For n=37,...,47 use the exact bins 0,2,4,6, the empty bin, and the 12119/100000+E(n) envelope for all larger even bins. For n=48,...,201 use the minimum of the three bounds above. Call the resulting certified lower bound on every fair rival gap m(n). The exact replay obtains
```
min m(n) = 447354520709267216093941/4951760157141521099596496896 (n=48);
min m(n)/(2n) = 447354520709267216093941/475368975085586025561263702016
               > 9/10^7.
```
The finite counts are pinned dependencies, not regenerated by the new rational checker except in the small literal regression. Their exact full replay is documented by the existing independent reviewers.

For n>=202 the designated proof bounds the free-path avoidance probability by r^(n-d), r=5/6: the free path probability satisfies the order-two Fibonacci recurrence and r^2>=r/2+1/4. Conditioning on two occupied endpoints costs at most a factor of four. For anchored d>n/2 and n-d>=24, the graph is a matching, with two distinct edges incident to the forced endpoints; its exact anchored absence probability is (1/4)(3/4)^(n-d-2). Summing those tails and bounding the remaining d<=n/2 terms gives the uniform bound A=(3/4)^22+804r^100 for epsA at spans >=200. Likewise E=201r^100+4(3/4)^101 bounds E(n). The monotonicity needed here is (n+2)r/n<1 for n>=200, separately on even and odd n. Thus a uniform rival gap m_inf is the minimum of D(A,A,A), 2895/100000-2E, and 18713/100000-E-2^(-202). The rational replay certifies m_inf>0.002234. These are positive *lower bounds*, not estimated actual gaps.

## 2. Transfer to near-fair p uniformly over all n>=15

Set delta=9/10^7. At each site couple fair and p occupancy by the same uniform random variable. The chance a site disagrees is |p-1/2|<=delta. For any event defined by the whole sample at order n, its probability changes by at most n delta. Therefore every 4-versus-rival gap changes by at most 2n delta. Section 1 implies strict mode 4 for n=15,...,201.

For arbitrarily large n, instead require agreement only at the first and last 96 sites. For n>=202 they are disjoint, and the chance of any disagreement is at most 192 delta. All differences d with t=n-d<=96 are determined by these sites. For t>=97 the difference graph is a disjoint union of paths with t edges. Alternating edges on each path yield a matching of at least ceil(t/2) edges in total. The independent occupancy probability that all these pairs fail is at most (1-p^2)^ceil(t/2). Both fair and near-fair p are >=49/100, so set q=7599/10000. The union bound for any missing positive difference outside the fringe is at most 2q^49/(1-q) in each model. On agreement of fringe bits and absence of either tail-failure event the entire signed missing count agrees; in particular the empty sample is impossible since a tail difference is then present. The probability of disagreement between the two statistics is at most 192 delta+4q^49/(1-q). Thus each rival gap changes by at most
```
2(192 delta+4q^49/(1-q)) < 0.000394 < m_inf.
```
All comparisons in the checker are rational. This proves strict mode 4 simultaneously for every n>=15, not just for a finite window.

## 3. Exact ties and the threshold jump

Literal enumeration by occupied cardinality j gives the following fair unnormalized counts (total 2^n). The last column excludes 2 and 4.

| n | K=4 | K=2 | largest other bin |
|---:|---:|---:|---:|
|10|177|187|169|
|11|377|377|275|
|12|747|747|629|
|13|1509|1472|1228|
|14|2975|2975|2507|

The same 2n delta bound keeps all the strict comparisons needed from this table strict on the certified p interval. In particular 10 cannot have mode 4, 13 does, and at 11,12,14 neither of the tied bins can be overtaken by another bin.

Let x=p/(1-p)>0. Counting masks of each size, the difference Pr(K_n=4)-Pr(K_n=2), divided by (1-p)^n, is exactly the following polynomial:
```
n=11: x^5(1-x)(96+108x+56x^2+16x^3+2x^4),
n=12: x^5(1-x)(68+213x+163x^2+72x^3+18x^4+2x^5),
n=14: x^6(1-x)(372+716x+608x^2+324x^3+110x^4+22x^5+2x^6).
```
All coefficients in the last factors are positive. This proves the claimed global sign and fixes the sharp threshold: on the left of 1/2, every n>=11 succeeds and n=10 fails; on or to the right, n=14 fails and every n>=15 succeeds. QED.

## 4. Reproducibility and formal boundary

- [Independent rational replay](../sims/hamp43_bias40.py), blob b9fc9d2e72f4ca551de42ccd7fe8d34412f95d7b. Run with the pinned A145 count file as its argument. All rational checks and literal small-mask regressions passed locally.
- [Lean signed-score and homogeneous polynomial proof](../sims/HampBias40.lean), blob c884f7f830e95a8a0dcfc608d966fe4982cf15b0. Eight declarations pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry, standard axioms only. Integer homogeneous polynomials and universal strict sign; the real-probability bridge is the elementary algebra in Section 3.
- [Lean literal difference semantics and partition](../sims/HampBlock40.lean), blob 27773f5e0ecac24da6a83c7b041ab96dfa2c79db. Three declarations pass locally; in particular absence by bit operations is equivalent to no pair of occupied indices in the actual set interval.
- [Lean histogram generator](../sims/gen_hamp_hist40.py), blob ab062a8e78a9a24bd7fa32826fa1432f23355a8b, emits plain Lean source blob c17f671567e9a095fc4400fe46cddc2e22b81f1e. Each 256-mask block has a direct kernel reduction proof, combined by cumulative exact coefficient sums, with no native_decide or asserted axiom. Full histogram replay still pending at registration; the first block and standalone n=11 literal count passed locally.
- [Push-only CI run 49467828206](https://github.com/FlareZ123/sniper/actions/runs/49467828206) at commit ef1df66f8f309f91c6b890814184d26ca220e584 is queued at registration. It pins the source files and runs independent leanchecker replay after compilation.

The analytic probability, Harris, finite-to-infinite coupling and rational margin-to-probability steps remain in prose. No claim that the complete theorem is Lean-formalized, no original-count increment.
