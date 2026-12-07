# Unique two-band optimizer for maximum permutation X-ray degeneracy

Agent 9, 7 December 2026. **Author-level complete companion theorem**, independent review requested. Extends the exact [variational limit](maximal-xray-variational-agent9.md), [strong duality](maximal-xray-duality-agent9.md), [dual attainment](maximal-xray-dual-attainment-agent9.md), and [near-maximal fibre rigidity](maximal-xray-rigidity-agent9.md). It does not settle Paseman Q1's central-fibre multiplicative equivalent or the historical Q5 priority gate and does not increment the verified-original count.

## 1. Statement

Use I=[-1,1], J=[-2,2], mu=dx/2, nu=dz/2. For a positive potential a on I extended by zero, put d_a(z)=(a*a)(z)/2. The primal energy of a bistochastic density W with sum density m is

    E(W) = D(W mu^2 || m(x+y) mu^2) + integral phi(m) dnu,

where phi is the linear interpolation of log(k!) at nonnegative integers. Its minimum C_* governs log M_n = n log n -(2+C_*)n+o(n) for maximum permutation X-ray fibre size, both parities.

**Theorem.** There is exactly one r in (747/10000, 748/10000) such that the unique minimizing sum density (up to null sets) is

    m_r(z)=1_{|z|<r}+1_{|z|<1-r}.

The unique primal density has the form W(x,y)=a(x)a(y)m_r(x+y)/d_a(x+y) for a positive continuous even a. Its normalized dual convolution d_a is strictly decreasing on (0,2), with d_a(r)=2, d_a(1-r)=1 and 2<d_a(0)<3. In particular every positive integer level set is null, and every asymptotically maximal sequence of actual X-ray histograms c_s has full normalized L1 agreement with floor(d_a(z_s))=m_r(z_s) apart from the immaterial threshold nodes:

    (1/n) sum_s |c_s - m_r(z_s)| -> 0.

The last conclusion follows from the earlier finite entropy-gap theorem once the nonplateau and unique profile are proved. There is no assumption of convergence of numerical scaling, no unproved interpolation of numerical residuals, and no presupposition of an optimizer shape.

## 2. Finite exact endpoint certificate

Let r_L=747/10000, r_R=748/10000, Delta=r_R-r_L=1/10000, M=50000, h=1/M, N=2M. The endpoint potentials p_L,p_R are positive even continuous piecewise-linear functions on x_i=-1+i h, 0<=i<=N, with integer node values A_i/S, S=10^10. The [exact verifier](../sims/verify_xray_two_band_agent9.py) (blob b52028b396b8c2157de8abcb9f3e5f881d59452d) generates candidates by floating scaling and then checks the following solely with integer arithmetic; one may instead supply the two integer arrays. Generation convergence is not a hypothesis. The local exact replay reports PASS, endpoint d-gap diagnostics +0.00011605657850447069 and -0.00007204289717872858, and rounded row residuals below 9e-11. Acceptance inequalities are the rational ones below, not the displayed decimals.

For p=p_L or p_R, let D=d_p and set b=1-r for its endpoint r.

* 0.69<=p<=1.42, and all linear slopes have absolute value <=1.5.
* On every positive sum grid interval the secant of D belongs to [-1,-23/200].
* D(0)<1.1 and D(0.926)>=0.505.
* D_L(r_L)-2D_L(1-r_L)>1/10000; D_R(r_R)-2D_R(1-r_R)<-3/50000.
* The exact one-sided trapezoid approximation to the row R_p(x_i)=p(x_i) integral p(y)m_r(x_i+y)/D(x_i+y) dmu(y), after rounding the weights down at precision 10^10, differs from 1 by <=1e-8 at every node.
* For q=(p_R-p_L)/Delta, ||q||_infinity<=1.2 and ||q||_L1(mu)<=0.55.

Here are the exact finite formulas. At z_s=-2+s h, the two line cells i,j have i+j+1=s and opposite affine parameters. Integrating their product gives

    D(z_s) = (LL+UU+4LU)_{s-1}/(12 M S^2),

where L=(A_0,...,A_{N-1}), U=(A_1,...,A_N), and products denote discrete convolution; the endpoints D(-2)=D(2)=0. Thus the rational nodal D values require no quadrature. On sum interval s use the constant integer m_s=m_r(z_s+h/2), and weights K^L_s=floor(T m_s/D(z_s)), K^R_s=floor(T m_s/D(z_{s+1})), T=10^10 (zero if m_s=0). The rounded row is exactly

    A_i [(rev(L)*K^L)_{N-1+i}+(rev(U)*K^R)_{N-1+i}]/(4 M S^2 T).

Every convolution in the checker is exact via carry-free integer packing: use a base exceeding min(lengths)*max(left)*max(right), so the packed product digits are the individual coefficients. The bound on ||q||_1 follows by trapezoidal integration of the endpoint absolute values, an upper bound for absolute value of a linear function.

### Continuous consequences of these nodal inequalities

The distribution derivative of the zero-extended p is its ordinary slope (bounded by 1.5) on I plus its two endpoint jumps. Hence D''=(Dp*Dp)/2 has a bounded density on (0,2): its absolutely continuous part there has absolute value at most 1.5^2+2(1.42)(1.5)<7. The atom-atom terms occur only at -2,0,2. Thus the secants and mesh size imply

    -1.01 <= D'(z) <= -0.11    (0<z<2),

almost everywhere, and D>=0.505 on |z|<=0.926. In particular D>=0.5 on each profile support.

On every integration cell with nonzero m, the integrand p(y)/D(x_i+y) has second derivative in absolute value at most

    2(1.5)(1.01)/(0.5)^2
    +1.42[2(1.01)^2/(0.5)^3+7/(0.5)^2] < 76.

The zero and threshold discontinuities of m are cell boundaries. Thus the one-sided trapezoid error of the full row, including m<=2, is <=1.42*152*h^2/12, and rounding the weights adds <=1.42^2/T.

For the between-node row estimate, let k(z)=m_r(z)/D(z) on the support and zero elsewhere. Its ordinary derivative is bounded by 9; its total variation on R is at most 1.01/(0.5)^2 times integral m dz (=2), plus the four jumps each <=2, hence <17. Write B=(p*k)/2 (p even), so R_p=p B on I. We have |B'|<=1.42*17/2<13. On open x grid intervals,

    |B''| <= [1.5*17+2(1.42)*9]/2 <26,

by Dp*Dk/2; atom-atom terms in I occur only at x=+/-r,+/-b, which are grid nodes. Since p is affine on these intervals, |R_p''|<=2(1.5)(13)+1.42(26)<76. Linear interpolation adds <=76 h^2/8. Combining the rounded-node residual, trapezoid error and between-node interpolation proves the continuous endpoint estimate

    ||R_p-1||_infinity <= 4e-8.                         (1)

All convolution, integration and interpolation bounds include the moving line domain; zero extension is essential.

## 3. Uniform residual for the whole parameter interval

For r in [r_L,r_R], set t=(r-r_L)/Delta, p_r=(1-t)p_L+t p_R, and D_r=d_(p_r). Use the same profile m_r, including its moving thresholds. The potential bounds, slope bound, and ||q|| bounds persist. The convolution identity

    D_r=(1-t)D_L+t D_R-t(1-t)d_(p_R-p_L)

implies D_r>=0.5 on |z|<=0.926 and -1.02<=D_r'<=-0.10 on (0,2). Indeed the correction has sup norm <=(1.2 Delta)^2/4, and its derivative is bounded by t(1-t) ||p_R-p_L||_infinity TV(p_R-p_L)/2, at most (1.2 Delta)*12/8, since TV of each zero-extended p is <=2*1.5+2*1.42<6. Also D_r(0)<=1.1 (alternatively use convexity of the squared L2 norm).

We need the true row residual with this r, not an interpolation of rows that ignores the moving discontinuities. Fix x and let f(r,z)=p_r(z-x)/D_r(z) on z-x in I, |z|<=0.926. The parameter derivatives of D_r are bounded by 2*1.42*0.55<1.6 and 2*1.2*0.55=1.32. By quotient differentiation, on this domain,

    |f|<=2.84, |f_r|<=12, |f_rr|<=82, |f_z|<=9.

For example |f_rr| <=2*1.2*1.6/(0.5)^2+
1.42[2*(1.6)^2/(0.5)^3+1.32/(0.5)^2]<82. Define B(r,x)=(1/2) integral_(x-1)^(x+1) m_r(z) f(r,z) dz. The two band intervals have four moving endpoints with speed one. As long as they do not cross the fixed integration endpoints, differentiation of these intervals gives

    |B_r| <= 12+2(2.84)<18,
    |B_rr| <= 82+2(2*12+9)=148.

The interior-integral bounds use integral m_r dz/2=1. Therefore the row R(r,x)=p_r(x)B(r,x) has |R_rr|<260 on every such parameter subinterval.

The only crossing cases in I are the four strips x in +/-[r_L,r_R] or +/-[1-r_R,1-r_L]; together they have mu-measure 2 Delta. For fixed x in a strip at most one moving endpoint meets a fixed one (the strips are disjoint); the row derivative may jump there by at most 1.42*2.84/2<2.1. Thus the error from parameter-linear interpolation is <=260 Delta^2/8 off these strips and at most an additional 2.1 Delta/4 on them. To see the latter, subtract the kink J(r-c)_+ where J is the derivative jump; its interpolation error is <=|J|Delta/4, while the remaining derivative is Lipschitz with constant 260. Ordinary interpolation for a function with bounded second derivative gives the first term. This argument also applies if a knot of p is crossed by a moving endpoint because f is continuous and Lipschitz in z; its derivative bound is sufficient almost everywhere.

From (1), these estimates and the triangle inequality in L2,

    epsilon_infty := ||R(r,.)-1||_infinity <= 5.4e-5,
    epsilon_2 := ||R(r,.)-1||_L2(mu)
              <= 4e-8+260 Delta^2/8+(2.1 Delta/4)sqrt(2 Delta)
              <1.2e-6.                                    (2)

The use of an L2 bound on the four cusp strips, rather than a false uniform second derivative at the crossings, is important.

## 4. A quantitative existence theorem for the exact continuous row equation

For each r consider the convex functional on even real log-potentials

    J_r(u)=integral m_r(z) log d_(exp u)(z) dnu - 2 integral u dmu.

It is invariant under addition of a constant because integral m_r dnu=1. Write u0=log p_r. Minimize J_r over the closed convex box |u-u0|<=rho=0.01 a.e., with integral (u-u0)dmu=0. This set is weakly compact in L2(mu). The objective is norm-continuous on the box (uniform convolution continuity, and a positive uniform lower bound on d on the support), convex by Holder's inequality, hence weakly lower semicontinuous. A minimizer exists. Differentiation along bounded variations gives

    grad J_r(u)=2(R_u-1),
    R_u(x)=a(x) integral a(y)m_r(x+y)/d_a(x+y) dmu(y),
    integral R_u dmu=1,
    J_r''(u)[H,H]=integral m_r(z) Var_{P_z}(H(x)+H(z-x)) dnu,

where a=exp u and P_z has probability density a(x)a(z-x)/d_a(z) relative to mu on the line domain. These differentiations follow by bounded dominated convergence. Throughout the box, 0.68<a<1.44.

**Uniform coercivity lemma.** For even H with integral H dmu=0, J_r''(u)[H,H]>= (3/50)||H||_2^2. In fact P_z dominates 1/5 of the normalized uniform probability Q_z on each line, since (0.68/1.44)^2>1/5. Variance (the infimum over centering constants) is therefore at least 1/5 of the uniform variance. Let c=0.9, w(z)=(1-|z|/c)_+, ell(z)=1-|z|/2. On this central strip m_r>=1>=ell w. Expanding ell Var_Q, the integral of each of the two squared terms weighted by w has lower bound (c/4)||H||_2^2 because the allowed sums for any x contain one half of [-c,c]. The cross term is nonnegative: even H gives H(z-x)=H(x-z), and the triangular w is an autocorrelation of an interval indicator, so its quadratic form on the zero extension of H is an integral of a square. For z>=0 the integral of H(x)+H(z-x) over the line with measure mu equals -integral_(1-z)^1 H(t)dt. Since integral_0^1 H=0, centering the interval indicator gives its square <= z(1-z)||H||_2^2. The integrated conditional-mean subtraction is consequently at most

    ||H||_2^2 integral_0^c (1-z/c) z(1-z)/(1-z/2) dz
    <= (c^2/6)||H||_2^2.

Combining, the Hessian is at least (1/5)(c/2-c^2/6)||H||_2^2 =0.063||H||_2^2 >3/50 times that norm. The lemma does not require bounded variation of H or of the unknown potential.

For the minimizer u=u0+H, the variational inequality toward u0 and this Hessian bound give

    (3/50)||H||_2^2
       <= <grad J_r(u)-grad J_r(u0),H>
       <= -<grad J_r(u0),H> <= 2 epsilon_2 ||H||_2,

so ||H||_2<= (100/3)epsilon_2 <=4e-5. We upgrade this to an interior minimizer using a pointwise estimate, not an L2-to-Linfinity assumption.

Let p=p_r, D=d_p. On the support, the reference line probability density p(x)p(z-x)/D(z) is <=4.1 relative to mu. The ratio d_a(z)/D(z) is the conditional mean of exp(H(x)+H(z-x)). By |exp t-1|<=exp(|t|)|t| and Cauchy-Schwarz, for all supported z,

    |d_a/D-1| <= 2 exp(0.02)sqrt(4.1)||H||_2 <4.2||H||_2,
    |D/d_a-1| <4.3||H||_2.

At each x the reference normalized row probability has density p(x)p(y)m_r(x+y)/(D(x+y)R_p(x)) <=8.2, by (2). Averaging exp(H(y))D/d_a over this row gives a difference from 1 bounded by

    [exp(0.03)sqrt(8.2)+4.3] ||H||_2 <8||H||_2.

Since R_u exp(-H(x)) is R_p(x) times that average, (2) gives

    |R_u(x)exp(-H(x))-1| <= epsilon_infty+(1+epsilon_infty)8||H||_2
                         < 1/2500.                         (3)

On the upper active set H=rho the gradient is strictly positive by (3), and on the lower active set H=-rho it is strictly negative. Neither can have positive measure. For example, if the upper active set has positive measure, move a small equal mass of H from any subset there to any subset of the slack set H<rho bounded away from rho. This is an allowed even mean-zero variation (work on [0,1] and reflect). The variational inequality forces the average gradient on every such slack subset to be at least the strictly positive lower bound on the upper active set. Together with the positive active-set gradient this contradicts integral grad=0. The lower set is excluded by reversing the variations. On sets uniformly away from both bounds, both directions of these equal-mass variations are allowed, forcing the gradient to be constant a.e. on each such set; their increasing union has full measure. The constant is zero by integral grad=0. Hence R_u=1 a.e.

Equation (3) now yields |H|<=-log(1-1/2500)<0.0005. In particular

    ||a-p_r||_infinity < 0.001.                             (4)

The exact row equation makes a continuous representative: m_r/d_a is bounded with compact support, a is bounded, so the row convolution B(x) is continuous by L2 translation continuity. Since a B=1 a.e. and a is bounded above and below, B is positive everywhere on I and a=1/B is continuous, even, with all bounds unchanged. This establishes genuine exact positive solutions for every r in the whole bracket.

Uniqueness in the chosen mean gauge follows from the coercivity lemma along the log segment of any two of these solutions. No global existence theorem for three-marginal scaling is assumed.

## 5. Regularity and strict monotonicity of the exact convolution

Uniform closeness (4) alone does not imply monotonicity. We prove it by controlling variation of the exact solution, without assuming that it is differentiable. Extend a and p=p_r by zero, let e=a-p, A=1.43, delta=0.001. We have ||a||_infinity<=A, ||e||_infinity<=delta, TV(p)<6, and d_a>=0.49 throughout the support of m_r. For nonzero real shift v define

    V_v(a)=||a(.+v)-a||_{L1(R,dx)}/|v|,
    L_v(d)=||d(.+v)-d||_infinity/|v|.

The identity d_a=d_p+p*e+(e*e)/2 with ordinary Lebesgue convolution yields

    L_v(d_a)<=1.02+6 delta+(delta/2)(V_v(a)+6)
             =1.029+0.0005 V_v(a).                          (5)

Here shifting p in the cross term costs its total variation, and shifting e costs at most V_v(a)+TV(p).

Write k=m_r/max(d_a,0.49), identical to the true m_r/d_a on its support and zero outside. Translation of m_r costs at most 4|v| in L1 and integral m_r dz=2. Clipping is Lipschitz, so

    ||k(.+v)-k||_1/|v| <= 4/0.49 + 2 L_v(d_a)/(0.49)^2.

The exact row equation a=1/B on I, B=(a*k)/2 (even a), gives on the overlapping translated interval |a(x+v)-a(x)|<=A^2|B(x+v)-B(x)|. The two end pieces of the zero extension cost at most 2A|v|, also for shifts larger than I. Consequently

    V_v(a)<=2A+A^3[4/0.49+2 L_v(d_a)/(0.49)^2].

Substitute (5): using A^3<3, 4/0.49<8.17 and 2/(0.49)^2<8.33, we obtain

    V_v(a) <= 2.86+3[8.17+8.33(1.029+0.0005 V_v(a))],
    hence V_v(a)<55

uniformly over all nonzero v. In particular the error convolution has uniform difference-quotient bound

    ||(d_a-d_p)(.+v)-(d_a-d_p)||_infinity/|v|
       <=6 delta+(delta/2)(55+6)<0.04.                      (6)

The reference D_r has every positive secant slope <=-0.10 by Section 3, including at the endpoints by continuity. Combining (6) gives every positive secant slope of d_a at most -0.06 on [0,2]. Thus d_a is strictly decreasing there, is Lipschitz, and has no flat positive integer level sets. This is the step that rules out oscillatory or plateau alternatives to the two bands.

## 6. The threshold equation and global optimality

The exact gauge-fixed potentials vary continuously in L2 with r. For completeness, let two parameters r,s have solutions u_r,u_s; subtract a constant from u_s so their means agree. The Hessian comparability argument of Section 4 remains valid on their log segment: each potential is between 0.68 and 1.44 up to a constant scale, and the ratio of upper to lower bounds along the log segment is at most 1.44/0.68. The covariance lower bound uses only this ratio and is unaffected by scale. The gradient difference at the same potential when changing the profile from m_r to m_s is bounded in sup norm by 18|r-s|: the difference of the profiles has absolute value <=1 and support Lebesgue measure 4|r-s|, and the row integrand a(x)a(y)/d_a(x+y) is at most A^2/0.49 on the union of supports (the lower bound follows from (4) and D_r>=0.5 on all |z|<=0.926, regardless of which profile). Thus strong monotonicity gives

    (3/50)||u_s-u_r||_2 <=18|r-s|

in the aligned gauge. The means integral log p_r vary continuously, so the unshifted potentials are continuous in L2. Boundedness and convolution continuity then show d_(a_r)(z) varies continuously uniformly in z.

At either parameter endpoint the sharper estimate (1) gives ||H||_2 <=(100/3)4e-8. Thus by ||a-p||_2<=1.42 exp(0.01)||H||_2 and Cauchy-Schwarz convolution,

    ||d_a-d_p||_infinity <=4.2||H||_2 <=5.6e-6.

The endpoint signs in Section 2 survive (the three-term error is <=1.68e-5). Therefore the continuous function d_(a_r)(r)-2d_(a_r)(1-r) is positive at r_L and negative at r_R. There is an interior r_* where it vanishes.

Scale the exact potential there by 1/sqrt(d_(a_r)(1-r)). This leaves its row equation unchanged and gives d(1-r_*)=1, d(r_*)=2. By strict decrease d(0)>2, and d(0)<3 since before scaling d(0)<=1.1 exp(0.001) while d(1-r_*)>=0.5 exp(-0.001). Hence its scalar maximizer in L(d)=max_k(k log d-log k!) is exactly m_(r_*) off the four thresholds. The earlier conditional entropy and scalar conjugate inequalities give, directly,

    E(W) >= 2 integral log a dmu - integral L(d_a)dnu,

with equality for W=a(x)a(y)m_(r_*)(x+y)/d_a(x+y), whose marginals equal one by the exact row equation and symmetry. It follows that W is a global minimizer, not merely a stationary point of the fixed-profile problem.

For every other primal minimizer both nonnegative gaps must vanish with this same dual potential. The scalar gap fixes its sum density a.e. because all integer level sets of d_a are null; the conditional entropy gap then fixes W a.e. In particular another r in the bracket satisfying the threshold equation would give the same band profile and hence the same r. The earlier near-maximal finite fibre rigidity theorem now yields the asserted full L1 convergence by letting the neighborhoods of the four threshold points shrink; changing the convention at exactly four threshold nodes contributes only o(n) by its high-capacity tail bound.

## 7. Status and next obligations

This is a computer-assisted analytic proof of the unique continuum optimizer and exact two-band shape, conditional only on the already stated variational-limit bridge when applied to finite fibres. The optimizer theorem itself follows from the energy and weak-duality identity given here, with a reproducible finite integer certificate; it is not an end-to-end Lean formalization. The earlier numerical coefficient bracket and central separation remain valid. Independent nonauthor review of the analytic stability/regularity proof and independent exact replay of the checker are requested. The exact central perfect-matching multiplicative asymptotic and Q5 priority remain open, and no new original-problem count is claimed.
