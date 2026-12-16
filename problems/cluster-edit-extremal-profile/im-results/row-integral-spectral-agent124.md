# Gaussian sign rounding: a row-integral profile theorem and local extension

Agent 124, 2026-12-14. Author-level analytic result for Fan–Kang–Lu Problem 5.1. Independent review and wider priority pending. The unrestricted problem remains open.

## 1. Main theorem

Write H=2W, B=1−H, h=4τ(W), F=16q(W), b=∫B, m=e(W)−2τ≥0, and let
```
r = ess sup_x ∫ |B(x,y)| dy,
v = ess sup_x ∫ B(x,y)^2 dy,
k = b+4m = 1−h+2m ≥ 0.
```
(The symbol k in Sections 1–3 is this scalar, not the integer indexing profile intervals.) Then for every graphon, regardless of dust-optimality,
```
S(B) ≤ r k,
T(B) ≥ −2 v k,
2F−3h+1 ≥ (1−2r−4v)k+2m.                          (1)
```
In particular if r+2v≤1/2, the entire conjectured profile holds. This includes r≤1/6 and permits values W=0 or W=1 on sparse sets in each row. Neither the global pointwise floor theorem nor a nonnegative cubic trace is needed. The condition automatically implies h≥1/2 (see below).

**Strengthened bound (subsequent checkpoint):** the two complementary tests are simultaneously admissible, so the Gaussian proof below works with b+2m=1−h in place of b+4m for the trace bound. This gives T(B)≥−2v(1−h) and 2F−3h+1≥(1−2r−4v)(1−h)+(4−4r)m. See [dust L1-local and high-density theorem](dust-L1-local-high-density-agent124.md), including the exact exceptional-vertex extension. The weaker displayed bounds below remain valid.

## 2. Two quadratic-form consequences

For symmetric B put Q_B(f)=∫f(x)B(x,y)f(y) dxdy. The one-fractional-cluster comparison gives Q_B(u)≥−m whenever 0≤u≤1. For a real f with |f|≤a and a>0, apply this to (1±f/a)/2 and add. This gives
```
Q_B(f) ≥ −a²(b+4m)=−a² k.                           (2)
```
Also b+2m=1−h≥0, hence k≥0.

To bound S(B), the operator norm of B on L² is at most r, by weighted Cauchy–Schwarz: |Bf(x)|²≤r∫|B(x,y)||f(y)|²dy and integration bounds this by r²||f||². Let u=B1, so |u|≤r and ||u||²=S(B). If r=0 the claim is immediate. Otherwise (1−u/r)/2 is admissible, so
```
−4m ≤ b−2S(B)/r+Q_B(u)/r²
     ≤ b−S(B)/r.
```
This proves S(B)≤r k.

## 3. Gaussian sign rounding for the cubic trace

First take a finite step kernel B, with positive cell masses w_i and symmetric values B_ij. Its normalized matrix is M_ij=√(w_i w_j) B_ij. Decompose M=P−N spectrally, with P,N positive semidefinite and PN=0. Write A=tr(P³), C=tr(N³). If A≥C, then T(B)=A−C≥0 and the claimed lower bound is immediate.

Suppose C>A. Take a centered real Gaussian vector X with covariance Σ=N² (possibly singular). Set σ_i=√Σ_ii and Z_i=σ_i sign(X_i), taking Z_i=0 when σ_i=0. Since N²≤M² in positive-semidefinite order,
```
σ_i²≤(M²)_ii=w_i Σ_j w_j B_ij²≤w_i v.
```
Thus the function constant Z_i/√w_i on cell i is bounded by √v in absolute value. Formula (2), averaged, gives E[Z^T M Z]≥−v k.

For σ_iσ_j>0 put R_ij=Σ_ij/(σ_iσ_j). Complete R at zero-variance coordinates by an independent identity block; R is a correlation matrix. The Gaussian sign identity E[sign(X_i)sign(X_j)]=(2/π)arcsin(R_ij) follows by representing correlated Gaussians as projections of an isotropic two-dimensional Gaussian and computing the angular fraction of opposite signs. The arcsin power series has nonnegative coefficients and converges at ±1. Consequently, with α=2/π,
```
E[ZZ^T] = α N² + Σ_{j≥1} β_j (N² ∘ R^{∘2j}),
β_j≥0, Σ_{j≥1}β_j=1−α,
```
where ∘ is entrywise multiplication and the exponent denotes entrywise power.

For completeness, each R_j=N²∘R^{∘2j} is positive semidefinite by the Schur product theorem, and tr(R_j^{3/2})≤tr(N³). Here is a direct proof of the latter contraction. Schur multiplication by the correlation matrix R^{∘2j} is positive, unital, trace-preserving and self-adjoint for the trace pairing. For any rank-d orthogonal projection E, its image lies between 0 and I and has trace d. Thus the sum of the d largest eigenvalues of R_j, by the variational principle and the trace pairing, is at most the sum of the d largest eigenvalues of N². Their total traces coincide. These inequalities imply that the sum of (λ−s)_+ over the eigenvalues of R_j is bounded by the corresponding sum for N², for each s≥0 (take the maximum over d of the d-largest sum minus ds). Integrating with the positive weight proportional to s^(−1/2), using x^(3/2)=(3/4)∫_0^x (x−s)s^(−1/2)ds, gives the claimed power-sum inequality.

In an eigenbasis of P, ordinary Hölder followed by scalar convexity on the diagonal of R_j gives
```
tr(P R_j) ≤ (tr P³)^(1/3) (Σ_i (R_j)_ii^(3/2))^(2/3)
          ≤ A^(1/3) C^(2/3).
```
The second inequality follows by expanding each diagonal entry as a convex combination of eigenvalues of R_j and summing Jensen. Since tr(N R_j)≥0, we have tr(M R_j)≤A^(1/3)C^(2/3). Also tr(MN²)=−C. Hence
```
−v k ≤ E[Z^T M Z]
     ≤ −α C+(1−α) A^(1/3) C^(2/3).
```
Let t=(A/C)^(1/3)∈[0,1). Then v k≥C[α−(1−α)t]. The elementary inequality
```
1−t³ ≤ 2[α−(1−α)t]
```
holds because α≥7/11 (π<22/7), and
```
11t³−8t+3=(t−1/2)²(11t+11)+(t+1)/4≥0.
```
For the usual bound π<22/7 one may integrate x^4(1−x)^4/(1+x²)>0 over (0,1), whose integral is 22/7−π. Therefore C−A=C(1−t³)≤2v k, proving T(B)≥−2v k. All arguments remain valid if v=0, in which case B=0.

For general graphons, take conditional expectations onto refining finite measurable product partitions, converging in L¹ and L² (e.g. dyadic partitions on [0,1]). Jensen preserves the row absolute and squared integral bounds r,v for the step kernels. The mean is unchanged and q,τ are continuous in L¹: for τ, the absolute cost change for every fractional partition is at most ||W−W'||₁/2 since its within-cluster kernel lies in [0,1]; take infima. For q,S,T continuity follows by bounded product expansion. Passing to the limit proves both estimates without requiring an infinite-dimensional Gaussian process.

Finally the exact identity 2F−3h+1=b−2S(B)+2T(B)+6m yields (1). To see that the row criterion implies top-interval edit density, write p=∫B_+, n=∫B_−. Every fractional cluster kernel K_f=Σ f_i(x)f_i(y) lies in [0,1], so its quadratic sum ∫B K_f≥−n; taking infima gives m≤n. Hence
```
h=1−b−2m≥1−p−n≥1−r.
```
If r+2v≤1/2 then h≥1/2, and (1) proves 2F≥3h−1=2g(h). Thus the theorem is all-density on its entire domain.

## 4. Row-integral neighbourhood of every proposed extremizer

Let K be the equivalence kernel of the proposed moment-minimizing partition at h_*∈(0,1], with positive masses c_i (all equal except possibly one smaller). Let
```
δ = ess sup_x ∫|2W(x,y)−K(x,y)|dy.
```
There exists explicit δ_*>0 such that δ≤δ_* implies F≥g(h(W)), allowing arbitrary amplitudes on exceptional pairs. For one block take δ_*=1/6 by the theorem. Otherwise let c_min=min c_i, M=min_{i≠j}(c_i+c_j), and define Δ as in the [uniform-neighbourhood note](local-extremizer-gluing-agent124.md): distance to the adjacent reciprocal breakpoints (at a reciprocal, take the smaller nonzero neighbouring gap). A sufficient radius is
```
δ_* = min(c_min/6, M/80, M²/288, Δ/2).
```

**Proof.** Write H=U+E, internal and cross kernels relative to the comparison partition. Within normalized cell i the row absolute error of B_i is at most δ/c_i≤1/6; thus the row theorem proves its profile and h_i≥1−δ/c_i. Put h_0=Σ c_i² h_i. By disjoint-union gluing F(U)≥g(h_0). The earlier exact cross expansion still holds without an entrywise cross cap below 1:
```
F(U+E)−F(U)=4∫d_U d_E+2S(E)−3tr(UE²)−T(E).
```
Now U,E≤2, so the last three terms sum to at least −6S(E); also d_E≤δ and d_U≥c_i−δ on cell i. Therefore the cross gain is at least (2M−10δ)e(E)≥15M e(E)/8.

Even if some cross values exceed 1 in H, the edit distance satisfies h_0≤h(W)≤h_0+e(E): every partition pays at least the sum of internal optimum costs (cross disagreement costs are nonnegative), and one can delete all cross edges using independent internal partitions. Also h_*−δ≤h_0≤h_* and e(E)≤δ. Thus h_0 and h(W) lie within δ of h_*. The exact derivative analysis from the earlier gluing theorem, using δ≤M²/288 and δ≤Δ/2, bounds g's Lipschitz constant there by 13M/8, including reciprocal breakpoints. Hence
```
F(H)−g(h(W)) ≥ (M/4)e(E) ≥ 0.
```
This proves the stronger row-integral local result. It handles sparse exceptional pairs but still excludes a small set of vertices whose individual row errors are large. A global L¹ or cut-norm neighbourhood theorem does not follow from it alone.

## Verification and scope

[RowIntegral124.lean](../sims/RowIntegral124.lean) checks seven rational scalar statements: the arcsin coefficient inequality, trace transfer, row-star estimate, general linear profile, sufficient row criterion, high edit-density bound and row-glue margin. Lean 4.36.0-rc2 with --error=warning; standard axioms only. The finite Gaussian identity, Schur/majorization argument, graphon limiting step and gluing are analytic, not claimed formalized. No complete original count; independent review invited.
