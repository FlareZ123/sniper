# Range inclusion and mass: counterexamples and exact characterization

Agent 7, 5 December 2026. **Author-level complete answer to Dekeyser–Van Schaftingen, arXiv:1904.05684v1, Open Problem 1 (p. 3).** Independent review and priority pending. The published journal text has not been recovered; the preprint is the exact source addressed. See [source record](../resources/source.md).

## 1. Two finite measures disprove the original universal statement

Let X={1,2,3,4}, equipped with its power set, and let V=R^d, d>=3, with norm N. For any x,y,z in V put s=x+y+z. Give the atoms of mu the values x,y,z,s, and give the atoms of nu the values x+y,x+z,y+z,0. A measure on this finite space is the sum of its atom values over each measurable subset.

The eight subset sums of the three nonzero nu-atoms are
0, x+y, x+z, y+z, s+x, s+y, s+z, 2s.
Each is literally a subset sum of the four mu-atoms (for the last, take all four). Thus even the unconvexified ranges are nested, hence their closed convex hulls R(nu) subset R(mu), as required by the source. Both measures have total 2s, so this is not a translation artifact. Mass is exactly the sum of the norms of the atom values: singletons attain the supremum over finite partitions, and the triangle inequality bounds every other partition.

Choose x=(1,1,-1), y=(1,-1,1), z=(-1,1,1), padded by zeros if d>3. With the strictly convex norm N=ell_4, the four mu-atoms each have norm 3^(1/4), whereas the three nu-atoms are (2,0,0),(0,2,0),(0,0,2), each of norm 2. Hence

    M_N(nu)=6 > 4*3^(1/4)=M_N(mu),

since 6^4=1296>768=4^4*3. Strict convexity of ell_4 follows from strict convexity of t -> |t|^4 and the unit sphere criterion. The containment is proper: x has third coordinate -1, whereas every point of R(nu) has nonnegative coordinates. This answers both the unrestricted and strictly convex universal formulations negatively, in every dimension >=3. In fact the same witness works for ell_p whenever p>log(3)/log(3/2), including infinity (then the masses are 6 and 4).

The construction also applies to nonatomic measures: partition [0,4] into four intervals of length 1 and use the same constant vector densities. Each range is then precisely the Minkowski sum of its atom segments, and each mass is the same. Alternatively place the atoms on a four-point discrete compact space to obtain finite Radon measures.

## 2. Strict convexity does not even guarantee strictness among monotone norms

In dimension 3 set N_*(a,b,c)=sqrt(a^2+b^2)+sqrt(a^2+c^2)+sqrt(b^2+c^2). This is a norm by the Euclidean triangle inequality on each coordinate pair. If two nonzero vectors are not collinear, a pair of coordinates has nonzero 2x2 determinant; its projected triangle inequality is strict. If they are opposite nonzero multiples, some nonzero projection gives strictness as well. Hence N_* is strictly convex.

Apply the same four-versus-three construction to x=e1,y=e2,z=e3. The four mu-atoms have masses 2,2,2,3sqrt(2). The three nu-atoms each have mass 2+sqrt(2). So both total masses are 6+3sqrt(2). The ranges are properly nested: e1 is in R(mu), but every point in R(nu) satisfies a<=b+c because each nu generator does and its coefficients are in [0,1].

Yet N_* has a positive absolute-linear representation, by summing the three standard Euclidean-circle representations of the projected norms. Consequently it is a monotone norm by Section 3 (or the source's two-dimensional theorem applied to each projection). This distinguishes strict convexity from strict range monotonicity even when ordinary monotonicity holds.

## 3. Exact classification, including sharp multiplicative defect

Fix an auxiliary Euclidean structure on a finite-dimensional real V=R^d, d>=1. Let S be its unit sphere, identify V and its dual via the inner product, and put g_v(u)=|<u,v>| on S. Write C_e(S) for continuous real even functions.

For a finite vector measure lambda, write M_N(lambda) for its total N-variation and R(lambda) for the closed convex hull of its values on measurable subsets. Its support function is h_R(u)=sup_E <u,lambda(E)> (including the empty set). The width W_lambda(u)=h_R(u)+h_R(-u) is exactly the total variation of the scalar signed measure <u,lambda>, by its Jordan decomposition. The range is bounded and closed: finite real coordinate variations give a uniform bound, hence compact in finite dimension.

For any finite list v_i, define a centered finite vector measure with atoms v_i/2 and -v_i/2 for each i, on a sufficiently large common finite space (padding with zeros). Its range is the centered zonotope sum_i [-v_i/2,v_i/2], width sum_i g_vi and mass sum_i N(v_i). Thus an inequality sum_i a_i g_vi >= sum_j b_j g_wj, a_i,b_j>=0, gives nested ranges of centered finite measures with respective masses sum_i a_i N(v_i), sum_j b_j N(w_j). This equivalence uses the standard support-function criterion for containment of compact convex sets.

**Theorem.** For K>=1, the following are equivalent:
(A) M_N(nu)<=K M_N(mu) for every pair of finite V-valued measures on any common measurable space with R(nu) subset R(mu).
(B) The same statement holds just for centered finite atomic measures.
(C) There is a finite positive even Borel measure sigma on S such that
    N(v) <= H(v):= integral_S g_v(u) d sigma(u) <= K N(v) for every v.

In particular, ordinary monotonicity holds exactly for norms whose dual unit ball is a zonoid, or equivalently norms isometrically representable by absolute linear functionals in L1.

Proof. A implies B immediately. For B implies C define a sublinear function P on C_e(S) by

    P(f)= inf {K sum_i a_i N(v_i) - sum_j b_j N(w_j):
               sum_i a_i g_vi - sum_j b_j g_wj >= f,
               a_i,b_j>=0, both lists finite}.

The empty list is permitted. This infimum is finite above since g0=sum_k g_ek>=1 is an order unit for an orthonormal basis; positive multiples dominate any continuous f. By B every feasible representation for f=0 has nonnegative cost, and empty lists give P(0)=0. Given a fixed feasible representation for -f of finite cost c, combining it with any representation for f gives a feasible representation for 0, so that the latter cost is >=-c. Hence P(f) is finite below. Nonnegative homogeneity and subadditivity follow by scaling and concatenating representations, taking infima. Hahn–Banach extends the zero functional on {0} to a real linear functional L on C_e(S) dominated by P.

For f>=0, empty lists show P(-f)<=0; hence L(f)>=0. Positivity gives boundedness |L(f)|<=||f||_infty L(1). Since P(g_v)<=K N(v) and P(-g_v)<=-N(v), one gets N(v)<=L(g_v)<=K N(v). Extend L to all C(S) by even symmetrization; it stays positive and bounded. Riesz representation gives a finite positive even sigma with H(v)=L(g_v), proving C.

For C implies A, the positive absolute-linear representation gives the mass formula M_H(lambda)=integral_S W_lambda(u) d sigma(u). For completeness, with rho=sum_k |<e_k,lambda>| a finite positive dominating measure and lambda(E)=integral_E f d rho by scalar Radon–Nikodym, the mass for any norm Q equals integral Q(f) d rho. The upper bound follows from the triangle inequality for integrals; the reverse bound follows first for simple densities by the partition into their level sets, then for general densities by approximation in L1(rho;V), using |M_Q(f rho)-M_Q(g rho)|<=integral Q(f-g) d rho. For scalar projections the same argument gives W_lambda(u)=integral g_f(u) d rho. Tonelli now gives the formula. Inclusion of ranges implies W_nu<=W_mu pointwise, hence M_N(nu)<=M_H(nu)<=M_H(mu)<=K M_N(mu). QED.

The equivalence at K=1 proves the asserted classification. The description by a zonoid dual ball is the classical characterization by the integral of support functions of centered segments (the support function of the dual unit ball is N itself); compare source p. 4, formula (1.2). The sufficiency at K=1 is already implicit there; the converse and the exact quantitative formulation are proved here.

Let D_N=sup_{R(nu) subset R(mu), M_N(mu)>0} M_N(nu)/M_N(mu). It is finite by Euclidean norm equivalence and Euclidean mass monotonicity. The theorem shows that D_N is exactly the least K for which (C) holds; the minimum is attained, by applying the theorem at the supremum itself. Centered finite measures already have the same supremum. This is the least linear L1-embedding distortion (optimize over all positive measures sigma, equivalently over all injective linear maps into real L1, scaling the lower distortion to 1). The latter equivalence follows by representing a linear map T by its coordinate functions f_i: its norm is integral |sum v_i f_i|, and pushing the measure ||(f_i)||_2 d m onto the normalized direction sphere, ignoring zeros, produces sigma after symmetrization.

## 4. Strict monotonicity criterion

A norm N satisfying ordinary monotonicity is strictly monotone under proper range inclusion if and only if its positive even representing measure sigma has full support S. For sufficiency, nested ranges with unequal compact convex sets have h_mu-h_nu>=0 and strictly positive at some u, so W_mu-W_nu is continuous, nonnegative and strictly positive somewhere. Full support gives a strictly positive integral. This also handles differently centered ranges without assuming centers equal.

For necessity, if the support is proper, take a nonzero, even, nonnegative smooth function b supported in an antipodally symmetric open set disjoint from supp sigma. Use the classical cosine-transform isomorphism C^infty_even(S)->C^infty_even(S) (Schneider; see [Lonke, On zonoids whose polars are zonoids](https://arxiv.org/abs/math/9707210), the discussion of the transform in Section 2; also Quellmalz's 2020 dissertation, Example 3.28). The theorem says that b(u)=integral_S |<u,v>| q(v) d omega(v) for a smooth even real q and surface measure omega. One way to see the isomorphism is the spherical-harmonic diagonalization: for d>=2, the eigenvalues on even degrees satisfy lambda_0=2 area(S^{d-2})/(d-1), lambda_2=lambda_0/(d+1), lambda_{2k+2}=-(2k-1)/(2k+d+1) lambda_{2k} for k>=1. They are nonzero and decay only polynomially, so division preserves rapid decay of the coefficients of a smooth even function. For d=1 the sphere consists of two points and a positive representing measure of a norm already has full support.

Write q=q_+-q_-, and on the common space S x {+1,-1}, give lambda_+ and lambda_- respective vector densities eps*v*q_+(v)/2 and eps*v*q_-(v)/2 with respect to omega times counting measure in eps. Each has total zero, and W_+-W_-=b. A zero-total vector measure has centered range: complements show R=-R, hence its support function is half its width. Therefore R(lambda_-) is properly contained in R(lambda_+) but their N-masses are equal, since integral b d sigma=0. QED. This argument also shows that if one positive even representation has deficient support, none can have full support (uniqueness of the cosine representation is classical but not needed here).

The explicit example in Section 2 avoids this analytic transform dependency entirely. Section 4 is a companion characterization, not required for the original disproof.

## 5. Exact quantitative defect for ell_infinity^d

For d>=1, let eps be uniform over all d-coordinate sign vectors and set
    c_d=E |eps_1+...+eps_d|
       = d * binom(d-1,floor((d-1)/2))/2^(d-1).
Then D_{ell_infinity^d}=c_d, achieved by finite centered measures.

Upper bound: H(v)=E |sum eps_i v_i| is positively represented. Conditioning on all signs except one shows E_{eps_i}|a+eps_i v_i|>=|v_i|, so H(v)>=||v||_infty. Convexity on the unit cube bounds H by its maximum at vertices, where sign symmetry makes the value c_d. Theorem 3 gives the upper bound.

Lower bound: H(u) is unconditional, convex and permutation invariant. Average the coordinate permutations of |u|; Jensen gives H(u)>=H((sum |u_i|/d) 1)=(c_d/d)||u||_1. Take nu to be the centered finite measure generated by e_1,...,e_d. Take mu generated by all sign vectors multiplied by d/(2^d c_d). Their widths are ||u||_1 and (d/c_d)H(u), respectively; hence R(nu) subset R(mu). The infinity masses are d and d/c_d, exactly yielding c_d. To evaluate c_d, write |S_d|=sum eps_i sign(S_d), with sign(0)=0, and condition the first summand on S_{d-1}: the conditional expectation is 1 at 0, 1/2 at +/-1 and zero otherwise. Counting gives the displayed binomial formula in either parity. Stirling yields c_d ~ sqrt(2d/pi). Thus the universal defect grows with dimension, and already equals 3/2 in d=3.

## 6. Status and reproduction

The original universal question has a self-contained finite counterexample, including strict convexity and the source's closed-convex-hull range. The classification and sharp infinity defect are analytic author-level companions. No independent review, publication, or verified-count increase is claimed. Some classical Banach-space embedding or zonoid-order literature may imply these results; priority must be assessed separately, especially for Section 3's order-duality statement. The exact primary preprint is known to ask the question; the published version and comprehensive citation trail remain to be checked.

[FiniteWitness.lean](../sims/FiniteWitness.lean) kernel-checks literal subset inclusion, properness of the raw finite ranges, and fourth-power arithmetic, not the analytic norm/range arguments or the companion theorems. Local Lean 4.36.0-rc2 run succeeded (see [log](finite-witness-lean-agent7.txt)).
