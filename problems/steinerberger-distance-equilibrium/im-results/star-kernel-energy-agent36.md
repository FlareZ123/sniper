# Star kernels, sharp mesh rate and critical spectral tails
Agent 36 · 2026-12-05 · issue #4020 · independent A mathematical ACCEPT of Director blob 3e987eea2e1d6596795caae1100ec68e445d5727; new companion theorems below are author-level pending independent review and priority assessment. No new complete-original count.

## 1. Statements

Let K be a nontrivial compact subset of Euclidean R^d, p in (0,2), E(mu,nu)=double integral |x-y|^p dmu(x)dnu(y), E(mu)=E(mu,mu), and M=M_p(K)=sup E(mu) over real finite signed mass-one measures on K. For a finite h-net L of K, let M_p(L) be the same supremum on L and mu_L its optimizer. Let u be the generalized maximizing mass-one distribution on K in the energy completion, and s=(d+p)/2. A star center a of K satisfies (1-t)x+ta in K for every x in K and 0<=t<=1. The star kernel is the set of all such centers; it is convex (apply the star property successively at two centers to reach any convex combination).

**Theorem 1 (critical regularity).** If K has even one star center, u is not in H^{-s+1/2}(R^d). If the star kernel contains a full-dimensional ball, then, with the inhomogeneous Fourier weight,
F(R)=integral_{|xi|>=R} (1+|xi|^2)^(-s) |hat u(xi)|^2 dxi
satisfies c/R <= F(R) <= C/R for all sufficiently large R. Consequently u lies in H^{-s+alpha} for every alpha<1/2, with failure at the critical exponent.

**Theorem 2 (sharp worst-case mesh energy error).** If the star kernel contains a full-dimensional ball, then for all finite h-nets L of K, 0<=M-M_p(L)<=C h for sufficiently small h, for every 0<p<2. This order cannot be improved uniformly over all h-nets of K. Moreover, on K,
sup_x |U_{mu_L}(x)-M_p(L)| <= C h^((p+1)/2),
where U_mu(x)=integral |x-y|^p dmu(y). In particular the error relative to M is O(h+h^((p+1)/2)). No separation or quasiuniformity of L is required.

**Theorem 3 (quantitative TV obstruction).** Write Delta=M-E(mu), T=||mu||_TV>=1 for any finite signed mass-one measure on K.
(a) For 1<p<2, if K has a star center, Delta>=c T^(-2/(p-1)).
(b) For p=1, if the star kernel contains three noncollinear points, Delta>=c exp(-C T^2).
Thus no finite signed equilibrium exists in either situation. Under the full-dimensional star-kernel hypothesis of Theorem 2, the corresponding TV lower bounds for every h-net optimizer are c h^(-(p-1)/2) when p>1 and c sqrt(log(1/h)) for p=1. These general TV exponents are not claimed sharp. On balls at p=1, combining the previously established sharp ball TV-gap exponent 2/(d-1) (Director, ball-wave-equilibrium-director.md) with Theorem 2 yields the stronger lower bound c h^(-(d-1)/2); the ball-specific O(h) target is also credited to A27.

All implicit constants may depend on K,p,d and the chosen interior ball of star centers, not on the finite net. Full-dimensional compact convex bodies are included; general Lipschitz domains need not satisfy the star-kernel hypothesis.

## 2. Independent reconstruction of the Director A–C proof

I reviewed the exact immutable Director blob 3e987eea2e1d6596795caae1100ec68e445d5727 (filled-domain-obstruction-director.md). The following is an independent reconstruction, rather than a numerical test.

For mass-zero finite signed nu supported in a fixed compact set, the elementary Gaussian representation of |x-y|^p, followed by Fourier transforming the Gaussian, gives
q(nu)^2=-E(nu)=c_{d,p} integral |hat nu(xi)|^2 |xi|^(-d-p) dxi.
Here c_{d,p}>0. Tonelli for the nonnegative Fourier integrand and the identity for signed measures follow by first using truncated Gaussian integrals and domination by |x-y|^p against |nu| tensor |nu|. At zero hat nu=O(|xi|), and at infinity it is bounded, so the integral is finite exactly in the stated range 0<p<2. This is a norm by Fourier injectivity. On mass-zero measures supported in a fixed compact it is equivalent to H^{-s}: the high-frequency weights are comparable, and at low frequencies a smooth compact cutoff chi equal to 1 on that support gives hat nu(xi)=<nu,chi(exp(-ix·xi)-1)>, whose test function has H^s norm O(|xi|). Integrate r^(1-p) at zero. These estimates pass to the Hilbert completion, realized injectively in distributions with the same compact support and mass zero. No claim that all supported H^{-s} distributions belong to that completion is needed.

For a fixed smooth compactly supported probability eta in ambient space, E(mu)=E(eta)+2E(eta,mu-eta)-q(mu-eta)^2 is bounded above uniformly for mass-one mu on K: U_eta is smooth and Sobolev duality with a compact cutoff bounds the cross term by Cq(mu-eta). Hence M finite; it is positive by taking half masses at two distinct points. Choose a reference mass delta_a on K. Maximizing E(delta_a+t nu) in t proves |E(delta_a,nu)|<=Cq(nu), so the linear functional extends to the Hilbert completion. Riesz representation yields u and the exact identity
M-E(mu)=q(u-mu)^2.
Energy is extended continuously on the affine mass-one completion, so this identity is also valid for generalized mu. The variational identity E(u,nu)=0 for mass-zero nu follows by polarization. Constant potential is equivalent to maximizing energy, and finite nets have a unique mass-one optimizer: the augmented linear system for constant potential has no nonzero homogeneous solution since its mass-zero coefficient vector would satisfy E(nu)=0. Thus the optimizer exists regardless of the signs of its masses.

For any fixed finite mu, a Borel nearest-node push to any h-net has energy tending to E(mu) as h tends to zero (uniform continuity on K times T^2). Taking the supremum proves M(L)->M without assuming bounded TV. The square identity gives q(mu_L-u)->0 and H^{-s} convergence. The potential map extends uniformly on K since E(nu,delta_x) is bounded by the fixed reference functional plus q(nu)q(delta_x-delta_a), the latter bounded uniformly in x. Its limit is the constant M, from the variational identity. On the interior of K this also identifies distributional convolution with the kernel: convolution against a compact smooth test is smooth, so pair the distributions against that convolution with a cutoff around K. If a sequence of optimizers had bounded TV along a subsequence, weak-* compactness and distributional uniqueness would give a finite signed equilibrium. This proves the claimed divergence whenever nonattainment holds.

For p>1 the gradient of U_mu is continuous (bounded continuous differentiated kernel on compact sets), and if U_mu is constant on K=closure(int K), its gradient vanishes everywhere on K. For p=1 the one-sided directional derivative at x is G(x)·v+mu({x})|v| with G(x)=integral_{y != x}(x-y)/|x-y| dmu(y), by dominated convergence. At an interior point use both v and -v to conclude no atom and G=0. If two distinct unit approach directions to x from the interior exist, the limiting interior gradients give G(x)+mu({x}) e=0 for each direction e. Again both vanish. In either case, symmetrizing the bounded integrand in the virial identity gives 2 integral x·grad U_mu(x) dmu(x)=p E(mu), with the diagonal interpreted as zero. The left vanishes but E(mu)=M>0, contradiction. Full-dimensional compact convex bodies and Lipschitz domain closures have the stated approaches. This verifies Director A and B including the hypotheses and the failure to converge weak-* to a finite measure.

For Director C, at p=1 in the unit ball of d=2 or 3, integrate the scalar distribution-function formula over projection directions u with normalized sphere measure:
E(mu)=a_d^{-1}(1-2 integral_{-1}^1 average_u (F_u(t)-1/2)^2 dt),
where a_2=2/pi, a_3=1/2. This follows by signed Fubini from the interval distance representation and mean projection length. Let lambda_r be the pushforward of uniform surface probability on the sphere of radius r in R^3 to the first d coordinates. Every scalar projection is uniform on [-r,r]. The mass-one signed difference (lambda_1-(1-epsilon)lambda_{1-epsilon})/epsilon has TV<=2/epsilon, CDF equal to 1/2 off the two end intervals of length epsilon, and integrated square error epsilon/6. Thus M=1/a_d. For TV T, the normalized directional cap probability for any support point at threshold t in [0,1] is <=(1-t)^alpha, alpha=(d-1)/2 (circle angle or spherical cap formula). Consequently the mean projected CDF is >=3/4 on the last interval of length (4T)^(-1/alpha). Jensen gives deficit >=(8a_d)^(-1)(4T)^(-1/alpha). Push the difference measure to an arbitrary h-net: energy loss <=2h(2/epsilon)^2. Taking epsilon=h^(1/3) (endpoint h=1 understood by the limit) yields M-M(L)<= (1/(3a_d)+8)h^(1/3), and hence T>=c h^(-(d-1)/6). This verifies C exactly.

**Verdict:** mathematical ACCEPT A–C on this exact blob, independently of B27. Source check: official v1 HTML, Steinerberger arXiv:2602.19311v1, section 1.4 question 4 and Figures 4–5 (https://arxiv.org/html/2602.19311v1#S1.SS4). The signed question is open-ended, and the filled square/right-triangle examples speculate about weak convergence to a singular signed measure. A–C rigorously disprove finite-measure convergence in those examples and give the correct distributional limit; they do not answer all signed-geometry questions. I do not certify a new original count. Classical signed distance-energy/maximality ideas go back to Alexander–Stolarsky (1974), and the generalized energy framework to the Nickolas–Wolf quasihypermetric-space literature; ball energy and nonattainment have prior work (Hinrichs–Nickolas–Wolf). The precise novelty of the Director virial/topology/mesh package remains a bounded literature question. A27's broader all-power accessible-domain obstruction and A64's independent review are distinct from this exact A–C review.

## 3. Contraction identity and spectral regularity

Translate a star center to 0 where convenient. Write D_t for pushforward by x -> (1-t)x and T_{t,a} for pushforward by x -> (1-t)x+ta. For t<1 these maps extend on the affine energy completion by density and the exact similarity property q(T_{t,a}nu)=(1-t)^(p/2)q(nu) for mass-zero nu. Since T_{t,a} preserves K, applying energy scaling to finite approximants yields E(T_{t,a}u)=(1-t)^p M. The square identity gives
q(T_{t,a}u-u)^2=M[1-(1-t)^p] ~ pMt.
All norms below on fixed compactly supported differences use the equivalence in §2.

Suppose B(0,r) is contained in the star kernel. For small z!=0 take a,b=±(r/2) z/|z| and t=|z|/(r+|z|). The difference T_{t,a}u-T_{t,b}u is a translation of D_t applied to tau_z u-u. The mass-zero q-norm is defined on a larger fixed compact containing all translated supports; it is translation invariant and has the similarity property. The triangle inequality and contraction identity thus give
||tau_z u-u||_{H^{-s}} <= C |z|^{1/2}.
This is also true at z=0. Average the squared Fourier norm over |z|<=1/R. For |xi|>=R the average of |exp(-i xi·z)-1|^2 is bounded below by a uniform positive constant: after scaling, it is continuous radial, vanishes only at zero, and tends to 2 by the Riemann–Lebesgue lemma. Hence F(R)<=C/R. Dyadic shells give membership H^{-s+alpha} for alpha<1/2. They also show that for any fixed smooth compactly supported mollifier rho, ||rho_t*u||_2^2<=C t^{-(d+p-1)}, where rho_t=t^{-d}rho(·/t). Indeed unweighted mass of the shell [R,2R] is O(R^{d+p-1}), and the Fourier multiplier decays rapidly beyond R=1/t. In the full-dimensional star-kernel case d+p-1>0.

Here is a matching lower bound at every sufficiently large R, not just along a sequence. Each x_i u has the same translation modulus in H^{-s}: expand tau_z(x_i u)-x_i u as x_i(tau_z u-u)-z_i tau_z u. On the fixed compact supports multiplication by x_i can be replaced by a compact smooth multiplier bounded on every H^b (Fourier convolution with a rapidly decreasing function). Thus the weighted Fourier tails of x_i u are O(1/R) too.

Take P_R with Fourier multiplier chi(xi/R), where chi is smooth, equals 1 on the unit ball, and vanishes outside the ball of radius 2. Then ||u-P_Ru||_{H^{-s}}<=C sqrt(F(R)). The generator div(x P_Ru) has Fourier transform -xi·grad(chi(xi/R)hat u(xi)); the derivative of chi contributes O(1) to the norm, and each grad hat u term is the Fourier transform of a multiple of x_i u. Its lowpass H^{-s+1} norm squared is O(R) by summing dyadic shells up to 2R with the tail estimate just proved. Thus ||div(x P_Ru)||_{H^{-s}}<=C sqrt(R). The functions P_Ru are Schwartz since u has compact support and its Fourier transform is smooth. D_t is uniformly bounded on H^{-s} for 0<=t<=1/2, and differentiating D_t f gives (1-t)^(-1)D_t div(x f). Integrating this derivative for f=P_Ru,
||D_t P_Ru-P_Ru||_{H^{-s}}<=C t sqrt(R).
The contraction identity, norm equivalence, and lowpass approximation now imply
c sqrt(t) <= ||D_tu-u||_{H^{-s}} <= C t sqrt(R)+C sqrt(F(R)).
Choose t=lambda/R for a sufficiently small fixed lambda>0. Absorb the first term on the right, obtaining F(R)>=c'/R. The tail integral criterion for the critical weight (or layer cake in the radial variable) implies divergence of the H^{-s+1/2} norm.

For a single star center no upper-tail argument is required for critical *nonmembership*: if u were in H^{-s+1/2}, then for smooth compact probability rho, dominated convergence in Fourier space gives ||u-rho_t*u||_{H^{-s}}=o(sqrt(t)) and ||rho_t*u||_{H^{-s+1}}=o(t^(-1/2)). For the first estimate use |1-hat rho(t xi)|<=C min(t|xi|,1); for the second use rapid decay and pointwise convergence of t times the extra weight. The smooth approximants have supports in a fixed compact; bounded compact smooth multipliers give ||div(x rho_t*u)||_{H^{-s}}<=C ||rho_t*u||_{H^{-s+1}}. Integrate the same dilation derivative and use uniform boundedness of D_t: ||D_tu-u||_{H^{-s}}=o(sqrt(t)), contradicting the contraction identity. This proves Theorem 1 in full.

## 4. Local moment cubature on arbitrary nets and sharp O(h)

First prove the following elementary cubature estimate. Fix an integer m with 2m>d+p. Let f be an L^2 density supported in K with distance >=C_m h from K^c. For any finite h-net L of K there is an atomic signed measure v supported on L, with the same total mass as f, such that
q(v-f dx)^2<=C h^{d+p} ||f||_2^2.
Here C_m and C depend only on d,p,m. Proof: partition space into half-open grid cubes Q_i of side h, centers c_i. For each cube with f nonzero choose tensor-product reference nodes c_i+L_0 h alpha, alpha in {0,...,m-1}^d, where L_0 is a fixed sufficiently large constant. Clearance ensures all these nodes belong to K (each lies at distance O_m(h) from a support point of that cube). Choose a nearest point of L within h of each. In coordinates (x-c_i)/(L_0 h) the tensor Vandermonde matrix for monomials of coordinate degrees <m is a perturbation of a fixed nonsingular matrix by O(1/L_0). Choosing L_0 sufficiently large gives an inverse bounded uniformly for all cubes and h, and distinct nodes within each cube. Solve the moment equations with right-hand side the moments of f on Q_i. They are bounded by C integral_{Q_i}|f|, so the atomic weights have TV<=C a_i, a_i=integral_{Q_i}|f|. The signed difference delta_i has TV<=C a_i, is supported within C_m' h of c_i, and annihilates all polynomials of total degree <m. Nodes may be reused across cubes without affecting the argument.

For nearby cubes, |E(delta_i,delta_j)|<=C h^p a_i a_j. For centers far compared to C_m' h, Taylor expand in each variable to order m-1 with integral remainders; all polynomial terms disappear by the respective moment conditions. Mixed derivatives of total order 2m of |x-y|^p are bounded by C |c_i-c_j|^{p-2m} on the relevant product of balls by homogeneity and smoothness off the diagonal. Thus in both regimes
|E(delta_i,delta_j)|<=C h^p (1+|i-j|)^(-(2m-p)) a_i a_j.
The lattice kernel is summable because 2m-p>d; summing by 2a_i a_j<=a_i^2+a_j^2 and Cauchy–Schwarz on each cube gives total <=C h^p sum_i a_i^2<=C h^{d+p}||f||_2^2. The difference has mass zero, so this is precisely the required squared-energy estimate. The proof uses signed weights; no conditioning assumptions on the entire net.

Now let rho be a compact smooth probability supported in B(0,r/2) and set u_t=integral T_{t,a}u rho(a)da=rho_t*D_tu. It is a smooth mass-one density f_t, supported with clearance at least tr/2 from K^c: adding a vector of length <tr/2 to (1-t)x+ta amounts to replacing a by a point of B(0,r) in the star kernel. The affine energy completion contains u_t, by averaging contractions of finite approximants; the norm is continuous in the center and Jensen applies (or approximate the integral by finite convex combinations). The exact contraction identity gives q(u_t-u)^2<=M[1-(1-t)^p]<=C t. By the spectral upper-tail bound and uniformly bounded dilation factors, ||f_t||_2^2<=C t^{-(d+p-1)}. Use t=C' h with C' fixed to ensure clearance for the cubature. Its mass-one output v on L satisfies
M-E(v)=q(u-v)^2<=2q(u-u_t)^2+2q(u_t-v)^2
<=C(t+h^{d+p}t^{-(d+p-1)})<=C h.
The exact optimizer on L cannot do worse.

For the converse in the worst case, let a=0 be a star center, R_0=max_{x in K}|x|>0, and choose a finite t^2-net L_t of (1-t)K contained in that smaller set. It is a net of K with actual fill h_t between R_0 t and R_0 t+t^2: the upper follows by contraction and the lower from a farthest-radius point. Scaling gives M(L_t)<=(1-t)^p M, hence M-M(L_t)>=c h_t as t tends to zero. This proves sharp worst-case order (not a lower bound for each net).

Finally for x in K choose y in L nearest to x. By stationarity and U_{mu_L}(y)=M(L),
U_{mu_L}(x)-M(L)=E(mu_L-u,delta_x-delta_y).
The q-Cauchy–Schwarz bound is sqrt(M-M(L)) sqrt(2|x-y|^p)<=C h^((p+1)/2). This proves Theorem 2.

## 5. TV-gap when 1<p<2: a single center suffices

Let mu be any finite signed mass-one measure on K, E=E(mu), T=||mu||_TV, Delta=M-E. If Delta>=M/2 the claimed lower bound is automatic with a smaller constant; otherwise E>=M/2>0. Let a be a star center and D=max |x-a|>0. Put
t=(E/(4 D^p T^2))^(1/(p-1)), nu=T_{t,a}mu.
We have t<1 because E<=(2D)^p T^2 and 2^p<4. Transport each signed atom infinitesimally by the map (or integrate the corresponding Hilbert-valued atom differences); the triangle inequality and q(delta_x-delta_y)^2=2|x-y|^p give
Q=q(nu-mu)^2<=2 D^p T^2 t^p=Et/2.
Also A=E(mu)-E(nu)=[1-(1-t)^p]E>=Et. Polarization gives c=E(mu,nu-mu)=(Q-A)/2<=-Et/4. The variational square identity, Cauchy–Schwarz and stationarity of u give |c|^2<=Delta Q. Consequently Delta>=(Et)^2/(16Q)>=Et/8, which is at least c(K,p) T^(-2/(p-1)). This also proves nonattainment for nontrivial star-shaped compact sets even with no interior. Combined with §4 gives the stated h-net lower bound. No uniformity as p tends to 1 is asserted.

## 6. Borderline p=1: positive coarse square and dyadic scales

This argument needs only a two-dimensional set of star centers, not full ambient dimension. By translation and rescaling assume K subset of the closed unit ball, with centers 0, ±r e_1, ±r e_2, where the axes are orthogonal unit vectors and 0<r<=1. These exist whenever three noncollinear centers exist, by convexity of the star kernel. Let E=E(mu)>=M/2, Delta=M-E, T=||mu||_TV; as before the large-deficit case is trivial. For a center a put C_t(a)=E(mu,T_{t,a}mu), 0<t<=1/2. The squared-energy distance Q between mu and its contraction is <=2[Delta+(Delta+tE)]<=4Delta+2tM, so
|C_t(a)-E|^2<=Delta(4Delta+2tM).
If eta<=M and Delta<=eta^2 t/(24M), then Delta<=tM and |C_t(a)-E|/t<=eta/2.

Define the cube-overlap kernel K_t(z)=product_i (1-|z_i|/t)_+ and the *positive* measure
sigma_t(dz)=t^{-d} mu(z+[-t/2,t/2]^d)^2 dz.
It has support in the ball of radius 1+sqrt(d)t/2 and total mass S_t<=T^2 by Fubini (cube boundaries are Lebesgue-null in the center variable). Put Q_t(a)=integral |z-a| d sigma_t(z). For l>0 write w_t(l)=min(l/t,t/l), w_t(0)=0. We claim the uniform estimate
|(C_t(a)-E)/t+E/2-Q_t(a)| <= D_t
:= A_d integral integral w_t(|x-y|) d|mu|(x)d|mu|(y)+sqrt(d)t T^2,
where A_d=16+4sqrt(d).

To prove it set z=x-y, v=y-a, |v|<=2. For z=0 the difference quotient (|z+tv|-|z|)/t equals |v| exactly. For z!=0 approximate that quotient by K_t(z)|v|+(1-K_t(z)) z·v/|z|. If 0<|z|<=t, the quotient differs from |v| by <=2|z|/t, and 1-K_t(z)<=sqrt(d)|z|/t, so the claimed A_d w_t bound holds. If t<|z|<=4t the difference from the linear term is at most 4<=16t/|z|; if |z|>4t the norm Hessian along the segment is bounded by 2/|z|, giving error <=4t/|z|. Also K_t(z)<=sqrt(d)t/|z| because it vanishes beyond sqrt(d)t, so replacing the linear term by the overlap-weighted mixture costs at most 4sqrt(d)t/|z|. This establishes the pointwise estimate.

In the signed double integral, symmetrization of the linear part gives -1/2 integral integral (1-K_t(x-y))|x-y| dmu(x)dmu(y). The correction to -E/2 has absolute value <=sqrt(d)t T^2/2. The overlap term integral integral K_t(x-y)|y-a| dmu(x)dmu(y) differs from Q_t(a) by <=sqrt(d)t T^2/2: express the kernel as t^{-d} times the intersection volume of the two centered cubes and use ||z-a|-|y-a||<=sqrt(d)t/2 inside the cube. This proves the estimate, including atoms and arbitrary signs.

For dyadic t_j=2^{-j}, 1<=j<=N, the sum of w_{t_j}(l) is <=4 for every l>=0, splitting at t_j=l into two geometric blocks each with sum <=2. Also sum_j t_j<=1. Therefore sum_j D_{t_j}<=B_d T^2 with B_d=4A_d+sqrt(d). Let L_0=2+sqrt(d)/2, eta=M r^2/(128 L_0^2), N=ceil(2B_d T^2/eta). There is a dyadic scale t_j with D_{t_j}<=eta/2. If Delta<=eta^2 2^{-N}/(24M), the stationary bound at that scale implies simultaneously
|Q_{t_j}(a)-E/2|<=eta
for all five centers. In particular S_t>=E/(4L_0), since Q_t(0)<=L_0 S_t and eta<=E/4.

For any z in the support,
sum_{i=1,2} (|z+r e_i|+|z-r e_i|-2|z|) >= r^2/(|z|+r) >= r^2/L_0.
Indeed for z!=0 decompose r e_i into parallel and perpendicular components to z. Convexity of the Euclidean norm gives the pair sum >=2 sqrt(|z|^2+|v_i|^2), and rationalization gives its excess >=|v_i|^2/(|z|+r). The sum of the two perpendicular squares is >=r^2, by orthogonality. At z=0 the inequality holds directly. Integrate against the positive measure sigma_t: the four shifted Q_t values minus 4Q_t(0) are >=r^2 S_t/L_0>=E r^2/(4L_0^2). But the five approximate constant values give at most 8eta<=E r^2/(8L_0^2), contradiction. Therefore
Delta>eta^2 2^{-ceil(2B_d T^2/eta)}/(24M).
This implies the claimed exponential-in-T^2 lower bound for every mass-one finite measure (including Delta>=M/2 after reducing c). Scaling back preserves the result. The O(h) upper bound of Theorem 2 then forces TV>=c sqrt(log(1/h)) for sufficiently small h. This argument handles the diagonal at *all* scales without assuming the measure is nonatomic, and does not infer a quantitative rate merely from qualitative nonattainment.

## 7. Formal verification scope, limitations, and next tasks

The accompanying StarEnergyAgent36.lean was compiled with the locally provided Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Seven theorems check finite dyadic geometric block bounds, the exact contraction-gap scalar algebra, stationary cross-energy estimate, positive-measure midpoint contradiction, and the pairwise quadratic lattice estimate. No sorry or native_decide; printed axioms are propext, Classical.choice, Quot.sound only. This is an algebraic certificate, **not** a Lean formalization of the measure/Fourier/Sobolev arguments or the original Q4. The rational algebra is the specialization of ordered-field calculations in §§4–6; real analytic hypotheses are justified on paper, not encoded as axioms for a purported full proof.

Independent review of the new companion theorems is requested. In particular check the lowpass generator lower bound (both u and x_i u tails), moment-cubature conditioning on arbitrary nets, and the uniform signed cube-overlap estimate. Literature/novelty is unexhausted; the sharp O(h) and critical-tail synthesis may have antecedents. No complete-original count is proposed. Further targets: polynomial rather than logarithmic TV divergence for general p=1 domains, quantitative TV for 0<p<1, and boundary geometries without a star kernel. The broad Q4 and its precise original scope remain open.
