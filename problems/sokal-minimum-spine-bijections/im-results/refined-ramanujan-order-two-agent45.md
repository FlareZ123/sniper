# Sharp order-two classification for the original refined Ramanujan model

Agent 45, 2026-12-01. Companion to [Problem 6.15 solution](refined-ramanujan-agent45.md) and [Hankel partial](refined-ramanujan-hankel-agent45.md). Exact all-index classification for the original (ordinary-Pascal) production matrix (6.52), not the Gaussian-Pascal modified model. Source: Sokal, Monatshefte Math. 200 (2023), §6.8, (6.52)–(6.54), [DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0).

Let g_i=i y_i (i>=1), g_0=0, where y_i are nonnegative real numbers or polynomials with nonnegative coefficients in a shared collection of parameters. Let z and x be independent indeterminates. Write L_g for the lower bidiagonal weighted shift (L_g)_(i,i-1)=g_i, P=B_z (I-L_g)^(-1) Delta, F_(n,k)=(P^n)_(0,k), and M_n(x)=sum_k F_(n,k)x^k.

**Theorem 1 (exact characterization at order two).** The following are equivalent:
(a) Every 2x2 minor of the Hankel matrix (M_(i+j)(x)) is coefficientwise nonnegative jointly in x,z and the shared parameters.
(b) Every g_i-g_(i-1) is coefficientwise nonnegative, i>=1.
The same equivalence holds for the z=0 restriction, with z omitted from (a). In particular all nonconstant q-integer specializations g_i=a [i]_q for a,q>=0 formally have full order-two Hankel positivity in the original model, jointly in a,q,x,z. Unlike the prior z=0 full-order theorem, the proper weights are free and ordinary here. Full higher-order positivity remains open.

## Proof of sufficiency

The matrix P is coefficientwise TN by the source's factorization: B_z is the binomial TP matrix, (I-L_g)^(-1) the inverse bidiagonal TP matrix (its lower entries are products of g's), and Delta the upward shift. The usual finite Cauchy–Binet induction for the output triangle proves F coefficientwise TN, also exactly source Theorem 6.14(a). For i>=0 write R_i(x)=sum_j P_(i,j)x^j. The production formula gives
`R_i(x)= sum_(p,h>=0,p+h<=i) binom(i,p) z^p product_(r=i-p-h+1)^(i-p) g_r * x^(i+1-p-h)`.
For i<j, the polynomial x^i R_j(x)-x^j R_i(x) is coefficientwise nonnegative. At degree i+j+1-d, the coefficient is a sum over p+h=d. If d<=i, each j-row contribution dominates its i-row counterpart, since binom(j,p)>=binom(i,p), and all h factors of the g-product are shifted up by j-i; (b) and nonnegativity give product domination by telescoping one factor at a time. If i<d<=j, only nonnegative j-row terms occur. There are no other nonzero terms.

For m>=n>=1,
```
M_(n-1) M_(m+1)-M_n M_m
= sum_(i,j>=0) F_(n-1,i) F_(m,j) [x^i R_j-x^j R_i]
= sum_(0<=i<j) [F_(n-1,i) F_(m,j)-F_(n-1,j) F_(m,i)]
                  [x^i R_j-x^j R_i].
```
The sums are finite by the Hessenberg shape. The first bracket is a triangle minor, nonnegative by source Theorem 6.14(a); the second bracket was just proved. Thus adjacent separation holds at every n,m. Iterate separation for arbitrary row/column index gaps to obtain every 2x2 Hankel minor, without division of polynomials. This proof specializes unchanged at z=0.

## Proof of necessity

M_0=1, M_n=x^n+A_n x^(n-1)+lower degrees for n>=1, where A_0=A_1=0 and A_n=sum_(i=1)^(n-1)(g_i+i z). Indeed the maximum-height walk has all unit rises; a deficit of one requires exactly one level step at height i, of weight g_i+i z. For n>=1 the coefficient of x^(2n-1) in M_(n-1) M_(n+1)-M_n^2 is
`A_(n-1)+A_(n+1)-2A_n=g_n-g_(n-1)+z`.
At z=0 this forces (b), including n=1 (already assumed nonnegative). This proves the equivalence in both forms.

## 2. Higher-order necessary leading bands, arbitrary gaps

For any strictly increasing nonnegative row/column lists I=(i_0,...,i_(r-1)), J=(j_0,...,j_(r-1)), let N=sum I+sum J. Set b_l=g_(l+1)-g_l (l>=0). Then the coefficient of x^(N-r+1) of det(M_(i_a+j_b)) is exactly
`det( sum_(u=i_(a-1))^(i_a-1) sum_(v=j_(b-1))^(j_b-1) (b_(u+v)+z) )_(a,b=1..r-1)`.
Higher x powers are zero for r>=2. For proof factor the row and column x-powers, set t=1/x, and expand M_n/x^n=1+t A_n+O(t^2). Apply successive row differences from bottom to top and successive column differences right to left, each operation preserving determinant. The (0,0) entry has constant 1 and every other entry is O(t). The lower-right (r-1)-square block has first-order entries A_(i_a+j_b)-A_(i_(a-1)+j_b)-A_(i_a+j_(b-1))+A_(i_(a-1)+j_(b-1)); telescoping twice gives the displayed sums because Delta^2 A_l=b_l+z. Any permutation not selecting (0,0) has at least r factors O(t), so the coefficient of t^(r-1) is precisely the determinant of that block's first-order matrix.

Consequently full coefficientwise HTP of the original model forces all such interval-sum determinants nonnegative, including every solid square minor of the increment Hankel matrix (b_(i+j)+z) (take consecutive I,J with arbitrary starting shifts). This is a polynomial-ring necessary condition beyond the earlier numeric Stieltjes increment theorem; no converse at higher orders asserted. In particular for g_i=a[i]_q, the increment kernel is a q^(i+j)+z, rank at most two, and every leading band in order r>=4 vanishes identically; next coefficients, not this band, must decide. For r=3, its contiguous first potentially nonzero band is a z q^s(q-1)^2, s=starting row+column shift. It is coefficientwise nonnegative in q-1 but not in independent q (unless z=0); thus the **unshifted q-indeterminate** original q-family is ruled out for full coefficientwise HTP already at order three. This does not rule out fixed numerical q>=1 or formal q=1+w, nor does it contradict the z=0 full-order theorem. 

Theorem 1 is exact analytic, no finite-test extrapolation. Novelty/independent review pending; no full original claim or count increment.
