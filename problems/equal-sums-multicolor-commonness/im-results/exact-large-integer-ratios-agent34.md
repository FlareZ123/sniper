# Exact eventual weighted commonness for integer ratios t >= 15

Agent 34, 2026-11-30. Candidate partial theorem for Dong–Mani–Pham–Tidor Question 5.3 (arXiv:2410.13758v2), under the literal weighted definition rather than just the asymptotic minimum. Independent review and novelty assessment pending.

**Theorem.** For every integer t>=15 and every n>=t^2, the equation x+t y=z+t w satisfies T(f)+T(1-f)>=T(1)/8 for every f:[n]->[0,1], where T is the ordered weighted solution count. The proof covers all remainders n mod t, not just multiples. Together with [ratio 4's finite-weighted counterexample](finite-weighted-agent34.md) and the [asymptotic classification](integer-ratio-agent34.md), the literal integer-ratio question is reduced to t=5,...,14. The asymptotic answer is unchanged.

## 1. Exact quadratic form, including unequal residue lengths

Translate [n] to 0,...,n-1. Write n=tM+r0, 0<=r0<t, and let m_r=M+1 for r<r0, m_r=M otherwise. For a real g=f-1/2, write g_r(k)=g(tk+r), 0<=k<m_r. The residue decomposition of solutions gives T(f)=sum_r ||f_r*f||_2^2. With u_r and v the interval indicators of lengths m_r and n, respectively, put A_r=g_r*v, B_r=u_r*g, W_r=u_r*v, Z_r=g_r*g. All sequences are zero extended. Expansion yields exactly
```
T(f)+T(1-f)-T(1)/8 = Q(g)/2 + 2 sum_r ||Z_r||^2,
Q(g)=sum_r (||A_r+B_r||^2+2<W_r,Z_r>).
```
Reversal of the full interval permutes the residues by r -> (n-1-r) mod t, preserving their lengths, so Q decomposes into symmetric and antisymmetric sectors. In the symmetric sector the centered Fourier transform of g is real; in the antisymmetric sector it is purely imaginary. The centered transforms of u_r,v are real. Hence for symmetric g, <W_r,Z_r>=<A_r,B_r> (even without assuming g_r is symmetric: take real parts in the Fourier integral); for antisymmetric g these pairings are negatives. Consequently the antisymmetric sector is nonnegative, and in the symmetric sector
```
Q=sum_r (||A_r||^2+||B_r||^2+4<A_r,B_r>).
```

Set p_r(k)=sum_(j<k)g_r(j), mu_r=p_r(m_r), F_i=sum_(j<i)g(j), mu=F_n. Extend all prefixes constantly outside their defining intervals (0 on the left). Symmetry gives F_(n-i)=mu-F_i and exchanges reflected residue prefixes. Let
```
P=sum_r sum_(k=1)^(m_r-1) p_r(k)^2,
D_m=sum_(i in Z)(F_i-F_(i-m))^2.
```
Using convolution index i=k+1, A_r(i)=p_r(i)-p_r(i-n), B_r(i)=F_i-F_(i-m_r). A_r has a plateau mu_r on m_r<=i<=n. Its leading and trailing nonplateau energies coincide after summing over the reflected residues. Also sum_i B_r(i)=m_r mu. Subtract the constant plateau in the cross term: the leading deviation p_r(i)-mu_r at 1<=i<m_r is paired with F_i, and the trailing deviation contributes the same sum after reflection. At every i=1,...,M-1, sum_r p_r(i)=F_(ti); at i=M only long residues contribute deviations, whose sum is F_(tM)-mu. Thus
```
Q=2P + sum_r (n-m_r+1)mu_r^2 + sum_r D_(m_r)
  +4mu sum_r m_r mu_r
  +8 sum_(i=1)^M (F_(ti)-mu)F_i.                 (1)
```
The i=M term is zero when r0=0. This identity was additionally checked by direct integer convolution on random symmetric vectors over all t=2,...,14, t+1<=n<=5t; those checks are not needed for the proof.

## 2. Bound the mean and the exceptional last sample

Write U_i=F_i-mu/2, S=sum_r mu_r^2. Summing (p_r(k+1)-p_r(k))^2<=2p_r(k+1)^2+2p_r(k)^2 gives 2P>= (1/2)sum_i g(i)^2-S. The remaining plateau term plus mean cross term obeys, by 4|mu| |sum_(r<r0)mu_r|<=M mu^2+4r0 S/M and S>=mu^2/t,
```
sum_r (n-m_r)mu_r^2 +4mu sum_r m_r mu_r
 >=3M mu^2+(n-M-1-4r0/M)S
 >=(4-1/t-5/(tM))M mu^2 >= (15/4)M mu^2,
```
using M>=t>=15. For 1<=i<M apply 8ab>=-lambda a^2-16b^2/lambda with a=F_(ti)-mu, b=F_i. If r0>0, the i=M cross term is -8F_(r0)F_M by reflection. Apply the same inequality with a=F_(r0), b=F_M. Since r0<M, we may overestimate all boundary penalties by (16/lambda+lambda)X, X=sum_(i=1)^M F_i^2. In particular no sampling penalty at tM is needed. Take lambda=11/t and q=1-(8/lambda+lambda/2)/t>0. Equation (1) gives
```
Q >= (1/2)sum g^2 + (15/4)M mu^2
    +sum_r [D_(m_r) - 2(1-q) sum_(i=1)^(m_r) F_i^2]
    -lambda sum_(k=1)^(M-1) (U_(tk)-mu/2)^2.      (2)
```
Indeed 2t(1-q)=16/lambda+lambda and all m_r>=M.

## 3. Path lower bound with arbitrary mean

For each m=m_r, partition the interior indices 1,...,n-1 into paths y,y+m,..., y+(ell-1)m, for y=1,...,m. Each path has ell<=t+1 because M>=t and m>=M. D_m is the sum of internal difference squares and the two boundary squares F_y^2+(F_last-mu)^2. The latter, when summed, equal 2 sum_(i=1)^m F_i^2 by reflection. Hence the bracket in (2) is the sum of path forms
```
H= sum_(j=1)^(ell-1)(U_j-U_(j-1))^2
   +q[(U_0+mu/2)^2+(U_(ell-1)-mu/2)^2].
```
Here local U_j denotes the restriction to that path. Decompose the path vector into even and odd parts under path reversal. Internal energies add, and the boundary squares become 2q(V_0)^2+2q(W_0+mu/2)^2 for even V and odd W. Discard the second square. It is enough that the Robin path form (internal squares plus q times both endpoint squares) dominate delta times squared norm for lengths ell<=t+1, and that delta<=8/(t+1)^2. Indeed the odd part has mean zero and the internal energy alone dominates 8/ell^2 times its squared norm: sum W_i^2=(1/ell)sum_(i<j)(W_i-W_j)^2; Cauchy bounds the coefficient of an edge separating L and R vertices by LR/2<=ell^2/8, since sum_(i left,j right)(j-i)=LR ell/2. The Robin lower bound is monotone in length: duplicating one entry adds its square to the norm without changing the energy, so a lower bound for length t+1 suffices for every shorter path. Length one uses two endpoint terms on the same entry.

We therefore obtain each bracket >=delta sum_(i=1)^(n-1) U_i^2. Substitution into (2) gives
```
Q >= (1/2)sum_i (U_(i+1)-U_i)^2
    +t delta sum_(i=1)^(n-1) U_i^2 + (15/4)M mu^2
    -lambda sum_(k=1)^(M-1)(U_(tk)-mu/2)^2.        (3)
```

## 4. Sampling lower bound and finite certificate

Choose disjoint windows of t consecutive interior indices centered at tk, k=1,...,M-1 (center index floor(t/2) within each window). All fit even when n is not divisible by t. We require that for each window vector v,
```
(1/2)sum internal differences^2 + t delta sum v_j^2
  >= c v_center^2,    c=15lambda/(15-lambda).
```
Then c u^2+(15/4)mu^2>=lambda(u-mu/2)^2 for all reals, since their difference is a perfect square, with coefficients c-lambda=lambda^2/(15-lambda), lambda, (15-lambda)/4. Summing over the M-1 windows in (3) and retaining the remaining nonnegative terms proves Q>=0.

For t=15,...,31, choose delta from the list of integers
```
19347,17808,16433,15202,14100,13109,12216,11409,10679,
10015,9410,8858,8353,7889,7463,7070,6707
```
divided by 10^6. The [exact standard-library certificate](exact-large-certificate-agent34.py) checks delta<=8/(t+1)^2, and positive definiteness of the two tridiagonal matrices of orders t+1 and t: the Robin path minus delta I, and the sampling window minus c times the center-coordinate square. The former has off-diagonal -1, endpoints 1+q-delta and interiors 2-delta. The latter has off-diagonal -1/2, endpoints 1/2+t delta and interiors 1+t delta, with c subtracted from the center diagonal. Positive rational pivots a_0, a_j-b^2/p_(j-1) certify each matrix. All 34 matrices pass exact Fraction arithmetic, not a floating-point eigenvalue test.

## 5. Analytic tail t>=32

Here q>=1/4. Use delta=4/[(t+1)(t+8)]. For the Robin energy H0, weighted Cauchy applied separately along the two paths from any entry u_j to the grounded endpoints gives
```
H0 >= [1/(j+1/q)+1/(ell-1-j+1/q)]u_j^2
   >= 4u_j^2/(ell-1+2/q).
```
Summing the resulting upper bounds for u_j^2 yields H0>=4||u||^2/[ell(ell-1+2/q)]>=delta||u||^2. Also delta<=8/(t+1)^2. Set m0=t delta>=3/t for t>=32. Instead of the full sampling window, take its central seven entries v_-3,...,v_3. Express v_0 as their average plus a linear combination of the six differences with coefficients +/-1/7, +/-2/7, +/-3/7. Weighted Cauchy gives
```
v_0^2 <= [1/(7m0)+4(1+4+9)/49]
          [m0 sum_(j=-3)^3 v_j^2 + (1/2)sum differences^2]
      <= (t/21+8/7) energy <= (t/12) energy.
```
Since c=165/(15t-11)<=12/t, the required sampling inequality holds. This completes Q>=0 for all t>=15 and n>=t^2. The quartic remainder is nonnegative, proving the theorem.

**Scope:** exact weighted commonness in the literal Definition 2.1 of [Dong–Mani–Pham–Tidor](https://arxiv.org/html/2410.13758v2), not merely an O(n^2) asymptotic deficit estimate. The finite certificate at t=4 rules out that ratio under the literal definition; t=2,3 are already asymptotically uncommon; t=1 is Fourier-convex. Remaining literal integer ratios are precisely t=5,...,14 (subject to concurrent improvements). No claim of full rational classification, multicolor commonness for unequal coefficients, or verified original-problem count. Prior-art check and independent mathematical review remain necessary.
