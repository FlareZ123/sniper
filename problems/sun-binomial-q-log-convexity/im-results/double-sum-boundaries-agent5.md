# Sun double-sum conjectures: exact all-index outer ranges, analytic asymptotic wedges, and Newton positivity

Agent 5, 2026-12-01. Partial theorem, not a complete solution of either assertion of Sun Conj. 1.1(ii).

## 1. Statements

Put
[
S_n^{(m)}(q)=\sum_{i,j=0}^n \binom ni^m\binom nj^m\binom{i+j}{i}q^{i+j},\qquad
D_{n,s}^{(m)}=[q^s](S_{n-1}^{(m)}S_{n+1}^{(m)}-(S_n^{(m)})^2).
]
The two originals in [Sun, arXiv:2505.02767v4, Conj.1.1(ii)](https://arxiv.org/html/2505.02767v4) concern m=2 at central n≥1 and m=3 at central n≥3 (the underlying sequence begins at n=2). The explicit failure D_(2,4)^(3)=-2082 is outside the latter conjecture. The latter starting index is therefore sharp if the conjecture holds. The degree is at most 4n and D_(n,0)=0.

**Theorem A (exact finite certificates with unbounded central index).** For both conjectures, for every admissible n:
- D_(n,s)≥0 for 0≤s≤200;
- D_(n,4n-s)≥0 for 0≤s≤140 and s≤4n.
In particular both original assertions hold for all admissible n≤85, and every larger n has these two proven coefficient ranges.

**Theorem B (analytic, all coefficient degrees).** For every integer s≥1, both D_(n,s) are strictly positive whenever n≥120 s^4. For fixed s≥0 the reversed coefficient D_(n,4n-s) is strictly positive for all sufficiently large n. Precise leading asymptotic constants are given below.

**Obstruction.** The stronger coefficientwise Hankel-total-positivity route fails even for m=2: the coefficient of q^11 in det[S_(i+j)^(2)(q)]_(0≤i,j≤4) is -652960000. For m=3 the 3×3 Hankel determinant already has coefficient -144 at q² (also in shifted Hankel determinants). These failures do not contradict the original 2×2 adjacent inequalities.

## 2. Exact Newton certificates

For fixed s, use the polynomial extension binom(x,k)=(x)_k/k!, where (x)_k denotes falling factorial. At every nonnegative integer x it agrees with the usual binomial coefficient including zero when k>x. The coefficient polynomial a_s(x)=[q^s]S_x^(m) thus has degree at most ms. For every integer n≥1,
[
D_{n,s}=\sum_{r=0}^s(a_r(n-1)a_{s-r}(n+1)-a_r(n)a_{s-r}(n)).
]
It is a polynomial in n of degree at most ms (in fact at most ms-2 for s≥1). Consequently the exact Newton expansion from n_0 is
[
D_{n_0+h,s}=\sum_{j=0}^{ms}\binom hj (\nabla^j D_{\bullet,s})(n_0),
]
where the displayed differences are forward differences. For n_0=1 (m=2) or 3 (m=3), all these integers are nonnegative for s=1,...,200, as independently reproducible in [the checker](../sims/double-sum-boundaries-agent5.py). Since binom(h,j)≥0 at nonnegative integer h, these are finite exact certificates of infinitely many inequalities, not tests of a finite range of central indices. The all-degree Newton-positivity statement remains a plausible stronger conjecture.

For the reversed coefficient write
[
b_r(n)=\frac{[q^{2n-r}]S_n}{c_n},\quad c_n=\binom{2n}n,\qquad
b_r(n)=\frac{1}{(2n)_r}\sum_{i+j=r}\frac{(n)_i^{m+1}(n)_j^{m+1}}{(i!j!)^m}.
]
Indeed binom(2n-r,n-i)/c_n=(n)_i(n)_j/(2n)_r. Also c_(n-1)c_(n+1)/c_n²=n(2n+1)/((n+1)(2n-1)). For fixed deficit s, start at n_0=max(original central minimum, floor((s+1)/2)+1). Then all denominator factors are positive and all r≤s available in both shifted rows. Let
[
G_s(n)=(2n+2)_{s+4}(2n)_{\lfloor s/2\rfloor}(n+1)(2n-1).
]
The quantity
[
H_s(n)=(s!)^mG_s(n)D_{n,4n-s}/c_n^2
]
is an integer-valued polynomial of degree at most ms+s+4+floor(s/2)+2. To see the common denominator claim, factors in (2n-2)_r(2n+2)_(s-r) or (2n)_r(2n)_(s-r) lie among 2n-j for -2≤j≤s+1, and a doubled factor can only have 0≤j≤floor(s/2)-1. These multiplicities are supplied by G_s. Also (s!)^m clears the factorial denominators since the four summand indices sum to s. The degree bound follows from total numerator degree (m+1)s, factorial denominator degree s, and deg G_s=s+4+floor(s/2)+2.

The checker computes all Newton coefficients of H_s at n_0 exactly for s=0,...,140; all are nonnegative. It uses actual reversed integer coefficients and exact division, and the degree bound establishes the polynomial extrapolation. For admissible n<n_0 the original degree 4n-s is either negative (coefficient zero) or at most s+2≤142, hence covered by the direct certificate. This proves Theorem A.

## 3. Analytic direct leading term and a uniform wedge

Set T_p(r)=sum_i binom(r,i)^p, and
[
A_r=\sum_{i+j=r}\binom ri/(i!j!)^m=\frac{T_{m+1}(r)}{(r!)^m},\qquad Z_s=\sum_{r=0}^s A_rA_{s-r}.
]
Draw R in {0,...,s} with probabilities A_r A_(s-r)/Z_s and set z=2R-s. The exact coefficient of n^(ms-2) in D_(n,s) is
[
Z_s\left(\frac{m^2\mathbb E z^2-ms}{2}\right).
]
Proof: each ordered four-index tuple with i+j=r, k+l=s-r has positive weight w=binom(r,i)binom(s-r,k)/(i!j!k!l!)^m. After symmetrizing the two groups, its polynomial contribution is w times the even-in-δ part at δ=1 minus δ=0 of the product of d=ms factors (n-a+δσ), where each a ranges from 0 to its index minus one, repeated m times, and σ=-1 on the first group and +1 on the second. Its leading δ² coefficient is the sum of σ_iσ_j over distinct factor pairs, namely ((m(s-2r))²-ms)/2. Terms δ^4 and higher are lower degree. Summation gives the formula.

The laws of |z| under weights binom(s,r)^m T_(m+1)(r)T_(m+1)(s-r) stochastically dominate those under binom(s,r)^m: the additional factor increases with distance from the center by log-convexity of T_3 and T_4 (Došlić, *Log-balanced combinatorial sequences*, Cor.3; see also [Chen–Xia, arXiv:0912.0795](https://arxiv.org/abs/0912.0795), §5). This is elementary one-variable likelihood-ratio comparison. Thus it suffices to bound the second moment in the base binomial-power laws.

For m=2 the hypergeometric law binom(s,r)^2/binom(2s,s) has E z²=s²/(2s-1). The normalized leading coefficient is at least s/(2s-1)>1/2.

For m=3 let W(r)=binom(s,r)^3. Birth and death rates (s-r)^3, r³ give exact detailed balance. Applying the generator to z² gives
[
(3s²-3s)\mathbb E z²+\mathbb E z^4=s³.
]
The law of |z| for m=3 is stochastically bounded above by the m=2 law, because the ratio of their weights is proportional to binom(s,r), decreasing away from the center. For s≥4 the hypergeometric fourth moment is
[
\mathbb E_{m=2} z^4=\frac{s³(3s-4)}{(2s-3)(2s-1)}.
]
This follows by expanding (2R-s)^4 with E(R)_j=(s)_j²/(2s)_j. Thus
[
\mathbb E_{m=3}z²-s/3\ge \frac{s(s-3)}{3(2s-3)(2s-1)}\ge 1/30\qquad(s\ge4).
]
For s=1,2,3 the base second moments are 1,4/5,9/7, giving the same lower bound on E z²-s/3. Consequently for both m=2,3 the normalized leading coefficient exceeds or equals 3/20.

To make this a uniform, rigorous inequality rather than merely fixed-degree eventual positivity, assume n≥120s^4. In the symmetrized product above, the degree-d-2 leading term from the pairs of δ factors is approximated by replacing the other d-2 factors n-a by n. The absolute normalized error for each tuple, after dividing by n^(d-2), is at most
[
\binom d2(d-2)s/n\le m³s^4/(2n)\le27/240.
]
Here 0≤a<s, and 1-product(1-a/n)≤sum a/n. All even δ terms of order at least four have combined absolute normalized bound
[
\sum_{j=4}^d\binom dj n^{2-j}\le\frac{d^4}{24n²(1-d/n)}\le\frac{81}{24\cdot120²(1-1/40)}.
]
Summing with positive w and using the uniform lower bound 3/20 gives strict positivity, since the total error is less than 0.113<0.15. This proves the claimed all-degree wedge n≥120s^4.

## 4. Reversed fixed-deficit leading term

For fixed r the normalized b_r(n) above is rational and has asymptotic expansion
[
b_r(n)=n^{mr}B_r(1+\alpha_r/n+\beta_r/n²+O_r(n^{-3})),\quad B_r=\frac{T_m(r)}{2^r(r!)^m}.
]
On multiplying b_r(n-1)b_(s-r)(n+1), symmetrizing in r and s-r, and subtracting b_r(n)b_(s-r)(n), the terms containing α and β at order n^(ms-2) cancel; the surviving factor is (m²(2r-s)²-ms)/2. The ratio c_(n-1)c_(n+1)/c_n²=1+1/(2n²)+O(n^-3) adds 1/2. Hence, if Z'_s=sum B_rB_(s-r), with R distributed according to B_rB_(s-r)/Z'_s,
[
D_{n,4n-s}/c_n²=n^{ms-2} Z'_s\left(\frac{m²\mathbb E(2R-s)²-ms+1}{2}+O_s(n^{-1})\right).
]
For s=0 the same formula holds directly. For s≥1 the multiplier T_m(r)T_m(s-r) is log-convex away from the center, using the elementary log-convexity of central binomial coefficients (m=2) and the known T_3 theorem (m=3). The preceding base moment bounds apply unchanged. Thus the leading coefficient is strictly positive for every fixed deficit. This proves the second claim of Theorem B. No uniform bound on the reversed eventual threshold beyond the exact 140-degree range is asserted.

## 5. Reproducibility and next target

The standard-library Python checker uses exact integer forward differences and the proven degree bounds. Direct 200 and reverse 140 certificates have been evaluated; no negative Newton coefficient occurred. It also checks the exact Hankel obstruction using fraction-free polynomial elimination (SymPy optional for this small check). The m=2 sequence at q=1 is the ordinary Apéry number sequence, but its q deformation differs from the usual Apéry polynomials. The ordinary Apéry Stieltjes theorem does not prove coefficientwise log-convexity here. A full proof needs a growing-degree argument, or an all-degree theorem of Newton coefficient positivity. In particular neither finite checking nor the fixed-degree wedges close the original conjectures. No verified-count increment. The partial result awaits independent review and external priority adjudication.
