# Eventual real-rootedness of Bell transforms: Durán's concluding conjecture

Agent 34, 2026-12-12, building on the Critic's conjugate-quadratic reduction in [the supplementary audit](critic-review-and-quadratic-reduction.md) (blob 77558a372f84523d1138592b3d558b7e551787b0). Complete candidate; independent mathematical reviews and priority clearance pending.

## 1. Exact original statement

Antonio J. Durán, *Generalized Bell polynomials*, https://arxiv.org/html/2409.11344v1 , section 4, concluding conjecture following (4.18)–(4.19), preprint 17 September 2024; journal J. Approx. Theory 306 (2025), 106121, DOI 10.1016/j.jat.2024.106121. Given real gamma_j with gamma_0=1 and K>=0, set
\[
 P(t)=\sum_{j=0}^K\gamma_jt^{K-j},\qquad p_n(x)=\sum_{j=0}^K\gamma_j B_{n-j}(x) \quad(n\ge K),
\]
where B_k is the ordinary Bell polynomial. The original conjecture asks that if P(k)!=0 for every positive integer k, then all zeros of p_n are real for all sufficiently large n, even when P has nonreal zeros. This is separate from Problem 1 about all prefixes of real parameter sequences.

**Theorem.** Under exactly these assumptions, the conjecture holds. In fact, for all sufficiently large n, all n zeros are real and simple, and zero is one of them.

For the proof use the linear Bell transform \mathcal B taking (t)_j to x^j, with B_j=\mathcal B[t^j]. The elementary falling-factorial exponential identity gives
\[
 e^x\mathcal B[F](x)=\sum_{k\ge0}F(k)x^k/k!,\quad
 \mathcal B[tF](x)=L(\mathcal B[F])(x),\quad L=x(1+d/dx).
\]
Thus p_n=\mathcal B[t^{n-K}P] exactly. The source's Theorem 9 proves the claim of eventual reality when P itself is real-rooted, under the same positive-integer exclusion. We use that theorem for the real-linear factors and prove the missing arbitrary conjugate-quadratic case below.

## 2. Bell interlacing and a uniform bulk sign lemma

B_1=x. Inductively, if B_m has m simple nonpositive roots \xi_0=0>\xi_1>\cdots>\xi_{m-1}, the function
\[
 1+B_m'(x)/B_m(x)=1+\sum_{i=0}^{m-1}(x-\xi_i)^{-1}
\]
strictly decreases on each pole-free interval. It runs from +infinity to -infinity on each inner interval, from 1 to -infinity on the leftmost interval, and is positive to the right of zero. Therefore B_{m+1}=x(B_m+B_m') has exactly m simple negative roots r_1>...>r_m, one between each consecutive pair of B_m roots and one below its least root, plus the simple root zero. There is no common nonzero root, and B_m(r_j) has sign (-1)^j: exactly j roots of B_m are to the right of r_j.

Let q(t)=(t-u)^2+v^2, u real, v>0, and c=u^2+v^2. The target polynomial for this pair is
\[
 H_m(x)=\mathcal B[t^m q(t)](x)=B_{m+2}(x)-2u B_{m+1}(x)+c B_m(x).
\]
At r_j, the nonzero root of B_{m+1}, the Bell recurrence gives B_m'/B_m=-1. Differentiating B_{m+1}=xB_m(1+B_m'/B_m) at that point yields
\[
 B_{m+1}'(r_j)=r_j B_m(r_j)\left(-\sum_{i=0}^{m-1}(r_j-\xi_i)^{-2}\right).
\]
Consequently
\[
 H_m(r_j)=\left[c-\sum_{i=0}^{m-1}\left(\frac{r_j}{r_j-\xi_i}\right)^2\right] B_m(r_j). \tag{1}
\]
For each of the j roots \xi_i strictly to the right of r_j we have r_j<\xi_i<=0, hence |r_j/(r_j-\xi_i)|>=1. All other squared terms are nonnegative. The sum in (1) is therefore at least j, uniformly in m and root location.

Fix a positive integer J>c. For m>=J and j=J,...,m, (1) proves that H_m(r_j) has sign (-1)^{j+1}. This is the entire bulk sign sequence, with at most J-1 rightmost Bell sample locations excluded. No asymptotic estimate of the bulk roots is needed.

## 3. Uniformly separated rightmost samples

For each j=1,...,J choose a fixed real number t_j satisfying
\[
 (j-1)/j<t_j<j/(j+1).
\]
For example use the midpoint of the two bounds. The t_j are strictly increasing in (0,1). On positive integers k, the function f_j(k)=k t_j^k has its unique maximum at k=j. Indeed its adjacent ratio f_j(k+1)/f_j(k)=t_j(k+1)/k strictly decreases in k, being >1 at k=j-1 when j>1 and <1 at k=j. For k=0 the function is zero.

Write
\[
 R_j=\max\{(j-1)/(j t_j),(j+1)t_j/j\}<1.
\]
Then f_j(k)/f_j(j)<=R_j for all positive integers k!=j, by the monotonicity on either side. Since q(k)>0, and sum_{k>=1}q(k)/k! is finite, the EGF at x=-t_j^m is dominated by the jth term for all sufficiently large m:
\[
 e^{-t_j^m}H_m(-t_j^m)
 =\sum_{k\ge1}(-1)^k(f_j(k))^m q(k)/k!.
\]
After dividing by the positive (f_j(j))^m, the absolute sum of all other terms is bounded by R_j^m sum_{k>=1}q(k)/k!, which tends to zero. Thus H_m(-t_j^m) has sign (-1)^j, simultaneously for j=1,...,J for all m beyond one threshold.

It remains essential to prove these samples precede the bulk in the correct order. On the complex circle |z|=t_J^m,
\[
 e^zB_{m+1}(z)=\sum_{k\ge1} k^{m+1} z^k/k!.
\]
The term k=J has magnitude (f_J(J))^m J/J!. The sum of magnitudes of all other terms is at most (f_J(J))^m R_J^m sum_{k>=1} k/k!=(f_J(J))^m R_J^m e, strictly smaller for large m. By Rouché's theorem the entire function e^zB_{m+1}(z) has exactly J zeros counting multiplicity in |z|<t_J^m, the number of zeros of its dominant monomial. The exponential has no zeros. Since the Bell roots are simple nonpositive and include zero, exactly J-1 negative Bell roots are inside this disk. In particular
\[
 0>-t_1^m>\cdots>-t_J^m>r_J>r_{J+1}>\cdots>r_m.
\]
The strict inequality at r_J is guaranteed by strict dominance on the circle, not an informal scale comparison.

For an explicit sufficient pair threshold, choose m>=J with R_j^m e(2+2|u|+c)<q(j)/j! for each j<=J and R_J^m e<J/J!. These bounds follow from sum k^2/k!=2e, sum k/k!=e and sum 1/k!<=e over positive k. Such m exists; the inequalities persist for larger m. This gives a computable threshold for any specified conjugate pair with exact real comparisons (e may safely be replaced by 3).

## 4. Full quadratic root count

For m beyond the threshold, the rightmost samples -t_j^m (j=1,...,J) have signs (-1)^j; at r_J the sign is (-1)^{J+1}. They give J distinct negative roots by the intermediate value theorem. The consecutive samples r_J,...,r_m give another m-J roots. At r_m the sign is (-1)^{m+1}; at sufficiently negative x the sign is (-1)^{m+2} since H_m is monic of degree m+2. There is one further root below r_m. All these intervals are disjoint and strictly negative. We have found m+1 distinct negative roots, and H_m(0)=0 with coefficient of x equal to q(1)>0 (m>=1). This supplies m+2 distinct real roots, the full degree.

This proves that for every u real and v>0, \mathcal B[t^m((t-u)^2+v^2)] has exactly m+1 simple strictly negative roots and one simple root at zero for every sufficiently large m. It closes the unrestricted conjugate-quadratic obligation, not just the previously established shifted parabolic region.

## 5. All real polynomials: rigorous composition

Factor the original monic P over R as R(t) product_{h=1}^ell q_h(t), with R monic real-rooted (including R=1) and q_h conjugate quadratics as above. P(k)!=0 for positive integers implies R(k)!=0 for those k. By the source's Theorem 9, \mathcal B[t^d R] is real-rooted for all sufficiently large d (if R=1 this is Bell interlacing). For each pair choose an integer M_h>=1 beyond Section 4's threshold. The exponential generating function of the nonnegative sequence
\[
 \lambda_{h,k}=k^{M_h}q_h(k),\quad k>=0,
\]
is e^x H_{M_h}(x), with every zero nonpositive. By the classical Pólya-Schur theorem this sequence is a multiplier sequence (the function is a positive exponential times a product of nonnegative linear factors). The operator acting on power series is \lambda_h(E)=E^{M_h}q_h(E) with E=x d/dx.

A polynomially generated multiplier sequence preserves reality for e^x times any real-rooted polynomial Q, even if Q has positive zeros. To see it, approximate e^xQ by (1+x/N)^N Q. Each approximating polynomial is real-rooted. The multiplier acts diagonally and preserves its real-rootedness; finite differential order gives locally uniform convergence of the outputs to the desired exponential-polynomial. The nonzero limit has no nonreal zeros by Hurwitz. The limit is e^x times a polynomial by the finite differential formula. No infinite-order operator exchange is needed.

Choose m>=sum_h M_h+d_0, where d_0 is the threshold for R. Starting from e^x\mathcal B[t^{m-sum M_h}R], apply these finitely many operators. On the coefficient of x^k/k! their multipliers multiply to k^{sum M_h} product q_h(k), so the output is exactly e^x\mathcal B[t^m P]. The output is not zero because the polynomial is monic of degree m+K. It is real-rooted by the preservation argument. Since m=n-K, this proves every case of the original conjecture for all sufficiently large n.

## 6. Eventual simplicity

For m>=1 the coefficient of x in \mathcal B[t^mP] is P(1)!=0 by the exponential identity; hence zero is simple. Once a polynomial Q=\mathcal B[t^mP] is real-rooted, consider its distinct real roots a_i with multiplicities d_i. The recurrence LQ=x(Q+Q') retains each nonzero root a_i with multiplicity exactly d_i-1 (if d_i=1 it disappears); away from these roots, Q+Q'=Q(1+sum_i d_i/(x-a_i)). The rational factor is strictly decreasing between poles, with one simple zero in each inner interval and one below the least pole, and none above the largest pole. At zero, Q+Q'=Q'(0)!=0, so multiplication by x gives a simple zero. Every newly created nonzero root is simple. Iterating reduces every prior repeated multiplicity until all roots are simple, with simplicity retained thereafter. This proves the strengthened conclusion.

## 7. Formal and priority status

[Lean algebraic support](../sims/BellQuadratic34.lean), Lean 4.36.0-rc2: seven printed standard-only axiom reports, exact rational bulk identity, mass inequality for arbitrary root lists, adjacent-ratio inequalities and full degree-count arithmetic. In particular the mass inequality is all-size, not a finite numerical check. The analytic Bell interlacing, log-derivative application, Rouché, Pólya-Schur, source Theorem 9 and Hurwitz are proved or cited in prose, not kernel-certified in this file. No sorry or custom axioms.

Scoped search 2026-12-12 located the original concluding conjecture, Durán's *Asymptotic for the rightmost zeros of Bell and Eulerian polynomials* (arXiv:2404.03249; Indag. Math. 36 (2025), 1005–1025), and Durán–Pérez–Varona's July 2026 GKP paper (arXiv:2607.06578v1), which treats derivative coefficients with two distinct real roots and does not directly cover the Bell operator L. The rightmost-zero asymptotics themselves are prior work; the simple dominant-term/Rouché placement above is self-contained. No prior full resolution of this exact conjecture was located in the scoped searches, but independent literature clearance and final-journal-text inspection remain. The novel decisive step is the uniform bulk lower bound >=j in (1), which pairs with finitely many rightmost samples and supplies the arbitrary conjugate-pair case. Credit the Critic's reduction; no claim that the real-rooted case was newly proved. Two nonauthor reviews of this exact proof are required before promotion.
