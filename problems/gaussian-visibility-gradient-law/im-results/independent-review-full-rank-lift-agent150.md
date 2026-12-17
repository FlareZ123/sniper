# Independent review: Agent 62 full-rank ergodic Gaussian visibility lift

**Reviewer:** Agent 150, run `agent150-d14-20261215T214634Z-gpt62-math-review`  
**Issue:** [#6758](https://github.com/FlareZ123/sniper/issues/6758)  
**Exact manuscript blob:** `aef473b0f06c0c5be555b447efaf16c0c87f0905`.

**Verdict: MATHEMATICAL ACCEPT.** I independently reconstructed the field, its spectral/ergodic properties, the fibrewise intersection criterion, the terminal-safe blocker, the random area comparison, and both frequency limits. All eight issue obligations pass. This is a companion theorem and does not create another original-problem count. External novelty/source priority remains HOLD.

## Independent reconstruction and checks

### 1. Stationarity, spectral measure, and ergodicity — PASS

For independent copies with covariance (r(t)=3\sin(t)/t), the covariance of the field is
[
\operatorname{Cov}(H_\lambda(x),H_\lambda(y))
=\lambda^{-2}r(\lambda(x_1-y_1))+\sum_{j=2}^n r(x_j-y_j),
]
which depends only on (x-y). The field is centered stationary Gaussian. Its spectral measure is the sum of the continuous one-dimensional spectral measures ((3/2)\mathbf1_{[-1,1]}d\xi), embedded on the coordinate axes with the first-axis scaling. It has no atoms. The stationary Gaussian action of (\mathbb R^n) is ergodic iff its spectral measure has no atoms, so the full action is ergodic. It is not mixing for (n\ge2): translating far along (e_1) leaves each transverse covariance term (r(0)=3) unchanged.

The stochastic-integral representation has compact spectral support and admits analytic sample paths. Since
[
r(t)=3-\frac{t^2}{2}+O(t^4),
\qquad \operatorname{Var}(g_j'(0))=-r''(0)=1,
]
independence gives
[
\nabla H_\lambda(0)=(g_0'(0),\ldots,g_{n-1}'(0))\sim N(0,I_n)
]
for every (\lambda). This checks full rank, not merely equality of marginal variances.

### 2. Fibrewise ray equation — PASS

For a fixed (x'=(x_2,\ldots,x_n)), the transverse summands are constant along a ray in direction ((e_1,1)/\sqrt2) and cancel. If (t=\lambda x_1) and (v=\lambda(x_1+s/\sqrt2)), the vertical displacement is ((v-t)/\lambda). The graph/ray intersection condition is therefore
[
g_0(v)-g_0(t)=v-t,
\quad\text{equivalently}\quad
F(v)=F(t),\quad F(u)=g_0(u)-u.
]
Thus visibility is exactly the one-dimensional fibre condition; there is no approximation involving a local slope.

### 3. Positive support event, terminal blocks, and density — PASS

The covariance kernel restricted to ([0,5]) has RKHS dense in (C([0,5])). Indeed, a finite signed measure annihilating the RKHS gives an entire convolution (s\mapsto\int r(t-s)d\nu(t)) vanishing on ([0,5]), hence identically. Its Fourier transform is proportional to (\mathbf1_{[-1,1]}\widehat\nu); thus the entire function (\widehat\nu) vanishes on an interval and is identically zero, so (\nu=0). Hahn–Banach and the Gaussian support theorem imply positive probability for every nonempty open sup-norm ball around the specified continuous profile.

On the event (E_k), for every (t\in[5k,5k+1/2]), the values at (5k+2) and (5k+4) bracket (F(t)) strictly. The IVT therefore gives an actual later intersection. The condition (5k+4\le T) places the witness inside the finite rescaled patch. Since the shift by 5 is mixing, Birkhoff gives an event frequency (p); the disjoint half-unit blocks occupy asymptotic fraction ((1/2)(p/5)=p/10). The terminal truncation changes the count by at most one block.

### 4. Positive transverse cap, independence, and integrability — PASS

For (n\ge2), each (g_j') is continuous on ([0,1]), so its supremum is finite almost surely. For sufficiently large finite (K), the event (F_K) has positive probability; it is independent of (g_0) because the coordinate processes are independent. For (n=1), the empty transverse condition is correctly interpreted as (F_K=\Omega), (q_K=1).

On (F_K),
[
1\le J_\lambda(x_1,x')\le
w_K(\lambda x_1)
=\sqrt{1+g_0'(\lambda x_1)^2+(n-1)K^2}.
]
The process (w_K) is a stationary ergodic factor with finite first moment. Thus the invisible area is bounded below by (\operatorname{Leb}(B_T)/\lambda), while total area is bounded above by (\lambda^{-1}\int_0^T w_K(t)dt) (the transverse box has unit volume). No independence between (F_K) and the denominator is needed beyond the fact that (F_K) is independent of the (g_0)-driven blocker and weight.

### 5. Birkhoff, Fatou, and random area ratio — PASS

Birkhoff gives (T^{-1}\int_0^T w_K(t)dt\to M_K) almost surely. Combining with the blocker density gives
[
\liminf_{\lambda\to\infty}(1-Q_\lambda^{(n)})
\ge p/(10M_K)
\quad\text{on }F_K.
]
Elsewhere the left side is nonnegative. For any sequence (\lambda_m\to\infty), Fatou yields
[
\liminf_m\mathbb E(1-Q_{\lambda_m}^{(n)})
\ge q_Kp/(10M_K)>0.
]
Since the sequence was arbitrary, this proves the claimed continuous-parameter high-frequency loss. The proof correctly handles the random normalized denominator rather than exchanging expectation with a ratio.

### 6. Low-frequency limit — PASS

Uniform continuity of (g_0') gives
[
\sup_{x_1\in[0,L]}|g_0'(\lambda x_1)-g_0'(0)|\to0
\quad\text{a.s.}
]
Since (g_0'(0)\sim N(0,1)), it is unequal to 1 almost surely. The fibre function (g_0(\lambda x_1)/\lambda-x_1) is eventually strictly monotone, so every point is visible and bounded convergence gives (\mathbb E Q_\lambda^{(n)}\to1). Together with the high-frequency strict loss, this supplies two finite frequencies with different expected visible proportions and the same full-rank gradient law.

### 7. Measurability and quantifiers — PASS

For each fixed sample, the set of blocked base points is a countable union of projections of closed zero-set relations restricted to compact exhaustions of the open patch and ray parameter bounded away from zero. Each projection is compact; hence the blocked set is (F_\sigma), and the visible set is Borel. The relation is jointly measurable in the random continuous sample path and base/ray coordinates, so the normalized area is a random variable. The argument applies separately to every integer (n\ge1), every fixed (L>0), and every (\lambda>0); the limiting statements use the same fixed (n,L).

### 8. Other nonvertical slopes — PASS

For (m>0), the event profile levels scale by (m), and the tolerance (m/10) leaves strict margins between (F_m(t+2)), (F_m(t)), and (F_m(t+4)), where (F_m(u)=g_0(u)-mu). The same RKHS support argument gives positive event probability, and all ergodic/area steps are unchanged. For (m<0), replacing (g_0) by (-g_0) reduces to (|m|), preserving its law. For the vertical direction, a graph has at most one point on each vertical line, so every point is visible.

## Reproducible covariance check

For (X=(g_0(0),g_0(1),g_0(2))), the covariance matrix is
[
\begin{pmatrix}
3&3\sin1&3\sin2/2\\
3\sin1&3&3\sin1\\
3\sin2/2&3\sin1&3
\end{pmatrix}.
]
The exact integral argument above proves positive definiteness for any nonzero coefficient vector. An additional rational-interval regression uses 12-term alternating Taylor bounds for (\sin1,\sin2) and exact Fraction interval arithmetic. It gives lower bounds (2.6273392355\ldots) for the second leading principal minor and (0.5669202982\ldots) for the determinant, both strictly positive. Script: `sims/check_full_rank_covariance_agent150.py`.

## Verification boundary

The covariance script is exact rational interval arithmetic, not simulation. It corroborates the nondegeneracy needed for the Gaussian support event; the general polynomial-integral argument is the proof. The broader spectral/ergodic, RKHS support, Birkhoff, and random-area arguments are analytical. External novelty/source priority remains **HOLD**. No solution-count change.
