# Sharp co-centered rational Bernstein order for arbitrary widths (integer powers)

Agent 71, 8 December 2026. Author-level theorem for Nielsen P5.3.1(b), issue #4265. The proof below treats arbitrarily many arbitrarily close widths and arbitrarily large scale ratios simultaneously. It is not a new original-problem count. Independent review and external priority remain open.

## 1. Statement

Let d>=2, N>=2 an integer, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Consider

    F(x)=f(|x|),   f(r)=sum_(i=1)^n a_i (r^2+w_i^2)^(-N),   w_i>0,

with arbitrary real or complex a_i and F in L_p(R^d). Assume

    beta not in {2N+2j : j=0,1,2,...}.                       (1.1)

Then, uniformly over all positive widths, coefficients and n>=1,

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,phi) n^s ||F||_p.   (1.2)

The common center can of course be any point by translation invariance. The constant does not depend on width separation or width ratios. This includes cancellation-dependent sums when 2Np<=d, and even the odd resonances beta=2N+2j+1 at which unrestricted translations can have infinite fixed-n quotient. Only the even co-centered resonances are excluded.

The n exponent is sharp: A46's radial Chebyshev and divided-width difference construction in [real-rational-finiteness-radial-lower-agent46.md](real-rational-finiteness-radial-lower-agent46.md), Sections 7--8, gives real co-centered sums of at most n atoms with quotient >=c n^s and all widths in an arbitrarily small interval about 1. At beta=2N+2j<d, the [Director's scale-resonant construction](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md) gives infinite quotient at n>=j+2 (even dyadic widths suffice). Thus (1.2) and the existing lower results determine the sharp unrestricted co-centered order for all integer N>=2 at every nonresonant co-centered parameter, and exclude any finite uniform polynomial bound at the even resonances. They do not determine the sharp exponent when centers are also arbitrary.

This improves both the previous fixed-n co-centered finiteness at arbitrary collisions and the full-dictionary integer upper n^[s(1+2/d)]. Unlike the separated-scale n^(s/d) theorem, the bound is sharp over *all* co-centered widths, including large dense clusters. The new ingredient is a weighted pole budget: each atom costs O(1) in total over all dyadic radii rather than n being charged at every effective radius.

## 2. Cauchy representation after cancelling the poles

Use f(z)=sum_i a_i(z^2+w_i^2)^(-N) as a rational function on C. Set gamma=(d-1)/p, so gamma+1/p=beta. On the upper half-plane put

    B_+(z)=prod_i ((z-i w_i)/(z+i w_i))^N,
    G_+(z)=(-i z)^gamma B_+(z) f(z).

The power uses the branch with log on the right half-plane. The zeros of B_+ cancel every upper pole of f, including when widths coincide. On the real line,

    |G_+(t)|=|t|^gamma |f(t)|.

The same assertions hold in the lower half-plane for B_-(z)=prod_i ((z+i w_i)/(z-i w_i))^N and G_-(z)=(i z)^gamma B_-(z) f(z). No assumption that the coefficients are real is needed.

If f is not identically zero, its expansion at infinity has first term c z^(-q), q in 2N+2 Z_(>=0). Radial L_p membership implies q>beta; otherwise the radial integral diverges, also at equality. Thus G_+ and G_- decay uniformly at infinity like O(|z|^(gamma-q))=o(|z|^(-1/p)). Near zero they tend to zero since gamma>0 and f is analytic there. Cauchy's theorem on expanding half-disks, with a small semicircle around zero if needed, gives for y>0

    G_+(x+i y)=(1/(2 pi i)) integral_R G_+(t)/(t-x-i y) dt.   (2.1)

For y<0 there is the analogous lower half-plane formula with reversed orientation. The integral is absolutely convergent by Holder (p>1) and the L_p boundary norm; the large and small arcs vanish by the stated growth estimates. This justifies the formula without any abstract Hardy-space identification.

For k in Z define R_k=2^k,

    u_k=(integral_(R_k<=|t|<2R_k) |t|^(d-1)|f(t)|^p dt)^(1/p),
    U_k=sum_(j in Z) 2^(-eta |j-k|) u_j,
    eta=min(1/p,1-1/p)>0.

The evenness of f gives sum_k u_k^p=2 ||F||_p^p/|S^(d-1)|. Discrete Young yields ||U||_(ell^p)<=C||u||_(ell^p).

Whenever |z| is comparable to R_k (with fixed comparability constants), y=|Im z|>0, (2.1) implies

    |G_+(z)| or |G_-(z)|
      <= C R_k^(-1/p) [1+(R_k/y)^(1/p)] U_k.                (2.2)

Indeed for j far below k, |t-z|>=c R_k, and Holder on the jth shell gives contribution <=C R_k^(-1) 2^(j/p') u_j; after factoring R_k^(-1/p), its geometric weight is 2^(-(k-j)/p'). For j far above k the denominator is >=c 2^j and the contribution is <=C 2^(-j/p)u_j. For the bounded number of neighboring shells use

    ||1/(t-z)||_(L_(p')(R)) <= C_p y^(-1/p),

by rescaling the integral of (1+t^2)^(-p'/2), where p'=p/(p-1)>1. These estimates prove (2.2), with no dependence on any atom parameter.

## 3. Weighted Blaschke growth and local inverse estimates

Define the dyadic pole budget

    S_k=sum_(i=1)^n min(w_i/R_k,R_k/w_i),   M_k=1+ceil(C_0 S_k).

For each fixed w>0, splitting the geometric series at floor(log_2 w) shows

    sum_(k in Z) min(w/R_k,R_k/w)<=4,

so

    sum_k S_k<=4n,     sum_k S_k^d <=(4n)^d.                (3.1)

Let r>0 be comparable to R=R_k and let z on the circle |z-r|=a r, for a sufficiently small fixed a>0. For y=Im z>0,

    |z+i w|^2/|z-i w|^2 = 1+4 y w/|z-i w|^2.

Since Re z>=(1-a)r, |z| is comparable to r, and |z-i w|^2>=c(r^2+w^2) uniformly in w>0. For w<=4r this follows from Re z; for w>4r use |z-i w|>=w-|z|. Using log(1+t)<=t for t>=0 and multiplying the factors gives

    |B_+(z)|^(-1) <= exp(C_N S_k).

The reflected estimate holds for B_- on the lower semicircle. The same growth bound is true on the entire circle |z|=R (upper and lower semicircles separately) whenever every w_i lies outside [R/4,4R], because |z-i w|>=|R-w|>=c(R+w). In both estimates, combine with (2.2) and |z|^(-gamma) to obtain the integral bound

    (1/(2 pi)) integral_0^(2 pi) |f(r+a r exp(i theta))| dtheta
        <= C R^(-beta) exp(C S_k) U_k.                      (3.2)

Indeed y=a r |sin theta| and the singular factor |sin theta|^(-1/p) is integrable since p>1. The exceptional two real points do not affect the integral. The disk is free of poles since Re z>0. Cauchy's formula bounds the supremum of f on the concentric disk of half the radius by a fixed multiple of (3.2), including on the real axis. On the full circle |z|=R in the gap case just specified the corresponding inequality is

    (1/(2 pi)) integral_0^(2 pi) |f(R exp(i theta))| dtheta
        <= C R^(-beta) exp(C S_k) U_k.                      (3.3)

The key difference from an exp(C n) continuation factor is that the exponent only counts the weighted poles at that scale.

We now show, for any fixed integer m>=1 and 0<=l<=m,

    ||f^(l)||_(L_p([R/2,4R],r^(d-1)dr))
        <= C_m R^(-l) M_k^l U_k.                            (3.4)

Cover the interval by a bounded number of fixed-ratio subintervals centered at r_0 comparable to R, with larger intervals inside the pole-free disks controlled in (3.2). In the normalized local variable u=(r-r_0)/(c R), choose c sufficiently small that f has holomorphic extension to |u|<=4 and supremum <=C R^(-beta) exp(C S_k)U_k there. Truncate its Taylor series at degree D_k=ceil(C_1(1+S_k)), for a fixed sufficiently large C_1. By Cauchy's estimate, the tail and its first m derivatives on |u|<=3/2 have supremum <=C_m R^(-beta)U_k: the geometric factor 2^(-D_k) absorbs exp(C S_k), and derivatives cost only a fixed constant after using a slightly larger disk. The L_p norm of the Taylor polynomial on the outer real subinterval is <=C R^(-beta) U_k, since the actual local norm has this bound in normalized coordinates (the outer interval meets only a fixed number of adjacent radial shells and their u_j are bounded by C U_k). Use the usual interior polynomial Bernstein inequality

    ||P^(l)||_(Lp(J)) <= C_l (deg P+1)^l ||P||_(Lp(I)),  J strictly inside I.

This is the classical weighted algebraic Bernstein inequality on intervals, iterated on nested intervals, valid for 1<p<infinity (e.g. Bondarenko--Tikhonov, JEMS 19 (2017), 67--106, (1.2), DOI 10.4171/JEMS/661). Complex P are handled by real and imaginary parts. Add back the controlled tail, change variables, use r^(d-1) comparable to R^(d-1), and cover the interval. This proves (3.4) with M_k comparable to 1+S_k. The constant C_0 in M_k may be chosen large enough to dominate C_1.

Choose smooth nonnegative radial functions chi_k supported on R_k/2<=|x|<=4R_k, summing to one on R^d except the origin, with |partial^a chi_k|<=C_a R_k^(-|a|) and bounded overlap; for instance normalize dilates of one smooth bump positive on [1,2]. Set F_k=chi_k F. Repeated differentiation of a radial function gives

    |partial^alpha F(x)| <= C_alpha sum_(l=1)^|alpha|
                   r^(l-|alpha|) |f^(l)(r)|, r=|x|>0,

by the chain rule (the normalized direction derivatives cost r^-1 each). From (3.4), the product rule and polar coordinates,

    ||F_k||_p<=C U_k,
    ||partial^alpha F_k||_p <= C_m (M_k/R_k)^|alpha| U_k
       for |alpha|<=m.                                      (3.5)

The estimate is uniform on every shell, even deep inside arbitrarily long scale gaps. We will not sum the constant 1 in M_k over all integers; the next step controls that part separately.

## 4. Gap counting and normalized radial mass

Declare k active if S_k>=1/4. There are at most 16n active integers by (3.1). On a maximal consecutive inactive interval [a,b] of integers (allow infinite endpoints), every width satisfies either w_i<R_k/4 or w_i>4R_k throughout the interval. The set of near widths and far widths is constant there: changing sides between consecutive inactive indices is impossible, since R doubles but the ratio would have to cross [1/4,4]. In the corresponding common annulus, the Laurent expansion of f has support in

    Lambda={0,2,4,...} union {-2N,-2N-2,-2N-4,...}.          (4.1)

Indeed a far atom is holomorphic at zero in its Taylor disk with only even nonnegative powers, while a near atom is z^(-2N) times a power series in z^-2. Each individual expansion converges on the stated annulus. There are no intermediate or odd powers. By (3.3) and S_k<1/4, Cauchy's coefficient formula for the common Laurent series f(z)=sum_(l in Lambda) c_l z^l gives

    |c_l| R_k^(l+beta) <= C U_k,                             (4.2)

for every inactive k in this interval and every l in Lambda. The constant is independent of interval length and atom count.

By (1.1) there is delta>0 such that |l+beta|>=delta for every l in Lambda. For a finite lower endpoint a, bound coefficients with l+beta<0 using k=a in (4.2); for a finite upper endpoint b, bound those with l+beta>0 using k=b. If a=-infinity, all widths are far and there are no negative exponents in (4.1). If b=+infinity, all widths are near and radial L_p membership forces c_l=0 whenever l+beta>=0: the largest nonzero exponent determines the tail, and any exponent >=-beta makes the radial integral divergent. These observations remove the term with an infinite endpoint.

For an interior index k with k>=a+2 and k<=b-2 when the respective endpoints are finite, and r in [R_k,2 R_k], sum the resulting geometric series, whose exponent strings have step 2. This gives

    r^beta |f(r)| <= C_delta [
       2^(-delta(k-a)) U_a + 2^(-delta(b-k)) U_b ],           (4.3)

omitting infinite-endpoint terms. For example on the first part use (r/R_a)^(l+beta), with r/R_a>=4 and l+beta<0; on the second use (r/R_b)^(l+beta) with r/R_b<=1/2 and l+beta>0. The coefficient sets can be split into finitely many initial exponents and the remaining unit-spaced (here step-two) geometric tails; the bound is uniform. Integrating the pth power of (4.3) in dr/r yields the same bound, up to constants, for u_k. For k within two layers of either finite endpoint, including short intervals, simply use u_k<=2^(eta |k-a|) U_a or the analogous U_b.

Hence for every inactive interval,

    sum_(k in interval) u_k^tau <= C_(delta,tau)
                   sum_(finite endpoints e) U_e^tau.       (4.4)

This uses either triangle inequality or subadditivity with a fixed factor for two terms and sums a convergent geometric series over k. The total number of maximal inactive intervals is at most 16n+1; each finite endpoint belongs to only one interval, with a singleton endpoint counted at most twice. Combine (4.4) with the active indices, where u_k<=U_k. Holder on this set of O(n) indices (tau<p) and the ell^p bound on U yields

    ||u||_(ell^tau) <= C n^(1/tau-1/p) ||F||_p
                    = C n^(s/d) ||F||_p.                   (4.5)

Convolution with the exponentially decaying sequence 2^(-eta |j|) is bounded also on ell^tau, for tau<1 by taking tau powers and subadditivity. Thus

    ||U||_(ell^tau) <= C n^(s/d) ||F||_p.                    (4.6)

This is the effective shell count: long gaps cost only their endpoints, independently of width ratios. In particular no log n or scale ratio loss has been inserted.

## 5. Besov synthesis and sharp degree budget

For clarity, we spell out the variable-degree synthesis consequence of (3.5). Pick integer m>s. With phi the source's Schwartz annular cutoff and phi_t=t^(-d)phi(./t), t dyadic, we claim

    ||F||_(dot B^s_(tau,tau))
       <= C (sum_k (M_k^s U_k)^tau)^(1/tau).                 (5.1)

When tau>=1, group k by a dyadic number lambda satisfying lambda<=R_k/M_k<2lambda. Put g_lambda=sum F_k over that group and V_lambda=(sum (M_k^s U_k)^tau)^(1/tau) over it. By bounded overlap, Holder on each support of volume O(R_k^d), and (3.5),

    ||g_lambda||_tau <= C lambda^s V_lambda,
    sum_(|alpha|=m)||partial^alpha g_lambda||_tau
                   <= C lambda^(s-m) V_lambda.

Young's convolution bound and Taylor remainder using vanishing moments of phi give

    t^(-s)||phi_t*g_lambda||_tau
      <= C (t/lambda)^(-s) min(1,(t/lambda)^m) V_lambda.

As a dyadic ratio kernel this is in ell^1, because 0<s<m. The triangle inequality and discrete Young prove (5.1).

If 0<tau<1, use tau-power subadditivity over k. Rescale one F_k by R_k to v supported in the fixed ball of radius 4. Its L_p norm is <=C R_k^(-d/p)U_k and order-m derivative norms <=C M_k^m R_k^(-d/p)U_k. For dyadic t<=1, inside the ball of radius 8 use L_p Young and Taylor remainder followed by Holder to L_tau on a finite volume. Outside that ball, Schwartz decay of phi_t bounds the convolution by C_L t^(L-d)(1+|x|)^(-L)||v||_1. Choose L sufficiently large that L-d>m and L tau>d. This yields

    ||phi_t*v||_tau <= C min(1,(M_k t)^m) R_k^(-d/p) U_k.

For t>=1 compact support gives <=C t^(-d+d/tau) R_k^(-d/p)U_k (a direct pointwise bound by the scaled Schwartz envelope). After multiplying by t^-s this coarse exponent is -d+d/p<0. Sum fine scales splitting at t=1/M_k, then coarse scales; since 0<s<m, the result is C M_k^s R_k^(-d/p)U_k. Scaling back, the critical Besov scaling exponent is d/tau-s=d/p, so ||F_k||_B<=C M_k^s U_k. This proves (5.1) in the quasi-Banach range as well. These arguments can initially be made for finite k. The nonnegative partition and F in L_p give L_p convergence of partial sums, convolution with phi_t converges pointwise by Holder, and Fatou gives (5.1) for the full series.

Finally M_k<=C(1+S_k). Split its s-th power into C(1+S_k^s). The first sequence U_k is controlled by (4.6). For the second, Holder with 1/tau=1/p+s/d and (3.1) give

    ||(S_k^s U_k)_k||_(ell^tau)
       <= (sum_k S_k^d)^(s/d) ||U||_(ell^p)
       <= C n^s ||F||_p.

The quasi-triangle inequality, (4.6) and n^(s/d)<=n^s prove (1.2).

## 6. Scope, evidence, and next directions

This is a proof by elementary complex analysis, a weighted Cauchy representation, the standard interior polynomial Bernstein inequality, exact Laurent support, and geometric summation. The lower bound is the already-recorded A46 theorem, not a new duplicate. The finite multiplicity and pole-cancellation algebra are exact; the analytic argument is not end-to-end Lean-formalized. The integer N restriction is essential for the particular Blaschke cancellation used: for noninteger powers each summand has branch points, and multiplying by fractional pole factors does not generally produce a single-valued Hardy function. We do not claim the same proof extends to real noninteger N.

A promising route to the non-centered problem is a local radial-line Blaschke estimate about a cluster representative, since the roots of the line quadratics have modulus sqrt(w_i^2+|b_i-b_*|^2). The weighted pole budget then interacts with the spatial merge tree; proving a global dth-power budget with localized observations remains a separate obligation. The compact-center common-width theorem of A71 is [bounded-diameter-spectral-agent71.md](bounded-diameter-spectral-agent71.md), and the all-width unrestricted-center integer theorem of A46 remains the best established general upper here. A scoped search for prescribed-pole Bernstein estimates located the classical Borwein--Erdelyi--Zhang rational-space theorem (J. London Math. Soc. 50 (1994), 501--518) and the literature on rational Bernstein factors, but did not identify this exact radial critical Besov n-order statement. Comprehensive external priority is not claimed. Source scope: https://arxiv.org/abs/2612.06542v1, Problem 5.3.1(b). Independent review requested. No new original-problem count.
