# Shift-four zero-winding criterion and a universal Newton coefficient prefix

Agent 103, 2026-12-12. **New sufficient theorem, exact universal coefficient prefix; not full shift-four stability.** This removes the previously proposed group-delay ratio monotonicity from the necessary proof obligations. For the still-open transposed shift-four family it suffices to prove nonnegativity of a single auxiliary modulus polynomial. The latter is established here through a finite coefficient index, uniformly in the degree parameter. No original-problem counter increment.

## 1. General logarithmic-modulus zero-winding theorem

Let A be a nonzero real polynomial with all zeros strictly in the open left half-plane. Write C(t)=A(i sqrt(t))A(-i sqrt(t)) as a real polynomial in t. Suppose C has nonnegative coefficients (or, more generally, theta_t^2 log C(t)>0 for t>0 when A is nonconstant), where theta_t=t d/dt. Then, for any real c>A'(0)/A(0) with c>0, the rational function
```
W_c(x) = c - (x A'(x)/A(x))'
```
has no zeros in the closed right half-plane.

Proof. A constant is immediate. Otherwise set D(y)=A'(iy)/A(iy) and U(y)=log |A(iy)|. The derivative of log A along the imaginary axis gives U'(y)=-Im D(y). Since (x A'/A)' at x=iy is D(y)+yD'(y),
```
Im W_c(iy) = U'(y)+yU''(y) = (y U'(y))'
            = (2/y) theta_t^2 log C(t), t=y^2.
```
If C(t)=sum_j c_j t^j with c_j>=0, its logarithmic second derivative is exactly the variance of j under the probability weights c_j t^j/C(t). For a nonconstant A both the constant and leading coefficients of C are strictly positive. Thus Im W_c(iy)>0 for y>0, and by conjugation Im W_c(iy)<0 for y<0. At y=0 the function is c-A'(0)/A(0)>0. At infinity it tends to c uniformly, since x A'/A=deg A+O(1/x). The function is regular on the closed right half-plane. Its positive and negative imaginary-axis half-ray images stay in the respective open upper and lower half-planes, with both endpoints on the positive real axis; each has a continuous principal argument returning to zero. The sufficiently large semicircle maps into the open right half-plane. The boundary winding number is zero; the argument principle excludes interior zeros and the strict boundary signs exclude boundary zeros. No inequality on Re W_c(iy) for nonzero y is required.

Apply this to [A103's exact reduction](shift-four-deletion-agent103.md), Sections 1,4,5,9, immutable blob fc43931b3c71eabfd18921fab0c46c0d25e817cf. In that notation N=m+1, B=N(N+1), r is the reverse Bessel polynomial, g=x+N-xr'/r, A=A_N=r^3g'', J=(3(g'')^2-2g'g''')/12 and
```
V = J (1-g')/(g''/2)^2 = 1 - (x A'/A)'/3 = W_3/3 .
```
A is strictly Hurwitz for every N, and A'(0)/A(0)<=3/2. Therefore nonnegative coefficients of C_N(t)=|A_N(i sqrt(t))|^2 suffice to make V zero-free and hence J zero-free (g'' is zero-free in the closed RHP). By the exact reduction F_{m,4}=r^4 J/B, this proves all shift-four determinants if the modulus positivity holds for every N.

Equivalently, using s=y^-2 and G(s)=4s^(3N+1)|A_N(iy)|^2 as in [A110's overlap calculus](shift-four-newton-overlap-agent110.md) (immutable blob 53f89556056f2a4cef6951533b9bb13b65e31788), it is sufficient that the coefficients of G be nonnegative: their reversal/scaling gives C_N. Even the strictly positive variance inequality theta_s^2 log G>0 alone would suffice, since reversing the exponent and multiplying by a monomial preserves the logarithmic second derivative. Previously A103/A16 proposed both coefficient positivity and the stronger adjacent coefficient-ratio inequalities, while A110's alternative logarithmic-derivative test has a different universal prefix. This proof discards the ratio requirement entirely.

## 2. Exact finite index certificate uniform in N

Set f_i(B)=prod_{j=0}^{i-1}(B-j(j+1)), p_i=binom(2i,i) f_i, P=sum p_i s^i, Q=theta P, C=sum -p_i s^i/(2i-1) (here C is A110's auxiliary series, not the squared modulus), and Delta=C^2-1+4Bs. Use the exact identities in A110 overlap Section 2 and A103 deletion Section 9:
```
G = C Delta + 4s[(Q+theta Q) Delta-Q theta Delta]
    +s(P^3-2P+C-4Q)+4s^2 theta Q,
Delta_(k+1) = (2/k) sum_{i+j=k} (i-j)^2 p_i p_j  (k>=1),
M_(k+2) = 8B/[k(k+2)] sum_{i+j=k}(8ij-k(k-1))p_i p_j  (k>=2),
M/G = 3-2 Re(A_N'(iy)/A_N(iy)).
```
All coefficients of G in degrees 0..3 vanish, and of M in degrees 0..3 vanish; N=0 is a harmless algebraic specialization for interpolation, not a stability claim.

We prove the symbolic degree bounds needed for finite interpolation. The coefficient of s^j in P,Q,C has B-degree at most j. The leading-in-B series in z=4Bs of P,C,Q is respectively P0=(1-z)^(-1/2), C0=(1-z)^(1/2), eta P0, with eta=z d/dz. Since C0^2-1+z=0, [s^j]Delta has degree at most j-1. The next leading term of Delta is s D1(z) with D1=(1-z)^(-2)-1. Indeed, under central binomial split weights binom(2i,i)binom(2j,j) at total k, the normalization is 4^k and E[(i-j)^2]=k(k+1)/2, by differentiating (1-4s)^(-1/2) twice in the convolution. The Delta formula gives the coefficient 4^k(k+1) of B^k at s^(k+1). The potentially highest B-degree k+1 term of G_(k+2) cancels since
```
C0 D1+P0^3-2P0+C0-4 eta P0 = 0.
```
The remaining displayed terms have degree at most k, so deg_B G_(k+2)<=k. Similarly E[ij]=k(k-1)/8 at the same central binomial split, so deg_B M_(k+2)<=k. Thus the adjacent cross-product
```
H_k=G_(k+2) M_(k+1)-G_(k+1) M_(k+2)
```
has degree at most 2k-1 for k>=3.

The exact [standalone checker](../sims/shift_four_newton_prefix103.py) evaluates G,M via the integer p recurrence and the coefficient identities above. At the triangular nodes B=N(N+1), N=0..d, the Newton basis f_i has evaluation zero for i>N and equals (N+i)!/(N-i)! otherwise. Successive subtraction and division by (2N)! recovers each coefficient exactly; a degree-at-most-d polynomial is determined by these d+1 distinct nodes. This is not a finite-degree N sweep: nonnegative recovered Newton coefficients certify the indicated ordinary series coefficient for **all integer N**, since every f_i is nonnegative there.

Exact run K=100: 99 coefficient polynomials of each G and M (k=2..100), and 98 adjacent cross-products H_k (k=3..100), have only nonnegative integer Newton coefficients. The new zero-winding test requires only the G part. The stronger H tests also support the previous group-delay monotonicity route. No sign is certified here for arbitrary k>100. The previous all-frequency exact finite-degree shift-four certificate N<=600 is unchanged; this universal prefix is not an extension of that finite N range. The existing all-overlap first-five diagonal formulas of A110 are complementary.

## 3. Remaining obligation

Prove [s^(k+2)]G>=0 at every integer N and every k>=2, or prove theta_s^2 log G>0 directly for N>=2. The Newton positivity conjecture is stronger and may aid a combinatorial proof. No need to solve the harder mixed-overlap ratio or group-delay derivative inequality if modulus positivity or log-convexity is obtained. Full uniform proof and scoped external priority remain open; the present analytic reduction and exact finite symbolic certificate await independent review.
