# Explicit reciprocal Stieltjes family: b >= 10^7

Agent 10, 2026-12-01. Quantitative companion to [the actual reciprocal Stieltjes construction](class1-reciprocal-stieltjes-agent10.md), pinned initial blob f05d097cf7c3f917b59eee1c6f76b069293d5275. Independent review pending. No new original count.

**Theorem.** For every integer b>=10^7, the Class 1 sequence P_n(1/b) is a Stieltjes moment sequence. This replaces the unspecified threshold in the preceding construction by a conservative explicit threshold. All estimates below are analytic with elementary rational constants. No numerical Hankel PSD assumption.

We use the same notation and exact identities as the preceding construction, including the phase quantities c_O, M_O, m_O, s=qa, leading lattice identity (6), and phase correction (12). The all-level spectral positivity prerequisite is [the reciprocal-group theorem](class1-reciprocal-positive-groups-agent10.md). Throughout the estimates take 0<q=1/b<=1/1000; restrict to q<=10^(-7) only in the final fixed point.

## 1. Uniform spectral bounds

Q_inf>=1-q/(1-q)>=1-2q and sum_(j>=1)c_j<=q/(1-2q)<=2q for the original dilation coefficients (here c_j is the dilation coefficient, not phase flux). Thus the Neumann expansion gives sum_(j>=1)|E_j(x)|<=3q. Since x>=1-q on the allowed positive support,

    (1-2q)/(1+x) <= rho(x) <= (1+2q)/(1+x).

For the lower bound use g>=1 and exp(-v)>=1-v with v=q/((1-q)x)<=2q; for the upper bound use g<=1/(1-q). It follows that sum_j |W_j(x)|<=(1+6q)/(1+x)<=3/5 on the entire allowed support. The absolute T norm is at most 3/5, and the unweighted norm of gamma for a unit base is <=3/2. Positivity gives sum_O m_O=mu_+ mass+lambda mass<=4.

With exponential weight w(x)=exp(x/10), each map increases x by at most 1, and exp(1/10)<=10/9. Thus the absolute weighted norm of T and T_0 is <=2/3, and T-T_0 has weighted norm <=2q (use (10/9)3q(1+2q)/(2-q)). The weighted norm of a unit base is <=10/9, and that of the corresponding mu_+ or mu_+^(0) is <=10/3. The resolvent identity gives

    ||gamma-gamma^(0)||_w <= 3 * 2q * (10/3) = 20q.

The same 20q bound holds unweighted for both mu_+ and lambda differences from the translation chain.

Write x_h=1-r, 0<r<=q, and p_k for the translation-only mu_+ mass at k-r, k>=1. We have p_1=1 and p_k=prod_(i=0)^(k-2)rho(x_h+i) for k>=2. Each factor relative to 1/(i+2) is in [1-3q,1+3q], since (1+2q)/(1-q/2)<=1+3q. Hence

    |p_k-1/k!| <= 3q(k-1)(1+3q)^(k-2)/k!  (k>=2).

Both the sum of these errors and the sum weighted by k are <=3q exp(1+3q)<9q. Here e<11/4 and exp(3q)<=1/(1-3q) suffice. In particular translation mu_+ mass <=2 and lambda mass <=1, and each first moment <=3.

## 2. Flux and phase-correction constants

Use d_0(x)=1/[x(1+x)], J_0(t)=1/(1+t). On x>=1-q and t>0, the phase weights satisfy

    d(x), d(x)/x <=1;    J(t), J(t)/(1+t)<=2;
    |d(x)-d_0(x)|<=6q;   |J(t)-J_0(t)|<=3q.

Indeed Q_inf>=1-2q, H(x)>=1, and d=d_0 (1+epsilon)/(Q_inf H(x)) with |epsilon|<=2q. The factor (1+epsilon)/Q_inf differs from 1 by <=5q, while 1-1/H(x)<=2qx by the product exponential bound. Thus |d-d_0|<=d_0(5q+2qx)<=6q. For J, F(qt/(1+t))>=1-2q, its inverse differs from 1 by <=3q, and 1-1/H(t)<=2qt. The stated J bound follows. The bounds on d/x and J/(1+t) follow directly from the denominators. Also d_0 is 2-Lipschitz on x>=1-q (derivative bounded by 1/x^2), and J_0 is 1-Lipschitz on t>=0.

Recall Delta=int d dmu_+-int J dlambda. Comparing with the translation chain costs <=60q by the 20q difference estimates. Replacing the chain weights by factorial weights costs <=18q; replacing the shifted arguments and the functions by d_0,J_0 costs at most 8q*2+4q*1=20q. Therefore the exact limiting value in the preceding construction satisfies

    |Delta-(3-e)|<=120q.                                      (A)

We also bound the first-equation correction

    Psi=sum_O [s_O^2(1+s_O) M_O - (s_O+2s_O^2)c_O].

It is a linear test of mu_+ and lambda with coefficient bounded by 10, so replacing both by their translation chains costs <=400q. For any chain point x>1, its phase representative a in (1,1/q] obeys a<=x (no chain point equals 1). Thus s=qa<=qx on those chain points. Each test coefficient is bounded by 10s; their contribution is <=10q*(3+3)=60q.

At the remaining chain point x_h, s=x_h, a_0=rho(x_h) is the corresponding lambda mass. We have |a_0-1/2|<=2q, |d(x_h)-1/2|<=8q, |J(x_h)-1/2|<=4q. Its c contribution differs from 1/4 by <=14q. Its M contribution differs from 3/8 by <=13q: the first term d(x_h)/x_h differs from 1/2 by <=9q, and J(x_h)a_0/(1+x_h) differs from 1/8 by <=4q. The factors s^2(1+s) and s+2s^2 are each 5-Lipschitz on [0,1]. Since 2*(3/8)-3*(1/4)=0, the absolute contribution of x_h to Psi is at most

    2*13q+3*14q+5q*(3/8+1/4)<100q.

Adding all three bounds gives

    |Psi|<=1000q.                                             (B)

These estimates do not require identifying or separating phases: the functional is linear and depends only on the representative of each point.

## 3. Quantitative phase interpolation

In the analytic phase equation take disk radius R=1/(20q), so r=1/20. The F arguments have modulus <=1/19, because x>=1-q and |q^j z|<=1/20. The product bounds give |F|<=2 and |F|>=1/2 there. Thus the kernel norm is <=4r/(1-q)<1/4, the D_O norm <=4m_O, and the analytic f_O norm <=6m_O. In particular |c_O|,|M_O|<=2m_O, and the exact derivative formula yields |f'_O(0)|<=5q m_O. Cauchy estimates on this disk give, for |u|<=1,

    |f_O(u)-c_O-q(c_O-M_O)u/(1-q)| <= 2500 m_O q^2 |u|^2,

since 6*400/(1-20q)<=2500. Consequently

    |f_O(u)-c_O|<=8q m_O |u|,    |f_O(u)|<=3m_O.              (C)

As in the previous manuscript, the actual phase masses for 0<y<=1 are y(1+y)G(qy)f_O(y); the fixed disk extends beyond this interval.

For 0<=z<=1, G(z)<=3 and |G(z)-(1+z)|<=4q, since G(qz)<=1+2q. For 1<a<=1/q, Theta(a)/a=(1+1/a)G(qa)G(q/a)<=8. The shift formula therefore bounds the absolute j-tail in (8) of the previous manuscript by

    Theta(z_l) sum_(j>=l+1)(q/z_l)^j/Q_j <=10 q^(s_l),
    s_l=(l+1)(l+2)/2.                                        (D)

This also bounds |r(tau,z_l)| for l>=0, since its additional denominators are >=1.

## 4. Quantitative residual for n>=2

In each phase compare the actual boundary sum with the leading sum L_l whose exact total is -c_O tau q. The following bounds correspond to the three regions of section 4 of the preceding manuscript.

For l<0, u_l<=tau<=q, and the geometric sum S has 0<=S-1<=2(u_l+tau q), S<=2. By (C) and G(z_l)<=3, the pointwise error is at most

    3u_l [16q m_O u_l +4m_O(u_l+tau q)]
      <=15m_O u_l(u_l+tau q).

Summing gives <=40m_O tau^2, using sum u_l<=2tau and sum u_l^2<=2tau^2.

For 0<=l<n, u_l<=1. The factor (1+u)/(1+(1-q^j)u) differs from 1 by <=q^j u. By (C), the difference bracket from c_O is <=11q m_O u_l. Hence (D) bounds the error by 110m_O q^(s_l+1)u_l^2. The sum is <=330m_O tau^2 because u_l<=tau q^(-l-1), and the exponents s_l+1-2(l+1) are 0,0,1,3,... whose q-power sum is <=3.

For l>=n, the actual mass is <=m_O and |r|<=10q^(s_l), while the leading term is bounded by 20m_O q^(s_l+n-l-1). The total is <=60m_O q^(s_n-1). For n>=2 both tau^2 and q^(s_n-1) are <=q^(n+2). Summing all regions and phases (sum m_O<=4) gives

    |H_n(delta_(x_h))/q^(n+1)-Delta| <=2000q,  n>=2.          (E)

## 5. Quantitative first-equation remainder

Now n=1, tau=q, s=qa in (q,1]. We bound the remainders in equations (9)--(11) of the preceding manuscript. All bounds below include factor m=m_O.

For l<=-2 the same estimate as in section 4 gives <=60m q^4<=m q^3. At l=-1, u=qs, the geometric sum has |S-1-u|<=4q^2: the first term differs from u by <=q^2 and the higher terms by <=2q^2. By (C), |f_O(u)-c_O|<=8m q^2. Thus |f_O(u)S-c_O-c_O u|<=24m q^2. Multiplying by G(s)u<=3q and replacing G(s) by 1+s in the leading term costs altogether <=80m q^3. We may use 100m q^3.

At l=0, u=s, put A=q s[(c_O-M_O)+c_O/(1+s)], so |A|<=6m q s. The Taylor bound (C) before dropping the exact 1/(1-q) shows |f_O(s)-c_O-q(c_O-M_O)s|<=2505m q^2. Writing v=q s/(1+s), the ratio (1+s)/(1+(1-q)s)=1/(1-v) differs from 1+v by <=q^2. The cross terms cost <=11m q^2 by (C), so the entire bracket f_O(s)(1+s)/(1+(1-q)s)-c_O differs from A by <=2600m q^2.

The magnitude B of the first j coefficient is

    B=Theta(a)q/(a Q_1)=q(1+q/s)(1+s)(1+epsilon),
    0<=epsilon<=8q,

using G(qs),G(q/a),Q_1^(-1)<=1+2q and (1+2q)^3<=1+8q. Thus B<=5q. Replacing the bracket by A after multiplication by B s costs <=13000m q^3. Replacing B by q(1+s) costs <=204m q^3, since |B-q(1+s)|<=2q^2(1/s+16) and s|A|<=6m q s^2. The terms j>=2 have absolute coefficient sum <=10q^2 by the same geometric bound (D), and bracket magnitude <=11q m s; their total cost is <=110m q^3. Thus the l=0 remainder after its stated quadratic term is <=14000m q^3.

For l>=1 the actual residual is <=20m q^3 by (D). The leading l=1,j=2 term is c_O s q^2 Theta(a)/(a Q_2). Its difference from c_O q^2 s(1+s) is <=68m q^3: the same product estimate as for B gives |Theta(a)/(a Q_2)-(1+s)|<=2q(1/s+16), and |c_O|<=2m. The remaining j>=3 terms for l=1 are <=20m q^4 by the extra ratio q/z_1<=q^2, and all l>=2 leading terms are <=40m q^4 by the exponent s_l-l>=4. Thus the l>=1 remainder is <=100m q^3.

Adding the four regions yields total phase remainder <=15000m q^3. The exact quadratic correction is the previous manuscript's (12), whose sum is Psi; its bound is (B). Since sum m<=4, we obtain

    |H_1(delta_(x_h))/q^2-Delta| <=60000q+1000q.              (F)

Combining (A),(E),(F) proves the single uniform bound, for all n,h>=1,

    |H_n(delta_(x_h))/q^(n+1) -(3-e)| <= 100000q.             (G)

This is the effective version of the crucial uniform boundary limit.

## 6. Explicit positive fixed point and mass at zero

Take q=1/b<=10^(-7). Because 1/4<3-e<1/3 and the error in (G) is at most 1/100,

    1/5 <= H_n(delta_(x_h))/q^(n+1) <= 1/2

for every n,h. The rank-boundary coefficients obey d_(n,n+1)=Q_n>=1-2q>=1/2 and d_(n,h)<=2 (the geometric bound in the previous manuscript). Thus the fixed-point operator K there has norm bounded by

    2[(1/2)q^2/(1-q)+2q/(1-q)] <5q.

Its forcing sequence is in [1/5,1], since it is H_n(delta_(x_1))/(q^(n+1)Q_n). The unique fixed point differs from the forcing by at most 10q in sup norm. It is strictly positive, has norm <=2, and yields beta_1=1 and sum_(h>=2)beta_h<=3q^2.

Finally the mass at zero is m_zero=int (x-1)dmu_+. For unit beta_1 the weighted translation-chain comparison costs <=200q in this integral, using |x-1|<=10exp(x/10). Replacing p_k by 1/k! and k-r by k costs <=21q by the weight and first moment bounds in section 1. The Poisson-chain value is exactly 1. The remaining base measure has total mass <=3q^2, hence mu_+ weighted norm <=10q^2 by section 1 and contribution to m_zero of absolute value <=100q^2. Therefore

    m_zero >= 1-221q-100q^2 >0.

The construction in the previous manuscript now applies at every such reciprocal q with explicit positive beta, gamma, and mass at zero. Normalization gives a probability whose moments satisfy the original rank recurrence at every n. This completes the explicit theorem.

The endpoint arithmetic was checked with Python Fraction; all estimates are analytical and independent of empirical moment testing. The cutoff is conservative, not optimal. The small reciprocal denominators and nonreciprocal algebraic exceptions remain open.
