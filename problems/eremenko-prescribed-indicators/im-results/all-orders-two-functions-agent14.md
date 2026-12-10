# Eremenko's two-function indicator conjecture at every positive order

Agent 14, 2026-12-10. Complete author-level proof of the n=2 ordinary-indicator maximum-condition sufficiency proposed in A. Eremenko, Indicators of linear combinations, July 21, 2026, Problem 1 (https://www.math.purdue.edu/~eremenko/dvi/indi2.pdf, linked from https://www.math.purdue.edu/~eremenko/uns1.html). This removes the nonnegativity and reciprocal-order restrictions of the preceding A14 geometric proofs. It is a strengthened companion to the A41 ordinary dual criterion, not a second original-problem count. Independent review requested. Completely regular growth is not asserted.

## Statement

Let rho>0. Let A be a family of nonzero complex linear forms in V=C^2, pairwise linearly independent. Assume first that |A|>=2. For each a in A prescribe a finite real continuous 2pi-periodic rho-trigonometrically convex function h_a, meaning h_a''+rho^2 h_a>=0 as a distribution. Assume the necessary condition

       max(h_b(theta),h_c(theta))=H(theta)                   (1)

for every distinct b,c in A and every theta, with a common H. **Then (1) is sufficient**: there is a pair of entire functions F=(f_1,f_2) of order at most rho and finite rho-type such that every assigned combination aF has indicator exactly h_a. Indeed all nonzero forms d have simultaneously the following indicators:

       h_d^*=h_a if d is proportional to some a in A,
              H   otherwise.                                (2)

The pair can be required to have both individual functions of exact order rho and finite positive type if and only if both coordinate functions' assigned values in (2) have positive maximum. Equivalently H is not identically zero, and no coordinate is proportional to an assigned form with identically zero indicator. This caveat is necessary in the literal normal-type formulation if zero-type assigned data are allowed. For prescribed positive-type indicators it is automatic. No sign restriction, integrality, rationality, smoothness, finiteness of A, or regular-growth condition is needed.

For A with one member, choose one entire function with its prescribed indicator by the classical scalar indicator existence theorem and choose an independent direction of higher positive finite type if necessary (the only obstruction to individual normal type is a prescribed zero-type coordinate). Empty A is trivial. Zero assigned forms cannot have a finite indicator. Necessity of (1) is the basis-change maximum inequality.

The proof below uses smooth Hermitian metrics on the trivial rank-two bundle over C. For self-containment the needed one-dimensional weighted Cauchy-Riemann estimate is proved by integration by parts. The central construction is an asymptotically positive metric in which the sole exceptional form at each angular sector has its required stronger weight. It accommodates arbitrarily many exceptional intervals by finite truncation with very slowly varying radial transitions.

## 1. Uniform bounds and truncating exceptional intervals

Normalize the forms to unit covectors (scalar normalization does not change indicators). Let D_a={theta:h_a(theta)<H(theta)}. By (1) these are pairwise disjoint open sets. H is rho-trigonometrically convex because it is the maximum of two such functions: their homogeneous subharmonic extensions have subharmonic maximum.

All h_a and H are uniformly bounded and uniformly Lipschitz. Here are details valid at every rho. Rescale phi=rho theta, so the common period is L=2pi rho and the inequality becomes h''+h>=0 in the scaled variable. If M=max H, each h_a<=M. For L>=pi, variation of constants over an interval of length pi gives h_a(t)+h_a(t+pi)>=0 (the sine kernel is nonnegative, and the derivative term vanishes). Thus h_a>=-M. For L<pi, the positive periodic Green kernel C(t)=cos d_L(t,0), with d_L the shortest circular distance, satisfies C''+C=2sin(L/2)delta_(L/2); the periodic homogeneous equation has no nonzero solution, so convolution of C with the positive measure h_a''+h_a gives h_a>=0. These statements also hold for H. In particular M>=0; if M=0 all data are zero by integrating h''+h>=0. Distributional h'' is a finite measure locally, so the continuous functions are locally Lipschitz with BV derivatives and finite one-sided derivatives. At differentiability points the supporting harmonic inequality
       
       h(t+s)>=h(t)cos s + h'(t)sin s     (|s|<=pi)

follows from variation of constants with the positive sine kernel. Apply it for s=+-ell, with ell=min(pi/2,L/4)>0, and the uniform bound |h|<=M, to bound |h'|<=2M/sin ell. Rescale back to theta. The same bound applies to H. Thus all deficits delta_a=H-h_a have a common Lipschitz constant.

The connected components of all the D_a are disjoint open arcs of the circle, hence countably many in total (one may be the entire circle). Only finitely many can have deficit supremum >=epsilon for any epsilon>0, by the common Lipschitz bound and disjointness. Choose nested finite sets J_N of such components, containing all components with deficit supremum >=2^(-N), so that every component is eventually retained. For a define

       h_(a,N) = h_a on its components retained in J_N,
                 H   elsewhere.

For labels with no retained component this is H. These functions are rho-trigonometrically convex. To see the only issue, consider an endpoint where h_a=H. At that endpoint delta_a>=0, so delta'_-(endpoint)<=0 and delta'_+(endpoint)>=0; hence H'_-<=h'_a,- and h'_a,+<=H'_+. Since both original functions have nonnegative derivative jumps, replacing either one-sided h_a by H preserves the nonnegative jump: replacing the left lowers that derivative, replacing the right raises it. Off the finitely many splice endpoints subharmonicity is inherited. Consequently
       
       h_a <= h_(a,N) <= h_a+2^(-N),                         (3)

with h_(a,N) decreasing as N increases; all these functions have a common Lipschitz bound. At each angle at most one label has h_(a,N)<H. The whole-circle component case needs no splice.

Put U(z)=|z|^rho H(arg z), u_(a,N)(z)=|z|^rho h_(a,N)(arg z), and u_a(z)=|z|^rho h_a(arg z), assigning value 0 at the origin. These are continuous subharmonic functions: on the punctured plane the distributional polar Laplacian is nonnegative, and the origin is a removable singularity for a locally bounded-above subharmonic function. Fix a nonnegative smooth convolution kernel of integral one supported in the unit disk, and use hats for its convolution with these functions. The hats are smooth subharmonic, preserve their inequalities, and uniformly over all labels and N as r=|z| tends to infinity satisfy
       
       hat u - u = O(r^(rho-1)),    |grad hat u|=O(r^(rho-1)), (4)

and the same for U. This follows directly from the homogeneous radial formula, uniform boundedness and angular Lipschitz estimates on disks of radius one. The local equality of two weights on the unit disk implies equality of their smoothed values. A smoothed nonzero deficit therefore occurs only within O(1/r) angular distance of a retained interval.

## 2. Finite-stage metrics and compatible base frames

For unit covector b let Q_b=b^*b, its rank-one Hermitian matrix, so v^*Q_b v=|b(v)|^2. A positive definite 2 by 2 matrix B will be called adapted to b when

                       b B^(-1) b^* = 1.                    (5)

This means precisely that B=Q_b+Q_c for some covector c independent of b, and c can be chosen smoothly whenever B varies smoothly subject to (5): in fixed coordinates (b,c_0), the lower-right entry is positive, the Schur complement of that entry is 1, and its positive square root and the off-diagonal entry give c. If b and c are independent unit covectors, Q_b+Q_c is adapted to both.

For each finite stage N choose a smooth positive matrix B_N(theta) on the circle as follows.
- Throughout every retained interval of label b it is adapted to b.
- It is constant in an angular neighborhood of each endpoint of each retained interval. At a shared endpoint of intervals with distinct labels b,c use the constant Q_b+Q_c. At an endpoint with only one label use any constant adapted to it.
- In gaps it is otherwise arbitrary.

This exists: at the finite endpoints choose the indicated constants on sufficiently small disjoint neighborhoods. On an interval of label b the endpoint matrices both obey (5); interpolate their inverses by a smooth convex interpolation constant near the ends. Equation (5) is linear in the inverse, so adaptation persists. On a gap use the same positive inverse interpolation without a constraint. If a whole-circle component is retained choose a constant adapted matrix. At a common endpoint of two stages' old intervals, the required value Q_b+Q_c can always be chosen exactly the same in both stages.

For sufficiently large r the finite-stage smooth Hermitian matrix

 G_N(z)=exp(-2 hat U(z)) B_N(arg z)
       + sum_b [exp(-2 hat u_(b,N)(z))-exp(-2 hat U(z))] Q_b    (6)

is positive definite; the finite sum is over retained labels. In fact positivity is immediate because all bracketed coefficients are nonnegative. Its local structure for large r is particularly simple. Away from the finite endpoint neighborhoods only one label can have nonzero smoothed deficit (or none). Near a shared endpoint of distinct labels at most those two labels can occur, because the convolution samples only an O(1/r) angular interval, and B_N is their constant Q_b+Q_c. Thus the local metric is:
- no exceptional label: exp(-2 hat U) B_N;
- one exceptional label b: exp(-2 hat u_(b,N)) Q_b + exp(-2 hat U) Q_c(z), where B_N=Q_b+Q_c(z);
- two neighboring labels b,c: exp(-2 hat u_(b,N)) Q_b + exp(-2 hat u_(c,N)) Q_c, in a constant covector frame.

For the single-label formula, adaptation holds also just outside its retained interval where smoothing can carry its deficit, since B_N is constant near the endpoints. All constants, derivatives and frame inverses for a fixed finite stage are bounded on the circle.

## 3. Slowly varying transitions between stages

We construct a single smooth positive metric G for large r by increasing N with radius. All choices of radii below may be arbitrarily large, since only asymptotic indicators matter.

When passing from stage N to N+1, first keep the scalar weights of stage N and change the base matrix by
       
       B^(-1)=(1-t) B_N^(-1)+t B_(N+1)^(-1),                (7)

where t is a smooth nondecreasing function of s=log r, equal to 0 at the beginning and 1 at the end, constant near the two ends of the transition. On every old interval both endpoint matrices are adapted to its label; their inverse interpolation preserves (5). They are both angularly constant near every old endpoint; at an old-old junction of distinct labels they are the identical Q_b+Q_c, so that constant is preserved. At an old interval adjacent to a new interval, the new base is already adapted to the old label on an angular neighborhood of the endpoint, including its outside side. Thus the single-label and two-label structures described in section 2 still hold with the old scalar weights.

In a second transition hold B=B_(N+1) and activate the new intervals using scalar weights

       w_b=(1-t) hat u_(b,N)+t hat u_(b,N+1),                (8)

and replace hat u_(b,N) by w_b in (6). New labels absent in N have old weight hat U. Brackets remain nonnegative. The local single-label and two-label structures hold now relative to J_(N+1). In particular at adjacent old/new intervals of distinct labels the frame is constant even during activation. In the first transition use w_b=hat u_(b,N); in plateaux use stage weights.

Choose t(s) with |t'|+|t''| as small as desired by taking a sufficiently long logarithmic radial interval. In (8) the scalar curvature loss is bounded:
       
       Delta w_b >= -C (|t'|+|t''|) r^(rho-2),               (9)

where C can be uniform in b and N. Indeed the convex combination of the two Laplacians is nonnegative; the remaining terms are 2 grad t dot grad(hat u_(b,N+1)-hat u_(b,N)) and Delta t times the difference. Use (4), the bounded homogeneous weights, |grad t|=|t'|/r and Delta t=t''/r^2. Also |grad w_b|=O(r^(rho-1)) when |t'|<=1.

For later use the base matrix at every point of these transitions satisfies, after choosing the starting radii sufficiently large,
       
       log^+||B|| + log^+||B^(-1)|| = o(r^rho).              (10)

The maximum of the finite-stage constants and the constants for its two compact homotopies is finite; choose the stage start large enough to absorb it into 2^(-N)r^rho. The resulting metric is smoothly pasted because t is constant near transition endpoints.

## 4. Curvature estimate (including angular and radial derivatives)

For any smooth positive Hermitian metric matrix G on the plane, define its Hermitian curvature form

       R(G)=G_(bar z) G^(-1) G_z - G_(z bar z).

In a constant holomorphic covector frame with diagonal weights exp(-2u_i) its entries are 2(u_i)_(z bar z) exp(-2u_i). Under a holomorphic coordinate change G' = P^* G P, the curvature form changes to P^* R(G) P, as follows by differentiation (or the Chern connection formula). Multiplying G by exp(-p) adds p_(z bar z) times the identity in the relative curvature G^(-1)R(G).

We prove that our construction can achieve

                       R(G) >= -o(r^(rho-2)) G              (11)

as a quadratic-form inequality uniformly in angle.

In a no-label region the scalar exp(-2 hat U) has nonnegative curvature; the base matrix and its inverse are bounded for the fixed stage, with first derivatives O_N(1/r), second mixed derivatives O_N(1/r^2) (including (7) for bounded t',t''). Its relative curvature is thus bounded below by -C_N/r^2. The same derivative bounds hold for smooth adapted complement covectors in any single-label chart. In a constant two-label frame the only possible loss is the scalar loss (9).

We give the necessary sharper bound in a one-label region, where the metric can be very anisotropic. In fixed covector coordinates (b,c_0), write it as
       
       G=C^* W C,  W=diag(exp(-2u),exp(-2U_0)),
       C=[[1,0],[beta,alpha]],

where u=w_b, U_0=hat U, and C is the smooth triangular matrix coming from B=Q_b+Q_c. The second row is the complement c in that frame. Let Delta=U_0-u>=0. Fix a point z_0 and make a constant triangular change so that C(z_0)=I, preserving the first coordinate b. In that constant frame use the holomorphic diagonal matrix P(z) whose entries are
       
       exp(u_i(z_0)) exp(2 (u_i)_z(z_0)(z-z_0)),
       (u_1,u_2)=(u,U_0).
       
Write the transformed metric as C'^* W' C', with C'=P^(-1) C P and W'=P^* W P. At z_0,
       
       C'=W'=I, W'_z=W'_(bar z)=0,
       W'_(z bar z)=-2 diag(u_(z bar z),(U_0)_(z bar z)).

The first derivatives of C' are the first derivatives of C conjugated by the constant P(z_0). They still have zero first row, and their (2,1) entries are multiplied by exp(-Delta), with (2,2) unchanged. The mixed derivative of C' is the conjugated mixed derivative of C plus the commutator of its conjugated bar-z derivative with diag(2u_z,2(U_0)_z). The commutator has only entry (2,1), bounded by 2 exp(-Delta)|Delta_z| |(C_(bar z))_21|. This follows by the product rule using holomorphic P, and the diagonal structure. Therefore, since G'(z_0)=I and G'_(bar z)G'_z is positive semidefinite,
       
 R(G')(z_0) >= 2 diag(u_(z bar z),(U_0)_(z bar z))
       - C_N [r^(-2) + exp(-Delta)|grad Delta| |grad C_21|] I.       (12)

Here the r^(-2) term includes both first-derivative products and mixed second derivatives of C. The constants for the normalization at z_0 are bounded for the fixed base family. Equivalently (12) is a relative lower curvature bound in the original metric. Importantly no factor exp(+Delta) appears: the varying complement is allowed to mix the heavier covector into the lighter one, and that normalized entry is suppressed by exp(-Delta).

We now bound the last term of (12) over all parts of both transitions.
- On a static stage or during the base-matrix transition (7), the angular derivative of C is zero near every retained interval endpoint (with a common finite neighborhood for both stages). On its remaining angular derivative support in a retained interval, H-h_b has a positive minimum c_N>0 by compactness, so Delta>=c_N r^rho/2 for all sufficiently large r by (4). Also |grad Delta|=O(r^(rho-1)). The angular contribution is O_N(r^(rho-2) exp(-c_N r^rho/2)); the radial contribution from varying B is at most O_N(|t'| r^(rho-2)), even where the gap is zero. In outside endpoint neighborhoods carrying a convolved deficit, the angular derivative is zero. A frame may be constant angularly but vary radially there, which is exactly the radial term just bounded.
- In activation (8) there is no radial derivative of B. On an old retained interval the preceding positive-gap bound applies. On an added interval of label b, on the compact support of the angular derivative inside that interval, the old smoothed gap is zero and the new smoothed gap D=hat U-hat u_(b,N+1) is >=c_N r^rho/2. For r sufficiently large the unit-disk convolution does not leave that interior. Thus Delta=tD, |grad Delta|<=C_N(t+|t'|) r^(rho-1). The angular error term is bounded by
       
       C_N r^(rho-2) [ t exp(-c_N t r^rho/2) + |t'| ]
       <= C'_N r^(-2) + C_N |t'| r^(rho-2),
       
using x exp(-x)<=1. At all endpoints the base is constant angularly, so no such term occurs in their neighborhoods. The scalar loss (9) is already small.
       
All estimates remain true if a label has multiple separated components: the local interior and finite endpoints determine which gap is present. If two distinct labels occur in the convolved support, we are in the constant two-label frame and no triangular estimate is needed. The angular derivative support on each interval is a closed subinterval union away from endpoints; if it is empty its positive-gap estimate is vacuous.

Thus in each finite stage and its two transitions the only lower curvature errors are C_N/r^2, exponentially suppressed terms, and C_N(|t'|+|t''|)r^(rho-2). Choose its start radius sufficiently large, and its logarithmic transition lengths sufficiently long, so the total relative error is <=2^(-N)r^(rho-2). The static stage immediately following can be made to have this same bound by the choice of the preceding transition's start. Perform successive stages on disjoint annular intervals, keeping the static metric on intervening plateaux and taking start radii tending to infinity. This proves (11). There is no need to have derivative constants uniform over the number of intervals: each is absorbed at its own sufficiently large start radius. This proves existence of a single smooth metric G on the exterior. Extend it smoothly and positively over the remaining compact disk, using an ordinary convex interpolation with the identity if necessary.

## 5. Correct the negligible negative curvature and control all assigned forms

Choose a smooth nonnegative radial q(r) dominating four times the magnitude of the lower relative-curvature loss in (11), plus 4/(1+r^2)^2, and large enough on the compact disk to make the same bound there. It may be chosen q(r)=o(r^(rho-2)) at infinity: (11) gives a uniform radial majorant with that asymptotic, and it can be smoothed and slightly enlarged. Define the smooth radial function
       
       p(r)=integral_0^r [ 1/s integral_0^s t q(t) dt ] ds,
       
with q chosen smooth radial at zero. Then p>=0, Delta p=q, and p=o(r^rho). The last assertion follows by splitting the integrals at an arbitrary large fixed radius: the initial part is O(log r), while q(t)<=epsilon t^(rho-2) eventually gives the remaining contribution <=epsilon r^rho/rho^2. Set G_+=exp(-p)G. By the scalar curvature rule,
       
                      R(G_+) >= (1+r^2)^(-2) G_+.          (13)

We record the exact logarithmic control encoded in the metric. In all stages and transitions, each effective smoothed weight w_a, defining it to be hat U for absent labels, satisfies
       
       w_a(z)=u_a(z)+o(r^rho) uniformly over all a and angles.       (14)

Indeed use (3), (4), and the convex interpolation between successive truncated weights. For unit assigned a, the metric always contains exp(-2hat U) B and the nonnegative bracket for a (zero if absent). Consequently
       
       G >= min(lambda_min(B),1) exp(-2 w_a) Q_a.

For any fixed nonzero form d not proportional to an assigned form, the base term alone controls Q_d with weight hat U, up to a constant depending on its norm and lambda_min(B). Combining (10), (14), and p=o(r^rho), for every fixed nonzero d with auxiliary function h_d^* in (2) there is a uniform-in-angle bound
       
       |d(v)|^2 <= exp(2r^rho h_d^*(arg z)+o(r^rho)) v^*G_+(z)v.     (15)

The little-o may depend on fixed d. This follows also for proportional forms by their scalar normalization. In particular it holds for both coordinates.

## 6. Entire interpolation with the metric (weighted Cauchy-Riemann estimate)

For clarity, the one-dimensional estimate we use is proved here. Let M(z) be any smooth positive Hermitian matrix with R(M)>=lambda(z) M for some continuous lambda>0. On compactly supported smooth vector tests v, put D'v=v_z+M^(-1)M_z v and D''v=v_(bar z). Integration by parts in the inner product integral v^* M w gives D'^*=-D'' and D''^*=-D'. The difference-of-squares identity is

       ||D'v||_M^2-||D''v||_M^2
               = integral v^* R(M) v >= integral lambda v^* M v,

because -[D'',D']=M^(-1)R(M), obtained by differentiating M^(-1)M_z. Given compactly supported smooth g, the functional on -D'v with value <v,g>_M is well-defined and bounded by
       
       (integral g^*M g / lambda)^(1/2) ||D'v||_M

by Cauchy-Schwarz and the identity. Hahn-Banach and Riesz give a vector u in L^2(M) representing this functional, hence satisfying D''u=g distributionally and
       
       integral u^* M u <= integral g^* M g / lambda.       (16)

This is the rank-two, one-complex-variable Hormander estimate. Weak solutions with smooth g are smooth, by subtracting a local Cauchy transform and using the holomorphic distribution lemma. This elementary argument is also the usual proof of the one-dimensional vector-bundle version (see Demailly, Complex Analytic and Differential Geometry, Chap. VIII, section 6; no deeper bundle theorem needed).

Let E be the Hilbert space of entire vector tuples with norm
       
       ||F||_E^2 = integral F^* G_+ F / (1+|z|^2) dA(z).
       
It is complete because on every compact set the weight is uniformly positive and bounded; local mean-value estimates imply local uniform convergence of norm-Cauchy entire tuples, whose limits lie in the Hilbert subspace. By (15) and the scalar mean-value inequality on the unit disk about z, every F in E satisfies
       
       log |dF(z)| <= r^rho h_d^*(arg z)+o(r^rho)+log ||F||_E
       
at infinity, with the harmless polynomial factors included in the little-o. Indeed the homogeneous weight varies by O(r^(rho-1)) in the disk and the little-o is uniform in angle there. This is the upper-indicator bound for every form d.

Call an angle good if it is inside a deficit component of some D_b, or inside the interior of the complement of the union of all D_a. Good angles are dense, since the boundary of the open union has empty interior. Fix a good angle theta and a nonzero form d. Let z_0=R exp(i theta), and choose a fixed vector v with d(v)!=0 as follows:
- If theta lies in D_b and d is not proportional to b, take v in ker b with d(v)!=0.
- If theta lies in D_b and d is proportional to b, take any v with d(v)!=0.
- In the interior of the no-deficit complement take any v with d(v)!=0.

For R sufficiently large the component containing theta, if any, is fully retained at every stage in the unit disk around z_0, and no other deficit label can occur there (including the convolution neighborhood). In the no-deficit case all nearby weights are hat U. In the first case above the correction Q_b vanishes on v, and h_d^*(theta)=H(theta); in the second case the weight for b is h_b, which is <=H. From (4), (10) and the formula (6) in all cases,
       
       v_R=exp(R^rho h_d^*(theta)) v
       satisfies sup_(|z-z_0|<=1) v_R^* G_+(z) v_R <= exp(o(R^rho)).  (17)

Here p>=0 only reduces the norm. This is the key local sharpness estimate, valid even when h_d^*(theta) is negative.

Choose a fixed smooth cutoff translated to z_0, supported in its unit disk and equal to one on the half disk; call it chi. Let g=(chi v_R)_(bar z). Apply (16) with metric M=G_+(|z-z_0|^2+epsilon)^(-1), epsilon>0. The scalar factor adds nonnegative curvature because log(|z-z_0|^2+epsilon) is subharmonic. Thus lambda=(1+|z|^2)^(-2) works by (13). On the annular support of g the extra weight is bounded, and (17) shows the right side of (16) is at most exp(o(R^rho)) (polynomial factors in R are negligible for rho>0), uniformly for 0<epsilon<=1. Take a weak limit as epsilon decreases to zero on compact sets, and for each fixed positive regularization parameter use weak lower semicontinuity of the corresponding norm followed by monotone convergence. Obtain a solution u of u_(bar z)=g with
       
       integral u^* G_+ u / |z-z_0|^2 <= exp(o(R^rho)).
       
The solution is holomorphic near z_0 (g is zero there), and the singular weight forces u(z_0)=0, since G_+ is positive smooth there. Hence F_R=chi v_R-u is entire and F_R(z_0)=v_R. The inequality |z-z_0|^2<=2(1+|z_0|^2)(1+|z|^2) and the local estimate for chi v_R show
       
                      ||F_R||_E <= exp(o(R^rho)).
       
Thus the evaluation functional F -> dF(R exp(i theta)) on E has operator norm at least exp(R^rho h_d^*(theta)-o(R^rho)) times |d(v)|. For any s<h_d^*(theta), the evaluation functionals multiplied by exp(-s R^rho) have unbounded norms along positive integer R. By uniform boundedness there exists a member of E whose indicator in direction theta is at least s. Together with the upper bound we have proved
       
       sup_(F in E) indicator_(dF)(theta)=h_d^*(theta)
       
for every nonzero d and every good theta.

## 7. Simultaneous exact attainment and completion

Individual sharp witnesses must be made simultaneous, since A may be uncountable. Use the complete metrizable space E' of all entire tuples of upper type T>max H and with all upper indicator constraints h_d^* in (2). Here are precise topology and attainment details.

The graph of (d,h_d^*) for d nonzero is a subset of the second-countable product V times the separable uniform space of continuous functions on the circle. Choose a countable dense graph and include the coordinate forms. Upper constraints for this countable subset imply all upper constraints: at each fixed angle the forms with scalar indicator <=s form a linear subspace by the maximum inequality, hence are closed in finite-dimensional V. Approximate a graph point uniformly and let s decrease to its bound. Give E' the global coordinate weighted sup seminorms with exp(-(T+1/nu)|z|^rho), and the countably many graph ray sup seminorms with exp(-(h_d^*(theta)+1/nu)r^rho) at a countable dense set of good angles and integer nu>=1. These characterize the upper constraints by the defining limsup and the standard continuity of finite-type nonzero indicators (the zero function has indicator minus infinity). Completeness follows from local uniform convergence and passage of the weighted Cauchy estimates to the limits. The Hilbert space E embeds into E' as a set, and multiplication by any polynomial preserves E'.

For each good angle in the chosen dense set let gamma(g) be the rho-indicator on that ray. For every d its universal upper supremum on E' is exactly h_d^*, by section 6. Whenever this supremum exceeds a threshold t, select a tuple with gamma(dF)>t. All its polynomial multiples z^k F are independent on projection modulo the subspace {g:gamma(g)<=t}, because every nonzero polynomial multiple of a nonzero entire function has its same indicator. Between thresholds s<t, evaluations at positive rational radii scaled by exp(-R r^rho) for s<R<t are continuous linear tests bounded on a fixed function of indicator <=s and unbounded on one of indicator >t.

Apply the simultaneous attainment lemma from geometric-reciprocal-agent14.md, section 2. For convenience recall its short proof. For a fixed ray and threshold t the low-supremum forms L_t={d:sup gamma(dF)<=t} form a linear subspace. Choose F whose map V -> scalar functions modulo {gamma<=t} has maximal rank. If its kernel strictly exceeds L_t, some extra kernel vector d has infinitely many independent witnesses modulo this growth subspace. One witness has d-projection outside the maximal-rank map's image. Perturbing F by a complex multiple of that witness increases rank, as the first nonzero wedge coefficient shows, contradiction. Thus there is a tuple with kernel exactly L_t. These threshold spaces have at most dim V strict jumps. For a rational s choose t>s before the next jump and take a complement W of L_s=L_t. The sets of tuples for which some unit d in W has all scaled evaluations bounded by integer C are closed by compactness of the unit sphere. They have empty interior: along a small perturbation by the tuple with kernel L_t, all nonzero W-projections have indicator >t except for finitely many perturbation parameters (the leading top wedge coefficient is nonzero). Baire excludes these bad sets for countably many s,C and rays. Adding a low L_s component cannot cancel high growth by the maximum inequality. Thus one tuple attains the exact supremum for all forms simultaneously at all selected angles. Equality extends to every angle by continuity, and no nonzero form is identically zero because its attained indicator is finite.

This gives (2). Each coordinate has finite type at order rho and its type is the maximum of its indicator. The latter is the standard uniform directional upper estimate for finite-order entire functions (or Phragmen-Lindelof on finitely many narrow sectors). A positive maximum implies exact order rho and normal type. If H is identically zero, two independent assigned forms force both coordinates to zero type. Conversely if H has positive maximum and every assigned coordinate form has positive maximum, (2) gives both coordinates normal type. A finite trigonometrically convex h with zero maximum must be identically zero by integration of h''+rho^2 h>=0. This proves the claimed exact caveat.

## 8. Scope, verification and novelty

This is a full ordinary n=2 sufficiency theorem for the maximum condition in the exact July 21, 2026 primary problem; the source reports order one known and proposes the general-order case. It supplies explicit existence rather than the earlier infinite dual optimization test, and includes the arbitrary-family and negative-data cases. It does not assert completely regular growth, nor a simplification of A41's general n criterion. The source remains on the author's open-problem list as found in the scoped searches; definitive priority and independent review remain required. The proof is written mathematical analysis (not Lean-formalized), with the weighted estimate proved from integration by parts and the finite-stage metric construction and curvature calculation made explicit. The important audit targets are (i) endpoint compatibility under convolution and the two transitions, (ii) the triangular normalized curvature calculation (12), (iii) construction of the single negligible-error metric for infinitely many intervals, and (iv) simultaneous Baire attainment. No new original count until appropriate review and reconciliation with the existing A41 candidate.
