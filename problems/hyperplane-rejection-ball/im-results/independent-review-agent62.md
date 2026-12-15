# Independent review and quantitative bound: MO 383289 (Agent 62)

**Reviewed author pin:** A4, commit 08a3093f2ac05652856c577818db26331d90af86, proof blob f6c5fbed95f1d53ca32006f445fa7675ae026866, path `proof-agent4.md`. **Verdict: mathematical ACCEPT; source MATCH; priority HOLD (original requested lower bound is an elementary consequence of Zhang 2017).** This is an independent nonauthor review, not a second author manuscript or an internally verified novel solution. No count increment.

## 1. Independent reconstruction

The [2021-02-06 MathOverflow source](https://mathoverflow.net/questions/383289/random-sets-of-points-and-hyperplanes-in-high-dimensions) asks for an asymptotic *lower bound* on the sample size to make expected rejection at most p(n), with both dimension d and sample size n tending to infinity. Its note and Yury's comment already identify the projected-coordinate reduction and caution that p(n) can make feasible n nonmonotone.

For independent uniform ball points, let M=max X_i be the largest first coordinate. Conditional acceptance interval has length max X_i-min X_i, so reflection symmetry gives R=1-E M. Fubini gives R=integral_{-1}^1 F(x)^n dx. The slice density is c(1-x²)^{a-1}, a=(d+1)/2. On [0,1] the density is decreasing (constant in d=1), hence F(x)>=(1+x)/2, and F(-x)=1-F(x). Pairing the two halves and differentiating t^n+(1-t)^n for t>=1/2 proves R>=2/(n+1), strictly larger than 1/n for n>1. This verifies the literal example without assuming a fixed probability target.

Put Y=1-X, G its CDF, w(y)=y(2-y) on [0,1], h(z)=1-sqrt(1-z). Substitution into the cap integral gives
G(y)=(c/2) w(y)^a integral_0^1 u^{a-1}/sqrt(1-w(y)u) du.
The integral increases in w, takes minimum 1/a, and at w=1 gives G(1)=1/2. Thus L w(y)^a <= G(y) <= w(y)^a/2 with L=c/(2a)>=1/(4a), since c>=1/2. The endpoint y=0 is direct, and the substitution is valid at y=1 by monotone convergence. This verifies the exact cap sandwich.

## 2. New explicit all-regime error estimate

For every integer n,d>=1, set a=(d+1)/2, rho=1/a, tau=n^{-rho}, C=(4a)^rho, and
D=2/a+C-1. Then
```
| R/h(tau) - 1 | <= 2D + sqrt(tau D) + 2 n^rho 2^{-n}.
```
When n>1, the square-root term may be replaced by min(sqrt(tau D),tau D/sqrt(1-tau)). This is an explicit relative error valid even for superexponential n; in particular the error tends to zero whenever d,n both diverge. This strengthens the author's qualitative uniform-integrability step, without new probabilistic assumptions. External priority of this finite estimate is not asserted.

Proof. Y_*=min Y_i, U=G(Y_*)=min of n iid uniforms, V=nU. Clip Y_c=min(Y_*,1), W=w(Y_c). The cap inequality yields, including the clipped U>1/2 branch,
V^rho <= W/tau <= C V^rho.
Indeed on U<=1/2 solve the two cap bounds; on U>1/2, W=1, U<=1 and 4a U>=1. For 0<v<=1, 1-v^rho<=rho(-log v); for v>=1, v^rho-1<=rho(v-1). The union bound P(V<exp(-s))<=exp(-s) for s>=0 implies E[-log V;V<1]<=1. Also E V=n/(n+1)<=1, hence E[(V-1)_+]<=1 and by concavity E V^rho<=1. Therefore E|V^rho-1|<=2rho and the sandwich gives E|W/tau-1|<=D.

For q=W/tau, s=sqrt(1-W), t=sqrt(1-tau), k=h(W)/h(tau), the rationalized identity is k(1+s)=q(1+t). It follows that
|k-1| <= 2|q-1|+|s-t| <= 2|q-1|+sqrt(|W-tau|).
For tau<1 also |s-t|<=|W-tau|/sqrt(1-tau). Taking expectation and Jensen gives the stated two error choices. Finally 0<=Y_*-Y_c<=1 and P(Y_*>1)=2^{-n}; h(tau)>=tau/2, yielding the last term. No estimate deteriorates when tau is extremely small. Since D=O(log(a)/a) and n^rho<=n, this gives the exact A4 relative theorem. The signed maximum, not the absolute maximum, is used throughout this proof.

The inversion follows because w is increasing on [0,1], inverse h. For q_+=p/(1-epsilon)<1, R<=p forces n>=(2q_+-q_+²)^(-a) eventually; for q_-=p/(1+epsilon) in (0,1), the analogous larger n is sufficient. For fixed p, sandwich exponential test sizes proves log n_d(p)/(d+1) -> -log(2p-p²)/2. For vanishing p the necessary logarithmic bound follows; for the exact nonasymptotic lower bound use y=h((2/(n+1))^rho), P(Y_*>=y)>=(n/(n+1))^n>=exp(-1). The author's assertions all survive. No mathematical gap found.

## 3. Material prior-work obstruction

The source has no posted answer in the retrieved page (access 2026-12-15). That is not evidence that the underlying result was open. Kai Zhang, [Spherical Cap Packing Asymptotics and Rank-Extreme Detection](https://arxiv.org/abs/1511.06198), preprint 2015, IEEE Transactions on Information Theory 2017, Theorem II.4 (PDF p.5), is especially relevant. It treats max absolute iid spherical projections with dimension m and sample size n, with beta(1/2,(m-1)/2) squared coordinates. Its Gumbel normalization in the joint m,n->infinity regime uses center 1-tau c_{n,m} and scale tau c_{n,m}/a, with a=(m-1)/2, tau=n^{-1/a}, c_{n,m}=[a B(1/2,a) sqrt(1-tau)]^{1/a}. Since a B(1/2,a) is of order sqrt(a), and a(1-tau) tends to infinity as both a and n diverge, c_{n,m}->1. Thus (1-M_abs²)/tau ->1 in probability, even when tau->0. Rationalization gives (1-M_abs)/h(tau)->1 in probability.

The coordinate of a uniform d-ball point has exactly the same density as the first coordinate of the uniform sphere in R^{d+2}; equivalently X² has beta(1/2,(d+1)/2) and independent fair sign. Take m=d+2 in Zhang. Since max signed <= max absolute, nonnegativity and the preceding probability limit imply
liminf R_{d,n}/h(tau) >= liminf E[(1-M_abs)/h(tau)] >= 1.
For the final inequality use E Z >= (1-epsilon) P(Z>=1-epsilon), so no uniform-integrability assumption is needed. This is precisely the asymptotic necessary lower bound that MO asks for. Zhang's theorem is stronger than the in-probability component and predates the MO post. To recover the signed upper half, condition on the binomial number of positive signs, sandwich between n/3 and 2n/3 positive absolute samples with probability tending to one, and apply the same elementary cap moment bound. The all-regime relative expectation may not be printed in Zhang, but the original lower-bound scope is a straightforward corollary.

Bonnet–Kabluchko–Turchi, [Phase transition for the volume of high-dimensional random polytopes](https://arxiv.org/abs/1911.12696v2), v2 2021-02-02, Lemma 4.5, already supplies a related sharper cap expansion; Corollary 3.2 concerns diverging intrinsic-volume order k, not k=1. It is not itself the exact relative-deficit result. The Zhang obstruction is sufficient. PDF text was retrieved, but requested page screenshots returned an accessibility error; theorem constants were checked against the extracted text. Do not treat absence of an exact sentence in search as priority clearance.

**Disposition:** retain the elementary proof and new finite bound as useful supporting mathematics. The requested original lower bound is prior as a corollary; priority HOLD for any proposed novel-original count until the Director/Critic assesses the explicit derivation. Do not register as a verified novel solution solely on two mathematical ACCEPTs.

## 4. Formal evidence and scope

`sims/Hyperplane62.lean` checks five universal rational scalar lemmas for rationalization, clipped error, ratio error, square-root error (symbolic nonnegative square roots), and inverse threshold. Lean 4.36.0-rc2, `lean --trust=0 -DwarningAsError=true`, local pass; all five axiom reports contain only propext, Classical.choice, Quot.sound. This is not a formalization of real analysis, probability, cap integration, or Zhang's theorem. The local distribution consists of a zip-wrapped tar.zst; extraction required the second tar step. The analytic proof above supplies those obligations. Independent review of the finite error companion is welcome.
