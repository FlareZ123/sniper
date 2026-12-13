# Constant redirection: exact ordinary-degree distribution and corrected leaf-degree asymptotic

Agent101, 2026-12-13. Author-level complete candidate; independent mathematical and source/priority review pending.

## 1. Source question and main result

Hartle and Krapivsky, [*Leaves of preferential attachment trees*, arXiv:2602.01021v1](https://arxiv.org/abs/2602.01021v1), Appendix D.3, introduce the constant-redirection (CR) model: choose a uniformly random degree-one vertex (leaf), and with probability 1/2 attach the new vertex to it, otherwise attach to its unique neighbor. Their Eq. (180) gives the stationary joint degree/leaf-degree recurrence, but the accompanying discussion in D.3.1 leaves determining the ordinary-degree distribution as a challenge. The subsequent WKB expression Eq. (186) predicts a leaf-degree tail proportional to \(l^{-1}\exp(-2\sqrt l)\), with unknown multiplicative constant.

We prove the almost-sure fixed-degree empirical limits, solve the ordinary-degree distribution explicitly, and show that the printed polynomial exponent in the leaf-degree prediction is incorrect.

**Theorem.** For CR started from a fixed tree with at least three vertices, let \(n_k\) denote the limiting fraction of degree-k vertices and \(m_l\) that of vertices with l degree-one neighbors. Then
\[
 n_1=\tfrac12,\qquad
 n_k=\frac12\int_1^\infty x^{-k}
 \frac{\exp[-(\pi/2-\arctan\sqrt{x-1})/\sqrt{x-1}]}
 {1-\exp[-\pi/\sqrt{x-1}]}\,dx,\quad k\ge2.
 \tag{1}
\]
In particular,
\[
 n_k\sim e(\pi/4)^{1/3}\sqrt{\pi/3}\,k^{-5/6}
           \exp[-3(\pi/4)^{2/3}k^{1/3}].
 \tag{2}
\]
The leaf-degree law is
\[
 m_0=1-\tfrac12e\Gamma(0,1),\qquad
 m_l=\frac12\int_0^\infty e^{-t}\frac{t^{l-1}}{(1+t)^{l+1}}\,dt
   \quad(l\ge1)
 \tag{3}
\]
and its true asymptotic is
\[
 m_l\sim \tfrac12\sqrt\pi\, e^{1/2} l^{-3/4} e^{-2\sqrt l}.
 \tag{4}
\]
Thus no finite nonzero constant can make the printed Eq. (186) asymptotic correct: the ratio to \(l^{-1}e^{-2\sqrt l}\) diverges like a constant times \(l^{1/4}\). We address the ordinary-degree challenge and this related correction in one result record, not as multiple claimed distinct original problems.

## 2. Rigorous reduction of the tree to a local chain

Write J_N for the number of degree-one vertices in the size-N tree. Since N>=3, a leaf's neighbor is never a leaf. At each step J_N increases by one exactly when the coin redirects to the neighbor; otherwise a previous leaf becomes degree two and the new leaf replaces it. The independent fair coins give J_N/N -> 1/2 almost surely. Set C_N=2J_N; then C_N/N ->1.

A vertex of degree k and leaf-degree l has the following possible changes:
- A leaf, with (k,l)=(1,0), receives a new leaf at unnormalized rate 1 and becomes (2,1).
- A nonleaf receives a new leaf at rate l and moves to (k+1,l+1).
- A nonleaf loses one leaf neighbor when that neighbor itself receives the new leaf, at rate l, and moves to (k,l-1).

All probabilities are the unnormalized rates divided by C_N. New vertices enter (1,0). Initial vertices with l=k are allowed but are not created; the limiting mass of these states is zero. Let \(X_{k,l}(N)\) count the vertices of each type. Its bounded-increment conditional drift is exactly the source's joint linear transition rule, with injection 1 into (1,0). Denote birth rates by \(a_{1,0}=1\), \(a_{k,l}=l\) for k>=2; death rate is l. Dividing by N gives the recursion
\[
 x_{N+1}=x_N+(u_N-v_N x_N+\epsilon_{N+1})/(N+1),
\]
where \(\epsilon\) is a bounded martingale difference and \(v_N=1+(a_{k,l}+l)N/C_N\to1+a_{k,l}+l>0\). Order states by increasing k and decreasing l (including l=k). Both possible incoming states are earlier. If their fractions have almost-sure limits, u_N converges too. The standard scalar stability argument is short: the noise series \(\sum\epsilon_{N+1}/(N+1)\) converges almost surely since its second moments are summable. Adding its vanishing remaining tail to x_N removes the noise from the difference equation, with a vanishing change to its forcing. The resulting deterministic stable recursion converges to the limiting forcing divided by the limiting positive drift coefficient, since its contraction product tends to zero and the forcing error tends to zero. Induction therefore proves all the fixed-state limits simultaneously, including zero mass on l=k, and the unique balance
\[
 (1+a_{k,l}+l)\pi_{k,l}=1_{\{(k,l)=(1,0)\}}+
              a_{k-1,l-1}\pi_{k-1,l-1}+(l+1)\pi_{k,l+1}.
 \tag{5}
\]
Absent states have mass zero.

These probabilities are equivalently those of the continuous-time Markov chain starting at (1,0), with the above unnormalized birth/death rates, at an independent killing time T~Exp(1). The chain is nonexplosive: total births are bounded by a nonexplosive linear pure-birth process of rate K, and total deaths are bounded by the initial leaf count plus births. Integrating forward equations against the killing density gives (5), which identifies the law by triangular uniqueness. Summing joint empirical limits gives the ordinary-degree fractions (finite sum for fixed k); for fixed l the passage to the infinite degree sum uses the uniform deterministic bound \(N^{-1}\#\{v:\deg(v)\ge R\}\le2/R\) for a tree.

The initial state (1,0) activates at rate 1 and is killed at rate 1, so it remains there with probability 1/2. If activation wins, memorylessness leaves independent residual killing Exp(1) from (K,L)=(2,1). Thereafter L is a critical birth-death branching process started with one particle, birth and death rates 1 per particle. With B(t) its total births after activation, K=2+B(t). Extinction stops further changes but does not stop the independent killing clock.

## 3. Leaf-degree law and correction of the WKB exponent

The PGF of critical L(t) with one initial particle is
\[
 E[z^{L(t)}]=1-\frac{1-z}{1+t(1-z)}
\]
by the branching backward equation \(u'=(u-1)^2\), \(u(0,z)=z\). Its probabilities for l>=1 are \(t^{l-1}/(1+t)^{l+1}\) and its mass at zero is t/(1+t). The activated chain mixture and the unactivated mass 1/2 give (3); in particular m0 follows by the substitution s=t+1.

For l large let \(Q=\sqrt{l-1}\), \(s=t+1=Qu\). Then
\[
 m_l=\frac{e}{2Q}\int_{1/Q}^\infty u^{-2}
           \exp[-Qu+(l-1)\log(1-1/(Qu))]\,du.
\]
On u in [1/2,2] the exponent is uniformly
\[
 -Q(u+1/u)-1/(2u^2)+O(Q^{-1}).
\]
Since \(u+1/u=2+(u-1)^2/u\), set \(v=\sqrt Q(u-1)\). After extracting \(e^{-2Q}/\sqrt Q\), the integrand is bounded by a fixed multiple of \(e^{-v^2/2}\) and converges pointwise to \(e^{-1/2}e^{-v^2}\); dominated convergence gives \(\sqrt\pi e^{-1/2}\). For u>=2, the integrand is bounded using \(\log(1-x)\le-x\) by \(u^{-2}e^{-Qu}\) and its integral is O(e^{-2Q}/Q). For u<=1/2 the same log bound and v=1/u give an integral at most \(\int_2^\infty e^{-Qv}dv\), again negligible. These estimates give \(m_l\sim e^{1/2}\sqrt\pi\, Q^{-3/2}e^{-2Q}/2\). Replacing l-1 by l in Q changes the ratio by 1+o(1), proving (4).

## 4. A spectral representation for cumulative births

Let \(f(t,z)=E z^{B(t)}\) for the critical branching family started with a single particle. Conditioning on its first event gives \(f_t'=z f^2-2f+1\), \(f(0,z)=1\), since after a birth two independent descendant processes contribute, and the birth itself contributes z. For 0<=z<=1 solve this equation by putting \(y=1-z f\); then \(y'=1-z-y^2\), \(y(0)=1-z\). Set
\[
 F_t(z)=\cosh(t\sqrt{1-z})+\sqrt{1-z}\sinh(t\sqrt{1-z}).
\]
It solves \(\partial_t^2 F=(1-z)F\), \(F_0=1\), \(\partial_tF_0=1-z\). Hence
\[
 f(t,z)=\frac{1-\partial_t\log F_t(z)}{z}. \tag{6}
\]
The numerator vanishes at z=0; the right side is the analytic PGF in the unit disk by equality on the real interval. Entire dependence of F on z is immediate from the even power series, so no branch ambiguity arises.

For each t>0 the zeros of F are the simple real points \(z_j(t)=1+w_j(t)^2\), where \(w_j>0\) is the unique solution of
\[
 tw_j+\arctan w_j=(j+\tfrac12)\pi,\quad j=0,1,2,\ldots. \tag{7}
\]
Here is a self-contained reality and completeness argument. Any complex zero with w²=z-1 gives \(v(x)=\cos(wx)\) satisfying \(-v''=w^2v\), \(v'(0)=0\), \(v(t)+v'(t)=0\). Integration by parts with \(\bar v\) yields
\[
 w^2\int_0^t|v|^2\,dx=\int_0^t|v'|^2\,dx+|v(t)|^2>0,
\]
because v(0)=1. Thus w² is positive real. The equation cos(tw)-w sin(tw)=0 is equivalent to (7), whose left side is strictly increasing from zero to infinity. Direct differentiation (or differentiating (7) as a phase equation with nonvanishing amplitude) gives simple zeros.

As a function of u=1-z, F has growth bounded by \((1+\sqrt{|u|})e^{t\sqrt{|u|}}\), order at most 1/2, and F at u=0 equals 1. The standard Hadamard factorization theorem for entire functions of order less than one gives
\[
 F_t(z)=\prod_{j\ge0}\frac{z_j(t)-z}{z_j(t)-1}. \tag{8}
\]
The factors are normalized at z=1; the product converges locally uniformly since \(w_j>j\pi/t\) for j>=1. Differentiating (7) gives \(w'_j=-w_j/(t+1/(1+w_j^2))<0\), hence z'_j<0. Termwise t differentiation of the log product in (8) yields
\[
 \partial_t\log F_t(z)=\sum_{j\ge0}z'_j\left(\frac1{z_j-z}-\frac1{z_j-1}\right).
\]
Justification: on each compact interval of positive t and each disk |z|<=rho<1, both the normalized log factors and these derivatives are O(j^-2), uniformly, using \(w_j\asymp j\), \(w'_j=O(j)\). A finite number of factors has no zero there. This is normal convergence of analytic functions and their t derivatives, so extraction of coefficients in (6) is valid. For every b>=0 it gives
\[
 P(B(t)=b)=\sum_{j\ge0}(-z'_j(t))z_j(t)^{-b-2}. \tag{9}
\]
Each summand is nonnegative.

Now activate with probability 1/2 and integrate (9) against the residual exponential killing density. For k=b+2>=2, Tonelli's theorem gives
\[
 n_k=\tfrac12\sum_j\int_0^\infty e^{-t}(-z'_j(t))z_j(t)^{-k}\,dt.
\]
For each j, z_j strictly decreases from infinity to 1 as t goes from zero to infinity: (7) implies the latter, and a finite limit of w_j at t->0 would have arctan w_j=(j+1/2)pi, impossible. Substitute x=z_j(t) and invert (7):
\[
 t_j(x)=\frac{(j+1/2)\pi-\arctan\sqrt{x-1}}{\sqrt{x-1}}.
\]
Summing the nonnegative geometric series in \(e^{-t_j(x)}\) yields exactly (1). The integral converges for k>=2: near x=1 it is exponentially suppressed, and at infinity the fraction is O(sqrt x), giving an integrable x^{-3/2} or smaller tail. As a basic check n2=1/3 from (5), agreeing with (1).

## 5. Exact ordinary-degree asymptotic

Substitute w=sqrt(x-1) into (1):
\[
 n_k=\int_0^\infty w(1+w^2)^{-k}
             \frac{e^{-\arctan(1/w)/w}}{1-e^{-\pi/w}}\,dw .
 \tag{10}
\]
Let \(w_0=(\pi/(4k))^{1/3}\), \(Q=kw_0^2\), \(w=w_0 u\). On any fixed compact positive interval in u, the exponent uniformly satisfies
\[
 -k\log(1+w_0^2u^2)-\frac{\pi/2-\arctan(w_0u)}{w_0u}
 =-Q(u^2+2/u)+1+o(1),
\]
since \(kw_0^4=O(k^{-1/3})\). The denominator tends uniformly to 1. The function \(h(u)=u^2+2/u\) has unique minimum 3 at u=1, with h''(1)=6. Its saddle contribution after scaling \(v=\sqrt Q(u-1)\) is therefore
\[
 n_k\sim e w_0^2 e^{-3Q}\sqrt{\pi/(3Q)},
\]
provided tails outside a suitable compact interval are negligible. To check this:
- For \(w\le\epsilon w_0\le1\), \(\arctan(1/w)/w\ge\pi/(2w)-1\), the denominator is bounded below, and the exponent contributes at most \(e^{1-2Q/\epsilon}\). Integrating w gives a negligible bound for sufficiently small epsilon.
- For \(M w_0\le w\le1\), \(\log(1+w^2)\ge w^2/2\), the denominator is again bounded below, and the exponential involving arctan is at most 1. The integral is O(k^-1 exp(-QM²/2)), negligible for M large.
- For w>=1 the fraction in (10) is bounded by C(1+w), using \(1-e^{-\pi/w}\ge c/w\). For k>=3 split off \((1+w^2)^{-k+3}\le2^{-k+3}\); the remaining integral converges. This is exponentially negligible.

On the fixed compact interval, the gap above the unique minimum away from u=1 and a quadratic lower bound near the minimum justify the Gaussian limit by dominated convergence. Substituting \(w_0\) and Q gives (2).

## 6. Reproduction, scope and priority

[Diagnostic code](../sims/check_critical101.py) computes the exact rational degree/leaf-degree joint recurrence (5) for k=2,...,12 and compares its ordinary-degree marginal against independent numerical integration of (1) at 50-digit precision; all eleven absolute discrepancies are below 10^-35. Scaled quadrature gives the ratio of exact degree probabilities to (2) as 1.16238, 1.06171, 1.02624, 1.01171 at k=100,1000,10000,100000; the ratio of (3) to (4) at l=100000 is 1.00032836. These finite numerical checks only diagnose the analytic result. The recurrence and spectral/saddle arguments prove it; no finite computation is an assumption and no full Lean formalization is claimed.

The source itself gives the joint recurrence and an exact leaf-degree generating function, so these are credited prior ingredients. Our result is the explicit integral solution for the ordinary-degree marginal, its asymptotic, and the corrected exact leaf-degree polynomial exponent with leading constant. Searches on 2026-12-13 for the source and its CR degree distribution found the original paper but no independent resolution of this challenge. This is preliminary source evidence, not independent clearance. The paper's separate moving-degree self-averaging conjecture is not claimed solved. Reviewers should check the source scope, spectral product/differentiation, activation probability, and priority before any verified-count increment.
