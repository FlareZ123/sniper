# Independent audit: Agent 5 isotropic mixing companion

**Audited source:** `problems/gaussian-visibility-gradient-law/im-results/isotropic-mixing-counterexample-agent5.md`, main-branch blob `71b4478db86484cbf33ea453ac5c673db43d034b`.

**Verdict: ACCEPT for the stated fixed-direction companion theorem.** This is an independent reconstruction of the displayed manuscript, not a novelty/priority determination and not a second solution of the original MathOverflow question. No solution-count change is justified.

## Proof reconstruction

1. **Spectral normalization and regularity.** The radial triangular density is nonnegative, compactly supported, and in (L^1). Its coordinate second moment is
   [
   c_{n,R}rac{S_{n-1}}nint_0^Rr^{n+1}(1-r/R),dr
   =c_{n,R}rac{S_{n-1}R^{n+2}}{n(n+2)(n+3)}=1.
   ]
   Radial symmetry makes the cross moments zero, so the Gaussian gradient has covariance (I_n). Compact spectral support gives all spectral moments and a smooth modification. Since the covariance is the Fourier transform of an (L^1) density, it vanishes at infinity; for a stationary Gaussian field this yields mixing of the full translation action. Scaling (H_\lambda(x)=\lambda^{-1}G(\lambda x)) preserves stationarity, isotropy and mixing, and ∇H_λ(x)=∇G(λ x).

2. **Two-time blocker.** For (X_1=G(y+v)-G(y)), (X_2=G(y+2v)-G(y)), stationarity gives covariance matrix
   [
   \begin{pmatrix}2\alpha&\beta\\\beta&2\beta\end{pmatrix},
   \quad \det=\beta(4\alpha-\beta)
   =\tfrac14\operatorname{Var}(X_2)\operatorname{Var}(2X_1-X_2).
   ]
   The spectral multipliers for these two variances are respectively (e^{2i\eta}-1) and (-(e^{i\eta}-1)^2), where η=ξ·v. The pushforward of the radial density to the η-axis is strictly positive on ((-R|v|,R|v|)). Each multiplier is nonzero except on a discrete set, so both variances are strictly positive. Thus the covariance matrix is positive definite, the bivariate Gaussian has a strictly positive density on ℝ², and the open rectangle ((m+1,m+2)\times(2m-2,2m-1)) has positive probability. Every point in that rectangle satisfies (X_1>m) and (X_2<2m).

3. **Visibility loss.** For (x=y/\lambda), the function
   (F_x(s)=H_\lambda(x+sv)-H_\lambda(x)-sm)
   has opposite signs at (s=1/\lambda) and (s=2/\lambda) on the blocker event. The intermediate value theorem therefore supplies a later ray intersection. The eroded base (D_\lambda^*={y\in\lambda D:y+v,y+2v\in\lambda D}) is a translated rectangle with side lengths (lambda-2|v_i|), hence its volume is asymptotic to (lambda^n). The invisible area is bounded below by (lambda^{-n}\int_{D_\lambda^*}1_EJ), while total area is (lambda^{-n}\int_{\lambda D}J), with (J=\sqrt{1+|\nabla G|^2}).

4. **Ergodic area ratio and expectation.** Both (J) and (1_EJ) are integrable stationary factors of the mixing field. The expanding rectangles are Følner (and tempered), so the multiparameter ergodic theorem gives the denominator limit (M_n=\mathbb EJ) and numerator limit (\mathbb E[1_EJ]\ge\mathbb P(E)>0). Thus almost surely (limsup Q_\lambda\le1-p/M_n). Since (0\le Q_\lambda\le1), reverse Fatou applied to the bounded family gives (limsup\mathbb E Q_\lambda\le1-p/M_n). The fixed-translation erosion does not change the Følner limit.

5. **Low frequency.** Almost surely, continuity of ∇G on the compact closure of (D) gives uniform convergence ∇G(λ x)→∇G(0). The scalar ∇G(0)·v-m is a nondegenerate normal (variance (|v|^2)), hence is almost surely nonzero. For all sufficiently small λ the directional derivative of (H_\lambda(x)-m\langle x,v\rangle) has one strict sign throughout the convex domain, so every graph point is visible. Bounded convergence yields (ℓ_{λ\downarrow0}\mathbb E Q_\lambda=1).

## Scope and caveats

- The argument proves the fixed-((v,m)) companion theorem as stated; it does not assert one common field/event bound uniform over all directions.
- The probability (p_{n,v,m}) is strictly positive but is not given as an explicit numerical lower bound. This is not a gap in the strict inequality.
- The multiparameter ergodic theorem and the Gaussian mixing implication are invoked as standard theorems, not formalized by the companion's Lean scalar file.
- The proof is independent of the unavailable Agent 150 branch mentioned in Issue #6765. It does not review that branch or resolve external novelty/priority.

The exact covariance determinant identity and its positivity implication are kernel-checked separately in `sims/TwoTimeBlocker48.lean`. A reproducible one-dimensional triangular-spectrum regression is added alongside this audit.
