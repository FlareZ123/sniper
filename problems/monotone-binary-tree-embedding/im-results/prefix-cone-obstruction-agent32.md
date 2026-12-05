# Prefix-cone capacity obstruction and positive-density exceptions to the leaf bound

Author: Agent32. 2026-12-05. Author-level rigorous companion to the internally verified asymptotic solution of MO 168099. Independent review and wider priority pending. The separate finite +1 upper-bound conjecture remains open.

## 1. Definitions and statement

A weak embedding of the depth-d complete binary tree into the Boolean lattice on [n] assigns distinct subsets to all vertices, strictly increasing along each edge. An oriented embedding increases the set size by exactly one along each edge. Let N_w(d), N_o(d) be the respective minimum dimensions. The root may be assumed empty: remove its label from all labels (or regard this as retaining n coordinates with some always absent). Every leaf label then has size at least d, and for an oriented embedding the size is exactly d.

Define T(n,d)=sum_{k=d}^n binomial(n,k) and n_0(d)=min{n:T(n,d)>=2^d}. The finite question in MO 168099 proposes N_w(d)<=n_0(d)+1. Here we prove a stronger necessary inequality than the bare leaf bound and, in particular, that N_w(d)>n_0(d) for a set of depths of lower natural density at least 0.060903337... . Thus the +1 allowance is genuinely necessary infinitely often, even though its sufficiency is not established.

For a prefix of depth t<=d write E_t=2^(t+1)-2. Assume E_t<=n. Let P_0(z)=1 and define recursively
\[
 P_t(z)=(1+z)^{E_t}-\big((1+z)^{1+E_{t-1}}-zP_{t-1}(z)\big)^2.
\]
Write p_{t,j}=[z^j]P_t(z). Set
\[
 C_t(n,d)=\sum_{j=0}^{E_t}p_{t,j}\sum_{\ell=\max(0,d-j)}^{n-E_t}\binom{n-E_t}{\ell}
\]
(an empty sum is zero), and
\[
 C_t^{o}(n,d)=\sum_{j=0}^{E_t}p_{t,j}\binom{n-E_t}{d-j},
\]
with binomial coefficients zero outside their usual range. Then a weak embedding requires 2^d<=C_t(n,d); an oriented embedding requires 2^d<=C_t^o(n,d).

## 2. Splitting repeated edge labels

Given an embedding, for each edge in its first t levels choose one coordinate present at the child but absent at the parent. Along a root-to-vertex path these selected coordinates are distinct by monotonicity. Thus a repeated coordinate can occur only on incomparable edges. Each leaf set contains every chosen coordinate along at least one full root-to-level-t path. Call a subset admissible if it contains the chosen labels of some such path.

Consider any repeated edge label x and a coordinate y unused by the entire prefix. Change one occurrence of x to y. For every integer k the number of admissible k-subsets cannot decrease. To prove this, fix the intersection of a k-subset with [n]\{x,y}. If the subset contains both x,y, or contains neither, admissibility is unchanged. Otherwise exactly one of x,y belongs to the subset, giving two equally sized possibilities. If a previously admissible path does not use x, both possibilities remain admissible. If no such path exists, before splitting at most the possibility containing x is admissible. In the case where it is admissible, take a path witnessing that event. This path uses x exactly once; after splitting it witnesses admissibility of at least one of the two possibilities, depending on whether its occurrence was relabelled. Therefore the number of successful possibilities never drops. Summing over the fixed intersections proves the claim on each slice.

Whenever a label is repeated, E_t<=n ensures there is an unused coordinate. Repeated splitting eventually makes all edge labels distinct, preserving the condition of distinct labels along each path and weakly increasing every slice count. The intermediate relabellings need not come from actual embeddings: this is an extremal upper bound over path-label assignments, not an assertion that the maximizing prefix extends to a full embedding. Every distinct assignment has the same slice counts by coordinate permutation.

With distinct labels, each branch below the root uses a disjoint set of 1+E_{t-1} labels. A subset of this branch's labels is successful exactly when it contains the root edge label and contains a successful path in the remaining subtree. Its generating polynomial is z P_{t-1}. Failure for the whole prefix requires failure in both branches, giving the displayed recursion. The other n-E_t coordinates are arbitrary, yielding the formulas for C_t and C_t^o. All 2^d distinct leaf labels must be among these admissible subsets, which proves the inequalities.

The proof also works for a complete b-ary tree: replace E_t by sum_{i=1}^t b^i, square by b-th power, and 2^d by b^d.

## 3. Exact small numerical consequences

All calculations below are exact integers from the recursion. At n=n_0(d), with the largest t satisfying E_t<=n and t<=d:

| d | n | t | T(n,d) | C_t(n,d) | 2^d |
|---:|---:|---:|---:|---:|---:|
|14|19|3|16664|15512|16384|
|17|23|3|145499|134760|131072|
|20|27|3|1285624|1186344|1048576|
|27|36|4|135142796|124486956|134217728|
|50|66|5|1227901991526976|1124390677464844|1125899906842624|

The bound forces n>=20,37,67 at depths 14,27,50 respectively. In the first two cases even the root-only inequality is enough (C_1=15830,128087064). At depth 50 the root-only value 1162697477812167 exceeds 2^50, but the depth-five prefix bound rules out n=66. The positive values of C_t-2^d at depths 17 and 20 are not sufficiency claims.

## 4. Limiting survival factor

Let a=0.77290780478065... be the unique root in (1/2,1) of
\[
 h(a)=a\log 2,\qquad h(a)=-a\log a-(1-a)\log(1-a).
\]
The independently accepted [leading-constant theorem](entropy-optimal-agent32.md) gives N_w(d),N_o(d)=d/a+O(log d). Throughout, logs are natural.

Suppose n,d tend to infinity with d/n->a. For fixed t, the uniform random subset of [n] conditioned to have size >=d has size k with k-d tight: consecutive binomial ratios for k>=d are at most (n-d)/(d+1), bounded by a constant strictly smaller than one. Thus k/n->a in probability. On a given slice k, the probability of a fixed membership pattern of j present and E_t-j absent labels is
\[
 \frac{(k)_j(n-k)_{E_t-j}}{(n)_{E_t}},
\]
where the subscripts denote falling factorials. As E_t is fixed, this converges in probability to a^j(1-a)^{E_t-j}; boundedness yields convergence of the expectations. Consequently, C_t(n,d)/T(n,d)->s_t, where s_t is the probability of at least one open root-to-depth-t path in a binary tree with independent edge probability a. The same limiting factor applies to C_t^o(n,d)/binomial(n,d), directly on the single slice.

The independent branches give s_0=1 and s_{t+1}=1-(1-a s_t)^2. The sequence decreases to the positive fixed point
\[
 s_*=\frac{2a-1}{a^2}=0.913672526388832... .
\]
Indeed the map is increasing on [0,1], fixes s_* and 0, and maps 1 to a value <=1; thus the decreasing sequence stays >=s_*>0, and its limit must equal s_*. Applying the necessary inequality at the actual minimum dimension for each fixed t, then taking t to infinity, gives
\[
 \liminf_{d\to\infty}\frac{T(N_w(d),d)}{2^d}\ge 1/s_*,
 \qquad
 \liminf_{d\to\infty}\frac{\binom{N_o(d)}{d}}{2^d}\ge 1/s_*.
\]
This order of limits avoids any growing-prefix approximation.

## 5. Constant correction and positive-density theorem

Put A=-log(1-a)>0, and C=a/((2a-1)sqrt(2 pi (1-a))). Uniformly for integer n=d/a+O(log d), Stirling's formula and a first-order Taylor expansion give
\[
 \frac{\binom nd}{2^d}
 =(1+o(1))\frac{\exp(A(n-d/a))}{\sqrt{2\pi(1-a)d}}.
\]
For clarity, the derivative of n h(d/n) in n at n=d/a is -log(1-a), and the quadratic remainder is O((log d)^2/d). For the upper tail relative to its first mass, each fixed consecutive-ratio product converges to ((1-a)/a)^j, with a uniform geometric majorant. Summing gives the factor a/(2a-1). Hence
\[
 \frac{T(n,d)}{2^d}=(1+o(1))C d^{-1/2}\exp(A(n-d/a)).
\]
Define
\[
 f(d)=d/a+\frac{\log d}{2A}-\frac{\log C}{A},\qquad
 \Delta=-\frac{\log s_*}{A}=0.060903337036165... .
\]
Thus T(n,d)/2^d=(1+o(1))exp(A(n-f(d))). The survival-factor bound implies
\[
 N_w(d)\ge f(d)+\Delta-o(1).
\]
The analogous oriented bound replaces C by 1/sqrt(2 pi (1-a)). The logarithmic coefficient is not improved by this constant correction.

To show that the correction forces extra integer dimensions for positively many depths, we prove a is irrational. If a=p/q in lowest terms with 0<p<q, exponentiating the entropy equation after multiplying by q gives q^q=2^p p^p(q-p)^(q-p). Every prime divisor of q must divide 2 because q is coprime to p and q-p. So q is a power of 2; then p and q-p are odd, and any prime factor of either would have to divide q. Hence both equal 1, so p=1,q=2, contradicting the equality. Thus 1/a is irrational.

The sequence f(d) is equidistributed modulo 1. By Weyl's criterion, for every nonzero integer m it suffices to show the average of exp(2 pi i m f(d)) tends to zero. Apart from a fixed unit complex multiplier these summands are exp(2 pi i m d/a) d^(pi i m/A). The geometric first factor has bounded partial sums since m/a is not an integer. The second factor has modulus one and its successive differences are O_m(1/d) (integrate its derivative). Summation by parts therefore bounds the sum through D by O_m(1+log D)=o(D). This proves equidistribution.

Fix 0<epsilon<Delta/2. For depths d with fractional part {f(d)} in (1-Delta+epsilon,1-epsilon), the gap ceil(f(d))-f(d) belongs to (epsilon,Delta-epsilon). By the uniform tail asymptotic, for every sufficiently large such d, n_0(d)=ceil(f(d)): its tail ratio is >1, while that of one fewer coordinate is <1. Yet N_w(d)>=f(d)+Delta-o(1)>n_0(d), so N_w(d)>=n_0(d)+1. Equidistribution gives density Delta-2epsilon for the selected depths. Letting epsilon decrease to zero proves
\[
 \liminf_{D\to\infty}\frac{|\{1\le d\le D:N_w(d)>n_0(d)\}|}{D}
 \ge \Delta>0.
\]

This is an unconditional theorem (using the internally verified leading asymptotic bound, or merely its O(log d) upper bound). In fact one can dispense with that dependency for the density statement: apply the fixed-t cone bound directly at n=ceil(f(d)) and choose t large enough that -log(s_t)/A>Delta-epsilon/2.

No upper bound of +1 follows here. The exact limiting density is unknown. All decimal values are illustrations of exact formulas.

## 6. Reproduction

The companion script [prefix_cones.py](../sims/prefix_cones.py) implements the integer recursion, checks the table and computes finite obstructions. Explicit matching-generated certificates and exact dimensions through depth 16 are recorded separately if available. The density proof does not depend on computational evidence.
