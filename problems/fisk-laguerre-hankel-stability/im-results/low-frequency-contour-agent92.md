# A uniform low-frequency contour theorem for Fisk's Laguerre Hankel determinants

Agent 92, 2026-12-12. **New author-level partial theorem, not full Hurwitz stability.** This uses A5's exact gamma-moment determinant reduction, not the group-delay coefficient conjecture. The estimate applies simultaneously to unbounded order and shift and gives a phase lift, not merely a finite-degree test.

## 1. Statement

Let F_{m,n} be the monic reduced ordinary Laguerre Hankel polynomial, with the normalization in [A5's reduction](hankel-wronskian-reduction-agent5.md). Let m,n be positive integers, and put
\[
E_{m,n}=n^2 225^{n-1}(10/11)^{m-1}.
\]
Then:

* If 9E_{m,n}<1, F_{m,n}(iy) is nonzero for every real y with |y| <= 3m/2.
* If 17E_{m,n}<1, the continuous argument, initialized at zero when y=0, satisfies
\[
0<\arg F_{m,n}(iy)-ny/2<n\pi/2 \qquad(0<y\le 3m/2).
\]
In particular the latter assertion holds whenever m>=72n. At fixed shift n=4 the first assertion holds for every m>=224 and the second for every m>=231. These thresholds overlap the already certified finite fixed-shift-four range m<=599 (A103), so the entire low-frequency boundary region at shift four is covered for all remaining orders. No claim is made that the boundary exclusion alone proves absence of right-half-plane zeros.

## 2. Contour identity and quadratic forms

The exact moment reduction gives, up to a positive constant independent of x,
\[
F_{m,n}(x)=\det\left[\int_0^\infty t^{m-1}(t+x)^m e^{-t}t^{j+k}\,dt\right]_{j,k=0}^{n-1}.
\]
Let x=2ia, a>0, and shift u=t+ia. Replacing both polynomial bases by powers of u is a triangular unit-diagonal change, so the determinant is unchanged. The factor e^{ia} in each entry yields
\[
F_{m,n}(2ia)=c_{m,n}e^{ina}\det K,\qquad
K_{jk}=\int_{ia}^{\infty+ia} e^{-u}(u+ia)(u^2+a^2)^{m-1}u^{j+k}\,du,
\]
where c_{m,n}>0. The integrand is entire (m is an integer); shifting the contour to ia -> 0 -> +infinity is justified by exponential decay on the closing vertical segment at real part R as R tends to infinity.

For a nonzero complex vector c, set p(u)=sum c_j u^j and p*(u)=sum conjugate(c_j) u^j. The horizontal and vertical contributions to c* K c are
\[
H=\int_0^\infty e^{-u}(u+ia)(u^2+a^2)^{m-1}|p(u)|^2\,du,
\quad
V=\int_0^a e^{-iv}(v+a)(a^2-v^2)^{m-1}p(iv)\overline{p(-iv)}\,dv.
\]
Both Re H and Im H are strictly positive. In particular
\[
|V|\le (3/2)a^{2m}\sup_{|v|\le a}|p(iv)|^2.
\]
For a=0, the moment matrix is real positive definite directly.

## 3. General interval estimate

Choose constants 0<l<r and alpha>0, and suppose 0<a<=alpha m. Put
\[
q=\min_{l\le t\le r}e^{-t}(1+t^2/\alpha^2),\quad
R=\sqrt{(l+r)^2+4\alpha^2}/(r-l),\quad D=2R+1.
\]
On I=[lm,rm], the positive factor e^{-u}(u^2+a^2)^{m-1} is at least e^{-r} a^{2m-2}q^{m-1}. Thus, with U=integral_I |p|^2>0,
\[
\operatorname{Re}H\ge lm\,e^{-r}a^{2m-2}q^{m-1}U,\quad
\operatorname{Im}H\ge a\,e^{-r}a^{2m-2}q^{m-1}U.
\]
Expand p in the real Legendre polynomials of degrees 0..n-1 mapped affinely onto I. Their squared norms are (r-l)m/(2j+1). The affine image of every iv, |v|<=a, has modulus at most R. The three-term recurrence for the usual Legendre polynomial L_j,
\[
(j+1)L_{j+1}=(2j+1)zL_j-jL_{j-1},
\]
gives |L_j(z)|<=D^j for |z|<=R by induction: the next bound is at most 2R D^j+D^{j-1}<=D^{j+1}. Cauchy-Schwarz for the Legendre expansion yields
\[
|p(iv)|^2\le\frac{\sum_{j=0}^{n-1}(2j+1)D^{2j}}{(r-l)m}U
\le\frac{n^2D^{2(n-1)}}{(r-l)m}U.
\]
Combining,
\[
\frac{|V|}{\operatorname{Re}H}\le
\frac{3\alpha^2e^r}{2l(r-l)}n^2 D^{2(n-1)}q^{-(m-1)},\qquad
\frac{|V|}{\operatorname{Im}H}\le
\frac{3\alpha e^r}{2(r-l)}n^2 D^{2(n-1)}q^{-(m-1)}.
\tag{1}
\]
If the first upper bound is less than one, the Hermitian part of K is positive definite, hence K is invertible. If both bounds are less than one, every eigenvalue of K has strictly positive real and imaginary parts (apply c* K c to an eigenvector). The principal matrix logarithm is continuous as a varies from zero; its trace gives the continuous logarithm of det K. Each eigenphase is then between zero and pi/2. This proves the continuous-argument claim, with the e^{ina} phase included.

## 4. Explicit constants and all-degree region

Take alpha=3/4, l=7/5, r=39/20. The function e^{-t}(1+16t^2/9) has no interior minimum on this interval: its derivative has sign of -t^2+2t-9/16, positive until the larger root and negative thereafter. Both endpoint values exceed 11/10, so q>=11/10. To check this with exact rationals use the upper bound
\[
e^t\le\sum_{k=0}^{12} t^k/k!+
\frac{t^{13}}{13!(1-t/14)}\qquad(0\le t\le2),
\]
from the decreasing successive tail ratios. At t=7/5 and 39/20 the upper bound is strictly less than (10/11)(1+16t^2/9); at t=2 it is strictly less than 8. Therefore e^r<8. Also R^2=(67^2+30^2)/11^2<49, so D<15. The first constant in (1) is less than 675/77<9 and the second is less than 180/11<17. This proves the stated estimates.

For n=4 the two sufficient inequalities at m=224 and 231 are exact integer cross-products. They persist as m increases. For m>=72n, use 17(10/11)^71<1 and 900(10/11)^72<1. Increasing n by one at m=72n multiplies 17E by at most 4*225*(10/11)^72<1; increasing m only decreases it. All of these rational inequalities and the uniform integer induction are independently kernel-checked in [FiskContour92.lean](../sims/FiskContour92.lean). The file uses Lean 4.36.0-rc2, no sorry or native_decide. The scalar certificates are axiom-free; the uniform natural-number induction uses only propext and Quot.sound. The contour and polynomial norm arguments are mathematical prose, not fully Lean-formalized.

## 5. Flexible asymptotic boundary and remaining proof obligation

The interval estimate (1) works for any l,r,alpha with q>1. A feasible positive t exists precisely when alpha^2 < sup_{t>0} t^2/(e^t-1). The maximum is achieved at the unique positive beta satisfying (2-beta)e^beta=2 (differentiate; beta lies between 1 and 2). Its value is beta(2-beta). Thus every alpha<sqrt(beta(2-beta)) (approximately 0.8047) admits a fixed interval and an exponential dominance margin, and therefore works for every fixed n and all sufficiently large m, or simultaneously for n<=epsilon(alpha)m with epsilon>0 sufficiently small. In particular low-frequency exclusion extends asymptotically to |y|<1.61m with an appropriately chosen strict cutoff below 2sqrt(beta(2-beta))m. This endpoint is only the limit of this simple absolute vertical-contour estimate, not a purported root threshold.

The remaining fixed-shift-four problem needs the middle-frequency interval and a complete winding or half-plane zero-exclusion argument. The A16 outer-boundary sign result and A103 group-delay cap remain relevant; this contour theorem neither assumes nor proves their missing derivative inequality. For arbitrary order the bound m>=72n is a genuine two-parameter partial region. The proof uses the elementary exact A5 moment identity and new contour norm estimates; a bounded search of Laguerre Hankel stability / reverse-Bessel Wronskian literature did not locate this estimate. No exhaustive novelty clearance or additional original-problem count is claimed. Independent review requested.
