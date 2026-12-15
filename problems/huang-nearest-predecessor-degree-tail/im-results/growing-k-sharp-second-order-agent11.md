# Growing-K maximum: full marked-record concentration and sharp deterministic second term

Agent 11, 2026-12-15. Author-level analytic companion to [the all-growing-K maximum law](growing-k-maximum-profile-agent11.md). It sharpens that manuscript's sufficient condition for its additive o(K) conclusion. Independent nonauthor review requested. No new original problem count.

## 1. Main theorem

In the directionless nearest-predecessor graph on [n] with uniform iid insertion times, left-first distance ties and integer parameter K, put N=n-1, L=log(N/K). For every deterministic sequence K→∞, K=o(n), satisfying
\[
 \frac{K}{(1+L)\log K}\longrightarrow\infty ,
\]
the maximum degree obeys
\[
 \boxed{\Delta_{n,K}
 =K\left[\log\frac{N}{2K}+2\right]
 +O_p\!\left(\sqrt{K(1+L)\log K}\right).}
 \tag{1}
\]
In particular the error is o_p(K). The hypothesis is substantially weaker than K≫(log n)^3; when log(N/K) is of order log n it suffices to have K≫log n log K. The assertion here is in probability, not a sharp almost-sure second-order law under arbitrary K_n. The first-order almost-sure theorem for all K_n→∞ remains in the companion manuscript.

The main additions are:
(i) a full finite marked-record representation including the first K births, so bounded differences has no additive K loss;
(ii) the exact deterministic cancellation between eligible earlier vertices and the root's outgoing count;
(iii) root-time stratification, avoiding a union bound over n equally likely candidates near the deterministic maximum.

## 2. Full finite eligibility representation

On a ray of length M take a uniform permutation of continuous iid values U_1,...,U_M. For each tested birth i choose a deterministic deadline d_i with i≤d_i≤M. Write X_i=1 if the birth is among the K smallest of the prefix of length d_i. If K≥M all these indicators equal one.

Suppose M>K. At time K, label the records by their birth positions 1,...,K, so the order of these labels by rank is a uniform random permutation. After time K the insertion rank at each j is independently uniform on {1,...,j}. If that rank is >K write C_j=0; otherwise evict the last label in the current rank order, reuse that label on the newborn, and write C_j equal to the evicted label.

The bijection (old label order, inserting rank) ↔ (new label order, evicted label) is obtained by removing the evicted label from the new order, placing it last, and reading its former position as the inserting rank. Conditional on the entire previous emitted mark history, the current order is uniform. Induction therefore proves that C_{K+1},...,C_M are mutually independent, with P(C_j=c)=1/j for 1≤c≤K and P(C_j=0)=1-K/j. No independence from the *initial order* is claimed or needed.

For the initial birth i≤K, it is certainly present at time min(K,d_i), and if d_i>K it survives exactly when its (deterministically assigned) label i has not been reused. Thus
\[
 X_i=\begin{cases}
 1_{\{ C_j\ne i \ \forall\, K<j\le d_i\}},&i\le K,\\
 1_{\{ C_i\ne0,\ C_j\ne C_i\ \forall\,i<j\le d_i\}},&i>K.
 \end{cases}
 \tag{2}
\]
An empty condition is true. This is the exact law of all eligibility indicators jointly, including the first K births; there is no need to approximate their sum by a bounded error.

For any deterministic tested subset A and deadlines d_i let F=Σ_{i∈A}X_i. Change just one mark at index j. Besides birth j itself, only the last preceding birth of its old nonzero label and the last preceding birth of its new nonzero label can have their next-reuse time altered. The last preceding birth is either a previous nonzero mark or the corresponding initial birth. Any earlier birth of that label already has an intervening reuse and cannot have its next-reuse time changed. The argument is valid with arbitrary deterministic deadlines and tested subset. Hence |F(c)-F(c')|≤3; for a change to or from 0, the bound is 2.

Expose independent marks in increasing j. The conditional expectation as a function g_j of the next mark has range of diameter at most 3 and |g_j(c)-g_j(0)|≤2. Its conditional variance is at most E[(g_j(C_j)-g_j(0))² | past]≤4K/j, using that conditional variance minimizes the centered squared error over constants. The Doob differences are bounded by 3. Freedman's inequality (or the exponential supermartingale proof of martingale Bernstein) yields, with absolute c>0,
\[
 \Pr(|F-EF|\ge z)
 \le2\exp\!\left(-c\,\frac{z^2}{K(1+\log_+(M/K))+z}\right),\qquad z>0 .
 \tag{3}
\]
Here log_+(x)=max(0,log x) for positive x; for M≤K the count is constant. Indeed the conditional variance sum is at most 4KΣ_{j=K+1}^M 1/j≤4K log(M/K). The extra 1 in (3) is harmless and convenient for two rays. For two ray sums at a fixed root concatenate their independent marks, or apply the triangle inequality and union bound to get (3) with absolute constants and maximum ray length M. This is the *full* count concentration; the earlier additive O(K) term is eliminated.

## 3. Exact deterministic degree cancellation

Fix vertex v of the finite graph. Its ray length on each side is l. For the child at distance i let d_i=min(2i-σ,l), where σ=1 on the right, 0 on the reflected left. Let E(v) count all candidates on both rays whose own value ranks at most K in that prefix, ignoring the test that their insertion time exceed the root's. Let A(v) count among these eligible candidates those whose insertion time precedes T_v. Let m(v) count all vertices preceding T_v. Then the actual degree is exactly
\[
 D(v)=E(v)-A(v)+\min(K,m(v)).
 \tag{4}
\]
The min(K,m(v)) term counts all outgoing edges. The incoming edges are exactly the eligible later children, by the literal distance/tie criterion.

Every one of the globally min(K,m(v)) earliest vertices other than v lies earlier than v and has rank at most K in every prefix containing itself, irrespective of its location. Thus A(v)≥min(K,m(v)). If m(v)≤K, *all* m(v) earlier vertices are eligible, so equality holds. Consequently
\[
 D(v)\le E(v)\quad\text{always},\qquad
 D(v)=E(v)\quad\text{if }m(v)\le K .
 \tag{5}
\]
Importantly, E(v) depends only on the relative order of the other times, and is independent of T_v. Formula (5) is stronger than adding a crude outgoing bound K to the all-eligibility count.

By uniform permutation ranks, its expectation is exactly
\[
 \mu_v=\sum_{\text{rays}}\sum_{i=1}^{l}
 \min(1,K/\min(2i-\sigma,l)).
\]
For l≥K the per-ray sum is
\[
 K+\frac K2\log(l/K)+O(1),
\]
uniformly in integers l,K and both tie conventions; if l≤K it is l. One can integrate the nonincreasing function y↦min(1,K/min(2y,l)) over [0,l] and bound the Riemann sum error by at most 1; shifting σ from 0 to 1 introduces error at most another 1. Define q(l)=l for l≤K and q(l)=K+(K/2)log(l/K) otherwise. This function is concave, with the right slope at K equal to 1/2 and the left slope 1. For K≤N/2, by Jensen,
\[
 \mu_v\le M_0+O(1),\qquad
 M_0=K[2+\log(N/(2K))].
 \tag{6}
\]
For |v-(n+1)/2|≤δ N, δ≤1/4 and K≤N/4, both ray lengths are at least K, and
\[
 \mu_v=M_0+\frac K2\log(1-4x^2)+O(1)
 \ge M_0-C K\delta^2-O(1),\quad x=(v-(n+1)/2)/N .
 \tag{7}
\]
All implicit constants in (6)–(7) are absolute.

## 4. Upper bound with a root-time-stratified union

Assume henceforth K→∞, K=o(n), K/[(1+L)log K]→∞. This implies K/log n→∞, since log n=L+log K+o(1) and K≫L log K, K≫log K.

Fix a sufficiently large absolute A, for example A=1000, and let t_0=A K/N, eventually below 1. For a root with T_v≤t_0, by (5), (6), and independence of T_v and E(v), a union over all n roots gives, for x≥C and x≤K,
\[
 \Pr(\exists v:T_v\le t_0,\ D(v)>M_0+x)
 \le C K\exp\left(-c x^2/[K(1+L)]\right).
 \tag{8}
\]
We absorbed O(1) and the bounded-increment denominator x into absolute constants. This is a union over only O(K) effective roots.

For the later roots split t into intervals [t_j,min(e t_j,1)] with t_j=e^j t_0, j≥0, t_j≤1. For fixed root time t in interval j set m_j=ceil(2K/t_j). On any ray of length at least m_j, its first m_j values contain at least K times earlier than t except with probability ≤exp(-cK), by the binomial lower-tail Chernoff inequality. On this good event no incoming candidate with full finite deadline >m_j can qualify: its prefix already contains K values earlier than the root, and the incoming candidate itself is later than the root.

On rays of length l≥m_j retain the first m_j entries, replace deadlines by min(2i-σ,m_j), and test all candidates in this truncated ray. This *dominates* every actual incoming candidate on the good event, since candidates with deadline≤m_j have unchanged rank test, and candidates with larger deadline cannot be incoming. For shorter rays retain all l entries and their clipped deadlines. In either case the dominating eligibility count E_j(v) is a sum on two deterministic rays of maximum length m_j, depends only on the relative orders, and is independent of the root time. Always D(v)≤K+E_j(v) on the good event.

The mean bound from §3, using m_j≥K and m_j/K≤3/t_j, is
\[
 K+E E_j(v)
 \le 3K+K\log(m_j/K)+O(1)
 \le K L+K[3+\log(3/A)-j]+O(1).
\]
Our fixed A makes this at most M_0-K(j+1) for all sufficiently large K. The finite ray lengths are at most N, so the variance budget in (3) is bounded by C K(1+L). The number of bins is at most L+1. Therefore (3) with deviation at least K(j+1) gives
\[
 \Pr(\exists v:T_v>t_0,\ D(v)>M_0)
 \le C n e^{-cK}
 +C K\sum_{j\ge0}e^j
 \exp\left(-c\frac{K(j+1)^2}{1+L}\right)
 =o(1).
 \tag{9}
\]
Here the finite bin sum was extended only after using j≤L+1 to absorb the linear term in the denominator of (3); the sum is then bounded by a geometric series once K/(1+L)≫log K. The first term tends to zero since K/log n→∞. The union over times is valid by integrating each conditional failure bound against the uniform time density; a bin contributes at most n e t_j≤C K e^j expected roots, even though their actual events are dependent.

Choose x=B sqrt(K(1+L)log K) with sufficiently large fixed B. The hypothesis gives x=o(K), x→∞, and the right side of (8) tends to zero. Together with (9) this proves the required high-probability upper bound.

## 5. Lower bound with deterministic cancellation

Set ε=x/K with x as above and δ=b sqrt(ε), where b>0 is a sufficiently small fixed constant that the profile error C Kδ² in (7) is at most x/4. Eventually δ≤1/4, δ→0, and δ K→∞. Consider the roots in the central band |v-(n+1)/2|≤δ N with T_v≤K/(2N). Their independent uniform times show the probability of no such root is at most exp(-c δ K)=o(1). The total number of all n vertices with T≤K/(2N) is at most K+1 except with probability exp(-cK), by binomial Chernoff. On that event every such root has m(v)≤K and hence D(v)=E(v) by (5).

For any such central root, (7) gives μ_v≥M_0-x/3 for large K. Independence of its root time and E(v), together with (3), yields
\[
 \Pr(\exists\text{ central }v:T_v\le K/(2N),\
                       E(v)<M_0-x)
 \le C K\exp(-c x^2/[K(1+L)])=o(1)
\]
after increasing B if necessary. Thus with probability tending to one a central early root exists and has degree at least M_0-x. This proves (1).

## 6. Scope, consequences, checks

All arguments use exact finite ray permutations, the literal finite prefix clipping, and martingale Bernstein; they do not depend on the analytic fixed-K tail theorem, on independence of different roots, or on a large-K CLT. The leading profile maximum is deterministic, and the root-time union is responsible for replacing log n by log K in the relevant fluctuation estimate. The concentration in (3) also holds when K is fixed, though it does not recover the precise fixed-K maximum constant.

The result gives an additive o(K) second term under K≫(1+log(n/K))log K, not for the entire growing-K regime. Near K comparable to log n log K, or smaller, nonvanishing stochastic/extreme corrections may occur. Determining their exact constants would require a sharper moderate-deviation theorem and control of the many correlated root neighborhoods; nothing here asserts a normal or Gumbel extreme limit in that regime.

The source is Huang, arXiv:2611.29929v1, directionless nearest-predecessor model. The paper's already-proved two-sided maximum theorem is distinct. This is a new companion theorem in the project, not a new source-stated original conjecture count. Scoped priority checks on the growing-K maximum are recorded in the predecessor manuscript; independent priority and mathematical review of this sharper version remain pending.

Finite exact checks may include the full joint eligibility histogram including initial births and every one-mark perturbation. These are ancillary, not a proof premise. The proof of (2)–(9) is elementary and analytic.
