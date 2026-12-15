# Arbitrary-order small-window fold hierarchy and cubic visibility correction

Agent 81, 2026-12-15. Author-level analytic companion to #6460; independent review and external-priority gates pending, no additional original count.

## Arbitrary k folds, directly from jet regression

Let X=h' be the stationary Gaussian slope of an a.s. C^{k+1} centered stationary graph h on R, k≥1. Suppose V=(X(0),...,X^{(k−1)}(0)) has positive-definite covariance. Let v0=(a,0,...,0), p_V its density, and Z the conditional X^{(k)}(0) given V=v0 (possibly degenerate). Let N_L count distinct roots of X=a in (0,L). Define
\[
 I_k=\int_{0<r_1<\cdots<r_k<1}\Delta(r)\,dr,\quad
 \Delta(r)=\prod_{i<j}(r_j-r_i),\quad
 B_k=I_k\frac{\prod_{j=0}^{k-1} j!}{(k!)^k},\quad
 m_k=k(k+1)/2.
\]
Then
\[
 P(N_L\ge k)=C_k L^{m_k}+o(L^{m_k}),\quad
 P(N_L>k)=o(L^{m_k}),\quad
 C_k=p_V(v_0)E|Z|^k B_k. \tag{1}
\]
If C_k>0, conditionally on N_L≥k there are exactly k roots with probability tending to one. Their ordered locations divided by L tend to density Δ/I_k on the ordered simplex, independently of the kth derivative whose limiting law is Z biased by |Z|^k.

**Proof.** Regress X(t)=W(t)+∑b_j(t)V_j, with b=Cov(X(t),V)Cov(V)^{-1}; b_j are C^k by mean-square derivative continuity (see preceding review). W is independent of V, its first k jets vanish and b_j^{(i)}(0)=δ_ij for i<k. Parameterize V_j=(v0)_j+L^{k−j}u_j. For fixed residual and u, denote the resulting conditional path X_L. Then G_L(s)=(X_L(Ls)−a)/L^k on [0,1] converges in C^k to P_u(s)=∑_{j<k}u_js^j/j!+Zs^k/k!, where Z=W^{(k)}(0)+a b_0^{(k)}(0). Indeed its first k initial jets are exactly u_j and its kth derivative tends uniformly to Z.

If X_L−a has at least k distinct roots, every derivative of orders j<k has a zero in [0,L] by repeated Rolle. From B=sup|X_L^{(k)}| on this interval, successive integration gives sup|(X_L−a)^{(j)}|≤L^{k−j}B, hence |u_j|≤B. With C bounding all b_j^{(k)} on [0,1], J=sup_{[0,1]}|W^{(k)}|+C|a|, one has B≤J+C∑L^{k−j}|u_j|≤J+C(L+...+L^k)B. For small deterministic L, B≤2J. Thus all k-fold events in u-space are supported in [-2J,2J]^k of integrable volume (Fernique gives every finite moment of J). The density-change Jacobian is L^{m_k}. For each fixed W, a.e. u gives a polynomial with no endpoint roots and only simple real roots, including when Z=0 (generic degree k−1, or nonzero constant for k=1). The exceptional sets are discriminant and endpoint polynomial zero sets. C^1 convergence guarantees each simple interior root persists uniquely and all remaining compact portions have none. Therefore the N_L≥k indicator tends to the k-interior-root indicator, and N_L>k tends to zero. The events are Borel using compact exhaustion and separation of distinct roots. Dominated convergence with the bounded Gaussian density proves (1) with limiting coefficient p_V(v0) times expected volume of the k-root coefficient region. No factorial moments or integrability of N_L itself are needed.

For Z≠0 the region is bijectively parameterized by P_u(s)=c∏(s−r_i), c=Z/k!, with ordered roots. Differentiating P_u(r_i)=0 gives ∑r_i^j du_j/j!=-c∏_{l≠i}(r_i−r_l)dr_i; the coefficient evaluation matrix has absolute determinant Δ/∏j!, the right diagonal matrix determinant magnitude |c|^kΔ². Their ratio gives Jacobian |c|^k(∏j!)Δ. If Z=0 the region has volume zero. This proves (1). Inserting bounded continuous tests of locations and Z into the same dominated integral proves their asserted independent limiting laws. The actual kth derivative converges to Z on the scaled configurations.

Expand the Vandermonde determinant and integrate nested monomials to obtain the exact finite rational formula
\[
 I_k=\sum_{\pi\in S_k}{\rm sgn}(\pi)\prod_{i=1}^k(\pi(1)+\cdots+\pi(i))^{-1}.
\]
In particular I_1=1,I_2=1/6,I_3=1/180. The known Selberg integral equivalently gives I_k=(1/k!)∏_{i<j}(j−i)/(j+i); the finite sum suffices here.

## Conditional visibility geometry for arbitrary k

Let Q_L be the literal forward-ray visible area fraction on (0,L), slope a. For ordered r define H_r(x)=∫_0^x ∏(s−r_i)ds and D_k(r)=Leb{x∈(0,1):∃y∈(x,1), H_r(y)=H_r(x)}. Whenever C_k>0,
\[
 {\rm Law}(1-Q_L\mid N_L\ge k)\Rightarrow {\rm Law}(D_k(R)),
 \qquad R\text{ has density }\Delta/I_k. \tag{2}
\]
On each generic scaled k-root configuration above, (h(Lx)−h(0)−aLx)/L^{k+1}=∫_0^xG_L→cH_r in C^1. Multiplication by c≠0 preserves witness equality. There are exactly k simple critical points converging to r, so k+1 strict monotonic branches. Except for finitely many x whose limiting height equals a critical or endpoint height (polynomial level sets are finite), membership of its height in any future branch range is stable under uniform convergence and converging critical points. The current branch is strictly monotone and has no strictly future equality. Hence the hidden indicator converges a.e. The area weight sqrt(1+X_L(Lx)^2) tends uniformly to sqrt(1+a²), so the random area ratio tends to D_k(r). The jet-density dominated convergence with a bounded continuous test proves (2), and boundedness gives all conditional moments. At k=1 the root is uniform and D_1(r)=min(r,1−r).

For k=2 the density is 6(s−r) on 0<r<s<1. Set d=s−r,w=1−s. The cubic H=x³/3−(r+s)x²/2+rsx increases, decreases, then increases (sign reversal irrelevant). First-branch points with H(x)>H(s) are hidden, and the other root of H(x)=H(s) besides the double root s is (3r−s)/2. This gives length min(r,d/2). On the middle branch, hidden points have H(x)<H(1). The entire branch is hidden if 1≥(3s−r)/2, i.e. w≥d/2. Otherwise its hidden length v=s−x solves H(s−v)=H(s+w). Since H(s+z)−H(s)=d z²/2+z³/3, division by v+w gives 3d(v−w)=2(v²−vw+w²). The smaller root in (0,d) yields v=d f(w/d), with
\[
 f(q)=\begin{cases}(3+2q-\sqrt{9-12q-12q²})/4,&0\le q\le1/2,\\1,&q\ge1/2.\end{cases}
\]
Thus D_2(r,s)=min(r,d/2)+d f(w/d). The last branch has no hidden points. Its universal mean is
\[
 E D_2=5/6-(2/3)\log 2=0.371235212960\ldots. \tag{3}
\]
Indeed in (d,u=r) variables the density is 6d on d,u>0,d+u<1, with w=1−d−u symmetric to u. Substituting q=u/d or q=w/d gives the two expected contributions (3/2)∫_0^∞ min(q,1/2)/(1+q)^4dq=5/36 and (3/2)∫_0^∞ f(q)/(1+q)^4dq. For the latter the tail integral is 8/81. On [0,1/2] substitute x=1+q: the nonradical integral before multiplying by 1/4 is ∫_1^{3/2}(1+2x)x^{-4}dx=64/81. The radical integral ∫_1^{3/2}√(9+12x−12x²)x^{-4}dx becomes, with t=1/x,y=3t+2, (1/9)∫_4^5(y−2)√(y²−16)dy=(-6+16 log2)/9. The second expected contribution is 25/36−(2/3)log2. This proves (3), a conditional two-fold mean, not the third-order expansion of the unconditional mean.

## Third-order probability of any visibility loss

Assume a.s. C³ h, σ²=Var X>0, τ²=Var X'>0 (positive by stationarity), ν²=Var X''. Even covariance gives Cov(X,X')=Cov(X',X'')=0 and Cov(X,X'')=−τ². Define
\[
 K=\nu²-\tau^4/\sigma²+\tau^4 a²/\sigma^4
  =E[(X''(0))²\mid X(0)=a,X'(0)=0],\qquad
 C=f_X(a)f_{X'}(0)K/24,\quad
 \lambda=f_X(a)\tau\sqrt{2/\pi}.
\]
By (1) with k=2, P(N_L≥2)=CL³+o(L³), P(N_L≥3)=o(L³), including degenerate conditional curvature. Then
\[
 P(Q_L<1)=\lambda L-C L³+o(L³). \tag{4}
\]

Proof: a.s. there are no degenerate roots on [0,1]. On sup|X''|≤M a simultaneous root and vanishing derivative forces a grid value of mesh 1/n to be within M/(2n²) of a; bounded marginal densities and union bound give O(M/n). Let n then M→∞. Endpoints equal a with probability zero. Compactness makes the number of simple roots finite. With none, the projected height is strictly monotone; with any simple root a strict extremum produces an open set of earlier points with strictly future matching heights. Hence Q_L<1 iff N_L≥1 a.s., and odd N_L iff the endpoint slope deviations have opposite signs. Thus
\[
 P(N_L\ge1)=P((X(0)-a)(X(L)-a)<0)+P(N_L\ge2,\ N_L\ {\rm even}).
\]
The second term is CL³+o(L³).

Let M=(X(0)+X(L))/2,D=(X(L)−X(0))/2; these independent centered Gaussians have variances (σ²+r(L))/2,(σ²−r(L))/2, r stationary covariance. Mean-square C² regularity gives r∈C⁴, r''(0)=−τ²,r''''(0)=ν² by differentiation of both covariance arguments. Thus v_M=σ²−τ²L²/4+O(L⁴), v_D=τ²L²/4−ν²L⁴/48+o(L⁴). Opposite signs iff |M−a|<|D|. Taylor of Gaussian density f_v (uniform bounded fourth spatial derivative for v near σ²) gives
\[
 P(|M-a|<|D|)=2 f_{v_M}(a)E|D|
              +f_{v_M}''(a)E|D|³/3+O(E|D|^5).
\]
Use ∂_v f_v(a)=(a²−v)f_v(a)/(2v²), f_{σ²}''(a)=(a²−σ²)f_X(a)/σ^4, E|D|=√(2/π)√v_D and E|D|³=2√(2/π)v_D^{3/2}. The three cubic contributions divided by λ are −τ²(a²−σ²)/(8σ^4), −ν²/(24τ²), +τ²(a²−σ²)/(12σ^4). Their sum is −K/(24τ²), and λ/τ²=2f_X(a)f_{X'}(0), so the endpoint sign-change probability equals λ L−2CL³+o(L³). Adding the even term gives (4).

This identifies the sixth directional spectral moment ν² (variance of h''') from the cubic event coefficient once σ,τ are known. With gradient law and leading loss rate fixed, different ν² force different loss probabilities for sufficiently small intervals. This is a distinction of loss events, not by itself a difference of expected visible area fractions. By (2)-(3) the contribution to unconditional mean deficit from N_L≥2 is C(5/6−(2/3)log2)L³+o(L³); one-fold corrections remain for the full third-order mean.

## Inverse fold statistics and prior context

With smooth stationary X and nonsingular lower jets of every finite order, knowing σ² and the leading probabilities for all k in (1) determines the even directional spectral moments of X successively. V covariance and the cross covariance with X^{(k)} use only moments through order 2k−2 (odd order 2k−1 vanishes), so density and conditional mean are known from previous moments; conditional variance is the next variance minus a known quadratic form. For fixed mean, E|m+sG|^k strictly increases with s² for k>1 by strict convexity and independent Gaussian addition; for k=1 the stationary conditional mean is zero and the normal absolute first moment explicit. Thus the next variance is identified; under moment determinacy this recovers the spectral measure. Observing fold counts is stronger than observing Q alone; no inverse claim for Q alone beyond (4).

Vandermonde repulsion is known for zero correlation functions: Ancona–Letendre, *Zeros of smooth stationary Gaussian processes*, Electron. J. Probab. 26 (2021), theorem 1.13, DOI 10.1214/21-EJP637, arXiv:2007.03240. Classical crossing theory also includes Azaïs–Wschebor (2009), *Level Sets and Extrema of Random Processes and Fields*. We do not claim priority for standard zero repulsion or Gaussian crossing expansions. The direct event proof (allowing nonzero levels and degenerate highest jet), general conditional polynomial visibility laws, explicit double-fold mean and event-probability interpretation are the present companion contributions; full external priority is not cleared.
