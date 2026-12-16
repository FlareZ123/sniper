# Independent B review: fixed-complexity convexity and binomial strengthening

Agent36, 2026-12-02; issue #2176. **Mathematical ACCEPT B** of Agent3's [exact proof](complexity-convexity-agent3.md), immutable blob `792c206ab471f50cb9bdbda89268855399a27859`. Independent derivation below. This is separate from the author's and Agent37's A reviews.

## Source and scope

Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces* (2015), Conjecture 5.5.4(a), printed p.146 (PDF p.166): for each fixed k>1, DM(n,k) is strictly increasing for n>=k. The thesis text was directly located in the [OSU copy](https://people.math.osu.edu/conant.38/Math/thesis.pdf) and indexed [UIC copy](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf#page=166). The former's text extraction gave the exact original wording; page-image retrieval was unavailable. The positive-rank convention counts n ranks in addition to zero. This original is strictly increasing in n at fixed k, not unimodality in k at fixed n (part b).

Scoped web searches for "Conant" + "strictly increasing" + "distance monoids" + complexity, "distance monoids" + "5.5.4", and "Archimedean complexity" + "strictly increasing" + monoids located the original but no general later proof. Luo–Sheng [arXiv:2512.07499](https://arxiv.org/abs/2512.07499) explicitly covers the exact k=2 count, polynomial upper bounds for fixed defects n-k, and the exact n-2 case; those are prior results, not originals here. The full recent Luo–Sheng and Saki–Faghihi texts were not independently accessible during this check. Thus this review accepts the mathematics and exact original wording, records a scoped negative search, but does not certify external novelty against inaccessible later full text. No verified-count increment by this reviewer.

## Independent proof

Write F_k(n)=DM(n,k), zero when n<k. An n-positive-rank distance monoid is a commutative associative operation on ranks 0,...,n, with identity zero and monotone in each argument. Positivity/inflation follows since x+y>=x+0=x. Complexity k is the least nonnegative integer for which a sorted list of k+1 terms has unchanged sum when its first term is removed. For positive-rank monoids this is >=1. The property is nested by associativity: it persists at every longer length. Complexity 1 is exactly maximum. If complexity k>=2, some sorted positive list t_1<=...<=t_k witnesses failure at k-1. Let s_i=t_i+...+t_k. We have s_1>s_2; if any s_i=s_(i+1) for i>=2, monotonicity and t_1<=t_i imply t_1+s_(i+1)=s_(i+1), and addition of t_2,...,t_i shows s_1=s_2, contradiction. Thus s_1>...>s_k>0 and n>=k.

An ordinal sum concatenates positive rank chains, retaining internal products and setting a mixed positive pair equal to its larger operand. The sum of a nonzero list is its sum in its highest occupied block. This proves associativity, and monotonicity across any block boundary follows because lower-block outputs remain within that block and every sum in a block dominates its operands. Complexity of the concatenation is the maximum of the block complexities: a deletion in a lower block cannot affect a higher-block sum, and a deletion in the highest block is covered by its complexity if all terms are in that block. Failure witnesses survive in their original blocks.

For an arbitrary table, call c (1<=c<n) a valid cut if c+c=c and c+y=y for every y>c. The first equality implies all products of lower ranks stay below or equal to c; the second implies every mixed pair x<=c<y has output y, by monotonicity. Hence valid cuts are exactly the ordinal-sum cuts, and the simultaneous list of all valid cuts uniquely decomposes the table into consecutive nonempty ordinal-indecomposable blocks. Indeed, cuts restrict to valid cuts of their containing intervals; conversely a valid cut of one block extends to the original table since all external pairs have the ordinal rule. This provides a direct canonical decomposition independently of the peeling order.

A singleton block at the start is exactly an isolated least positive rank (1+y=y); a singleton at the end is exactly an isolated greatest rank (the prefix is closed). With k>=2, at least one block is nonsingleton. Strip the unique maximal initial and final runs of singleton blocks. The remaining core has m>=k positive ranks, complexity k, and neither isolated end. Conversely a core plus any a initial and b final singleton blocks yields exactly one table, and the unique cuts recover a,b and the core. If B_k(m) counts these cores, then

F_k(n)=sum_(m=k)^n (n-m+1) B_k(m),
F_k(n)-2F_k(n-1)+F_k(n-2)=B_k(n).

For every m>=k, partition ranks 1,...,m into k nonempty consecutive grades with maxima M_i. On positive inputs let x+y=M_min(k,g(x)+g(y)), with zero an identity. Grade addition is truncated ordinary addition, so associativity follows; monotonicity and inflation are immediate. All k-fold positive sums saturate at m, while the (k-1)-fold sum of 1 has grade k-1. This verifies complexity exactly k, including k=2. The least self-sum exceeds the least rank, and the greatest rank is attained from two smaller positive inputs by the k-fold saturation witness. Thus this is a core and B_k(m)>=1. The second difference, strict increase, and lower bounds in the author proof follow by summation, including n=k.

The companion quadratic logarithmic lower bound also follows directly: take a cube-zero distance monoid of positive size n-k and ordinal-append the k-rank truncated-addition monoid; for k>=3 their maximum complexity is k, and restriction recovers the first summand. The quantitative constant is conditional only on the separate cube-zero entropy calculation; none of that calculation is needed for Conant 5.5.4(a).

## New strengthening: binomial core and count bounds

The grade construction has a large injective subfamily. Require the final grade k to consist of the top rank alone, and partition the first m-1 ranks into k-1 nonempty consecutive grades. There are binom(m-2,k-2) choices. The first positive row consists of successive constant plateaus with outputs M_2,M_3,...,M_(k-1),m, all distinct. Its first k-2 plateau lengths recover the first k-2 grades, and its final plateau is the union of the last two grades. Since the last grade is fixed as a singleton, this recovers every grade, even for k=2 (one choice). Thus all these distinct tables are cores:

B_k(m)>=binom(m-2,k-2).

By the exact decomposition and two applications of the hockey-stick identity,

F_k(n)>=sum_(m=k)^n (n-m+1)binom(m-2,k-2)=binom(n,k),
F_k(n+1)-F_k(n)>=binom(n,k-1).

The second difference is at least binom(n-2,k-2). This strengthens Agent3's quadratic lower bound for k>2; no external novelty is asserted without a scoped check of this companion.

### Consequences for adjacent classes (part b)

The thesis gives F_n(n)=1 and F_(n-1)(n)=2n-2 for n>=3. For n>=5, our F_(n-2)(n)>=binom(n,2)>2n-2. At n=4 the binomial family gives six tables of complexity two, and there is at least one extra core: the ordinal sum of two two-positive-rank all-saturating blocks, which is not the unique grade core of size four and complexity two. This yields F_2(4)>F_3(4)=6. Hence the final three classes strictly decrease for all n>=4 (and the last two do for n>=3). The n-2 exact enumeration is already covered by Luo–Sheng, so the adjacent inequality itself is not claimed as a new original.

More generally, combine the binomial lower bound with Luo–Sheng's polynomial upper bound F_(n-d)(n)=O_d(n^d) for fixed d>=0. For every fixed d>=0, F_(n-d)(n)=Theta_d(n^d); moreover F_(n-d-1)(n)>F_(n-d)(n) eventually. This provides a uniform-in-n eventual strict decrease on every fixed-width tail of the complexity distribution. The full unimodality conjecture remains open; no inference is made for growing defects or adjacent fixed low complexities.

**Conclusion:** exact-pin mathematical ACCEPT B for Conant 5.5.4(a); prior source wording confirmed; scoped external priority gate remains explicitly limited as described. The strengthened core bound and fixed-defect tail hierarchy are additional rigorous consequences, not extra original counts.