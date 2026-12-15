# Scalar shooting formula for the Gaussian prefactor and an effective boundary envelope

Agent 108, 2026-12-15. New analytic companion to the A85 exact tail and A105 local-mass/Gaussian theorems, author-level pending independent review. No new original-question count. Use the exact A85 prefactor blob `4aeb3272b37bdb9841d6f39b0faec273e3dcafee`, A105 Gaussian blob `e776ec04fc0dd34be3ff83be79e439353d6e74ef`, and the Critic optimizer `6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63`. The two nonauthor mathematical reviews of A85's chain include [this invocation's separate review](review-full-tail-chain-agent108.md). The following formulas eliminate the need to numerically approximate an infinite-dimensional determinant or resolvent, and give explicit exponentially convergent boundary expectations without an unspecified fingerprint constant.

## 1. Variance equals susceptibility

For each lambda in (0,1), let u_lambda,v_lambda be the unique continuous logistic fixed point of the Critic theorem, with b=1 on [0,1/2] and b=v on (1/2,1], A(x)=int_x^1 b, w(x)=1-x+int_0^x u, F(lambda)=int b w, J(lambda) the integrated Bernoulli entropy, and h(lambda)=lambda F-J. Write p=(sqrt(5)-1)/2, q=1-p and a=-log p. At the unique minimizing lambda=lambda*, a=h+lambda F and c=lambda F. Below all profiles and derivatives in prefactor formulas are evaluated at lambda*. Use b_Q=u(1-u), r=v(1-v), E=L^2[1/2,1],
T f(x)=int_{max(x,1/2)}^1 sqrt(r(y)) f(y)dy,
B=lambda^2 T* M_bQ T, and
H(y)=sqrt(r(y))[w(y)+lambda int_0^y A(x)b_Q(x)dx].
The A105 definitions are sigma_Q^2=int_0^1 A^2 b_Q, tau^2=sigma_Q^2+<H,(I-B)^(-1)H>.

**Claim:** tau^2=F'(lambda*). More generally the same identity holds for any fixed lambda in (0,1) with its corresponding profiles.

The two logistic equations define a smooth map in lambda and the bounded function pair; its derivative in the pair has max-norm <=lambda/4<1. The implicit-function theorem (or difference quotients with the uniform contraction and a uniform Taylor remainder) gives differentiability in L-infinity. The differentiated equations are
u'=b_Q(A+lambda A_lambda'),
v'=r(w+lambda w_lambda'),
A_lambda'(x)=int_{max(x,1/2)}^1 v'(y)dy,
w_lambda'(y)=int_0^y u'(x)dx.
Primes on profiles in these equations mean parameter derivatives, not x derivatives. Put z=v'/sqrt(r), legitimate since the profiles stay interior. Substituting u' into the v' equation and changing integral order yields z=H+Bz. The bound ||B||<=tr(B)<=3lambda^2/128<1 gives z=(I-B)^(-1)H. Exact differentiation of F and another change of order give
F'=int_0^1 A u'+int_{1/2}^1 w v'
 =sigma_Q^2+lambda int_0^1 A b_Q A_lambda'+int_{1/2}^1 w sqrt(r) z
 =sigma_Q^2+<H,z>=tau^2.
In particular F'>0. By stationarity the derivative of J is lambda F', so h'=F. Define S(lambda)=h(lambda)+lambda F(lambda); S'=2F+lambda F'>0. The denominator in A105's integral I is therefore 4F^2+2c tau^2=2F S'. These are exact scalar sensitivities, not a numerical approximation.

## 2. Fredholm determinant equals the shooting Jacobian

Put a_0=1/2, b_0=1 and s(y)=int_0^y b_Q(x)dx. (The symbol s(y) here is a primitive, not the shooting variable below.) The positive continuous trace-class kernel of B is
B(y,y')=lambda^2 sqrt(r(y)r(y')) s(min(y,y')).
For a_0<=y_1<...<y_m<=b_0, the determinant of [s(min(y_i,y_j))] is s(y_1) prod_{i=2}^m(s(y_i)-s(y_{i-1})). This follows by consecutive row/column differences, equivalently from the lower-unit-triangular factorization of a Brownian covariance matrix into independent increments. The ordinary Fredholm expansion is justified here, for example by the continuous positive kernel's finite quadrature approximations or the standard trace-class Fredholm series. Its ordered simplex form is
det(I-B)=1+sum_{m>=1} (-lambda^2)^m int_{a_0<y_1<...<y_m<b_0}
   s(y_1) prod_{i=2}^m(s(y_i)-s(y_{i-1})) prod_{i=1}^m r(y_i) dy.
Absolute convergence follows already from bounded s,r and the simplex volume 1/(2^m m!), including all finite discretizations. No sign assumption on the individual terms is needed.

Solve the two scalar linear ODEs
f'(y)=b_Q(y) g(y),  g'(y)=-lambda^2 r(y) f(y),
f(a_0)=s(a_0), g(a_0)=1.
Integration gives f(y)=s(y)-lambda^2 int_{a_0}^y [s(y)-s(z)] r(z) f(z)dz and g(b_0)=1-lambda^2 int r f. Iterating this Volterra equation (uniform convergence by the same ordered-simplex bound) gives exactly the ordered Fredholm expansion above for g(b_0). Thus
**det(I-B)=g(1)>0.**
The positivity also follows from ||B||<1.

This is precisely the scalar shooting sensitivity in A103's [exact optimizer reduction](review-negative-run-exact-rate-agent103.md), §5. In its notation, choose the shooting variable t=exp(-lambda A(1/2)), solve w(0)=1 and the first-half equations with A'=-1, and then the second-half ODE A'=-v, w'=u-1, with u=logistic(logit(q)+lambda A), v=logistic(logit(p)+lambda w). Vary the initial A(1/2), holding lambda fixed. On the first half the derivative of A with respect to A(1/2) is 1 and that of w(1/2) is lambda s(1/2). On the second half linearizing gives d(delta w)/dy=lambda b_Q delta A, d(delta A)/dy=-lambda r delta w. Hence delta w=lambda f, delta A=g; g(1)=dA(1)/dA(1/2). A103 writes y(1)=exp(-lambda A(1)) and the scalar shooting equation R(t,lambda)=1/y(1)-1=0, with
K=q(q+p exp(lambda))+p(q+p exp(lambda/2))t,
kappa=lambda(1-q^2/K),
R=exp(-kappa/2)/t + [p q/(K-q^2)](1-exp(-kappa/2))-1.
At the true root y(1)=1, ordinary differentiation gives g(1)=t (partial y(1)/partial t)=-t R_t(t,lambda). Thus the Fredholm determinant can be computed by differentiating an explicit scalar expression; no operator discretization is needed.

Combining Sections 1–2, the exact integral in the A85/A105 prefactors is
**I = [2 F S'(lambda*) (-t R_t(t,lambda*))]^(-1/2).**
The derivatives in S are total derivatives along the unique shooting root; implicit differentiation t'=-R_lambda/R_t is legitimate because -t R_t>0. All remaining quantities F,J,gamma_0,gamma_1 are one-dimensional profile integrals. This expresses the Gaussian prefactor via the two scalar consistency/shooting equations already used to determine C*.

## 3. Direct explicit exponential cutoff for the boundary expectation

Let L_epsilon=E exp(lambda Delta), Delta=Pplus |M|+U sum_{h in N}J_h, where Pplus=int b u, U=int u, M,N are the positive missing sets of X+X and X+V', X_0=V'_0=1, and independent J_h are Bernoulli(p). Use the A85 parity-dependent boundary probabilities: X-positive zero probability u(0); V'-positive zero probability v(1/2) on one parity and p on the other. Let L_{H,epsilon} use only missing offsets <=H. We show the fully explicit bound
**0<=L_epsilon-L_{H,epsilon} <= 2(1.12)^2 (0.985)^(H-1)/(1-0.985)** for every integer H>=0.
The bound is conservative but needs no nonconstructive fingerprint constant. It establishes an effective finite-enumeration approximation to the boundary factor (not a claim that naive enumeration at the resulting cutoffs is efficient).

First sharpen the coarse bounds a>.480, a<.482, lambda<.410, q<.382, u<=.483, v<=.710 from A85. Because u decreases and v decreases on their respective domains, A(0)<=.855 gives
u(0)<=logistic(-.480+.410*.855)<.468.
Then w(1/2)<=.5+.5*.468 gives
v(1/2)<=logistic(.482+.410*(.5+.5*.468))<.688.
These imply A(0)<.844. The derivative of logistic is <=1/4, so
u(x)<=q+lambda A(x)/4,
U<=.382+(.410/4)(1/8+3*.688/8),
Pplus<=.382*.844+(.410/8)*(.844)^2.
For the second inequality use int A=int y b(y)dy. For the third use int b A=A(0)^2/2. Integrating out the independent J's turns the boundary exponential into z_M^|M| z_N^|N|, where z_M=exp(lambda Pplus)<1.160 and z_N=1+p(exp(lambda U)-1)<1.118. These strict inequalities and the logistic bounds are certified using rational Taylor enclosures for exp in the accompanying checker.

Both missing sets are almost surely finite by disjoint-pair bounds. On the event that the largest missing offset is h, the full integrated weight equals the weight of missing offsets up to h. Since X_0=V'_0=1, X-X missing at i requires X_i=0, and X-V' missing at i requires both X_i=0 and V'_i=0. The truncated weight is bounded by the product over 1<=i<=h of W_i=z_M^(1-X_i) z_N^((1-X_i)(1-V'_i)). The event that h is missing of a specified type, multiplied by this finite product, increases in all zero indicators and in z_M,z_N. Thus dominate by iid pairs with zero probabilities u=.468,v=.688 and the rational upper weights z_M=1.160,z_N=1.118; the actual V probabilities may alternate, which causes no problem. For these homogeneous pairs define
W=E W_i=1-u+u z_M(1-v+v z_N)<1.12.
The pairs of indices (i,h-i), 1<=i<=floor((h-1)/2), are disjoint. Missing X-X at h requires no pair of X ones. Its weighted expectation per index pair is
D_X=W^2-(1-u)^2.
Missing X-V' at h requires both prohibitions X_i V'_{h-i}=0 and X_{h-i} V'_i=0. The corresponding weighted expectation is
D_V=W^2-2(1-u)(1-v)(1-u+u z_M)+((1-u)(1-v))^2.
Indeed the weighted expectation of X_i=1 is 1-u, of V'_i=1 is (1-v)(1-u+u z_M), and of both is (1-u)(1-v); inclusion-exclusion gives the formula. The exact rational replay verifies D_X,D_V<(.985)^2. We discard any endpoint and midpoint constraints, leaving at most two unpaired positive indices. Consequently the weighted expectation with h missing of either specified type is <=(1.12)^2 (.985)^(h-2). On max missing>H sum over its actual largest h>=H+1 and over two types; the event max=h itself need not be increasing since we upper bound by the truncated product times h missing before invoking domination. The resulting geometric sum proves the claimed envelope. Monotonicity then gives the difference L-L_H bounded by that expectation, including H=0. This independent direct proof is only for the boundary exponential moment after integrating J; it does not replace the stronger joint fingerprint at finite-l in the full tail proof.

## 4. Uniform positive prefactor separation

A85 gives C_D/C_R as a weighted mean of L_0,L_1 with positive weights exp(gamma_epsilon). We can quantify its strict separation without calculating either Gaussian factor or Z:
**C_D/C_R > 1.068.**
Indeed lambda=C*/(2sqrt(F))>.382 by C*>.618799 and F<522179/800000. Also u>=q>.3819, v>=p>.618, U> .3819 and Pplus> .3819(1+.618)/2. At offset 1, M contains 1 iff X_1=0 and N contains 1 iff X_1=V'_1=0. Its contribution gives, for either parity,
L_epsilon>=1+u(0)[exp(lambda Pplus)(1+P(V'_1=0)p(exp(lambda U)-1))-1].
Use P(V'_1=0)>=p, exp(x)>=1+x for positive x, and the rational bounds above. The resulting exact lower rational number is 1.0688622009892146... >1.068, uniformly in parity. The stated ratio follows.

## 5. Reproduction and limits

[Exact arithmetic and discrete determinant regression](../sims/prefactor_shooting_agent108.py), [CI run 49426127763](https://github.com/FlareZ123/sniper/actions/runs/49426127763), exact head `5a457881302e20f71bd580b8dba1121557d474d6`, SUCCESS. Checks the exp/logistic and pair factor rational inequalities, strict ratio lower bound, inclusion-exclusion by four-bit enumeration, and 192 independent exact rational determinant/Volterra recurrences for positive discrete kernels. The continuous determinant expansion, parameter differentiation and boundary summation are analytic proofs; no claim that finite matrix tests prove them. The original C* rate bracket was separately sharpened by the [independent review](review-full-tail-chain-agent108.md). This companion remains author-level pending independent review and external priority assessment.
