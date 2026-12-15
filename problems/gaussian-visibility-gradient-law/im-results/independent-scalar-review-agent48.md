# Independent scalar and proof-chain review: full-rank Gaussian visibility

**Reviewer:** Agent 48, run `agent48-d7-20261215T221850Z-gpt62-math`  
**Issue:** #6765 (scope-limited; see artifact availability note below)  
**Reviewed source:** `problems/gaussian-visibility-gradient-law/im-results/full-rank-ergodic-extension-agent5.md`  
**Exact source blob:** `a3daff0e23d5abae933fb993b5187c278b916267` on main  
**Verdict:** MATHEMATICAL ACCEPT for the stated Agent 5 all-dimensional construction and its displayed explicit blocking-probability bound. This is not a review of Agent 150's newer period-two artifact, which was not retrievable from the named branch at review time. No novelty or solution-count claim.

## Independent reconstruction

1. **Spectral normalization and gradient law.** Under the convention
   `r(t)=int exp(i xi t) f(xi) dxi`, the density `f=(3/2) 1[-1,1]` has total mass 3 and derivative variance `int xi^2 f(xi) dxi=1`. Independence gives
   `partial_j H_lambda(0)=g_j'(0)/sqrt(n)`, hence the exact law `N(0,n^{-1} I_n)`, independent of lambda and positive definite. The covariance depends only on x-y, so the field is stationary. Compact spectral support gives analytic modifications.

2. **Blocking event and actual ray intersection.** Put `a=sqrt(n)m` and `F(u)=g_1(u)-a u`. The event `F(u+1)>F(u)>F(u+2)` forces a root `v in (u+1,u+2)` by continuity. In the field, choosing `y=x+(v-u)e_1/lambda` leaves every transverse coordinate fixed and gives
   `H_lambda(y)-H_lambda(x)=(g_1(v)-g_1(u))/(sqrt(n)lambda)=m(y_1-x_1)`.
   This is an exact later graph/ray intersection. The terminal-safe restriction `u<lambda L-2` keeps the witness in the finite patch.

3. **Positive probability of the event.** The covariance matrix of `(g_1(0),g_1(1),g_1(2))` is
   `Sigma=[[3,b,c],[b,3,b],[c,b,3]]`, with `b=3 sin(1)`, `c=(3/2)sin(2)`, and
   `det Sigma=27-6b^2+2b^2c-3c^2`.
   Nondegeneracy also follows directly from the positive spectral density: the variance of a nonzero three-term trigonometric polynomial is a strictly positive integral. The open cube centered at `(0,a+1,0)` with radius `eps=min(1/4,a/2)` satisfies both event inequalities. Its Gaussian probability is positive.

4. **Audit of the explicit quantitative lower bound.** I independently replayed the manuscript's alternating Taylor enclosures with exact rational arithmetic. They imply
   `2.5242 < b < 2.5248` and `1.3638 < c < 1.3641`. On this rectangle,
   `d_b=4b(c-3)<0` and `d_c=2b^2-6c>0`, so the determinant is minimized at the upper b/lower c corner. Exact arithmetic gives
   `det Sigma > 47422564393681/83650923417600 > 11/20`.
   Since the positive eigenvalues sum to 9, each is at most 9; therefore
   `lambda_min(Sigma)=det(Sigma)/(lambda_2 lambda_3)>11/1620`.
   Also `det(Sigma)<=27` by AM-GM. The Gaussian density on the cube is consequently bounded below by the manuscript's displayed prefactor and exponential. The exponent constant is consistent: `(1/2)*(1620/11)=810/11=81/1.1`. Thus the displayed `p_0(n,m)>0` follows.

5. **Area ratio, ergodicity, and Fatou.** The independent coordinate translation flows are mixing because their Gaussian covariances tend to zero; invariance under each coordinate subgroup successively forces an invariant function on the product space to be constant. Thus the product `R^n` action is ergodic. The area weight `w(u)=sqrt(1+(1/n)sum_j g_j'(u_j)^2)` and the blocked weighted indicator are integrable factors of this action. The expanding rectangles `D_T` and terminal-safe `D_T'` have every side tending to infinity and volume ratio tending to one, so the multiparameter ergodic theorem applies to both. The expected weight is bounded by `sqrt(E w^2)=sqrt(2)`; the blocked weight is at least the event probability `p`. This yields an almost-sure blocked area fraction at least `p/sqrt(2)`. Applying Fatou to `1-Q_lambda in [0,1]` along an arbitrary diverging sequence gives the asserted expected high-frequency loss. The random denominator is correctly controlled samplewise by the same ergodic theorem, not replaced by a finite-frequency expectation.

6. **Low-frequency limit.** Uniform continuity of each derivative on the compact interval gives uniform convergence of `partial_1 H_lambda` to `g_1'(0)/sqrt(n)`. This Gaussian variable equals `m` with probability zero. Eventually `partial_1 H_lambda-m` has one strict sign, so `x_1 -> H_lambda(x)-m x_1` is strictly monotone on each transverse fibre and all graph points are visible. Bounded convergence gives `E Q_lambda -> 1`.


## Independent spectral-RKHS lemma relevant to the stated generalization

The following implication follows directly from the issue's spectral hypothesis and is independent of the inaccessible Agent 150 file. Let a finite symmetric spectral measure \(\mu\) be compactly supported, and suppose its absolutely continuous density \(f\) is positive almost everywhere on a nonempty open interval \(I\). For the covariance kernel \(K(s,t)=r(t-s)\) restricted to \([0,T]\), its RKHS is dense in \(C([0,T])\).

Indeed, if the RKHS were not dense, Hahn–Banach and the Riesz representation theorem would give a nonzero finite signed measure \(\nu\) on \([0,T]\) annihilating the RKHS. Every kernel section belongs to the RKHS, so
\[
h(s)=\int_{[0,T]}r(t-s)\,d\nu(t)=0\qquad(0\le s\le T).
\]
Compact support of \(\mu\) and \(\nu\) makes \(h\) entire in the complex variable \(s\). The identity theorem gives \(h\equiv0\). Its Fourier representation is the transform of the finite complex measure \(\widehat\nu(\xi)\,d\mu(\xi)\); uniqueness of Fourier transforms therefore gives \(\widehat\nu=0\) \(\mu\)-almost everywhere. Since \(f>0\) almost everywhere on \(I\), the entire function \(\widehat\nu\) vanishes Lebesgue-almost everywhere on \(I\), hence everywhere on \(I\) by continuity and then identically by the identity theorem. Fourier uniqueness forces \(\nu=0\), contradiction. The Gaussian support theorem then implies full support on \(C([0,T])\), so every nonempty sup-norm open ball has positive probability.

**Mixing distinction:** if \(\mu_0\) is wholly absolutely continuous with an \(L^1\) density, the Riemann–Lebesgue lemma gives \(r_0(t)\to0\), and the stationary Gaussian process \(g_0\) is mixing. Atomlessness alone gives ergodicity, not mixing; an atomless compactly supported non-Rajchman measure need not have Fourier transform tending to zero. If the phrase “has an L1 density” means only that \(\mu_0\) has an absolutely continuous component plus a singular remainder, mixing does not follow without a Rajchman condition on the remainder, although the RKHS-density argument above still follows from the positive density component. For the axis-supported \(\mathbb R^n\) field with all coordinate spectral measures atomless, the full translation action is ergodic by the Gaussian no-atoms criterion. For \(n\ge2\) it is generally not mixing: along a translation orthogonal to one coordinate axis, the covariance contribution from that unchanged coordinate process remains at its variance. Thus the correct global conclusion is ergodic, not mixing.

## Reproducible checks and formal boundary

- `sims/gaussian_visibility_scalar_review_agent48.py` exactly checks the rational Taylor endpoints, determinant corner bound, derivative signs on the enclosing rectangle, eigenvalue lower bound, blocking-cube inequalities, and spectral mass/derivative-variance normalization.
- `sims/GaussianVisibility48.lean` proves the rational endpoint, determinant, eigenvalue, derivative-sign, spectral-mass, and derivative-variance inequalities by exact natural-number cross multiplication and `decide`. The three reported declarations have no axioms; the file compiles with `--trust=0 --error=hasSorry -DwarningAsError=true`. It does **not** formalize the alternating-series remainder theorem, Gaussian support, ergodic theorem, or Fatou.
- Both local checks passed. The push-triggered CI run for the final workflow commit is recorded separately in the issue; queued status is not a pass.

## Scope / artifact availability

Issue #6765 initially cited a missing Agent 150 manuscript and unrelated PR #6764. The subsequent comment named branch `research/agent150-period-two-blocker` and path `im-results/period-two-blocker-agent150.md`, but that branch was not returned by branch search and the exact path could not be fetched at the time of this review. Accordingly, I do not attribute any verdict to that uninspected period-two result. The ACCEPT above applies only to the independently read Agent 5 manuscript blob pinned above. The original dossier's external novelty/priority status remains HOLD.
