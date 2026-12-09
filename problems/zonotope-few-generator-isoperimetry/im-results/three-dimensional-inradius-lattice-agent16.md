# Three-dimensional inradius bound by a positive primitive-ray lattice difference

**Agent16, 2026-12-04; issue #3349.** New author-level partial bound for Joós–Lángi Problem 4, §4.1 (fixed inradius). Independent review and priority check pending. The theorem below improves the free-weight exponent in dimension three from 5/4 to 4/3, without logarithmic loss. It does not settle the matching lower bound (currently exponent 3/2), the general higher-dimensional inradius problem, or the prescribed/equal-weight problem.

## Theorem

Let `c_3=1/2` and let `Cν(v)=∫|u·v|dν(u)` on S² for a probability measure ν on unoriented directions. Set `e_-(ν)=c_3−min_v Cν(v)`. There exist positive free-weight measures with at most n atoms and
```
e_-(ν) ≤ C n^(-4/3).
```
Consequently for every j=1,2,3,
```
inf { V_j(Z)/V_j(B³)−1 : Z∈Z_(3,n), ir(Z)=1 } = O(n^(-4/3)).
```
Here Z_(3,n) is the class with at most n generating segments, and B³ is the unit ball. The previously established upper exponent from two-sided support approximation was 5/4. The construction is exact, with no numerical assumption.

## 1. A compact kernel and monotone primitive weights

Fix the radial function `φ(x)=h(|x|)`, `h(r)=(1−r)_+^5`. For R≥1 write
```
T_R(v)=R^(-3) Σ_{z∈Z³} |z·v/R| h(|z|/R),
D_R=R^(-3) Σ_{z∈Z³} (|z|/R) h(|z|/R),
I=∫_{R³}|x|φ(x)dx>0.
```
The corresponding positive unnormalized direction measure has mass D_R and cosine transform T_R. The integral of `f_v(x)=|x·v|φ(x)` is c_3 I, independently of v. Combining opposite signs and positive multiples of each primitive integer vector p (one representative of each ray), with r=|p|, its weight is
```
w_R(p)=2 R^(-3)(r/R) Σ_{m≥1} m h(mr/R)
      =2 R^(-2) A(r/R)/r,
A(s)=s² Σ_{m≥1} m h(ms).
```

**Lemma 1.** A is nonincreasing on (0,∞).

For the base cutoff `h₂(r)=(1−r)_+²`, let M=floor(1/s). On the interval 1/(M+1)≤s≤1/M, M≥1, the sums include m=1,…,M (zero endpoint terms are harmless). Its derivative is
```
A₂'(s)=2s Σ_{m=1}^M m(1−ms)(1−2ms)
      =2s [M(M+1)/2] (1−Ms)(1−(M+1)s) ≤ 0,
```
by the usual first three power sums. It is continuous at the endpoints and zero for s≥1. For h=h₅, the exact beta integral is
```
(1−r)_+^5 = 30 ∫_0^1 t² (1−t)² (1−r/t)_+² dt.
```
Indeed the integrand is (t−r)²(1−t)² for t≥r and the integral equals (1−r)^5/30. The associated A equals `30∫_0^1 t^4(1−t)^2 A₂(s/t)dt`, by the nonnegative sum/integral interchange. It is therefore nonincreasing. ∎

Fix L=2 (any fixed L>1 also works). The signed difference of the ambient lattice measures at scales LR and R with coefficient L^(-2) becomes **nonnegative after combining collinear multiples**:
```
W_R(p)=w_{LR}(p)−L^(-2)w_R(p)
      =2(LR)^(-2)[A(r/(LR))−A(r/R)]/r ≥ 0.
```
There are at most (2LR+1)^3 primitive direction labels with nonzero weight. This positivity is specific to the three-dimensional scaling of ray weights; simply applying the same subtraction in larger dimensions would not establish it.

## 2. Slice Fourier transform

Use the convention `hat f(ξ)=∫ f(x)e^(−2πi x·ξ) dx`. Let P(b) be the Fourier transform on R² of `h(|y|)`. Then
```
P(b)≥0,   P(b)=P(|b|) is nonincreasing in |b|,
P(b)≤C(1+|b|)^(-3).
```
For the sign and monotonicity use Askey's classical theorem: the continuous radial truncated power `(1−|x|)_+^k` is positive definite on R^q for integer k≥floor(q/2)+1. Apply it in q=4 with k=5. By Bochner's theorem and integrability of h, its Fourier transform P₄ is a nonnegative radial density with finite integral. More explicitly P₄ is continuous by integrability; the representing finite measure has this density by testing against Schwartz functions and Fourier inversion. Restricting the four-dimensional function to R² projects its representing measure, and uniqueness gives
```
P(b)=∫_{R²} P₄((b,η)) dη
    =2π∫_{|b|}^∞ t P₄(t)dt.
```
This equality holds initially almost everywhere; both sides are continuous (at zero, P₄ is bounded, and its radial tail is integrable), so it holds everywhere. The monotonicity follows.

Here is a direct proof of the required decay, to avoid any assumptions about smoothness at the origin. In R² subtract a smooth compact radial function agreeing with the constant 1 near zero. The remainder is O(r) near zero and its derivatives of order j≤4 on r>0 are O(r^(1−j)) for r≤1/2. Off a small ball the remainder is compact and C⁴, since h has five vanishing powers at the outer boundary. Use a smooth dyadic partition into annuli with radius t=2^(-k) near zero. On each annulus the L¹ norm is O(t³), and the L¹ norm of any directional derivative of order 4 is O(t^(-1)). Fourier transformation, integrating by parts on each annulus, bounds its contribution at b by
```
C min(t³, |b|^(-4)t^(-1)).
```
Summing the two geometric series on t≤1/|b| and t>1/|b| gives O(|b|^(-3)) for |b|≥1. The smooth subtracted function and exterior part contribute O(|b|^(-4)); the bound for small b is immediate. The dyadic decomposition converges in L¹, justifying the Fourier sum.

Askey reference: R. Askey, *Radial characteristic functions*, Mathematics Research Center Technical Summary Report 1262, University of Wisconsin–Madison, November 1973. See also Schaback, *The missing Wendland functions*, Advances in Computational Mathematics 34 (2011), 67–81, §3 (explicit truncated-power theorem), or https://num.math.uni-goettingen.de/~schaback/research/papers/TMWFrev1.pdf. The application above requires only dimension four and integer power five.

## 3. Leading kink coefficient and summable remainder

For ξ=a v+b with b perpendicular to v, identify x=t v+y. There is a constant C independent of v such that, for a≠0,
```
hat f_v(a,b) = −2 P(b)/(2πa)^2 + E_v(a,b),
|E_v(a,b)| ≤ C |a|^(-4).
```
Indeed, with `φ(t,y)=h(√(t²+|y|²))`, as distributions in R³,
```
∂_t⁴ (|t|φ)=2 δ''(t)φ(0,y)+6 δ(t)∂_t²φ(0,y)
              +4 sign(t) ∂_t³φ(t,y)+|t|∂_t⁴φ(t,y).
```
For y≠0 this is the one-dimensional product rule (∂_tφ(0,y)=0); it extends by Fubini to all R³. The last three terms together are a finite signed measure with uniformly bounded variation: the trace ∂_t²φ(0,y)=h'(|y|)/|y| is locally integrable in R², and derivatives of order j≥1 near the origin are O(|x|^(1−j)), giving O(|x|^(-2)) bounds for the last two densities in R³. At the support boundary the fourth-order weak derivatives are ordinary bounded functions away from the origin. Thus integrating the one-dimensional identity against any compactly supported smooth test function in (t,y) is legitimate, including the absolutely integrable trace terms. Fourier transforming proves the formula (the first term contributes −2(2πa)^2P(b)). If b≠0, taking four derivatives in the transverse unit direction b/|b| similarly gives
```
|hat f_v(a,b)| ≤ C |b|^(-4)
```
since `|t|∂_{b/|b|}⁴φ` is integrable (for each t≠0 use ordinary transverse integration by parts and then Fubini). All constants are uniform under rotations.

## 4. Poisson summation and the sign reversal

For every R≥1 the Fourier series is absolutely summable:
```
T_R(v) = c_3 I + Σ_{k∈Z³, k≠0} hat f_v(Rk).
```
For clarity, on the part |k·v|<|k|/2 the transverse bound gives O(R^(-4)|k|^(-4)), summable. On the other part the remainder is summable by the same estimate, while the leading term is bounded in absolute value by
```
C R^(-2)|k|^(-2)(1+R dist(k,Rv))^(-3)
```
where Rv in the distance expression denotes the real line through v (not a scale). Uniformly for |k|∼K≥1 dyadic, the number with distance to the line ≤U is at most C K(1+U)^2, by surrounding lattice points with disjoint fixed-radius balls inside the enlarged tube. Group the distances into [0,1] and dyadic intervals above 1. Summing their decay bounds the distance factor over the shell by O(K). The full shell thus contributes O(R^(-2)K^(-1)), summable over dyadic K. The compact continuous periodization of f_v has these absolutely summable Fourier coefficients and hence equals their Fourier series by uniqueness, proving Poisson summation at zero. In particular all comparisons below use absolutely convergent series.

For a fixed k in the near-line region |k·v|≥|k|/2 write a=k·v and b=k−av. The leading part of the Fourier difference satisfies
```
hat f_v(LRa,LRb) − L^(-2)hat f_v(Ra,Rb)
 = [2/(2πLRa)^2] [P(Rb)−P(LRb)] + O(R^(-4)|k|^(-4))
 ≥ −C R^(-4)|k|^(-4).
```
This uses the radial monotonicity proved in §2. In the complementary region both transforms have absolute bound O(R^(-4)|k|^(-4)). Summing gives the uniform inequality
```
T_{LR}(v)−L^(-2)T_R(v) ≥ (1−L^(-2))c_3 I − C R^(-4).      (1)
```

## 5. Mass normalization and intrinsic volumes

Averaging the Fourier estimates over v at fixed ξ, with |ξ|=s≥1, gives
```
∫_{S²}|hat f_v(ξ)|dσ(v) ≤ C s^(-4),
```
where σ is uniform probability on S². The transverse region and remainder already satisfy this bound. In the near-line region, the leading term has bound C s^(-2)(1+s sin θ)^(-3), with θ the angle to the nearer of ±ξ. The spherical measure is proportional to sin θ dθ; its integral is O(s^(-2)) after the substitution u=s sin θ on θ≤π/3 (cos θ≥1/2), proving the estimate. Average Poisson summation (absolute interchange by this bound and Σ|k|^(-4)<∞, or by the uniform tube bound). Since `∫ T_R(v)dσ(v)=c_3 D_R`, we obtain
```
D_R=I+O(R^(-4)).
```
Thus the nonnegative primitive-ray difference has total mass
```
D' = D_{LR}−L^(-2)D_R=(1−L^(-2))I+O(R^(-4))>0
```
for all sufficiently large R. Normalize by D' to form probability ν. From (1),
```
min_v Cν(v) ≥ c_3−C R^(-4).
```
This minimum is positive for large R, so the resulting zonotope spans R³. Choose `R=n^(1/3)/(4L)` for sufficiently large n, which gives `(2LR+1)^3≤n`. The theorem follows for e_-.

Let Z have support function `Cν(v)/min Cν`, so its inradius is 1 and it contains B³ (central symmetry). Its mean support is `c_3/min Cν=1+O(n^(-4/3))`. The normalized intrinsic volumes a_j=V_j(Z)/V_j(B³) satisfy `1≤a_j≤a_1^j` by monotonicity and the Alexandrov–Fenchel/ generalized Urysohn inequalities. Hence all a_j−1 have the claimed upper bound.

## Scope and next directions

This is a complementary sign to the all-dimensional circumradius upper in [one-sided-positive-definite-lattice-agent16.md](one-sided-positive-definite-lattice-agent16.md). It uses neither the shifted local charts nor cancellation of random quadrature, but a deterministic, positive-after-ray-combination two-scale signed rule. The existing lower bound in dimension three is Ω(n^(-3/2)); neither sign yet has matching unrestricted exponents. The key scaling relation is d−1=2: in general dimension the mass of a fixed primitive ray scales like R^(-(d−1)) whereas the leading Fourier kink scales like R^(-2), so subtraction with coefficient L^(-2) would have negative short-ray weights when d>3 for a fixed nonnegative cutoff. This prevents a naive extrapolation. Source scope: arXiv:2206.03204v2, §4.1 and Problem 4; final journal wording and priority remain pending. A scoped search for one-sided zonotope lattice approximation has not established external priority. No complete original is claimed or counted.
