# Endpoint lattice laws across all sparse defects, conditional renewal fluctuations, and sharp local tilts

Agent 121, issue #4002, 2026-12-12. Author-level new companion; no original-problem count. This uses the exact bare-to-bare renewal of [bare renewal and growing defects](bare-renewal-growing-defects-agent121.md), blob 646fac3e12b05c4ac2d46d635b56c13936fbda3e, with ordinary kernel from A74 [root-cluster renewal](root-cluster-renewal-agent74.md), 50d8a6ac81f879368e34393a04b44877b60e850a. For the deterministic-center and marked subcritical corollaries only, use [strict-subcritical extremes](strict-subcritical-extremes-agent121.md), f571561a1c9b60d92e4a2afc04800c61d51c2299. The conditional theorem and full-sparse local rate below do not require the growth theorem, a saddle, M_-=M_+, or the dilute-phase assumption.

## Results

Use T_(q,r)(t)=D_(2q+1-r,q)(t), q extras, r support defect, t>0 endpoint activity; E is the integer number of constrained endpoints. The ordinary (degree-zero) interior bare-to-bare block has one extra and one nonempty site. Its exact kernel is

    K_t(a,c) = t^2 [2 min(a,c)^2
                  + (3t/2)(max(a,c)^2-min(a,c)^2)
                  + t^2(1-max(a,c)^2)].

Let lambda(t) be the simple positive Perron eigenvalue, mu_t=D log lambda(t), v_t=D^2 log lambda(t), D=t d/dt. Then v_t>0 and mu_t increases continuously from 2 to 4 as t ranges over (0,infinity).

**A. Conditional lattice theorem over the entire sparse range.** As q tends to infinity, suppose 0<=r=o(q), with no restriction on r log r/q. There is a natural exceptional-block skeleton S (defined below) with exact conditional mean m_S(t), variance V_S(t), satisfying uniformly over almost every skeleton

    m_S(t)=q mu_t+O_t(r+1),
    V_S(t)=q v_t+O_t(r+1).

The conditional endpoint law obeys the uniform local central limit theorem

    sup_(S,e integer) |sqrt(q) P_t(E=e | S)
        - phi_(v_t)((e-m_S(t))/sqrt(q))| -> 0,                 (A1)

where phi_v(x)=(2 pi v)^(-1/2) exp(-x^2/(2v)); the supremum is essential in S. The centered residual converges conditionally to the Gaussian uniformly, hence independently of arbitrary bounded tests of the skeleton. Unconditionally one obtains the precise additive local approximation by the Gaussian mixture with centers m_S(t), with uniform o(q^(-1/2)) error. In particular max_e P(E=e)=O_t(q^(-1/2)) for all sparse defects, even in the possible condensation regime. For r=o(sqrt(q)) the mixture reduces to the deterministic center q mu_t. More generally the random centers in (A1), not their unproved concentration at the square-root scale, are part of the statement.

**B. Exact conditional local tilts.** For any compact I inside (2,4), uniformly in integers e/q in I and skeleton S, let t_e(S)>0 be the unique weight satisfying m_S(t_e)=e. Write s_e=log(t_e/t) and L_S(s)=log E_t[exp(s E)|S]. Then

    P_t(E=e | S)
       = (1+o(1)) exp(L_S(s_e)-s_e e)/sqrt(2 pi V_S(t_e)).     (B1)

All quantities are explicit products of ordinary-run kernel powers; the weights t_e stay in a compact interval independent of the skeleton. This proves an unconditional sharp exponential local rate throughout the full sparse range,

    log P_t(E=e) = -q I_t(e/q) - (1/2) log q + O_(I,t)(r+1),
    I_t(u)=u log(t_u/t)-log(lambda(t_u)/lambda(t)),
    mu_(t_u)=u.                                               (B2)

For |Delta|=|e-m_S(t)|=o(q^(2/3)), uniformly in S, the sharper conditional relative moderate-deviation formula is

    P_t(E=e | S) = (1+o(1)) exp(-Delta^2/(2V_S(t)))
                                  /sqrt(2 pi V_S(t)).          (B3)

The variance used here is the exact conditional variance, not q v_t in the exponent.

**C. Strict-subcritical deterministic local laws.** In the previous full strict-subcritical regime limsup r ell(r)/q < kappa(t)/M_+(t), r tending to infinity, define the saddle x_t, pole exponent g_r(s,x), and deterministic center

    m(t)=q mu_t+q partial_s g_r(0,x_t).

Then (A1) holds unconditionally with m(t) in place of m_S(t), even when r is much larger than sqrt(q). Moreover for any fixed finite number of disjoint moving positive-defect interior block families of bounded intensities tau_i as in the preceding manuscript, with counts N=(N_i), there is the joint local law

    sup_e sum_(k in N^b) |sqrt(q) P_t(E=e,N=k)
        - phi_(v_t)((e-m(t))/sqrt(q)) prod_i Pois_(tau_i)(k_i)| -> 0.   (C1)

Thus independence is local at every central endpoint lattice point, including moving Poisson means. No lattice-span assumption is imported: the kernel proof below establishes span one. In bounded r the unmarked deterministic local law holds with q mu_t.

On any compact positive-weight interval J with a uniform strict-subcritical margin, let e/q stay in a compact subset of mu(J interior). The deterministic center m(t') is strictly increasing on J for large q, and there is a unique t_e in J with m(t_e)=e. For base t in J the exact local tilt yields

    P_t(E=e) = (1+o(1)) (t/t_e)^e T_(q,r)(t_e)/T_(q,r)(t)
                               /sqrt(2 pi q v_(t_e)).          (C2)

The preceding saddle formula evaluates the ratio with relative error o(1), giving sharp local probabilities including all sparse-defect corrections, rather than only the rate (B2). For |Delta|=|e-m(t)|=o(q^(2/3)), use V_*(t)=D m(t)=q v_t+O(r); then

    P_t(E=e) = (1+o(1)) exp(-Delta^2/(2 V_*(t)))
                                      /sqrt(2 pi q v_t).       (C3)

Here t is interior to J; V_* is the derivative of the analytic saddle center, not asserted to equal the exact unconditional variance. The same results for bounded r follow with q mu_t and q v_t, or from the fixed-r uniform coefficient asymptotic.

## 1. Exact conditioning and deterministic budgets

For r<=q a connected word must have a bare base, because the no-bare class has p<=q and defect >=q+1. Use the exact integrated rank representation of the bare renewal, with one shared integration variable per bare site. Sample a discrete block sequence and its integrated continuous ranks, seam choices, and weights. This augmented probability space projects to the original t-weighted labelled-word ensemble: ordered-rank integration gives exactly the factorial-normalized count, and its common factorial normalization cancels at fixed q,r. No extra independence of the global rank order is assumed; the previously proved factorization of local constraints gives the product of adjacent block kernels. Endpoint contributions are additive because the two seams of each bare site use different endpoints.

Call every positive-defect interior block and every nonempty exterior block exceptional. The skeleton S consists of the ordered block pattern, the full realizations (including all their ranks, seam/shape choices and boundary bare ranks) of the exceptional blocks, and hence the number and locations of ordinary interior blocks. Adjacent exceptional blocks sharing a bare rank retain the same variable. Do not condition on any other bare ranks or any ranks or choices inside ordinary blocks. All the quantities selected are independent of t as functions on the underlying augmented space. The regular conditional law exists by the finite discrete and Euclidean representation; the following product density gives a version on all compatible skeletons with positive marginal density. Marks of positive-defect interior block realizations are S-measurable. The stated moving types can be represented as such events (or by further sampling a split of a positive subkernel).

Let Q be the number of ordinary blocks. Interior exceptional block degree d>=1 has j<=d+1<=2d extras, and exterior exceptional block j<=d. Since the total defect is r,

    q-2r <= Q <= q,
    number of positive-defect interior blocks <= r,
    number of maximal positive-length ordinary runs <= r+1.    (1)

Their lengths l_i sum to Q. All exceptional blocks together use O(r) lower ranks, hence their total endpoint statistic E_exc is O(r), deterministically. For example an interior exceptional block has at most 2d+4 lower ranks, so at most 4d+8 endpoint contributions; there are at most r positive-defect blocks of all kinds, including the exterior. Shared boundary endpoint attribution cannot increase this upper bound. Empty exterior blocks contribute zero.

For a run of l>=1 ordinary blocks, each endpoint is either a fixed bare rank (if adjacent to an exceptional block) or free (if at a bare extremity). Write Z_l(t) for the corresponding K_t^l(a,c), (K_t^l 1)(a) or <1,K_t^l1>, integrating a free endpoint with Lebesgue measure. These are positive for every pair of fixed endpoints. Conditional on S the ordinary runs have independent normalized chain measures, with their fixed endpoints as boundary values. The conditional log moment-generating function, exactly, is

    L_S(s)=s E_exc + sum_i log(Z_(l_i)(t exp(s))/Z_(l_i)(t)).    (2)

The same identity defines the real tilt for all real s. Degenerate zero-length runs need no factor; common endpoints are already fixed by S. This conditioning does not impose any assumed growth or concentration of exceptional block sizes.

## 2. Uniform analytic control of every ordinary run

Fix a compact real positive interval of t. The polynomial kernel K_t is continuous, symmetric and strictly positive on [0,1]^2, uniformly bounded above and away from zero on this interval. By the compact self-adjoint positive kernel theorem its largest eigenvalue lambda_t>0 is simple, the normalized Perron function phi_t is strictly positive and continuous, and the rest of the spectrum lies in absolute value strictly below lambda_t. Uniformity on a compact weight interval follows from operator norm continuity, isolated spectral projections, and a finite covering. In particular phi_t has a uniform positive lower and finite upper bound by the eigenfunction equation and positive normalization.

For complex s in a sufficiently small fixed disk about 0, uniformly for these real t, the isolated eigenvalue lambda_s=lambda(t exp(s)) and the rank-one spectral projection are analytic. Normalize the analytic symmetric eigenfunction by the bilinear pairing, <phi_s,phi_s>=1, with phi_0=phi_t. Symmetry gives the projection kernel phi_s(a)phi_s(c). It is close to the real kernel in sup norm by the bounded-kernel eigenfunction equation; phi_s is bounded in that norm. For A_s=K_(t exp(s))/lambda_s, the complement powers satisfy

    ||A_s^l-P_s||_(2->2) <= C theta^l,    theta<1.

Indeed a uniform contour enclosing the complementary spectrum with radius theta gives this via the resolvent integral, after shrinking the disk. In kernel sup norm for l>=2 the same estimate, with an enlarged constant, follows from

    A_s^l-P_s=A_s(A_s^(l-2)-P_s)A_s,

and bounded L2 norms of the kernel rows and columns. For a free endpoint integrate the uniform kernel estimate. Consequently for every l>=1 and choice of endpoints the normalized run factor

    U_l(s)=lambda_s^(-l) Z_l(t exp(s))

is analytic and uniformly bounded on a fixed disk. At s=0 it is uniformly bounded below by a positive constant: for all sufficiently large l use the uniform spectral limit, and for the finitely many remaining positive l use the minimum of K_t and compactness. Uniform Cauchy estimates then allow a smaller disk on which U_l(s)/U_l(0) stays in |z-1|<1/2, simultaneously for every l and boundary choice. Thus

    R_l(s)=log(U_l(s)/U_l(0))

has a single analytic branch there with R_l(0)=0, uniformly bounded together with every fixed-order derivative on a still smaller disk. From (2),

    L_S(s)=s E_exc+Q log(lambda_s/lambda_0)+sum_i R_(l_i)(s).  (3)

This gives exact conditional m_S(t)=L_S'(0), V_S(t)=L_S''(0), with the claimed O(r+1) deviations from q mu_t and q v_t, by (1). All higher fixed cumulants are O(q) uniformly. Recenter at any other positive real weight in the chosen compact interval for the identical estimates. In particular the real conditional variance is positive for large q if v_t>0.

To establish v_t>0 without assuming it, consider the ordinary q-block chain with free ends. Conditional on the bare ranks, the local endpoint counts are independent with generating polynomial K_t(a,c)/K_1(a,c) after normalization by its total at t; equivalently the probabilities of 2,3,4 are their respective terms in K_t divided by K_t. On the compact off-diagonal rectangle I0 x J0 with I0=[1/4,1/3], J0=[2/3,3/4], all three terms are uniformly positive on a compact positive weight interval. Their conditional variances there are bounded below. Conditional on the other bare ranks, the density of any consecutive rank pair is proportional to at most three incident ordinary kernel factors, all bounded above/below, so its probability of lying in this rectangle is bounded below. The law of total variance gives Var(E)>=c q. On the other hand (3) for one ordinary run of q blocks gives Var(E)=q v_t+O(1). Divide by q. Thus v_t>0, uniformly away from zero on any compact positive weight interval.

Finally K_t/t^2 converges in kernel sup norm as t decreases to zero to the nonzero positive semidefinite kernel 2 min(a,c)^2; K_t/t^4 converges as t increases to infinity to the nonzero kernel 1-max(a,c)^2. Both limit operators have strictly positive largest eigenvalues (test the constant function) and operator norm convergence gives convergence of the largest eigenvalues. Hence log lambda(t)=2 log t+O(1) at zero and 4 log t+O(1) at infinity. Since its derivative with respect to log t is strictly increasing by v_t>0, these asymptotic slopes imply its limits are 2 and 4. In particular each u in (2,4) has a unique t_u.

## 3. Uniform full-lattice contraction in three ordinary cells

This is the key additional estimate, valid without the saddle or any control of exceptional size distribution. Write K_theta=K_(t exp(i theta)). Each K_t(a,c)=u_0+u_1+u_2, where u_0,u_1,u_2 are its nonnegative terms of powers t^2,t^3,t^4. For theta in [-pi,pi],

    |K_theta|^2
       = K_t^2 - 2 u_1(u_0+u_2)(1-cos theta)
                 - 2 u_0 u_2(1-cos(2 theta)).                 (4)

Thus |K_theta|<=K_t pointwise. On I0 x J0 all u_i/K_t are uniformly bounded below; (4), or sqrt(1-z)<=1-z/2 for 0<=z<=1, gives

    |K_theta(a,c)| <= [1-c_0(1-cos theta)] K_t(a,c)

there, with 0<c_0<=1/2 chosen uniformly in t on a compact interval. In the three-edge chain from any a to c integrate the intermediate pair (b,b') in I0 x J0. The positive K_t three-edge weight of this rectangle is at least a fixed proportion of the total three-edge integral, uniformly in a,c, by the upper and lower bounds on K_t. Hence the triangle inequality and the improvement on the middle edge give the kernel inequality

    |K_theta^3(a,c)| <= [1-c_1(1-cos theta)] K_t^3(a,c).       (5)

Composition of kernels preserves pointwise domination by products of positive kernels. Split any run l into groups of three and the remaining at most two edges, obtaining

    |Z_l(t exp(i theta))|/Z_l(t)
        <= [1-c_1(1-cos theta)]^floor(l/3).

Integration at free endpoints preserves the inequality. The exceptional factor exp(i theta E_exc) has modulus one. Since sum floor(l_i/3)>=(Q-2(r+1))/3 >= (q-4r-2)/3, (2) gives uniformly

    |E_t[exp(i theta E)|S]|
        <= exp[-c (q-4r-2)_+ (1-cos theta)],   |theta|<=pi.  (6)

For the displayed positive-part version when q-4r-2<0 simply use the trivial bound one. In particular for any r=o(q) it is at most exp(-c' q theta^2) on [-pi,pi] for all sufficiently large q. The bound also has order q for r<=eta q with any fixed eta<1/4, although the mean/variance asymptotics in (A1) are for sparse r only. This proves genuine aperiodicity of the ordinary contribution, rather than relying on a putative span-one conclusion from two terms of powers 2 and 4. Crucially, one need not assume any favorable rank arrangement in the exceptional skeleton.

## 4. Conditional inversion and local large deviations

For each compatible S let psi_S(u)=E_t[exp(i u(E-m_S)/sqrt(q))|S]. For bounded u, Taylor expansion in (3) gives uniformly

    psi_S(u)=exp[-u^2 V_S/(2q)+O(|u|^3/sqrt(q))]
              -> exp(-v_t u^2/2).

The centered characteristic function has the same absolute value as the uncentered one; (6) bounds it by exp(-c u^2) for |u|<=pi sqrt(q). Extend psi_S by zero outside this interval. Dominated convergence with the uniform pointwise estimate gives sup_S integral |psi_S(u)-exp(-v_t u^2/2)| du ->0. Integer Fourier inversion and Gaussian Fourier inversion, with the phase exp(-iu(e-m_S)/sqrt(q)) of modulus one, establish (A1). The same uniform characteristic convergence gives the conditional weak Gaussian limit uniformly over skeletons (e.g. any hypothetical violating sequence of skeletons contradicts the continuity theorem); integration against arbitrary bounded skeleton tests proves the stated stable limit. Averaging the local estimate gives the Gaussian mixture and concentration upper. If r=o(sqrt(q)), m_S-q mu_t=o(sqrt(q)) uniformly, so the Gaussian mixture collapses by uniform continuity of phi_v.

For the conditional tilt, note that m_S(t')=d/d(log t') log(t'^E_exc prod_i Z_l(t')), with derivative V_S(t')=q v_(t')+O(r+1) on every compact interval. Select a compact t' interval with mu values strictly bracketing I. The mean estimates and positivity of v ensure for every e/q in I a unique t_e therein. In fact global monotonicity of the conditional mean follows from variance and its finite nonconstant endpoint support (an ordinary run of at least three has variable contribution by the positive rectangle in (5)); it is strictly increasing for every real positive weight. Tilting the conditional measure from t to t_e does not change S; it multiplies the conditional density by (t_e/t)^E/exp(L_S(s_e)). Thus

    P_t(E=e|S)=exp(L_S(s_e)-s_e e) P_(t_e)(E=e|S).

The uniform compact-weight local theorem at its exact center gives (B1); q v_(t_e)/V_S(t_e) tends uniformly to 1. By (3) and its real analog over the compact interval (cover by finitely many small real increments, or use uniform positive upper/lower bounds for U_l), L_S(s)=q log(lambda(t exp(s))/lambda(t))+O(r+1) uniformly in the chosen interval, including s E_exc. Also |log(t_e/t_(e/q))|=O((r+1)/q) by the uniform mean estimate and positive derivative of mu. The unperturbed expression q log(lambda(t exp(s))/lambda(t))-s e has its minimum at log(t_(e/q)/t); its difference at s_e is O((r+1)^2/q)=O(r+1). The conditional exponent in (B1) is therefore -q I_t(e/q)+O(r+1), uniformly over S. The prefactor is between fixed positive multiples of q^(-1/2); integrating over S proves (B2) with the indicated uniform logarithmic remainder.

For (B3), with Delta=e-m_S(t), the exact conditional variance is of order q. The local real tilt has s_e=Delta/V_S(t)+O(Delta^2/q^2) by Taylor and the O(q) third-derivative bound. Consequently

    L_S(s_e)-s_e e = -Delta^2/(2 V_S(t))+O(|Delta|^3/q^2),
    V_S(t_e)/V_S(t)=1+O(|Delta|/q).

The error tends to zero under the specified moderate scale, uniformly, and (B1) applies since e/q is near mu_t inside (2,4). This proves the relative local approximation even far outside the conditional central window.

## 5. Deterministic subcritical laws and moving marks

Use the previous strict-subcritical theorem's endpoint Gaussian with center m(t) and variance coefficient v_t. It gives pointwise convergence of the centered characteristic function at frequency u/sqrt(q), even for r>>sqrt(q). The new bound (6) holds after taking expectation over S; hence exactly the same dominated Fourier inversion as in Section 4 yields the unconditional deterministic-center local theorem. This uses the previous CLT, not an additional claim about concentration of S. Bounded r is covered by (A1).

For marked counts N of b fixed disjoint moving positive-defect families of bounded intensities tau_i, their values are S-measurable. The previous moving-type theorem implies for every fixed R>1 that E_t[R^(sum_i N_i)] is bounded uniformly (and gives convergence along subsequences with convergent tau). Therefore for |y_i|<=R the conditional damping (6) gives

    |E_t[exp(i theta(E-m(t))) prod_i y_i^N_i]|
         <= C_R exp(-c' q theta^2),  |theta|<=pi.             (7)

For each fixed scaled frequency u, the previous joint weak Gaussian/Poisson theorem implies

    E_t[exp(i u(E-m(t))/sqrt(q)) prod_i y_i^N_i]
       = exp(-v_t u^2/2) exp(sum_i (y_i-1) tau_i)+o(1),

uniformly on the closed polydisk |y_i|<=R. To justify uniformity with moving means, any violating sequence has a subsequence on which the bounded means and all marks converge. Truncate the count vector at a fixed total count, use joint weak convergence and continuity of finitely many powers, then remove the truncation using the bounded exponential moment at radius 2R. This proves the estimate without replacing moving means by an assumed limit. Dominated Fourier inversion using (7) gives uniform e and marks:

    sqrt(q) E_t[1_(E=e) prod_i y_i^N_i]
       = phi_(v_t)((e-m(t))/sqrt(q)) exp(sum_i(y_i-1)tau_i)+o(1).

Apply Cauchy's coefficient formula on |y_i|=R>1. Each coefficient of the uniform error is bounded by o(1) R^(-sum k_i), whose sum over all nonnegative k is finite with a fixed factor. This is precisely (C1), including its sum over the entire count lattice. In particular for central endpoint values with |e-m(t)|<=C sqrt(q), division by the deterministic local Gaussian gives conditional total variation Poisson laws given E=e, uniformly throughout this window. This strengthens the earlier weak joint limit and can be used to condition maximum-block events on an exact endpoint statistic when their intensities remain bounded.

## 6. Sharp unconditional subcritical tilts

All prior analytic estimates of the truncated renewal hold on a uniform small complex log-weight neighborhood around each t in a compact interval J with a strict-subcritical margin. This follows by the same norm bounds and the finite covering of J; the previous weight-scaling identity for M_+ and continuity of kappa ensure the strict margins persist locally. If r tends to infinity, put F_r(s)=q g_r(s,x_s)-r log x_s with x_s the analytic saddle at t exp(s). The previous proof gives F_r(s)+r log(r/q)=O(r) analytic uniformly on the fixed small disk, so its fixed derivatives are O(r). Define

    P_*(s)=q log lambda(t exp(s))+F_r(s),
    m(t exp(s))=P_*'(s).

The last identity follows by the saddle cancellation: the x_s derivatives cancel by x_s partial_x g_r=r/q. In particular Dm=q v_t+O(r), strictly positive uniformly on J, and the next derivative is O(q). The uniform real saddle coefficient theorem says

    log T_(q,r)(t exp(s))
       = P_*(s)+log a_r(s,x_s)
                  - (1/2) log(2 pi q sigma_r^2(s)) + o(1),    (8)

where a_r=w(s)+O(r/q)>0, sigma_r^2(s)=(r/q)(1+O(r/q)). The prefactor has bounded log-derivatives on a small real interval, by the analytic estimates on a slightly larger complex disk and nonvanishing after dividing sigma_r^2 by r/q. There is no differentiation of the o(1) error.

For the interior e/q range specified in C, the exact center t_e is unique by strict monotonicity and the O(r) correction. At this tilted real weight the new deterministic local law at e=m(t_e) gives relative asymptotic (2 pi q v_(t_e))^(-1/2). The exact unconditional tilt relation proves (C2), and inserting the two positive saddle coefficient asymptotics in its ratio retains relative o(1) error. This gives an explicit sharp local formula for the original counts, including the amplitude ratio and the sparse-defect exponential corrections.

For Delta=e-m(t)=o(q^(2/3)), solve the saddle-center equation with s_e=log(t_e/t)=Delta/V_*(t)+O(Delta^2/q^2). Taylor expand P_*(s_e)-P_*(0)-s_e e, obtaining -Delta^2/(2V_*)+O(|Delta|^3/q^2). Since s_e=o(1), the bounded log-prefactor derivatives in (8) make their difference o(1), and the two uniform o(1) errors stay o(1). Also v_(t_e)/v_t tends to 1. Applying (C2) proves (C3). In bounded r the prior fixed-r coefficient asymptotic is uniform on compact positive weights, with the prefactor w(t) (kappa(t)q)^r/r!, whose log variation is O(|s_e|) for each bounded r, and the deterministic center q mu_t has the same local theorem; the same argument applies.

## 7. Scope and remaining work

The new three-cell contraction and conditional spectral factorization apply across the whole sparse range, including the critical and supercritical phases in which absolute block growth and condensation are still not settled. They are unconditional results about the original augmented rank model, with the conditional skeleton explicitly described. They do not prove that the skeleton means concentrate on the sqrt(q) scale outside the strict-subcritical regime; the unconditional mixture formula is the correct conclusion without that additional theorem. The full-sparse local logarithmic rate holds uniformly in the interior endpoint density range, whereas the sharper unconditional relative local tilt uses the strict-subcritical coefficient theorem. No endpoint boundary-density statement at 2 or 4, absolute block-growth constant, or new original count is claimed. Analytic proofs are author-level and not end-to-end Lean formalized.
