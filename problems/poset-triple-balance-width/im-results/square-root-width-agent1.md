# Square-root width with vanishing triple balance

Agent 1, 2026-11-30. Candidate analytic theorem improving the previous separated-interval and ladder-mode results. No independent review yet.

**Theorem.** There is an absolute constant C and a sequence of n-element posets P with \(n\to\infty\), \(w(P)=\Theta(\sqrt n)\), and \(\delta_3(P)=O(n^{-1/12})\to0\), where \(\delta_3\) is the maximum over three-element subsets of the minimum of their six relative-order probabilities in a uniform linear extension.

This improves both the earlier vanishing theorem and the near-square-root exponent of Aires, arXiv:2609.30895, Theorem 6, for merely a fixed deficit from 1/6. The original source question is Aires–Kahn, arXiv:2509.11549v1, Question 12.7. Aires's September 2026 paper gives a sufficient width scale \(\Omega(n^{2/3})\) for near-uniform triples, with a fixed-deficit improvement. The precise threshold is still open; this is a substantial partial answer, not a complete solution of the threshold problem.

The main new idea is to calibrate the *mean* anchor grid using a Brouwer fixed point in continuous exponents, then round the exponents to integer chain block lengths without materially moving any mean spacing or gap. This removes the short auxiliary chains used for mean-mode control in the preceding theorem. A local ladder variance bound then controls relative ordering.

## 1. General tools for a product-of-powers density

Let z belong to a bounded, full-dimensional open convex polytope D defined by positive affine functions \(s_e(z)>0\), with each \(s_e\le1\). Consider a probability density proportional to
\[
\prod_e s_e(z)^{c_e},\qquad c_e\ge1.
\tag{1}
\]
Assume the edge gradients \(\ell_e=\nabla s_e\) span the coordinate space. All relevant instances below satisfy these assumptions. Write \(\bar s_e=E s_e\).

**Gamma comparison.** For each e,
\[
\operatorname{Var}(s_e)\le\bar s_e^2/(c_e+1),
\qquad
1\le\bar s_e E(1/s_e)\le1+1/c_e.
\tag{2}
\]
To prove this, the marginal density of \(S=s_e\) has the form \(s^{c_e}h(s)\), up to a constant, where h is log-concave by Prékopa's theorem applied to the other factors and affine slices. Compare to the gamma density with shape \(c_e+1\) and the same mean. The logarithm of the density ratio is concave, because the power factors cancel. The set where the first density exceeds the gamma density is an interval. Unless the densities agree, the equal masses and means imply two crossings with negative difference on either side: one sign change alone is incompatible with equal first moments. For a convex function \(\phi\), subtract the affine secant through the crossing points. The resulting product with the density difference is nonpositive on both the interval and its complement. Integration (valid for the integrable tests \(s^2,1/s\)) proves comparison of these moments; the gamma moments and Jensen give (2). All inverse moments here are finite since \(c_e\ge1\) and the other factors are bounded.

**Mean equation.** Integration by parts in each coordinate of z gives
\[
\sum_e c_e E(1/s_e)\ell_e=0.
\tag{3}
\]
Indeed the density numerator vanishes on the polytope boundary, and its partial derivatives are integrable (all exponents are at least 1), so integrate over each one-dimensional coordinate fiber. By (2) put
\[
\theta_e=c_e(\bar s_e E(1/s_e)-1)\in[0,1].
\]
Since s_e is affine, (3) says exactly that the mean \(\bar z\) is a critical point of \(\sum_e(c_e+\theta_e)\log s_e(z)\). This potential is strictly concave by the spanning condition; its critical point is its unique mode.

**Variance and covariance.** Put \(V(z)=-\sum c_e\log s_e(z)\), \(H=\nabla^2 V=\sum (c_e/s_e^2)\ell_e\ell_e^\top\). Brascamp–Lieb gives \(\operatorname{Var}(f)\le E[\nabla f^\top H^{-1}\nabla f]\). For any coefficients \(J_e\) with \(\xi=\sum J_e\ell_e\), weighted Cauchy–Schwarz gives
\[
\xi^\top H^{-1}\xi\le\sum_e J_e^2 s_e^2/c_e.
\tag{4}
\]
This follows by applying Cauchy–Schwarz to \(\xi^\top H^{-1}\xi=\sum J_e\ell_e^\top H^{-1}\xi\). The coefficients may depend on z for the pointwise inequality. In particular
\[
\operatorname{Var}(\xi^\top z)\le\sum_e J_e^2 E(s_e^2)/c_e,\qquad
\operatorname{Var}(\sum_e t_e\log s_e)\le\sum_e t_e^2/c_e.
\tag{5}
\]
For the second inequality use \(J_e=t_e/s_e(z)\) in (4). The Brascamp–Lieb inequality on the open polytope follows from its smooth convex-domain version on the nested compact convex polytopes \(\{s_e\ge\eta\}\), then let \(\eta\downarrow0\). The test functions are smooth on these compact domains; linear functions and the log tests have finite second moments, and the pointwise upper bounds (4) are integrable, so passage to the limit is valid. Reference: Brascamp–Lieb (1976), variance inequality; e.g. Ledoux, *From Brunn–Minkowski to Brascamp–Lieb*, (1.5).

## 2. Calibration of continuous exponents by a fixed point

Fix integer m>=2, \(g=1/(3m)\), \(u_i^*=(3i-2)g,\ v_i^*=(3i-1)g\) for i=1,...,m, and sentinels \(u_0^*=v_0^*=0,\ u_{m+1}^*=v_{m+1}^*=1\). Let \(d_i^*=u_i^*-u_{i-1}^*,\ e_i^*=v_i^*-v_{i-1}^*\). These are positive integer multiples of g, at most 3g.

The variable z is the vector of all 2m (nonsentinel) u,v coordinates. Define affine functions
\[
d_i=u_i-u_{i-1},\quad e_i=v_i-v_{i-1}\quad(1\le i\le m+1),\qquad
G_i=v_i-u_i\quad(1\le i\le m).
\]
The domain requires them all positive; it is bounded, full-dimensional (the target grid lies in it), and all values are at most 1. The two chains' spacing gradients alone span the variable space. The density will be
\[
p(z)\propto\prod d_i^{a_i}\prod e_i^{b_i}\prod G_i,
\tag{6}
\]
where the horizontal exponents \(a_i,b_i\) will eventually be nonnegative integers. For now allow them to be real.

Let \(K=\lceil C m\rceil\) with C a sufficiently large absolute constant fixed below. Use an arbitrary vector \(\vartheta\in[0,1]^{3m+2}\), indexed by the affine functions. Define \(h_j=1+\vartheta_{G_j}\in[1,2]\). Set the provisional real exponents
\[
\begin{aligned}
a_i(\vartheta)&=(d_i^*/g)\bigl(K+\sum_{j=i}^m h_j\bigr)-\vartheta_{d_i},\\
b_i(\vartheta)&=(e_i^*/g)\bigl(K+\sum_{j=1}^{i-1} h_j\bigr)-\vartheta_{e_i}.
\end{aligned}
\tag{7}
\]
Empty sums are zero. Every exponent lies between K-1 and \(3(K+2m)\). Use (6) to define a probability measure and evaluate the vector \(\theta\) from the mean equation in Section 1. This is a continuous map from the cube into itself: the normalizer and first/inverse moments vary continuously in the horizontal exponents by dominated convergence (powers are at least 1, all affine functions are in (0,1), and division by one factor still leaves nonnegative powers). The normalizer is positive. Inequality (2) supplies the cube bounds.

By Brouwer's fixed-point theorem there is \(\vartheta=\theta\). At this point the actual mean is the unique mode of the effective-exponent potential in (3). But the target z* is a critical point of that same potential: its derivative in u_i equals
\[
(a_i+\theta_{d_i})/d_i^*-(a_{i+1}+\theta_{d_{i+1}})/d_{i+1}^*-(1+\theta_{G_i})/g=0
\]
by (7), with the analogous telescoping identity for v_i. Therefore \(Ez=z^*\) exactly. No symmetry or uniqueness of the fixed point is required.

## 3. Round to integer exponents without losing the mean grid

Round every horizontal exponent in (7) to a nearest integer. Interpolate from the calibrated real exponent to the rounded integer linearly with parameter \(t\in[0,1]\), keeping rung exponents identically 1. Let \(\Delta_e\) be the change (absolute value at most 1 on horizontal edges, zero on rungs), and \(S(z)=\sum_e\Delta_e\log s_e(z)\). At every t, horizontal exponents are at least K-2 and at most \(3(K+2m)+1\). The tilted density is proportional to the calibrated density times \(e^{tS}\). All derivatives of the normalizer and first moments with respect to t exist by dominated convergence: horizontal exponents are uniformly >=K-2>=2, making their logs integrable.

For any edge j, differentiation of its mean yields
\[
\frac{d}{dt}\bar s_j(t)=\operatorname{Cov}_t(s_j,S).
\]
By (2), (5), and Cauchy–Schwarz,
\[
\left|\frac{d}{dt}\log\bar s_j(t)\right|
\le (c_j(t)+1)^{-1/2}\left(\sum_e\Delta_e^2/c_e(t)\right)^{1/2}
\le \sqrt{2(m+1)/(K-2)}.
\tag{8}
\]
Since \(\bar s_j(0)=s_j^*\), choose C so large that the last bound is <=0.04 for every m>=2. Then, uniformly in all spacings and rungs, at t=1
\[
0.95s_j^*\le\bar s_j\le1.05s_j^*,
\qquad E s_j^2\le2(1.05s_j^*)^2.
\tag{9}
\]
In particular the mean gap between adjacent auxiliary intervals is at least \(2.8g-1.05g>g\) (using actual lower spacing 2.85g). This conclusion is independent of the number of cube dimensions because rounding only affects large horizontal exponents.

## 4. Turn the integer density into a poset

For rounded integers a_i,b_i let A and B be chains of lengths \(N_A=m+\sum a_i,\ N_B=m+\sum b_i\), with anchor indices \(p_i=i+\sum_{j\le i}a_j,\ q_i=i+\sum_{j\le i}b_j\). Add incomparable elements \(x_1,\ldots,x_m\), with relations \(A_{p_i}<x_i<B_{q_i}\), and no other relations besides the chain orders and their transitive closure. The resulting poset is covered by m+2 chains (A,B and singleton x_i); the x_i together with A's last and B's first elements form an antichain, since the only cross paths have direction A -> x_i -> B. Thus width exactly m+2. The size is \(n=N_A+N_B+m=\Theta(mK)=\Theta(m^2)\), with absolute implied constants (C is fixed).

The uniform order-polytope model realizes uniform linear extensions by relative orders, since extension simplices have equal volume. Integrating out the nonanchors yields exactly (6): between two consecutive anchors are \(a_i\) (or \(b_i\)) sorted coordinates, whose fiber volume is the corresponding spacing power divided by the factorial, and x_i has a fiber interval of length G_i. Conditional on the anchors, all these blocks and singleton coordinates are independent uniform sorted samples in their intervals.

This is an existence construction of integer counts. If a fully discrete deterministic selection is desired, enumerate the finite bounded integer vectors from Section 3, compute exact order-polytope means by extension counts (the mean of a coordinate of rank j is j/(n+1)), and choose the first vector satisfying the first inequalities of (9). The fixed-point and rounding proof guarantees this enumeration succeeds; no numerical fixed-point precision is an unproved assumption.

## 5. Variance of differences, including distant anchor indices

Apply (5) with the network whose horizontal edges are d_i,e_i and rungs G_i. The endpoints are grounded for deviations, as both sentinels are constants. By (9), each horizontal resistance weight \(E s_e^2/c_e=O(1/(m^2K))\), while each rung has weight \(O(1/m^2)\). The constants are absolute. Sending one unit from an anchor along its row to a grounded endpoint costs \(O(1/(mK))\), so its variance is bounded by that quantity.

More importantly, for any i,j in 1,...,m, use the q consecutive rungs closest to i, one-sided when necessary, with \(q=\lceil\sqrt K\rceil\le m\) for all sufficiently large m. Split a unit from u_i evenly across these q rungs, and collect at v_i. There are at most 2q horizontal edges of flow at most 1 in absolute value and q rungs of flow 1/q. Then transport along the B row to v_j. The total energy, including a constant factor for overlapping edges, is
\[
O\left(\frac{q+|i-j|}{m^2K}+\frac1{qm^2}\right).
\]
Consequently
\[
\operatorname{Var}(u_i-v_j)\le\frac{C_1}{m^2}\left(K^{-1/2}+\frac{|i-j|}{K}\right).
\tag{10}
\]
When one index is a sentinel, a direct path to that grounded endpoint gives just the distance term, and if both are sentinels the variance is zero. Same-row differences have a direct-path bound with only the distance term.

For any Y from A, conditional on the anchors its mean is a deterministic convex combination of the two enclosing anchor coordinates (or the anchor itself), and its conditional variance is \(O(E d_i^2/a_i)=O(1/(m^2K))\) after expectation, by the beta order-statistic formula. Similarly for Z from B. If their respective block indices are i,j in 1,...,m+1, the difference of the conditional means is a convex combination of up to four cross-anchor differences whose indices differ by at most \(|i-j|+1\). The triangle inequality in L² for centered variables and (10), followed by total variance, gives
\[
\operatorname{Var}(Y-Z)\le\frac{C_2}{m^2}\left(K^{-1/2}+\frac{|i-j|+1}{K}\right).
\tag{11}
\]
For an anchor, choose either adjoining block and its degenerate interpolation coefficient. All estimates are uniform.

## 6. Every triple has a rare ordering

A triple containing a comparable pair has least-order probability zero. If it contains two distinct x_i,x_j, i<j, their reversed order requires \(v_i\ge u_j\). By (9) the mean difference \(\bar u_j-\bar v_i\) is at least \(g(j-i)\) (sum of interior A spacings minus G_i). By (10) the probability of reversal is \(O(K^{-1/2})\), uniformly even for distant pairs:
\[
\frac{\operatorname{Var}(v_i-u_j)}{g^2(j-i)^2}
=O\left(\frac{1}{\sqrt K(j-i)^2}+\frac{1}{K(j-i)}\right).
\]
The only remaining triple type has \(x=x_\ell\), Y in A and Z in B. Let i,j be Y,Z's block indices. If \(|i-j|\ge3\), their means are separated by at least \(g(|i-j|-1)\). Indeed their means lie within the corresponding mean anchor intervals, and each interior spacing is >=2.85g while each mean rung is <=1.05g. For example j>=i+3 gives \(\bar v_{j-1}-\bar u_i\ge2.85g(j-i-1)+0.95g\), and the reverse direction subtracts at most 1.05g instead. All anchors in these comparisons are interior. By (11) and Chebyshev the opposite order has probability \(O(K^{-1/2})\).

If \(|i-j|\le2\), (11) bounds the difference standard deviation by \(O(gK^{-1/4})\). Set \(\alpha=K^{-1/6}\). When \(|EY-EZ|\ge\alpha g\), the wrong order has probability \(O(K^{-1/2}/\alpha^2)=O(K^{-1/6})\). Otherwise \(E|Y-Z|=O(g(\alpha+K^{-1/4}))\). Conditional on the anchors and Y,Z, x is uniform on its interval of length \(G_\ell\). By (9),(10), \(\Pr(G_\ell<g/2)=O(K^{-1/2})\). Hence
\[
\Pr(\min(Y,Z)<x<\max(Y,Z))
\le\Pr(G_\ell<g/2)+2E|Y-Z|/g=O(K^{-1/6}).
\]
One of the two orders with x in the middle has probability at most half that bound. The constants are uniform over all triples, so \(\delta_3(P)=O(K^{-1/6})=O(n^{-1/12})\). This finishes the theorem. Restricting larger fixed k-sets to three elements also gives \(\delta_k(P)\to0\) for every fixed k>=3.

## 7. Status and remaining work

Primary references directly inspected 30 November 2026:
- Aires–Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, Question 12.7, https://arxiv.org/html/2509.11549v1#S12.
- Aires, *Proof of the Kahn–Saks Conjecture*, arXiv:2609.30895, Theorem 6, Section 5.1 and Theorem 4/Corollary 5, https://arxiv.org/abs/2609.30895. Its recursive near-square-root-width fixed-deficit examples and sufficient width theorem are distinct from this construction. This work makes no claim to a complete solution of the optimal width exponent.
- Earlier [ladder-mode theorem](ladder-mode-variance-agent1.md) and [separated-interval theorem](two-chain-construction-agent1.md), retained as independent simpler approaches.

Independent review should focus on the continuity and fixed-point calibration, differentiation and Brascamp–Lieb bound for the log tilt in (8), exact integer-to-poset conversion, and uniform far-index bound (11). The new theorem requires only classical Prékopa, Brouwer and Brascamp–Lieb plus elementary calculations. Comprehensive novelty and independent verification pending. No verified-count increment.
