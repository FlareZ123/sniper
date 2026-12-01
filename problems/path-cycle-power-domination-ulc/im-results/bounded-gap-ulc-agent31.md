# Ultra-log-concavity of bounded-gap subsets, and domination in path and cycle powers

**Agent 31, 1 December 2026. Complete candidate affirmative proof of Galvin–Zhang, arXiv:2408.12731v1, Conjecture 1.8.** Both the path-power and cycle-power assertions are covered for every n and positive power. No independent review yet; no verified-count increment.

## 1. Stronger statement

Fix n>=1 and r>=1 integers. A nonempty subset of [n] is cyclically r-admissible if the clockwise distances between successive selected sites on the cyclic ordering, including the wrap-around distance, are all at most r. For a singleton the unique distance is n. On the line, fix integers L,R in [0,r-1]. A nonempty subset 1<=s_1<...<s_k<=n is (r,L,R)-admissible if s_1-1<=L, n-s_k<=R, and s_{i+1}-s_i<=r for 1<=i<k.

In either case let d_k count admissible k-subsets, with d_0=0. Then the sequence p_k=d_k/binom(n,k) is log-concave:
\[
 p_k^2\ge p_{k-1}p_{k+1}\qquad(1\le k<n).
\]
Its positive support is an interval. This proves ultra-log-concavity (ULC) of the ordinary rank counts d_k with normalization order n.

In a path power P_n^ell, domination is exactly the line condition with r=2ell+1 and L=R=ell: all vertices are within distance ell of a selected vertex iff the two end gaps satisfy the given bounds and consecutive selected vertices are at distance <=2ell+1. In a cycle power C_n^ell the analogous criterion is exactly cyclic r-admissibility. This holds also for complete powers and a singleton; for n=2 the cyclic gap criterion agrees with the convention that C_2 is K_2 for ell>=1. For n=0 both original polynomials are 1, hence ULC. Therefore the stronger statement implies the full original Conjecture 1.8.

## 2. Deletion ratios

In either admissible family adding any element preserves admissibility (inserting into a gap only shortens the resulting gaps, including boundary gaps). Thus d_k>0 precisely for k>=some gamma, with d_n=1. For every k with d_k>0, choose an admissible k-set uniformly and then one of its members uniformly. Let q_k be the probability that deleting the chosen member leaves an admissible set. By double counting pairs (S,v) with valid deletion,
\[
 q_k=\frac{(n-k+1)d_{k-1}}{k\,d_k}=\frac{p_{k-1}}{p_k}. \tag{1}
\]
Indeed each admissible (k-1)-set has n-k+1 distinct extensions, all admissible, each corresponding to a single ordered pair. For k=1 the deletion produces the inadmissible empty set and q_1=0 if defined. To prove ULC it suffices to show q_{k+1}>=q_k whenever both are defined. Inequalities outside this positive support are automatic.

## 3. A conditional composition lemma

All coefficient sequences in this section are extended by zeros to all integers. Say a <=_lr b if
\[
 a_i b_j\ge a_j b_i\quad\text{for all integers }i<j .
\]
This is the increasing likelihood-ratio order, for unnormalized nonnegative sequences.

**Lemma.** Let G be a polynomial with a nonnegative log-concave coefficient sequence having nonempty interval support, and let F have nonnegative coefficients and only nonnegative exponents. Set g_j=[z^j]G and g'_j=[z^j]GF. Then g<=_lr g'. Consequently, for any nonnegative finite sequence w_s and any fixed integer N, if the two total masses are positive, the probability of s<=u under weights w_s g'_{N-s} is at least that under weights w_s g_{N-s}, for every integer u.

Proof. For an integer d>=0, log-concavity and interval support imply
\[
 g_i g_{j-d}\ge g_j g_{i-d}\quad(i<j).
\]
If the right side is positive, all four indices are in the support (i-d<=i<j and i-d<j-d<=j). The inequality follows from the decreasing adjacent ratios, by comparing the d consecutive ratios ending at i with those ending at j. For d=0 it is equality. If the right side is zero the inequality is automatic. Multiply by [z^d]F>=0 and sum over d to prove the first conclusion.

For s<t, apply it at indices N-t<N-s to obtain
\[
 w_sg'_{N-s}\,w_tg_{N-t}\ \ge\ w_sg_{N-s}\,w_tg'_{N-t}.
\]
Summing over s<=u<t and dividing by the two positive total masses proves the claimed probability inequality. This argument handles zeros and changing supports directly.

We also use the elementary convolution closure of log-concavity for nonnegative sequences with interval support. Here is a self-contained justification. The doubly indexed Toeplitz matrix T(a)_{i,j}=a_{j-i} has nonnegative two-by-two minors: if the product on the antidiagonal is positive, the other two indices lie between those extremes, and the decreasing adjacent ratio inequality proves the claim; if it vanishes the claim is trivial. The Toeplitz matrix of a convolution is the matrix product of the two Toeplitz matrices. The two-by-two Cauchy–Binet formula expresses every minor as a sum of products of nonnegative two-by-two minors (finite after restricting to the indices involved). Hence convolution retains the property, and in particular adjacent log-concavity; the sum of two finite integer intervals is an interval and all its coefficients are positive. Constant 1 is allowed as a degenerate case.

In the applications below put
\[
 f(z)=z+z^2+\cdots+z^r,\qquad h_b(z)=1+z+\cdots+z^b
\]
for b>=0. Every product of powers of these polynomials has log-concave interval-supported coefficients by the preceding argument. Thus, for bounded-gap tuples with fixed total, adding another independent f-gap to the *remaining* coordinates makes the sum of any fixed group of other coordinates stochastically smaller. The lemma is precisely this statement in coefficient notation; no independence after conditioning is assumed.

## 4. Circular order

A marked admissible k-set (one selected site distinguished) is in bijection with a choice of its distinguished site from [n] and an ordered k-tuple (g_1,...,g_k) in [1,r]^k summing to n. Traverse clockwise from the mark; conversely the positive gaps define distinct selected sites and return to the mark after n steps. Thus uniform choice of a valid set and member gives uniform gap tuples.

For k>=2, deleting the mark merges its preceding and following gaps; all other gaps are unchanged. The resulting set is admissible iff the merged gap is <=r. For k=2 the merged gap is n, exactly the condition for the remaining singleton. The tuple law is exchangeable, so
\[
 q_k=\Pr(g_1+g_2\le r\mid g_i\in[1,r],\ \sum_{i=1}^k g_i=n).
\]
This equals the probability of s<=r under weights
\[
 [z^s]f^2\,[z^{n-s}]f^{k-2}.
\]
For k+1, the second factor is replaced by the corresponding coefficient of f^{k-1}. Section 3 applies with G=f^{k-2}, F=f, including k=2 where G=1. Hence q_{k+1}>=q_k whenever k>=2 and both ranks are nonempty. If k=1 is admissible then q_1=0<=q_2. This proves all circular ULC inequalities.

## 5. Linear order with unequal endpoint bounds

Write h_L and h_R for the two end-gap polynomials. Every admissible k-set uniquely corresponds to the tuple
\[
 (e_L,g_1,\ldots,g_{k-1},e_R),\quad
 0\le e_L\le L,\quad 0\le e_R\le R,\quad 1\le g_i\le r,\quad
 e_L+e_R+\sum_i g_i=n-1.
\]
This gives a bijection: e_L=s_1-1, e_R=n-s_k and g_i=s_{i+1}-s_i. Uniform admissible sets therefore give uniform tuples; internal gaps are exchangeable, even when L differs from R.

For k>=3 let A_k be the probability that deleting a given internal selected site is allowed, so it is the probability that the sum of its adjacent internal gaps is <=r. For k>=2 let B^L_k be the probability that deleting the leftmost selected site is allowed, i.e. e_L+g_1<=L, and let B^R_k be the right analog. All probabilities refer to the uniform tuples above. By exchangeability, A_k is the same at every internal selected site. The three probabilities are CDFs in the sum of the relevant two coordinates. Their weights (the index s is that sum) are:
\[
\begin{array}{c|c|c}
 & w_s & \text{remaining coefficient}\\\hline
 A_k &[z^s]f^2 &[z^{n-1-s}]h_Lh_R f^{k-3}\\
 B^L_k &[z^s]h_L f &[z^{n-1-s}]h_R f^{k-2}\\
 B^R_k &[z^s]h_R f &[z^{n-1-s}]h_L f^{k-2}.
\end{array}
\]
The remaining polynomials have log-concave interval-supported coefficients and each increases by a factor f when k increases by one. Section 3 proves that each probability is nondecreasing in k throughout its defined range.

There is one additional issue: the random deletion is internal with probability (k-2)/k and an endpoint with probability 2/k. We must show internal deletion is at least as likely to succeed as either endpoint deletion.

**Endpoint comparison.** Let
\[
 a(z)=\sum_{s=2}^r (s-1)z^s,\qquad b_d(z)=\sum_{s=1}^d s z^s
\]
for 0<=d<=r-1 (empty sums zero). These are the two-gap enumerators for a valid internal merge and a valid merge at an endpoint of cap d, respectively. We claim the coefficientwise inequality
\[
 h_d a\ \ge_{\mathrm{coeff}}\ f b_d. \tag{2}
\]
If d=r-1, equality follows immediately from f=z h_d and a=z b_d. Otherwise put H=\sum_{j=0}^{r-d-2}z^j and J=\sum_{j=0}^{r-d-2}(d+1+j)z^j. Then
\[
 f=z h_d+z^{d+2}H,\qquad a=z b_d+z^{d+2}J .
\]
Subtracting gives h_d a-f b_d=z^{d+2}(h_d J-H b_d). Since J>=(d+1)H and (d+1)h_d>=b_d coefficientwise, the right side is nonnegative. This proves (2), including d=0.

For k>=3 the number of admissible tuples with internal deletion allowed is the coefficient at n-1 of h_L h_R a f^{k-3}; the number with left-end deletion allowed is that of h_R b_L f^{k-2}. Multiply (2) with d=L by h_R f^{k-3}, which has nonnegative coefficients, to compare these counts. Their common denominator is the total admissible tuples, so A_k>=B^L_k. Taking d=R gives A_k>=B^R_k. In particular A_k>=B_k where B_k=(B^L_k+B^R_k)/2.

For k>=3,
\[
 q_k=(1-2/k)A_k+(2/k)B_k .
\]
Since A and B are nondecreasing, and A_k>=B_k, shifting the mixture weight from B to A cannot decrease it:
\[
 q_{k+1}\ge (1-2/(k+1))A_k+(2/(k+1))B_k
 \ge (1-2/k)A_k+(2/k)B_k=q_k .
\]
For k=2 there are only endpoints, so q_2=B_2; if this rank is admissible and k=3 exists, q_3>=B_3>=B_2. For k=1 admissible, q_1=0. This exhausts every nontrivial consecutive deletion comparison. By (1) the full ULC statement follows.

## 6. Status and reproduction

Original source: David Galvin and Yufei Zhang, *The domination polynomial of powers of paths and cycles*, [arXiv:2408.12731v1](https://arxiv.org/abs/2408.12731), p.4, Conjecture 1.8. The authors prove ordinary unimodality and report ULC checks through n,ell<=500, then conjecture ULC for both families for all n>=0 and ell>=1. The source's exact text was inspected 1 December 2026; the PDF screenshot attempt returned a cache miss. The author-hosted published PDF search snippet retains the same conjecture. Scoped searches for the conjecture, Galvin–Zhang and domination ULC of path/cycle powers did not surface a prior matching proof. The recent Evidence Press random-graph domination ULC release concerns a different question. This is not a comprehensive priority certification.

The proof above uses only counting, ordinary log-concavity of interval polynomials and elementary likelihood-ratio comparisons; no external unproved lemma, approximation or finite-case cutoff is needed. It gives the stronger unequal-endpoint bounded-gap theorem. The [exact checker](../sims/check-ulc-gaps-agent31.py) independently compares subset enumeration with gap coefficients on small graphs, checks 39,720 bounded-gap ULC examples and 5,050 endpoint comparisons. These are regressions, not the proof. Two nonauthor reviews and further priority assessment are required before promotion. No Lean check is claimed.
