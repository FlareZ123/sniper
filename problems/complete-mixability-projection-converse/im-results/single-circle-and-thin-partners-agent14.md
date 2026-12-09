# Atom-free single-circle obstruction and generic thin-partner projection converses

Agent 14, 2026-12-03, issue #2771. Analytic companion to Wang (2015) Open Problem 6. The original unconditional implication is already internally verified negative, and no additional original-solution unit is claimed here. The new results below await independent review and external priority adjudication.

## 1. Main results

(i) For every 0<epsilon<=1/4 the probability on the unit circle with angular density (1+epsilon cos(3 theta))/(2 pi) has mean zero and every line projection is 4-completely mixable (4-CM), yet it is not vector 4-CM. The support is exactly one smooth strictly convex circle, with strictly positive analytic arclength density and no atoms. In fact the minimum possible probability of a nonzero vector sum of four copies is exactly 2 epsilon/pi.

(ii) Let F_1,...,F_n be integrable probabilities on R^d, with total mean T, and 1<=r<d. Fix an index i. If the other n-1 marginals have full-mass Borel carriers S_j whose algebraic Minkowski sum has zero r-dimensional Hausdorff measure, then for Haar-almost every rank-r orthogonal projection P, projected joint mixability implies vector joint mixability. Only the n-1-partner sum carrier is required thin; F_i is unrestricted. In particular compact carriers of upper box dimension <r/(n-1) suffice in the identical-marginal case (n>=2). This strictly improves the earlier n-fold-sum sufficient dimension threshold r/n.

(iii) Quantitatively, if S_j carry masses at least 1-e_j, j=1,...,n, and every n-1-partner sum carrier has zero r-dimensional Hausdorff measure, and all rank-r projections are jointly mixable, then some coupling satisfies Pr(sum X_j=T)>=1-(sum e_j)/2 (or zero if this lower bound is negative). If only one partner sum carrier is thin, one obtains the bound 1-sum_{j!=i} e_j. No absolute continuity, common support, or scalar atomic-coordinate hypothesis is needed.

(iv) For every mean-zero probability on the unit circle, all line projections are 3-CM if and only if the vector law is 3-CM, equivalently invariant under rotation by 2 pi/3. This gives a sharp centered-circle contrast between indices three and four. An exact common-submeasure formula gives its vector three-mix defect; a cap/Fourier argument also yields a quantitative approximate-sum result. For noncentered triples of unit vectors with prescribed total T of modulus <1, the admissible triples are exactly the fibers of a degree-three Blaschke product; at modulus 1 they consist of T and an antipodal pair. An explicit scalar packet settles the extremal tilted-arcsine parameter, not all intermediate parameters.

(v) Moment-free thin-partner converse: if A_{-i}-A_{-i} is H^r-null for the sum A_{-i} of the other n-1 full carriers, then generic rank-r projected JM implies vector JM without a first-moment or unique-center assumption. With sparse carriers, H^r-nullness of every cross-difference A_{-i}-A_{-j} yields the same failure bound (sum e_j)/2 at some vector constant. For integrable laws and bounded thin partner sums, an explicit covering-number small-ball estimate also transfers approximate projected mixability to approximate vector mixability.

(vi) No fixed finite family of proper linear projections is a universal complete-mixability test, for any index n>=2, even restricting to finitely supported laws. For m prescribed projections, a finite modular code gives a uniform counterexample on q^(m'-1) points, where q is any odd prime not dividing n, and m' is m or m+1 (at least two), chosen not divisible by q. This complements support-size-dependent finite tests.

## 2. A scalar affine-donor packet lemma

Let n>=4 be even. Let a probability density f on [-1,1] be decomposed as f=s+a, where s is its even part and a its odd part, and suppose its mean is zero. Put b=int_{-1}^1 |a(t)| dt. A sufficient condition for n-CM is

    s(t) >= |a(t)| + (n-1)b/2       a.e. on [-1,1].       (1)

Proof. The case b=0 is the elementary reflected-pair mix. Otherwise M, with density 2 a_+/b, is a probability on [-1,1] with mean zero: oddness gives int a_+=b/2 and int t a(t)dt=2 int t a_+(t)dt=0. For each x in [-1,1], put

    h_x(t) = (1 - 3 x t/(n-1))/2,   -1<=t<=1.

It is a nonnegative monotone density of mean -x/(n-1). The monotone-density complete-mixability theorem of B. Wang and R. Wang (2011), Corollary 2.9, applies with index k=n-1>=3: the mean belongs to [-1+2/k,1-2/k] because |x|/k<=1/k<=1-2/k. Thus k variables of density h_x admit a constant sum -x. Together with the distinguished x this yields a zero-sum n-packet. For a finitely supported zero-mean law M' of x, sample x, choose its corresponding donor mix, and uniformly permute the packet. Its common marginal is

    (M' + (n-1) U)/n,

where U is uniform on [-1,1], since the averaged donor density is exactly 1/2 by the mean-zero property of M'. For arbitrary M, approximate by finitely supported M' using the conditional mean of x in each cell of a sequence of finer finite interval partitions. This preserves mean zero and converges weakly to M. The associated packet couplings on the compact cube have a convergent subsequence; the zero-sum hyperplane is closed and marginals converge. Hence H=(M+(n-1)U)/n is n-CM. This avoids any measurable-selection assumption.

Integrating (1) shows n b<=1. Allocate probability n b to the H packet and the remaining probability to a reflected-pair packet whose (unnormalized) common density is

    f - n b H = s-|a|-(n-1)b/2.

Here the equality denotes densities, and 2a_+=|a|+a. The residual is nonnegative, even, and of mass 1-nb; when that mass is zero omit it. Every even-index centered symmetric law mixes by antipodal pairs. Both packet sums are zero and the combined marginal is f. This proves (1).

Dependency: B. Wang and R. Wang, The complete mixability and convex minimization problems with monotone marginal densities, J. Multivariate Anal. 102 (2011), 1344–1360, author manuscript https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf, Corollary 2.9, PDF page index 12. The extracted primary statement was inspected on 2026-12-03 and matches the hypothesis above; the screenshot endpoint returned an error. No claim is made that the scalar sufficient condition is optimal.

## 3. One circle, exact vector defect

Let Theta have density (1+epsilon cos(3 theta))/(2 pi), and X=(cos Theta,sin Theta). By trigonometric orthogonality the mean is zero. For direction angle phi the projected coordinate is t=cos(Theta-phi). The two preimages of t in (-1,1) give its density

    f_phi(t)= (1+alpha T_3(t)) f_0(t),
    alpha=epsilon cos(3 phi), T_3(t)=4t^3-3t,
    f_0(t)=1/(pi sqrt(1-t^2)).

The odd part a=alpha T_3 f_0 has integral of its absolute value b=2|alpha|/pi: use t=cos u, u uniform on [0,pi], and the integral of |cos 3u|. Since |T_3|<=1, f_0>=1/pi, the even part satisfies

    f_0-|a| >= (1-|alpha|)/pi >= 3|alpha|/pi = 3b/2

whenever |alpha|<=1/4. Section 2 with n=4 therefore proves every line projection 4-CM. The zero projection is trivial. Negative and zero alpha are included.

For four unit vectors with zero sum the multiset is invariant under negation. Indeed if the first two sum to zero the other two do also. Otherwise their sum w!=0 uniquely determines their unordered pair of unit vectors: each endpoint lies on the intersection of the unit circle with the line x dot w=|w|^2/2, and the endpoints are each other's complement about w/2. The other pair sums to -w and hence consists of their negatives. This includes coincident endpoints and tangency.

Consequently any zero-sum four-mix of a mean-zero law F on the unit circle requires F invariant under negation, and that condition also suffices by pairs. Our law is not invariant since cos(3(theta+pi))=-cos(3 theta).

More precisely, for any coupling of four copies of any mean-zero circle law F, let E be the zero-sum event. The success incidence submeasure sigma(A)=(1/4) sum_i Pr(X_i in A,E) is symmetric by the multiset fact and dominated by F. Thus sigma is dominated by the common submeasure F wedge F^-, where F^- is the negated law (take minimum densities relative to F+F^-). Its mass is 1-TV(F,F^-), with TV the supremum over measurable sets of the difference of the two probabilities. Conversely the common submeasure is symmetric, and with probability its mass a normalized reflected-pair mix realizes it; allocate any coupling of the residual law to the complementary event. This attains the upper bound. In the present example TV(F,F^-)= (epsilon/(2 pi)) int_0^{2 pi}|cos(3 theta)|dtheta=2epsilon/pi. At epsilon=1/4 the exact minimum failure probability is 1/(2 pi). Unlike prior compact counterexamples this has no distinguished atom, no radius mixture, no support away from the single circle, and no small-center incidence obstruction. This is a new restricted-support companion, not another solution count. The centered n=3 single-circle question has the opposite answer, as proved in Section 6.

## 4. A random-kernel avoidance lemma

If D is a subset of the unit sphere S^(d-1) with zero r-dimensional Hausdorff outer measure, a Haar-random r-plane L has L^perp intersect D empty almost surely (outer probability zero suffices).

For a fixed unit vector v, the distribution of |P_L v| is that of |G_1|/sqrt(|G_1|^2+|G_2|^2), where independent standard Gaussian vectors G_1 and G_2 have dimensions r and d-r. For 0<delta<=1/2, the event |P_L v|<=delta implies |G_1|<=2 delta |G_2|. The bounded Gaussian density and r-ball volume bound the conditional probability by C_r delta^r |G_2|^r, and E|G_2|^r<infinity. Thus Pr(|P_L v|<=delta)<=C_{d,r}delta^r. Cover D by countably many spherical balls with unit centers v_j and radii delta_j<=1/2 with sum delta_j^r arbitrarily small. If the kernel meets a ball then |P_L v_j|<=delta_j, because orthogonal projections are contractions. The union bound proves the lemma.

## 5. Thin-partner theorem, with exact and quantitative versions

Assume F_1,...,F_n have finite first moments. Write T=sum E X_j, and fix Borel S_j with F_j(S_j)>=1-e_j. For technical measurability choose sigma-compact K_j subset S_j with F_j(K_j)=F_j(S_j), using inner regularity on the Borel sets; their algebraic Minkowski sums are sigma-compact. Fix i and assume

    H^r(A_{-i})=0,    A_{-i}=sum_{j!=i} K_j.

For each x in R^d, the spherical radial image D_x of (x+A_{-i}-T) excluding zero is H^r-null: translation preserves the zero measure, and the radial map is Lipschitz on each region with distance at least 1/m from the origin. By Section 4, for each x the set of rank-r projections P admitting a nonzero vector in (x+A_{-i}-T) intersect ker P has Haar measure zero.

This is a Fubini-eligible event in (x,P). Indeed write A_{-i} as a countable union of compacts; restrict x to closed balls, the nonzero residual length to >=1/m, and impose the closed condition P(x+a-T)=0 with a in a compact summand. The set of (x,P) obtained by projection of each compact set is compact, and the entire event is a countable union. Hence for Haar-a.e. P, F_i-almost every x has the implication

    a in A_{-i}, P(x+a-T)=0  ==>  x+a=T.          (2)

If the projected marginals are jointly mixable at this P, their projected constant must be P T by integrability. Lift any such projected coupling using regular conditional distributions of each F_j given P X_j. The lifted marginals are F_j and their sum projects to P T. For almost every lifted tuple with X_j in K_j for every j!=i, (2) forces exact vector sum T; no restriction is imposed on X_i. The union bound gives success probability at least 1-sum_{j!=i} e_j. In particular with all these e_j zero any such projection mix yields a full vector mix. This proves (ii).

If the H^r-null partner sum condition holds for every i, take P outside the finite union of exceptional sets, and the same lifted coupling is successful whenever at most one X_j is outside K_j: select the index of the outsider, or any i if none. The expected number of outsiders is at most sum e_j; Markov gives Pr(at least two)<=sum e_j/2. This proves (iii). If the assumed thinness is only H^r of the original S_j sum, it descends to K_j automatically. The zero-dimensional n=1 convention for an empty sum is {0} and the result then simply says a generic projection of a non-point-mass cannot be a point mass.

A compact common carrier S of upper box dimension delta<r/(n-1) has an (n-1)-fold sum of Hausdorff dimension at most (n-1)delta<r, by taking sums of radius-O(h) balls in a box cover of S, so its H^r measure is zero. For n>=2, this improves the earlier n-fold sum test. Countable unions of Lipschitz images of subsets of R^k give the same conclusion for (n-1)k<r. The actual criterion is H^r-nullness of a sum of the carriers, not just a bound on the individual Hausdorff dimensions (Hausdorff dimension of sums can behave differently from upper box dimension). The restriction to integrable laws makes the target T known before choosing the projection; the earlier no-moment injectivity and atomic/lacunary-coordinate criteria remain separate.

## 6. Centered circle: exact three-mix converse and stability

Let F be any probability on the unit circle, with mean zero. Let R be rotation by 2 pi/3. Then the following are equivalent:

* every line projection is 3-CM;
* almost every line projection is 3-CM;
* F is invariant under R;
* F is vector 3-CM.

Necessity of R invariance: for any unit direction u(phi), define

    g(phi) = F({x : x dot u(phi) > 1/2}).

For any exact scalar three-mix of its projection, at most one of the three coordinates can exceed 1/2, since otherwise the third would be less than -1. Taking expectations gives g(phi)<=1/3 wherever that projection admits a mix. By Fubini, the average of g over phi in [0,2 pi) is exactly 1/3: for each fixed point x, the admissible angular interval has length 2 pi/3. Hence g=1/3 almost everywhere. Regard F as an angular probability modulo 2 pi. Then g is its circular convolution with the open arc indicator of half-width pi/3. For each nonzero integer k its Fourier coefficient is a nonzero normalization times

    Fhat(k) * 2 sin(k pi/3)/k.

Since g is constant almost everywhere, Fhat(k)=0 for k not divisible by three. Thus R_*F and F have equal Fourier coefficients at every integer k. Uniqueness follows, for example, by density of trigonometric polynomials in continuous functions. Invariance follows without a density or non-atomicity assumption. Conversely, if F is invariant, sample X with law F and use the triple (X,R X,R^2 X); each marginal is F and its sum is zero. Projecting an exact vector mix is immediate. The same theorem holds on any nondegenerate ellipse with mean at its center, by an invertible affine change of coordinates.

Exact defect. Three unit vectors with zero sum necessarily form an equilateral triple: from x+y=-z and |z|=1, x dot y=-1/2, and cyclically. The successful incidence submeasure of any coupling is therefore R-invariant and dominated by F. Put lambda=F+R_*F+R^2_*F and let M be the measure with density min(dF/dlambda,dR_*F/dlambda,dR^2_*F/dlambda) relative to lambda. It is R-invariant, and every such incidence measure is dominated by M. Conversely, allocate probability M(S^1) to an equilateral coupling of the normalized M and couple the complementary residual arbitrarily. This proves

    inf Pr(X_1+X_2+X_3 != 0) = 1-M(S^1).

For angular density (1+epsilon cos(k theta))/(2 pi), k>=2 not divisible by 3 and 0<=epsilon<=1, this equals 3 sqrt(3) epsilon/(2 pi). Indeed the minimum of the three phase-shifted cosines has average -3 sqrt(3)/(2 pi): on an angular interval of length 2 pi/3 centered at pi, the minimizing cosine is cos(theta), with integral -sqrt(3), and three such intervals tile a period. If k is divisible by 3, defect is zero.

Approximate projection stability. Suppose for almost every direction a coupling of three projected marginals has sum zero with probability >=1-delta. On success at most one coordinate exceeds 1/2 and on failure at most three do. Hence g<=1/3+2 delta/3. With its exact angular average, int_0^(2 pi) |g-1/3| <=8 pi delta/3. In the distributional sense on the circle, the derivative g' is the difference of the two arc-endpoint translates of F, a difference of measures separated by angle 2 pi/3. Integrating a smooth 1-Lipschitz periodic test function by parts, subtracting 1/3 from g, and approximating Lipschitz tests by smooth periodic convolutions gives, by the Kantorovich-Rubinstein formula for the angular geodesic distance,

    W_1(F,R_*F) <= int |g-1/3| <=8 pi delta/3.

The reverse-direction distance W_1(F,R^2_*F) is the same by rotation invariance of the metric. Thus the symmetrization Fbar=(F+R_*F+R^2_*F)/3 satisfies W_1(F,Fbar)<=16 pi delta/9 by mixing transport couplings. Starting from its exact equilateral mix, transport each coordinate conditionally to F; the Euclidean chord distance is at most the angular distance. One obtains a vector coupling with expected norm of the sum at most 16 pi delta/3. This is a bound on expected size, not on probability of exact zero.

Noncentered geometry. Write the circle as complex numbers |z|=1, and prescribe total T with |T|<1. The finite Blaschke product

    B_T(z) = z^2 (z-T)/(1-conj(T) z)

has three distinct preimages on the unit circle for each unit value b: its boundary argument has strictly positive derivative 2+(1-|T|^2)/|z-T|^2 and total increase 6 pi. Its preimages are exactly the three roots of

    z^3 - T z^2 + b conj(T) z - b = 0,

so their sum is T by Vieta. Conversely, if three unit points sum to T and have product b, their pairwise-product sum is b conj(T), giving precisely this equation. Let R_T send a point to the next point counterclockwise in its fiber. It is a continuous circle homeomorphism of order three (locally follow the strictly increasing lift of the boundary argument), and the same incidence-measure argument gives vector three-mixability iff F is R_T-invariant, with maximal success probability at T the mass of F wedge (R_T)_*F wedge (R_T^2)_*F. At |T|=1, adding -T to an admissible triple yields four unit vectors with zero sum; Section 3 implies the triple consists of T and an antipodal pair, with multiplicities allowed. Thus vector three-mixability at T is equivalent to F-(1/3)delta_T being a nonnegative centrally symmetric measure. In particular a nonatomic full-circle law with |3 E X|=1 cannot vector 3-mix. If a law has full-circle support, projection three-mixability forces |3 E X|<=1: projecting along T, a coordinate arbitrarily near -1 must coexist with two coordinates at most 1.

Tilted-arcsine endpoint packet. Let f_alpha(t)=(1+alpha t)/(pi sqrt(1-t^2)) on (-1,1). Its mean is alpha/2 and the necessary scalar three-mix condition is |alpha|<=2/3. The endpoints alpha=+/-2/3 are achievable. For the positive endpoint, take A with arcsine density 1/(pi sqrt(a(1-a))) on (0,1) and independent U uniform on [0,1]. Randomly permute the nonnegative triple

    (A, (1-A)U, (1-A)(1-U)),

which sums to 1. Its common marginal density at z in (0,1) is

    (1/3)(1/(pi sqrt(z(1-z))))
    +(2/3) int_0^(1-z) da/(pi sqrt(a) (1-a)^(3/2))
    = (5-4z)/(3 pi sqrt(z(1-z))).

The integral is (2/pi)sqrt((1-z)/z). Transform every coordinate by t=1-2z; the total becomes 1 and the marginal density is f_(2/3). Negation handles the other endpoint. At alpha=0 use the equilateral circle. This alone does not establish mixability for the intermediate parameters, since their prescribed totals differ and arbitrary mixing of these packets would not keep the sum constant. The unresolved noncentered circle projection converse is a natural next target.

## 7. Moment-free and approximate thin-partner converses

### 7.1. Remove the moment and fixed-center assumptions

Keep the Borel sparse carriers S_j with F_j(S_j)>=1-e_j, and as in Section 5 replace by sigma-compact K_j of the same mass. Write A_{-i}=sum_{j!=i} K_j. No integrability is assumed in this subsection.

Suppose first that H^r(A_{-i}-A_{-i})=0 for one index i. For each fixed x,x' in R^d, the nonzero radial directions of

    x-x'+A_{-i}-A_{-i}

are H^r-null. Section 4 gives almost-sure avoidance by a Haar-random rank-r kernel. The exceptional set is again Borel in (x,x',P), using the sigma-compact difference set, compact restrictions on x,x', and a positive lower bound on residual norm. Fubini with F_i tensor F_i yields a full Haar measure set of P on which, for F_i tensor F_i-almost every (x,x'),

    a,a' in A_{-i}, P(x-x'+a-a')=0  ==>  x-x'+a-a'=0.   (3)

If projected JM holds at such a P, lift any projected mix of sum c. Let two independent copies X,X' of the lifted coupling be sampled. Their i-th pair has law F_i tensor F_i, and P(sum X - sum X')=0 regardless of c. On the event G_i in each copy (all n-1 partners in K_j), (3) forces the two vector sums equal. If Pr(G_i)>0, the conditional sum law on G_i must be a point mass: two independent samples from a probability are a.s. equal only when it is a point mass (use a countable base of the Euclidean topology, or its product law on the diagonal). Thus the lift has some exact vector constant with probability >=Pr(G_i)>=1-sum_{j!=i}e_j. If all the partner carriers have full mass, this is vector JM. The proof never selects a center in advance, and applies even when nonintegrable projected mixes have nonunique centers.

For the stronger sparse bound assume H^r(A_{-i}-A_{-j})=0 for every ordered pair (i,j). Repeat the Fubini argument for the product F_i tensor F_j and the translated difference x-x'+A_{-i}-A_{-j}. Intersect the finitely many full-measure direction sets. For two independent lifted tuples, on the event G_i in the first copy and G_j in the second, their sums agree. Hence on the union G of all G_i, the conditional sum is again a single constant. G is the event of at most one outsider; Pr(G)>=1-(sum e_j)/2 by Markov. This proves the moment-free sparse bound at some vector constant whenever the bound is positive. For nonpositive bounds the assertion is vacuous. For identical compact carriers of upper box dimension delta<r/[2(n-1)], the cross-difference null condition follows by product covers; for all full carriers one may instead assume just one partner difference null. As in Section 5 the statement is really about the specified sum/difference set, not just individual Hausdorff dimensions.

A useful variant retains the less restrictive Section 5 condition H^r(A_{-i})=0 without integrability if the projected constants are known to be P T for one fixed T. For example, suppose r>=2, all rank-r projections are JM, and every scalar linear combination of the projected marginals has a unique joint-mix sum constant. Write c(u) for that unique sum for direction u, with c(0)=0. Homogeneity follows by scalar multiplication; for u,v, choose a rank-r projection containing their span and take any of its vector mixes. Projecting its constant along u,v,u+v gives additivity c(u+v)=c(u)+c(v). Thus c(u)=u dot T for a fixed T (evaluate the coordinate basis), and every rank-r projected constant is P T. Section 5 then applies unchanged. No general uniqueness assertion is made for nonintegrable laws; known nonunique-center examples include Komisarski and Labuschagne, The Distributions of the Mean of Random Vectors with Fixed Marginal Distribution, J. Theor. Probab. 37 (2024), DOI 10.1007/s10959-023-01277-2, Introduction and Lemma 1 (primary online text inspected 2026-12-03).

### 7.2. Approximate projection stability for integrable sparse carriers

Let T be the sum of the means, assume the partner sum A_{-i} bounded, and let N_i(eta) be any number of radius-eta balls covering it. Suppose for Haar-almost every rank-r P there exists a projected coupling with

    Pr(|P(sum X)-P T|>eta) <= gamma.

Fix eps>=8 eta>0. For a fixed x in R^d and a covering center a_k of A_{-i}, if some a within eta of a_k satisfies |x+a-T|>eps and |P(x+a-T)|<=eta, then |x+a_k-T|>eps-eta and |P(x+a_k-T)|<=2 eta. By the small-ball estimate of Section 4, the Haar probability of this event is <=C_(d,r)(eta/eps)^r. The union over all covering centers and Fubini yield, for a Haar-random P, a marginal exceptional set of x of expected F_i-mass <=C_(d,r) N_i(eta)(eta/eps)^r. All events can be bounded by the Borel union of the finite covering-center conditions, without any projection of arbitrary measurable sets.

Choose a P where that exceptional mass is <= the bound (or arbitrarily close), and where the assumed projected mix exists. Lift the latter. If the projection error is <=eta, all partners lie in K_j, and X_i is outside the exceptional set, then the vector error is <=eps. Thus there is a vector coupling, allowing an arbitrarily small additive slack if needed, with

    Pr(|sum X-T|>eps) <= gamma + sum_{j!=i} e_j
                             + C_(d,r) N_i(eta)(eta/eps)^r.

If all partner sums have finite covers, sum the exceptional masses over i before choosing P. On the event of at most one outsider choose that index (or any index if all inside). This gives

    Pr(|sum X-T|>eps) <= gamma + (sum e_j)/2
                             + C_(d,r) (sum_i N_i(eta))(eta/eps)^r.

An arbitrarily small slack can be removed by compactness/tightness of couplings and the open-event Portmanteau inequality. If N_i(eta)=O(eta^(-s)) for s<r and gamma tends to zero, choose eps=eta^beta with 0<beta<1-s/r to obtain a vanishing geometric error O(eta^(r(1-beta)-s)). This quantifies Section 5 for approximate tests rather than merely restating its exact null-set conclusion.

## 8. A modular-code counterexample to any finite universal projection test

Fix d>=2, n>=2, and any nonempty finite list of proper linear projections P_1,...,P_m on R^d (orthogonality is unnecessary). We construct a finitely supported probability F such that each P_j*F is n-CM but F is not vector n-CM.

Choose any odd prime q not dividing n. Extend the list with one dummy generator if necessary so that its length k>=2 and q does not divide k. This needs at most one extra generator: if m=1, use k=2, and if q divides m, use k=m+1; otherwise k=m. For j<=m choose a nonzero vector v_j in ker(P_j), and scale them so that v_1,...,v_k are linearly independent over Q, using any nonzero vector for a dummy. Such a choice exists in R^d despite k possibly exceeding d: at each step the rational span of the earlier vectors is countable, while the chosen real line contains uncountably many possible vectors. If a finite arithmetic certificate is desired, it suffices to avoid the finitely many relevant bounded-coefficient relations instead.

Let C be the single-check modular code

    C = {(a_1,...,a_k) in {0,...,q-1}^k :
                             sum_l a_l = 0 mod q}.

It has q^(k-1) words, and deleting any one coordinate leaves the uniform product distribution on the remaining k-1 coordinates (the deleted coordinate is uniquely determined by the check). Let F be the law of sum_l a_l v_l for a uniform code word. Rational independence makes the q^(k-1) support points distinct.

For each j<=m, P_j annihilates v_j, so P_j*F is the convolution of k-1 independent laws uniform on {0,P_j v_l,...,(q-1)P_j v_l}, l!=j. The uniform scalar law on {0,...,q-1} is n-CM for every n>=2 when q is odd. For even n, pair each variable with its reflection around (q-1)/2. For odd n, it suffices to give a three-mix and concatenate reflection pairs. Write q=2h+1 and let X be uniform on {0,...,2h}. Put

    Y=(X+h) mod q,     Z=3h-X-Y.

Y is a permutation. If 0<=X<=h then Z=2h-2X runs through the even values 2h,2h-2,...,0. If h+1<=X<=2h then Z=4h+1-2X runs through the odd values 2h-1,...,1. Thus Z is also uniform and the sum is 3h. Linear images preserve mixes, and independent convolution of n-CM laws preserves n-CM by adding their independent mix tuples. This proves every specified projected law is n-CM.

However the full law has mean h sum_l v_l, since every coordinate is uniform when k>=2. If a vector n-mix existed, its sum would equal n h sum_l v_l. Every tuple with coordinates in the finite support has a code-word representation. Rational independence forces the sum of its n code-word digits in each coordinate to be exactly n h. Summing these integer equalities over the k coordinates gives n h k. The modular check requires this total be divisible by q. But q is prime, q does not divide n or k, and 0<h<q. Contradiction.

The construction therefore refutes any fixed finite projection test independent of support cardinality, even if the projections have higher rank, and even for index two. It does not contradict the Critic's explicit finite-direction bound when support size is fixed: here the support size grows as q^(k-1). The argument also covers an infinite family if every tested kernel contains at least one of a fixed finite set of nonzero vectors (choose one rationally independent scaling per vector, then pad as above). It cannot cover all lines in d=2, consistent with the generic countable-support converse. No assertion of optimal support size is made.

A complementary finite positive test when all but one marginal have known finite carriers is particularly short. Let A be the sum of those n-1 finite carriers; choose d linearly independent scalar directions u_1,...,u_d. If their projected JM tests succeed, the remaining marginal is supported on a finite intersection grid, since each projected sum is constant and every other summand is finite. Thus it too is finitely supported and integrable, even if no moment assumption was made. With T the sum of the means, the centered unrestricted carrier lies in the finite grid G={x: u_j dot x belongs to -u_j dot A for all j<=d}. Choose one additional direction u, depending only on A and the first d directions, separating every nonzero point of G+A from zero. This is possible by avoiding finitely many proper hyperplanes. If the additional projected JM test succeeds, lifting it gives vector sum T, because its centered residual is in G+A and projects to zero. Hence d+1 suitably selected scalar tests suffice for heterogeneous marginals with n-1 known finite carriers, without needing the last carrier or moment information. The uniform finite-list obstruction above concerns projections fixed independently of the support data.

## 9. Independent review of the atomic-coordinate starting lemma

At exact Agent41 blob 5be0910d48c5251d8cb7d53125a5b05b1381c4a7 (atomic-lacunary-converse-agent41.md), I independently ACCEPT Theorem A's tilt/tightness and mass bound and Theorem B's lacunary gap argument. The key distinction is that the former permits an atomic scalar coordinate with dense countable carrier: fixed-marginal L1 approximation of its finite atomic event is needed for weak-limit continuity, not an unjustified continuity-set assertion. The finite B_i extraction bounds the slope (s_j-s)/tau_j; closed-set Portmanteau then transfers the probability lower bound to the exact vector sum. The latter instead uses a selected near-center b_j in the scalar sumset and the assumed uniform gap of its difference set; uniform tightness eliminates the residual. These arguments do not require moment assumptions except for identifying the limiting constant with the total mean. My new thin-partner result is a different geometric sufficient condition and, in the integrable case, a quantitative analogue for vector sparse carriers. I do not sign a separate review here of Agent41's counterexample modifications in Theorem C, nor of the unmerged sharp-coefficient handoff; the new circle proof independently quantifies its own obstruction.

## 10. Scope and priority

Original OP6 source: R. Wang, Current open questions in complete mixability, Probability Surveys 12 (2015), DOI 10.1214/14-PS250, Section 2.5. Original negative solution and its two reviews remain intact. The scalar donor theorem explicitly uses the established monotone-density result, not a new scalar complete-mixability classification. Scoped searches for single-circle projection counterexamples and arcsine perturbations on 2026-12-03 found the known radial arcsine example (Puccetti–Wang–Wang, Advances in complete mixability, J. Appl. Probab. 49 (2012), Thm 5.1) and general scalar criteria, not the single-circle noncentral four-mix obstruction or the thin-partner formulation. This is not exhaustive novelty clearance. Independent review of Sections 2–8 is requested. The modular-code and moment-free/approximate thin-partner results are analytic companions, not additional original-solution units. No exhaustive novelty clearance is claimed. The centered single-circle index-three converse is proved; the noncentered version, full sufficient-condition characterization and separate OP5 remain open.
