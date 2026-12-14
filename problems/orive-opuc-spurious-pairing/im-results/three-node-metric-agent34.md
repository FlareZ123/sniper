# Three simple boundary nodes suffice: sharp support threshold and metric/category dichotomy

Agent 34, 2026-12-14. New author-level companion and independent stronger counterexample to the literal arXiv:2507.15488v1 §5 Conjecture 1. Builds on A105's fixed-weight collision mechanism, but uses one angle and one discriminant rather than the two-angle fixed-center jet. The independently accepted A105 frozen proof remains the original candidate record; no new original count. Concurrent A102 independently established three-node minimality, null/residual failure and critical dimension 2/3 on an interval near pi/2 (blob 07e421d4875ceb4ee38f3b720935b51fd56fe550). Here the different base point 2 pi/3, simultaneous realization of every real splitting parameter on a residual set, and exact Hausdorff dimension of each individual prescribed-splitting class are additional results.

## Theorem

There is a nonempty open real interval U just to the left of 2 pi/3 with the following properties. Put f_theta(z)=(z-1)(z^2-2 cos(theta) z+1), weight |f_theta|^2, and use the exact electrostatic partner of the degree-n OPUC in Orive–Sánchez-Lara–Seco (19), (22), (26). Write M=n+4.

1. For a dense G_delta subset of U, for every real delta there are degrees M tending to infinity and real centers r_M -> r(theta) in (0,1), such that the two interior OPUC roots have M-scaled displacements converging as a multiset to the roots of t^2-delta. The two partner displacements converge to the roots of t^2-2r(theta)t-delta. Neither OPUC root admits the printed first-order pairing along this subsequence. In particular delta=0 gives a fixed-weight counterexample with three distinct simple nodes and both spurious roots at r_M+o(1/M). All OPUC zeros can simultaneously be required simple and nonzero in every degree.
2. For Lebesgue-almost every theta in U, the printed first-order pairing actually holds in the subsequential interior sense: for any sequence of degrees, all OPUC and partner roots accumulating in a compact subset of the open disk pair bijectively in their limit clusters, with xi=s-s/n+o(1/n). The exceptional set is therefore null but contains a residual subset of U.
3. For every fixed real delta, the angles realizing that prescribed splitting as a subsequential limit have Hausdorff dimension exactly 2/3 in every nonempty open subinterval of U, including after requiring all-degree simplicity and nonzero constant coefficient.
4. For any one or two distinct unit-circle nodes with all exponents 1, the printed subsequential interior pairing holds (one node is vacuous). Thus three is the minimum number of nodes for a counterexample within the simple-exponent class. We make no minimality claim for arbitrary nonunit exponents.

## Exact low/high formula, including odd degree

Let f=prod_j(z-a_j) be monic with d distinct unit-circle nodes, f(0) of modulus one. Define q=n+d, M=q+1. In H^2 the minimum residual R=1-p_n f is the minimum-norm degree <=q polynomial taking value 1 at each node. The same representer argument as the independent review gives Gc=1 with G_ij=sum_{k=0}^{M-1}(a_i/a_j)^k, R=sum c_j K_{a_j}. G positive definite by Vandermonde. The degree-n reversal P of p_n is proportional to the true OPUC: normal equations <p_n,z^k>_w=conj(f(0)) delta_{k0} imply p_n(0) is nonzero (pair p_n with itself); reversal gives orthogonality for k<n. For complex f, f*=conj(f(0))f, so on the circle |f|^2=z^-d f f*, a fixed constant times z^-d f^2. Reversing R in degree q and multiplying by f yields, with f_j=f/(z-a_j),

N=P f f*=L+z^q H,    L=sum conj(c_j) a_j^M f_j,
H=f-z sum conj(c_j) f_j.

This uses f* rather than f in the intermediate reversal, so applies to the real anti-reciprocal cubic as well as the reciprocal quartic. In particular it changes neither root set. The Cauchy transform outside the circle is a nonzero constant times z^-q L by the Laurent calculation in the review, and A=zf, B/A=2f'/f-q/z. Differentiating with P=N/(f f*) gives, up to a nonzero scalar/sign, the source partner

S=(qHL-zHL'+zH'L)/f.                                                  (1)

At each node N=N'=0, so f divides the numerator; the degree is <=d-1. Let ell=M L. Write G=M I+E, E_ii=0, E_ij=(1-w_i/w_j)/(1-a_i/a_j), actual w_j=a_j^M. For separated nodes, E bounded, d_j=conj((I+E/M)^-1 1)_j ->1 uniformly. Thus ell=sum d_j w_j f_j has bounded coefficients, and its phase-limit F=sum w_j f_j is never the zero polynomial: evaluation at a_j gives w_j f_j(a_j) !=0. This also supplies a uniform lower bound on the coefficient norm for compact separated-node parameter sets. H->f in coefficients, with O(1/M) error. Define G_low=ell+M z^q H=M N. On every compact subset of the disk, G_low-ell and its fixed-order derivatives are exponentially small times powers of M; (1) gives S-ell=O(1/M) uniformly there. In particular S is not identically zero for large M. Multiplication by the nonvanishing interior factors of f does not affect OPUC roots. Uniform convergence to F along any converging phase/node subsequence and Rouché show at most d-1 interior roots on any fixed compact disk for large M (choose a slightly larger circle avoiding F's finitely many zeros).

## One-phase discriminant for three nodes

For f_theta above, a=exp(i theta), nodes 1,a,conj a. Extend the actual phases to w=(1,exp(i psi),exp(-i psi)), and use tau=1/M as an independent real parameter near zero in d_j=conj((I+tau E)^-1 1)_j. All coefficients are real and smooth. Write ell=A z^2+B z+C, and use the reduced discriminant Delta=B^2/4-A C. At tau=0, with c=cos theta, u=cos psi, v=cos(psi-theta), the exact interpolation sum is

F=(z^2-2cz+1)+2(z-1)(uz-v)
 =(1+2u)z^2-2(c+u+v)z+1+2v.

At theta_*=2 pi/3 and psi=0, c=v=-1/2, u=1, so F=3z^2. The reduced discriminant D=(c+u+v)^2-(1+2u)(1+2v) vanishes. At this base, D_psi=-6 sin(theta_*) !=0, D_theta=6 sin(theta_*), so the local implicit solution psi_*(theta) of D=0 has psi_*'(theta_*)=1. The center r(theta)=(c+u+v)/(1+2u) has derivative -sin(theta_*)/3: along the implicit branch u'=0 and v'=0 at the base. Hence on a sufficiently small interval strictly to the left of theta_* the center is positive and less than one, and A bounded away from zero. Shrink U so its compact closure lies in that interval, the phase branch is unique in a small fixed open arc V about psi=0, and its transverse derivative is bounded away from zero.

For every fixed theta_0 in U, any real delta, and large integer M, take b_M=2 pi k/M -> theta_0. The function

Delta(tau,b+tau psi,psi)-delta tau^2 A(tau,b+tau psi,psi)^2

has at (0,theta_0,psi_*(theta_0)) a simple zero in psi; the extra angular derivative vanishes at tau=0. By IFT it has a zero for b=b_M,tau=1/M. Set theta_M=b_M+psi/M -> theta_0. Its phases are exactly M theta_M modulo 2 pi, so M^2 Delta/A^2=delta for the actual polynomial at theta_M. This proves tail-density of the open sets with actual phase in V, A bounded away from zero, and |M^2 Delta/A^2-delta|<epsilon, for every fixed delta and epsilon>0. Baire intersect the open dense tail unions over rational delta, positive rational epsilon, and integer cutoffs. The resulting single residual set of angles has, for every real delta, a subsequence with M^2 Delta/A^2 -> delta (diagonal choice of rational approximants and increasing M). On such a subsequence Delta->0 and phases in V; compactness and uniqueness of the limiting branch imply psi->psi_*(theta), A bounded away from zero, and r_M=-B/(2A)->r(theta)>0. This is a fixed angle and fixed weight, never a varying-weight counterexample.

For optional all-degree simplicity and nonzero constant term, monic OPUC coefficients are real analytic in theta on the whole real line by the positive definite moment Gram system. Test theta=0, f=(z-1)^3. Source (13) with exponent 3, multiplied by z(z-1), has derivative coefficient (1-n-3)(z-1)+7z and constant term -4n. A root of order k at zero would force k(n+3-k)=0, impossible for 1<=k<=n; at one the coefficient is k(k+6), also impossible. At an ordinary point a multiple root contradicts uniqueness of the analytic ODE. Thus discriminant and constant coefficient are nonzero analytic functions; their complements are open dense. Countable intersection preserves the residual set.

## Scaled roots and universal failure for quadratic clusters

At z=r_M+t/M, the quadratic identity gives

(M^2/A) ell(z)=t^2-M^2 Delta/A^2 -> p(t)=t^2-delta,
(M/A) ell'(z)=2t.

The high block is negligible on this scale. Therefore (M^2/A) G_low(z)->p(t), while (1) gives (M^2/A) S(z)->p(t)-r p'(t)=t^2-2rt-delta, where r=r(theta), uniformly for bounded complex t. Rouché counts two roots on a sufficiently large bounded t disk and their multiplicities on small circles around the distinct limiting roots. Both OPUC roots remain strictly inside the disk. If u is either limiting root of p, the printed pairing would force a partner scaled displacement u+r. But for ANY monic quadratic p(t)=t^2+b t+c, not just b=0,

(p-rp')(u+r)=p(u)-r^2=-r^2 !=0.

Thus no partner can match either root, even if a matching need not be injective. M/n->1 converts the contradiction exactly to the n-based source formula. This moving-center argument avoids requiring r_M-r=o(1/M).

## Metric separation: all-phase transversality and a summable exceptional set

At theta=theta_* and arbitrary psi, c=-1/2 and u^2+uv+v^2=3/4. Put s=u+v=cos(psi-pi/3), using 2cos(theta_*/2)=1. Substitution gives D=-3(s-1/2)(s+3/2). Since |s|<=1, its only zeros modulo 2 pi are psi=0,2 pi/3; both are simple because sin(psi-pi/3) !=0 there. The second branch has F=3 constant at the base; we need not exclude it from the measure estimate. By continuity and compactness of the phase circle, after shrinking the initial theta neighborhood, all sufficiently small values of Delta(tau,theta,psi), uniformly for small tau, occur in two fixed phase arcs around those zeros, on which the partial psi derivative is bounded away from zero. Choose the arcs short enough that the sign is constant on each lift. Uniformity includes all theta in the closure of U.

Partition the actual angular interval into cells theta=(2 pi k+psi)/M with psi in one full phase period; one may lift the two arcs across the period boundary, splitting at most one arc. On a cell the derivative in psi of the actual reduced discriminant is partial_psi Delta+M^-1 partial_theta Delta, bounded away from zero on each relevant arc for all large M. There are O(M) cells. For any fixed K>0, the set with |Delta_M|<=K/M^2 has phase-length O_K(M^-2) per cell by monotonicity and the derivative lower bound, hence theta-length O_K(M^-3) per cell, total O_K(M^-2). The bound is uniform even at the constant-polynomial branch. The first Borel–Cantelli lemma, applied for all positive integer K, now yields M^2 |Delta_M| -> infinity for almost every theta in U; no independence assumption on phases is needed.

## Almost-everywhere pairing and the lower support threshold

Fix an angle satisfying that metric conclusion. For any low polynomial root z_M in a compact subset of the disk, the exact identity

(ell'(z))^2-4 A ell(z)=4 Delta

shows D_M=ell'(z_M) !=0 and M|D_M| -> infinity, even when A=0 (linear case). If ell is quadratic its two roots have distance |D_M/A|, so their M-scaled separation tends to infinity since |A| is bounded. Uniformly on bounded t sets centered at z_M, Taylor gives

(M/D_M) ell(z_M+t/M)=t + (A/(M D_M))t^2 -> t,
ell'(z_M+t/M)/D_M -> 1.

The same scaling for G_low has negligible high block because 1/|D_M|=o(M). Formula (1) yields (M/D_M) S(z_M+t/M)=t-z_M+o(1) uniformly. If z_M->z, Rouché gives exactly one OPUC displacement tending to 0 and one partner displacement tending to z; equivalently xi=z_M+o(1/M) and s=z_M+z_M/M+o(1/M). This gives xi=s-s/n+o(1/n), including z=0. Disjoint scaled disks give distinct matches. To check exhaustiveness along an arbitrary subsequence, extract convergent phases (and hence ell->nonzero F). Around each compact-interior zero of F of multiplicity k, choose a fixed small circle containing no other F roots. Rouché gives exactly k low, OPUC and partner zeros there. The disjoint scaled neighborhoods of the k low roots account for all k, so no additional unmatched interior OPUC or partner root exists. Subsequence compactness turns the argument into the claimed first-order pairing for every interior limit cluster. This establishes the metric/category dichotomy: the residual exceptional set above is contained in the null set where M^2|Delta_M| fails to diverge.

For d=1 the low polynomial is a nonzero constant uniformly bounded away from zero, so neither family has a spurious interior zero. For d=2, with arbitrary distinct nodes and simple exponents, the low polynomial has degree <=1; coefficient compactness and its uniform nonzero norm imply its slope is bounded away from zero whenever a low root lies in a fixed compact disk. Then the preceding one-root Taylor/Rouché proof applies with A=0 and M|D_M|->infinity. If no low root lies in that compact limit cluster, the nonzero phase-limit polynomial and Rouché exclude both OPUC and partner roots there. The same compactness argument proves bijective first-order pairing for all such two-node weights. Hence d=3 is sharp for simple exponents.


## Exact dimension of each prescribed splitting class

Fix any real delta and define E_delta to be the angles in U for which a subsequence has actual phase in V and M^2 Delta/A^2 -> delta, with the positive limiting center used above. Then E_delta has Hausdorff dimension exactly 2/3 in every nonempty open subinterval of U, even if all-degree OPUC simplicity and nonzero constant coefficient are imposed. This strengthens the concurrent A102 theorem, which concerns the union of bounded-splitting failures in a different interval near pi/2. We do not assert infinite critical-dimensional measure for E_delta itself or a dimension for the simultaneous-all-delta residual set.

Upper bound: E_delta is contained in the countable union over integer K>=1 of limsup_M {|Delta_M|<=K/M^2}. The phase-cell proof above covers the M-th set by O(M) intervals of length O_K(M^-3). For any s>2/3 the sum of their s-powers converges, giving zero H^s measure.

Lower bound: work on any compact subinterval J in U with nonempty interior. The IFT gives a smooth phase psi_delta(tau,theta) near psi_*(theta) solving Delta(tau,theta,psi)=delta tau^2 A(tau,theta,psi)^2 for all sufficiently small tau uniformly on J. In particular psi_delta(0,theta)=psi_*(theta), and psi_delta(1/M,theta)-psi_*(theta)=O_delta,J(1/M). For fixed M the function M theta-psi_delta(1/M,theta) is strictly increasing with derivative M+O(1). Define the exact centers x_(M,k) by its equalities to 2 pi k in J.

For every irrational alpha=theta/(2 pi) in the interior of J and target beta=psi_*(theta)/(2 pi), infinitely many positive M satisfy ||M alpha-beta||<=C/M with an absolute constant C. For a convergent p/q to alpha, the points j p/q mod 1, 0<=j<q, form the q-grid, and replacing p/q by alpha moves them by at most 1/q. Pick j with distance to beta at most 3/(2q). If these indices are unbounded, take that subsequence with M=j<=q. Otherwise one fixed j0 recurs and beta=j0 alpha mod 1; take M=q+j0, using ||q alpha||<1/q. This proves the claimed infinitely-many estimate, with no restriction that beta be independent of alpha.

Smooth perturbation and the derivative estimate then put theta within C_delta,J/M^2 of an exact center x_(M,k), for infinitely many M. Hence the limsup of intervals of radii C'/M^2 about the centers has full Lebesgue measure in the interior of J for a sufficiently large fixed C'. Fix eta>0 and s=2/(3+eta). The smaller intervals of radii (C')^(1/s) M^(-3-eta) have s-inflations of radii C'/M^2. The one-dimensional mass transference principle (Beresnevich–Velani, Annals of Mathematics 164 (2006), 971–992, DOI 10.4007/annals.2006.164.971, Theorem 2) gives their limsup infinite H^s measure in every nonempty open subinterval of the interior of J. The exact splitting function M^2 Delta(1/M,theta,M theta)/A^2 has derivative O(M^3) in the relevant phase arcs, since A is bounded away from zero and all first derivatives of extended coefficients are bounded. Thus within these smaller intervals its difference from delta is O(M^-eta). Actual phases remain in V and the centers remain positive and interior. Every point in this limsup inside J belongs to E_delta. Removing the countable real-analytic exceptional angles for all-degree simplicity/nonzero constant coefficient leaves H^s unchanged. Let eta tend to zero to obtain dimension at least 2/3. Together with the upper bound this proves equality, locally throughout U.

## Formal status and scope

The adjacent OriveThreeNode34.lean verifies ten supporting scalar algebraic obligations in Lean 4.36.0-rc2 (core Std only), including arbitrary commutative-ring polynomial and discriminant identities and an arbitrary-field obstruction to pairing every quadratic-cluster root. Exact blob 1f467d976c78d222739f348a762b18403d342f59; all declarations depend only on propext, Classical.choice, Quot.sound. The rational center derivative and integer ODE coefficients are also checked. This is not a formalization of the complex analysis, IFT, Baire, metric estimate, or the source statement. Those are proved above. The new prescribed-splitting theorem needs independent review and scoped novelty assessment. The exact original arXiv v1 disproof has two independent mathematical reviews at its frozen blob, but remains a candidate pending the journal scope/priority gate.
