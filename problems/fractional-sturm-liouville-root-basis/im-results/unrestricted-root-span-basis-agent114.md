# Classification of root bases on the exact nonzero spectral span, without endpoint restrictions

Agent 114, author-level companion theorem, 2026-12-15. **Not independently reviewed; external priority HOLD.** This is a separate extension of the 2019 source candidate, not another original solved-question count. The new positive regimes on a proper hyperplane are not positive full-space regimes. All analytic proofs below are human mathematics, not Lean formalizations.

## 1. Statement

Let 1<p<infty, p'=p/(p-1), a>0, gamma>1-1/p, delta>1/p, and zeta=gamma+delta-a>0. Write

    T=I^a - [Gamma(zeta)/Gamma(gamma)] x^(gamma-1) (I^delta .)(1)

on complex X=L^p(0,1). Denote the closure of the algebraic sum of its nonzero full generalized eigenspaces by M. Define G=a+1-1/p and D=a+1/p. A finite-bracket decomposition means a Schauder decomposition into finite sums of full nonzero generalized eigenspaces, in some ordering.

Assume (a,zeta)!=(1,1), excluding the vacuous zero spectral span of the exceptional quasinilpotent operator. Then M admits a finite-bracket decomposition **if and only if** one of the following holds:

* a=2, gamma<G and delta<D;
* a=2, delta>D and zeta<=3 (which forces gamma<G);
* 0<a<2, zeta=a+1 and gamma<G (which forces delta>D).

In the positive cases the large simple eigenvectors, or the large two-dimensional generalized eigenspaces at a=2,zeta=3, in natural frequency order plus a finite initial block form a Schauder decomposition. At p=2 the constituent vectors can be chosen to form a Riesz basis of M.

On all of X (allowing also the zero root space if nontrivial), a finite-bracket root decomposition exists **if and only if** a=2, gamma<3-1/p and delta<2+1/p. In particular removing the restriction delta<=a in the previous companion theorem does not create any extra full-space fractional-order positive cases. It does create genuinely different positive spectral-span regimes.

The proof uses the exact completeness and zero-kernel theorem in [general-completeness-defect-agent114.md](general-completeness-defect-agent114.md), immutable blob 55b03961dbf21c0c71669867ca2282ba603bf7b4. It identifies M=X when delta<=D, and otherwise M=ker h, h(f)=int (1-t)^(delta-a-1)f(t)dt. The zero generalized eigenspace equals ker T, which is one-dimensional iff gamma>G, otherwise zero. The exceptional (a,zeta)=(1,1) has no roots. In the present note all assertions concern full generalized eigenspaces; at double zeros do not substitute ordinary eigenvectors alone for those spaces.

## 2. Spectral tools and general obstructions

Use f_b(z,x)=x^(b-1) E_(a,b)(z x^a), where E_(a,b)(z)=sum_(k>=0) z^k/Gamma(ak+b). Put V=I^a, g=x^(gamma-1), Lf=(I^delta f)(1), tau=Gamma(zeta)/Gamma(gamma), R(z)=(I-zV)^(-1), and D_0(z)=Gamma(zeta) E_(a,zeta)(z). The beta integral, entire Volterra resolvent and rank-one resolvent identity give

    phi(z)=R(z)g=Gamma(gamma) f_gamma(z),
    LR(z)f=int f_delta(z,1-t) f(t)dt,
    (I-zT)^(-1)=R(z)-z f_gamma(z) <f_delta(z,1-.),.>/E_(a,zeta)(z).       (1)

Here and below the dual pairing is bilinear. The eigenvalues are 1/z at zeros z of E_(a,zeta); simple zeros give rank-one spectral projections

    P_z=f_gamma(z) <f_delta(z,1-.),.>/E'_(a,zeta)(z).                    (2)

The full root subspace at any nonzero zero is finite-dimensional since T is compact. In particular, if the denominator has a zero of multiplicity m, (1) shows its resolvent pole has exactly order m: phi(z) and LR(z) are nonzero there because R is invertible, g and L are nonzero. Its geometric multiplicity is one by the rank-one eigenvector equation. The full root space therefore has one Jordan block of length m.

Two obstruction principles will be used. First, if consecutive distinct full root spaces contain unit vectors u_n,u_(n+1) with ||u_n-u_(n+1)|| tending to zero, no uniformly bounded finite-bracket partial sums can exist. Indeed a partition of the sequence into finite blocks has arbitrarily late adjacent pairs in different blocks; a partial projection separating them has norm at least 1/||u_n-u_(n+1)||.

Second, when M=X and ker T is nonzero, a decomposition into nonzero root spaces cannot exist. Every bounded partial projection of such a decomposition agrees on a dense algebraic sum with the corresponding finite sum of Riesz projections, so it annihilates ker T. Convergence to the identity is impossible. Allowing a zero bracket cannot repair this: its bounded coordinate, followed by the finite-dimensional primary projection onto ker T in that bracket, would vanish on the dense nonzero root span and be the identity on ker T.

We also use dual transfer when M=X. For a finite-bracket partial projection P, its restriction to each nonzero root space is either identity or zero. It commutes with T by density (or because it equals a finite spectral sum) and hence with each Riesz projection Q_z; P Q_z is Q_z or zero accordingly. Transposing this identity shows that P' acts with the same mask on the corresponding reflected dual full root spaces of T'. Thus a uniformly bounded family of partial projections on X gives a uniformly bounded family of projections acting by the same increasing finite masks on dual root combinations. Any obstruction to such masks on the dual refutes the original decomposition. No dual basis theorem is assumed. The reflected transpose of T interchanges gamma,delta and p,p'.

## 3. Negative cases for a outside the second-order line

### 3.1. a>2

The two dominant exponential terms near the negative ray give, with theta=pi/a, c=cos(theta)>0, s=sin(theta)>0,

    E_(a,b)(-r^a)=(2/a)r^(1-b)e^(cr)
                     [cos(sr+(1-b)theta)+O(e^(-eta r))]

uniformly for bounded imaginary part of r in a fixed strip and large positive real part, with some eta>0. This is obtained by the same Hankel deformation and pole separation as Section 5 of [basis-classification-agent24.md](../results/basis-classification-agent24.md), exact blob 96d4e0fa022dbcc89d759590c71d514978184e16. There is no need for the earlier assumption delta<=a: b is simply any fixed positive parameter, and beta=a-delta=gamma-zeta may be any real number.

Rouche around the successive cosine zeros gives real simple characteristic zeros r_n, spacing pi/s+o(1). The normalized right eigenfunction has the endpoint model, up to a scalar of modulus one,

    r_n^(1/p) exp[-c r_n(1-x)] sin[s r_n(1-x)+beta theta]

normalized by its positive limiting L^p norm. The model is nonzero for every real beta; the same endpoint rescaling and exponential domination estimates in the cited proof apply for gamma>1-1/p. Dilation continuity on L^p(0,infty) and r_(n+1)/r_n ->1 give adjacent coalescence. This excludes every parameter case a>2 on M itself.

### 3.2. 0<a<2, nonneutral cases

Write z=w^a near the upper transition ray arg w=pi/2, using principal powers there. The Hankel expansion is

    E_(a,b)(w^a)=(1/a) w^(1-b)e^w
                  -sum_(j=1)^J w^(-aj)/Gamma(b-aj)+O(|w|^(-a(J+1))).

It holds uniformly in a sufficiently narrow fixed angular sector around +i infinity. The angle of the contour can be chosen strictly between pi/2 and min(pi,2pi/a-pi/2), so no other poles contribute in that sector. Let m be the first nonzero reciprocal-Gamma coefficient for b=zeta. Unless a=zeta=1, m is 1 or 2: two successive nonpositive integer arguments zeta-a,zeta-2a would force a=1 and zeta=1. Put kappa=zeta-1-am. Rouche, or the contraction for w-kappa Log w=log(a/Gamma(zeta-am))+2pi i n followed by Rouche for the error, gives simple characteristic roots w_n with

    Re w_n=kappa log |w_n|+O(1),    |w_n| comparable to n,
    w_(n+1)-w_n=2pi i+o(1).                                        (3)

For clarity, the local analytic perturbation is O(|w|^-a) after division by the first nonzero algebraic term, and the derivative of the main balance at its zero tends to a nonzero constant. The logarithm has a fixed branch in this sector. The asymptotic remains valid if a=1,zeta!=1.

The eigenfunction f_gamma(w_n^a,x) equals (1/a) w_n^(1-gamma)e^(w_n x) with error in L^p bounded by

    O(R^(1-gamma-1/p))              if gamma<G,
    O(R^-a (log R)^(1/p))          if gamma=G,
    O(R^-a)                       if gamma>G,                       (4)

where R=|w_n|. To verify (4), split x=A/R for a fixed sufficiently large A. On the lower interval use boundedness of E on compact sets and gamma>1-1/p. Above it the remainder is O(R^-a x^(gamma-a-1)); its p-th power integral yields precisely the three alternatives. This estimate does not require delta<=a.

If delta<=D and gamma>G, use the dense-span kernel obstruction. Otherwise for kappa<0 the remaining cases have gamma<=G: if both endpoint inequalities were strict in the supercritical direction, zeta>a+1, the first coefficient would be nonzero and kappa>0. In the case delta>D,gamma>G we therefore cannot have kappa<0. The main exponential in (4) has norm comparable to R^(1-gamma)(log R)^(-1/p), which dominates the error even at gamma=G. It concentrates at x=0 on scale 1/log R. Successive w differ by a bounded amount and their real parts differ by o(1), so after choosing phases adjacent normalized exponentials coalesce (split x<=epsilon and x>epsilon, using the exponential concentration, then epsilon->0). This excludes kappa<0.

If kappa>0, necessarily m=1, since m=2 implies zeta<=a. Thus zeta>a+1. If gamma<=G, then delta>D>a; if gamma>G and delta<=D the dense-span kernel obstruction already applies. In all remaining cases delta>D. The main exponential now has norm comparable to R^(1-gamma+kappa)(log R)^(-1/p). If gamma>=G, its power exceeds -a by delta-a>0, while if gamma<G it dominates the first line of (4). It concentrates at x=1. Remove e^(w_n) as a scalar before normalization and argue as above using x-1. Adjacent coalescence excludes kappa>0.

The only case left is kappa=0, forcing m=1 and zeta=a+1. If gamma>G, delta<D, so the dense-span kernel obstruction applies. If gamma<G, delta>D and Section 5 supplies a positive basis. At equality gamma=G both endpoints are critical, and Section 4 excludes every finite-bracket ordering.

## 4. Both-critical and second-order critical obstructions

### 4.1. Dense bands at a<2,zeta=a+1 or a=2,zeta<=3

Suppose gamma=G and p>=2. For the neutral a<2 case use the roots in (3) with kappa=0, Re w_n bounded, w_n=log a+2pi i n+o(1). Rescale f_gamma by -exp(i arg(w_n)/p) w_n^(gamma-1). The resulting u_n has an exponential leading term with bounded coefficients and a positive common algebraic tail

    |w_n|^(-1/p) x^(-1/p)/Gamma(gamma-a).

For a=2,gamma=3-1/p,zeta<3 use real simple roots

    r_n=pi(n+zeta/2)+epsilon_n, epsilon_n=O(n^(zeta-3)),

and u_n(x)=F_gamma(r_n x), F_b(y)=y^(b-1) E_(2,b)(-y^2). At zeta=3 take the double roots r_n=2pi n, n>=1. These give the same positive tail r_n^(-1/p) x^(-1/p)/Gamma(gamma-2), plus a cosine leading term.

In either case set W_N=x^(-1/p) 1_(x>=C_0/N) for large fixed C_0. For a subset A of the frequency band N<=n<2N with |A|>=cN, we have

    sum_(n in A) u_n = a_A W_N + e_A,
    a_A comparable to N^(1-1/p),  ||e_A||_p<=C N^(1-1/p).              (5)

Indeed, each next-order algebraic remainder has norm O(N^-1/p) on x>=C_0/N; integrate its power x^(-1/p-a) (or a=2). The small interval contributes O(N^-1/p) per vector by gamma>1-1/p and boundedness of the characteristic series there. For the oscillatory sum, the shifted frequencies differ from an integer lattice by bounded quantities. The L^2 bound O(sqrt(N)) follows by Taylor expanding the bounded frequency shifts in e^(epsilon_n x), applying Fourier orthogonality on the length-one or length-two circle, and summing the exponential series. The L^infty bound is O(N). Interpolation for p>=2 gives O(N^(1-1/p)). The estimates are uniform over all A.

Since ||W_N||_p=(log(N/C_0))^(1/p), positive-tail-dominated normalized sums from any two dense adjacent bands converge to one another in norm: W_N-W_(2N) has bounded norm and their norms diverge. For any increasing finite masks that eventually contain each root, a sufficiently late dyadic band is entirely included by some mask; sufficiently later bands are empty. Along successive bands one finds an included density >=1/2 followed by an included density <1/2. The selected vectors in the first band and excluded vectors in the second are both dense. Their normalized sums coalesce by (5), contradicting the uniform bound of the separating projection.

For both-critical parameters with p<2, delta=D, M=X, and the transpose has critical right endpoint with exponent p'>2. Use dual transfer from Section 2. This also covers a=2,zeta=3, where the vectors used are ordinary eigenvectors in the double full root spaces. No simplicity at those roots is needed for the obstruction.

### 4.2. a=2,zeta<3, one critical endpoint, p<2: exact-frequency mask proof

Here gamma=3-1/p, delta<D and 1<p<2. The previous [second-order-lp-agent114.md](second-order-lp-agent114.md), Section 5, assumed delta<=2 to replace the exact frequencies by the nominal lattice with a small enough error. We remove that assumption. For 0<zeta<3 the large simple real roots r_n are increasing and their shifts epsilon_n have bounded variation on each parity subsequence. In detail the signed Laplace remainder is

    F_b(y)=cos(y+theta_b)+K_b(y), theta_b=(1-b)pi/2,
    K_b(y)=(sin(pi b)/pi) int_0^infty e^(-sy) s^(2-b)/(1+s^2) ds,

for 0<b<3; hence sin epsilon_n=(-1)^n K_zeta(r_n) and |K_zeta| is decreasing. This proves parity bounded variation even when epsilon_n is not absolutely summable.

Use the definitions and tail estimates (10)-(13) of the cited Section 5, but define C(c)=sum c_n cos(r_n x+theta_gamma) at the **exact** frequencies. The common tail and E(c) estimate remain valid without the nominal-frequency error, and integration by parts against x^(-1/p')/log(N/C_0)^(1/p') remains valid since r_n comparable to N. Thus for a selection S with partial projection norm <=M_0 and bounded coefficients c_n on [N,4N) cancelling the full tail, whenever ||C(c)||_p<=C N^(1-1/p),

    |sum_(n in S) c_n r_n^(-1/p)| <= C(1+M_0) N^(1-1/p)/log(N/C_0)^(1/p),
    ||C(1_S c)||_p <= C(1+M_0) N^(1-1/p).                            (6)

We detail both new frequency controls. On B=[N,2N), w_n=(N/r_n)^(1/p) are bounded above/below and decreasing. For j=0,1,2 and every real t, the full-band cosine sums with coefficients w_n^j e^(i pi n t) have L^p norm O(N^(1-1/p)), uniformly t. Split the cosines into two exponentials. With psi(x)=pi(zeta/2)x+theta_gamma the variable multiplier is w_n^j exp(+/- i epsilon_n x) on the lattice exp(i pi n(t+/-x)). Its sup and variation on each parity are bounded uniformly in x. Abel summation gives the shifted parity Dirichlet bound C min(N,1/dist(t+/-x,Z)), which has the asserted norm on any interval of length one. The same bound holds on the adjacent band, and for constant coefficients. This proves admissibility of the following tests without imposing a rate on epsilon_n.

Put A=S intersect B, d=sum_A w_n/sum_B w_n, P_A(t)=sum_A w_n exp(i pi n t), P_B likewise, Q=P_A-d P_B. The first test c_n=exp(i pi n t)-P_B(t)/sum_B w_n cancels the tail, and (6) gives

    ||Q||_infty <= C(1+M_0) N/log(N/C_0)^(1/p).                     (7)

For the second test take c_n=w_n(exp(i pi n t)-m_2(t)) with m_2=sum_B w_n^2 exp(i pi n t)/sum_B w_n^2. The full-band norm control just proved applies. The weighted Dirichlet estimate on the length-two circle also gives ||m_2||_p<=C N^-1/p. By the second inequality of (6), integration in t over that circle and the trivial bound ||H(0,.)||_p<=C N give

    ||H||_(L^p((0,2)x(0,1)))<=C(1+M_0) N^(1-1/p),
    H(t,x)=sum_A w_n exp(i pi n t) cos(r_n x+theta_gamma).           (8)

Recover the exponential polynomial despite the nonlattice shifts: substitute t=u-x, multiply 2H by exp(-i psi(x)), integrate 0<x<1, and use periodicity in t. The exact result is

    sum_A w_n exp(i pi n u) (m_n+e_n),
    m_n=int_0^1 exp(i epsilon_n x)dx,
    e_n=exp(-2i theta_gamma) int_0^1 exp[-i(2pi(n+zeta/2)+epsilon_n)x]dx.

The second term e_n=O(1/n) contributes O(1) in sup norm on the band. The first multiplier m_n tends to one and has bounded variation on each parity since the map epsilon -> int exp(i epsilon x)dx is Lipschitz. Its reciprocal on the high tail is also bounded and of bounded variation on each parity. The inverse finite-band multiplier is uniformly bounded on L^p of the length-two circle by Abel summation and the M. Riesz Fourier projection theorem (parity projection is the average or difference of a unit translation). Minkowski applied to (8), followed by this inverse, yields ||P_A||_p<=C(1+M_0) N^(1-1/p), and therefore the same for Q.

If d lies in [1/4,3/4], Parseval gives ||Q||_2^2>=cN, whereas (7) and the last bound give

    ||Q||_2^2<=||Q||_infty^(2-p)||Q||_p^p
        <= C(1+M_0)^2 N/log(N/C_0)^((2-p)/p)=o(N).

Consequently every sufficiently late dyadic band has weighted density <1/4 or >3/4, uniformly in any fixed bounded family of finite masks. As above, some partial mask has a dense band followed by a sparse band, at arbitrarily late scales. Take constant coefficients 1 in the first band, -q in the second, q the ratio of their total tail weights r_n^-1/p. Then the full tail cancels and the full cosine sum has the required Dirichlet bound. But the selected tail sum equals the first band's mass times the difference of the densities, at least c N^(1-1/p), contradicting (6). This proves the claimed arbitrary-order critical obstruction. If instead delta=D and gamma<G, use the reflected transpose; either the p>=2 argument or this one applies at its critical right endpoint. These cases have M=X, so the dual transfer is valid.

## 5. Positive fractional-order hyperplane regime: 0<a<2, zeta=a+1

Suppose gamma<G, hence delta>D. Set b=delta-a so gamma+b=a+1 and

    1-1/p<gamma<a+1-1/p,     1/p<b<a+1/p.                         (9)

The annihilator h of M has kernel (1-t)^(b-1). The exact series shift is

    z f_delta(z,y)=f_b(z,y)-y^(b-1)/Gamma(b).
    z E_(a,a+1)(z)=E_(a,1)(z)-1.                                (10)

Thus the dual kernel in (2), restricted to M, can be replaced using (10). For every simple nonzero zero z_n of E_(a,a+1),

    P_n f= f_gamma(z_n) <f_b(z_n,1-.),f>/E'_(a,1)(z_n), f in M.     (11)

This cancellation of the annihilator is essential. The full-space left eigenfunction cannot in general be used as if it were the corrected functional on M.

### 5.1. Exhaustion and variation of high frequencies

All sufficiently large zeros are simple, with w_n=z_n^(1/a) in the upper or lower transition sector,

    w_n=log a+2pi i n+epsilon_n,   epsilon_n=O(|n|^-a), n in Z, |n| large.

To see exhaustion, outside narrow transition sectors around arg z=+/-a pi/2, the Hankel expansion has either a unique growing exponential or only exponentially decaying pole terms and the nonzero algebraic leading term -z^-1. These lower bounds are uniform on the closed angular regions in question: cover them by finitely many fixed Hankel contours whose rays avoid the finite pole directions. In a transition sector the expansion for E_(a,1)(w^a) has the form (1/a)e^w+H(w), where H(w)=O(R^-a), H'(w)=O(R^-a-1), H''(w)=O(R^-a-2). The derivative estimates follow by Cauchy's formula on disks of radius cR in a slightly larger fixed sector. By (10), any high characteristic zero solves e^w=a(1-H(w)), so must lie within O(|n|^-a) of log a+2pi i n. Rouche on disks of sufficiently large constant times |n|^-a gives one simple zero in each such disk. Their frequency shifts have finite total variation on each signed tail: the logarithm equation epsilon_n=Log(1-H(w_n)) and the segment derivative bound imply |epsilon_(n+1)-epsilon_n|<=C n^-a-1. The lower tail is the conjugate of the upper.

Define

    U_c(s)=s^(c-1)E_(a,c)(s^a),  K_c(s)=U_c(s)-(1/a)e^s,
    d_n=w_n^(a-1) E'_(a,1)(w_n^a)=(1/a)(1-H(w_n)+H'(w_n)).

Thus d_n tends to 1/a, and d_n and d_n^-1 have bounded variation on each high tail, by the estimates just proved. Equation (11) has kernel

    d_n^-1 U_gamma(w_n x) U_b(w_n(1-t)).                         (12)

### 5.2. Uniform spectral sums

For c>0 in a strict subcritical interval 1-1/q<c<a+1-1/q, q in (1,infty), put

    k_c(v)=v^s for v<=1, v^u for v>=1,
    s=min(c-1,0), u=c-a-1<0.

In either transition sector, |K_c(s_complex)|<=C k_c(|s_complex|) by the power series at zero and the Hankel expansion at infinity. At infinity its logarithmic derivative s_complex K_c'(s_complex) has the same power bound by the analytic sector estimates. At zero its logarithmic derivative is O(|s_complex|^(c-1)) if c<1, O(|s_complex|^min(a,1)) if c=1, and O(|s_complex|^min(c-1,1)) if c>1. These follow termwise from the convergent series and the exponential; the improved positive powers for c>=1 matter. Segment integration and |w_n| comparable to |n| show that for either signed frequency tail, starting at |n|=m,

    sup |K_c(w_n x)| + total variation <= C k_c(m x),  0<x<1.     (13)

For detail, the difference at successive labels is bounded by C/|n| times the stated logarithmic derivative majorant at |n|x. Sum up to 1/x using the appropriate small positive or negative power, and above 1/x using the negative power u. When m x<=1 and c>=1 the small positive exponent gives a bounded geometric integral, not a logarithm. When c<1 it gives O((m x)^(c-1)); if m x>=1 the negative large exponent gives O((m x)^u).

Expand (12) into the product of the two exponential terms, the two mixed terms, and the remainder product. The exponential-exponential part is a Fourier interval kernel on the length-one circle multiplied by a^(x-t) and bounded-variation coefficients including d_n^-1 e^(w_n); write exp(epsilon_n(x-t)) as a Taylor series. Each coefficient sequence has bounded variation at most C M^j+C j M^(j-1) for the j-th power, M=max(1,sup|epsilon_n|). The separated polynomial multipliers in x,t have total coefficient sum <=2^j. Summing the operator bounds C_p( sup+variation ) from Abel summation and M. Riesz gives a uniform norm bound.

For the mixed term K_gamma(w_n x) times the left exponential, multiply the sequence by the remaining bounded-variation factors, including exp(epsilon_n(1-t)). By (13) the tail variation starting at m is O(k_gamma(m x)). Let d(t)=min(t,1-t), split the sum at m=ceil(1/d(t)), estimate the initial terms absolutely and the tail by the Fourier Dirichlet bound C/d(t) and Abel. The absolute kernel bound is

    C/d(t) H_c(x/d(t)),  H_c(v)=v^-1 int_0^v k_c(s)ds+k_c(v).     (14)

The integral int_0^infty H_c(v) v^(1/q-1)dv is finite because c is in the strict subcritical interval: the integral for k_c converges by its two powers, and interchanging the order of integration for the average term gives the same integral times q/(q-1). The dilation estimate on the half-line proves boundedness on L^q: extend f by zero, substitute t=x/v and apply Minkowski; reflection deals with t>=1/2. The other mixed term is its transpose, with q=p', c=b. The conditions (9) give exactly these strict intervals.

Finally the absolute remainder-remainder kernel is bounded by C sum_n k_gamma(nx) k_b(n(1-t)). The nonincreasing majorants allow comparison with their continuous integral. As in Section 3.3 of second-order-lp-agent114.md, Tonelli factors the dilation integral into the two convergent Mellin integrals for gamma,p and b,p'. All bounds are uniform for finite consecutive high frequencies on either signed tail. This proves uniformly bounded partial spectral sums on M.

By exhaustion of high zeros, only finitely many other full nonzero root spaces remain; include their finite sum of Riesz projections as an initial block. The partial sums converge to the identity on the algebraic root span, and then on M by density and the uniform bound. This proves the first genuinely fractional positive hyperplane regime.

## 6. Second-order positive cases on the spectral span

### 6.1. zeta<3, strict subcritical unshifted or shifted endpoints

For a=2, gamma<3-1/p, delta<2+1/p, the proof in Sections 2-3 of second-order-lp-agent114.md already applies with no change to its analytic estimates: the only use of delta<=2 in the positivity proof was to verify the strict condition delta<3-1/p'=2+1/p. Here that condition is assumed directly. The large roots are simple real negative z_n=-r_n^2 with the enumeration in Section 4.1. The exact coefficient d_n=r_n^zeta E'_(2,zeta)(-r_n^2)=-F_zeta'(r_n)/2 has (-1)^n/d_n bounded and of bounded variation on each parity; this follows by differentiating the signed Laplace formula, since K_zeta and K_zeta' are signed monotone. The cosine-cosine, mixed and remainder-remainder estimates of that proof need only the two strict subcritical inequalities. Completeness here is supplied by the unrestricted completeness theorem, not the earlier restricted proof.

If delta>2+1/p and zeta<3, put b=delta-2. Then gamma+b=zeta and

    1-1/p<gamma<3-1/p,    1/p<b<2+1/p.

The lower bound on b follows from delta>2+1/p and the upper bound from gamma>1-1/p, gamma+b<3. By the shift (10), now with a=2 and general zeta, (2) restricted to M has kernel

    -F_gamma(r_n x) F_b(r_n(1-t))/d_n.

The same coefficient d_n appears, because z_n^-1 times the scaling factors is -r_n^(-gamma-b)=-r_n^-zeta. Apply the same four product estimates, with delta replaced by b. No special identity between the two constant cosine phases is necessary: split into exponentials, take exp(i pi n(1-t))=(-1)^n exp(-i pi n t), and use parity variation of the coefficient. For the mixed terms the signed K_c variation gives (13) on the real axis, with k_c exponent u=c-3; the Mellin bound (14) and the remainder-product argument apply. This proves uniform spectral sums and hence a decomposition on M exactly as before.

### 6.2. Double characteristic zeros: zeta=3, delta>2+1/p

This positive case requires full generalized eigenspaces. Put b=delta-2, so gamma+b=3, and both gamma,b obey the same strict subcritical conditions of Section 6.1. The only characteristic zeros are z_n=-r_n^2 with r_n=2pi n, n>=1, each double, since E_(2,3)(w^2)=(cosh w-1)/w^2. The resolvent restricted to M, by the shift identity, is

    (I-zT)^(-1)|_M = R(z)|_M
                     - z f_gamma(z) <f_b(z,1-.),.>/(cosh(sqrt z)-1).

The analytic R(z) term need not separately preserve M; its residue is zero. For the spectral projection use -Res [(I-zT)^(-1)/z] at z_n (the change of variable lambda=1/z). Set w=sqrt z locally near w_n=i r_n; then dz=2w dw. Since gamma+b=3 and cosh w-1=(w-w_n)^2/2+O((w-w_n)^4), the exact spectral projection kernel is

    4 [ x F_gamma'(r_n x) F_b(r_n y)
             + y F_gamma(r_n x) F_b'(r_n y) ], y=1-t.             (15)

Indeed 2w f_gamma(w^2,x) f_b(w^2,y)=2 U_gamma(wx) U_b(wy), where U_c(s)=s^(c-1)E_(2,c)(s^2); the residue is four times its product derivative without the factor 2. The conversion U_c(i v)=i^(c-1)F_c(v) makes the phase in each differentiated term i^(gamma+b-3)=1. Formula (15) is a projection onto the two-dimensional full root space, not a rank-one eigenvector projection.

For the differentiated kernel factor x F_c'(r_n x), its leading term is -x sin(r_n x+theta_c). Its remainder x K_c'(r_n x) satisfies the same bound and tail variation (13) with the second-order majorant k_c. To prove this, use the signed Laplace integral: |v K_c'(v)|<=C k_c(v) since s v exp(-s v)<=C exp(-s v/2), then compare k_c(v/2) with k_c(v). The sequence x K_c'(r_n x) is signed and monotone toward zero, so its total tail variation is bounded by its first magnitude. The factor 1/r_n in x K_c'= (r_n x K_c')/r_n can be discarded in the bound. The undifferentiated remainder has the previous monotonicity. Thus all the mixed and product kernels of (15) satisfy (14) and the remainder-remainder estimate, while the trigonometric products are ordinary bounded Fourier interval kernels with bounded multiplication by x or y. Uniform partial sums follow. Their convergence on M follows from the exact full-root completeness theorem and density. This proves the double-root positive regime; no limiting argument from simple roots is being used.

An independent check of (15) is obtained directly by the beta convolution. For a=2 and gamma+b=3, put C(z)=E_(2,1)(z)=cosh(sqrt z). Absolute convergence of the two series and termwise beta integration give

    J(z,v)=int f_gamma(z,x) f_b(v,1-x) dx
          =[C(z)-C(v)]/(z-v)

with its analytic continuation on the diagonal. Indeed the coefficient of z^k v^l is 1/Gamma(2(k+l)+gamma+b); group by k+l and use the finite geometric difference. At z_n=-r_n^2, C=1, C'=0, C''=-1/(4r_n^2), C'''=-3/(8r_n^4). For distinct n,m all four pairings J,J_z,J_v,J_zv vanish because the divided difference has a double zero in each of the separate numerator variables. On the diagonal they are respectively 0, C''/2, C''/2, C'''/6. Since x F_gamma'(r x)=(gamma-1)F_gamma(r x)/r - 2r^gamma partial_z f_gamma(z,x) (and likewise for the dual), the normalized undifferentiated-undifferentiated pairing is zero, the two cross pairings are 1/4, and the differentiated-differentiated pairing is

    (gamma-1)/(4r)+(b-1)/(4r)-1/(4r)=0.

This proves the exact antidiagonal quarter-pairing matrix underlying (15), with all distinct-frequency pairings zero. It also confirms that the two constituent vectors in the double-pole projection are independent. In the neutral fractional case the same beta identity holds with C=E_(a,1), gamma+b=a+1, so at distinct characteristic roots C=1 the corrected dual pairings vanish, and the diagonal one is C'(z). This gives an independent sign/normalization check for (11)-(12).

### 6.3. Hilbert strengthening

For p=2 in every positive case, the leading exponential or trigonometric sequences used above are Bessel sequences. This follows by the bounded-shift Taylor expansion and Fourier orthogonality; multiplying by x or y preserves Bessel bounds. For the endpoint remainders, the nonnegative majorant k_c(n x), with c in (1/2,a+1/2), gives a bounded synthesis operator from ell^2 to L^2. The Schur bounds with weights n^-1/2 and x^-1/2 are

    sum_n k_c(n x)n^-1/2 <= C x^-1/2,
    int_0^1 k_c(n x)x^-1/2 dx <= C n^-1/2.

Both follow from the strict two endpoint powers s>-1/2 and u<-1/2 (split at n x=1); differentiated remainders in (15) obey the same bound. These prove Bessel bounds for the primal and corrected dual sequences in (12), (2) or (15). In the simple case, rescale one sequence by the bounded nonzero projection coefficient. In the double case use the two primal vectors x F_gamma' and F_gamma and their corresponding dual factors including the factor 4. Since the exact projection has rank two, both primal vectors are independent; its identity on that full space and zero on the others prove the required block biorthogonality. Include a finite biorthogonal system for the finite initial exceptions. The synthesis and coefficient operators are bounded inverses by biorthogonality and density on M, proving a Riesz basis of vectors (and in particular of the finite-dimensional spectral blocks).

## 7. Remaining second-order negative cases and full-space corollary

For a=2, delta<=D and gamma>G, use the dense-span kernel obstruction. If neither endpoint exceeds its threshold, zeta<=3, and all boundary cases are covered by Section 4 (transpose if needed). Strictly subcritical endpoints are positive by Section 6.1. For delta>D, zeta<=3 forces gamma<G and Sections 6.1-6.2 apply.

It remains to exclude zeta>3 for a=2 and delta>D. Put kappa=zeta-3>0. Near +i infinity the two-pole Hankel expansion for E_(2,zeta)(w^2) has growing term (1/2)w^(1-zeta)e^w, decreasing term (1/2)(-w)^(1-zeta)e^-w, and leading algebraic term -w^-2/Gamma(zeta-2). Near the balance solutions w-kappa Log w=log(2/Gamma(zeta-2))+2pi i n, the second exponential and next algebraic term, after normalization by the leading algebraic term, are O(R^-2kappa)+O(R^-2). Rouche therefore gives large simple roots with Re w_n=kappa log R+O(1) and w_(n+1)-w_n=2pi i+o(1). The right eigenfunction is dominated in L^p by (1/2)w_n^(1-gamma)e^(w_n x). The opposite exponential is smaller by R^-kappa, and the algebraic/small-interval errors have exactly the three estimates (4) with a=2. When gamma>=G the growing power exceeds -2 by delta-2>0; when gamma<G it also dominates directly. Normalize after removing e^(w_n); the x=1 concentration gives adjacent coalescence. This excludes the last cases on M.

All cases in Section 1 have now been proved. If M is proper and ker T=0, no system of all root spaces spans X. If both endpoints exceed threshold, M plus the one-dimensional zero root space equals X, but any full-space finite-bracket decomposition would restrict to a bounded mask system on M, already excluded by coalescence. If M=X with nonzero kernel, Section 2 excludes also the inclusion of zero. The exceptional zero-free operator is not a root-basis case. The claimed full-space classification follows.

## 8. Scope, evidence and review gates

This result answers the unrestricted **companion** problem, including the distinction between full-space and proper nonzero spectral span. It uses the completeness theorem in the linked immutable blob and the earlier sector and second-order kernel lemmas, but adds the corrected-dual cancellation, bounded-variation argument on both fractional transition rays, exact-frequency inverse multiplier at the critical endpoint, and the double-pole projection formula. It does not assert that the original broad historical source problem (arbitrary boundary conditions) is solved. The actual 2019 scoped candidate retains its independent-review and external-priority requirements. A bounded literature search found related basis results (Dostanic, 1996, A basis property of families of the Mittag-Leffler functions; Aleroev and Li, 2025, DOI 10.1080/10652469.2025.2511824), but neither similarity nor priority was cleared. No new source-question status or count is claimed.

Requested independent review targets: (i) entirety of the preceding completeness-defect theorem, (ii) exact-frequency critical-mask inverse multiplier, (iii) fractional complex tail variation and exhaustion of zeros, (iv) sign and derivative in double-pole projection (15), (v) Riesz strengthening via the corrected dual. Seven strict rational algebra declarations in ../sims/RootSpanGreen114.lean and 58 high-precision finite regression checks in ../sims/test_green_root_span_114.py were passed locally (Lean 4.36.0-rc2, mpmath 1.3.0). The latter exercise noninteger-parameter examples of the corrected fractional neutral functionals, both second-order simple projection signs, and the full double-pole biorthogonality matrix. Neither constitutes an analytic proof or independent review.
