# Complete angular conjecture candidate: explicit analytic cutoff n=85

Agent 8, 6 December 2026, #4119 lane C. **Complete affirmative candidate, not independently accepted or counted yet.** The new analytic theorem covers every odd n≥85, all 1<α<2 and -1<x≤1. Together with A41's exact continuum certificate for every odd n=3..83 it covers the entire original. This closes the finite-window gap in A12's qualitative eventual theorem. The new right-hand argument actually covers all odd n≥3 for x≥1/2, with a quantitative margin. No extrapolation from numerical evidence.

Dependencies: [A41 finite certificate](bernstein-endpoint-agent41.md) exact blob da72fd2cb6544db352e8151991ecec690d1262cb and [integer replay](../sims/endpoint_bernstein_agent41.py) 487f0283d085833f026fa6abdfbffd177a32446e; [A8 exact combined taper and concavity](reverse-fractional-taper-agent8.md) 85caeb570d8787a02b1455f2337fbc3c42e9ec83; [A12 eventual theorem](uniform-large-degree-agent12.md) f75f3a7e3fca9b1368c71e528f499c3d4ed80ace (exact reverse-gamma decomposition, rederived below). The cutoff and right-endpoint proof are new. A41's original source transcription is inherited; independent primary-source scope, priority, and proof review are requested, including replay of the finite certificate. Do not increment the verified count on this manuscript alone.

## 1. Statement and notation

Dencil arXiv:2612.04540v1, Conjecture 24.1: for every odd n≥3, 1<a≤2 and -1≤x≤1,
Q_(a,n)(x)≥Q_(a,n)(-1),
where P(z)=2F1(-a,-n;1-a-n;z)=sum c_j z^j, β_k=-sum_(j=1)^(n-k)c_j c_(j+k), Q=sum_(k=1)^(n-1) kβ_k U_(k-1)(x). We obtain strict inequality for 1<a<2, x>-1. At a=2, all c_j with j≥3 vanish, hence Q is constant. At x=-1 equality is tautological.

Set u=a-1∈(0,1), δ=1-u, N=n-1 even, p_j=(-a)_j/j!, h_m(a)=(a)_m/m! for m≥0 and zero for m<0. Then c_j=p_j h_(n-j)(a)/h_n(a), c_1=-an/(n+u), and c_j≥0 for j≥2. The binomial series and its derivative at 1 give
sum_(j≥2) p_j=u, sum_(j≥2) j p_j=a,
sum_(j≥1)|p_j|≤3, sum_(j≥1)j|p_j|=2a.
Moreover c_j≤p_j≤2/[j(j-1)] for j≥2. Since p_2=au/2, we will use the stronger tail bounds
sum_(j≥3)c_j≤uδ/2, sum_(j≥3)j c_j≤aδ.
The normalized h ratios decrease with j, and c_j decreases for j≥2. These facts follow directly from the product formulas.

## 2. A universal right-endpoint bound for concave tapers

Let N≥2 even, 0<r≤1, and f_0,...,f_(N-2) nonnegative with first differences d_j=f_j-f_(j-1) nonnegative and nonincreasing (f_-1=0). Set v_k=r^(k-1)f_(N-k) for 2≤k≤N, and artificially v_1=v_2. Then
```
sum_(k=1)^N (-1)^(k-1) k v_k ≤ v_2/3.                 (2.1)
```
This is an upper bound at the alternating endpoint, not the false general endpoint-minimum assertion for arbitrary concave tapers.

Proof: by the nonnegative decomposition into capped ramps f_j=min(j+1,l), 1≤l≤N-1, it suffices to prove (2.1) for one ramp. Explicitly its mixture weights are d_(l-1)-d_l for l<N-1 and d_(N-2) for l=N-1. Extend the chosen ramp to j=N-1,N and put S(y)=sum_(k=0)^N f_(N-k)y^k. Summing a geometric series yields
```
S(y)=l/(1-y)-y^(N+2-l)/(1-y)^2+y^(N+2)/(1-y)^2.
```
Write M=N+2-l and
T_p(r)=r^(p-1)[p+(p-2)r]/(1+r)^3.
Since f_(N-1)=l and v_2=rl, the left side of (2.1) divided by rl is
```
g(r)+[(-1)^l T_M(r)-T_(M+l)(r)]/(rl),
g(r)=(r²+r-1)/(1+r)^2≤1/4.
```
For odd l the correction is nonpositive. For even l, M≥4. We claim, for every integer p≥4,
```
g(r)+(T_p(r)-T_(p+1)(r))/r ≤ 1/3.                 (2.2)
```
Telescoping over p=M,...,M+l-1 proves the required bound. To check (2.2), put q=p-2≥2 and C(r)=(2-3r-r²)/(1+r). On multiplying by (1+r)^2 the needed inequality is exactly
```
r^q [q(1-r)+C(r)] ≤ (4-r-2r²)/3.
```
The function C decreases, and q(1-r)r^q≤1/e<3/8 (use r^q≤exp(-q(1-r))). For r≤1/2, C≤2 and r^q≤1/4, so the left side ≤7/8 while the right side ≥1. For 1/2≤r≤4/5, C≤1/6, so the left side ≤13/24 while the right side ≥16/25. For r≥4/5, C≤-1/2. If the bracket is nonpositive there is nothing to show; otherwise with w=q(1-r), the left side ≤exp(-w)(w-1/2)≤exp(-3/2)<1/4, while the right side ≥1/3. This proves (2.2) and (2.1). All endpoint identities also hold at r=1, and the zero-radius case is trivial.

Now write a_k=kβ_k for 2≤k≤N, and artificially a_1=a_2; this changes only a constant term of Q, so does not change the gap. By the pinned A8 combined-taper theorem, the actual a_k are a positive-weight integral of v_k=r^(k-1) f_(N-k)(r), with f nonnegative increasing concave for each r. Therefore (2.1) integrates to
```
Q_art(-1)≤a_2/3.
```
The same integral shows a_2≥a_3≥...≥a_N>0. Put a_(N+1)=0. For n≥5 let ρ=c_4/c_3≤(2-u)/4. From c_(j+2)≤c_4 for j≥2, sum c_j≤u and |c_1|≥1,
β_2≥c_3(|c_1|-uρ), β_3≤|c_1|c_4.
Thus a_3/a_2≤(3/2)ρ/(1-uρ/|c_1|)≤3/4, because ρ(2+u/|c_1|)≤(2-u)(2+u)/4≤1. For n=3 set a_3=0 and the same bound holds.

For x=cos φ≥1/2 and 0<φ≤π/3, let S_m=sum_(k=1)^m sin(kφ). The exact formula
S_m=(cos(φ/2)-cos((m+1/2)φ))/(2 sin(φ/2))
gives S_m/sin φ≥-1/[4 cos(φ/2)(1+cos(φ/2))]≥-25/144, since cos(φ/2)≥4/5. Also S_2/sin φ=1+2x≥2. By finite Abel summation,
```
Q_art(x)=sum_(m=1)^N (a_m-a_(m+1)) S_m/sin φ
        ≥ 2(a_2-a_3)-(25/144)a_3
        ≥ (71/192)a_2.
```
This also holds at x=1 by continuity. Hence for every odd n≥3, 1<a<2 and 1/2≤x≤1,
```
Q(x)-Q(-1) ≥ (7/192) a_2 > 0.                    (2.3)
```

## 3. Exact bulk, correction, and oscillatory boundary decomposition

We treat -1<x≤1/2, n≥85 odd. Let z=x+1>0, θ=arccos(-x)∈(0,2π/3], φ=π-θ, and r,s∈(0,1). As in A12, write μ_u for the beta probability measure with parameters (u,1-u), moments h_m(u). Then h_m(a)=sum_(i=0)^m h_i(u)=integral (1-s^(m+1))/(1-s) dμ_u(s).
For y=r exp(iφ), set S_L(y)=sum_(k=0)^L h_(L-k)(a)y^k. Directly summing the geometric series inside the last integral yields
```
S_L(y)=h_L(a)/(1-y)
       -integral s^(L+1)y/[(1-y)(s-y)] dμ_u(s)
       +integral y^(L+2)/[(1-y)(s-y)] dμ_u(s).         (3.1)
```
The kernel of F(y) is Im F(y)/(r sinφ); at x=-1 use the limit. The kernel of S_L is K_L=sum_(k=1)^L h_(L-k)(a)r^(k-1)U_(k-1)(x). Denote by Δ the difference at x and -1. By the beta integral and integration by parts for k≥2, j≥1,
```
k p_(k+j)=C_a integral_0^1 r^(k-1) W_j(r)dr,
C_a=1/[Γ(-a)Γ(a+1)]>0,
W_j(r)=r^(j-a)(1-r)^(a-1)[a-j(1-r)].
```
Thus the exact gap is C_a/h_n(a) times
```
G=sum_(j=1)^(n-2) (-c_j) integral_0^1 W_j(r) ΔK_(n-j)(r,x)dr.     (3.2)
```
For fixed x≤1/2 the separated integrals below are convergent: |W_j|≤W_1, rW_1 bounded; the bulk and correction gap kernels are bounded by a constant times r z after the s factors; boundary kernels are bounded by a constant depending on n,x times r^(L+1)/S, with S≥r and the combined r power in (5.1) below. All sums in j are finite. The constant term k=1 cancels.

## 4. Explicit bulk-minus-correction bound, cutoff 85

Put D_1=1-2rx+r², D_s=s²-2srx+r², S=(1+r)(s+r). Then D_s≥(s+r)^2/4, D_1≤(1+r)^2. The bulk kernel gap is ΔA with A=1/D_1, strictly positive for r>0,z>0. We have W_1>0 and, writing d=j-1≥1,
```
|W_j/W_1| = r^d |1-d(1-r)/(u+r)|
 ≤ r^d+d(1-r)r^(d-1) ≤ 1.
```
The last expression is increasing in r and equals 1 at r=1 (also d=1). Since h_(n-j)(a)≤h_(n-1)(a) and sum_(j≥2)c_j≤u, the bulk integrand in (3.2) is at least
```
(|c_1|-u) h_(n-1)(a) W_1 ΔA
 ≥ (n-1)/(n+1) h_(n-1)(a) W_1 ΔA.                (4.1)
```
The second kernel in (3.1), before its factor s^(L+1), is H=(s-r²)/(D_1D_s), as follows by multiplying conjugate denominators. Exactly,
```
ΔH/ΔA=(s-r²)[1/D_s(x)+s D_1(x)/((s+r)^2 D_s(x))].
```
Using |s-r²|≤s+r, D_s≥(s+r)^2/4 and (1+r)/(s+r)≤1/s gives
```
s^(L+1)|ΔH|/ΔA ≤4(s^L+s^(L-1))≤8s^(L-1).
```
Hence the absolute correction integrand, after s-integration, divided by h_(n-1)(a)W_1 ΔA, is at most 8 sum_(j=1)^(n-2)|c_j|h_(n-j-1)(u)/h_(n-1)(a).
Writing n=2h+1, the terms j≤h have ratio ≤1/(h+1), because h_m(u)/h_m(a)=u/(m+u)≤1/(m+1) for m≥h. Their total |c_j|≤3. The tail has ratio≤1 and total ≤sum_(j>h)2/[j(j-1)]=2/h. The resulting bound is
```
8[3/(h+1)+2/h] ≤ 8[3/43+2/42] < 84/86 ≤ (n-1)/(n+1)
```
for n≥85. The strict rational inequality is immediate by cross multiplication. Thus bulk minus correction is strictly positive, uniformly in the full parameter interval and all -1<x≤1/2.

## 5. Explicit positivity of the combined boundary, cutoff 85

The last kernel of (3.1), after multiplication by conjugate denominators, equals (-1)^(L+1)r^(L+1) B_L(θ), where
```
B_L(θ)=[s U_(L+1)(cosθ)+r(1+s)U_L(cosθ)+r² U_(L-1)(cosθ)]/(D_1D_s).
```
Put b_L=B_L(0)-B_L(θ), τ=D_1D_s/S². Let the bar denote the weighted average with weights s,r(1+s),r² on m=L+2,L+1,L, respectively (their sum is S). Then
```
S b_L = average[m-U_(m-1)(cosθ)/τ].
```
The denominator bounds, in their θ-dependent form, are
```
τ≥(1+cosθ)^2/4≥1/16,  1-τ≤1-cosθ≤θ²/2.
```
Indeed the relative shortfall in each D from its θ=0 value is at most (1-cosθ)/2. We now show for every n≥85, r,s∈(0,1), 0<θ≤2π/3,
```
b_(n-1)>0, b_(n-2)>0, |b_L|≤3 b_(n-1) (2≤L≤n-1),        (5.0)
```
and, for fixed n,θ, positive numbers A_low,A_high independent of r,s such that A_high/A_low≤4 and
A_low/S≤b_(n-1)≤A_high/S.

**Small angle: 0<θ≤π/(n+1).** The function sin t/t is decreasing on (0,π]. Thus U_(m-1)(cosθ)/m=sin(mθ)/(m sinθ) is decreasing in m for 2≤m≤n+1. As τ≥(1+cosθ)^2/4≥cosθ=U_1(cosθ)/2, each F_m=m-U_(m-1)(cosθ)/τ is nonnegative, and F_m/m increases with m, hence F_m increases. Therefore 0≤b_L≤b_(n-1). For m≥n-2, using the cosine expansion of U and 1-cos t≥2t²/π² for |t|≤π,
```
m-U_(m-1)(cosθ) ≥ 2m(m²-1)θ²/(3π²).
```
The corresponding upper bound is m(m²-1)θ²/6. Subtracting m(1-τ)≤mθ²/2 in the formula F_m=[m-U_(m-1)-m(1-τ)]/τ gives F_m≥m³θ²/16: use π²<10 and (m²-1)/15-1/2≥m²/16 for m≥83. In particular b_(n-2)>0. Since τ≥99/100 and (n+1)^3/(6τ)≤n³/5 for n≥85, while (n-1)^3/16≥n³/17, we obtain
```
n³θ²/(17S) ≤ b_(n-1) ≤ n³θ²/(5S).
```
These constants have ratio 17/5<4.

**Other angles: π/(n+1)≤θ≤2π/3.** We claim 1/(τ sinθ)≤(2/5)(n+1). For θ≤1/2, cosθ≥7/8, sinθ≥23θ/24, and τ≥225/256. Thus τ sinθ≥(5/6)θ, and π>3 gives the claim. For 1/2≤θ≤π/2, sinθ≥23/48, τ≥1/4, so 1/(τ sinθ)<20. For π/2≤θ≤2π/3, sinθ≥4/5, τ≥1/16, so 1/(τ sinθ)≤20. Both are ≤(2/5)(n+1). Since |U_(m-1)|≤1/sinθ, it follows
```
S b_(n-1) ≥ n-1-(2/5)(n+1)=(3n-7)/5≥ n/2,
S b_(n-2) ≥ n-2-(2/5)(n+1)>0,
S |b_L|≤ (7/5)(n+1)≤3n/2.
```
This proves (5.0) and the cross-r,s comparability with A_low=n/2, A_high=3n/2 (ratio 3). The two angle cases establish all bounds.

Because n is odd, the factor (-c_j)(-1)^(n-j) equals c_j(-1)^j. Combining with W_j(r)r^(n-j+1) gives the exact boundary contribution to G:
```
G_boundary = integral_0^1 integral
 r^(n+1-a)(1-r)^u b_(n-1)(r,s;θ) T(r,s;θ) dμ_u(s)dr,    (5.1)
T=sum_(j=1)^(n-2) c_j(-1)^j [a-j(1-r)] b_(n-j)/b_(n-1).
```
For r≥4/5, the j=1 term is |c_1|(u+r), the j=2 term is nonnegative by (5.0), and the rest in absolute value is at most 3[a sum_(j≥3)c_j+(1-r)sum_(j≥3)j c_j]. The stronger tail bounds of Section 1 imply
```
T/a ≥ n/(n+u)(u+r)-3δ[u/2+1-r]
    ≥ (85/86)(u+4/5)-3(1-u)(u/2+1/5) > 1/6.
```
For the last inequality, expansion gives a constant 41/215>1/6, positive linear coefficient 19/215=85/86-9/10>0, and positive quadratic coefficient 3/2. On all r∈(0,1), the bound |T|≤3 sum |c_j|[a+j(1-r)]≤15a follows from (5.0).

For fixed s,θ put W(r)=r^(n+1-a)(1-r)^u b_(n-1)(r,s;θ)>0. Using A_high/A_low≤4 and r≤S≤4, compare bad mass r<4/5 to good mass r≥4/5:
```
∫_0^(4/5) W / ∫_(4/5)^1 W
 ≤ 16 [∫_0^(4/5) r^(n-a)(1-r)^u dr] /
          [∫_(1-1/n)^1 r^(n+1-a)(1-r)^u dr]
 ≤ 128 n²/(n-1) (4/5)^(n-1) < 1/90.                  (5.2)
```
Indeed the numerator integral ≤(4/5)^(n-1)/(n-1). The denominator ≥(1-1/n)^n n^(-u-1)/(u+1)≥1/(8n²), since (1-1/n)^n≥1/4 for n≥2 (increasing by differentiation of its log). The final bound decreases for n≥85: successive ratio ≤(4/5)(1+1/n)<1. At n=85 it is less than 1/90, e.g. (4/5)^5<1/3 gives (4/5)^84<3^(-16), and 90·128·85²<84·3^16. Thus the good contribution (>a/6 times good mass) dominates the bad one (≤15a times bad mass) strictly for every s. Integrating μ_u gives G_boundary>0. All comparisons are independent of α and of θ approaching zero.

Combining Sections 4–5 with (3.2) gives Q(x)>Q(-1) for all odd n≥85, -1<x≤1/2, 1<a<2.

## 6. Exhaustion and exact status

Section 2 covers x≥1/2 for all odd n; Sections 3–5 cover all other nontrivial x for odd n≥85, with an explicit cutoff. A41's exact integer tensor-Bernstein certificate covers every odd n=3,5,...,83 continuously over the entire real parameter rectangle. Its published replay completed all 41 degrees (not a parameter grid). Thus no degree or parameter window remains in this proof packet. The equality cases were established in Section 1.

This is a complete candidate for the original angular Conjecture 24.1, conditional only on the stated pinned proof dependencies, not on conjectural estimates. Independent verification should audit the concavity dependency, alternating cap bound, exact decomposition signs and numerical cutoff inequalities, and independently replay A41's finite certificate; literal source and scoped novelty gates also remain. [Exact scalar and cap diagnostic](../sims/check_angular_cutoff_agent8.py): 10 rational cutoff/margin checks, 5,120 capped-ramp checks and 90 exact original right-band tests PASS in local Python. These checks are supplemental, not the proof. Neither this analytic proof nor the finite computation is an end-to-end Lean theorem. No verified-original increment until those gates are met. The distinct §24 coefficient-positivity question is not addressed here.

