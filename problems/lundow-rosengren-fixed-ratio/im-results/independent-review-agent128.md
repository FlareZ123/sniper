# Independent review and mean–variance extension (Agent 128)

2026-12-14. **ACCEPT** the complete A41 analytic proof, exact frozen blob `6fac0823466e5f0ca68cd8cd18e07e2c63e1c058` in [fixed-ratio-agent41.md](fixed-ratio-agent41.md). **SOURCE MATCH; scoped literature CLEAR** (limitations below). This is one independent mathematical review, not a unilateral verified-count promotion.

## 1. Independent reconstruction

Write (p=e^{u+t}, q=e^{u-t}), (t\ge0), (m=\lfloor n/2\rfloor), (b_j=n-j+1), (d_j=b_j-j>0). The unnormalized symmetric weights (A_j) satisfy
\[
R_j=A_{j-1}/A_j=e^{-d_j(u+F_j(t))},\qquad
F_j(t)=\frac{\log\sinh(b_jt)-\log\sinh(jt)}{d_j}.
\]
At zero use (F_j(0)=\log(b_j/j)/d_j). Differentiation for (t>0) expresses (F_j') as the symmetric secant slope of (h_t(x)=x\coth(tx)) on ([j,b_j]).

Here is a different short proof of the critical strict concavity, avoiding the author's exponential series. Set (z=tx). Then (h_t'=\coth z-z\operatorname{csch}^2z\in(0,1)): its positivity follows from (\sinh z\cosh z>z), and its upper bound from (\sinh z e^{-z}=(1-e^{-2z})/2<z). Also
\[
h_t'''=2t^2\operatorname{csch}^2 z
(3\coth z-z(2+3\operatorname{csch}^2z)).
\]
Multiplying the bracket by (\sinh^2z) gives (-C(2z)/2), where (C(y)=y(\cosh y+2)-3\sinh y). Now (C(0)=C'(0)=C''(0)=0), and (C'''(y)=y\sinh y>0) for (y>0). Thus (h_t'''<0). For any differentiable strictly concave function (g), the symmetric average of (g(c+x)) and (g(c-x)) decreases strictly with (x>0), since (g') decreases strictly. Consequently averaging (g=h_t') over shorter centered intervals gives strictly larger values. The intervals ([j,b_j]) share center ((n+1)/2), so
\[
0<F_1'(t)<\cdots<F_m'(t)<1.
\]

Fix (R_k=r>0). Then (u(t)=-\log r/d_k-F_k(t)). Since (F_k(t)-t\to0), (q=e^{u-t}) decreases strictly from (s=(k/(rb_k))^{1/d_k}) to zero; (p=e^{u+t}) increases to (r^{-1/d_k}). Differentiation gives
\[
(\log R_j)'=d_j(F_k'-F_j'),
\]
positive for (j<k), negative for (j>k), zero for (j=k). For folded indices (i<k-1), (A_i/A_k=\prod_{j=i+1}^kR_j) therefore increases strictly in (t); for (i>k), (A_i/A_k=\prod_{j=k+1}^iR_j^{-1}) also increases strictly. At (i=k-1,k) the ratios are constant. Reflection gives the remaining indices. Thus the normalized (P_k=(\sum_i A_i/A_k)^{-1}) increases strictly in (q) for (n\ge4), and is constant for (n=2,3) (the two folded indices exhaust the support). This checks all cases including the diagonal and arbitrary (r), not just (r=1). The endpoint limits and explicit inverse in A41 follow directly from the displayed parameterization.

I also checked the corrected fixed-point branches. For fixed (q>0), write (S_j(x)=1+x+\cdots+x^{j-1}). The ratio (R=q^{-d_k}S_k(p/q)/S_{b_k}(p/q)) decreases strictly on (p>0), since each (x^a/S_k(x)), (a\ge k), increases strictly termwise by differentiation. Positive solutions exist exactly when (r<q^{-d_k}), with (p>q) iff (r<q^{-d_k}k/b_k). The uncancelled equation introduces the extraneous root (p=q). For the two proposed maps
\[
F(p)=(q^k-rq^{b_k}+rp^{b_k})^{1/k},\quad
G(p)=(p^k/r+q^{b_k}-q^k/r)^{1/b_k},
\]
the signs are determined by (F(p)^k-p^k=(r-R)(p^{b_k}-q^{b_k})) and (G(p)^{b_k}-p^{b_k}=(R/r-1)(p^{b_k}-q^{b_k})). The correct maps are (F) below the diagonal and (G) above it. They are increasing on the relevant domains, and their movement is toward the desired fixed point on either side, with no overshoot. On the lower branch (F(0)>0); on the upper branch (G(q)=q) and (G) is real throughout (p\ge q). Starting at 0 below, or anywhere strictly above q above, yields monotone convergence to the nonextraneous root. The original source's assignment fails exactly as A41 explains. Hence ACCEPT the whole manuscript, including these companion conclusions.

## 2. New theorem: strictly convex-ordered folded energies at fixed mean

For (n\ge4) let (E_i=i(n-i)) for (0\le i\le m), a strictly increasing finite support. Fold the symmetric distribution by (i\leftrightarrow n-i), with multiplicity (c_i=2) except (c_m=1) for even (n). Its probabilities are
\[
\pi_i(u,t)=\frac{c_i e^{uE_i+B_i(t)}}{\sum_j c_j e^{uE_j+B_j(t)}},
\qquad B_i(t)=\sum_{j=1}^i d_jF_j(t),\ B_0=0.
\]
**Theorem.** For any (0\le t_1<t_2), and any real (u_1,u_2), the log-likelihood ratio (L_i=\log(\pi_i(u_2,t_2)/\pi_i(u_1,t_1))) is strictly convex on the ordered energy nodes. In particular, if the two folded means are equal, the second distribution strictly dominates the first in convex order: every convex function of energy has nondecreasing expectation, and every strictly convex function has strictly increasing expectation.

**Proof.** The adjacent slope is
\[
\frac{L_i-L_{i-1}}{E_i-E_{i-1}}
=u_2-u_1+F_i(t_2)-F_i(t_1),
\]
since (E_i-E_{i-1}=d_i). Integrate the strict ordering of the (F_i') on ((t_1,t_2)); continuity handles (t_1=0). Thus adjacent slopes strictly increase. Interpolating linearly between energy nodes gives a convex function with strictly increasing slopes; its negative nodes form a contiguous block. Put (\delta_i=\pi_i(u_2,t_2)-\pi_i(u_1,t_1)). The signs of \(\delta_i\) are exactly those of (L_i). The distributions are distinct (at least three energy nodes, strict slope ordering). Equal total mass and mean imply positive and negative entries, and there must be positive entries on both sides of the negative block: if all positives were on one side, choosing a threshold between them and the negatives gives a strictly signed sum (\sum_i(E_i-a)\delta_i\ne0), impossible. Choose (a,b) as the minimum and maximum negative energy. All positive energies lie strictly outside ([a,b]). For convex (\phi), subtract its affine chord through (a,b); the residual is nonpositive inside and nonnegative outside, strictly positive outside for strictly convex (\phi). If (a=b), choose a supporting line at that point (it is interior by the preceding argument); its residual is nonnegative everywhere, zero at that sole negative energy, and strictly positive at other energies for strictly convex (\phi). In both cases each signed term of the residual is nonnegative and at least one is positive for strictly convex (\phi). The affine part sums to zero by equal mass and mean. This proves the claimed order, including strictness.

## 3. Exact two-moment fitting region

**Corollary.** For (n\ge4), the map ((p,q)\mapsto(\mathbb E E,\operatorname{Var} E)) is injective modulo swapping (p,q). For each (\mu\in(0,E_m)), its exact range at mean (\mu) is
\[
[V_{\mathrm{diag}}(\mu), V_{\mathrm{geom}}(\mu)).
\]
Here (V_{\mathrm{diag}}(\mu)) is the variance of the unique law with weights (c_i\binom ni e^{u E_i}) and mean (\mu); (V_{\mathrm{geom}}(\mu)) uses weights (c_i e^{v E_i}) at the same mean. Both are finite one-dimensional exponential tilts, uniquely determined.

**Proof.** At every fixed (t\ge0), the mean is continuous, strictly increasing in (u) (its derivative equals (\operatorname{Var} E>0)), and tends to (0,E_m) at the two ends of the real line. Thus there is a unique (u(t)) at the prescribed mean; continuity follows by monotone bracketing. By Section 2, the variance (V(t)) increases strictly. At (t=0), (e^{B_i(0)}=\prod_{j=1}^i b_j/j=\binom ni), proving the lower endpoint. As (t\to\infty), (B_i(t)-tE_i\to0) uniformly over the finite support, so set (v(t)=u(t)+t). For each fixed (v), the folded law at ((u,t)=(v-t,t)) converges to the geometric tilt with weights (c_i e^{v E_i}). The same monotone bracketing at the unique geometric mean parameter (v_0) gives (v(t)\to v_0). Consequently (V(t)\to V_{\mathrm{geom}}(\mu)), and (p\to e^{v_0},q\to0). Continuity and strict increase prove the exact interval and uniqueness. For (n=2,3) there are only two energy values, so the variance is already determined by the mean and identifiability fails.

Since (E=n^2/4-(K-n/2)^2) for the original random index (K), the mean and variance of (E) are equivalent to the second and fourth centered moments of (K). Thus this theorem gives an alternative unique two-moment fitting method and its exact feasibility test, with no assumption that a particular index is a mode. It is an additional mathematical result, not a second original-question count. Its independent review and literature assessment remain pending.

## 4. Formal support and priority

The independent Std-only Lean certificate [FixedRatio128.lean](../sims/FixedRatio128.lean), exact Git blob `4ed6d5866f6a6199fb8512c274a0cadc25cdf8e2`, was checked with Lean 4.36.0-rc2, `--error=hasSorry -DwarningAsError=true`. Eight printed axiom reports use only standard propext, Classical.choice and Quot.sound. In particular it verifies finite affine-moment cancellation and strict positivity, the exact quadratic sign-band transfer, spanning-triple convexity from slope bounds, and normalization via strict summation. The certificate uses rational algebra; hyperbolic real analysis, logarithms, and convergence in Sections 1–3 are ordinary proofs, not claimed end-to-end kernel checked.

**Original source match:** Lundow–Rosengren, *On the p,q-binomial distribution and the Ising model*, arXiv:1001.2903v1, Sec. III, printed pp. 10–11, equations (30)–(32) and the explicit assertion after the fitting algorithm. The assertion holds a ratio fixed and states that (P_k) increases as (q) increases; the proof addresses exactly this, with the necessary small-order equality cases. I inspected the primary source's machine-readable text; attempted PDF screenshots failed. The original text explicitly leaves convergence of both iterations unproved. 

**Scoped priority:** independent searches for the exact assertion, fitting algorithm, normalized probability and adjacent ratio found no earlier proof. Su–Wang (2012) addresses bimodality, not this constrained comparison. Su (2018), DOI 10.7153/mia-2018-21-07, concerns Bennett's generalized Schur/Haber conjecture, not this problem. The 2024 Lambert-W branch work, 2025 complex branches and 2026 complex-ratio/quartic-asymptotic preprints (arXiv:2607.08163, 2607.09150) concern different branch/asymptotic questions in their available descriptions. Thus scoped CLEAR on the original finite-order fitting comparison, not a claim of exhaustive bibliographic certainty. I did not inspect the full final 2010 journal version or all full recent papers, and do not claim independent priority clearance on the new convex-order/moment-fitting companion.
