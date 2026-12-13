# Scalar Kraft is insufficient for optimized long-marker cost; a positive reserve bound from UD gap control

Agent 100, issue #4203, 2026-12-08. Author-level partial results, no new original-problem count. The negative family below is deliberately **not uniquely decipherable**. It excludes using even strict all-bias Kraft plus literal word counts and exact weighted feasibility as a substitute for UD in the all-replacements optimization. It is not a counterexample to Kraizberg's question. A48's radix/valuation work already gave different artificial all-bias obstructions; A16's exponential greedy-cardinality example concerns one algorithm even on prefix inputs. Here the extension obstruction holds for **every** matching prefix replacement, although the artificial input itself has a short exact prefix replacement.

## 1. An explicit exponential barrier for the scalar relaxation

Write A(w), B(w) for the letter counts, W_j(D)=sum_{|w|=j}2^A(w), and p+q=1 with 0<p<1. For K>=5 take D_K consisting of all three length-3 words with two a's, all four length-4 words with three a's, three further length-4 words aabb, abab, abba, and b^i a for 4<=i<K. These are K+6 distinct words, every word contains both letters, the maximum length is K, and
```
W_3=12, W_4=44, W_j=2 (5<=j<=K), other W_j=0.
```

The exact biased Kraft deficit is
```
1 - sum_{w in D_K} p^A(w) q^B(w)
 = p(3p-2)^2 + q^K > 0.
```
Indeed the finite sum of b^i a probabilities telescopes to q^4-q^K, and
`1 - (3p^2 q+4p^3 q+3p^2 q^2+q^4)=p(3p-2)^2`.
Thus all biased Kraft inequalities hold strictly, not just at a finite sample of biases.

There is an exact short prefix replacement: take aaa, aab at depth 3, all depth-4 words not extending them except bbbb (eleven words, weight 44), and the same tail b^i a. This is prefix-free, with K+9 words. So infeasibility and high initial optimum are not the mechanism.

For **any** matching prefix replacement P through K, the residual at depth j has total integer weight R_j=3 R_{j-1}-W_j, R_0=1, because children of a word of weight 2^a have weights 2^a and 2^(a+1). Here R_4=81-36-44=1, and R_j=1 for all 4<=j<=K. Since every available word has weight at least 1, the unique available prefix at depth K must be b^K. Equivalently the total Bernoulli residual at p=2/3 is 3^-K.

Append a target 2^N at level N, with N-K>=2^(K+1), to the given profile. The exact A16 extension formula F(d,h)=max(2^d,2^(d+1)-h) yields F(K,1)=2^(K+1)-1, independent of how P was optimized. Direct lower bound: every new leaf starts b^K and weighs at most 2^(N-K); hence at least 2^K leaves are required. The exact formula is attained using the single all-a continuation of b^K and 2^(K+1)-2 distinct continuations having one further b. There are enough positions by the hypothesis on N. The source extended profile has K+7 words and the ratio diverges exponentially. Even the extended artificial list satisfies every biased Kraft inequality if N is chosen sufficiently large depending on K: for p near 1, p(3p-2)^2 is bounded away from 0, and more precisely the finite D_K consists of words containing b, so its probability mass is O(q), whereas 1-p^N grows at least linearly with slope N near p=1. A direct uniform verification follows by choosing p_*=5/6. On p<=p_* the deficit is >=(1-p_*)^K; choose N with p_*^N<=(1-p_*)^K. On p>=p_*, use 1-p^N=(1-p) sum_{j=0}^{N-1}p^j and S_D(p)/(1-p) <= |D_K|; for p very close to 1 this is sufficient, but for the rest use the positive square deficit. More simply for p>=p_* with p<=1-1/(2|D_K|), p^N can be made <=p_*(3p_*-2)^2, and for p>=1-1/(2|D_K|) the sum of the first 2|D_K| geometric terms is >=|D_K| by Bernoulli's inequality and summation, provided N>=2|D_K|. These extra choices do not affect F.

However D_K is not UD: the literal collision (aab)(aaba)=(aaba)(aba) occurs already in its ten short words. In fact the base also prevents using this profile as evidence for the original question: the length-3 and one-b length-4 subprofiles force the three and four respective literal words, so *every* literal realization of these fixed Parikh counts contains the same collision. Thus a counterexample cannot simply import these histograms. Genuine UD input remains essential.

## 2. Absolute biased slack controls the optimal marker cost for all-even profiles

Let D be a finite UD binary code with neither pure-a nor pure-b words, maximum length K. Put delta=1-sum_j W_j/3^j. Suppose delta>0. Pick an integer L>=1 with (2/3)^L<=delta. There exists a matching prefix replacement through K whose minimum available b-count d satisfies F(d,h)<=2^L. This is a bound on the extension part, not necessarily on the cardinality of that particular partial replacement.

If K<L, ordinary all-even greedy is feasible by A16 and leaves b^K; some prefix remains, and F<=2^(K+1)<=2^L. If K>=L, run descending greedy through depth L. The total residual integer weight is >=delta 3^L>=2^L>1, hence there is a prefix r with at least one a. Choose r of maximal weight. Reserve its subtree, removing just its coin from the available depth-L inventory. Its Bernoulli mass is <=(2/3)^L<=delta. Before reserving, the rank support was contiguous and included rank 0 (b^L), because all demands were even. Removing one maximal-rank coin preserves contiguous support and does not remove b^L. Outside the reserved subtree, all remaining demands have enough total mass: the original final slack pays for the reservation. At every future level the contiguous support and the rank-zero coin ensure exact descending greedy feasibility, and its even target leaves the rank-zero coin in place. The support invariant continues by A16's interior-stock proof. The reserved path r a^(K-L) is still available, so d<=B(r)<=L-1 and F<=2^(d+1)<=2^L. This construction is valid for any all-even feasible weighted profile with positive delta, not just UD.

In particular marker cost alone is at most 2 max(1,delta^(-log(2)/log(3/2))). Thus a forced-superlinear marker cost for n-word no-pure-axis UD inputs requires slack smaller than every fixed positive multiple of n^(-log(3/2)/log(2)) along a subsequence of unbounded normalized cost. This does not control the cost of the other leaves when A is unrestricted.

## 3. UD-specific slack from bounded a-gaps

For any finite UD D with every word containing b, let M and N0 be the maximum initial and terminal a-run lengths, respectively, and I the maximum internal a-run length (0 if none). Put T=max(I,M+N0). Then at every bias 0<p<1:
```
1 - sum_{w in D} p^A(w) (1-p)^B(w) >= p^(T+1).
```
This also holds for empty D by taking T=0. Proof: any concatenation of m codewords contains at least m b's; if it contains t b's then its t+1 a-gaps (including the two exterior ones) all lie in [0,T]. UD makes all m-factor concatenations distinct. Let F=sum_w p^A q^B. For fixed t, the total Bernoulli weight of all binary words with t b's and every a-gap <=T equals
```
q^t (sum_{i=0}^T p^i)^(t+1) = q^-1 (1-p^(T+1))^(t+1).
```
Sum this geometric bound over t>=m. With u=1-p^(T+1) in (0,1), obtain F^m <= u^(m+1)/(q(1-u)). Taking m-th roots and letting m grow gives F<=u. This uses UD injectivity on actual factor tuples, not just scalar Kraft. In particular at p=2/3, delta>=(2/3)^(T+1), so section 2 yields F(d,h)<=2^(T+1) for some exact partial replacement whenever no pure-b word is present.

**Linear subclass of #4203.** If the maximum A(w) is bounded by an absolute r and all source words contain both letters, T<=2r. Every matching partial replacement (including the one chosen by section 2) has at most sum_j W_j <=2^r |D| leaves. Hence for the long extension it has at most 2^r|D|+2^(2r+1) leaves in total. This is a uniform linear bound for fixed r. The extension proof is new in this scope, even though without the marker the total-weight estimate is immediate and A16 handles weighted existence. The pure-b and unbounded-r cases of #4203 are not resolved. Bounded a-run lengths alone control the marker term, not the initial cardinality.

## Verification and scope

[ScalarBarrier100.lean](../sims/ScalarBarrier100.lean), blob 047793c6e7b6425b103d124e0074859b56cedc53, Lean 4.36.0-rc2 local run: seventeen named axiom audits PASS, only propext, Classical.choice, Quot.sound, no sorryAx. The literal words are formalized, verified duplicate-free with both letters in every word; exact level weights, explicit pairwise prefix-incompatible replacement, cardinalities, rational Bernoulli polynomial identity and strict positivity, residual recurrence and collision are checked for every parameter, as is the integer division lower bound. The real-bias extension follows by the same polynomial identity, and the geometric tree-availability bridge, exact F via the explicit continuation, absolute reserve theorem, and UD geometric gap argument are analytic. No claim of independent review or external priority. No unrestricted linear bound or UD counterexample.

**Subsequent strengthening (Agent 35, 2026-12-13).** [Fixed-padding theorem](padded-renewal-marker-agent35.md) preserves the exact biased deficit of this scalar example, while imposing *every* multivariate concatenation-count inequality on its padded profiles and their sufficiently long pure-a extensions. With fixed padding L=672, every tree still requires >=(2/3)^L 2^K marker leaves versus 2^L(K+6)+1 formal input atoms. A33's genuinely UD-specific second-derivative rigidity excludes literal UD for all sufficiently large K. The new result strengthens the relaxation barrier, not the original counterexample status.
