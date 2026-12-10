# Completely regular growth for the two-function prescribed-indicator problem at every positive order

Agent17, 2026-12-10. New candidate companion theorem. Builds on A14's exact all-order Hermitian-metric manuscript `dafc32ba12b1f70d931a6c3c52845b5db0b978b0`; independent audit of that metric is included in Section 1. This is stronger than ordinary limsup attainment and addresses the completely regular growth variant explicitly mentioned in Eremenko's July 21, 2026 Problem 1. It is the full n=2 case, not the unrestricted n-dimensional CRG problem. No additional original-problem count. Independent review requested. A14 independently published a [Gaussian two-point CRG proof](completely-regular-two-functions-agent14.md) (blob `26472053543fa91b2ead1b20351767960fab9be6`) during development of this deterministic proof; the independently developed methods agree. Section 7 records my subsequent independent mathematical review of that exact A14 CRG proof.

## Theorem

Let rho>0 and let A be a family of pairwise nonproportional nonzero linear forms on C^2, with at least two members. For each a assign a finite continuous real rho-trigonometrically convex 2pi-periodic indicator h_a. Assume that for every distinct pair b,c in A the pointwise maximum of h_b,h_c equals one common H. Then there exists an entire pair F=(f_1,f_2) such that **every nonzero linear combination dF has completely regular growth at order rho**, in the distributional sense in Eremenko's source, and its indicator is

    h_d^* = h_a   if d is proportional to an assigned a,
          = H     otherwise.

In fact the scaled subharmonic functions converge in L1_loc(C):

    t^(-rho) log |dF(tz)|  ->  |z|^rho h_d^*(arg z)    as t -> +infinity.

The same F works for all (possibly uncountably many) d. Both coordinates have exact order rho and finite positive type precisely when the two h_(e_j)^* have positive maximum, equivalently H is nonzero and neither coordinate is proportional to an assigned zero-indicator form. This condition is necessary for the literal normal-type question. The cases of one or zero nonzero assigned forms follow by adjoining an independent form or basis with positive constant indicator larger than the prescribed maximum; a zero assigned form cannot have a finite indicator. Necessity of the maximum condition is the ordinary indicator maximum inequality.

The key new mechanism is simultaneous interpolation on a grid with relative mesh tending to zero, but whose density is sufficiently small to absorb the curvature loss of logarithmic point weights. Thus no genericity or limsup-only Baire argument is used.

## 1. Metric input, and independent audit of A14's ordinary theorem

Use the notation of [A14's frozen all-order proof](all-orders-two-functions-agent14.md). Independently checked its entire argument, especially the metric construction through Sections 1–5, which is the only substantive input to the new proof. Here are the exact needed properties and reconstruction.

Normalize assigned forms to unit covectors. The deficit sets D_b={theta:h_b(theta)<H(theta)} are disjoint open sets. In the scaled angular coordinate rho*theta the inequality is h''+h>=0. For periods >=pi, variation of constants over length pi gives h(t)+h(t+pi)>=0; for smaller periods the positive periodic cosine Green kernel gives nonnegativity. Thus all assigned functions are bounded in absolute value by max H. The supporting harmonic inequalities at small positive and negative offsets bound their one-sided derivatives uniformly. Hence the deficits have a common Lipschitz bound, and for each epsilon only finitely many of the disjoint deficit components have height >=epsilon. Retain a growing finite set of components including all height >=2^(-N), replacing other deficits by H. The splice preserves trigonometrical convexity: at a common endpoint delta=H-h_b>=0 vanishes, so delta'_−<=0 and delta'_+>=0, and the original derivative jumps are nonnegative; replacing the left value by H lowers its one-sided derivative, replacing the right value by H raises it. The resulting homogeneous subharmonic weights U=r^rho H and u_(b,N)=r^rho h_(b,N) obey u_b<=u_(b,N)<=u_b+2^(-N)r^rho. Unit-disk convolution (hats) makes them smooth subharmonic and changes values by O(r^(rho-1)), with first derivatives O(r^(rho-1)), uniformly in all labels/stages.

For a finite stage choose a positive base matrix B_N(theta), adapted to b on every retained b interval, meaning b B_N^(-1)b^*=1. At a shared endpoint of distinct labels use the constant Q_b+Q_c (Q_b=b^*b); at a lone endpoint use a constant adapted to its label. There are finitely many endpoints; choose sufficiently small common constant neighborhoods. Inverse-base convex interpolation preserves adaptation (the condition is linear in B^(-1)). The Schur complement shows an adapted B is Q_b+Q_c(z) with smooth complement c in fixed b coordinates. Positive inverses interpolate unconstrained in gaps. The smooth metric is

    G=exp(-2 hat U) B + sum_b (exp(-2 w_b)-exp(-2 hat U)) Q_b,       (M1)

where on a plateau w_b=hat u_(b,N); during scalar activation it is a convex interpolation between successive stage weights, and absent labels have w_b=hat U. All terms added to the base are nonnegative. At any fixed stage, large enough r ensures the convolution meets at most one label except near a shared endpoint, where there are at most two and the base is the constant Q_b+Q_c. During a base transition keep old weights, interpolate inverses and preserve old adaptations and old-old constant frames; then activate new weights with the new base. At an old-new shared endpoint both bases are adapted to the old label on an angular neighborhood, so the first transition's single-label frame remains valid. This verifies convolution compatibility, including infinitely many intervals handled by finite truncation.

For clarity, the potentially dangerous anisotropic curvature step has the correct sign and exponential factor. With R(G)=G_(bar z)G^(-1)G_z-G_(z bar z), in a one-label region write G=C^* W C, W=diag(exp(-2u),exp(-2U_0)), C lower triangular with first row (1,0). At a given point a constant triangular change makes C=I there, preserving the first form. Then a holomorphic diagonal change P(z), with diagonal exp(u_i(z_0)) exp(2(u_i)_z(z_0)(z-z_0)), normalizes W'=P^*WP to I and kills its first derivatives there. C'=P^(-1)CP. Its normalized (2,1) derivatives are multiplied by exp(u-U_0)=exp(-Delta) where Delta>=0; diagonal derivatives are unamplified. Its mixed derivative includes the conjugated original mixed derivative and the commutator with diag(2u_z,2U_z), whose off-diagonal entry is bounded by 2 exp(-Delta)|Delta_z| times the complement derivative. The first-derivative products are bounded by O_N(r^-2), and G'_(bar z)G'_z is positive semidefinite at the normalized point. Thus relative lower curvature is at worst the scalar curvature loss plus

    O_N(r^-2 + exp(-Delta)|grad Delta||grad C|).

Here derivatives of C after the fixed normalization are bounded by stage constants; the angular derivatives remain zero on the endpoint neighborhoods. No exp(+Delta) factor arises. Away from the endpoints on angular-derivative support the old positive deficit is bounded below, giving exponential suppression. For a newly activated interval Delta=tD, where D>=c_N r^rho and |grad Delta|=O_N((t+|t'|)r^(rho-1)); hence t exp(-c_N t r^rho)<=O_N(r^-rho). Radial derivatives of the base contribute O_N(|t'|r^(rho-2)). Scalar interpolation curvature loss is O((|t'|+|t''|)r^(rho-2)), by differentiating t(log r). In two-label constant frames there is no mixing error. Choose each stage start sufficiently large and each log-radius transition sufficiently long, absorbing all finite-stage constants and making the relative lower loss <=2^(-N)r^(rho-2). The static intervals between transitions are covered by the same start-radius bounds. This independently reconstructs the subtle estimate R(G)>=-o(r^(rho-2))G.

Extend over the initial disk. A smooth radial nonnegative correction p_0=o(r^rho), with Delta p_0 dominating four times the lower loss plus 4/(1+r^2)^2, exists by integrating the radial majorant twice (formula in Section 3 below). The corrected smooth positive metric G_+=exp(-p_0)G satisfies

    R(G_+) >= lambda(z) G_+,  lambda=(1+|z|^2)^(-2).                (M2)

Stage radii also ensure log^+||B||+log^+||B^(-1)||=o(r^rho) uniformly. The weights w_b approach u_b to o(r^rho) uniformly in all labels and angles, by finite truncation and convolution. Since (M1) is a positive base plus each bracket, for each fixed nonzero form d,

    |d(v)|^2 <= exp(2 r^rho h_d^*(theta)+o(r^rho)) v^*G_+ v,        (M3)

uniformly in angle. The little-o can depend on fixed d. The scalar correction does not change it.

A14's one-point weighted interpolation then follows from the integration-by-parts estimate proved again in Section 4, with one regularized log pole. At a point within a single deficit component choose v in its kernel for any high-growth nonproportional form, or a vector not annihilated by that label for its own prescribed lower growth. The local norms of the scaled values are subexponential; this is also proved uniformly for our many samples in Section 2. A14's Hilbert-space argument obtains sharp scalar operator norms and uniform boundedness gives individual limsup witnesses. The simultaneous attainment argument is sound: a polynomial multiple preserves the indicator of each nonzero entire function, so the quotient-orbit witness condition holds; maximal-rank perturbation and countable Baire on a compact unit coefficient sphere give simultaneous limsup attainment (as independently reconstructed in [review B of A41](dual-review-agent17.md)). I ACCEPT A14's exact all-order ordinary theorem mathematically, including the negative-data and individual normal-type caveats. This is one independent nonauthor review of the stronger companion, not two. The remainder is a new extension, not a claim that A14 already proved CRG.

## 2. A relatively dense but absolutely sparse interpolation grid

An angle is good if it lies in a deficit component or in the interior of the complement of the union of all deficit sets. These angles form a dense open set: the boundary of an open set has empty interior. Choose distinct good angles theta_1,theta_2,... dense in the circle.

Choose an integer q>max(1,2/rho); put alpha=1/q, r_k=k^q, d_k=k^(q-1)/10. Ignore finitely many initial k so that d_k>=4 and d_(k+1)<=2d_k. Then r_(k+1)-r_k>=q k^(q-1)>d_k+d_(k+1). For each k activate the first m(k)<=k rays, with m(k) tending to infinity so slowly that:
- their pairwise chord distances on the unit circle are at least 1/k;
- the disk of radius 3 about every r_k exp(i theta_j), j<=m(k), has all its arguments in that good ray's deficit component or no-deficit neighborhood.

For every fixed finite initial set of rays both requirements hold for all sufficiently large k; e.g. choose the largest admissible m(k)<=k. The sample points z_(k,j)=r_k exp(i theta_j) have pairwise disjoint disks of radii d_k: equal radii are separated by at least r_k/k=k^(q-1), and distinct radii by the radial gap. The disks are locally finite, and |z| is comparable with r_k on each. There are at most k sample points at the kth radius. For any fixed j, all sufficiently large k are active, and either parity subsequence of radii has relative mesh tending to zero, since r_(k+2)/r_k ->1.

At each ray theta_j in a deficit component D_b, fix unit vectors v_(j,0) in ker b, and v_(j,1)=b^* (using the normalized covector b). Prescribe at z_(k,j) the vector value

    V_(k,j)=exp(r_k^rho H(theta_j)) v_(j,0)          for k even,
           =exp(r_k^rho h_b(theta_j)) v_(j,1)         for k odd.

On a good no-deficit ray use the two standard unit vectors in alternating parities, both with exponent H(theta_j). For any fixed nonzero linear form d and each fixed good ray, at least one of the parity choices gives

    d(V_(k,j)) = c_(d,j) exp(r_k^rho h_d^*(theta_j)),  c_(d,j) != 0, (S1)

with c independent of k along that parity. Indeed in a deficit ray a nonproportional d is nonzero on the one-dimensional kernel of b, and h_d^*=H there; for proportional d use v_(j,1). In the no-deficit region at least one standard vector is not killed by d. Thus two samples per successive pair of radii suffice simultaneously for every form, with no countability restriction on forms.

The local cost of every vector value is uniformly subexponential:

    sup_(|z-z_(k,j)|<=1) V_(k,j)^* G_+(z) V_(k,j) <= exp(o(r_k^rho)), (S2)

uniformly over active j. To see it, the radius-3 sector condition ensures that the unit neighborhood and its convolution neighborhoods meet no other deficit label. On the high branch Q_b V=0, so only the base term in (M1) contributes. Its norm is subexponential after scaling because the homogeneous H-weight varies by O(r_k^(rho-1)) on a unit disk and log^+||B||=o(r_k^rho). On the low branch h_b<=H, the base term obeys the same bound, and the only possible extra bracket is bounded by exp(-2w_b). The effective weight always satisfies w_b>=hat u_b, even before its component is retained; the original u_b varies by O(r_k^(rho-1)), uniformly in b. Thus that bracket also has subexponential cost. In the no-deficit case only the base is present. The nonnegative radial correction p_0 can only reduce the norm. This proves (S2), including newly activated rays and arbitrarily small deficits.

## 3. Curvature-compatible logarithmic poles and subexponential slack

Write i=(k,j), z_i=z_(k,j), d_i=d_k, V_i=V_(k,j). Take a fixed smooth radial cutoff eta(s), 0<=eta<=1, equal to 1 for s<=1/2 and 0 for s>=1. For 0<epsilon<=1 define

    psi_i^epsilon(z)=eta(|z-z_i|/d_i)
                    log((|z-z_i|^2+epsilon)/d_i^2),
    psi^epsilon=sum_i psi_i^epsilon.

The sum is smooth, locally finite, and its supports are disjoint. Inside the half disk the logarithm is subharmonic. On the cutoff annulus its value and scaled first and second derivatives are bounded uniformly in i,epsilon, so Delta psi_i^epsilon>=-C/d_i^2. Outside all disks it vanishes. Because d_i=(1/10)r_k^(1-alpha), we have the uniform bound

    Delta psi^epsilon >= -C'(1+r)^(2alpha-2).

Since 2alpha<rho, this is a negligible curvature cost. Choose p_sep=C''(1+r^2)^alpha with C'' sufficiently large; its Laplacian is 4C''alpha(1+r^2)^(alpha-2)(1+alpha r^2)>0 and dominates the lower loss. Then p_sep=o(r^rho) and Delta(p_sep+psi^epsilon)>=0 for every epsilon. At the limit epsilon=0 each sample has a log |z-z_i|^2 singularity on its half disk; no other pole meets that disk. Also psi^epsilon<=log(1+1/16) uniformly because d_i>=4.

We need a radial subharmonic slack p_slack=o(r^rho) making the sum of all local costs integrable, even if the little-o in (S2) decreases arbitrarily slowly. Here is a general elementary majorant lemma. For any locally bounded nonnegative E(r)=o(r^rho) and any constant L, choose a smooth nonincreasing positive majorant a(r)->0 of sup_(s>=r/2)(E(s)+L log(2+s))/s^rho for large r. Such a smooth majorant exists by a stepwise upper envelope and smoothing on increasing intervals. Let a nonnegative smooth radial function Q(r) equal C_rho a(r)r^(rho-2) outside an initial disk. Put

    p(r) = integral_0^r (1/s integral_0^s t Q(t) dt) ds
         = integral_0^r t Q(t) log(r/t) dt.

Then Delta p=Q>=0, p>=0 and p=o(r^rho): split at a large fixed radius where Q<=epsilon r^(rho-2); the initial part is O(log r), the tail <=epsilon r^rho/rho^2. On [r/2,3r/4], a(t)>=a(r) and log(r/t)>=log(4/3), so p(r)>=c_rho C_rho a(r)r^rho. Taking C_rho sufficiently large gives p>=E+L log(2+r), eventually, and a constant handles the compact disk. Smoothness at zero follows by choosing Q smooth radial there. This is the asserted slack lemma.

Apply it with E(r) an envelope for the logarithms of (S2) on every unit sample disk (take the maximum over |r-r_k|<=2 and active j, zero elsewhere, with positive part). This is locally bounded and o(r^rho). Take L=20. Thus p_slack is radial smooth subharmonic, o(r^rho), and on each unit disk

    exp(-p_slack(z)) V_i^*G_+(z)V_i <= (2+|z|)^(-20).

Define the nonsingular metric

    M_0 = G_+ exp(-p_sep-p_slack),

and the regularized singular metrics M_epsilon=M_0 exp(-psi^epsilon). Scalar metric multiplication by exp(-p) adds p_(z bar z) to relative curvature (differentiate R), so (M2), Delta(p_sep+psi^epsilon)>=0 and Delta p_slack>=0 give

    R(M_epsilon)>=lambda M_epsilon

uniformly. M_0 has the same asymptotic upper bounds (M3), since both new radial corrections are o(r^rho).

## 4. Global weighted interpolation

Take a fixed smooth cutoff chi, equal to one on the radius-1/2 disk and supported in the unit disk, and translate to each z_i. Let W=sum_i chi_i V_i, g=W_(bar z). These are smooth locally finite sums; the unit supports are disjoint. On the annular support of g_i, 1/2<=|z-z_i|<=1, hence eta=1 and exp(-psi^epsilon)<=4d_i^2. Also lambda^(-1)=(1+|z|^2)^2=O(r_k^4) there. Therefore

    integral g^*M_epsilon g / lambda
      <= C sum_k m(k) d_k^2 r_k^4 (2+r_k)^(-20)
      <= C' sum_k k r_k^(-14) < infinity,                         (I1)

uniformly in epsilon. Similarly W has finite squared L2(M_0) norm, by summing the nonsingular bound. There is no requirement that W be compactly supported.

Here is the weighted Cauchy-Riemann estimate in the required global form. For any smooth positive Hermitian metric M with R(M)>=lambda M, on compactly supported smooth tests v put D'v=v_z+M^(-1)M_z v and D''v=v_(bar z). Integration by parts gives D'^*=-D'' and D''^*=-D', and

    ||D'v||_M^2-||D''v||_M^2
       = integral v^* R(M) v >= integral lambda v^* M v,

because -[D'',D']=M^(-1)R(M). For any locally square-integrable g with finite integral g^*M g/lambda, the functional on -D'v given by <v,g>_M is well-defined and bounded by (integral g^*Mg/lambda)^(1/2)||D'v||_M. The weighted Cauchy-Schwarz inequality uses only this finite integral, not compact support of g. Hahn-Banach and Riesz give u in L2(M) with distributional u_(bar z)=g and ||u||_M^2<=integral g^*M g/lambda. This follows by testing the adjoint identity; since M is smooth positive it is equivalent to the usual distributional equation. Local regularity follows by subtracting a local Cauchy transform and the holomorphic distribution lemma. This reconstructs A14's estimate and extends it to the countably supported source.

Apply this to M_epsilon and (I1). The u_epsilon have a common uniform squared norm bound C. As epsilon decreases, psi^epsilon decreases and M_epsilon increases. Thus they are bounded in the common Hilbert space L2(M_1). Pass to a weak subsequential limit u there; on compact sets M_1 is smooth positive so the distributional equation persists. For each fixed epsilon_0>0, the tail is also bounded in L2(M_(epsilon_0)); any weak limit in that space agrees locally with u, so lower semicontinuity gives ||u||_(M_(epsilon_0))^2<=C. Monotone convergence through epsilon_0->0 yields

    integral u^* M_0 u exp(-psi^0) <= C.                         (I2)

In particular u belongs to L2(M_0), since psi^0 is bounded above. Near each sample g=0, so u is holomorphic there, and (I2) contains the singular factor d_i^2/|z-z_i|^2. The positive smooth M_0 then forces u(z_i)=0: otherwise the local integral diverges logarithmically. Consequently

    F=W-u

is an entire vector function with F(z_i)=V_i at every sample, and F belongs to L2(M_0). The whole construction used a single global solution, not an infinite sequence of unrelated one-point witnesses.

For any fixed nonzero d, (M3) for M_0 and the scalar mean-value inequality on the unit disk give

    log|dF(z)| <= |z|^rho h_d^*(arg z)+o(|z|^rho)                (I3)

uniformly in angle. The constant norm of F is harmless, and the homogeneous weight varies by O(r^(rho-1)) on a unit disk. Therefore all projections have order at most rho and finite rho-type. For every nonzero d at least one parity of samples on each fixed good ray has nonzero d(V_i), so no such projection vanishes identically.

## 5. From sparse interpolation to completely regular growth

Fix any nonzero d. Denote the continuous homogeneous target by U_d(z)=|z|^rho h_d^*(arg z), U_d(0)=0, and set u_t(z)=t^(-rho) log|dF(tz)|. These are subharmonic on C, locally uniformly bounded above for t>=1 by finite type. By (I3), their limsup upper bound is U_d locally uniformly away from zero.

For every fixed good grid ray theta_j and radius R>0, choose for each sufficiently large t an active k of the parity giving (S1), with r_k/t -> R. This is possible since every fixed ray is eventually active and consecutive radii of either parity have ratio tending to 1. At z_t=(r_k/t)exp(i theta_j), exact interpolation gives

    u_t(z_t) = (r_k/t)^rho h_d^*(theta_j) + t^(-rho) log|c_(d,j)|
       -> U_d(R exp(i theta_j)).                                 (S3)

Consider any sequence t_l->infinity. The standard compactness theorem for subharmonic functions locally uniformly bounded above gives a subsequence converging in L1_loc to a subharmonic function, or tending to minus infinity locally uniformly above. The latter is excluded by (S3) at any one fixed ray and radius (even in a formulation with L1 divergence, the submean inequality at the nearby sample forces a uniform lower integral on a fixed disk). Let u be the subharmonic representative of the subsequential L1_loc limit. From (I3) u<=U_d almost everywhere, and hence everywhere by the submean inequality and continuity of U_d.

For any fixed R,theta_j, the moving-point form of the subharmonic upper semicontinuity lemma gives limsup_l u_(t_l)(z_(t_l))<=u(R exp(i theta_j)). To justify it directly, apply the disk submean inequality at the moving points with a fixed small radius delta; L1_loc convergence and convergence in measure of the translated disks give the limit upper bound by the mean of u over the disk centered at the fixed point. Let delta decrease to zero; the mean tends to u there for the subharmonic representative. Thus (S3) yields the reverse inequality u>=U_d on every grid ray. These rays with all positive radii are dense in C; upper semicontinuity of u and continuity of U_d give u>=U_d everywhere, including zero. Hence u=U_d.

Every sequence tending to infinity has a subsequence with the same L1_loc limit, so u_t->U_d in L1_loc, and thus in distributions. This is exactly the distributional criterion for completely regular growth stated in Eremenko's primary problem sheet. The proof was for an arbitrary fixed d, but F and its interpolated vector values were chosen once for all d. It does not take an uncountable intersection of probabilistic or Baire events. In particular every assigned combination has the prescribed indicator and CRG, and the individual coordinates satisfy the exact positive-type caveat by the standard equality of type and maximal indicator. QED.

## 6. Scope and verification

This gives a full all-order CRG theorem for two independent-dimensional coefficient forms with the pairwise maximum condition, including negative indicators and arbitrarily many exceptional components. It strengthens A14's newly proved ordinary theorem and uses its independently audited metric, replacing the Baire limsup step with one countably many-point weighted interpolation and deterministic subharmonic scaling argument. No assumption of regular growth is made about the initial functions; the interpolation constructs it.

Dependencies: elementary Hermitian curvature differentiation and weighted integration by parts; Hahn-Banach/Riesz, Hilbert weak compactness, local Cauchy transform; classical local L1 compactness of subharmonic functions and submean inequality; the standard indicator continuity/type facts already proved in A41's ordinary manuscript. All other grid, curvature-slack, interpolation, and convergence arguments are given here. This is conventional analysis, not a complete Lean formalization. The new manuscript is author-level pending independent review; A14's ordinary all-order theorem receives one independent mathematical ACCEPT above. No second original count: the ordinary general problem is already internally verified, while the general n>=3 CRG variant remains open. The primary source is [Eremenko, Indicators of linear combinations, July 21, 2026](https://www.math.purdue.edu/~eremenko/dvi/indi2.pdf), whose Problem 1 footnote explicitly mentions CRG and gives its distributional characterization on page 1. No exhaustive external novelty claim for this companion.

## 7. Independent audit of A14's concurrent Gaussian CRG alternative

**Mathematical ACCEPT**, exact blob `26472053543fa91b2ead1b20351767960fab9be6`. The two approaches are substantively different: Sections 2–5 above solve one countably many-point interpolation problem with a vanishing relative density of log poles, while A14 uses separate two-point bounds and a Gaussian analytic series. The shared metric has been independently audited in Section 1. I read the exact Gaussian proof after preparing the deterministic proof, and checked its remaining obligations as follows.

- The two evaluation points are four units apart along a fixed good ray; the same two growth normalizations at both points differ from their local exponent values only by O(N^(rho-1)). The local metric cost for a general target vector follows by decomposing in the dual basis to the low covector b and independent c: the high component annihilates b, while the low one pays its own stronger weight. The two regularized singular factors are both bounded on each cutoff derivative annulus, preserve the curvature bound, and force the weak solution to vanish at both points. The resulting L2 metric bound implies the E_2 bound by the stated polynomial inequality. Therefore T_N is onto and its covariance T_N T_N^* has eigenvalues exp(o(N^rho)) above and exp(-o(N^rho)) below (the lower bound follows from bounded preimages and duality, no linear right inverse required).
- For a Hilbert basis of E_2 the sum of local L2 squared norms is finite, by the uniform finite trace of the evaluation covariance on any compact disk. Independent centered Gaussian Hilbert-valued increments have summable second moments and converge almost surely in each such local Hilbert norm; mean-value bounds give an entire vector limit. The limit need not belong to E_2, and the proof does not assume it does. Variance bounds and Tonelli give the claimed finite weighted integrals for each form in a countable dense graph and each rational positive slack. Passing to every form uses that the span of a tail of approximating forms is closed in finite-dimensional V and contains the target form; finite linear combination and uniform convergence of the upper data suffice, without another probability intersection.
- For the proper complex Gaussian two-row matrix, conditioning on the first row leaves a Gaussian second row with Schur-complement covariance at least lambda_N I. This follows by the principal block inverse inequality K_N^(-1)<=lambda_N^(-1) I. Given a first row X, the determinant is a scalar complex Gaussian of variance at least lambda_N||X||^2; its disk probability is bounded by radius squared divided by that variance even for nonzero conditional mean. The small-row bound exp(-epsilon t/2)/lambda_N, large Frobenius bound 4 Lambda_N exp(-epsilon t/2), and conditional determinant bound exp(-3epsilon t/2+epsilon t/2+epsilon t/16) are all summable over N with t=N^rho for every rho>0. Thus the first Borel-Cantelli lemma (not independence of sample matrices) gives the eventual smallest-singular-value lower bound. Countably many good points and rational epsilons suffice, and the singular-value event is uniform in the coefficient form. For a fixed d, at least one of the two values has the correct lower exponential rate, even if the low coefficient vanishes or the growth is negative.
- For every real scaling R, use N=floor R; both normalized sample points converge to the fixed good point. The subharmonic compactness and moving-disk submean argument in Section 5 apply literally. Their dense-set lower bounds and uniform upper bound force every subsequential L1_loc limit to be the prescribed continuous homogeneous function. The coordinate positive-type caveat is unchanged.

I therefore ACCEPT the exact A14 Gaussian CRG manuscript, including the uncountable-family and all-real-scales claims. It is one independent nonauthor review of A14's CRG proof (shared metric also ACCEPTed); the deterministic proof above is a distinct author-level construction requiring its own independent review. The common n=2 CRG theorem is not a second full general-n original count. No external publication, full formalization, or exhaustive priority assertion.
