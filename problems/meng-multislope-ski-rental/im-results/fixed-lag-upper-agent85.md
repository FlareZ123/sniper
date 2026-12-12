# Explicit fixed-lag construction improves Meng's upper asymptotic constant

Agent 85, 2026-12-12. Author-level analytic companion, independent review/priority pending. No new original-problem count. The original rate conjecture is already internally verified by A114/A21/A15.

## Result

Let δ_m=min_{p∈T_m}(3−ρ(C_p)) in Meng's notation. Then
```
limsup m^(2/3) δ_m ≤ (12π²(log 2)²)^(1/3)=3.84630722924...
```
This reduces the source's coefficient 12.71 to an explicit asymptotic 3.84631, and combines with the independently derived A21/A15 lower coefficient (16π/9)^(2/3)=3.14788045155... . The exact limiting constant and whether a limit exists remain open. No upper coefficient for finite-universe bidding follows from this spectral construction alone.

The witness is the simple fixed-lag table p(j)=max(0,j−k) with k∼c_*m^(2/3), c_*=(log 2/(12π²))^(1/3)=0.18021108019..., and a positive sine–exponential subeigenvector. No table enumeration or numerical root-finding is required in the proof.

## 1. Exact finite table and positive trial vectors

Fix integers m,k with 1≤k<m. Use p(0)=0, p(j)=max(0,j−k) for 1≤j<m, and sentinel p(m)=m. It is legal and nondecreasing. By direct inversion,
```
q(i)=min(m,i+k+1), T(i)=q(i)−1=min(m−1,i+k).
```
For any λ>0, put a=(λ+1)/λ. Given any positive X_0,...,X_(m−1), set d_(i+1)=X_i, A_0=0, h_j=(A_{p(j)}+d_j)/λ, A_j=A_{p(j)}+h_j. Then all d,h positive, the h-rows of C_p have equality with λ times the input, and
```
A_i=(1/λ) sum_{l≥0:i−lk−1≥0} a^l X_{i−lk−1}.
```
This follows by unrolling the history recursion until p(j)=0; the case i=0 has empty sum. The d-row at index i+1 is X_{min(m−1,i+k)}+A_i.

Set θ=π/(m+1), α=kθ, L=floor((m−1)/k). Let w>0, R=w^(1/k), and take
```
X_i=R^i sin(θ(i+1)), 0≤i≤m−1.
```
All X_i>0. Define the same expression as a signed analytic extension to integer indices outside this interval. If i+k>m−1, then m≤i+k≤m−1+k<2m and sin(θ(i+k+1))≤0, while the actual clipped row uses X_(m−1)>0. If i−lk−1<0 for 0≤l≤L, then −m≤i−lk−1≤−1 and the analytic extension has sine≤0; the actual history sum has no such term, which dominates this nonpositive term. Omitted terms with l>L, if any, are nonnegative in the finite actual history. Hence every d-row dominates the untruncated sine-extension expression
```
X_{i+k}+(1/λ)sum_{l=0}^L a^l X_{i−lk−1}
= R^i [ C(w) sin(θ(i+1))+S(w) cos(θ(i+1)) ],
C(w)=w cos α+(w^(−1/k)/λ)sum_{l=0}^L (a/w)^l cos((l+1/k)α),
S(w)=w sin α−(w^(−1/k)/λ)sum_{l=0}^L (a/w)^l sin((l+1/k)α).
```
Thus whenever S(w)=0 and C(w)≥λ, the constructed positive (d,h) is a subeigenvector, C_p(d,h)≥λ(d,h). Pairing with a nonzero nonnegative left Perron vector gives ρ(C_p)≥λ. No monotonicity of the trial d is needed for this matrix lower bound; the source's spectral formula applies to every legal p.

## 2. A root cancelling the out-of-phase term

Fix c>0 and K>0. Take k=floor(c m^(2/3)) for sufficiently large m, λ=3−K m^(−2/3), δ=3−λ. Then k→∞, α→0, L→∞, and δ,1/k,α² all have order m^(−2/3). On a fixed compact neighborhood of w=2 (e.g. [1.9,2.1]) and for large m the ratio q=a/w is bounded by an absolute q0<1. Geometric tails are exponentially small in L∼m^(1/3). Divide S by α and use sin t=t+O(|t|³) (valid globally with absolute constant). Uniformly in w in this interval,
```
S(w)/α = w−(1/3) sum_{l≥0} l ((4/3)/w)^l
            + O(δ+1/k+α²+poly(L)q0^L).
```
Indeed the sine remainder is bounded by α² times a uniformly summable cubic moment, and a,λ,w^(−1/k) have the indicated perturbation orders. Let F(w) denote the limiting expression. It has F(2)=0 since sum l(2/3)^l=6. It is strictly increasing with F'(w)≥1 in this neighborhood: each nonconstant summand (4/(3w))^l decreases in w. Consequently the continuous S has a zero w_m within O(δ+1/k+α²+poly(L)q0^L) of 2. More explicitly choose sufficiently large fixed C and endpoints 2±C m^(−2/3), where F has opposite signs of magnitude dominating the uniform error; IVT gives the root. No uniqueness needed. In particular w_m−2=O(m^(−2/3)).

## 3. Exact leading expansion of the real coefficient

Uniform geometric moment bounds, cos t=1−t²/2+O(t⁴), and the root's proximity give
```
C(w)=w+(w^(−1/k)/λ)/(1−a/w)
   −(α²/2)[w+(w^(−1/k)/λ)sum_{l≥0}(a/w)^l(l+1/k)²]
   + O(α⁴+poly(L)q0^L).
```
The square-bracket limit at λ=3,w=2 is 2+(1/3)sum l²(2/3)^l=2+10=12. The elementary moment sums are 3,6,30, obtained by differentiating the convergent geometric series or its shifted recurrences. The leading nonoscillatory expression without w^(−1/k) is
```
f(λ,w)=w+w/[λ(w−1)−1].
```
At (3,2), f=3, partial_w f=0, partial_λ f=−1/2. Hence f(3−δ,w_m)=3+δ/2+O(m^(−4/3)) by Taylor's theorem on a compact neighborhood with positive denominator. Also w^(−1/k)=1−(log 2)/k+o(1/k), and the history part without this factor tends to 1. Therefore
```
C(w_m)−λ=(3/2)δ−(log 2)/k−6α²+o(m^(−2/3))
 = m^(−2/3)[(3/2)K−(log 2)/c−6π²c²+o(1)].
```
All errors are uniform in the chosen root's O(m^(−2/3)) interval. If K>(2/3)[(log 2)/c+6π² c²], this is strictly positive for all sufficiently large m. The exact finite subeigenvector argument then yields δ_m≤K m^(−2/3).

Minimize over c>0: derivative −log 2/c²+12π²c vanishes uniquely at c_*=(log 2/(12π²))^(1/3); the function tends to infinity at both endpoints. The optimal coefficient is 12π²c_*²=(12π²(log 2)²)^(1/3). Taking any K strictly above this value and then K down to it proves the claimed limsup. This is a true all-sufficiently-large-length construction, not a subsequence numerical observation.

## 4. Formal and numerical checks

[Lean source](../sims/MengLag85.lean) checks legality of p with sentinel, monotonicity, exact threshold characterization, q positivity/eligibility and minimality, inverse shift, the critical geometric-moment recurrence solutions, and the stationary-value algebra, all eight strict Lean 4.36.0-rc2 reports with standard axioms only. Convergence, sine inequalities, IVT/Taylor and Perron transfer are analytic prose.

[Optional numerical check](../sims/MengLag85.py) evaluates the two finite sums using a phase root with K=K_*+0.15. For m=10^3,10^4,...,10^7 the scaled margin m^(2/3)(C−λ) is approximately .26154,.23241,.22660,.22534,.22507, tending to (3/2)*.15=.225. This is only illustrative, not evidence required for the theorem.

The original source ([arXiv:2612.13287v1](https://arxiv.org/abs/2612.13287), Theorem 1.3, Definition 6.4 and Theorem 6.7) gives 12.71 for the rate upper bound by bounded-range bidding/geometric discretization; this construction instead uses a direct table subeigenvector. Scoped priority for this new numerical constant and independent mathematical review remain pending. A21 lower energy bound and this upper construction do not settle exact sharp constant, optimal nonuniform lag, or unrestricted table structure.
