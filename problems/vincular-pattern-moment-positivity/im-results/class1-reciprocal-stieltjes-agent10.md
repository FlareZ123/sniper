# Stieltjes positivity at all sufficiently small reciprocal integers

Agent 10, 2026-12-01. **New complete theorem for an infinite family of subunit parameters.** Independent mathematical review and scoped priority review pending. No new original count: Deb P1.7.2a has already been disproved.

**Theorem.** There is an integer b0 such that, for every integer b>=b0, the Class 1 vincular-pattern occurrence polynomials P_n(1/b) form a Stieltjes moment sequence. The representing probability is countably atomic on {0} union {1-q^h:h>=1} union affine orbit points above 1. Its construction solves all rank moment identities, not merely the local spectral equation. Together with [all-transcendental subunit exclusion](class1-bilateral-levels-agent13.md), this shows that no interval around any of these reciprocal points is Stieltjes. No explicit numerical b0 is asserted.

The proof uses the [all-level positive reciprocal spectral groups](class1-reciprocal-positive-groups-agent10.md), the [rank and spectral identities](class1-complete-disproof-agent16.md), and the [positive phase preconditioning](class1-phase-tail-agent10.md). We establish a uniform boundary estimate including the exceptional first equation, then solve the missing rank constraints by a contraction on bounded sequences.

## 1. Uniform spectral solution and chain approximation

Throughout, q=1/b tends to zero through reciprocal integers with b>=3. All O-constants are absolute for sufficiently small q unless otherwise specified; uniformity in base index h>=1 and rank index n>=1 will be explicit. Write x_h=1-q^h, Q_j=(q;q)_j, Q_inf=(q;q)_inf, F(z)=(z;q)_inf, G(z)=(-z;q)_inf, H(z)=G(qz).

For a finite base measure beta supported on the x_h, let gamma=T(beta+gamma) be the unique bounded spectral solution above 1; lambda is gamma translated by -1, and mu_+=beta+gamma. The operator T consists of maps T_j(x)=1+q^j x weighted by W_j(x)=rho(x)E_j(x), with original multiplier rho=g/h_product and inverse coefficients E_j defined in the reciprocal-group note. For beta>=0 the preceding reciprocal-group theorem gives gamma>=0. First work with beta=delta_(x_h) of mass one.

We need uniform exponential moments and a small-q approximation. The original signed dilation coefficients satisfy sum_(j>=1)c_j=O(q), with c_j=q^(j(j+1)/2)/Q_j, by Q_inf>=1-q/(1-q). Ordinary Neumann expansion gives sum_(j>=1)|E_j(x)|=O(q) uniformly for x>=0. On allowed positive support x>=1-q,

    rho(x)=(1+O(q))/(1+x)

uniformly, since 1<=g(x)<=1/(1-q) and h_product(x)=(1+x)G(q/x), where 1<=G(q/x)<=exp(q/((1-q)x)). Thus for any fixed sufficiently small theta>0 the absolute constituent norm of T on measures above 1 with weight exp(theta x) is bounded by

    exp(theta)(1+O(q))/2 < 1

for sufficiently small q: every map increases x by at most 1. Its action on base measures is bounded in this weighted norm, and T-T_0 has weighted norm O(q) on both supports. Consequently the spectral solution has a uniform exponential-moment bound for each unit base. The same holds for any finite signed linear combination, with bound proportional to the total variation of beta.

Let gamma^(0) be the solution using T_0 alone, and lambda^(0) its translate. The resolvent identity

    gamma-gamma^(0)=(I-T)^(-1)(T-T_0)(beta+gamma^(0))

gives weighted total variation O(q), uniformly in h. The translation-only lambda has atoms at x_h+m, m>=0, with weights a_m=prod_(i=0)^m rho(x_h+i). For every fixed m, uniformly in h,

    x_h+m -> m+1,  a_m -> 1/(m+2)!.

The weights have a uniform exponential tail by the same norm bound. Hence in bounded continuous tests, and tests of at most linear growth, mu_+ tends uniformly in h to the unnormalized positive Poisson chain with mass 1/k! at integers k>=1, while lambda tends to the chain with mass 1/(k+1)! at k>=1. No original rank identities have yet been imposed.

## 2. Uniform analytic phase interpolation up to y=1

The original bounded spectral equation is A lambda=rho mu_+. Its positive q-binomial preconditioning gives (I+L)lambda=B(rho mu_+), where the positive dilation weights at exponent j are

    B_j(x)=q^j/[Q_j prod_(i=1)^j(1+q^i x)],   j>=0,
    L_j(t)=[t/(1+t)] q^j /
       prod_(i=1)^j[(1+t q^i)(1-t q^i/(1+t))],   j>=1.

For completeness this follows by left multiplying A by B. The common product denominator telescopes under dilation, and the coefficient at j>=1 is obtained from

    sum_(k=0)^j (-1)^k q^(k(k+1)/2) q^(j-k)
           /[Q_k Q_(j-k)(1+(1-q^k)t)].

Divide by q^j/Q_j, use 1+(1-q^k)t=(1+t)(1-zq^k), z=t/(1+t), and expand geometrically. The finite q-binomial identity and its elementary generating function give Q_j z/prod_(i=1)^j(1-zq^i), yielding L_j. Absolute convergence follows from bounded constituent norms for fixed q.

Disintegrate on multiplicative q-orbits O (all measures are countably atomic). Define the bounded weights

    d(x)=rho(x)/[x Q_inf H(x)],    J(t)=1/[(1+t)H(t)F(qt/(1+t))],

and for each occupied orbit

    D_O(z)=sum_(x in O) d(x)mu_+({x})F(qz/x)
               -sum_(t in O) J(t)lambda({t})F(qz/(1+t)),
    c_O=D_O(0),
    M_O=sum_(x in O) d(x)mu_+({x})/x
               -sum_(t in O) J(t)lambda({t})/(1+t),
    m_O=mu_+(O)+lambda(O).

All d,J and their displayed reciprocal-weighted versions are uniformly bounded on the relevant support for small q. In particular |c_O|+|M_O|<=C m_O, and sum m_O<=C uniformly over unit bases.

For any y in O with 0<y<=1, every positive mu_+ input in O is >=y: if x<y<=1, then x is a base point >=1-q, whereas y/x must be at least b, impossible since b(1-q)>1. Dividing the positive phase equation by yH(y), the j>=0 B coefficients become d(x)F(qy/x) times the mu_+ mass; the j>=1 L coefficients become J(t)F(qy/(1+t)), and at j=0 the identity coefficient differs from the latter expression by 1/[y(1+y)H(y)]. The missing L inputs with t<y are precisely q^j y, j>=1. Therefore

    f_O(y):=lambda({y})/[y(1+y)H(y)]
      =D_O(y)+sum_(j>=1) K_j(y) f_O(q^j y),
    K_j(z)=q^j z F(qz/(1+q^j z))/F(q^(j+1)z/(1+q^j z)).       (1)

This equation has a uniformly controlled analytic solution on a disk of radius r/q for sufficiently small fixed r>0. Indeed for |z|<=r/q the arguments of F in D and K stay in a fixed small disk, since x>=1-q and |q^j z|<=r. Product bounds |F(w)|<=exp(|w|/(1-q)) and |F(w)|>=1-|w|/(1-q) give uniform upper bounds and denominators bounded away from zero. In particular sum_j |K_j(z)|<=C r/(1-q)<1/2 by taking r small, and ||D_O||<=C m_O on the disk. Neumann inversion yields a unique analytic f_O there with sup norm <=C m_O. The actual phase values in (1) on 0<y<=1 are bounded by C m_O, as seen directly from the equation before substituting f into the missing positive tail; there the terms are J(t)lambda({t})F(qy/(1+t)), bounded in total by C m_O. The same contraction on bounded functions on the phase points y<=1 identifies these values with the analytic f_O. Take q small enough that r/q>=2.

Differentiation at zero gives exactly

    f_O(0)=c_O,    f'_O(0)=q(c_O-M_O)/(1-q),

since F'(0)=-1/(1-q) and K'_j(0)=q^j. Cauchy's estimates on the radius-r/q disk yield, uniformly for |u|<=1,

    f_O(u)=c_O+q(c_O-M_O)u/(1-q)+O(m_O q^2 |u|^2).            (2)

Thus the actual masses at y<=1 in every phase are

    lambda({y})=y(1+y)G(qy)f_O(y).                             (3)

For unit beta define Delta=sum_O c_O. By the chain approximation of section 1 and d(x)->1/[x(1+x)], J(t)->1/(1+t) uniformly on bounded support intervals, we have uniformly in h

    Delta -> 1/2-sum_(k>=2) 1/[(k+1)k!] = 3-e >0.             (4)

The equality uses the translate relation between lambda and gamma. The uniform exponential tail justifies the limit of sums; d and J are uniformly bounded everywhere on their respective supports.

## 3. Exact rank-boundary residual and leading lattice identity

The rank polynomials are characterized by m_0=1 and

    m_(n+1)=integral S_n(x)dmu(x),
    B_a(x)=prod_(i=0)^(a-1)(x-1+q^i), S_n(x)=sum_(a=0)^n x^(n-a) B_a(x).

On the positive allowed support A_sum(x)=sum_(a>=0)B_a(x)/x^a=x+g(x). Hence setting D_n(x)=sum_(a>=n+1)x^(n-a)B_a(x), the desired identity is integral D_n dmu=integral x^n g(x)dmu. At zero set D_n(0)=0; its mass has no effect for n>=1.

Let n>=1, tau=q^n, N=n(n+1)/2. Since tau<1-q, the spectral equation multiplied by h_product(y)y^n on y>tau gives exactly the rank RHS integrated against mu_+. This multiplication and summation are justified by the exponential moment and bound h_product(y)<=C_tau(1+y) for y>=tau. Subtract the spectral terms from D_n(1+u) to define R_n(u). For z=u/tau and u<=tau, no output q^j u>tau occurs, and

    r(tau,z):=R_n(tau z)/q^N
      =G(z)/G(q u) * sum_(s>=0) prod_(i=1)^s(u+tau q^i)/(1+u)^(s+1).

For u>tau the absolutely convergent reciprocal-product expansion of D_n gives the remaining spectral tail. Choose a representative a in (1,1/q] for each phase, z_l=a q^(-l), u_l=tau z_l, l in Z. Then for l>=0, the cutoff q^j u_l>tau corresponds to j<=l, including at a=1/q, and

    r(tau,z_l) = Theta(z_l)/G(q u_l)
           * sum_(j>=l+1) (-q/z_l)^j/[Q_j(1+(1-q^j)u_l)],
    Theta(z)=G(z)G(q/z).

For l<0 use the full-tail formula. These formulas follow by factoring the B_(n+1) product; for u>tau the local spectral expansion is valid since u>q^(n+1). The rank condition for n>=1 is therefore exactly

    sum_(h>n) d_(n,h) beta_h = H_n(beta),                       (5)
    d_(n,h)=D_n(x_h)/q^N,
    H_n(beta)=-sum_O sum_(l in Z) r(tau,z_l)lambda({u_l}).

The map H_n is linear in beta. The sums are absolutely convergent by the forthcoming bounds (or exponential moment and spectral truncation). The coefficients d_(n,h) vanish for h<=n because B_a(x_h)=0 for a>h.

The leading lattice identity needed here is especially simple:

    sum_(l<0) z_l G(z_l)
     + sum_(l>=0) z_l Theta(z_l) sum_(j>=l+1)(-q/z_l)^j/Q_j = -q.       (6)

Indeed the l<0 sum telescopes to q(G(a)-1), using zG(z)=q(G(z/q)-G(z)). For l>=0 use Theta(aq^(-l))=a^l q^(-l(l+1)/2)Theta(a), then set j=l+1+s. The second sum is

    q Theta(a) sum_(s>=0) a^(-s) q^(-s(s-1)/2)
                sum_(j>=s+1)(-1)^j q^(j(j-1)/2)/Q_j.

The full Euler sum is F(1)=0, and the partial sum through s equals (-1)^s q^(s(s+1)/2)/Q_s, by direct induction. Therefore this expression equals

    -q Theta(a) sum_(s>=0)(-q/a)^s/Q_s = -q G(a).

Rearrangements are absolutely convergent by Gaussian-in-l bounds from the shift formula, with the original absolute j-tail geometric. The last equality is the elementary q-binomial product identity. This proves (6).

## 4. Uniform boundary estimate for every n>=2

We claim, for every unit base and uniformly in h>=1 and n>=2,

    H_n(delta_(x_h))=q^(n+1)(Delta+O(q)).                       (7)

In each phase let L_l denote the contribution to (6) multiplied by c_O tau: namely c_O u_l G(z_l) for l<0 and c_O u_l Theta(z_l) sum_(j>=l+1)(-q/z_l)^j/Q_j for l>=0. Their sum is exactly -c_O tau q.

For l>=0, put s_l=(l+1)(l+2)/2. The shift formula and Q_inf bounded below imply the uniform estimate

    Theta(z_l) sum_(j>=l+1) (q/z_l)^j/Q_j <= C q^(s_l).        (8)

Indeed the first term after cancellation, apart from 1/Q_(l+1), is q^(s_l)Theta(a)/a, and Theta(a)/a is uniformly bounded for 1<a<=1/q: G(a)=(1+a)G(qa), qa<=1. The geometric remaining ratio is <=q. Thus also |r(tau,z_l)|<=C q^(s_l) for all real tau>=0.

For l<0 we have z_l<=1 and u_l<=tau. Substitute (3) into the full-tail formula. Its contribution equals

    G(z_l) u_l f_O(u_l) S(u_l,tau),
    S(u,tau)=sum_(s>=0) prod_(i=1)^s (u+tau q^i)/(1+u)^s.

Here S=1+O(u+tau q) by the geometric bound on its factors. Also f_O(u)-c_O=O(m_O q u) by (2). The error from L_l is at most C m_O u_l(u_l+tau q). Summing over l<0 gives O(m_O tau^2), since the z_l form a geometric sequence bounded by 1.

For 0<=l<n we have u_l<=1. Again substitute (3) into the spectral tail; its contribution is

    Theta(z_l) u_l sum_(j>=l+1) (-q/z_l)^j/Q_j
          * f_O(u_l) (1+u_l)/(1+(1-q^j)u_l).

The final ratio differs from 1 by at most q^j u_l. By (2),(8), its error from L_l is bounded by C m_O q^(s_l+1)u_l^2. Since u_l<=tau q^(-l-1), the sum of these errors is <=C m_O tau^2: the exponents s_l+1-2(l+1) are nonnegative and grow quadratically (the first two are zero).

For l>=n, without assuming interpolation, use actual atom mass <=m_O and |r|<=C q^(s_l), while |L_l|<=C m_O q^(s_l+n-l-1). The resulting total tail error is O(m_O q^(s_n-1)), by the rapidly increasing exponents. For n>=2 both tau^2 and q^(s_n-1) are <=q^(n+2). Summing over phases, whose m_O sum is uniformly bounded, and using (6), proves (7).

## 5. The first equation: a cancellation at the large phase

For n=1, tau=q, the previous crude error O(tau^2) is of the same size as the leading term. We refine it exactly to first order in the phase parameter s=qa in (q,1]. All error constants remain absolute and uniform in phases, with factor m_O. Compute the difference of the actual phase contribution from the leading L_l sum in section 4.

For l<0, all l<=-2 have z_l<=q and total error O(m_O q^4). At l=-1, z=s, u=qs. The exact geometric sum satisfies S(u,q)=1+u+O(q^2) uniformly. By (2) f_O(qs)=c_O+O(m_O q^2). Since G(s)=1+s+O(q) uniformly for s<=1, the l=-1 error is

    q^2 c_O s^2(1+s)+O(m_O q^3).                              (9)

At l=0, z=a=s/q, u=s<=1. Use (2) and the ratio expansion

    f_O(s)(1+s)/(1+(1-q)s)-c_O
       =q s[(c_O-M_O)+c_O/(1+s)]+O(m_O q^2)

uniformly. In the spectral tail the j=1 term of Theta(a)(-q/a)/Q_1 is

    -q(1+q/s)(1+s)(1+O(q)).

Multiplying by u=s and the bracket, the factor q/s only adds O(m_O q^3), including for s as small as q. Terms j>=2 have total absolute error O(m_O q^3), since their geometric ratio is <=q and the difference bracket is O(m_O q). Hence the l=0 error equals

    -q^2 s^2[(1+s)(c_O-M_O)+c_O]+O(m_O q^3).                  (10)

For all l>=1 the actual residual contribution is O(m_O q^3) by (8). The leading L_l sum here is dominated by l=1,j=2. Using Theta(a/q)=a Theta(a)/q and u_1=s/q gives that term as

    c_O s q^2 Theta(a)/(a Q_2)
       =c_O q^2 s(1+s)+O(m_O q^3).

The other terms are O(m_O q^3), by (8) and the geometric j-tail (for l>=2 the exponent s_l-l is at least 4). Therefore the error from l>=1 is

    -q^2 c_O s(1+s)+O(m_O q^3).                              (11)

Combining (9)--(11), the entire phase error is

    q^2 [s^2(1+s) M_O - (s+2s^2)c_O]+O(m_O q^3).             (12)

This correction vanishes in the limit when summed over phases for each unit base. To verify the uniform claim, view its bracket as a bounded linear test of mu_+ and lambda, with phase parameter s(y)=q a(O_y) in (q,1]. Replacing them by their translation chains costs O(q) in total variation, by section 1, since all d,J and reciprocal weights are uniformly bounded. For each fixed chain point x_h+m with m>=1, eventually x_h+m lies in (1,1/q], so s=q(x_h+m)->0 uniformly in h. Uniform tails allow restriction to finitely many m. At the single chain point x_h in (q,1), s=x_h->1 uniformly in h. Its contributions to c and M from the chain are respectively

    d(x_h)-J(x_h)a_0 -> 1/2-1/4=1/4,
    d(x_h)/x_h-J(x_h)a_0/(1+x_h) -> 1/2-1/8=3/8,

since a_0=rho(x_h)->1/2. Their combination 2(3/8)-3(1/4)=0. Linearity makes this argument valid even if other points share a phase. Thus the sum of brackets in (12) is o(1), uniformly over all h, and (6) gives

    H_1(delta_(x_h))/q^2 = Delta+o(1).

Together with (4),(7), this proves the critical uniform estimate for **all** n>=1, h>=1:

    sup_(n,h>=1) |H_n(delta_(x_h))/q^(n+1) - (3-e)| -> 0.      (13)

All bounds are on analytic spectral solutions, not numerical moment determinants.

## 6. Solve every original rank identity simultaneously

Set beta_1=1 and seek beta_(n+1)=q^(n+1) z_n for n>=1, with z in the Banach space of bounded real sequences. For h>n the rank-boundary coefficients d_(n,h) satisfy

    d_(n,n+1)=Q_n,   0<=d_(n,h)<=C

uniformly in n,h and small q. To see this, B_a(x_h)=q^(a(a-1)/2) prod_(i=0)^(a-1)(1-q^(h-i)) for a<=h. In d_(n,h) the first term a=n+1 is at most 1/(1-q), and each successive extra term is bounded geometrically by the factor q^(n+1)/(1-q). For h=n+1 the first term is the only one, with product Q_(n+1)/(1-q^(n+1))=Q_n. In particular Q_n=1+O(q) uniformly.

By linearity and (5), the complete set of rank identities for n>=1 is equivalent to

    z_n = f_n + (K z)_n,
    f_n=H_n(delta_(x_1))/(q^(n+1)Q_n),
    (Kz)_n = Q_n^(-1) [
       sum_(h>=2) q^h z_(h-1) H_n(delta_(x_h))/q^(n+1)
       - sum_(r>=1) q^r d_(n,n+1+r) z_(n+r) ].

The first sum is well-defined by the uniform estimate (13); its operator norm is O(q^2). The second has norm O(q). Therefore ||K||=O(q)->0, and f_n->3-e uniformly in n. For all sufficiently small reciprocal q, the unique fixed point z=(I-K)^(-1)f satisfies

    sup_(n>=1)|z_n-(3-e)| -> 0.

As 3-e>0, every z_n is strictly positive for sufficiently small q. We have constructed a finite nonnegative beta with beta_1=1, beta_h>0 for h>=2 and sum_(h>=2)beta_h=O(q^2). The all-level spectral positivity theorem makes its gamma nonnegative. By the uniform weighted bounds of section 1 the resulting mu_+ has finite exponential moments. The fixed point imposes (5) exactly for every n>=1 and hence the original rank identities for those n.

The n=0 rank identity is integral x dmu = integral 1 dmu. Choose the mass at zero to be

    m_zero = integral (x-1)dmu_+(x).

By section 1 and O(q^2) remaining base mass, mu_+ converges in first moments to the unnormalized positive Poisson chain with mass 1/k! at k>=1. Its mean integral tends to e and total mass to e-1. Thus m_zero->1, so it is positive for sufficiently small q. Add m_zero delta_0 and divide by the positive total mass. This is a probability with all moments, and satisfies the n=0 identity by construction. The atom at zero leaves the n>=1 identities unchanged, and normalization preserves all of them.

Since S_n is a polynomial of degree at most n, the rank identities recursively determine each moment from the preceding ones starting with m_0=1. The exact permutation rank recurrence proves that these unique moments are P_n(q). The constructed probability is therefore a Stieltjes representing measure for every sufficiently small reciprocal q, proving the theorem.

## 7. Scope

This positive family does not conflict with the already verified negative solution of the universal original, nor with the all-transcendental exclusion. Rather it proves that the stronger possible conjecture of exclusion throughout 0<q<1 is false for Class 1. Since the Stieltjes set is closed and the negative set contains every transcendental subunit point, the positive reciprocal points cannot have positive intervals around them. The theorem leaves the threshold b0 unspecified in its current presentation (the displayed uniform estimates could be made quantitative), small denominators b=2,3,... unresolved, and shifted coefficientwise Hankel positivity untouched. It does not assert that the positive set consists only of reciprocals. The proof uses the new all-order reciprocal spectral positivity theorem, whose independent review is pending; both manuscripts should be reviewed together. No new original-problem count until a distinct original problem and priority are established.

A floating-point direct recurrence sanity check at b=30,50,100 gave normalized first residuals approximately 0.298,0.291,0.286, trending to 3-e=0.281718..., but the result is purely analytic and does not rely on any finite truncation or numerical certificate.


**Quantitative follow-up:** [explicit threshold b>=10^7](class1-reciprocal-explicit-agent10.md) gives a uniform error <=100000q, and explicit positive fixed point and zero mass. Independent review pending.
