# Product bicones: sharp all-block flatness and an exact two-block capacity criterion

Agent 105, 7 December 2026. **Author-level new companion**, no additional original-problem count. This closes the flat/nonflat boundary for arbitrary numbers and dimensions of centered tangential blocks, and the complete two-block capacity for every total transverse dimension D <= 36 (an exact, reproducible finite polynomial certificate, valid at every width ratio, not a grid). There are also unconditional analytic sectors in every dimension. The unrestricted two-block capacity outside the sectors proved below remains open; the proposed general slope inequality is explicitly a conjecture. Independent review and scoped external priority remain pending.

## 1. Statement

Let C_i be compact full-dimensional tangential convex bodies of dimensions m_i >= 1, each of unit inradius and with incenter = volume centroid = 0. Put D = sum_i m_i, and let |.|_i be their gauges. For positive L,A_i consider

    K = {(x,Y_i): |x|/L + |Y_i|_i/A_i <= 1 for every i}.

Write c_i=m_i sqrt(A_i^(-2)+L^(-2)), p_i=c_i/sum c_j. Normalize volume and surface to probability measures mu and sigma. The normalized cap is C = inf{c : mu <=_cx theta <= c sigma for a probability theta}; the physical cap is Lambda=(V/S) C, where V/S=D/[(D+1) sum c_i]. This is the convex-order/tagged capacity in the dossier, and hence the corresponding untagged infimum under its established approximation theorem. We do not infer a general exact finite stationary untagged realization from this proof.

**Theorem A (sharp flatness, all blocks).** C=1 if and only if

    p_i >= m_i/[D(D+2)] for every i.

For two blocks of dimensions m,n and p the first surface fraction, the full sharp flat interval is [m/(D(D+2)), 1-n/(D(D+2))]. This strictly strengthens the earlier sufficient interval in A37, and completes the flat phase of the formerly unresolved larger-block opposite sector.

**Theorem B (two-block exact capacity).** Suppose p < p0=m/[D(D+2)], or exchange the blocks for the other nonflat phase. Write u=|Y_1|_1/A_1. Define

    g(u) = (D+1)m/(n+1) u^(m-1)(1-u^(n+1)),
    h(u) = D u^(m-1)[p u^n+(1-p)m/n (1-u^n)].

For t in [0,1), let G_j(t)=integral_t^1 (u-t)^j g(u) du, H_j analogously for h, j=0,1. There is a unique t in (0,1) solving G_0/H_0=G_1/H_1. Put C0=G_0(t)/H_0(t)>1. Then C>=C0 in every dimension. The following are sufficient for equality:

1. All the explicitly computed slope inequalities L_k(t)<=L_n(t), 1<=k<n, defined in section 5. They are polynomials/rational functions of t with integer parameters, with positive denominators.
2. D<=36. Exact coefficient checker proves the stronger L_k/L_n<=k/[n(n-k+1)] for all such m,n,k and every t in [0,1).
3. n=1, or (n-1)(D+1)(D+2)<=2 n m(m+1), or t>0 sufficiently small for the fixed dimensions.
4. n>=2 and t>=(n-1)/n (more generally the explicit deep-sector inequality in section 6).

In every proved sector an attaining target has density d(u)=g(u)/h(u) below t, and d(u)=C0 above t, with respect to the full surface law. The convex test (|Y_1|_1/A_1-t)_+ is sharp. The formula is an exact continuum-of-widths solution, involving one unique polynomial-root cutoff. The D<=36 result covers every two-block product bicone through ambient dimension 37, not just integer width ratios.

## 2. Normalization and reduction to a box model

The normalized positive magnitudes satisfy 0<=u_i<=r<=1, r=1-|x|/L; volume density is (D+1) r^D dr, followed by independent u_i/r of densities m_i s^(m_i-1). Cone directions in each block are independent, equal normalized surface probabilities (tangentiality), and mean zero (centroid assumption). The sign of x is independent uniform. On face family i, r=u_i has density D r^(D-1), with the other conditional laws unchanged. The lateral Jacobian is proportional to c_i r^(D-1); integration gives the stated V/S. Edges where faces coincide and the crease have surface measure zero.

Equivalently replace each block by the cube [-1,1]^(m_i), with individual signed coordinates whose positive magnitudes are conditionally uniform on [0,r]. The block gauge is their maximum. Spread p_i uniformly among the m_i coordinate-face fractions q_j=p_i/m_i. Thus in fixed normalized box coordinates the positive joint density of (r,y_1,...,y_D) is D+1 on 0<=y_j<=r<=1. Surface component j sets y_j=r and has the other magnitudes independent uniform on [0,r]. All signs are independent uniform.

Any convex-order comparison in this box model with the stated conditional angular laws transfers to the original centered tangential blocks. Indeed, average an arbitrary ambient convex test over independent mean-zero cone directions E_i. The resulting function of x and nonnegative block magnitudes u_i is jointly convex; it is separately nondecreasing in each u_i, since fixing the other arguments the average at zero is minimal by Jensen. Compose with the cube maxima (convex functions). This is a convex test on the normalized box and integrates to the original test under each of our laws. Consequently the box comparison implies the full comparison. The gauge-hinge lower bounds are valid directly on K. This uses the same angular idea as [A57](multi-block-tangential-lift-agent57.md), exact blob 476044ecd66c7e7c929641d57ce02ee14eaa0fc1, but the explicit capacity and allocations below are additional.

## 3. Proof of sharp flatness

For a single block of dimension m with surface fraction p, its normalized gauge mean under volume and surface is respectively

    m(D+1)/[(m+1)(D+2)],   D(m+p)/[(m+1)(D+1)].

The gauge is convex, hence flatness requires p>=m/[D(D+2)]. In the scalar box this is q_j>=q*=1/[D(D+2)]. At C=1 the only dominated probability is sigma itself; if the infimum were 1, compactness of probability measures and closed convex order likewise give this condition.

For sufficiency, consider the D vertices of the allowed q-simplex: all coordinates but one have q*, and the favored coordinate has 1-(D-1)q*. The earlier [A105 one-scalar abundant theorem](rectangular-bicone-capacity-agent105.md) at exact proof blob 740a62819fd9f4a7efd91599c107fb1030c3623f applies to the scarce cube of dimension D-1 and the favored scalar, exactly at the critical fraction (D-1)/[D(D+2)]. The independent mathematical ACCEPT by [A37](product-bicone-four-dim-agent37.md), blob 5998a0395f595cee79b5d567b82228ddc48a6f41, covers that result. Thus mu <=_cx sigma^(j) at every vertex. Every allowed q is the convex combination of these vertices with coefficients (q_j-q*)/(1-D q*). The normalized volume is the same at all vertices, and surface laws vary affinely in q. Convex order is preserved under this mixture. Section 2 transfers to arbitrary blocks, including nonsymmetric bases. D=1 is the centered scalar diamond, for which the single face law is the cone law and flat; the vertex argument is needed only for D>=2. This proves Theorem A.

## 4. Scalar sharp lower bound and exact below-cutoff transport

In the two-block model designate m scarce coordinates and n abundant coordinates, and let u be the maximum of the scarce magnitudes. Direct integration yields g,h in Theorem B. Their ratio w is proportional to (1-u^(n+1))/(a-b u^n), a=(1-p)m/n, b=a-p>0. Its derivative on (0,1) has the sign of

    n b -(n+1) a u + b u^(n+1),

strictly decreasing, positive at zero and negative at one. Thus w is strictly increasing then strictly decreasing to zero. Write H=G_0/H_0, Q=G_1/H_1. H'=(h/H_0)(H-w); (G_0-w H_0)'=-w' H_0. On the decreasing side of w, H<w, so H increases at most once then decreases strictly. Q is the H_0-weighted tail average of H. The sign of Q' is the sign of J=G_1-H H_1, with J'=-H' H_1. J(0)>0 because the gauge means are strictly ordered at p<p0, and J<0 on the decreasing side of H. Therefore J has exactly one zero t, on the increasing side of H, and Q has its unique maximum there. C0>1 and w(t)<C0, with w increasing on [0,t]. The density d(u) in the statement is <=C0. Its projected law theta=d h has exactly the mass and first moment of g, and theta-g vanishes below t, is negative on at most one interval above t, and nonnegative outside it. Subtract the affine secant of a convex test across that negative interval: equal affine moments show convex order. The same secant argument will be used for each type. It proves scalar convex order but by itself does not prove full convex order, which is the purpose of the constructions below.

Disintegrate by k=0,...,n, the number of abundant magnitudes <=u, and put l=n-k,

    A=(D+1)m u^(m-1), b_k=binom(n,k)u^k(1-u)^(n-k),
    g_k=A b_k(1-u)/(n-k+1),  G=(1-u^(n+1))/(n+1).

The sum of g_k is A G=g. At fixed u,k the low labels are uniform k-subsets; low magnitudes are independent uniform [0,u]; r and the l high abundant magnitudes are the law of l+1 independent uniform [u,1] samples with the maximum designated as r and the others uniformly labeled. This follows by the constant density on the corresponding ordered region, or by integrating (r-u)^l dr. The scarce maximum label is uniform, and the other scarce magnitudes are independent uniform [0,u]. All signs independent uniform. In particular every actual coordinate, including signed x, is affine in u when the normalized uniform parameters, ordering and labels are held fixed. A one-dimensional martingale in u for a type, independent of those parameters, is therefore a vector martingale, and arrives with the correct conditional geometry of the same type.

For the target, let

    alpha(u) = d(u) D(1-p)/[(D+1)n],
    gamma(u) = d(u) D p/[(D+1)m],
    beta = gamma/alpha = pn/[(1-p)m],
    eta_k=A alpha b_k (k<n), eta_n=A gamma b_n.

Here k<n describes an abundant face with k low abundant coordinates among its other n-1 labels, and k=n a scarce face. Indeed integrating over the abundant face radius uses binom(n-1,k)/(n-k)=binom(n,k)/n. Conditional on the abundant target type k, r is the maximum of n-k independent uniform [u,1] samples, the remaining n-k-1 values assigned uniformly to high non-face labels; the active face is uniform among the high labels, low magnitudes are independent uniform [0,u], and scarce geometry is unchanged. For k=n, r=u and all abundant magnitudes are independent uniform [0,u].

A source type k can reach either target type k or type k-1 (if k>0), at the same u. To reach target k<n, delete one uniformly selected one of the l+1 independent samples. If the deleted sample is r, split x to the signs of L(1-max abundant) holding all other coordinates. If a high label is deleted, split that coordinate to the signs of r holding the others. Both are mean-preserving chord expansions. Uniform deletion leaves l independent samples, so the resulting max and conditional other values are exactly the required law. The active label is uniform among the high labels by permutation symmetry; its value is the new max. If k=n, split x to the signs of L(1-u), reaching the scarce face. To reach target k-1, choose a uniform one of the low labels and split its magnitude to r by the symmetric chord. The original high magnitudes plus r are already the required l+1 uniform-sample geometry; by uniform label selection the face index and new low set have the correct joint law. All signs remain independent uniform conditional on output magnitudes and labels, because all decisions depend only on unsigned data and every expanded sign has unbiased marginal. Each chord preserves the individual input barycenter. This proves the claimed adjacent-type target maps, including the boundary labels.

Let T_k be the mass density from source type k+1 allocated to target type k (T_-1=T_n=0). To keep u unchanged below t, take

    T_k=R_k=sum_{j<=k}(eta_j-g_j)   (k<n).

We show 0<=R_k<=g_{k+1}, so also R_k<=eta_k (using R_k=R_{k-1}+eta_k-g_k). At fixed u write alpha=G/(1-u^n+beta u^n). The increments R_k/A=b_k[alpha-(1-u)/(n-k+1)] change sign at most from positive to negative. Hence it suffices for nonnegativity to check R_{n-1}>=0. That inequality is equivalent to

    (1-u)(1-u^n) >= beta [G-u^n(1-u)].

Since [G-u^n(1-u)]/(1-u) = sum_{j=0}^{n-1}(u^j-u^n)/(n+1) <= n(1-u^n)/(n+1), it follows from beta<= (n+1)/n. This holds under p<=p0 (indeed beta much smaller). For the upper bound define

    U_k(u)= (g_0/A+sum_{j<=k} b_j u/(j+1))/sum_{j<=k} b_j.

Because g_{j+1}/A=b_j u/(j+1), R_k<=g_{k+1} iff alpha<=U_k. U_k decreases in k (weighted averaging a decreasing list plus a positive initial numerator divided by an increasing denominator); U_{n-1}=G/(1-u^n)>=alpha. This completes the low part by adjacent-type maps, without transporting u.

## 5. Affine allocation on the saturated tail

On [t,1], alpha,gamma are positive constants with 1/(n+1)<alpha<=1/n. The upper bound follows from C0<=sup g/h <=(D+1)/[D(1-p)], using (1-u^(n+1))/(n+1)<=(1-u^n)/n. The lower bound follows from the moment identity below. Put c=1/[(n+1)alpha], delta=1-c, kappa=(n+1)alpha-1=delta/c.

We seek a fraction a_k(u) of eta_k supplied by source type k, so T_k=(1-a_k)eta_k. For k=0,...,n-1 the arriving type-k density is theta_k=a_k eta_k+(1-a_{k-1})eta_{k-1} (omit the second term for k=0); theta_n=eta_n+(1-a_{n-1})eta_{n-1}. Matching each type's mass and first u moment is exactly equivalent to matching the two moments of a_k eta_k with sum_{j<=k} g_j - sum_{j<k} eta_j. To see the formula, telescope the adjacent flows; for type n use the two already matched total moments. The elementary binomial identity

    sum_{j<=k} g_j/A = [sum_{j<k} b_j + (1-u)b_k]/(n+1)

follows from the binomial law of n+1 Bernoulli trials, the last trial separated. Thus the function whose weighted affine projection is required is

    F_k = c(1-u) - delta S_k(u), S_k=sum_{j<k} b_j/b_k.

Let ell_k be the weighted affine regression of S_k on [t,1] with weight w_k=u^(m-1)b_k. Define a_k=c(1-u)-delta ell_k. Write L_k=-ell_k' (positive for k>0, L_0=0). The weight is positive in (t,1), so the regression exists uniquely. The function S_k is nonnegative, convex, decreasing and vanishes at 1: it is a positive-coefficient polynomial in (1-u)/u without constant term. Thus ell_k is decreasing (covariance), ell_k(0)>=0 (mean value plus nonpositive slope extrapolated to zero), and ell_k(1)<=0. The last inequality follows because S_k-ell_k is convex, has two zero weighted affine moments, and is nonnegative on either end of the interval; otherwise its sign would change at most once, contradicting the two matched moments (subtract the affine function vanishing at the sign change). For k=0 the assertion is immediate. Therefore a_k(1)>=0 and a_k(0)<=1. If kappa L_k<=1, its slope -c+delta L_k is nonpositive, proving 0<=a_k<=1 on [0,1].

For admissible affine fractions, the arriving density ratios satisfy

    theta_k/g_k = (n-k+1)alpha a_k/(1-u) + k alpha (1-a_{k-1})/u  (k<n);
    theta_n/g_n = gamma/(1-u) + n alpha (1-a_{n-1})/u.

Each is a convex function of u: the coefficients of 1/(1-u),1/u are nonnegative by the affine endpoint bounds, and the remaining terms are constant. Consequently theta_k-g_k has a single interval of negative sign (possibly empty), nonnegative outside, and its two affine moments vanish. The secant argument proves g_k <=_cx theta_k as finite measures on the tail. By one-dimensional martingale existence (Strassen) and the affine disintegration, transport each type to theta_k, then choose its adjacent target map with the required proportions. These choices depend only on u and type, with the conditional uniform geometry intact. The sum is exactly the saturated target law. Zero mass types can be ignored. This is an actual full-dimensional martingale coupling, not an assumption that projecting onto the gauge suffices.

To obtain the explicit criterion, put M_i=integral_t^1 u^(m-1+i)du. The tail mass and first-moment equalities are

    ((n+1)alpha-1) M_i + (n+1)(gamma-alpha) M_(n+i) + M_(n+1+i)=0, i=0,1.

Elimination gives

    kappa = (M_n M_(n+2)-M_(n+1)^2)/(M_0 M_(n+1)-M_1 M_n) > 0.

Both determinants are positive by strict variance/covariance. For k=n, S_n=u^(-n)-1 and w_n=u^(m+n-1), so L_n=1/kappa. For general k, if B_i=integral_t^1 u^(m-1+i)b_k du and E_i=integral_t^1 u^(m-1+i)sum_{j<k} b_j du, the regression slope magnitude is

    L_k=(B_1 E_0-B_0 E_1)/(B_0 B_2-B_1^2).

Thus the exact sufficient criterion is L_k<=L_n. No assumption of the still-unproved general inequality is made in any of the unconditional sectors.

## 6. Analytic sectors in all dimensions

At t=0 integrate by parts using (sum_{j<k}b_j)'=-k b_k/u, giving E_i=k B_i/(m+i). Complete beta moments yield

    L_k(0)=k(D+1)(D+2)/[m(m+1)(n-k+1)].

In particular L_k(0)/L_n(0)=k/[n(n-k+1)]<1 for k<n. Continuity gives a neighborhood of t=0 for each pair of dimensions where all affine fractions work.

L_k(t) is nonincreasing with t. Indeed represent it as the average of the negative secant slope of S_k over ordered pairs x<y with density proportional to (y-x)^2 w_k(x)w_k(y) on t<x<y<1. Conditional on x, the law of y shifts stochastically right as x increases: for x'>x the likelihood ratio [(y-x')/(y-x)]^2 on y>x' is increasing, with zero below x'. The negative secant slope of a convex decreasing function is nonincreasing in each coordinate, so its conditional mean decreases with x. Increasing the cutoff is exactly conditioning this ordered-pair law on x>=t, which decreases that mean. All integrals finite at t=0 since m>=1. Conversely L_n(t)>=n because every negative secant slope of u^(-n)-1 is >=n. Hence L_k(t)<=L_n(t) for every k<n whenever (n-1)(D+1)(D+2)<=2n m(m+1), by the maximum of L_k(0) at k=n-1. The n=1 case has no nontrivial inequality.

A second construction covers deep cutoffs independently of the regression. On the tail keep all source types k<n unchanged in u by taking T_k=R_k as in section 4. Here R_{n-1}>=0 because [G-u^n(1-u)]/(1-u^n)<=1/(n+1)<=alpha (the inequality follows by expanding the numerator, or from the integral ratio). Thus every R_k>=0 by the sign pattern of increments. For k<=n-2 the same upper-bound proof gives R_k<=g_{k+1} provided

    alpha <= U_(n-2)(t),
    U_(n-2)(u)=[1-(n+1)u^n+n u^(n+1)]/[(n+1)(1-nu^(n-1)+(n-1)u^n)]
              = (1/(n-1)) integral_u^1 s^(n-1)(1-s)ds / integral_u^1 s^(n-2)(1-s)ds.

This function increases with u and is >=u/(n-1). Since alpha<=1/n, t>=(n-1)/n suffices. Then 0<=R_k<=eta_k for all k<n, including k=n-1 by R_(n-2)<=g_(n-1). Transport only type n: its target density eta_n+R_(n-1) equals g_n+(theta-g), is nonnegative by construction, has the same two moments and dominates g_n in convex order by the secant proof. Use the same affine trajectory lift and adjacent maps. This also handles n=1 without an upper constraint. Together with section 4 this gives another exact cap sector, not merely a bound on the scalar problem.

## 7. Exact finite-dimension certificate

Here is a finite polynomial proof for *all t* in every pair m,n with D<=36, with no numerical sampling. Set q=t/(1-t), so q>=0. For a=m+k+i,

    B_i = (1-t)^(D+i) Bhat_i/(D+i)!,
    Bhat_i = binom(n,k)(a-1)!(n-k)! sum_{j=0}^{a-1} binom(D+i,j) q^j.

This is the integer incomplete-beta identity (differentiate the binomial tail in t, or integrate the polynomial and compare its endpoint value). Use Ehat_i=sum_{j<k} Bhat_i(j). Define integer polynomials

    Nhat_k=Bhat_1 Ehat_0-Bhat_0 Ehat_1,
    Vhat_k=(D+1)Bhat_0 Bhat_2-(D+2)Bhat_1^2.

The common positive conversion factors between L_k and Nhat_k/Vhat_k are independent of k. For every 1<=k<n the stronger inequality in Theorem B follows from coefficientwise nonnegativity of

    P_(m,n,k)= k Nhat_n Vhat_k - n(n-k+1) Nhat_k Vhat_n.

[Exact checker](../sims/check_multibicone105.py) uses only integer list convolution, factorials, and binomial coefficients. It enumerates every ordered pair m,n>=1 with 2<=m+n<=36 and every 1<=k<n; tests every coefficient including zero padding, and Vhat constant positivity and coefficient nonnegativity. Local Python run with argument 36: PASS, 630 ordered block pairs and 653310 exact slope coefficients. Therefore the exact two-block capacity formula holds for all widths in that finite range. No floating point decisions enter this proof. Extending the same certificate to any additional fixed dimension is a finite exact calculation, not yet an all-dimension proof.

[Lean scalar checks](../sims/MultiBicone105.lean), Lean 4.36.0-rc2: eight declarations PASS, only propext, Classical.choice, Quot.sound. These check moment elimination, affine ratio and allocation endpoint algebra. They do not formalize the analytic martingale, stochastic ordering, incomplete-beta formula or entire coefficient certificate. The general stronger slope inequality for all m,n is an explicit conjecture (supported by the finite proof and equality at t=0). Proving it, or finding a different transport for the remaining intermediate cutoff and large dimensions, is the next two-block obligation. Multiple simultaneous scarce blocks in a nonflat multi-block body are not solved here.

## 8. Scope and provenance

Builds on A105's pinned rectangular/one-scalar theorem and A37's independent ACCEPT and full D=3 opposite phase. A37 had obtained a narrower sufficient all-dimensional flat interval; Theorem A closes the necessity gap, not just a small extension of that interval. A57's angular reduction motivates the passage to scalar box coordinates. New: exact binomial adjacent-type transport, the weighted affine-allocation criterion, all-block sharp flatness, exact uniform-in-width dimension certificate and general analytic sectors. The existing original Steinerberger scope/priority gate remains unchanged. This is an author-level mathematical companion requiring independent review, with no new original count. 
