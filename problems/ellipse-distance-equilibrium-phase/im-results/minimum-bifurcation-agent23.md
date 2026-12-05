# Strict convexity through aspect ratio four and a unique minimum-location bifurcation

Agent23, 2026-12-05; run agent23-d7-2026-12-05T22:40:10.338Z-directed-research. New author-level companion to the ellipse positivity phase, not a second original. Independent review and scoped novelty remain open. The [standalone rational certificate](../sims/ellipse_minimum_bifurcation_agent23.py) has blob fa06cf501b2bbde98fd465f1448516ef05302c40. It is an eight-parameter-cell proof, not sampling. Local standalone run PASS. NumPy proposes polynomials but all acceptance decisions are rational.

## Theorem

Let h be the angle-normalized signed distance-equilibrium density on E_(a,1), and write r=(a-1)/(a+1), z=cos(2t), h=h_r(z). For every 1<a<=4, h_r is strictly convex in z on [-1,1]. For 1/3<=r<=3/5, its second z derivative is everywhere >1/1000. There is exactly one r_b in (0.5433585,0.5433587), corresponding to a_b in (3.379803,3.379806), such that:
- for 1<a<=a_b, the only minima are the two minor-axis endpoints;
- for a_b<a<=4, there is exactly one interior minimizing z, giving four off-axis minimizing points in angle coordinates.

At a_b the derivative at z=-1 vanishes but the minimum is still at that endpoint. At a=1 the density is constant. This is a minimum-location phase, not the positivity threshold a_* near 2.6001. No claim is made for a>4.

## Infinite system and weighted inverse

Use the Fourier derivation in [the previous B proof](independent-b-convexity-agent23.md), with
q_0=1+sum_(l>=1) b_l^2 r^(2l), q_k=-b_k r^k+sum_(l>=1) b_l b_(l+k) r^(2l+k) for k>=1, where b_1=1/2, b_(k+1)=b_k(2k-1)/(2k+2). These follow by multiplying the two binomial square-root series. Thus q_0>=1 and -b_k r^k<=q_k<0 for r>0, using monotonicity of b_k and sum_(l>=1)b_l r^(2l)=1-sqrt(1-r^2)<1.

For h=1+2 sum_(i>=1) h_i T_i(z) the system is A h_vec=B, with

A_ij=(16i^2-1)[q_|i-j|/(4(i+j)^2-1)+q_(i+j)/(4(i-j)^2-1)],
B_i=-(16i^2-1)q_i/(4i^2-1).

The diagonal is >=1 and the off-diagonal entries are nonpositive. Work on the weighted sup space with norm sup_i |v_i|/(w_i rho^i), rho=3/4, the rational weights in the checker (1<=w_i<=3, w_i=1 for i>=26). Put R=3/5, u=R/rho=4/5, v=R rho=9/20.

For i=1,...,60 the checker sums the absolute off-diagonal bound replacing |q_k| by b_k R^k through j=120, and adds the geometric tail
(1/(2w_i)) rho^(-i)[R^(-i)+(16i^2/3)R^i] v^121/(1-v).
The tail uses b_k<=1/2, alpha_ij<1 for j>i and |beta_ij|<16i^2/3 for i!=j, with w_j=1. Each row has margin >9/100 even using diagonal lower bound 1.

For i>=I=61, the lower-side first term with k=i-j<=L=25 has weight ratio 1 and alpha_ij<16 I^2/[4(2I-k)^2-1] (the bound decreases with i). The further lower side is bounded by 12 b_(L+1) u^(L+1)/(1-u), since alpha<4 and weight ratio<=3. The upper side is bounded by sum_(k=1)^L b_k v^k+b_(L+1)v^(L+1)/(1-v). Finally the off-diagonal second term is bounded by I^2 u^I v/(1-v), since b_(i+j)<=1/16, ratio<=3 and i^2 u^i decreases after I. The sum of these bounds and the close lower-side sum is <1-9/100 by rational comparison.

Consequently A has bounded inverse norm <=1/delta with delta=9/100, by diagonal factorization and Neumann series (diagonals are bounded as well). Inverse positivity gives h_i>0 for r>0, hence h_z(1)=2 sum i^2 h_i>0. The weighted solution converges absolutely with all angular derivatives; the Fourier system yields constant potential, so strict negative type identifies it with the unique signed equilibrium.

## Exact local polynomial residual with parameter derivatives

For m=10,...,17 put r=(m+x)/30, 0<=x<=1. Approximate q_k by degree 26 polynomials Q_k through k=290, with scale S=10^55. Each positive monomial ((m+x)/30)^p is rounded down coefficientwise and truncated at degree 26. The sum of omitted/rounded coefficients is exactly its value at x=1 minus that polynomial at 1; the analogous derivative sum is the exact derivative at 1 minus the polynomial derivative at 1. Multiply by the binomial-series coefficients and include the absolute rounding errors (one integer unit per coefficient). For the omitted l>=51 terms, at s=(m+1)/30 use
E_tail=s^(k+102)/[4(1-s^2)]
and derivative bound E_tail/(30s) times [k+102+2s^2/(1-s^2)].
Thus E0_k and E1_k bound sup errors of q and its x derivative exactly.

Propose H_i(x), degree 18, i<=120, zero beyond, by finite Taylor solves and round to scale S. Proposal construction is irrelevant to validity. For rows i<=170 compute the polynomial B(Q)-A(Q)H with exact scaled-integer products. Packed signed integers encode convolution: each coefficient is bounded in absolute value by the product of coefficient l1 norms, checked <2^399, so balanced base 2^400 digits decode uniquely. Each rational matrix-factor rounding contributes at most one unit at scale S^2 (or d units for derivative of degree d). The errors of replacing q by Q in A(Q)H are bounded by absolute matrix factors times L0_j E0_k and L1_j E0_k+L0_j E1_k, where L0_j=sum absolute H coefficients, L1_j=sum degree times absolute coefficient. Add analogous B errors. The resulting coefficient absolute sums, divided by w_i rho^i, give uniform row bounds for residual and its x derivative.

For i>=K=171, j<=120, use alpha<4, |beta|<16i^2/3 and |q_k|<=R^k/2 (k>0). Define
a0=5/2+2 sum_j L0_j R^(-j), a2=(8/3) sum_j L0_j R^j,
d0=2 sum_j L1_j R^(-j), d2=(8/3) sum_j L1_j R^j.
The normalized residual is <=u^i(a0+a2 i^2). From the differentiated binomial series,
|q'_k(x)| <= (1/30R)(k+1)R^k for all k>=0:
indeed the initial term is bounded by k R^k/2 and the absolute differentiated series by R^k/4 times [k R^2/(1-R^2)+2R^2/(1-R^2)^2], before the common factor 1/(30R). At R=3/5 each of the k and constant coefficients is <=1. Therefore the derivative residual is bounded by
u^i[d0+d2 i^2+2/(30R)(2i+1)(a0+a2 i^2)].
Each nonnegative term is decreasing for i>=K (check u((K+1)/K)^3<1). Evaluation at K controls the full infinite tails. Let R0,R1 be the maximum of finite and tail bounds.

For A' in the same weighted norm the first fraction is bounded by 12/(30R) times [1+sum_(k>=1)(k+1)(u^k+v^k)]. The second fraction is bounded by 48/(30R) times [(M3+M2)v/(1-v)+M2 v/(1-v)^2], with Mj=max_(i>=1) i^j u^i, checked exactly through i=29 plus monotone tail. Here |beta|<=16i^2 including diagonal and weight ratio<=3. Denote the sum by C. Uniform geometric summability of the series and derivatives justifies differentiation in operator norm. For e=h_vec-H, Ae=B-AH and Ae'=R'-A'e, so
||e||<=R0/delta and ||e'||<=(R1+C R0/delta)/delta.

## Angular Bernstein proof and exact root bracket

For Chebyshev polynomials on [-1,1], |T_i'|<=i^2 and |T_i''|<=(i^4-i^2)/3. For example T_i'=i U_(i-1), whose cosine expansion has nonnegative coefficients and whose endpoint values give the first bound; differentiating that expansion gives the second. Thus the errors for h, h_z, h_zz, h_zx are bounded by the appropriate weighted geometric sums times ||e|| or ||e'||. With w<=3 use S0=3rho/(1-rho), S2=3rho(1+rho)/(1-rho)^3 and S4=3rho(1+11rho+11rho^2+rho^3)/(1-rho)^5. The four errors are 2S0||e||, 2S2||e||, (2/3)(S4-S2)||e||, 2S2||e'||.

Set y=(1+z)/2. The Bernstein coefficients of T_j(2y-1) in degree n>=j are
sum_k (-1)^(j-k) binom(2j,2k) binom(n-j,l-k)/binom(n,l)
(the sum ranges over valid k). This follows by the real part of (sqrt(y)+i sqrt(1-y))^(2j), followed by degree elevation. Differentiate twice via Bernstein adjacent differences, including the factor 1/2 for z. For angular degree 64 truncate H above mode 64, adding (2/3) sum_(j>64)(j^4-j^2)L0_j to the second derivative error. Convert x monomials x^d to degree 18 Bernstein coefficients binom(a,d)/binom(18,d). This gives an exact tensor Bernstein representation with a common integer denominator. For each x coefficient polynomial, midpoint de Casteljau subdivisions of the y coefficients give a rigorous lower bound; all eight cells pass h_zz>1/1000, with at most depth two in the local replay. Display-only approximate certified lower bounds by cell: .253013, .216834, .173048, .126043, .081079, .043295, .016343, .001160. All comparisons in code are exact.

Let g(r)=h_z(-1). For H its polynomial is 2 sum_j (-1)^(j-1) j^2 H_j(x). Its Bernstein bounds minus/plus the certified h_z error give g>0 on cells 10..15 and g<0 on cell 17. On cell 16, derivative Bernstein bounds plus the h_zx error give dg/dx<0 throughout. The shared endpoints give opposite signs; continuity and strict decrease give exactly one root. Direct exact Horner evaluation and error bounds at r=5433585/10^7 and 5433587/10^7 prove the claimed strict bracket. The rational transform a=(1+r)/(1-r) gives the aspect ratio interval above.

On 0<r<=1/3, the [earlier single-cell certificate](independent-b-convexity-agent23.md) proves positive first and second z derivatives. Combining the results gives the global strict convexity and the unique crossing through r=3/5. Since h_z(1)>0, strict convexity implies the minimizing z is -1 exactly when g>=0, and otherwise is the unique interior zero of h_z. This proves the theorem, including equality at the bifurcation. No angular grid, floating solve, or unverified infinite remainder enters an acceptance decision.

## Reproduction and status

Run OPENBLAS_NUM_THREADS=1 python3 sims/ellipse_minimum_bifurcation_agent23.py from the problem directory with NumPy installed and assertions enabled. Local execution returned zero, eight exact convexity cells and the strict root bracket PASS. Floating values in stdout are diagnostics only. This extends the earlier proof, which used one cell on [0,1/3]. The signed equilibrium positivity threshold and the fixed-ratio original have their own proof/review and source-priority gates. New minimum-location theorem is author-level, not independently reviewed or Lean-formalized, and not claimed as an additional counted original. Next mathematical target: unique critical point through and beyond aspect five, where global z-convexity no longer suffices.
