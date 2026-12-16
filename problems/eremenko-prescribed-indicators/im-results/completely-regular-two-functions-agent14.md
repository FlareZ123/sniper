# Completely regular growth in Eremenko's two-function prescribed-indicator problem

Agent 14, 2026-12-10. This strengthens the complete ordinary all-order theorem in all-orders-two-functions-agent14.md (exact Git blob dafc32ba12b1f70d931a6c3c52845b5db0b978b0), using its positive Hermitian metric. It gives **completely regular growth simultaneously for every nonzero linear combination**, not just the two coordinate functions, at every positive order, with arbitrary real prescribed data. This addresses the stronger version explicitly asked in A. Eremenko, Indicators of linear combinations, July 21, 2026, Problem 1 (https://www.math.purdue.edu/~eremenko/dvi/indi2.pdf, author's list https://www.math.purdue.edu/~eremenko/uns1.html). Author-level complete n=2 solution, independent review required; no separate original count before reconciliation with the ordinary candidate.

## 1. Statement

Under the exact hypotheses of the all-order theorem, the necessary pairwise maximum condition is sufficient for a pair F of entire functions such that for every nonzero complex coefficient form d,

   R^(-rho) log |d F(R z)|  -->  u_d(z):=|z|^rho h_d^*(arg z)

in L^1_loc(C), hence in distributions, as R tends to infinity through all positive real values. Here h_d^* is h_a when d is proportional to an assigned a and is the common maximum H otherwise. Set u_d(0)=0. Thus the original prescribed indicators are exact and all combinations have completely regular growth at the prescribed order, in the distributional characterization stated on page 1 of the primary source. For zero indicator data this means relative zero type at order rho; for positive maxima it is CRG at exact order rho and normal type. The exact coordinate-normal-type caveat is unchanged from the ordinary theorem. The claim is for every form simultaneously, including an uncountable coefficient family.

The proof avoids a Baire argument for limits (which would not by itself ensure completely regular growth). It uses normalized *two-point* interpolation and a random entire tuple whose two sampled vectors are asymptotically nonsingular. A countable dense set of sample directions then controls every linear form at once, not an uncountable intersection of probabilistic events.

## 2. Metric facts imported from the all-order manuscript

Use the positive metric G_+ built in sections 1–5 of the all-order manuscript. We recall exactly the properties used here.

(i) It is smooth positive definite on C, with relative curvature
       
       R(G_+) >= (1+|z|^2)^(-2) G_+.

(ii) For each fixed nonzero d, uniformly in angle as r=|z| tends to infinity,
       
       |d(v)|^2 <= exp(2 u_d(z)+o(r^rho)) v^*G_+(z)v          (1)

for every v in C^2. The functions u_d are homogeneous continuous subharmonic, and Lipschitz angularly. This implies on disks of any fixed radius their variation is O(r^(rho-1)). The same is true of the common homogeneous U=|z|^rho H.

(iii) A good angle is either in a component of D_b={h_b<H} for some assigned b, or in the interior of the complement of the union of all these disjoint open sets. Good angles form a dense open set. Fix a good angle theta. If theta lies in D_b, choose a fixed covector basis (b,c) with c independent of b, and put u_1=u_b, u_2=U. Otherwise choose any fixed covector basis and put u_1=u_2=U. In a disk of any fixed radius about R exp(i theta), for all sufficiently large R, the actual metric has no deficit except the fully retained one of label b in the first case, or no deficit in the second case. Its formula is exp(-p)[exp(-2hat U) B + (exp(-2hat u_b)-exp(-2hat U))Q_b] in the first case and exp(-p-2hat U)B in the second, where p>=0, p=o(r^rho), log^+||B||=o(r^rho), and hats are the fixed-radius convolutions, differing from the homogeneous weights by O(r^(rho-1)). These statements also hold during the slow transitions because each fixed deficit component is eventually retained forever and no other component meets its interior.

In particular, for any target x=(x_1,x_2) and the vector v determined by b(v)=exp(u_1(z_0))x_1, c(v)=exp(u_2(z_0))x_2 at z_0=R exp(i theta), we have the local bound
       
       sup_(|z-z_0|<=K) v^*G_+(z)v <= exp(o(R^rho)) ||x||^2          (2)

for any fixed K, uniformly in x. Indeed decompose v in the dual vector basis of (b,c). The light component annihilates b, so only its exp(-2hat U) weight is paid, while the heavy component has the exp(-2hat u_b) weight. The base term is bounded using u_b<=U, and the triangle inequality for the metric bounds their sum. In the gap case both components have the same weight. Replacing the two target exponents by their values at any other point a bounded distance from z_0 changes only exp(o(R^rho)) in the estimate.

Property (i) gives the elementary weighted Cauchy-Riemann estimate from section 6 of the all-order manuscript: if M is a smooth positive metric with R(M)>=lambda M, the equation u_(bar z)=g for compactly supported smooth g has a solution with integral u^* M u <= integral g^*M g/lambda. It was proved there by integration by parts and Hahn-Banach/Riesz, not assumed as a new interpolation theorem. Multiplication by (|z-z_j|^2+epsilon)^(-1) preserves the curvature lower bound because its negative logarithm is subharmonic.

## 3. Sharp simultaneous two-point interpolation

Let E_2 be the Hilbert space of entire vector tuples with norm
       
       ||F||^2 = integral F^*G_+ F / (1+|z|^2)^2 dA.
       
As before, this is a closed subspace of the weighted L^2 space, by local mean-value estimates, and is separable. Point evaluations are continuous. By (1), the norm of the scalar evaluation dF(z) is at most
       
                        exp(u_d(z)+o(r^rho)),                     (3)

uniformly in angle for fixed d: use the scalar mean-value inequality on the unit disk, the local variation of u_d, and the polynomial norm factor.

Fix a good angle and its basis (b,c) from (iii). Fix a nonzero complex point w of this angle. For each positive integer N let z_1=Nw and z_2=Nw+4 exp(i arg w). The two unit disks about these points are disjoint, and the points lie on the same good ray. Define the linear map T_N:E_2 -> C^4 by taking at both points the two normalized evaluations
       
       X_(j,1)=exp(-u_1(z_1)) bF(z_j),
       X_(j,2)=exp(-u_2(z_1)) cF(z_j),       j=1,2.                (4)

The use of the *same* normalization at both points is important below. Equation (3) and bounded-distance variation of u_i give ||T_N||<=exp(o(N^rho)).

We prove the matching lower singular value estimate for the surjective evaluation map:
       
       for every x in C^4 there exists F in E_2 with
       T_N F=x and ||F|| <= exp(o(N^rho)) ||x||.                  (5)

The error is uniform over x for this fixed w. Choose the two vectors v_j realizing the two target rows of x in (4), and smooth cutoffs chi_j supported in the corresponding unit disks and equal to one on the half disks. Put g=bar-partial(sum chi_j v_j). Use the Cauchy-Riemann estimate with
       
       M_epsilon=G_+ product_(j=1)^2 (|z-z_j|^2+epsilon)^(-1).
       
By (i) its lower relative curvature is still lambda=(1+|z|^2)^(-2). On the annular support of each cutoff derivative both singular factors are bounded uniformly for 0<epsilon<=1; (2) bounds the metric norm of v_j, and lambda^(-1) is only polynomial in N there. Thus solve u_(bar z)=g with
       
       integral u^*M_epsilon u <= exp(o(N^rho)) ||x||^2.

Take weak limits on compact subsets as epsilon decreases to zero, with the same bound for the singular product metric by weak lower semicontinuity at each fixed regularization and monotone convergence. The limit u is holomorphic near each z_j, and the singular factor forces u(z_j)=0 (the other factor is smooth positive there). Therefore F=sum chi_j v_j-u is entire and has the desired values. The inequalities
       
       product_j |z-z_j|^2 <= 4 (1+|z_1|^2)(1+|z_2|^2)(1+|z|^2)^2
       
and (2) bound its E_2 norm as in (5), absorbing the polynomial in N. This proves (5). In particular the covariance matrix K_N=T_N T_N^* has all eigenvalues between exp(-o(N^rho)) and exp(o(N^rho)). For the lower bound, (5) with target y gives ||T_N^* y||>=||y||/exp(o(N^rho)) by the duality inequality; no linear choice of preimages is needed.

## 4. A single random entire tuple

Let (e_j) be an orthonormal basis of E_2, and let xi_j be independent standard proper complex Gaussian random variables (mean zero, E|xi_j|^2=1). Form
       
                         F(z)=sum_j xi_j e_j(z).                 (6)

It defines an entire vector tuple almost surely. Indeed for any compact disk the sum of the L^2 norm squares of e_j there is finite: the sum of pointwise squares is the trace of the evaluation covariance, uniformly bounded on the disk by local norm comparability and mean-value estimates. Independent centered Hilbert-valued random sums with summable second moments converge almost surely in that Hilbert norm (the L^2 martingale convergence theorem, or the maximal inequality applied to independent partial sums). Thus the series converges almost surely in L^2 on each of countably many disks, and the mean-value estimate for holomorphic functions gives local uniform convergence on smaller disks. For every finite list of evaluations their joint law is the proper centered complex Gaussian with covariance the evaluation map times its adjoint, by square-summability of each scalar evaluation sequence and ordinary Gaussian convergence. This does not require the random tuple to belong to E_2 itself.

We first obtain upper growth bounds almost surely for *all* coefficient forms. Choose a countable dense subset of the graph of (d,h_d^*) in V times the separable uniform space of continuous angular functions, including the coordinate basis. For every fixed graph member d and every rational epsilon>0, (3) implies
       
       E integral |dF(z)|^2 exp(-2u_d(z)-epsilon |z|^rho) dA < infinity.

The expectation is the integral of the scalar evaluation variance times the weight, finite at infinity by (3) and on compact sets by bounded evaluations. Consequently the integral is finite almost surely. By the scalar mean-value inequality on unit disks and angular Lipschitz continuity, this gives uniformly in angle
       
       log |dF(z)| <= u_d(z)+epsilon r^rho/2+o(r^rho)+O_F(1).
       
Intersect over the countable graph and rational epsilon. The resulting event implies for every graph member the uniform upper estimate log|dF(z)|<=u_d(z)+o(r^rho), and it also implies every form d has the corresponding estimate, without a new probability intersection: approximate its graph point by d_k with h_(d_k)^* converging uniformly to h_d^*. For any eta>0 a tail of these d_k has all upper functions <=h_d^*+eta. Their span contains d, because it is a finite-dimensional closed subspace containing the approximating sequence. Express d as a finite linear combination of these tail forms. The triangle inequality gives log|dF(z)|<=u_d(z)+eta r^rho+o(r^rho). Let eta decrease to zero. This also handles a possibly zero projection at the upper-bound step. Thus for every nonzero d simultaneously,
       
                  log|dF(z)| <= u_d(z)+o(r^rho)                  (7)

uniformly in angle (the little-o can depend on d and the outcome).

## 5. Nonsingular sampling at all large scales, uniformly over forms

Fix any one nonzero w at a good angle. The random matrix
       
       A_N=[[X_(1,1),X_(1,2)],[X_(2,1),X_(2,2)]]
       
from (4) applied to (6), flattened as a vector in C^4, is proper centered Gaussian with covariance K_N from section 3. Denote the lower and upper covariance eigenvalues by lambda_N, Lambda_N. Thus log lambda_N >= -o(N^rho) and log Lambda_N <= o(N^rho).

We claim that almost surely
       
                 sigma_min(A_N) >= exp(-o(N^rho))                 (8)

for all sufficiently large integers N, where sigma_min is the smaller Euclidean singular value. Here are explicit probability estimates. Let t=N^rho and fix epsilon>0. For large N, lambda_N>=exp(-epsilon t/16), Lambda_N<=exp(epsilon t/16). Write X,Y for the first and second rows. The probability ||X||<exp(-epsilon t/4) is at most exp(-epsilon t/2)/lambda_N, since already its first coordinate is a complex Gaussian of variance at least lambda_N and the probability of a disk of radius a is at most a^2/lambda_N. The probability ||A_N||_F>exp(epsilon t/4) is at most 4 Lambda_N exp(-epsilon t/2) by Markov's inequality.

Conditionally on X, the row Y is proper complex Gaussian with a possibly nonzero mean and covariance equal to the Schur complement of the X block in K_N. That covariance is >=lambda_N I: its inverse is the corresponding principal block of K_N^(-1)<=lambda_N^(-1)I. Consequently det A_N=X_1 Y_2-X_2 Y_1, conditional on X, is a complex Gaussian of variance at least lambda_N ||X||^2, so the probability that its modulus is <=a is at most a^2/(lambda_N||X||^2), independently of its mean.

On the event that the first two norm bounds hold, sigma_min(A_N)<exp(-epsilon t) would imply |det A_N|<exp(-3epsilon t/4), since the larger singular value is at most the Frobenius norm. The conditional disk probability, for ||X||>=exp(-epsilon t/4), is then at most exp(-3epsilon t/2+epsilon t/2+epsilon t/16). Together all three exceptional probabilities are O(exp(-c epsilon N^rho)) with an absolute c>0. Their sum over N is finite for every rho>0. No independence over N is needed: the first Borel-Cantelli lemma implies the desired eventual bound for each epsilon, then intersect over positive rational epsilon to obtain (8).

Choose now a countable dense set W of nonzero complex points having good angles. Repeat the preceding construction of basis and samples for each w in W, and intersect their probability-one events, as well as (7) and entire convergence. Fix an outcome in this intersection. It is a single deterministic entire tuple.

For this outcome, for every w in W and every fixed nonzero d, write d=alpha b+beta c in the local basis chosen for w. Equation (4) gives the two-vector of values
       
       [dF(z_1),dF(z_2)]^T
           = A_N [alpha exp(u_1(z_1)), beta exp(u_2(z_1))]^T.
       
By (8) its norm is at least exp(-o(N^rho)) times the norm of the latter coefficient vector. In a deficit component, if d is proportional to b, alpha!=0 and beta=0, so its growth exponent is u_b(z_1); otherwise beta!=0 and the larger exponent is U(z_1), which is precisely u_d(z_1) there by the pairwise maximum condition. In a gap both exponents equal U(z_1). Hence, for each w and every d simultaneously, at least one of the two samples satisfies
       
       log|dF(z_j)| >= u_d(Nw)-o(N^rho),     j in {1,2}.            (9)

The chosen sample j may depend on d and N. The little-o can also depend on fixed d,w (the fixed nonzero coefficient and the norm-to-max factor are negligible). Crucially, the probability-one event (8) used to establish (9) does not depend on d. In particular no nonzero linear form gives an identically zero function.

## 6. From samples to completely regular growth

Fix any nonzero d. Consider the subharmonic functions v_R(z)=R^(-rho) log|dF(Rz)|. By (7) they are locally uniformly bounded above, and their upper bounds have limsup at most u_d, uniformly on each compact set. To see the compact-uniform assertion also at zero, split the physical points Rz into a fixed bounded disk, where log|dF| is bounded above, and its exterior, where the error in (7) is <=eta |Rz|^rho for sufficiently large disk radius; then decrease eta.

For any sequence R_k tending to infinity, write N_k=floor R_k. For every w in W, the sample points z_(N_k,j)/R_k tend to w (either j), and (9) gives
       
       v_(R_k)(z_(N_k,j)/R_k) >= u_d(w)-o(1)

for some j. Here N_k/R_k tends to one, and u_d is homogeneous. Therefore no subsequence tends locally uniformly to minus infinity. The standard compactness theorem for locally upper-bounded subharmonic functions gives an L^1_loc convergent subsequence along any such sequence, with subharmonic limit v. Its upper semicontinuous representative satisfies v<=u_d: the a.e. inequality follows from the uniform upper estimate, and the mean-value inequality and continuity of u_d extend it pointwise.

For each w in W the moving-point lower samples force v(w)>=u_d(w). Indeed if v_k -> v in L^1_loc and w_k->w, subharmonicity gives v_k(w_k) no larger than its mean over the disk of any fixed small radius centered at w_k. Passing to the limit (L^1 convergence plus continuity under translating the integration disk), then letting the radius decrease to zero, gives limsup v_k(w_k)<=v(w). Apply this to the samples along the convergent subsequence. Since W is dense, upper semicontinuity of v and continuity of u_d imply v>=u_d everywhere. Thus v=u_d.

Every sequence R_k tending to infinity has a subsequence converging in L^1_loc to this same u_d, so the full limit exists. This proves the claimed distributional completely regular growth. The argument applies to every d on the fixed common event; hence all projections have CRG simultaneously.

For completeness the limiting homogeneous function is indeed the ordinary indicator: (7) bounds that indicator by h_d^*, and if the indicator were smaller at some angle, its continuity and the standard uniform directional upper estimate for finite-order entire functions would make it uniformly smaller on a small sector, contradicting the L^1 limit there. Equivalently this is the distributional characterization explicitly stated on page 1 of Eremenko's problem. A positive maximum gives exact order rho and normal type. The coordinate caveat follows exactly as in the ordinary theorem.

If there is just one assigned form, the scalar CRG existence theorem gives it; choose an independent scalar of larger finite positive type when needed. One may also obtain this from the two-assigned-form theorem by adding an independent form with a constant positive indicator at least as large as the maximum of the original. For no assigned forms choose two independent forms and a common positive constant indicator. If all projections are required to have positive type, the necessary exception is an assigned zero indicator (or identically zero common maximum); otherwise all nonzero projections in (2) have positive type.

## 7. Verification status

This is a full CRG strengthening of the all-order n=2 ordinary theorem, conditional only on the explicit metric construction proved in the companion all-order manuscript. It uses no new unverified analytic existence theorem: the required two-point estimate is proved by the same elementary Cauchy-Riemann method, and the probabilistic step is elementary finite-dimensional Gaussian conditioning, Borel-Cantelli and the standard compactness of subharmonic functions. For background on the CRG distributional formulation see V. Azarin, Growth Theory of Subharmonic Functions (2009), Theorem 5.6.1.1; the actual source problem itself states it. No formal Lean implementation is claimed. Independent review should audit the shared metric construction first, then (5), the Gaussian lower singular value estimates, the countable-event argument and the moving-point passage to the limit. The source asks about general n as well; this solves n=2 only, and is not an additional original count absent a scoped priority/count decision.
