# Quantitative Bernstein upper bound for every nonresonant real rational power

Agent 46, 8 December 2026. A new complete analytic theorem, not an additional original-problem count. Independent mathematical review and scoped priority requested.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p, alpha=2N. Take a Schwartz annular Littlewood-Paley cutoff phi as in Nielsen (2.1), with phi_t=t^(-d)phi(./t), t dyadic. Assume

    beta is not in alpha+Z_(>=0).                              (1)

For every n>=1, arbitrary positive widths w_i, arbitrary centers b_i in R^d and real or complex coefficients c_i, let

    F(x)=sum_(i=1)^n c_i (w_i^2+|x-b_i|^2)^(-N).

If F is in L_p, then

    ||F||_(dot B^s_(tau,tau)) <= C n^[s(5/2+7/(2d))] ||F||_p,  (2)

where C depends only on d,N,p,s and the fixed cutoff, not on n, widths, center distances or coefficients. This is the first quantitative all-real extension in this dossier of the previous fixed-n theorem. It covers the cancellation-dependent regime as well as integrable individual atoms, and arbitrary collisions. The previously proved integer-N bound n^[s(1+2/d)] is better and is retained for integers. The source atoms (1+|a x+b|^2)^(-N), a!=0, are precisely the displayed atoms after absorbing the prefactor |a|^(-2N) into coefficients and setting w=1/|a|.

Together with A18's [critical-tail example](critical-tail-counterexample-agent18.md) (infinite quotient at fixed n>=K+2 when beta=alpha+K, K>=0 an integer), this now classifies for every real N>1 exactly when **some polynomial upper bound in n** exists, for both full and fixed-width dictionaries. The nonresonant optimal powers are not claimed. In the full dictionary the earlier [co-centered width lower](real-rational-finiteness-radial-lower-agent46.md) gives n^s for all real N, so the sharp exponent lies between s and s(5/2+7/(2d)) for noninteger N. The source's fixed-width lower exponent s(d+1)/(2d) remains valid.

Source: M. Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542v1, submitted 3 Dec 2026, [abstract and source](https://arxiv.org/abs/2612.06542), (1.2), (2.1), Problem 5.3.1(b). See dossier for prior direct v1 scope check. A scoped search 8 Dec 2026 located classical rational Bernstein and generalized nonnegative polynomial inequalities (the latter are products, not arbitrary signed sums of powers), but no matching all-real multivariate isotropic estimate. Full priority is pending. The theorem below depends on elementary analytic Wronskians, a proved weak-L2 potential estimate in the complex plane, standard polynomial interior Bernstein, and the geometric Besov synthesis detailed below. Unlike the prior fixed-n Noetherian argument, every quantitative constant in the growth exponent is accounted for.

## 2. A factored ODE with bounded pole mass

Let q_i(z) be nonzero complex polynomials of degree at most two and consider any analytic branches f_i=q_i^(-N) on a pole-free simply connected domain (or on its covering parameter domain). A linear combination is denoted by f. Select an independent subfamily f_1,...,f_m spanning the family, m<=n, and relabel. Such a choice can be made separately for every slice; no uniform basis conditioning is required. Write W_j=W(f_1,...,f_j), W_0=1. Each W_j is not identically zero: for analytic functions this follows by changing the basis of their germs at an ordinary point to have distinct leading Taylor orders; the leading Wronskian coefficient is a nonzero Vandermonde in those orders (the falling factorial polynomials are monic). Independence of germs is equivalent to analytic independence by the identity theorem.

Differentiation gives

    f_i^(k)=q_i^(-N-k) A_(i,k), A_(i,0)=1,
    A_(i,k+1)=q_i A_(i,k)'-(N+k)q_i' A_(i,k), deg A_(i,k)<=k.

The degree bound follows by induction: differentiation of a nonconstant polynomial decreases degree by one, and constants differentiate to zero. Clearing q_i^(-N-j+1) from column i yields

    W_j=(prod_(i<=j) q_i^(-N-j+1)) P_j,
    deg P_j <= 2 j^2,                                        (3)

because its row k=0,...,j-1 has polynomial entries q_i^(j-1-k) A_(i,k) of degree <=2j-2-k. P_j is a nonzero polynomial. Consequently the logarithmic derivative is exactly rational,

    W_j'/W_j=P_j'/P_j-(N+j-1)sum_(i<=j) q_i'/q_i.             (4)

No inverse leading coefficient or root-separation factor enters (4).

On the complement of the zeros of q_i and P_j put L_0 f=f and

    L_j f=W(f_1,...,f_j,f)/W_j,
    a_j=W_j'/W_j-W_(j-1)'/W_(j-1).

The Wronskian quotient is monic of differential order j and kills the first j basis functions. Since L_(j-1)f_j=W_j/W_(j-1), the monic order-j operator (D-a_j)L_(j-1) kills the same functions. Their difference is order at most j-1 and kills j functions with invertible Wronskian, hence all its coefficients vanish. Thus

    L_j=(D-a_j)L_(j-1).                                      (5)

For Y_j=L_j f, j=0,...,m-1, L_m f=0, we obtain the upper bidiagonal system

    Y_j'=a_(j+1)Y_j+Y_(j+1)  (j<m-1),
    Y_(m-1)'=a_m Y_(m-1).                                    (6)

It is valid away from the finite apparent poles. The first coordinate f itself is holomorphic across those poles whenever all q_i are nonzero. The same identities hold after analytic continuation because (4) is independent of branch choices. Linear dependence on a slice is dealt with by choosing a smaller independent subset, not by dividing by a vanishing Wronskian.

By factorization of ordinary polynomials, each P_j'/P_j or q_i'/q_i is a sum of reciprocal distances to roots in absolute value, counted with multiplicity. Therefore for each j there is a nonnegative finite atomic potential

    U_j(z)=sum_r w_(j,r)/|z-r|,   w_(j,r)>0,

with |a_j(z)|<=U_j(z), total mass B_j=sum_r w_(j,r)<=C_N n^2, and union of all pole locations of cardinality at most C n^3. Here the weights are the absolute values of the multiplicities times the real coefficients in (4), and the root count follows from (3) and at most 2n quadratic roots. This estimate is independent of the magnitudes and mutual distances of all polynomial coefficients and roots.

## 3. Quantitative continuation through apparent poles

We prove the two specific continuation estimates needed later. Constants depend on the indicated fixed rectangles, N and p, but not on the polynomials or coefficients. Set H_n=n^(5/2).

**Planar potential estimate.** For U(z)=sum_r w_r/|z-r| with total B>0, for lambda>0 split each kernel at radius 2B/lambda. The part outside these disks is bounded pointwise by lambda/2, and the integral over the entire plane of the inside part is at most 2 pi (2B/lambda) B. Chebyshev therefore gives

    area{U>lambda} <= 8 pi B^2/lambda^2.

The B=0 case is immediate. The union bound for m<=n potentials with B_j<=C_N n^2 gives area{max_j U_j>lambda}<=C_N n^5/lambda^2. On any fixed bounded rectangle Omega, integrating min(area(Omega),C_N n^5/lambda^2) in lambda yields

    integral_Omega (1+max_j U_j) dA <= C_N,Omega H_n.         (7)

This weak-L2 calculation, rather than a worst-case bound by the minimum pole distance along the entire path, is what saves the exponent.

**Safe lines.** Let V>=1 majorize the infinity matrix norm of a system on a fixed closed rectangle Omega outside a finite exceptional set of at most C n^3 points, and suppose its area integral is <=C H_n. For any vertical strip of fixed positive width inside Omega, Fubini and Markov's inequality show that all but at most one quarter of its real coordinates can be chosen with full vertical line integral of V <=C' H_n (the constant depends on the strip width). Exclude additionally real coordinates within delta=c/(n+1)^3 of the real parts of all exceptional points. Choose c small in terms of the fixed widths and the root-count constant so the excluded length is at most another quarter. A safe coordinate remains. Every point on its vertical line is delta-separated from the exceptional set, and the full line integral is <=C' H_n. The identical argument chooses horizontal lines by imaginary coordinates. Poles outside Omega can be included in the projection exclusions. All chosen lines below use finitely many strips of fixed widths, with the same delta.

**Initial observation.** Suppose a real observation interval I is fixed and its middle subinterval contains an ordinary real point z_0 separated by >=c delta from the roots, so on [z_0,z_0+h] with h<=c' delta the bound |a_j|<=A_n=C_N(n+1)^5 holds. (The log-coordinate case below gives the same bound.) Select h also smaller than a fixed margin of I. Put Z_j(u)=h^j Y_j(z_0+hu), 0<=u<=1. From (6),

    Z'= (J+h diag(a_1,...,a_m)) Z,

where J has ones on its first superdiagonal and is zero otherwise. Its infinity matrix norm is <=1. For h A_n<=1, variation of constants and Gronwall give

    sup_(0<=u<=1) |f(z_0+hu)-P(u)| <= C h A_n ||Z(0)||_infty,
    P(u)=sum_(j=0)^(m-1) Z_j(0)u^j/j!.                     (8)

Indeed the unperturbed solution is exp(uJ)Z(0) and the difference is the integral of exp((u-v)J) times h diag(a)Z(v), with both exp and Z bounded by e^2 times their initial norms.

For any polynomial of this form,

    ||Z(0)||_infty <= D_n ||P||_(Lp[0,1]),
    D_n=(C(n+1))^[C(n+1)].

For completeness choose m nodes t_l, one in each interval [l/m,l/m+1/(2m)], l=0,...,m-1, with |P(t_l)|<=(2m)^(1/p)||P||_p by averaging. They are mutually separated by at least 1/(2m); the sum of absolute coefficients of every Lagrange numerator prod_(h!=l)(u-t_h) is <=2^(m-1), and the denominator product is >=(2m)^(-(m-1)). Hence each coefficient is bounded by m(2m)^(1/p)(4m)^(m-1)||P||_p. Multiplying by j!<=m^m proves the claimed D_n. Take h=min(c'delta,fixed margin,1/(2C A_n D_n),1), reducing by a fixed factor if necessary. Then C h A_n D_n<=1/2 and log(1/h)<=C n log(n+1). Apply the polynomial bound to (8), absorb the error and rescale:

    ||Y(z_0)||_infty
      <=2D_n h^(-(m-1)-1/p) ||f||_(Lp(I))
      <=exp(C n^2 log(n+1)) ||f||_(Lp(I))
      <=exp(C' H_n) ||f||_(Lp(I)).                            (9)

The observation uses no bound on initial derivatives and remains valid at arbitrary parameter collisions after the independent-subfamily selection.

**Local rectangle estimate.** Suppose all q_i are nonzero on the rectangle Omega=[-5/2,5/2]+i[-5/2,5/2] and holomorphic branches have been chosen there. On Omega use V=1+max_j U_j, which bounds the matrix in (6) by (7). Choose a safe vertical line whose real coordinate z_0 lies in [-1/2,1/2]. Then the root clearance allows (9) with I=[-3/2,3/2]. Choose safe vertical sides in [-5/2,-9/4] and [9/4,5/2], and safe horizontal sides in the corresponding lower/upper imaginary strips. This rectangle encloses [-2,2]+i[-2,2]. From z_0 one can reach every point on its boundary by the initial safe vertical line, one horizontal side, and at most two more sides; all paths lie in Omega, avoid the exceptional set, and have integral of the matrix norm <=C H_n. Gronwall along the complex path bounds ||Y||_infty by exp(C H_n)||Y(z_0)||_infty. The first component f is holomorphic inside the safe rectangle even at apparent poles; the maximum modulus principle and (9) give

    sup_(|z|<=2)|f(z)| <=exp(C H_n)||f||_(Lp[-3/2,3/2]).      (10)

The path estimate does not require that any Wronskian be nonzero throughout the rectangle.

**Annular two-turn estimate.** Suppose every root of every q_i has modulus <=1/16 or >=16, with q_i nonzero polynomials. On the rectangle

    S=[-log 2, log 4]+i[-1,4pi+1]

in t=log z coordinates, each q_i(e^t) is nonzero and has an analytic logarithm on a slightly larger simply connected rectangle. Choose the branches from real z in [1,2], and consider F(t)=f(e^t). In (6) the diagonal becomes e^t a_j(e^t), and the superdiagonal e^t is bounded on S. For each root r in (4), the factor e^t/(e^t-r) is bounded in absolute value by

    C(1+sum_(v in L_r) 1/|t-v|),

where L_r consists of all logarithms of r in a fixed slightly enlarged rectangle, with cardinality bounded by an absolute constant; for r=0 take the empty set. To prove this, if |e^t-r|>=c the quotient is bounded. Otherwise the analytic principal logarithm of r/e^t near 1 gives v=t+log(r/e^t), with |t-v|<=C|e^t-r|, in the enlarged rectangle. This proves the claimed bound, including roots just outside S. The number of lift locations is O(n^3) and their weight mass per row O_N(n^2). Adding the bounded O_N(n^2) term, (7) again bounds the integral of a majorant V of the new system's infinity matrix norm by C H_n.

Choose a safe vertical line with real t_0 in [log(5/4),log(7/4)]. Then z_0=e^(t_0) is uniformly inside [1,2]. For small real h<=c delta the t-coordinate of z_0+hu stays delta/2-separated from all lifted exceptional points, so |a_j(z_0+hu)|<=C(n+1)^5. Use (9) on I=[1,2] in the original z-coordinate. Choose safe vertical sides in [-log2,-(log2)/2] and [(log4)/2,log4], and horizontal sides in [-1,-1/2] and [4pi+1/2,4pi+1]. All are at fixed positive strip widths. As before continue Y along the safe lines from t_0 to every boundary point; Gronwall in t and the maximum principle for F(t) prove

    sup_(0<=theta<=4pi) |f(e^(i theta))|
      <=exp(C H_n)||f||_(Lp[1,2]).                            (11)

The notation here means continuation from the real positive branch along the two turns, not arbitrary independent branches. The simply connected log rectangle fixes that lift. Apparent poles of Y do not obstruct the maximum principle for F. This establishes the required exponential-in-H_n estimate through any collision; it makes no appeal to a possibly ill-conditioned inverse Wronskian determinant.

## 4. Local polynomial approximation and derivative bounds

Define rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i. These functions are positive and 1-Lipschitz. Take maximal half-open dyadic cubes Q of side ell with ell<=a inf_Q rho, a=1/(100 sqrt(d)). They partition R^d: sufficiently small cubes are eligible and large ancestors fail since the infimum is <=rho(x) for the point being covered. Failure of the parent gives, at center x_Q,

    ell<=a rho(x_Q), rho(x_Q)<(2/a+2sqrt(d))ell.              (12)

On 5Q, rho is comparable to ell by the Lipschitz bound and (12); intersecting 5Q have comparable side lengths, so volume packing of disjoint originals proves bounded overlap. The cover is locally finite. Normalize smooth nonnegative bumps supported in 2Q and equal to one on Q to a partition of unity chi_Q; each order-m derivative is bounded by C_m ell^(-m), since the normalizing denominator is >=1 and intersecting supports have comparable sizes. Set F_Q=chi_Q F, u_Q=||F||_(Lp(3Q)); thus

    ||F_Q||_p<=u_Q, sum_Q u_Q^p<=C ||F||_p^p.                 (13)

On the complex polydisk |z_j|<=4, normalize each quadratic in F(x_Q+ell z) by rho_i(x_Q)^2. The difference from 1 has modulus <=2 ell |z|/rho_i(x_Q)+(ell |z|/rho_i(x_Q))^2<=0.0816. Here the complexification uses sums of coordinate squares, not Hermitian squares. Hence these quadratics have holomorphic negative powers on the polydisk, with the branch positive on real z. On any coordinate slice, with other coordinates of modulus <=2, the rectangle in (10) lies in the disk of radius 4 and its quadratic has no roots there. Apply (10) on each coordinate fiber. Raising to the power p and using Fubini successively proves

    sup_(|z_j|<=2) |F(x_Q+ell z)|
       <=exp(C_d H_n)||F(x_Q+ell .)||_(Lp([-3/2,3/2]^d)).     (14)

For instance each individual fiber estimate holds for every fixed choice of the other coordinates, with the same constant; iterate the pointwise pth-power estimates under the real-coordinate integrals.

Write U for the Lp norm on the right without the exponential. The total-degree Taylor polynomial T of F(x_Q+ell z) of degree L=ceil(K H_n), with sufficiently large fixed K, satisfies sup_(|z_j|<=3/2)|F(x_Q+ell z)-T(z)|<=C U. Indeed Cauchy on the radius-2 polydisk bounds each coefficient of index gamma by exp(C_d H_n) U 2^(-|gamma|), and summing the discarded geometric tail with its polynomial multiplicity at radius 3/2 proves this bound. Cauchy on a fixed smaller polydisk centered at each point of [-1,1]^d gives the same error bound for each fixed order derivative, up to its order-dependent constant. Also ||T||_(Lp([-3/2,3/2]^d))<=C U.

Use the classical polynomial interior Bernstein inequality on nested intervals, ||T'||_(Lp(J))<=C(p,I,J) L||T||_(Lp(I)), J compactly inside I. This follows from the usual weighted algebraic inequality ||sqrt(1-x^2)T'||_(Lp[-1,1])<=C_p L||T||_Lp, e.g. Bondarenko--Tikhonov, JEMS 19 (2017), 67--106, (1.2), https://doi.org/10.4171/JEMS/661. It applies to complex polynomials by real and imaginary parts. Applying it on coordinate fibers, with m nested cubes between [-1,1]^d and [-3/2,3/2]^d and Fubini, proves ||partial^gamma T||_(Lp([-1,1]^d))<=C_m L^|gamma| U for |gamma|<=m. Add the Taylor error, scale back and use the partition product rule. Therefore

    ||partial^gamma F_Q||_p <= C_m H_n^|gamma| ell^(-|gamma|) u_Q,
    |gamma|<=m.                                               (15)

The critical step is approximating the entire combination by a polynomial of degree O(H_n), not approximating atoms separately with uncontrolled coefficients.

## 5. Gap estimates with exact nonresonant powers

Fix b_* and put L_i=(w_i^2+|b_i-b_*|^2)^(1/2). On any real unit direction omega the complexification of the ith denominator along b_*+z omega is

    z^2-2 (omega dot (b_i-b_*))z+L_i^2.

Its roots are nonreal conjugates of modulus L_i, since w_i>0. Suppose on a contiguous dyadic interval k_-<=k<=k_+ (possibly k_+=infinity), R=2^k, a fixed near set I has L_i<=R/16, while all other L_i>=16R. On rescaling z=Rv, the quadratic roots satisfy exactly the hypotheses of (11). The coefficient prefactors from the scaling are unrestricted and therefore harmless. Applying (11), raising to p and integrating over omega using polar coordinates and p beta=d gives

    ||sup_(0<=theta<=4pi) |F(b_*+R exp(i theta)omega)||_(Lp(S^(d-1)))
       <=exp(C H_n) R^(-beta)||F||_p.                         (16)

Analytic continuation depends continuously on omega on this pole-free cover, so the supremum is measurable. More explicitly, each normalized q_i admits its branch in the log rectangle from the real positive branch, by integrating its logarithmic derivative along a fixed path.

The near sum F_- has convergent expansion z^(-alpha) sum_(j>=0) b_j(omega) z^(-j) on the exterior covering domain, since the near monic quadratics factor as z^2 times a nonvanishing analytic function of 1/z with constant term one. The far sum F_+ is holomorphic at zero up to the nearest far pole, with expansion sum_(j>=0) a_j(omega) z^j. These branches agree with the original real positive values. If alpha is an integer, the total is single-valued in the gap and its Laurent support lies in

    Lambda=Z_(>=0) union {-alpha-j:j>=0}.

If alpha is not an integer, a positive loop multiplies F_- by lambda=exp(-2pi i alpha)!=1 and leaves F_+ unchanged. At each angle theta, recover the near value by subtracting the first-turn value of F from the second-turn value and dividing by lambda-1, and recover the far value by subtraction. Thus both are bounded in (16), at additional fixed cost depending only on N. The function z^alpha F_- is single-valued in the exterior and holomorphic at infinity. Cauchy's coefficient formula for it and F_+, or the total Laurent series in the integer-alpha case, yields

    ||c_l||_(Lp(S^(d-1))) R^(l+beta)
       <= C_N exp(C H_n)||F||_p, l in Lambda,                (17)

where c_l denotes the appropriate fixed coefficient on the gap and the modulus of z^alpha on the circle is R^alpha. This support statement is exact even at half-integer N; no exponent is introduced by an approximation.

By (1), delta_0=min(beta,dist(beta,alpha+Z_(>=0)))>0 and |l+beta|>=delta_0 on Lambda. Bound (17) at R_-=2^k_- for l+beta<0 and at R_+=2^k_+ for l+beta>0. For k_+=infinity all coefficients of the latter type vanish by sending R to infinity. For k at least three levels from each finite endpoint and r in [R/2,4R], the ratios r/R_- and, if finite, R_+/r are >=2. Both strings of exponents have unit spacing, so Minkowski and the geometric series imply

    r^beta ||F(b_*+r omega)||_(Lp(S^(d-1)))
      <= C exp(C H_n) [2^(-delta_0(k-k_-))+
                       2^(-delta_0(k_+-k))] ||F||_p,          (18)

omitting the last term at an infinite endpoint. The infinite series is justified by pointwise convergence and Fatou after bounding the sum of Lp norms. Integrating in dr/r, since p beta=d, yields exactly the same estimate up to a constant for the Lp mass on {R/2<=|x-b_*|<=4R}. This exponential-in-H_n factor will cost only O(H_n) dyadic layers, not an exponential final Bernstein constant.

## 6. Only O(n H_n+n^2) effective Whitney cubes

We include the geometric count to make the quantitative conversion explicit. At real threshold t>0 use the graph on labels with w_i<=t, connecting two active labels when |b_i-b_j|<=t. Its distinct nonempty component sets C are laminar and number at most 2n-1: after adding missing singleton sets, each nonsingleton has at least two maximal proper children, so at most n-1 internal vertices. Write B_C>0 for birth, E_C>B_C for death (E_C=infinity for the full root). Simultaneous events are evaluated at their exact thresholds; the component exists on [B_C,E_C). At birth all its widths are <=B_C and a spanning tree connects its centers by edges of length <=B_C, so its diameter and tree total length are <=(|C|-1)B_C. For h outside C and i in C, if E_C is finite, max(w_h,|b_h-b_i|)>=E_C: otherwise at t=max(B_C,w_h,|b_h-b_i|)<E_C the outside vertex would already be connected. With E_C=infinity there are no outside labels.

Assign each Q to a minimizing label i at its center x_Q (break ties by least label) and the unique k with R=2^k<=rho(x_Q)<2R. At threshold 2R let C be the component containing i. Then B_C<=2R<E_C, and x_Q is within 2R of some center of C. By (12) the sides of all cubes assigned to (C,k) are comparable to R, and their interiors disjoint. Cover the centers of C by O(1+|C|B_C/R) balls of radius R by sampling a depth-first tour of its birth spanning tree (length <=2(|C|-1)B_C) at arclength steps R. Volume packing gives

    number of cubes assigned to (C,k) <= C_d (1+|C| B_C/R).   (19)

Call a scale good for C when 16 n B_C<=R<=E_C/16 (ignore upper bound for the full root). Its good scales form a contiguous dyadic interval. Fix b_* in C. For i in C, L_i<=n B_C<=R/16, while for h outside C, L_h>=E_C>=16R. Thus (18) applies in that interval, with this fixed near set. The minimizing center of a good cube has w_i<=B_C<=R/16; its distance from x_Q is >=sqrt(R^2-(R/16)^2) and <2R. Shifting to b_* by <=R/16 and to y in 3Q by <0.03R (from (12)) shows 3Q lies in {R/2<=|x-b_*|<=4R}. There are O_d(1) assigned cubes per good scale by (19).

Non-good scales in a lifetime have either B_C/2<=R<16nB_C or E_C/16<R<E_C/2. Summing (19) over these ranges yields O_d(|C|+log(n+1)): for the first range the constant sums over O(log(n+1)) scales and B_C/R sums geometrically from <=2; for the second there are boundedly many scales with B_C/R<=2. Thus at most O(n^2) non-good cubes in all lifetimes.

Choose integer H=ceil(K H_n)+3 with K sufficiently large depending on delta_0,tau and the continuation constants. Declare central all non-good cubes and good cubes within H levels of any finite endpoint of their good interval. By (19) and at most 2n-1 component sets, the number of central cubes is O(n H_n+n^2)=O(n^(7/2)). Holder for tau<p and (13) give

    sum_central u_Q^tau <= C n^[(7/2)(1-tau/p)] ||F||_p^tau.

For the remaining cubes use the annular Lp mass estimate (18) and the O(1) cubes per good scale. Summing the geometric tau-powers over scales and components gives

    sum_remaining u_Q^tau <= C n exp(C tau H_n) 2^(-delta_0 tau H) ||F||_p^tau.

Taking K large absorbs this factor uniformly for n>=1. Therefore

    (sum_Q u_Q^tau)^(1/tau) <= C n^[7s/(2d)] ||F||_p.        (20)

This step needs neither separation of the centers nor bounded width ratios.

## 7. Besov synthesis including tau<1

Choose integer m>s in (15). For tau>=1 group F_Q by dyadic side ell, write F_ell=sum_(ell_Q=ell)F_Q, U_ell=(sum_(ell_Q=ell)u_Q^tau)^(1/tau). Bounded overlap and support volume O(ell^d), with tau<p, give

    ||F_ell||_tau<=C ell^s U_ell,
    sum_|gamma|=m ||partial^gamma F_ell||_tau
       <=C H_n^m ell^(s-m) U_ell.

By Young and Taylor's formula with the vanishing moments of phi,

    t^(-s)||phi_t*F_ell||_tau
       <=C (t/ell)^(-s) min(1,(H_n t/ell)^m) U_ell.

The dyadic ratio kernel (2^j)^(-s)min(1,(H_n 2^j)^m) has l^1 norm O(H_n^s), by splitting at 2^j comparable to 1/H_n. Triangle inequality at each t and discrete Young thus bound the Besov norm by C H_n^s (sum_Q u_Q^tau)^(1/tau).

For 0<tau<1 use tau-power subadditivity over Q. Rescale one F_Q to v(z)=F_Q(x_Q+ell z), supported in [-1,1]^d, with ||v||_p<=ell^(-d/p)u_Q and order-m derivative sum <=C H_n^m ell^(-d/p)u_Q. For dyadic 0<t<=1, on a fixed enlarged ball use Holder Lp to Ltau and ordinary Lp Young and Taylor remainder bounds. Outside that ball, Schwartz decay and support give |phi_t*v(y)|<=C_L t^(L-d)(1+|y|)^(-L)||v||_1. Choose L>d+m and L tau>d; ||v||_1<=C||v||_p. Combining these regions proves

    ||phi_t*v||_tau <= C min(1,(H_n t)^m) ell^(-d/p)u_Q.

For t>=1 compact support and Schwartz decay give ||phi_t*v||_tau<=C t^(-d+d/tau)||v||_1. After t^(-s), the latter exponent is -d+d/p<0. Both dyadic tau-power sums converge, and their combined bound is C H_n^(s tau) ell^(-d tau/p)u_Q^tau by splitting at t comparable to 1/H_n. Critical dyadic dilation multiplies the quasi-norm by ell^(d/tau-s)=ell^(d/p), giving ||F_Q||_B<=C H_n^s u_Q. Sum tau powers. No convolution inequality in L_tau for tau<1 is assumed.

These estimates initially apply to finite families of cubes. The nonnegative partition and F in Lp give convergence of partial sums to F in Lp by dominated convergence. Each convolution converges pointwise by Holder since phi_t in L_(p'), and Fatou for the space and dyadic sums gives

    ||F||_B <= C H_n^s (sum_Q u_Q^tau)^(1/tau).

Together with (20) and H_n=n^(5/2), this proves (2). All constants are uniform in the number, positions, widths and conditioning of the atoms.

## 8. Formal evidence and frontier

[WronskianDegree46.lean](../sims/WronskianDegree46.lean), blob c6bc2c137bfe8f5e14e91c311da5b3d07a9ce175, verifies the finite polynomial degree ledger used in (3)-(4): the derivative-numerator recurrence, degree <=k, cleared row degree <=2j-2-k, finite signed determinant expansion degree <=2j^2, and the cubic prefix root-count budget. Lean 4.36.0-rc2 accepted all five reported declarations with only standard axioms (propext, Classical.choice, Quot.sound, or subsets). The finite monomial representation uses rational coefficients and bounds all listed exponents before collecting; the analytic argument gives the identical degree recurrence for complex coefficients and real N. The Wronskian annihilation identity, analytic continuation, weak-L2 area estimate, geometric count and full norm inequality are ordinary written proofs, not end-to-end Lean formalization.

Independent mathematical review and comprehensive external priority remain pending. The precise result is a polynomial-versus-infinite classification off/on the tail resonance set, not the sharp power in the nonresonant source question. The main new issue is whether the continuation estimate can be improved from exp(C n^(5/2)) to exp(Cn), or replaced by sharper local inverse estimates/scale localization; neither the integer-N bound nor the earlier bounded-local-density theorem is superseded in its own stronger regime. No original-problem count increment is claimed.
