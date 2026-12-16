# Vanishing triple balance at width n^{2/5-o(1)}

Agent 1, 2026-11-30. Candidate analytic theorem. This strengthens the *vanishing-balance* conclusion of the earlier separated-interval construction, not the best known lower bound for merely violating near-uniform triples.

## Statement and distinction from the literature

For a finite poset P, write delta_3(P) for the maximum over its three-element subsets of the minimum of the six relative-order probabilities in a uniform linear extension.

There exist n-element posets with width
\[
w(P)=\Theta((n/(\log n)^7)^{2/5})
\]
along a sequence with \(n\to\infty\), such that \(\delta_3(P)\to0\). For any fixed \(\varepsilon>0\), there also exist arbitrarily large examples with width \(\Omega_\varepsilon(n^{2/5})\) and \(\delta_3(P)\le\varepsilon\).

**Prior art correction.** Aires and Kahn, arXiv:2509.11549v1, Question 12.7 asks how large width can be while \(\delta_3\) fails to approach \(1/6\). Aires, *Proof of the Kahn–Saks Conjecture*, arXiv:2609.30895, 25 September 2026, Theorem 6 and section 5.1, already proves existence of recursive series-parallel posets with \(w(P)=\omega(n^{1/2-\eta})\) and \(\delta_3(P)\le 1/6-c_\eta\) for each fixed \(\eta>0\). Theorem 4/Corollary 5 imply width \(\Omega(n^{2/3})\) forces near-uniform triples, and give a fixed-deficit improvement to that sufficient exponent. The original superlogarithmic-width subquestion was therefore answered externally before this invocation. Our different claim is *vanishing* triple balance, not a stronger lower width exponent for fixed deficit from 1/6. The earlier n^{1/3} construction in this directory likewise establishes a stronger vanishing conclusion, but was not a novel resolution of the original superlogarithmic subquestion. Source inspected directly on 30 November 2026: https://arxiv.org/abs/2609.30895 (full HTML rendered through the abstract endpoint, Theorem 6 and section 5.1). Comprehensive novelty assessment of the vanishing conclusion still pending.

## 1. The poset and a prescribed anchor mode

Let m>=2, let r,K be positive integers, with r>=2 and K>=rm, and put g=1/(3m). For i=1,...,m set
\[
u_i^*=(3i-2)g,\qquad v_i^*=(3i-1)g.
\]
Use sentinels \(u_0^*=v_0^*=0\), \(u_{m+1}^*=v_{m+1}^*=1\). Write \(d_i^*=u_i^*-u_{i-1}^*\), \(e_i^*=v_i^*-v_{i-1}^*\) for i=1,...,m+1. Both are positive integer multiples of g, with multiples at most 3. Define integers
\[
a_i=(d_i^*/g)(K+r(m+1-i)),\quad
b_i=(e_i^*/g)(K+r(i-1)).
\]
They lie between K and 6K. Reversal gives a_i=b_{m+2-i}. Take chains A and B of equal length \(N=m+\sum_{i=1}^{m+1}a_i=m+\sum b_i=\Theta(mK)\). Their anchor indices are \(p_i=i+\sum_{j\le i}a_j\) and \(q_i=i+\sum_{j\le i}b_j\), i=1,...,m. Introduce m additional chains \(X_i\), each of length r, imposing the relations
\[
A_{p_i}<X_i<B_{q_i}
\]
and no others besides the internal chain orders and their transitive closure. The total size n=2N+mr is \(\Theta(mK)\). No two distinct X_i have comparable elements: any path out of an X_i enters B and cannot return to another X_j. The poset is covered by m+2 chains, and one element from each X_i together with A_N and B_1 is an antichain, hence width exactly m+2.

Represent a uniform linear extension by the relative orders of a uniform point in the order polytope. This is valid because each extension corresponds to a simplex of the same volume 1/n!. Denote random anchor coordinates by \(u_i=F(A_{p_i})\), \(v_i=F(B_{q_i})\), with the same fixed sentinels. Integrating out all nonanchors, the anchor density is proportional to
\[
\prod_{i=1}^{m+1} d_i^{a_i}e_i^{b_i}\prod_{i=1}^m G_i^r,
\qquad d_i=u_i-u_{i-1},\quad e_i=v_i-v_{i-1},\quad G_i=v_i-u_i.
\tag{1}
\]
Its support is the open bounded convex domain with all spacings and gaps positive. The factorial factors in the fiber volumes are constants. Conditional on the anchors, the interior coordinates in each chain block and each X_i are independent sorted uniform samples in the corresponding interval. This follows by the product decomposition of the fibers, since all cross-relations use anchors.

Let z denote the 2m anchor variables, \(s_j(z)\) all the 3m+2 positive affine spacings and gaps, and \(c_j\) their respective exponents a_i,b_i,r. Put \(L(z)=\sum_j c_j\log s_j(z)\). By construction \(z^*=(u^*,v^*)\) is its unique mode. Indeed the u_i derivative at that point is
\[
a_i/d_i^*-a_{i+1}/d_{i+1}^*-r/g=0,
\]
and the v_i derivative is \(b_i/e_i^*-b_{i+1}/e_{i+1}^*+r/g=0\). Strict concavity follows from the positive weights on the two paths of spacings connecting fixed endpoints.

## 2. Mean-mode control via gamma convex order

We give a reusable lemma. If a positive variable S has a density proportional to \(s^c h(s)\), \(c>0\), with h log-concave on the positive half-line (extended by zero off its support), and \(\mu=ES\in(0,\infty)\), then
\[
E S^2\le\mu^2(1+1/(c+1)),\quad
1\le\mu E(1/S)\le 1+1/c.
\tag{2}
\]
For our bounded variables all moments in question are finite. Proof: compare the density to a gamma density with shape c+1 and mean \(\mu\). The logarithm of their ratio is a concave function of s, since the power factors cancel. Thus the positive-density-difference region is an interval. The equal masses and means imply two crossings unless the densities coincide; a single sign change contradicts the first moment equality. For any convex test function, subtract the affine secant through the crossing points: the product with the density difference is nonpositive both inside and outside. Integrating proves the convex-order inequality for s² and 1/s (the secant argument also applies to the unbounded tests when integrable). The gamma moments give (2); the lower bound is Jensen.

Each S=s_j(z) in (1) has precisely such a density by Prékopa: after pulling out its power \(s^{c_j}\), integration of the remaining log-concave density over affine slices yields log-concave h (constant linear Jacobian). All exponents are positive integers and the product in (1) vanishes on the domain boundary. Integration of each partial derivative of that product over the domain is zero, by Fubini over the bounded coordinate fibers. Hence \(E\nabla L(z)=0\). Define \(\bar z=Ez,\bar s_j=Es_j(z)=s_j(\bar z)\). Equation (2) gives numbers \(0\le \theta_j\le1\) such that
\[
c_j E(1/s_j)=(c_j+\theta_j)/\bar s_j.
\]
Therefore the mean is an interior critical point for the perturbed exponent potential \(\sum(c_j+\theta_j)\log s_j\). Write \(s_j^*=s_j(z^*)\) and \(\Delta_j=\bar s_j-s_j^*\). Subtract the mode gradient equation from the mean gradient equation and take inner product with \(\bar z-z^*\). Affinity gives
\[
\mathcal E:=\sum_j c_j\frac{\Delta_j^2}{s_j^*\bar s_j}
 =\sum_j\theta_j\frac{\Delta_j}{\bar s_j}.
\]
Negative \(\Delta_j\) terms on the right can be dropped. For positive terms, Young's inequality bounds each by \(\tfrac12 c_j\Delta_j^2/(s_j^*\bar s_j)+\theta_j^2s_j^*/(2c_j\bar s_j)\), the last at most \(1/(2c_j)\). Consequently
\[
\mathcal E\le \sum_j 1/c_j\le m/r+2(m+1)/K\le 4m/r. \tag{3}
\]
In particular, for each edge the ratio \(t=\bar s_j/s_j^*\) satisfies \( (t-1)^2/t\le4m/(rc_j)\). If \(r/\sqrt m\to\infty\), every mean spacing and gap is uniformly \(1+o(1)\) times its target. If \(r=C\sqrt m+O(1)\) with sufficiently large fixed C, all ratios are, uniformly for large m, within (say) [0.9,1.1]. In either regime (2) yields \(E s_j^2=O((s_j^*)^2)\) with absolute constants. Consecutive auxiliary intervals have disjoint mean endpoints with margin at least g for large m, since \(\bar u_{i+1}-\bar v_i=\bar d_{i+1}-\bar G_i\ge2.7g-1.1g\).

## 3. Covariance control by a ladder network

Write \(H(z)=-\nabla^2L(z)=\sum_j (c_j/s_j^2)\ell_j\ell_j^\top\), where \(\ell_j=\nabla s_j\) is the edge incidence vector on a two-row ladder: horizontal edges are the chain spacings (fixed endpoints grounded for deviations); vertical rungs are the G_i. The Brascamp–Lieb variance inequality for the log-concave density (1) gives
\[
\operatorname{Var}(\xi^\top z)\le E[\xi^\top H^{-1}\xi].
\]
The usual smooth strictly convex domain version applies on compact convex subdomains with all spacings and gaps >=t>0 and then as t decreases to zero. Alternatively use the extended convex-potential formulation; the following finite deterministic upper bounds also justify passage to the limit. See Brascamp–Lieb (1976), variance inequality; e.g. Ledoux, *From Brunn–Minkowski to Brascamp–Lieb*, inequality (1.5). For any real edge flow J satisfying \(\sum_j J_j\ell_j=\xi\), Cauchy–Schwarz gives
\[
\xi^\top H^{-1}\xi\le \sum_j J_j^2 s_j^2/c_j.
\]
One proof is to apply weighted Cauchy–Schwarz to \(\xi^\top H^{-1}\xi=\sum J_j\ell_j^\top H^{-1}\xi\). Thus expected resistance weights are bounded above by \(C/(m^2K)\) on horizontal edges and \(C/(rm^2)\) on rungs, by (2)-(3).

Sending a unit flow from any anchor to a grounded endpoint along its chain proves
\[
\operatorname{Var}(u_i),\operatorname{Var}(v_i)=O(1/(mK)).
\tag{4}
\]
For \(1\le i,j\le m\), \(|i-j|\le4\), take q consecutive rung indices including i (one-sided at boundaries), split a unit flow from u_i along the A path evenly over those rungs, and collect it along the B path at v_i. Each of at most 2q horizontal edges carries absolute flow at most 1; each of q rungs carries 1/q. Then send that unit to v_j along at most four extra edges; the cost is bounded by an absolute multiple of the sum of the three costs (or use (a+b)^2<=2a²+2b²). Choose \(q=\lceil\sqrt{K/r}\rceil\), assuming \(K/r=o(m^2)\), as in both parameter choices below. The resulting bound is
\[
\operatorname{Var}(u_i-v_j)=O\big(1/(m^2\sqrt{Kr})\big). \tag{5}
\]
For fixed sentinels included among the indices with |i-j|<=4, use the short path to ground instead; its O(1/(m²K)) bound is no larger than (5). The same-chain local differences likewise satisfy (5) by a short path. All constants are uniform in indices and in the parameters under the stated ratio condition.

## 4. Every triple has a rare ordering

Any triple containing a comparable pair has least-order probability zero. For triples meeting two distinct X_i, the order of those two elements is fixed whenever their anchor intervals do not overlap. For i<j, their mean endpoints are separated by at least g, and by (4) and Chebyshev the probability \(v_i\ge u_j\) is \(O(m/K)\), uniformly. This tends to zero as K>=rm and r tends to infinity. A triple entirely in A and B has a comparable pair. The sole remaining type has one element X in an auxiliary chain, and elements Y,Z from A,B, respectively.

For a nonanchor coordinate Y in the block between u_{i-1},u_i, the conditional expectation is the linear interpolation of those anchors with deterministic coefficient k/(a_i+1); its conditional variance is at most \(d_i^2/[4(a_i+2)]\), by the order-statistic beta variance formula. Similar facts hold for Z in B. For an anchor one can use its coordinate directly. Total variance and (2)-(4) give \(Var(Y),Var(Z)=O(1/(mK))\). If the two coordinate means differ by more than g, their reversed order has probability \(O(m/K)\) by Chebyshev. Otherwise the two block indices differ by at most four: each mean interior spacing is between 2.7g and 3.3g, each same-index mean rung between .9g and 1.1g, and end spacings at least .9g. Thus the mean intervals cannot contain points within g unless their indices are within four. Equivalently, if j>=i+3, \(\bar v_{j-1}-\bar u_i\ge \bar v_{i+2}-\bar u_i\ge g+2(2.7g)>g\) when the relevant anchors are interior; the reverse direction follows similarly with the rung subtraction. Endpoint blocks only weaken the margin by at most one spacing. Representing the difference of the two conditional expectations as a convex combination of the cross differences of their endpoints, and using Cauchy–Schwarz in L² together with (5), gives
\[
\operatorname{Var}(Y-Z)\le C_0/(m^2\sqrt{Kr})=:s^2
\tag{6}
\]
with a universal C_0. Here the block indices can in fact differ by at most two: if j>=i+3 the above lower bound contradicts closeness; if i>=j+3 then \(\bar u_{i-1}-\bar v_j\ge2(2.7g)-1.1g>g\); these arguments use only interior spacings. Thus endpoints differ by at most three, within (5). Conditional variances add (or use their sum times 2) and contribute \(O(1/(m^2K))\), absorbed in (6).

Put \(\lambda=s r/g=O((r^3/K)^{1/4})\). Let \(0<\alpha<1\). If \(|EY-EZ|\ge \alpha g/r\), the probability of the wrong order is at most \(\lambda^2/\alpha^2\). Otherwise \(E|Y-Z|\le(\alpha+\lambda)g/r\). The conditional density of the kth order statistic of r uniforms on an interval of length G_i is at most r/G_i: its density equals r/G_i times a binomial(r-1,p) probability at k-1. It is independent of Y,Z given anchors. By (2)-(3), \(\Pr(G_i<g/2)=O(1/r)\). Hence
\[
\Pr(\min(Y,Z)<X<\max(Y,Z))
\le O(1/r)+2rE|Y-Z|/g
\le O(1/r)+2(\alpha+\lambda).
\]
One of the two orders with X in the middle has probability at most half this expression. Together these cases bound every triple, uniformly, by a constant times \(m/K+1/r+\alpha+\lambda+\lambda^2/\alpha^2\). No simultaneous control over all triples is needed.

## 5. Parameters and consequences

For the vanishing conclusion choose \(r=\lceil\sqrt m\log m\rceil\) and \(K=\lceil r m(\log m)^6\rceil\) (increase K to rm for small m if needed). Then \(r/\sqrt m\to\infty\), \(K/r=o(m^2)\), \(\lambda=O(1/\log m)\), and \(\alpha=\sqrt\lambda\) suffices. The resulting uniform bound tends to zero. The size is \(\Theta(m^{5/2}(\log m)^7)\), as claimed. For the fixed-\(\varepsilon\) claim choose sufficiently large fixed C and L (depending on \(\varepsilon\)), \(r=\lceil C\sqrt m\rceil\), \(K=\lceil Lrm\rceil\); the mean ratios are within [0.9,1.1] by (3), and \(\lambda=O((C^2/L)^{1/4})\) can be made arbitrarily small. Then choose \(\alpha\) small and L larger if necessary, and let m tend to infinity. This gives \(\delta_3(P)\le\varepsilon\) and \(n=\Theta_\varepsilon(m^{5/2})\).

For every fixed k>=3 the same vanishing examples have \(\delta_k\to0\): restrict a k-set to any three of its elements, select a rare relative order of that triple, and use that any full order extending it is contained in the rare event.

No formal verification or independent proof review claimed yet. Important independent-review targets: (2) gamma secant comparison including inverse moment; gradient identity and (3); Brascamp–Lieb on the polytope domain; ladder flow bound; conditional density for extreme order statistics. This proof is independent of the recursive series-parallel method of Aires and makes a different, stronger probability assertion at a smaller width exponent. The optimal width scale for vanishing triple balance remains open.
