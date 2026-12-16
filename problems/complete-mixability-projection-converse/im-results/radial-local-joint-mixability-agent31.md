# Local joint mixability on arbitrary common compact radial laws

Agent31, 2026-12-04. Companion to Wang OP6; the unconditional original is already internally verified negative, and no new original count is claimed. This extends the weighted spherical local classification to variable radii, including arbitrary atomic or singular radial laws. Independent review and wider priority pending.

**Theorem.** Let d>=2, n>=3, and let mu be any probability on a compact interval [a,b] with 0<a<=b<infinity. Write sigma for normalized sphere measure. Consider arbitrary heterogeneous laws of V_i=R_i X_i in R^d specified by the common radial law mu and conditional angular probability densities f_i(r,x) relative to sigma. There is epsilon>0 such that, if every f_i is within epsilon of 1 in essential sup norm relative to mu times sigma, these laws are jointly mixable, with total sum T=sum E V_i, in each of the following cases:

* d>=3, n>=3, or d=2, n>=5: epsilon may be chosen depending only on d,n,a,b, uniformly over mu.
* d=2,n=4: the conclusion holds for every non-point-mass mu, with epsilon allowed to depend on mu. For a point mass it fails for arbitrarily small centered angular perturbations.

In particular, for a common nondegenerate radial law, planar index four becomes locally robust even though a single circle is not. No symmetry, centering or equality of the angular densities is required. The radial law may be discrete with only two atoms at arbitrarily separated positive radii.

The proof uses the earlier [weighted spherical local classification](weighted-spherical-local-classification-agent31.md), exact blob 73c98f29a32254f39360cd5285f11413a6b5d6d5: for any compact set of admissible positive weights its angular tolerance is uniform. Admissibility means strict polygon inequality and d>=3,n>=3, or d=2,n>=5, or d=2,n=4 with unequal weights. Normalize weights by their sum when applying that theorem. The new ingredient is a radial incidence coupling with an invertible conditional-mean correction, plus a separated two-radius active component for the planar four case.

## 1. Conditional-mean correction lemma

Let L be an exchangeable coupling of n radial variables on [a,b] with common marginal nu. Assume its weight tuples belong almost surely to a compact admissible set K. Write P h(r)=E[h(R_j)|R_i=r] for i!=j; exchangeability makes this independent of the ordered distinct indices and stationary for nu. Suppose I-P admits a bounded right inverse on the nu-mean-zero subspace of L-infinity(nu). In both constructions below the inverse is explicit. For any heterogeneous conditional densities f_i(r,x) uniformly close to 1, their vector laws with radial marginal nu are jointly mixable.

Proof. Define A_i(r)=r int x f_i(r,x) d sigma(x), bar A_i=int A_i d nu, T=sum bar A_i, and g_i(r)=A_i(r)-T/n. If ||f_i-1||_infty<=e then ||A_i||_infty<=b e, |T|<=n b e, and ||g_i||_infty<=2 b e. All operator calculations are componentwise in R^d.

Seek bounded functions h_i(r) such that, with H=(1/n)sum_j h_j(R_j),

    E[h_i(R_i)-H | R_i=r] = g_i(r).

The operator on h is L_0=((n-1)I-C)/n, where C has off-diagonal entries P. Its constant-in-r slot vectors of sum zero are fixed. Its common-slot, nu-centered subspace has operator (n-1)(I-P)/n; its slot-sum-zero, nu-centered subspace has operator ((n-1)I+P)/n. The latter is invertible by the geometric series for -P/(n-1), since n>=3 and P has sup norm at most one. Since sum_i int g_i d nu=0, decompose g into its constant-in-r part (sum zero), then its common-slot centered part (slot average of the centered parts), then the remaining centered slot-sum-zero part. Invert on each of these three subspaces; the assumed inverse gives ||h_i||_infty<=C b e with C depending only on n and the norm of the inverse. Explicitly one may choose the right inverse on the common-slot subspace to take values of mean zero, by subtracting its mean if necessary.

Set Y_i(R)=T/n+h_i(R_i)-H. Then sum_i Y_i=T pointwise and E[Y_i|R_i]=A_i(R_i). Conditional on the entire radius tuple R, use angular target densities

    F_i(R,x)=f_i(R_i,x)+ d (Y_i(R)-A_i(R_i)) dot x / R_i.

The sphere identities int x d sigma=0 and int xx^t d sigma=I_d/d give unit mass and weighted angular mean exactly Y_i(R). The conditional expectation of F_i(R,x) given R_i is f_i(R_i,x), by the mean correction and Fubini. The sup norm of F_i-1 is at most e + (d/a) (|T|/n+2 max ||h_j||_infty+b e), which tends uniformly to zero with e. For e small the densities are nonnegative and fall within the uniform angular tolerance for K. The weighted spherical theorem supplies a conditional angular coupling with sum_i R_i X_i=T.

For rigor this last step needs no exact measurable-choice assertion. Take measurable versions of all functions (on the compact radial Borel space), ignoring or redefining on null sets. Fix a countable dense family Q_j in the compact weak space of probability measures on (S^(d-1))^n. For each radius tuple R define

    D(R,Q)=sum_i d_BL((pi_i)_*Q, F_i(R,.) sigma)
           + int |sum_i R_i x_i-T|^2 dQ(x),

where d_BL is any bounded-Lipschitz metric inducing weak convergence (use a countable dense set of bounded Lipschitz tests in the defining supremum). This is Borel in R and continuous in Q, and has minimum zero at almost every R. For each k choose the first j with D(R,Q_j)<1/k (arbitrary choice on the null exceptional set). This is a Borel approximate choice. Integrate the resulting Q_j against L to get a coupling on compact ([a,b] times S^(d-1))^n. Each radius-angular marginal converges weakly to nu(dr) f_i(r,x) sigma(dx): for a continuous test depending on both variables, approximate it uniformly by finite sums of products of continuous radial functions and Lipschitz angular functions, using Stone-Weierstrass and density of Lipschitz tests. The marginal angular error for each such term tends uniformly to zero. The squared sum error is <=1/k in expectation. Take a weakly convergent subsequence; the weighted sum is continuous on the compact product, hence the limit is an exact joint mix with the desired marginals. This proves the lemma.

## 2. Arbitrary common radial law: exact lazy-refresh kernel

Draw independent U,V with law mu and put M=max(U,V), m=min(U,V). In an active radius packet take n-1 copies of M and one of m, uniformly permuted. Its common radius marginal nu_A is ((n-1)law(M)+law(m))/n. Since law(M)+law(m)=2mu as measures, nu_A<=2(n-1)mu/n, including at atoms.

Use this packet with probability 1/2. With the remaining probability use a diagonal packet (R,...,R) with R of law mu_D=2mu-nu_A, a nonnegative probability. The resulting exchangeable radius coupling has exact marginal mu. Every weight tuple is admissible in the first case of the theorem: the largest weight is repeated at least twice and at least one other positive weight remains. The set consisting of all permutations of (M,...,M,m), a<=m<=M<=b, is compact and has strict polygon gap >=a. In the indicated dimensions and indices all these tuples are in the weighted theorem's admissible region.

The ordered pair law of two distinct slots of the active packet is

    ((n-2)/n) diag(law(M)) + (2/n) mu tensor mu.

Indeed the two slots both carry the designated repeated value with probability (n-2)/n, and otherwise form a random ordering of (M,m), which has the same joint distribution as (U,V) (this holds also on ties). After adding the diagonal packet, the pair law is exactly

    eta mu tensor mu + (1-eta) diag(mu),   eta=1/n,

since its marginal is mu and the remaining component is diagonal. Thus P=(1-eta)I+eta E_mu, with E_mu the expectation projection. On mean-zero functions I-P=eta I. Section 1 applies with inverse norm n, uniformly in mu. The angular tolerance for the compact weight set depends only on d,n,a,b, and the correction norm does too. This proves the first case.

## 3. Planar four: make the nondegenerate radius part carry all difficult angular data

Assume d=2,n=4 and mu is not a point mass. Choose measurable anchor sets A,B of positive mu masses with distance >3 delta for some delta>0. Such sets exist by taking separated neighborhoods of two distinct points of the support. Put p=min(mu(A),mu(B))>0. Define

    E = {(r,s): |r-s|>=delta},
    k(r)=int 1_E(r,s) d mu(s),
    Z=int k(r) d mu(r).

Each r is separated by at least delta from all of at least one of A,B, since their distance exceeds 2delta. Hence p<=k(r)<=1 and p<=Z<=1. Draw (U,V) with symmetric law J=1_E (mu tensor mu)/Z, with marginal nu=k mu/Z. The active radius packet is a uniform permutation of (U,U,V,V). Its marginal is nu; its ordered pair kernel is

    P = (1/3) I + (2/3) K,
    K(r,ds)=1_E(r,s) mu(ds)/k(r).

This follows from the ordered pair probabilities: same designated radius with total probability 1/3, different designated radii with 2/3. K and P preserve nu by symmetry of J. All active weights are unequal and strict polygon holds (largest occurs twice), with compact support in the planar-four admissible region, because a<=U,V<=b and |U-V|>=delta.

**A quantitative sup-norm inverse.** Assign each r one of the two anchor sets A_r from which it is separated (choose A if possible, otherwise B). For any r,s with the same assigned anchor, the two-step K kernel has density at s relative to mu at least p, by integrating the intermediate point in that anchor and using k<=1. For r,s with different assigned anchors, the three-step K density at s is at least p^2 via the two anchors in order, since every cross-anchor pair is separated. These bounds hold as kernel density inequalities; the assignment can be chosen Borel, e.g. using distance to the closure. Expanding P^3, its K^2 coefficient is 4/9 and its K^3 coefficient 8/27. Consequently

    P^3(r,ds) >= c mu(ds) >= c Z nu(ds),
    c = 8 p^2/27 > 0.

Write kappa=c Z. The difference P^3-kappa E_nu is (1-kappa) times a stationary Markov kernel, so for centered h, ||P^(3l) h||_infty <= (1-kappa)^l ||h||_infty. The geometric sum sum_{j>=0} P^j is an inverse of I-P on centered L-infinity, with norm <=3/kappa. Section 1 is therefore valid on the active packet with radial marginal nu, even though its pair law is not a uniform-refresh kernel.

It remains to include the rest of the prescribed radius law while allowing arbitrary angular perturbations on it. Use the active packet with probability lambda=Z/2. Its marginal contribution is lambda nu=(k/2)mu, leaving (1-k/2)mu for the diagonal packets. Let mu_D=(mu-lambda nu)/(1-lambda). At radius r use a diagonal packet with a fixed reference angular coupling summing to T, where T=sum_i int A_i(r) d mu(r) is the target of the original heterogeneous marginal list.

**Diagonal reference.** At T=0 take the four points of a square, with a uniform common angular rotation theta. For |T| small relative to a, adjust its first two adjacent weighted vectors (r e^(i theta), r i e^(i theta)) so that their sum W=r(1+i)e^(i theta) changes to W+T, while retaining both lengths r and leaving the other two vectors unchanged. The new unit vectors are

    y_1=(W+T)/(2r)-i (W+T)/|W+T| sqrt(1-|W+T|^2/(4r^2)),
    y_2=(W+T)/(2r)+i (W+T)/|W+T| sqrt(1-|W+T|^2/(4r^2)).

At T=0 these are the original adjacent vectors. For |T|/a sufficiently small this is uniformly smooth in theta,r,T; each angle map is C^1-close to its original rotation, with derivative 1+O(|T|/a). For example take a smooth angle lift of y_j divided by its original rotation, which remains in a fixed arc around 1, and differentiate the displayed formula on the compact set a<=r<=b and small |T|/r. The lift is periodic with derivative O(|T|/r), so the whole map has degree one and is a circle diffeomorphism. The marginal densities p_i(r,T,x) relative to sigma thus satisfy ||p_i-1||_infty<=C |T|/a; the unchanged two densities are 1. These densities are Borel in r,T,x by the continuous inverse angle maps. The four weighted vectors sum exactly T. This step uses only a specific reference near uniform, not the false general equal-four robustness theorem.

Write rho(r)=k(r)/2>=p/2. Assign to the active packet the conditional angular densities

    f_i^A(r,x) = [ f_i(r,x) - (1-rho(r)) p_i(r,T,x) ] / rho(r).

These integrate to one and satisfy

    ||f_i^A-1||_infty <= (2/p)(e+C n b e/a),

since |T|<=n b e. They are nonnegative and as close to uniform as needed for sufficiently small original e. Their aggregate mean under nu is exactly T: integrating the marginal decomposition gives T=lambda T_A+(1-lambda)T, because the diagonal reference has total T at every radius. Therefore T_A=T.

Apply the conditional-mean correction of Section 1 to the active packet and these f_i^A, with the bounded inverse just proved. Its sum is T and its angular-radius marginals are nu f_i^A sigma. Combine with the diagonal reference of radius mu_D using probabilities lambda,1-lambda. Both sums are T; the unconditional marginals are mu f_i sigma by the defining density identity. This proves the planar four assertion for every nondegenerate mu, with a tolerance depending on the separated masses and distances, not requiring a radial density.

If mu is a point mass, take all angular densities 1+e cos(3theta), 0<e<1. They are centered, and every zero-sum planar quadruple of equal nonzero lengths pairs antipodally (the unordered pair of unit vectors at nonzero prescribed sum is unique). Any common incidence law must be invariant under antipodal reflection, unlike these densities. They give arbitrarily small failures and prove sharpness of the nondegeneracy condition.

## 4. Generalizations and limitations

A direct variant of Section 1 allows different radial laws when one can construct a compatible coupling with uniform angular admissibility. In particular for independent radii with compact Cartesian support in the admissible region, no spectral argument is needed: put A_i(r_i)=r_i int x f_i(r_i,x) d sigma and choose

    Y_i(R)=A_i(R_i)-(1/(n-1)) sum_{j!=i}(A_j(R_j)-bar A_j).

The sum is T and conditional expectation given R_i is A_i. The same density correction and compact approximation prove local robustness for heterogeneous radial marginals under this sufficient condition. The formula also works with independent blocks of correlated radii: subtract each block's aggregate mean fluctuation equally among the slots outside that block. Independence guarantees conditional expectation zero and summation cancels every fluctuation.

This theorem goes beyond the classical radially symmetric case: the angular laws may differ by slot and radius, be nonsymmetric, and have nonzero means. The earlier theorem on a fixed weighted sphere is the sole non-elementary mathematical dependency. A scoped search for variable-radius/angular perturbation joint mixability located the classical radial and elliptical results but no version of this local annular theorem; this is not a comprehensive priority adjudication. The compact lower radial bound is important for the uniform angular correction; unbounded radii or radii tending to zero are not claimed. Planar index three with a nondegenerate common radial law remains open here, because even a strictly weighted planar triangle at fixed radii has a harmonic kernel obstruction. The tilted-arcsine scalar interval is separate and not resolved by this theorem.

No additional original OP6 count. Independent review of the dependency and this extension is requested.
