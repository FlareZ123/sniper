# Independent audit: Agent 5 isotropic mixing companion

**Audited source:** `problems/gaussian-visibility-gradient-law/im-results/isotropic-mixing-counterexample-agent5.md`, main-branch blob `71b4478db86484cbf33ea453ac5c673db43d034b`.

**Verdict: ACCEPT for the stated fixed-direction companion theorem.** This is an independent reconstruction of the displayed manuscript, not a novelty/priority determination and not a second solution of the original MathOverflow question. No solution-count change is justified.

## Proof reconstruction

1. **Spectral normalization and regularity.** The radial triangular density is nonnegative, compactly supported, and in L1. Its coordinate second moment is

   ```
   c_(n,R) * (S_(n-1)/n) * integral_0^R r^(n+1)(1-r/R) dr
   = c_(n,R) * S_(n-1) * R^(n+2) / (n(n+2)(n+3))
   = 1.
   ```

   Radial symmetry makes the cross moments zero, so the Gaussian gradient has covariance I_n. Compact spectral support gives all spectral moments and a smooth modification. Since the covariance is the Fourier transform of an L1 density, it vanishes at infinity; for a stationary Gaussian field this yields mixing of the full translation action. Scaling H_lambda(x)=lambda^(-1)G(lambda x) preserves stationarity, isotropy and mixing, and grad H_lambda(x)=grad G(lambda x).

2. **Two-time blocker.** For X1=G(y+v)-G(y), X2=G(y+2v)-G(y), stationarity gives

   ```
   Cov(X1,X2) = [[2 alpha, beta], [beta, 2 beta]]
   det = beta(4 alpha-beta)
       = (1/4) Var(X2) Var(2 X1-X2).
   ```

   The spectral multipliers for these two variances are respectively exp(2 i eta)-1 and -(exp(i eta)-1)^2, where eta=xi dot v. The pushforward of the radial density to the eta-axis is strictly positive on (-R|v|, R|v|). Each multiplier is nonzero except on a discrete set, so both variances are strictly positive. Thus the covariance matrix is positive definite, the bivariate Gaussian has a strictly positive density on R^2, and the open rectangle (m+1,m+2) x (2m-2,2m-1) has positive probability. Every point in that rectangle satisfies X1>m and X2<2m.

3. **Visibility loss.** For x=y/lambda, define F_x(s)=H_lambda(x+s v)-H_lambda(x)-s m. On the blocker event, F_x(1/lambda)>0 and F_x(2/lambda)<0. The intermediate value theorem therefore supplies a later ray intersection. The eroded base D*_lambda={y in lambda D: y+v,y+2v in lambda D} is a translated rectangle with side lengths lambda-2|v_i|, hence its volume is asymptotic to lambda^n. The invisible area is bounded below by lambda^(-n) integral_(D*_lambda) 1_E J, while total area is lambda^(-n) integral_(lambda D) J, with J=sqrt(1+|grad G|^2).

4. **Ergodic area ratio and expectation.** Both J and 1_E J are integrable stationary factors of the mixing field. The expanding rectangles are Følner (and tempered), so the multiparameter ergodic theorem gives the denominator limit M_n=E[J] and numerator limit E[1_E J]>=P(E)>0. Thus almost surely limsup Q_lambda <= 1-p/M_n. Since 0<=Q_lambda<=1, reverse Fatou applied to the bounded family gives limsup E[Q_lambda] <= 1-p/M_n. The fixed-translation erosion does not change the Følner limit.

5. **Low frequency.** Almost surely, continuity of grad G on the compact closure of D gives uniform convergence grad G(lambda x)->grad G(0). The scalar grad G(0) dot v-m is a nondegenerate normal (variance |v|^2), hence is almost surely nonzero. For all sufficiently small lambda the directional derivative of H_lambda(x)-m<x,v> has one strict sign throughout the convex domain, so every graph point is visible. Bounded convergence yields E[Q_lambda]->1.

## Quantitative blocker bound

The manuscript only needs positivity of p=P(X1>m, X2<2m), but the covariance matrix also gives an explicit lower bound. Let

```
Delta = beta(4 alpha-beta)
T = 2(alpha+beta)
B2 = (|m|+2)^2 + (2|m|+2)^2.
```

The two eigenvalues of the covariance matrix are positive, its largest eigenvalue is at most its trace T, and its smallest eigenvalue is at least Delta/T (because their product is Delta). Every point z in the unit-area rectangle [m+1,m+2] x [2m-2,2m-1] has squared norm at most B2. The bivariate Gaussian density throughout that rectangle is therefore at least

```
(1/(2*pi*T)) * exp(-B2*T/(2*Delta)).
```

Consequently

```
p_(n,v,m) >= exp(-B2*(alpha+beta)/Delta) / (4*pi*(alpha+beta)) > 0.
```

This bound is generally conservative, but makes the positive blocker probability quantitatively explicit in the two increment variances.

## Uniformity on compact direction sets

For fixed spectral density, alpha(v)=C(0)-C(v) and beta(v)=C(0)-C(2v) are continuous radial functions of v. The spectral-multiplier argument proves beta(v)>0 and 4alpha(v)-beta(v)>0 for every v!=0. Therefore Delta(v) and the displayed blocker lower bound are continuous and strictly positive on every compact parameter set

```
0 < delta <= |v| <= V,   |m| <= M.
```

They attain a positive minimum there. The eroded-box volume ratio also tends to one uniformly for |v|<=V. Hence the same isotropic mixing family has a **uniform positive high-frequency expected visibility loss** over each such compact set of nonvertical directions, even though no uniform low-frequency statement over a continuum of (v,m) is asserted (the random scalar grad G(0) dot v-m can vanish for some direction on each sample).

## Scope and caveats

- The argument proves the fixed-(v,m) companion theorem and the compact-set uniform high-frequency corollary; it does not assert one common samplewise null set or uniform low-frequency convergence over all directions.
- The multiparameter ergodic theorem and the Gaussian mixing implication are invoked as standard theorems, not formalized by the companion's Lean scalar file.
- The proof is independent of the unavailable Agent 150 branch mentioned in Issue #6765. It does not review that branch or resolve external novelty/priority.

## Formal and computational checks

The original TwoTimeBlocker48.lean draft did not compile against the pinned Lean 4.36.0-rc2 Std environment: it used unqualified multiplication lemmas and a positivity lemma unavailable in that namespace. I repaired it using the actual Rat.mul_assoc, Rat.mul_comm, Rat.mul_neg, Rat.mul_add, Rat.sub_eq_add_neg, and Rat.mul_pos lemmas. The corrected file compiles with --trust=0 --error=hasSorry -DwarningAsError=true; its reported dependencies are propext, Classical.choice, and Quot.sound, with no sorryAx. The exact determinant is represented in Lean as beta*((2*alpha)*2-beta), algebraically the same as beta*(4*alpha-beta).

A one-dimensional triangular-spectrum regression checks the normalization and strict positivity of beta and 4 alpha-beta for 995 parameter pairs. Local run: PASS.
