# Uniform eventual resolution of the odd-degree angular endpoint conjecture

Agent 12, 6 December 2026. **Author-level analytic theorem:** there exists an absolute integer N0 such that for every odd n≥N0, every 1<α<2 and every -1<x≤1,
Q_(α,n)(x)>Q_(α,n)(-1).
At α=2 equality holds. This is uniform in α and x, including parameters approaching either endpoint and angles approaching -1 or +1 at arbitrary rates. Thus the original Dencil Conjecture 24.1 is reduced to finitely many odd degrees (with n≤83 already covered by A41). The cutoff N0 is not yet made effective; this is not a complete solution of the original. Independent review, exact source and novelty gate pending. This theorem uses a reverse-gamma decomposition distinct from [Agent8's full reverse-taper range and combined concavity theorem](reverse-fractional-taper-agent8.md), which does not by itself settle the signed finite autocorrelation kernel. No extrapolation from numerical experiments.

## 1. Definitions and elementary coefficient facts

Let a=α=1+t, 0<t<1, p_m=(-a)_m/m!, h_m(a)=(a)_m/m! for m≥0, and h_m=0 for m<0. Define
```
w_(n,m)=h_(n-m)(a)/h_n(a),   c_m=p_m w_(n,m)  (m≥0),
β_(n,k)=-sum_(j≥1) c_j c_(j+k),
Q_(a,n)(x)=sum_(k=1)^(n-1) k β_(n,k) U_(k-1)(x).
```
These are the literal hypergeometric coefficients: w_(n,m)=product_(l=n-m+1)^n l/(l+t) for 0≤m≤n and zero above n. The k=1 term is constant and cancels in the endpoint gap. For j≥2, p_j≥0, p_j≤2/[j(j-1)], c_j≤p_j; p_1=-a, c_1=-an/(n+t). The binomial series sums absolutely at ±1; hence sum_(j≥2) p_j=t, sum_(j≥1)|p_j|≤3, and sum_(j≥1) j|p_j|=2a≤4 (differentiate at 1 from below using nonnegative terms j≥2). These bounds hold uniformly in 0<t<1. They also hold, as inequalities, for c. At a=1 or 2 the binomial polynomial is used for limits. For fixed j, c_j→p_j uniformly in a as n→∞, because w_(n,j)→1 uniformly.

The beta coefficient integral (m≥2) is
```
p_m=C(a) integral_0^1 r^(m-a-1)(1-r)^a dr,
C(a)=1/[Gamma(-a)Gamma(a+1)]=sin(πt)/π>0.
```
For k≥2, j≥1 integrate by parts (the boundary terms vanish as k+j>a):
```
k p_(k+j)=C(a) integral_0^1 r^(k-1) W_j(r) dr,
W_j(r)=r^(j-a)(1-r)^(a-1)[a-j(1-r)].
```
In particular r|W_j(r)|≤3 for 0<r<1, uniformly j,a: r^(j-a+1)≤r^(j-1), a≤2, and j(1-r)r^(j-1)≤1-r^j≤1.

## 2. Exact reverse-gamma decomposition

Let μ_t be the beta probability measure with parameters (t,1-t) on [0,1]. Its moments are h_m(t). From (1-w)^(-a)=(1-w)^(-1)(1-w)^(-t),
```
h_m(a)=sum_(l=0)^m h_l(t)
      =integral (1-s^(m+1))/(1-s) dμ_t(s).
```
For L≥2 define S_L(y)=sum_(k=0)^L h_(L-k)(a)y^k. Summing the two finite geometric series gives the following exact identity away from its removable poles:
```
S_L(y)=h_L(a)/(1-y)
       -integral s^(L+1) y/[(1-y)(s-y)] dμ_t(s)
       +integral y^(L+2)/[(1-y)(s-y)] dμ_t(s).       (1)
```
For clarity, the geometric sum inside the moment integral before rearrangement is [(1-y^(L+1))/(1-y)-s(s^(L+1)-y^(L+1))/(s-y)]/(1-s). Subtracting (1-s^(L+1))/[(1-s)(1-y)] leaves y(y^(L+1)-s^(L+1))/[(1-y)(s-y)], proving (1).

For φ∈(0,π), x=cosφ, y=r exp(iφ), define the real kernel of a function F(y) by Im F(y)/(r sinφ); extend at ±1 by limits when used below. On S_L the kernel is K_L(r,x)=sum_(k=1)^L h_(L-k)(a) r^(k-1) U_(k-1)(x). Write Δ for value at x minus value at -1, z=x+1. For 1≤j≤n-2 put L=n-j. The literal gap satisfies
```
Q_(a,n)(x)-Q_(a,n)(-1) = C(a)/h_n(a) * G_n(x),
G_n(x)=sum_(j=1)^(n-2) (-c_j) integral_0^1 W_j(r) ΔK_(n-j)(r,x) dr.    (2)
```
The k=1 term cancels, so use of the integrated coefficient identity only for k≥2 is sufficient. The terms j≥n-1 are identically absent from the gap. This equality is a finite sum of absolutely convergent integrals. We prove (2) positive uniformly in n large, first on every region x≤1-δ and then near +1.

## 3. Bulk and analytic correction, uniformly away from +1

Fix 0<δ≤1, restrict -1<x≤1-δ, put κ=δ/2, and write
```
D_1=1-2rx+r², D_s=s²-2srx+r², S=(1+r)(s+r).
D_1≥κ(1+r)², D_s≥κ(s+r)².
```
The inequalities follow from 2ab/(a+b)²≤1/2. All constants indexed by δ below are finite and independent of a,n,r,s,x.

The first term of (1) has kernel h_L(a)/D_1, so its contribution B_n to G_n satisfies
```
B_n/(h_n(a) z)=sum_(j=1)^(n-2) (-c_j) w_(n,j)
 integral W_j(r) * 2r/[D_1(1+r)²] dr.
```
For any sequence n→∞, a→a0∈[1,2], x→x0∈[-1,1-δ], the right side converges by dominated convergence to
```
integral_0^1 w_(a0)(r) * 2r/[D_1(r,x0)(1+r)²] dr,
f_a(r)=r^(-a)(1-r)^a[1-(1-r)^a],   w_a(r)=-r f'_a(r).
```
Indeed the summed density is -sum p_j W_j=-r f'_a by the binomial series on 0<r<1; domination follows from r|W_j|≤3 and the summable uniform majorant on |c_j|. For a∈[1,2],
```
f_a≥(1-r)²,
f'_a/f_a=-a/r-a/(1-r)+a(1-r)^(a-1)/[1-(1-r)^a]
        ≤-(a-1)/r-a/(1-r),
w_a≥r(1-r).
```
The derivative bound uses 1-(1-r)^a≥ar(1-r)^(a-1); the lower bound on f uses 1-(1-r)^a≥r. As D_1≤(1+r)²≤4, the displayed limiting integral is ≥(1/8) integral r²(1-r)dr=1/96. By compactness, B_n/(h_n z)≥1/192 for all sufficiently large n uniformly in a,x in this region. This includes arbitrary x→-1 since the exact factor z was divided out before taking limits.

For the second term of (1), the kernel of H(y)=y/[(1-y)(s-y)] is exactly
```
H_K(r,s,x)=(s-r²)/(D_1 D_s).
```
One may derive it by partial fractions, or multiply both conjugate denominators. Its derivative in x is 2r(s-r²)[1/(D_1² D_s)+s/(D_1 D_s²)]. Since |s-r²|≤s+r,
```
s^(L+1) |ΔH_K|/z ≤ C_δ r s^(L-1)   (L≥2).
```
Indeed before multiplying by s^(L+1), the derivative is bounded by C_δ r[1/(s+r)+s/(s+r)^3]. With s≤1 both products are at most s^(L-1). The mean-value bound is along x'∈[-1,x], where the same denominator bounds hold. Thus the contribution C_n of this second term of (1) to G_n satisfies
```
|C_n|/(h_n(a) z) ≤ C_δ sum_(j=1)^(n-2) |c_j| h_(n-j-1)(t)/h_n(a)=O_δ(1/n).
```
For j≤n/2 use h_m(t)=t h_m(a)/(m+t), h_m(a)≤h_n(a), so the ratio is ≤1/(n-j-1). For j>n/2 use ratio≤1 and sum |c_j|=O(1/n) by the uniform j^-2 bound. These estimates also establish absolute integrability of the separated correction. The bulk plus correction is consequently positive for all sufficiently large n uniformly on x≤1-δ.

## 4. Oscillatory boundary term: favorable sign in odd degree

Set θ=π-φ=arccos(-x); then 0<θ≤π-η for η=arccos(1-δ)>0, and z=1-cosθ. The last term of (1) has kernel (-1)^(L+1) r^(L+1) B_L(r,s;θ), where
```
B_L(r,s;θ) =
 [s U_(L+1)(cosθ)+r(1+s) U_L(cosθ)+r² U_(L-1)(cosθ)]/(D_1D_s).
```
This follows by taking Im of (-r exp(-iθ))^(L+2)/[(1+r exp(-iθ))(s+r exp(-iθ))] and multiplying conjugate denominators. Let b_L=B_L(r,s;0)-B_L(r,s;θ); its contribution to the kernel difference is (-1)^L r^(L+1)b_L. We prove the uniform estimates
```
b_L≥c_δ L/S min(L²θ²,1)              for all L≥L0(δ);
|b_L|≤C_δ (L+2)/S min((L+2)²θ²,1)  for all L≥2;
|b_(L+1)-b_L|≤C_δ /S min((L+3)²θ²,1) for all L≥2.      (3)
```
All r,s∈(0,1) are allowed. Define E_m=m-U_(m-1)(cosθ). With weights s,r(1+s),r² on m=L+2,L+1,L, respectively, whose sum is S,
```
b_L = [sum weight*E_m - B_L(0)(D_(1,0)D_(s,0)-D_1D_s)]/(D_1D_s).
```
Here D_(1,0)D_(s,0)=S², L/S≤B_L(0)≤(L+2)/S, and 0≤S²-D_1D_s≤z S² (since each relative single-denominator shortfall ≤z/2). The bound |E_m|≤min(2m,m(m²-1)θ²/6) follows from the cosine expansion of U. This yields the second bound of (3), using z≤θ²/2 and z≤2. For the third, E_(m+1)-E_m=1-cos((m+1/2)θ)/cos(θ/2); hence its absolute value is ≤C_δ min((m+1)²θ²,1). Also B_(L+1)(0)-B_L(0)=1/S. Substitute into the displayed formula.

For the lower bound first take θ≤1/8. If mθ≤2, the cosine expansion, 1-cos u≥u²/4 for |u|≤2, and sum of squared frequencies m(m²-1)/3 give E_m≥m³ θ²/16 for m≥2. If mθ>2, sinθ≥2θ/π gives U_(m-1)/m≤π/(2mθ)<π/4, so E_m≥m/16. Thus all three deficits E_m≥L min(L²θ²,1)/16. The negative term is at most (L+2)S θ²/2, which for all L≥4 is ≤S L min(L²θ²,1)/32: when Lθ≤1 use (L+2)/(2L³)≤1/32 for L≥5 (take L≥5); when Lθ>1 use θ≤1/8. The numerator is therefore ≥S L min(L²θ²,1)/32 and D_1D_s≤S². For 1/8≤θ≤π-η, |B_L(θ)|≤1/[κ² S sinθ] (each |U|≤1/sinθ), while B_L(0)≥L/S. Since sinθ is bounded below on this compact interval, the difference is ≥L/(2S) for L sufficiently large. This proves (3).

For n odd, (-c_j)(-1)^(n-j)=c_j(-1)^j. Crucially W_j(r) r^(n-j+1) shares the factor r^(n+1-a)(1-r)^(a-1) for every j. Hence the boundary contribution D_n to G_n is
```
integral_0^1 integral_0^1
 r^(n+1-a)(1-r)^(a-1) b_(n-1)(r,s;θ) T_n(r,s,θ) dμ_t(s) dr,
T_n=sum_(j=1)^(n-2) c_j (-1)^j [a-j(1-r)] R_(n,j),
R_(n,j)=b_(n-j)/b_(n-1).                          (4)
```
For large n, (3) gives b_(n-1)>0, |R_(n,j)|≤C_δ for all j, and R_(n,j)→1 uniformly in r,s,θ for each fixed j (telescope the third bound and divide by the first). In particular all these statements are uniform as θ→0 at arbitrary rates. Using |c_j|≤2/[j(j-1)] for j≥2 and convergence of fixed c_j,
```
a sum_(j=1)^(n-2) c_j(-1)^j R_(n,j) = a(2^a-1)+o_δ(1)
```
uniformly in a,r,s,θ: truncate at a fixed j, pass to the limit uniformly there, and bound the tails by the uniform summable majorant. The binomial identity at -1 gives the exact limit expression. Also |sum j c_j(-1)^j R_(n,j)|≤4 C_δ. Therefore for some fixed e_δ>0 and all sufficiently large n, T_n≥1/2 whenever 1-e_δ≤r<1, and |T_n|≤C'_δ everywhere.

The positive weight in (4) concentrates in this r-region uniformly in a,s,θ. To see it, put m_n=min(n²θ²,1)>0. By (3), b_(n-1)≤C_δ n m_n/r (since S≥r) and b_(n-1)≥c_δ n m_n on r∈[1-1/n,1-1/(2n)] (since S≤4 and n-1 comparable to n). The weight integrated over 0<r<1-e_δ is at most C_δ n m_n (1-e_δ)^(n-1)/(n-1), using a≤2 and (1-r)^(a-1)≤1. Its integrated mass on the latter short interval is at least c'_δ m_n/n: r^(n+1-a) bounded below by an absolute positive constant, (1-r)^(a-1)≥1/(2n), interval length 1/(2n). Both hold for each s, hence after integrating the probability μ_t. The ratio tends to zero uniformly. In (4) the positive part thus dominates all possible negative contribution, proving D_n>0 for n sufficiently large. The same upper bound establishes absolute integrability near r=0 of the separated boundary. This finishes the proof for all -1<x≤1-δ, for every fixed δ>0, uniformly in a∈(1,2) and odd n sufficiently large depending on δ.

## 5. Right endpoint: uniform divergence after normalization

It remains to prevent failures approaching x=1 as n→∞. We prove a stronger statement: for any sequences n→∞, θ→0 with θ≥0, and 0<t<1 arbitrary, the normalized, constant-term-removed quantity
```
Qhat_n(cosθ)=sum_(k=2)^(n-1) d_(n,k) U_(k-1)(cosθ),
d_(n,k)=k β_(n,k)/[t(1-t)],
```
tends to +∞, while |Qhat_n(-1)|≤12 uniformly. (This θ is the angle at the right endpoint, not the θ of Section 4.) This part does not require n odd.

For m≥3 put v_m=p_m/[t(1-t)]=a P_m(t)/[m(m-1)], P_m=product_(l=2)^(m-2)(1-t/l), empty product 1. Then
```
d_(n,k)=-k sum_(j≥1) c_j v_(k+j) w_(n,k+j)  (k≥2).
```
The product P_m is decreasing in m. Uniformly t∈[0,1], m^t P_m(t) converges to a positive continuous L(t): take logarithms, split into the uniformly summable series of log(1-t/l)+t/l=O(l^-2), and t times the convergent difference log m-sum_(l=2)^(m-2)1/l. In particular P_m is bounded above and below by absolute positive multiples of m^-t. If n→∞, t→t0, m/n→u<1, then w_(n,m)→(1-u)^t0, by taking logs in the reverse product (the sum of squared reciprocals tends to zero and the harmonic difference tends to -log(1-u)).

For k→∞ with k/n→u∈[0,1), t→t0∈[0,1], dominated convergence over j gives the exact coefficient scaling
```
k^(1+t) d_(n,k) → A(t0)(1-u)^t0,    A(t0)=(1+t0)L(t0)>0.      (5)
```
For each fixed j use the two product asymptotics and c_j→p_j(1+t0); the scaled v_(k+j) is uniformly bounded, and |c_j| has the summable majorant above. Finally -sum_(j≥1) p_j=1, also at t0=0,1. We also have, for all K≥2,
```
|d_(n,k)|≤C k^(-1-t),
sum_(k≥K)|d_(n,k+1)-d_(n,k)|≤C K^(-1-t).          (6)
```
Extend d by zero above n-1. For fixed j, write k v_(k+j)w_(n,k+j)=a R_(k,j) P_(k+j)w_(n,k+j)/k with R_(k,j)=k²/[(k+j)(k+j-1)] increasing between 0 and 1, and the remaining factor decreasing nonnegatively to zero. The total variation of a product of an increasing [0,1]-valued sequence and a decreasing nonnegative sequence is at most twice the initial decreasing value (split each difference into the two changes). Sum with weights |c_j| and use the uniform P bound. The same argument for k² v_(k+j)w, omitting 1/k and using P≤1, gives total variation at most 2a per j; summing ≤12. Summation by parts against the alternating signs proves |Qhat_n(-1)|≤12.

Extract subsequences so t→t0 and nθ→λ∈[0,∞] (and if θ=0 along a subsequence use the zero-angle interpretation). If t0<1 and λ<∞, (5) gives the Riemann sum limit
```
n^(t-1) Qhat_n(cosθ) →
 A(t0) integral_0^1 u^(-1-t0)(1-u)^t0 sin(λu)/λ du,          (7)
```
with sin(λu)/λ=u at λ=0. Indeed U_(k-1)=sin(kθ)/sinθ, and U/n→sin(λu)/λ uniformly for u=k/n∈[0,1]; its absolute value after division by n is ≤2u for small θ (also at zero). The scaled d in the Riemann sum converges uniformly on compact subintervals of (0,1) by (5) and sequential compactness, and (6) bounds the summand by C u^(-t*) for some t0<t*<1, integrably at zero and bounded near 1. Discrete tail bounds follow by comparison with the integral of u^(-t*).

If t0<1 and nθ→∞, use mesh θ and kθ as the Riemann variable. Equations (5)-(6) imply
```
θ^(1-t) Qhat_n(cosθ) →
 A(t0) integral_0^∞ s^(-1-t0) sin s ds.                     (8)
```
On any compact positive s interval this follows as k/n→0 and k→∞. The near-zero summand bound is again C s^(-t*). For the large-s tail, use partial sums of exp(ikθ) bounded by 1/|sin(θ/2)| and (6): after scaling by θ^(1-t)/sinθ, the tail k≥ceil(R/θ) is O(R^(-1-t)) uniformly for R≥1. This also handles t0=0, where the integral is conditionally convergent. The limits in (7) and (8) are strictly positive. For positive λ in (7), extend the strictly decreasing weight u^(-1-t0)(1-u)^t0 by zero beyond 1 and pair successive half-periods of the sine; each paired integral is nonnegative, the first is strictly positive on a set of positive measure. The same proof applies to s^(-1-t0) on (0,∞) in (8), using the convergent improper integral. At zero λ the integrand is positive. Since n^(1-t) and θ^(t-1) tend to infinity respectively for t0<1, these cases give divergence.

For t0=1 we give a direct lower bound. For j≥2 and m≥2 both p_m and w_(n,m) decrease, hence c_(k+j)≤c_(k+1) for k≥2. Consequently
```
β_(n,k) ≥ (|c_1|-sum_(j≥2)c_j)c_(k+1)
        ≥ (n-t²)/(n+t) c_(k+1) ≥ c_(k+1)/2.
```
In particular all d are nonnegative. For k≤(n-1)/2, w_(n,k+1)≥(n-k)/(n+1)≥1/2 by comparing each reverse product factor with l/(l+1). The uniform lower bound on P gives d_(n,k)≥c k^(-1-t) in this range. Put M=floor(min((n-1)/2,1/θ)), with 1/θ=∞ at zero. Then M→∞, kθ≤1 for k≤M, and U_(k-1)(cosθ)≥k sin1. Thus the head of Qhat is ≥c sum_(k=2)^M k^-t. If nθ≤1, every term is nonnegative and this diverges. Otherwise Mθ is bounded below by an absolute positive constant for large n, so (6) and sine partial-sum bounds give absolute tail ≤C θ^-2 (M+1)^(-1-t)≤C' M^(1-t). But
```
sum_(k=2)^M k^-t / M^(1-t)
 ≥ [1-(2/M)^(1-t)]/(1-t) → ∞
```
as M→∞, t→1: split according to whether (1-t)log(M/2)≥1 or <1. The positive head dominates the possible negative tail and diverges. This covers all subsequences, establishing the claimed uniform right-endpoint divergence.

## 6. Conclusion, limitations, and next gate

If infinitely many odd degrees admitted a violation or non-strict equality at 1<a<2, x>-1, choose one pair for each along n→∞ and extract x→x0∈[-1,1]. If x0<1, choose fixed δ>0 so x≤1-δ eventually. Sections 3–4 imply G_n(x)>0 in contradiction. If x0=1, apply Section 5 with θ=arccos x; Qhat_n(x)→+∞ whereas |Qhat_n(-1)|≤12. The normalization t(1-t)>0 and omitted k=1 term do not alter the sign. Thus only finitely many odd n can fail the strict conjecture. At a=2, all c_m with m≥3 vanish and Q is constant.

No effective cutoff is asserted: the proof uses uniform compactness in Sections 3, 5 and a fixed-δ boundary concentration argument. It does not establish that the existing exact n≤83 certificate overlaps the eventual theorem. The remaining proof obligation is a quantitative cutoff plus exhaustive intermediate verification, or a stronger finite-n argument. In particular do not count Conj.24.1 as solved. Independent reviews should focus on the beta integral and sign in (4), uniform deficit bounds (3), and the right-endpoint scaling at t0=0 and t0=1. The exact source PDF was inaccessible to this invocation; priority relative to the source's advertised asymptotic threshold/local profile results needs direct comparison. The present theorem concerns the global angular minimum uniformly in the full parameter interval, not merely the threshold sign or local profile. No Lean end-to-end formalization yet.
