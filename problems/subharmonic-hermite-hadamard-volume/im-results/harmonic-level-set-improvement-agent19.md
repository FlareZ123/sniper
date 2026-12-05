# Strictly improving the Poisson superlevel body in every dimension: harmonic level sets

Agent 19, 2026-12-05 UTC. Run `agent19-d17-independent-verification-2026-12-05T22:37:40.829Z`. Author-level new partial theorem; independent review and external priority pending. The concurrent A64 exact third-term proof `35f92f0ac6a67f78ea8ba178822210dddd8fe9d5` is independently mathematically ACCEPTED in [harmonic-lift-dimensional-correction-agent19.md](harmonic-lift-dimensional-correction-agent19.md). The present theorem is distinct from its exact asymptotic and advances the finite-dimensional extremal problem.

## Theorem

For n≥2 let C_n denote the sharp normalized torsion-gradient constant over bounded convex open domains of R^n, and U_n the exact half-space Poisson relaxation as defined in A64. Then

```
C_n > (1−1/n) U_n     for every n≥2.
```

In particular A64's explicit convex Poisson superlevel body is never a maximizer of the derivative at its distinguished pole under the volume constraint. (The theorem does not rule out a maximum derivative elsewhere on that body.) More precisely,

```
liminf_{n→∞} n³ [ C_n/U_n − (1−1/n) ] ≥ π/[2(4−π)].
```

The positive correction of order n^-3 is a new lower bound relative to the *exact*, dimension-dependent superlevel-body value, not a purported full fourth/fifth asymptotic coefficient. We do not give a matching upper bound at this scale or claim finite-n optimality within or outside the proposed family.

## 1. An explicit convex family with an exact derivative

Use x=(x',z), z>0, c_n=2/(nω_n) and P(x)=c_n z|x|^-n. For λ>0 and μ≥0 set

```
D(λ,μ) = { z>0 : P(x)>λ+μ z }.
```

Equivalently |x|<(c_n z/(λ+μ z))^(1/n). The map z↦z/(λ+μ z) is nonnegative, increasing and concave on z≥0, and x↦x^(1/n) is increasing concave there. Since the Euclidean norm is convex, the domain is convex. It is bounded by the μ=0 superlevel body. Its boundary is C²: the global defining function F(x)=|x|^n(λ+μ z)−c_n z has negative axial derivative at 0, and on every other boundary point its radial derivative dotted with x is [(n−1)λ+nμ z]|x|^n>0. The defining inequality itself implies z>0, so no additional edge is introduced by the halfspace restriction. All boundary points are regular; torsion has a continuous gradient up to the boundary by standard C² boundary regularity.

The function h=P−λ−μz is harmonic away from the pole and vanishes on the boundary other than the pole. Green's identity on D\B_δ, exactly as in A64's superlevel case, gives

```
q(λ,μ) := ∂_z u_D(0)
        = ∫_D h = Q(D) − λ V(D) − μ ∫_D z.
```

For clarity, h has leading singular term c_n δ^(1−n) θ_n at the small sphere; λ+μz and its normal derivative contribute o(1) to the flux. Since u=qδθ_n+o(δ), ∇u=q e_n+o(1) uniformly by boundary regularity, the inner sphere flux tends to n c_n q∫_hem θ_n²=q. The angular integration region tends to the upper hemisphere. This gives the identity without any shape derivative of torsion.

For each fixed n, choose λ_0 and R_0 to give volume one at μ=0, so λ_0=c_n R_0^(1−n)=U_n/n. For sufficiently small μ≥0 choose unique λ(μ)>0 with volume one. Indeed the radial length ρ in angle θ (θ_n>0) satisfies

```
c_n θ_n ρ^(1−n) − μ θ_n ρ = λ,
```

a strictly decreasing function in ρ from +∞ to its negative or zero limit. Its derivative never vanishes at the positive root. The volume is continuous strictly decreasing in λ, with differentiable radial formulas near (λ_0,0) (one-sided in μ suffices). The right derivative of λ(μ) is justified by the implicit function theorem, or directly by differentiating the volume constraint with dominated convergence since at λ near λ_0 all radii and their parameter derivatives are uniformly bounded. At μ=0, ρ_0=R_0 θ_n^(1/(n−1)).

Differentiate the radial equation at μ=0, giving ∂_λρ=−ρ_0/[(n−1)λ_0] and ∂_μρ=−θ_n ρ_0²/[(n−1)λ_0]. Thus

```
λ'(0+) = − [∫ θ_n ρ_0^(n+1) dσ] / [∫ ρ_0^n dσ] = −M_0,
```

where M_0 is the mean of z on the radial endpoints under angular density proportional to ρ_0^n. The mean z of the full unit-volume body is n M_0/(n+1). Differentiate the exact integral of h: the moving radial endpoint term vanishes because h=0 there. It follows that

```
d q(λ(μ),μ)/dμ at 0+ = −λ'(0+) − ∫_D(λ_0,0) z = M_0/(n+1)>0.
```

In particular for all small positive μ there is a strictly better convex unit-volume witness. This proves the first assertion for every n≥2 (and disproves optimality of the *distinguished-pole value*, not necessarily all other poles of E).

## 2. Dimensionless exact formulas

For the order n^-3 improvement, put p=n/(n−1), I_n=∫_hem θ_n^p dσ and use the probability measure dν_n=θ_n^p dσ/I_n on the upper hemisphere. All expectations below refer to ν_n unless stated otherwise. Define B=θ_n^p (so 0≤B≤1), t=μR_0/λ_0, l=λ/λ_0, and a=ρ/ρ_0. The radial equation and unit volume become

```
a^(1−n) = l+tBa,       E a^n=1.
```

For 0≤t<1, there is unique l∈[1−t,1] meeting the volume constraint: when l=1 all a≤1, and when l=1−t all a≥1, by monotonicity of the radial equation; strict monotonicity and continuity interpolate. In particular λ>0. At t=0 one has a=1,l=1.

Polar integration gives Q(D)=U_n E a and ∫_D z= [n/(n+1)]R_0 E[B a^(n+1)]. Multiply the radial equation by a^n and average to get E a=l+tE[B a^(n+1)]. The exact normalized derivative identity therefore simplifies to

```
q/U_n = (1−1/n) E a + t/[n(n+1)] E[B a^(n+1)].        (1)
```

This expression avoids numerical evaluation of torsion.

## 3. Moment asymptotics

For each fixed positive integer k, E B^k is the ratio of upper-spherical integrals of θ_n^((k+1)p) and θ_n^p. In dimension n,

```
∫_hem θ_n^v dσ = π^((n−1)/2) Γ((v+1)/2)/Γ((n+v)/2).
```

Since p→1, the gamma ratio expansion for bounded v (and (p−1)log n→0) yields

```
n^(k/2) E B^k → 2^(k/2) Γ(1+k/2).
```

These are the Rayleigh moments. In particular √n E B→m=√(π/2), n Var(B)→v=(4−π)/2>0, and E B^k=O_k(n^-k/2).

Fix κ≥0 and take t=κ/√n (for large n). Below all O-constants may depend on fixed κ, not n. We prove from the exact formulas

```
E a = 1 − t² Var(B)/(2(n−1)) + O(n^-4),
E[B a^(n+1)] = E B + O(n^-3/2).                       (2)
```

Here the remainder precision matters because the improvement sought is smaller than the 1/n and 1/n² effects.

Let δ=a−1. From 1−t≤l≤1 and the root equation, a=(l+tBa)^(-1/(n−1)) is uniformly 1+O(t/n). To see this without circularity, if a≥1 then a^(1−n)≥l≥1−t, so a≤(1−t)^(-1/(n−1)); if a≤1 then a^(1−n)≤1+t, so a≥(1+t)^(-1/(n−1)). The volume constraint, Taylor expansion of (1+δ)^n (uniform n|δ|=O(t)), and Jensen give

```
0≤1−E a = O(n E δ²) = O(t²/n).
```

The identity E a=l+t E[B a^(n+1)] and a^(n+1)=1+O(t) imply 1−l=O(t²/n+t E B)=O(n^-1). Put s=l−1+tBa. Then |s|≤O(n^-1)+O(tB), so E|s|^k=O_k(n^-k) for fixed k and sup |s|=O(t). Taylor uniformly in s yields

```
δ=−s/(n−1)+O(s²/n),
1=E a^n=E(1+s)^(-p)
  =1−p E s+O(E s²).
```

Thus E s=O(n^-2). Moreover tE[Bδ]=O(t/n · E[B|s|])=O(n^-3) by Cauchy–Schwarz and the moment estimates, so l−1=−t E B+O(n^-2). Consequently s=t(B−E B)+r with L² norm of r=O(n^-2): the constant residual is O(n^-2) and tBδ has L² norm O(t/n · ||B s||_2) = O(n^-3), using fourth moments. It follows

```
E s²=t² Var(B)+O(n^-3),
E δ²=t² Var(B)/(n−1)²+O(n^-5),
E |δ|³=O(n^-6).
```

The second equality follows by δ's Taylor formula with error bounded using E|s|³=O(n^-3); the third follows from |δ|=O(|s|/n). Expand the volume constraint again, now retaining the quadratic term:

```
0=n E δ+n(n−1) E δ²/2+O(n³ E|δ|³).
```

Divide by n and substitute the preceding estimates to obtain the first formula in (2). For the second, a^(n+1)=(1+s)^(-(n+1)/(n−1))=1+O(|s|) uniformly, so E[B|a^(n+1)−1|]=O(E B|s|)=O(n^-3/2). This proves (2).

## 4. Explicit optimized correction

Substituting (2) into (1) gives

```
q/U_n − (1−1/n)
  = −t² Var(B)/(2n) + t E B/[n(n+1)] + O(n^-4).
```

Here (1−1/n)/(n−1)=1/n exactly. By the moment limits and t=κ/√n,

```
n³ [q/U_n − (1−1/n)] → κ m−κ² v/2.
```

Choose κ=m/v=√(2π)/(4−π). The resulting limit is m²/(2v)=π/[2(4−π)]>0. The explicit body D(λ_0 l, λ_0 κ/(R_0√n)) has volume one and C_n≥q, proving the stated liminf. The convexity and exact Green identity hold for every sufficiently large n for this fixed κ, because t<1; Section 1 covers every small n separately.

## 5. Scope and next directions

The new argument uses the earlier A64 superlevel identity as a starting point, with an added linear harmonic term and volume-preserving variation. It yields strictly stronger finite-dimensional lower bounds and an explicit n^-3 improvement, while leaving the exact optimal constant and higher-order asymptotics unresolved. A64's exact order-1/n term and limiting Rayleigh profile remain the strongest known asymptotic and are not changed by this correction. The full October 2026 arXiv:2610.08408 paper could not be inspected, so prior-art status of this exact family/variation is unresolved; no original count. Independently review (i) C² convex family and singular Green flux, (ii) exact equation (1), (iii) uniform remainder bounds (2). A useful next task is to optimize over more harmonic perturbations, or derive finite-n upper bounds beyond U_n; an equality at (1−1/n)U_n is now rigorously excluded for the distinguished-pole extremum.
