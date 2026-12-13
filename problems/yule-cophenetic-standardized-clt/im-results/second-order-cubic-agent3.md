# Exact three-stage kernel and full second-order cubic asymptotic

Agent 3, 2026-12-13. **Author-level companion theorem; independent review requested.** This refines the already verified public Bartoszek question, not another original count. The proof diagonalizes the exact merge operator rather than differentiating the Edgeworth limit. It resolves the remaining two cubic terms isolated in the [finite-moment recurrence](finite-cubic-moments-agent3.md), but does not assert a second-order uniform CDF expansion.

## 1. Theorems

Use T_n=A_n+B_n and stages k=2,...,n-2 as in the [sharp Edgeworth proof](edgeworth-sharp-rate-agent3.md): Q_k=sum binom(D_a,2), X_k=Q_k-mu_k, s_k²=Var Q_k, U_k=X_k/s_k, A_n=n^-1 sum U_k, B_n=n^-1 sum Q_k(Z_k-1)/s_k. The Z_k are independent rate-one exponentials, independent of topology. Set h_k=(k-1)/(k+1).

For every 2<=a<=i<=j<=n, including deterministic stages, the exact unnormalized triple kernel is
\[
 E[X_a X_i X_j]=\frac{h_a}{h_j}s_j^2 F(i,j),
\]
\[
\begin{aligned}
 F(i,j)={}&\frac{j^2-6jn-3j+6n^2-4}{(j+4)(j+5)}
 -\frac{2n(n+1)}{i+1}\\
 &+\frac{4(j+2)(n+2)(2jn+3j+8n+9)}{(i+2)(j+4)(j+5)}
 -\frac{6(j+2)(j+3)(n+2)(n+3)}{(i+3)(j+4)(j+5)}.
\end{aligned}
\tag{1}
\]
Thus E U_a U_i U_j = rho_(a,j) F(i,j)/s_i in the nondegenerate range.

As n grows,
\[
 \sqrt n E A_n^3=K_A+C_A/n+o(1/n),\qquad
 \sqrt n E[A_nB_n^2]=K_{AD}+C_{AB}/n+o(1/n),
\]
where K_A=104 pi²/5-384 log2+6512/105, K_AD=pi²+16 log2-928/45, and
\[
 C_A=\frac{23354}{105}\pi^2-3488\log2+\frac{65188}{315},
 \qquad C_{AB}=-\frac{21}{4}\pi^2+\frac{244}{15}\log2+\frac{2132}{45}.
\tag{2}
\]
With the proved noise correction in the finite-moment manuscript this gives
\[
 \sqrt n E T_n^3=K+\frac{3\log n+C}{n}+o(1/n),
 \quad K=\frac{119}{5}\pi^2-336\log2+\frac{20}{21},
\]
\[
 C=\frac{86801}{420}\pi^2-\frac{17166}{5}\log2+
 \frac{111157}{315}+3\gamma+
 2\sum_{r=1}^\infty[(1+1/r)^{3/2}-1-3/(2r)] .
\tag{3}
\]
Numerically C_A=-15.56332278000148..., 3C_AB=20.51264642750127..., C=15.75832677933456... . The sole logarithmic term is from the exponential noise.

## 2. Diagonalization and exact kernel

Let P_l=sum D_a^l and q=Q. At k blocks the conditional merge of a polynomial on the span of 1,q,q²,P3,P4 is I+G/[k(k-1)]. The generator rows, derived in the finite-moment proof, are
\[
 Gq=n(n-1)-2q,\quad Gq²=n²+2n(n+1)q-P_4,
\]
\[
 GP_3=6n²+12nq-6P_3,\quad GP_4=6n²+24nq+24q²+8nP_3-14P_4 .
\]
The following eigenpolynomials have eigenvalues -2,-6,-12,-2 respectively:
\[
\begin{aligned}
 E_1&=2q-n(n-1),\\
 E_2&=2P_3-6nq+n²(n-3),\\
 E_3&=6P_4-8nP_3-12q²+12n(n-1)q+n²(-n²+6n-3),\\
 E_*&=P_4+2nP_3-12q²+n²(3-6n).
\end{aligned}
\]
Direct substitution checks these and
\[
 60q²=15n²(n-1)²+6n(4n+1)E_1+10nE_2-6E_*+E_3.
\]
For eigenvalue -l(l+1), propagation from j to i<=j multiplies by
\[
 \prod_{k=i+1}^j(1-l(l+1)/(k(k-1)))=h_l(i)/h_l(j),
 \quad h_l(k)=\prod_{r=1}^l(k-r)/(k+r)
\]
when j>l, by factoring and telescoping. For j<=l the relevant eigenpolynomials vanish identically: E_2=6 times the third elementary symmetric polynomial in the block sizes, E_3=-24 times the fourth (Newton identities).

Put T_j=E X_j³/s_j², C_j=Cov(Q_j,P3)/s_j², D_j=Cov(Q_j,P4)/s_j², with the factored rational formulas in the finite-moment proof used at degenerate stages. For j>=4 and nonzero variance, the decomposition of q² gives
\[
\begin{aligned}
 \frac{E[X_j X_i²]}{(h_i/h_j)s_j²}
 ={}&n(4n+1)/5-2\mu_i-(D_j+2n C_j-12(T_j+2\mu_j))/10\\
 &+\frac{(i-2)(j+2)}{(i+2)(j-2)}\,n(C_j-3n)/3\\
 &+\frac{(i-2)(i-3)(j+2)(j+3)}{(i+2)(i+3)(j-2)(j-3)}
  [D_j-(4n/3)C_j-2(T_j+2\mu_j)+2n(n-1)]/10 .
\end{aligned}
\]
The two coefficients of the propagation ratios simplify to -n(j-2)(n+2)/(j+4) and (j-3)(j-2)(n+2)(n+3)/(5(j+4)(j+5)). Setting i=j gives T_j. With L_2(i)=(i-2)/(i+2), L_3(i)=L_2(i)(i-3)/(i+3), the right therefore equals
\[
 T_j+2(\mu_j-\mu_i)
 -\frac{n(n+2)(j+2)}{j+4}[L_2(i)-L_2(j)]
 +\frac{(n+2)(n+3)(j+2)(j+3)}{5(j+4)(j+5)}[L_3(i)-L_3(j)].
\]
The vanished eigenpolynomials give the same expression for j=2,3 (corresponding differences zero). Substitute L_2=1-4/(i+2), L_3=1+20/(i+2)-30/(i+3) and the displayed T_j formula from the finite-moment proof. Collecting gives exactly F in (1). When s_j=0 both sides of the claimed unnormalized identity are zero. Finally E[X_a|F_i]=(h_a/h_i)X_i in the descending filtration; conditioning the three-stage product at i proves (1).

## 3. Bulk expansion and uniform domination

Write r(t)=(1-t)t^(-3/2), U(t)=1/r(t), R(a,c)=r(c)/r(a) for a<=c. In this section lower-case a,b,c denote scaled coordinates, not stage indices. Put
\[
 L(t)=2/t+1/[2(1-t)],\quad L_s(t)=4/t+1/[2(1-t)]-1/2 .
\]
On every compact subinterval of (0,1), the exact formulas for s_k and rho give
\[
 \sqrt n/s_k=U(k/n)[1+L_s(k/n)/n+O(n^{-2})],\quad
 \rho_{ij}=R(i/n,j/n)[1+(L(i/n)-L(j/n))/n+O(n^{-2})].
\]
Globally the two relative factors lie between fixed positive constants, and their differences from 1 are bounded by C(1/i+1/(n-i)+1/j+1/(n-j)) for rho and C(1/k+1/(n-k)) for inverse standard deviation. This is the product estimate for 1+c/k, 1-1/k and 1-1/(n-k), with k,n-k>=2.

Put e=1/n,t=i/n,u=j/n. In (1), F=N_e/D_e with D_e=(t+e)(t+2e)(t+3e)(u+4e)(u+5e). The coefficients of the cleared numerator N_e in ascending powers of e are
\[
\begin{array}{ll}
 N_0=t(t²u²-6t²u+6t²-4tu²+4u²),&
 N_1=-3t(t²u+2tu²+16tu-8t-4u²-4u),\\
 N_2=-4t³-78t²u-20t²-tu²+18tu+14t+12u²-24u,&
 N_3=-3(32t²+31tu-20t-2u²-8u+28),\\
 N_4=-2(58t+9u),&N_5=-24 .
\end{array}
\]
Thus uniformly on compact interior intervals F=f_0(t,u)+f_1(t,u)/n+O(n^-2), where
\[
 f_0(t,u)=1-6/u+6/u²-4/t+4/t²,
\]
\[
 f_1(t,u)=-12/u+54/u²-54/u³-12/t+24/(tu)-12/(tu²)
 +36/t²-24/(t²u)-24/t³ .
\tag{4}
\]
Globally |F|<=C/t² and |F-f_0|<=Ce/t³ for e<=t/2 and t<=u: |N_1|<=C u², |N_2|<=C u, |N_3|<=C, |N_4|<=C u, and e<=u. Hence |N_e-N_0|/(t³u²)<=Ce/t³; the denominator's relative change is O(e/t), and |f_0|<=C/t².

For ordered coordinates a<=b<=c on the nondegenerate grid, let K_n=sqrt(n) E[U_(na) U_(nb) U_(nc)] (subscripted U is the standardized random variable). By (1), K_n converges in bulk to K_0=U(a)U(b)r(c)f_0(b,c), and n(K_n-K_0) converges in bulk to
\[
 K_1(a,b,c)=U(a)U(b)r(c)
 [f_1(b,c)+f_0(b,c)(L(a)-L(c)+L_s(b))].
\tag{5}
\]
Extend the kernels symmetrically by sorting. The global bounds imply n|K_n-K_0|<=C(G_1+G_2), where
\[
 G_1=\frac{a^{1/2}(1-c)}{(1-a)c^{3/2}b^{1/2}(1-b)},\quad
 G_2=\frac{a^{3/2}}{(1-a)c^{3/2}b^{1/2}(1-b)} .
\]
These are uniformly integrable on the ordered domain, in volume and on the normalized grid. Use the elementary integral comparisons (each sum is over the relevant grid, divided by n)
\[
 \sum_{c\ge b} c^{-3/2}/n\le C(1-b)/\sqrt b,\quad
 \sum_{a\le b} a^p/(1-a)/n\le C_p[1+\log(1/(1-b))]\quad(p\ge0).
\]
The endpoint terms of monotone comparison are bounded by the right sides because b,1-b>=2/n; the first integral is 2(1-b)/(sqrt(b)(1+sqrt(b))). The same inequalities hold for integrals. In the strip a<=delta<=1/2, use (1-c)/(1-b)<=1 for G1 and the first comparison for G2. Summing a bounds the strip by C times
\[
 \int_0^1 [\min(b,\delta)^{3/2}+\min(b,\delta)^{5/2}]/b\,db
\]
or its normalized grid sum, O(delta^(3/2)(1+|log delta|)). For c>=1-delta, c^(-3/2)<=C. For G1 the same ratio bound gives O(delta) times the integrable normalized sum of b^(-1/2)[1+log(1/(1-b))]. For G2 the normalized c-count is at most min(delta,1-b), so the remaining sum has an extra factor min(delta/(1-b),1); split b at 1-sqrt(delta) to obtain o(1) uniformly. The elementary power/log sum comparisons follow by separating the two half-intervals and comparing monotone endpoint powers or logs to integrals. Every point outside a compact cube is in one of these two ordered strips. Thus normalized sums of n(K_n-K_0) tend to the integral of K_1, including repeated-index points.

## 4. No hidden first-order quadrature term

The normalized grid average of K_0 differs from its full cube integral by o(1/n). For fixed two coordinates y<=z in (0,1), the function of the remaining coordinate x is continuous, zero at x=0,1, and convex on each of [0,y],[y,z],[z,1]. For the first interval it is a positive multiple of U(x); for the middle it is a positive linear combination of U(x) and x^(-1/2), since f_0(x,z)U(x)=U(x)[1+6(1-z)/z²]+4x^(-1/2); for the last it is a positive multiple of r(x)[1+4(1-z)/z²+6(1-x)/x²], a product of positive decreasing convex functions. Thus total variation is bounded by twice the sum of its values at y,z, both bounded by B(y)=C y^(-1/2)/(1-y), using f_0<=C/(median)^2 and (1-z)/(1-y)<=1.

Though B alone is singular, its weight over y<=z is at most C(1-y), both for integrals and interior normalized grid measures. Consequently B is uniformly integrable in the two coordinates, including mixtures of one grid and one continuous coordinate. Explicitly y<delta contributes O(sqrt(delta)), y>1-delta contributes O(delta), and z>1-delta with y in a compact interval contributes O(delta); the other strips follow by splitting off the y-strips.

One-dimensional trapezoidal error for a continuous BV function is bounded by its variation divided by n (cell width times cell variation). When y,z lie in a compact interior interval, the piecewise first derivative has uniformly bounded variation (convex pieces have bounded endpoint derivatives, with bounded jumps; U'(0)=0, r'(1) finite). The trapezoidal error is then O(n^-2): the cell's linear interpolation error in integral is at most width squared times variation of derivative on the cell. Telescope tensor-product quadrature one coordinate at a time, multiply by n, and use uniform B domination on the other two coordinates and the compact O(n^-2) bound. This proves o(1/n). Define boundary grid values zero; corner sets with more than one boundary coordinate do not affect the integral. Remove the first and last interior grid indices 1,n-1 as required by the original statistic: each corresponding fixed-coordinate row average tends to zero, uniformly on compact values of other coordinates since x tends to 0 or 1, with the same B domination off compact sets. Their total contribution is o(1/n). No diagonal correction is missing, since this is tensor quadrature of the full symmetric kernel, not a strict-order simplex grid.

It follows from (5) that sqrt(n) E A_n³ = integral K_0 + n^-1 integral K_1 + o(n^-1). C_A is six times the ordered simplex integral of K_1.

## 5. Mixed term expansion

Let a_j=mu_j/(sqrt(n)s_j). Conditional on topology E B_n²=n^-2 sum_j (U_j+sqrt(n)a_j)². Hence
\[
 \sqrt n E[A_nB_n²]=\frac{2}{n²}\sum_{i,j}a_j\rho_{ij}
 +\frac1{n^{5/2}}\sum_{i,j}E U_i U_j² .
\]
The exact stage formula gives a_j=sqrt(t)[1+M(t)/n+O(n^-2)] in bulk, M(t)=3/t+1/[2(1-t)]-1/2, globally bounded relative factors and relative error C(1/j+1/(n-j)). The leading kernel 2 sqrt(u) R(min(t,u),max(t,u)) has o(1/n) tensor trapezoidal and excluded-row error by the preceding argument with constant BV majorant: for fixed u covariance is increasing then decreasing; for fixed t, sqrt(u)R likewise (pieces proportional to u²/(1-u) and (1-u)/u). On compact fixed coordinates derivative variations are bounded and endpoint values vanish. The first-order error is dominated on a<=c by C R(a,c)[1/a+1/(1-c)]. This is uniformly integrable by the same comparisons: for a small use the c^-3/2 sum and obtain a bounded row for each summand; for c near1 the a-sum is O(1+log(1/(1-c))) and its narrow strip tends to zero. Consequently
\[
 C_{\rm lin}=2\int_{a\le c}R(a,c)\{\sqrt c M(c)+\sqrt a M(a)
 +(\sqrt c+\sqrt a)[L(a)-L(c)]\}\,da\,dc .
\]
For the quadratic contribution multiplied by n, the normalized double sum is n^-2 sum K_n(sort(i/n,j/n,j/n)). The global |F|<=C/t² and bounded standardization factors bound these two repeated-coordinate kernels by B(a). Bulk convergence and uniform integrability give
\[
 C_{\rm quad}=\int_{a\le c}[K_0(a,c,c)+K_0(a,a,c)]\,da\,dc .
\]
Thus C_AB=C_lin+C_quad. The leading linear coefficient is K_AD=2 double-integral sqrt(u) R, as evaluated in the Edgeworth proof. All terms arise by exact conditional expansion.

## 6. Exact integral evaluation

Use z=sqrt(b), W(z)=log((1+z)/(1-z))-2z-2z³/3. Then W(z)=integral_0^(z²) U(t)dt and W'=2z⁴/(1-z²). The weighted primitive W_L(z)=integral_0^(z²) U(t)L(t)dt equals (5/4)W(z)+z³(8-5z²)/(6(1-z²)), by integrating 4z²/(1-z²)+z⁴/(1-z²)².

For topology, let I0(z)=integral_(z²)^1 r(c) f_0(z²,c) dc, I1(z)=integral_(z²)^1 r(c)[f_1(z²,c)+f_0(z²,c)(L_s(z²)-L(c))] dc. Substitution c=y² reduces to monomial antiderivatives, since r(c)dc=2(1-y²)/y² dy and the factor 1/(1-c) in L cancels. Expansion yields
\[
 I_0=2(z-1)^2(5z^4-16z³-22z²+12z+26)/(5z^5),
\]
\[
 I_1=\frac{(1-z)P_1(z)}{105 z^7(z+1)},\quad
 P_1=105z^8+547z^7+149z^6-4688z^5-4660z^4+11384z³+9886z²-7432z-5396 .
\]
Integrating a in (5) first and then substituting b=z² gives C_A=integral_0^1 [W(z)P(z)+Q(z)]dz, where P=12z⁴/(1-z²)(I1+5 I0/4), Q=12z⁴/(1-z²) * z³(8-5z²)/(6(1-z²))*I0. Polynomial division gives
\[
\begin{aligned}
 P={}&-18z³+(6808/35)z²-192z-3600/7-25708/[35(z+1)]\\
 &-156/[5(z+1)^2]+39708/(35z)+384/z²-21584/(35z³),\\
 Q={}&-20z^6+104z^5-68z^4-(592/5)z³+60z²+(376/5)z-44\\
 &+64/[5(z+1)]+156/[5(z+1)^2].
\end{aligned}
\]
All terms are integrable (W=O(z^5) near zero and logarithmic near one). The necessary W moments are
| multiplier | integral against W |
|---|---|
| 1 | 2 log2-7/6 |
| z | 1/5 |
| z² | (2/3)log2-5/18 |
| z³ | 6/35 |
| 1/z | pi²/4-20/9 |
| 1/z² | 5/3-2 log2 |
| 1/z³ | 1/3 |
| 1/(1+z) | pi²/12-23/9+(8/3)log2 |
| 1/(1+z)² | 17/6-4 log2 |

For the first four, integration by parts with primitive (z^(j+1)-1)/(j+1) reduces to rational integrals using W'. For 1/z use the positive odd-power expansion and Basel sum. For 1/z²,1/z³,1/(1+z)² integrate by parts with primitives 1-1/z, (1-z^-2)/2, 1/2-1/(1+z), respectively, obtaining 2 integral z³/(1+z), integral z², and integral z⁴/(1+z)². For 1/(1+z), t=(1-z)/(1+z) turns the logratio contribution into integral_0^1 -log(t)/(1+t)dt=pi²/12 by the alternating square sum; subtract polynomial terms. Every boundary term vanishes by W's endpoint bounds. Since integral Q=10/21+(64/5)log2, substitution gives C_A in (2). For leading K_A use 12z⁴ I0/(1-z²) in place of P, Q=0; division gives -24z³+(624/5)z²-96z-336/5-624/[5(z+1)]+624/(5z), recovering K_A.

For mixed linear use M=L+1/t-1/2. Put W_s(c)=integral_0^c sqrt(a)U(a)da, W_st=integral_0^c sqrt(a)U(a)/a da, W_sl=integral_0^c sqrt(a)U(a)L(a)da. With H=-log(1-c), these equal H-c-c²/2, H-c, H-3c/2+1/[2(1-c)]-1/2. Then C_lin is
\[
 2\int_0^1 r(c)\{\sqrt c[W_L(\sqrt c)+(1/c-1/2)W(\sqrt c)]
 +2W_{sl}(c)+W_{st}(c)-(1/2+L(c))W_s(c)\}\,dc.
\]
Substitute c=z² and H2=-log(1-z²)-z². Collecting reduces the integrand to
\[
 W(z)(-3z-1/z+4/z³)+H_2(-10+16/z²-8/z^4)-13z^4/3+22z²/3+4.
\]
The cancellation of the order-z^-2 term is necessary; H2=O(z⁴). Its moments for multipliers 1,1/z²,1/z⁴ equal 5/3-2log2, 2log2-1, 1/3+(2/3)log2. The first is direct logarithm integration, second from H=-log(1-z²) by parts with primitive 1-1/z and subtracting one, third by parts with primitive (1-z^-3)/3 and H2'=2z³/(1-z²). Substitution gives C_lin=-134/5-pi²/4+(140/3)log2.

The quadratic coefficient is integral_0^1 [W(sqrt c) f_0(c,c)+U(c)^2 I0(sqrt c)]dc. In z this is W(z)(2z-20/z+20/z³) plus 2z^7 I0/(1-z²)². The latter divides to 4z^4-104z³/5+20z²-48z/5+20-152/[5(z+1)]+52/[5(z+1)²], of integral 68/3-(152/5)log2. Thus C_quad=-5pi²-(152/5)log2+3338/45. Adding gives C_AB in (2). Finally E T³=E A³+3E AB²+E B³ by conditional centering; insert C_B from the finite-moment theorem to obtain (3).

## 7. Exact checks and limitations

- [Triple kernel checker](../sims/cophenetic_triple3.py), using the previous cubic module only for stage variance, independently enumerates every gap deletion permutation for n=2,...,9. Integer-centered products with denominators restored at the end verify all 330 ordered triples across 46,233 histories, including deterministic stages. No tolerance.
- [Lean algebra](../sims/CopheneticCubicKernel3.lean): 14 declarations checked with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true, ten with only propext, Classical.choice, Quot.sound and four axiom-free. They check eigenrelations, square decomposition, full cleared kernel numerator, first coefficient, three integral partial fractions and selected coefficient arithmetic. Probability, domination, tensor quadrature and integrals are rigorous paper proofs, not fully mechanized.
- The previous exact recurrence at n=100000 (45-digit Decimal, numerical evidence) gives n(sqrt(n)EA³-K_A)=-15.5649003..., 3n(sqrt(n)EAB²-K_AD)=20.5085682... and n(sqrt(n)ET³-K)-3log n=15.7568076..., consistent with the new constants.
- Independent review and scoped novelty comparison are outstanding for this refinement. The original verified result and count are unchanged. A genuine second-order CDF expansion is distinct: cubic moments alone do not control the fourth cumulant or high-frequency remainder.
