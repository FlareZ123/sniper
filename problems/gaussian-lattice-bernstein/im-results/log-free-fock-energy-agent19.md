# Log-free common-width Gaussian Bernstein upper for every p >= 2

Agent 19, 2026-12-09, issue #4264; author-level analytic partial result. This strengthens the exact earlier [Fock localization](fock-localization-agent19.md) (blob ccdd934f795bd4106046b61aa2076883b56cfde0). The common-width collinear exponent is now sharp, with no logarithmic loss. Full mixed-width question, p<2 logarithm removal and the optimal exponent for general noncollinear centers are not claimed solved. Independent review and external priority pending.

## 1. Statement

Let d>=k>=1, 2<=p<infinity, s>0, beta=s/d and 1/tau=1/p+beta. For any at most n>=1 common-width Gaussian translates in R^d with centers in an arbitrary affine k-flat and arbitrary complex coefficients,

    ||S||_{dot B^s_{tau,tau}(R^d)}
       <= C(d,k,p,s) n^((d+k) beta/2) ||S||_{L_p(R^d)}.       (1)

The bound is independent of centers' diameter, separation, the coefficients, and the common width. In particular k=d gives C n^s for all centers; k=1 gives exactly the exponent s(d+1)/(2d) in Nielsen's arXiv:2612.06542 Theorem 1.2.1 (the lower construction uses common-width collinear translates). Thus the restricted collinear common-width supremum has sharp order n^((d+1)s/(2d)) for p>=2, including d=1. This is not a solution of the unrestricted dilates-and-translates question.

The new ingredients are (a) a *relative* phase-space estimate, not the previous global-norm pointwise bound, (b) a joint weighted-volume estimate summing over all dyadic high scales, and (c) a unit-cube local-energy reduction at low frequencies. In particular the borderline d=k=1 sum is handled without counting O(log n) scales separately.

Throughout, positive constants may change and depend on fixed dimensions, p,s and chosen Schwartz cutoffs, but not n or positions. Fourier-transform normalization constants are harmless. Combine coincident centers, and fix width and origin by translation, rotation and critical dilation invariance.

## 2. A relative phase-space localization estimate

Work first in R^k, f=sum_i a_i g(t-c_i), g(t)=pi^(-k/4)exp(-|t|^2/2). Let V f(y,eta)=<f,pi(y,eta)g> with pi(y,eta)g(t)=exp(i eta dot t)g(t-y). Put

    P(y,eta) = sum_i 1/(1+|y-c_i|^2+|eta|^2).

We prove for constants a,c>0

    exp(a/P(z)) |V f(z)| <= C integral exp(-c|z-z'|^2) |V f(z')| dz'.  (2)

Here z=(y,eta) is a real phase-space point. This is stronger than the global-norm bound in the earlier manuscript.

Proof: use the Segal--Bargmann unitary on L2(R^k), with Fock norm ||F||_a0^2=pi^(-k) integral |F(w)|^2 exp(-a0|w|^2) dw on C^k. A normalized Weyl packet corresponds (up to phase) to the normalized evaluation kernel at complex point w_z=(y+i eta)/sqrt(2), up to a harmless sign convention. Translation centers correspond to u_i=c_i/sqrt(2). Weyl displacement U_{w_z} is unitary for a0=1 and intertwines phase-space translation; its inverse maps zeros at u_i to zeros at v_i=u_i-w_z. The annihilator of the finite span consists exactly of Fock functions vanishing at every u_i.

Set mu=sum_i |v_i|^(-2), allowing infinity when a v_i is zero. For small mu take L_i(w)=w dot conjugate(v_i)/|v_i|^2, H(w)=product_i (1-L_i(w))exp(L_i(w)). Then H(v_i)=0 and |H(w)|<=exp(mu |w|^2/2): the elementary scalar inequality follows from |1-lambda|^2 exp(2 Re lambda)<=exp(|lambda|^2). On |w|<=R=(2 sqrt(mu))^(-1), the expansion log H=-sum_i sum_{r>=2} L_i^r/r gives |log H|<=1/4. The inverse 1/H is holomorphic there, bounded by exp(1/4). Let Q be its Taylor polynomial through total degree K=floor(c0/mu), c0=1/128. Cauchy on complex radial lines bounds degree-r terms by exp(1/4)(|w|/R)^r, so |1-HQ|<=C 2^(-K) on |w|<=R/2. Globally |Q|<=C(K+1)max(1,(|w|/R)^K). For |w|>=R, log(|w|/R)<=(|w|/R)^2/2, hence 2K log(|w|/R)<=4Kmu |w|^2<=|w|^2/32. If mu<=1/16, the integrand of ||1-HQ||_(1/2)^2 on the complement of the inner ball is <=C(K+1)^2 exp(-|w|^2/4). Its integral is <=C exp(-c/mu), absorbing the polynomial. On the inner ball the Taylor error gives the same exponential. Shrinking the fixed small-mu threshold if needed, we have ||1-HQ||_(1/2)<=C exp(-c/mu).

For larger mu use the zero annihilator and residual 1. In the small-mu range P(z) is comparable to mu (all |v_i|>=1 there); in the large-mu range P(z) is bounded below by a positive constant, because either some |v_i|<1 or the two sums are comparable. Thus in either case the residual at the origin R_z is in the stronger Fock space and satisfies ||R_z||_(1/2)<=C exp(-a/P(z)); U_{w_z}(1-R_z) annihilates f. No coefficient bound is used.

The reproducing-kernel Cauchy--Schwarz inequality in the stronger Fock space gives |R_z(w)|<=C||R_z||_(1/2) exp(|w|^2/4); one can also see this directly by expanding in normalized monomials. Consequently the normalized evaluation of U_{w_z}R_z at w_{z'} has absolute value <=C exp(-a/P(z)) exp(-c|z-z'|^2), using Weyl covariance. Write r_z for its inverse Bargmann transform. We have V f(z)=<f,r_z> up to a unit phase and |V r_z(z')| bounded as just stated. The STFT Moyal pairing identity (Plancherel in eta, then integrate the squared window in y) yields (2). All f here are Schwartz, r_z is in L2, so the pairing is valid.

Let E(y,eta)=exp(a/P(y,eta))|V f(y,eta)|. By (2), Minkowski and convolution with the integrable Gaussian on both coordinates,

    ||E||_{L^p_y(L^2_eta)} <= C ||V f||_{L^p_y(L^2_eta)}
                           <= C ||f||_p, p>=2.                (3)

For the last inequality, Plancherel gives integral_eta |V f(y,eta)|^2=C (|f|^2*|g|^2)(y); apply Young in L^(p/2), which is a norm because p>=2. This is the reason for the p>=2 restriction in the proof.

## 3. Weighted dyadic band energy

Use product Gevrey-2 lowpass cutoffs chi_k, equal to one on the unit coordinate cube and zero outside the double cube. Define L_R^k by chi_k(omega/R) and Delta_R^k=L_R^k-L_(R/2)^k for dyadic R. These give the usual homogeneous Besov norm, including tau<1. The band symbol m_R is supported in an annulus A_R={a0 R<=|omega|<=b0 R} with fixed positive constants a0,b0. Write

    P_R(x)=sum_i (1+|x-c_i|^2+R^2)^(-1), R>=0,
    D_R(eta)=dist(eta,A_R).

For R>=1 we prove
    || ( sum_R || exp(a1 P_R(x)^(-1/5)) V(Delta_R^k f)(x,.) ||_2^2 )^(1/2)
       ||_{L^p_x}
       <= C ||f||_p.                                         (4)

To see this, the STFT reconstruction identity and Fourier transform of Gaussian packets give V(Delta_R f)(x,xi)=C integral K_R((x,xi),(y,eta)) V f(y,eta) dy deta, where up to a phase the kernel is the Fourier integral in omega of

    m_R(omega) exp(i(x-y) dot omega)
       exp(-|omega-xi|^2/2) exp(-|omega-eta|^2/2).

For R>=1 the Gevrey-2 derivative bounds of m_R are C^(m+1)(m!)^2, independent of R. Such a cutoff is obtained by convolution with the bump exp(-1/(1-t^2)) on (-1,1), extended by zero; Cauchy's derivative estimate at distance proportional to 1-|t| and optimization give the Gevrey bound. Gaussian derivatives satisfy C^(m+1)m! times a slightly wider Gaussian (complex Cauchy on unit disks). Leibniz and integration, retaining fractions of both Gaussian exponents, therefore bound the L1 norm of the mth coordinate derivative of the amplitude by

    C^(m+1)(m!)^2 exp(-c|xi-eta|^2) exp(-c D_R(eta)^2).

Indeed |xi-eta|^2<=2(|omega-xi|^2+|omega-eta|^2), and |omega-eta|>=D_R(eta) on the support of every symbol derivative; a remaining Gaussian in omega-eta integrates uniformly. Integrate by parts along a coordinate of maximal |x-y| and take m proportional to sqrt(|x-y|), with m=0 for bounded |x-y|. Thus

    |K_R|<=C exp(-c sqrt(|x-y|)) exp(-c|xi-eta|^2)
                                     exp(-cD_R(eta)^2).       (5)

For every center, triangle inequality and R<=C(|eta|+D_R(eta)) imply

    P(y,eta) <= C P_R(x)(1+|x-y|+D_R(eta))^2.

Let A=P_R(x)^(-1), T=1+|x-y|+D_R(eta). Splitting T>=A^(2/5) and T<A^(2/5), and absorbing bounded A, shows
    a/P(y,eta)+c sqrt(|x-y|)+c D_R(eta)^2 >= c' A^(1/5)-C.
Indeed the first term is at least cA/T^2 in the second case, and the other terms are at least c sqrt(T)-C in the first. Reserve fixed positive fractions of the last two exponents in (5) for integration and counting. Substituting E from (3) then gives
    exp(a1 P_R(x)^(-1/5)) |V Delta_R f(x,xi)|
       <= C integral exp(-c sqrt(|x-y|)) exp(-c|xi-eta|^2)
                       exp(-cD_R(eta)^2) E(y,eta) dy deta.   (6)

For each eta, sum over dyadic R>=1 of exp(-2c D_R(eta)^2) is bounded uniformly. There are O(1) dyadic R with R comparable to max(1,|eta|); above that range D_R>=c R, and below it D_R>=c |eta| with at most O(log(2+|eta|)) terms. For fixed y take the L2 norm in xi separately for each R using Young; then square-sum the norms, using that multiplicity bound. Minkowski in y (on the Hilbert space direct sum) bounds the vector norm in (4), pointwise in x, by C times the convolution of exp(-c sqrt(|.|)) with ||E(y,.)||_2. Young in Lp_x and (3) prove (4). In particular, because p>=2,

    sum_R integral ||exp(a1 P_R(x)^(-1/5)) V Delta_R f(x,.)||_2^p dx
       <= C ||f||_p^p.                                      (7)

This step avoids any frequency-volume factor R^k in the energy estimate.

Partition R^k into unit half-open cubes Q_j=j+[0,1)^k, j in Z^k. For x in Q_j, P_R(x) and P_R(j) are comparable uniformly in R>=0 (triangle inequality, adding 1). Let A_Rj=(integral_{Q_j}|Delta_R f(t)|^2 dt)^(1/2). Plancherel in xi and the positive lower bound of |g(t-x)| on Q_j x Q_j give
    integral_{x in Q_j} ||V Delta_R f(x,.)||_2^2 dx >= c A_Rj^2.
Apply Jensen to p/2>=1 on the unit cube in (7), decreasing a1 to account for comparability. Thus with b=1/5 and a2>0,
    sum_{R>=1,j} exp(p a2 P_R(j)^(-b)) A_Rj^p <= C ||f||_p^p. (8)

The same argument without bandpasses, using E from (3) and P(y,eta)<=P_0(y), gives for A_j=(integral_{Q_j}|f|^2)^(1/2),
    sum_j exp(p a2 P_0(j)^(-b)) A_j^p <= C ||f||_p^p.        (9)
Here exp(a/P_0) dominates exp(a2/P_0^b) up to a constant for all positive P_0, so the same b is permissible. These cube-energy estimates, rather than a global supremum tail, are what permit log-free counting.

## 4. A joint weighted-volume theorem

For any finite multiset of n centers in R^k, any d>=k>=1 and t>0,

    sum_{dyadic R>=1} R^d |{x:P_R(x)>=t}|
        <= C(d,k) (n/t)^((d+k)/2).                          (10)

Proof: let mu(B) count centers in a closed ball, with multiplicity. For R>=1, annular summation gives
    P_R(x) <= 4 sum_{m>=0} mu(B(x,2^m R))/(2^m R)^2.
Fix epsilon=d/(d+k)>0 and a_m=c_epsilon t 2^(-epsilon m), where 4 sum_m a_m<t. If P_R(x)>=t, some m has mu(B(x,r))>=a_m r^2, r=2^mR. For fixed m call these balls eligible. Their dyadic radii are bounded above by sqrt(n/a_m) and below by 2^m, hence have finitely many possible scales. Process scales in descending order, at each choosing a maximal disjoint family of eligible closed balls disjoint also from all earlier selections. Such a greedy family is finite (each selected ball contains at least one of the n centers); it can be continued until maximal at that scale. Every eligible ball intersects a selected ball of at least its radius. For a selected ball B_i of radius r_i, the centers x of all balls it covers are in 2B_i and their corresponding R satisfy R<=2^(-m)r_i. Therefore their contribution to the left side of (10), using a union bound, is at most
    C sum_i r_i^k sum_{dyadic 1<=R<=2^(-m)r_i} R^d
       <= C 2^(-md) sum_i r_i^(d+k)
       <= C 2^(-md) (n/a_m)^((d+k)/2).
The last inequality uses r_i^2<=mu(B_i)/a_m, disjointness, and sum_i u_i^q<=(sum_i u_i)^q for q=(d+k)/2>=1 and u_i>=0. Summing m yields a convergent geometric series since epsilon(d+k)/2=d/2<d. This proves (10), without any separation, diameter, or logarithmic correction. In particular it counts frequency and space jointly even when k=d=1.

For every b,c>0 layer cake applied to the increasing function exp(-c t^(-b)) and (10) gives
    sum_R R^d integral exp(-c P_R(x)^(-b)) dx <= C n^((d+k)/2). (11)
Indeed integrate cb t^(-b-1)exp(-c t^(-b)) t^(-(d+k)/2) on (0,infinity), which is finite at both ends. Tonelli justifies the positive sum. Unit-cube comparability gives the same bound with integral replaced by sum_j exp(-c P_R(j)^(-b)), changing c by a constant. Since P_0<=2P_1, the R=1 term also gives
    sum_j exp(-c P_0(j)^(-b)) <= C n^((d+k)/2).             (12)
No assumption about distribution of centers on the k-flat has entered.

## 5. High bands and coarse scales for tau<=2

Fix beta=1/tau-1/p>0, s=d beta. Suppose 0<tau<=2. By Hölder on the unit cubes, ||Delta_R^k f||_tau^tau<=sum_j A_Rj^tau. Apply Hölder with exponents p/tau and p/(p-tau) to (8), using s tau p/(p-tau)=d and (11). This yields
    (sum_{R>=1}[R^(d beta)||Delta_R^k f||_tau]^tau)^(1/tau)
         <= C n^((d+k)beta/2) ||f||_p.                     (13)
This also works for tau<1, since Hölder is applied to positive sequences with exponents >1, not to the quasi-norm as a norm. By (9),(12) the same Hölder gives
    ||(A_j)||_{ell^tau} <= C n^((d+k)beta/2) ||f||_p.       (14)

For coarse scales R=1/h<=1, T_R=L_R^k or Delta_R^k, the Schwartz convolution kernel satisfies |K_R(t)|<=C_M h^(-k)(1+|t|/h)^(-M). On unit cubes ||f 1_{Q_j}||_1<=A_j. For x in Q_l,
    |T_R f(x)| <= C_M sum_j h^(-k)(1+|l-j|/h)^(-M) A_j.
If tau>=1, this discrete kernel has uniformly bounded ell^1 norm (M>k), so sequence Young followed by integration on the cubes gives ||T_R f||_tau<=C||(A_j)||_{ell^tau}. If 0<tau<=1, take tau powers before summation; the kernel's ell^tau power sum is <=C h^(k(1-tau)) for M tau>k. Thus ||T_R f||_tau<=C h^(k(1/tau-1))||(A_j)||_{ell^tau}. Multiplying by R^(k beta), we obtain genuine geometric summability over dyadic h>=1: the factors are h^(-k beta) for tau>=1 and h^(-k(1-1/p)) for tau<=1. In particular
    (sum_{R<=1}[R^(k beta)||T_R f||_tau]^tau)^(1/tau)
         <= C n^((d+k)beta/2) ||f||_p.                     (15)
For R>=1 the analogous kernel bound using h=1/R gives the weaker but sufficient estimate ||L_R^k f||_tau<=C R^k||(A_j)||_{ell^tau}: bound it on Q_l by C R^k sum_j (1+|l-j|)^(-M) A_j, with adjusted C near neighboring cubes. Sequence Young or subadditivity applies as before. No extra power of n occurs.

## 6. Tensor lift and the remaining tau>2 case

The original sum is S(x,x')=f(x)G(x'), with G a fixed Gaussian in R^(d-k). Tensor product cutoffs give
    Delta_R^d S = (Delta_R^k f)(L_R^(d-k) G)
                 + (L_(R/2)^k f)(Delta_R^(d-k) G).
If k=d omit the second term and the transverse factors. Products in separate coordinates have exactly factored L_tau quasi-norms. At R>=1 the transverse lowpasses are uniformly bounded in L_tau and bandpasses decay faster than any power of R, by Fourier Gaussian decay and integration by parts. Apply (13) to the first term and the polynomial R^k lowpass estimate after (15) to the second; the boundary R/2=1/2 is covered by (15). For R<=1 both transverse norms are <=C R^((d-k)(1-1/tau)): rescale the compact smooth symbols times Ghat(R omega), whose inverse transforms have uniform Schwartz seminorms. The weight R^(d beta) then equals R^(k beta) times the additional harmless factor R^((d-k)(1-1/p)) after including the transverse norm. Use (15), also for R/2. The two-term quasi-triangle inequality holds for all tau>0 with a fixed factor. This proves (1) whenever tau<=2.

If tau>2, necessarily p>2. Put beta0=1/2-1/p>0, s0=d beta0, theta=beta/beta0 in (0,1). The already proved result at tau0=2, s0 gives
    (sum_R [R^s0 ||Delta_R^d S||_2]^2)^(1/2)
        <= C n^((d+k)beta0/2)||S||_p.
The ordinary Littlewood--Paley square-function upper bound at p>=2 implies
    (sum_R ||Delta_R^d S||_p^p)^(1/p)<=C||S||_p,
since sum_R |a_R|^p <= (sum_R |a_R|^2)^(p/2) pointwise. Interpolate each individual band by ordinary integral Hölder,
    ||Delta_R S||_tau <= ||Delta_R S||_p^(1-theta)||Delta_R S||_2^theta,
and apply sequence Hölder with reciprocals tau(1-theta)/p and tau theta/2 summing to one. The resulting Besov bound is the product of those two sequence bounds to powers 1-theta and theta. Since theta beta0=beta, it is exactly (1). No interpolation property of the nonlinear dictionary is assumed.

## 7. Exact scope and next obligations

Nielsen's December 3, 2026 arXiv:2612.06542 lower bound is explicitly for fixed-width collinear translates; together with (1), the restricted common-width collinear problem has exact n-order for all 2<=p<infinity (d=1 included). For arbitrary centers k=d the upper n^s need not be optimal in d>=2; the general lower remains n^((d+1)s/(2d)). For 1<p<2 the earlier Fock pointwise proof still gives n^((d+k)s/(2d)) log^A. The weighted mixed norm in (3) requires p>=2 and cannot simply be asserted for p<2; resolving that range requires a different local energy or an inverse-operator argument. The Hardy endpoint and arbitrary dilations remain open on this route. The fixed-lattice results may yield smaller upper bounds in their domain.

Classical inputs are Bargmann/Fock normalized evaluation, Moyal and STFT reconstruction, smooth dyadic Littlewood--Paley norms/square functions, elementary Young and Hölder. The relative annihilator estimate, weighted dyadic energy, joint volume counting and cube-energy coarse summation are supplied here. The prior Erdelyi 2006 derivative theorem is not needed for this proof. A bounded external search on December 9 for Gaussian translate Besov Bernstein, phase-space localization, coherent span and inverse-square potentials found Nielsen's lower and known derivative estimates but no matching log-free upper; this is not comprehensive novelty clearance. The original source asks about all dilates/translates, not just fixed width. No additional original solution count is warranted. Request independent review of (2)--(4), the frequency-distance multiplicity, the disjoint-ball joint volume estimate (10), and the all-tau low-frequency argument. Full analytic Lean formalization is not claimed.
