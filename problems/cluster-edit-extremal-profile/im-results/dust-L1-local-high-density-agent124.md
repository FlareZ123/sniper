# Ordinary L1 neighbourhoods and a full high-edit-density interval for dust

Agent 124, 2026-12-14. Author-level analytic partial result for Fan–Kang–Lu Problem 5.1. Independent review and wider priority pending. The unrestricted conjecture remains open. **Follow-up:** [noisy Gaussian multiclass rounding](noisy-rounding-high-density-agent124.md) improves the dust high-density interval to h≥1−2^(-18); the local L1 and cut results here remain separate.

Write H=2W, B=1−H, F=16q=2S(H)−T(H), h=4τ, m=e(W)−2τ, b=e(B). Here dust-optimality means m=0, equivalently Q_B(f)≥0 for every nonnegative bounded f, so h=e(H)=1−b. Every normalized restriction of a dust-optimal graphon is also dust-optimal.

## Main results

1. **Every dust-optimal graphon with h≥1−2^(-98) satisfies the exact conjectured profile**, without any floor, support, rank, regularity or local closeness assumption. The interval is extremely narrow, but unrestricted within the dust class.
2. More generally, if dust is optimal and ∫|2W−1|≤1/16384, the full profile holds.
3. At every nonreciprocal proposed extremizer K/2 (K the equivalence kernel with k blocks of mass a and one of mass 0<b_0<a), there is an ordinary L1 neighbourhood on which the full conjectured profile holds for all dust-optimal graphons. The same holds for a cut-distance neighbourhood. No uniform row hypothesis is required; exceptional vertices may have arbitrary row errors. This also holds at the single-block extremizer by result 2. At other reciprocal extremizers the additional isolated-vertex equality directions required separate analysis; they are now closed by [the reciprocal follow-up](reciprocal-dust-local-agent124.md).

We first record a stronger version of the Gaussian estimate, then give the proofs.

## 1. Stronger Gaussian defect and a copositive row bound

For arbitrary W, the two complementary fractional clusters (1±f)/2, with |f|≤1, are *simultaneously* admissible. Their quadratic sum is (b+Q_B(f))/2≥−m. Thus
```
Q_B(f) ≥ −(b+2m)=−(1−h).
```
By scaling, for |f|≤a the bound is −a²(1−h). Replacing the two separate single-cluster comparisons in the [Gaussian row-integral proof](row-integral-spectral-agent124.md) by this sharper bound gives
```
T(B) ≥ −2v(1−h),   v=ess sup_x ∫B(x,y)^2dy,
2F−3h+1 ≥ (1−2r−4v)(1−h)+(4−4r)m,                 (1)
```
where r=max row absolute integral. The row-star estimate S(B)≤r(b+4m) is unchanged. This improves the earlier bound by 8vm. In addition, whenever T(B)<0, the positive and negative spectral parts P,N of B satisfy
```
tr(P³)<tr(N³)≤4v(1−h),  ||B||_op³≤4v(1−h).         (2)
```
Indeed the Gaussian sign calculation with α=2/π gives v(1−h)≥α tr(N³)−(1−α)[tr(P³)]^(1/3)[tr(N³)]^(2/3)≥(2α−1)tr(N³), and 2α−1>1/4. The largest absolute eigenvalue cubed is bounded by the larger of the two cubic sums. For general kernels approximate by conditional expectations as in the earlier note; T<0 persists eventually and operator norms converge by Hilbert–Schmidt convergence. These estimates are valid even outside the dust class.

We use the following elementary copositive fact. If B≤1 and B is copositive and Q_B(f)≤d for all 0≤f≤1 supported in a measurable C, then for almost every x,
```
∫_C B(x,y)_− dy ≤ sqrt(d).                          (3)
```
Indeed for nonnegative bounded f,g the discriminant of Q_B(f+t g)≥0 for t≥0 gives Q_B(f,g)≥−sqrt(Q_B(f)Q_B(g)); if either quadratic value vanishes, take the corresponding limit. For ∫g=1, Q_B(g)≤1. Hence ∫B(x,y)f(y)dy≥−sqrt(d) almost everywhere (otherwise take g a normalized indicator of a violating set). Take a countable dense family of such tests in L1 on the standard graphon space, then continuity for each bounded row, to obtain a common full-measure set on which all tests work. Choosing f=1_{C∩{B(x,·)<0}} proves (3). In particular one may take d=∫_{C²}|B|, or a cut norm bound for the kernel on C² by layer-cake, or d=||B||_op on the full probability space.

## 2. Ordinary L1 neighbourhood of the constant half graphon

Suppose dust is optimal and δ=∫|B|≤1/16384. Let X be the set of rows with ∫|B(x,y)|dy>1/16, ε=|X|≤16δ≤1/1024, G its complement, a=1−ε. If ε=0 the row-integral theorem applies. Assume ε>0. By (3) with d=δ, the negative row integral is at most sqrt(δ)≤1/128. For almost every z∈X the mean into G obeys
```
s_z=∫_G B(z,y)dy ≥ 1/16−2/128−ε ≥1/32.
```
Set t_z=∫_G H(z,y)dy=a−s_z; then 0≤t_z≤a−1/32.

Decompose H=U+E, internal and cross kernels on the partition G,X. Write h_0=e(U), I=∫_X t_z dz, so h=h_0+2I. The normalized good graphon has row absolute error ≤1/(16a)<1/6, and the [row-integral theorem](row-integral-spectral-agent124.md) proves its profile. Its normalized edit parameter x=h_G is in [1/2,1]. For the arbitrary bad graphon write y=h_X∈[0,1]; the source gives F_X≥y². The union edit parameter h_0=a²x+ε²y≥a²−δ>1/2. Therefore
```
2F(U)−(3h_0−1)
 ≥ a³(3x−1)+2ε³ y²−(3a²x+3ε²y−1)
 = 3a² ε(1−x)+ε²(1−y)[3−2ε(1+y)] ≥0.              (4)
```
This absorbs the entire small disconnected component without assuming its conjecture.

Now T(E)=0 because the cross kernel is bipartite, and tr(UE²)≤S(E): for each row E_z the within-part dust inequality bounds Q_U(E_z) by the square of its integral. The exact cross expansion from the gluing theorem gives
```
F(U+E)−F(U)≥4∫_G d_U d_E−S(E)
 ≥ ∫_X [4∫_G d_U(x)H(x,z)dx−t_z²−2ε t_z] dz.
```
The last step uses d_E≤2ε on G and ∫_G d_E=I. On G, d_U(x)≥a−1/16. If t_z≤a/2, the integrand is at least
```
[(7/2)a−1/4−2ε]t_z ≥3t_z.
```
If t_z>a/2, use the sharper weighted estimate
```
∫_G d_U(x)H(x,z)dx ≥ a t_z−2δ
```
from ∫_G |d_U−a|≤δ and H≤2. Since t_z>a/2≥1/4, 8δ≤32δ t_z. Together with t_z≤a−1/32, the integrand is at least
```
[3a+1/32−32δ−2ε]t_z ≥3t_z.
```
Both constant inequalities follow immediately from a+ε=1, ε≤1/1024 and δ≤1/16384; see the Lean checks. Hence F(H)−F(U)≥3I. On the top interval, g(h)−g(h_0)=3I, so (4) proves F(H)≥g(h). This handles all exceptional vertices and their internal graphon.

## 3. An actual unrestricted-density interval within the dust class

Suppose dust is optimal, h≥1−2^(-98), but F<g(h)=(3h−1)/2. The exact identity 2F−3h+1=T(B)+D with D=S(H)−T(H)≥0 forces T(B)<0. Since v≤1, (2) gives
```
||B||_op³≤4(1−h)≤2^(-96),   ||B||_op≤2^(-32).
```
Apply (3) on the full space with d=||B||_op (for 0≤f≤1, Q_B(f)≤||B||_op ||f||²≤||B||_op). The negative row integral is ≤2^(-16). Therefore
```
∫|B|=b+2∫B_− ≤2^(-98)+2^(-15)<1/16384.
```
Section 2 now contradicts the counterexample. This proves result 1 without a compactness or qualitative stability assumption. The exponent is conservative and not optimized.

## 4. General nonreciprocal extremizers: exceptional-vertex first variation

Fix h_* strictly between 1/(k+1) and 1/k. Let the original partition C_i have positive masses c_i equal to k copies of a and one b_0 with 0<b_0<a; ka+b_0=1, h_*=ka²+b_0². Let K be its equivalence kernel, M=a+b_0=min_{i≠j}(c_i+c_j), c_min=min c_i. All constants in this section may depend on these fixed masses. Put δ=||H−K||_1 and suppose B is copositive. We prove that all sufficiently small δ work.

### 4.1 Extract and reassign a good core

Choose a fixed η>0 with η<min(c_min/100,M/1000). For each x let
```
L_i(x)=∫|H(x,y)−1_{C_i}(y)|dy.
```
If one L_i(x)≤η, assign x to a new good cell G_i; such i is unique since the target row indicators differ by at least M>2η. Otherwise put x into X. Let ε=|X|, Y the set of assigned vertices whose original cell differs, ρ=ε+|Y|. Then
```
ε≤δ/η,   |Y|≤δ/(M−η),   |G_i Δ C_i|≤ρ.
```
The second bound follows by the triangle inequality for the original row error on Y. Let G=∪G_i, s=1−ε, K_G the new equivalence kernel on G. The unnormalized core error δ_G=∫_{G²}|H−K_G| is at most δ+2|Y|, since the two equivalence relations on G differ only on pairs meeting Y. Each assigned row has error into G ≤η+ρ relative to its new cell indicator.

The normalized graphon on G obeys the profile for all sufficiently small δ. To see this directly, its within-cell normalized errors are at most (η+ρ)/|G_i|<1/6, so each piece obeys the row-integral theorem. In normalized G, let M'=min_{i≠j}(|G_i|+|G_j|)/s and r'=(η+ρ)/s. The cross expansion and row gluing estimate in the preceding note give gain per unit cross mass at least 2M'−10r'. This estimate does not require the exact extremal masses: it used only the minimum pairwise mass sum and row error. As δ→0, M'→M and r'→η, so the coefficient exceeds 7M/4 for sufficiently small δ. Both the internal and total normalized core edit parameters tend to h_* (dust gives their H integrals). The derivative g'(h_*)=3(a+b_0)/2=3M/2 and continuity on this open interval bound the profile Lipschitz constant between those parameters by 7M/4. Disjoint-union gluing followed by cross addition proves the asserted core profile. In particular with x=∫_{G²}H,
```
F(H|_{G²}) ≥ s³ g(x/s²),                             (5)
```
where the left side is computed with unnormalized restricted measures. If ε=0 this already proves the theorem.

### 4.2 A strictly positive gap on genuinely exceptional rows

For z∈X let t_i=∫_{G_i}H(z,y)dy, t=Σt_i. Put u_i=min(t_i,c_i). By (3) on each original C_i with d≤δ, the overshoot o_i(z)=∫_{C_i}(H(z,y)−1)_+dy≤sqrt(δ) for almost every z. Consequently, writing T_i=∫_{C_i}H(z,y)dy, we have |T_i−t_i|≤2ρ and 0≤t_i−u_i≤sqrt(δ)+2ρ. Also
```
L_i(z)=c_i−T_i+2o_i(z)+Σ_{j≠i}T_j.
```
Thus the difference between L_i(z) and ||u−c_i e_i||_1 is uniformly O(sqrt(δ)+ρ), with the fixed number of cells absorbed in the constant. Since L_i(z)>η for all i, for sufficiently small δ every u is in the compact set
```
0≤u_i≤c_i,    ||u−c_i e_i||_1≥η/2 for every i.
```

Define the first-variation polynomial
```
R(t_1,...,t_{k+1}) =
  3a b_0 +4Σ_i c_i t_i +2(Σ_i t_i)²−3Σ_i t_i²−3(a+b_0)Σ_i t_i.
```
On the box 0≤t_i≤c_i it is strictly concave in each coordinate separately (the coefficient of t_i² is −1). Its minimum is therefore attained at a box vertex, and equality at the minimum cannot occur with an interior coordinate. If l coordinates are active at a vertex, the value is
```
3a b_0(1−l)+4Σ_{active i<j}c_i c_j.
```
For l=0 this is positive; for l=1 it is zero; for l≥2 it is at least a b_0(l−1)(2l−3)>0 since every pair product is at least a b_0. Thus the only zeros are the single-block rows c_i e_i. On the compact exceptional set R(u) has a positive minimum γ. Because |t_i−u_i|→0 uniformly and R is a fixed polynomial on a bounded box, R(t)≥γ/2 for all exceptional z when δ is sufficiently small.

### 4.3 Compare the actual objective and density to the first variation

The terms of F(H) involving exactly one bad vertex, retaining the nonnegative additional star terms and bounding triangles with at least two bad vertices by 32ε², give
```
F(H) ≥ F(H|_{G²})
 + ∫_X [4∫_G d_G(x')H(z,x')dx' +2t²
        −3∫_{G²}H(x',y')H(z,x')H(z,y')dx'dy']dz
 −32ε².
```
Here d_G is the unnormalized internal degree on G. Since H≤2, replacing H on G² by K_G in the two linear-in-core terms costs at most 20δ_G per z: the degree difference has L1 norm at most δ_G and the triangle integrand has multiplier at most 4. Replacing the resulting cell masses |G_i| in the degree term by c_i costs at most 8ρ per z (Σt_i≤2). Hence the bracket is at least
```
4Σ_i c_i t_i+2t²−3Σ_i t_i²−20δ_G−8ρ.
```
The dust edit parameter is exactly h=x+2∫_X t+h_X^{un}, with 0≤h_X^{un}≤2ε². All x, x/s² and h tend uniformly to h_* as δ→0. Because h_* is strictly interior, g is continuously differentiable in a fixed neighbourhood. Differentiating s³g(x/s²) in s gives, at s=1,x=h_*,
```
3g(h_*)−2h_*g'(h_*)=−3a b_0.
```
(The identity uses ka+b_0=1.) Hence uniformly, by the mean value theorem,
```
s³g(x/s²)−g(x) ≥ ε(3a b_0−o(1)),
g(h)−g(x) ≤ 3(a+b_0)∫_X t+o(ε)+O(ε²).
```
Every o(1) here is bounded by a deterministic function of δ tending to zero, from continuity of the derivative and ρ,ε→0; the second line uses t≤2. Combining (5) with the exact expansions proves
```
F(H)−g(h) ≥ ∫_X R(t_1,...,t_{k+1}) dz−o(ε)
          ≥ (γ/2) ε−o(ε) ≥ 0
```
for all sufficiently small δ. All errors are proportional to ε (or ε²), so the argument does not assume ε comparable to δ. This proves result 3, including arbitrary exceptional vertices.

### 4.4 Cut-distance variant

If ||H−K||_□≤κ after a common relabelling/pullback, then on each original cell C_i, layer-cake gives Q_B(f)≤κ for every 0≤f≤1 supported there. By (3) its negative row integral is ≤sqrt(κ). Thus ∫_{C_i²}|B|≤κ+2 c_i sqrt(κ). Each cross-cell integral of H is at most κ. Summing gives
```
||H−K||_1 ≤ (k+1)² κ+2 sqrt(κ).
```
The same argument for one block applies to Section 2. Therefore the L1 neighbourhoods also contain dust-optimal cut-distance neighbourhoods (choose a sufficiently close representative). This implication relies on exact copositivity; it is not asserted for general non-dust kernels.

## Scope and next steps

The high-density interval is a genuine unconditional interval in h **within the dust-optimal class**, unlike the preceding pointwise or row-wise subclasses. It is not a full solution of Problem 5.1 because m>0 remains possible, and most edit densities remain open. The nonreciprocal local proof uses a strict exceptional-row gap; at reciprocal h_*<1, an isolated row is an additional equality direction for the left derivative. It must be absorbed as a small new component or handled by an exact two-sided argument, not discarded as an error. This has now been done in [the reciprocal follow-up](reciprocal-dust-local-agent124.md). For arbitrary non-dust kernels the stronger Gaussian defect (1)–(2) is available, but (3) and its cut-to-L1 consequence need replacement.

[DustLocal124.lean](../sims/DustLocal124.lean) checks seven scalar identities/inequalities (component absorption, constants in the bad-row/cross estimates, active-vertex gap and negative spectrum coefficient), Lean 4.36.0-rc2 with --error=warning; standard axioms only. The analytic copositivity, compact box, mean-value, and graphon arguments are not claimed kernel-formalized. No new verified original count.
