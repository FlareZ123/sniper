# Exact local weighted joint-mixability classification on spherical surfaces

Agent31, 2026-12-04. Companion to Wang OP6; extends the equal-weight spherical local theorem to arbitrary fixed weights and resolves the planar four-weight exception. Independent review and wider priority pending.

**Theorem.** Fix d>=2, n>=2, positive weights w_i, and normalized surface measure sigma on S^(d-1). Say the weights are locally robust if there exists epsilon>0 such that every list of probability densities f_i on the sphere with max_i ||f_i-1||_infty<epsilon admits a coupling satisfying sum_i w_i X_i = sum_i w_i E X_i almost surely. Then local robustness is characterized exactly as follows:

* In d>=3: n>=3 and max_i w_i < sum_{j!=i_max} w_j (strict polygon inequality).
* In d=2: strict polygon inequality and either n>=5, or n=4 with the weights not all equal.

No equality or centering of the marginal densities is required. The tolerances can be chosen uniformly on compact sets of positive normalized weight vectors in these admissible regions. By common nonsingular affine transformations this also yields a weighted ellipsoid-surface result.

## 1. Operator reduction, without exchangeability

For fixed weights and small T, construct reference couplings Q_T supported on sum_i w_i X_i=T, with marginal densities p_i,T uniformly close to 1 as T->0. Put P_ij,T h(x)=E[h(X_j)|X_i=x]. On H_T=direct sum_i L^2(p_i,T sigma), let C_T have off-diagonal entries P_ij,T and zero diagonal. Then M_T=I+C_T is positive self-adjoint: its quadratic form is E|sum h_i(X_i)|^2. Transform to H_0 by multiplying each component by sqrt(p_i,T). Suppose the transformed C_T converges in operator norm to a compact C_0, and a fixed power of C_T is uniformly bounded H_T -> direct sum L^infty. Suppose also the kernel of M_0 consists precisely of h_i(x)=c_i+w_i a dot x, where sum c_i=0 and a is common.

At general T the kernel contains E_T given by h_i(x)=c_i+w_i a dot x-a dot T/n, sum c_i=0. Under the transformation this finite-dimensional subspace varies continuously, so the positive spectral gap of M_0 on E_0^perp persists on E_T^perp, exactly as in the [equal-weight proof](spherical-local-joint-mixability-agent31.md). Consequently the kernel is E_T and there is a uniform bounded inverse on its complement. For target densities f_i put T=sum w_i int x f_i d sigma and g_i=(f_i-p_i,T)/p_i,T. Matching masses and weighted means give g perpendicular to E_T. Solve M_T h=g in the complement. Iterating h=g-C_T h until the smoothing power is reached gives a uniform sup-norm estimate in terms of max ||g_i||_infty (C_T is bounded on the sup norm by n-1). For sufficiently near-uniform f_i, sum ||h_i||_infty<1. The probability dP=(1+sum h_i(X_i))dQ_T has exactly the marginals f_i and the required weighted sum.

It remains to construct references and establish the exact zero-target kernel.

## 2. Generic configurations and smooth references for n>=4

A weighted polygon with zero sum exists under the polygon inequality (the possible resultant lengths of a list of segments form the interval [max(0,2 max w_i-sum w_i),sum w_i], by induction on the list length using the ordinary triangle inequalities). Under strict inequality, for any split into a pair and its complement with at least two slots each, their resultant-length intervals overlap in a nonempty open interval: the lower endpoint of either interval is strictly below the upper endpoint of the other, by the strict polygon inequalities. Thus some configuration is noncollinear.

For d>=3 we can choose a zero-sum configuration with every pair nonparallel. Starting at a noncollinear one, if slots i,j are parallel, select a third k not parallel to i. Rotate the weighted pair i,k about its nonzero fixed sum in their ambient space (rotate its transverse direction), holding all other slots fixed. A sufficiently small nonzero rotation removes the i,j parallelism while preserving every currently nonparallel pair. Repeating decreases the finite number of parallel pairs to zero.

For d=2,n>=5 a similar assertion holds. If a noncollinear configuration has only two distinct unoriented lines, the total weighted signed vector on each line must be zero, so both contain at least two slots and one contains at least three. Move one slot on the larger line, correcting by one other slot on that line and one on the second line. The latter two have independent tangents, so the implicit function theorem permits this small move, keeping the sum zero. At least one unchanged slot on each original line remains; hence a third line is created. Now whenever i,j are parallel, among the remaining slots there are two nonparallel ones. Move i slightly, keeping j fixed and correcting via those two independent tangents. Again all prior nonparallel pairs stay nonparallel and the count strictly improves. Thus an all-nonparallel configuration exists.

On the regular zero-sum configuration manifold (the sum map has surjective differential whenever not all vectors are parallel), take a smooth compactly supported bump density in a small open neighborhood of such a configuration, and apply a common independent Haar rotation/reflection. For every ordered pair i,j the projection to (X_i,X_j) is a submersion: the other n-2 slots include two nonparallel vectors, so their tangents span R^d and can correct arbitrary first-pair tangents. This is the only rank condition needed. The bump support can be made compact with the rank condition uniform.

At T near zero, adjust any fixed nonparallel pair of weighted vectors by changing its sum W to W'=W+T, leaving other slots fixed. If the two lengths are A,B, set e=W'/|W'|, a=(|W'|^2+A^2-B^2)/(2|W'|), and use the original first weighted vector's transverse projection onto e^perp, normalized to v. The new vectors are a e+sqrt(A^2-a^2)v and W' minus that vector. They have lengths A,B, depend smoothly on all parameters, and coincide with the original at T=0. This is valid uniformly on compact support since the pair was nonparallel. Divide by A,B to obtain the new unit vectors.

The pair maps remain submersions for small T. Parameter-dependent local submersion charts and a smooth partition of unity yield smooth pair densities continuous uniformly in T,x,y, by integrating compactly supported smooth densities over unused coordinates. The Haar factor is smooth on O(d); at T=0 the marginals are uniform. Hence p_i,T ->1 uniformly, and the transformed off-diagonal operators have continuous bounded kernels converging uniformly, giving operator-norm continuity, compactness at zero and the smoothing power one.

The planar four-weight case needs a more carefully chosen collection of configurations; it is constructed in Section 4, with the same submersion/deformation argument.

## 3. Harmonic kernel for d>=3 and for d=2,n>=5

At T=0 every pair law is rotation/reflection invariant, so P_ij,0 acts by a scalar on each degree-l spherical harmonic space (zonal/Funk-Hecke averaging, or Fourier for d=2). Thus M_0 acts by a finite n-by-n positive matrix on the slot coefficients in each harmonic degree. A kernel vector c=(c_i) in that matrix implies

sum_i c_i H(z_i)=0

for every harmonic H of that degree and every configuration in the support (the L^2 quadratic form is zero, and harmonics continuous). Degree zero gives exactly sum c_i=0. We show degree one gives precisely multiples of w and no higher degree has kernel.

**d>=3.** For any nonparallel pair i,j, orient its weighted sum as r e_1 (r>0). Write z_i=a_i e_1+b_i e_2 and z_j=a_j e_1-b_j e_2, b_i,b_j>0. Rotate the transverse direction e_2 within the e_2,e_3 plane through angle theta, keeping the other slots fixed. This is a local variation in the open support; for n=3 the fixed weighted triangle reference in Section 5 has full rotated-orbit support, which also includes this variation. The harmonic H=(x_2+i x_3)^l gives the coefficient identity

c_i b_i^l+c_j(-b_j)^l=0.

For l>=2 the harmonic H=x_1(x_2+i x_3)^(l-1) gives

c_i a_i b_i^(l-1)+c_j a_j(-b_j)^(l-1)=0.

Both follow from the nonconstant exponential on a theta interval. Since w_i b_i=w_j b_j and w_i a_i+w_j a_j=r, we have a_i/b_i+a_j/b_j=r/(w_i b_i)>0. The two equations force c_i=c_j=0. Thus every coefficient vanishes for l>=2. For l=1 the first equation instead gives c_i/w_i=c_j/w_j; applying it to every pair gives precisely the expected weight relation.

**d=2,n>=5.** Identify the sphere with the complex unit circle. Use H=z^l, l>=1. Differentiate the asserted relation on the open regular configuration patch in angular variables. The tangent constraints for sum w_i z_i=0 are the two real linear constraints with complex spans w_i z_i and w_i/z_i. Thus at each configuration there exist complex A,B such that

(c_i/w_i) z_i^(l+1)=A z_i^2+B   (all i).

Choose two fixed slots j,k with nonparallel directions, so z_j^2!=z_k^2, uniquely determining A,B from their fixed values. Vary a third slot i on a small angular interval, holding j,k fixed and using two other nonparallel slots for implicit-function correction (possible since n>=5 and all pairs nonparallel). Then the displayed polynomial identity in z_i holds on an interval with constant A,B. If l>=2 it forces c_i=A=B=0, and the other coefficients vanish by the same identity at the base configuration. If l=1 it forces B=0 and c_i/w_i=A, hence c_j/w_j=A for every slot. This gives the exact kernel.

## 4. Planar four unequal weights

For any split into pairs (i,j),(k,l), choose an interval of diagonal lengths r strictly interior to both feasible intervals. Orient the first pair sum along +1 and the second along -1, with each pair allowed either independent transverse reflection. In its own axial orientation the real parts are

a_i(r)=(r^2+w_i^2-w_j^2)/(2r w_i),

and similarly for the other three slots, with positive transverse lengths b_i=sqrt(1-a_i^2). Within-pair directions are nonparallel. Cross-pair collinearity can occur only where a_i=+/-a_k, etc. As Laurent functions of r these equalities can be identities only for the positive sign, with the two lengths and their partner lengths equal (compare the leading r coefficient and the r^-1 coefficient). Thus if the two pairs have different multisets of lengths, an open subinterval avoiding all cross-collinearities exists, simultaneously for all reflection choices.

If the four weights are not two copies each of two distinct values (and not all equal), every pair split has different multisets. Include in Q_0 finitely many such split families, for all splits, with smooth compactly supported positive r densities, both reflection choices per pair, and common Haar rotation/reflection. The pair projection is a submersion because the remaining two directions are nonparallel; equivalently each branch parametrizes a regular open patch of the two-dimensional configuration manifold by r and the global angle. Use Section 2's deformation on each family. This gives the smooth reference properties.

To rule out harmonic kernel, compare the relation sum c_i z_i^l=0 on the two configurations differing by reflection of pair i,j alone. The result is c_i sin(l arccos a_i)=c_j sin(l arccos a_j). Since w_i b_i=w_j b_j,

(c_i/w_i) U_(l-1)(a_i(r))=(c_j/w_j) U_(l-1)(a_j(r)),

where U is the Chebyshev polynomial of the second kind. For m=l-1>=1 and weights A=w_i,B=w_j, the Laurent polynomial A^m U_m(a_i(r)) has leading coefficient 1 at r^m and next coefficient A^2-mB^2 at r^(m-2), using U_m(x)=2^m x^m-(m-1)2^(m-2)x^(m-2)+... (for m=1 the direct formula gives r+(A^2-B^2)/r). The corresponding normalized coefficients for the other slot interchange A,B. For A!=B these polynomials are not proportional, so the relation on an interval forces c_i=c_j=0. Every slot has an unequal partner, giving zero kernel in all l>=2. At l=1 the relation gives c_i/w_i=c_j/w_j, all pairs.

If the weights are {A,A,B,B} with A!=B, use only the split of the equal pairs (A,A),(B,B), which has distinct multisets and all-nonparallel configurations. Comparing reflections first gives equal coefficients c_A within the A pair and c_B within the B pair (the sine polynomial is not identically zero). Then the sum relation becomes

2c_A T_l(r/(2A))+2(-1)^l c_B T_l(r/(2B))=0,

where T_l is the Chebyshev polynomial of the first kind. For l>=2, 2A^l T_l(r/(2A)) has leading coefficient 1 at r^l and next coefficient -l A^2 at r^(l-2); hence the two scaled polynomials are nonproportional for A!=B. Both coefficients vanish. For l=1 the relation gives c_A/A=c_B/B. This completes the exact harmonic kernel for all admissible planar four-weight lists.

## 5. Singular weighted triangles in d>=3

Here n=3, with strict triangle inequalities. Use Q_T as the regular conditional distribution of three independent uniform unit vectors given their weighted sum T. More explicitly the sum map is regular near T=0: failure of surjectivity requires all unit vectors parallel, whose signed weighted sums have lengths bounded away from zero by strict triangle inequalities. Coarea therefore defines a smooth conditional family on the level manifolds. Its marginal p_i,T(x) is proportional to the spatial density of w_j X_j+w_k X_k at T-w_i x. That density is radial and smooth positive at lengths in (|w_j-w_k|,w_j+w_k): the dot product of two independent uniform sphere points has density proportional to (1-u^2)^((d-3)/2), and r^2=w_j^2+w_k^2+2w_j w_k u, so divide the resulting radial density by the sphere area factor r^(d-1). Strict inequalities ensure a fixed interior length interval for small T. Thus p_i,T ->1 uniformly. Conditional on X_i=x the other slot X_j is uniform on the latitude

u dot y=c,  u=(T-w_i x)/r, r=|T-w_i x|,
c=(r^2+w_j^2-w_k^2)/(2w_j r),

and X_k is determined. This follows by rotations fixing the resultant and regular disintegration (the formulas are continuous in T, so hold for the coarea family at every small T). All latitude heights stay uniformly inside (-1,1). At T=0 the reference has full rotated weighted-triangle support, so Section 3 gives its harmonic kernel.

We extend the two-step smoothing argument of the equal-weight theorem, now allowing different latitude heights, including right angles and endpoint-degenerate two-step boundaries. Write

G_ij(x,y)=|T-w_i x-w_j y|^2-w_k^2.

The conditional P_ij has formal coarea kernel delta(G_ij(x,y))/D_ij,T(x) relative to sigma(y), with D_ij,T(x)=C_d(1-c^2)^((d-3)/2)/(2w_j r) positive, uniformly bounded above/below, and uniformly approaching a constant as T->0.

For any two-step path i->j->l (l may equal i), let a=T-w_i x, b=T-w_l z, lengths r,r', normalized axes u,v, angle gamma. Let c,c' be the latitude heights of the intermediate y determined by the first and reversed second pair constraints. The bare product coarea integral is

J_T(x,z)=C'_d/(4 w_j^2 r r' sin gamma) * (1-q)^((d-4)/2) 1_{q<1},
q=c^2+((c'-c cos gamma)/sin gamma)^2.

The actual density K_ijl,T of P_ij P_jl has the same product integral with weight 1/(D_ij,T(x) D_jl,T(y)). These are smooth uniformly positive factors converging to constants. The formula follows by taking the two orthonormal coordinates in span(a,b), as in the equal-weight proof. There is no singular mass at nonregular points: dependence of the two tangential constraints in y requires b in span(a,y), also including parallel axes. For fixed x,y the second-step z is uniform on a latitude with normal T-w_j y. Its intersection with the affine plane (T-span(a,y))/w_l has zero surface measure; in d>=4 its dimension is at most one, and in d=3 the planes cannot coincide since that would imply (T-w_j y) dot y=0, impossible for |T|<w_j. Thus the regular coarea formula accounts for all the mass.

**Uniform L^p estimate.** We prove row bounds for p=3/2 (column bounds follow by reversing the path and using the adjoint pair operators and the bounded marginal densities). For fixed x, change z to v=(T-w_l z)/r', a diffeomorphism with uniformly bounded Jacobian/inverse since T is interior to the radius-w_l ball; the inverse length is r'(v)=T dot v+sqrt(w_l^2-|T|^2+(T dot v)^2). Hence c'(v) is C^2-close to a constant c'_0 and c is uniformly close to c_0 as T->0. Both stay a fixed distance from +/-1. Write v=cos gamma u+sin gamma omega, with omega perpendicular unit. On compact interior gamma intervals, q is smooth and converges in C^1 to its constant-height counterpart. The equation q=1 at zero target is

1-c_0^2-(c'_0)^2-cos^2 gamma+2c_0 c'_0 cos gamma=0.

The two cos gamma roots c_0 c'_0 +/- sqrt((1-c_0^2)(1-(c'_0)^2)) are distinct. Interior angular roots are simple, so near them 1-q is comparable to distance to the unique perturbed root on its supported side. Away from roots the formula is bounded.

For completeness handle gamma near zero, where a root can approach the endpoint (the near-pi argument is identical). Write S=c'(u)-c and

(c'-c cos gamma)/sin gamma = S/sin gamma + R(gamma),
R(gamma)=[c'(v)-c'(u)+c(1-cos gamma)]/sin gamma.

For a fixed sufficiently small angular neighborhood and small T, R is uniformly small, with uniformly bounded derivative, since c'(v) is C^2-close to constant. If c'_0!=c_0, |S| is bounded below and there is no support near zero. If c'_0=c_0, then S is small. If S=0, q stays uniformly below 1. Otherwise let b0=sqrt(1-c^2), bounded below. For gamma<<|S| the quotient has absolute value >b0 and there is no support; for gamma>=C|S| with a sufficiently large fixed C it is bounded away from b0. In the intermediate region gamma comparable to |S| and the quotient near magnitude b0, its sign is that of S and its derivative is -S cos gamma/sin^2 gamma+R', of opposite sign and magnitude comparable to 1/|S|. Hence it crosses the level |quotient|=b0 once at gamma_* comparable to |S|, and on the supported transition side

1-q >= c_const min(1,(gamma-gamma_*)/|S|).

This follows from the derivative bound in a fixed band about the threshold; outside that band the left side is already bounded below. The same proof for delta=pi-gamma uses S=c'(-u)+c. These estimates include S=0 and all right-angle cases.

The worst divergence of J is sin(gamma)^(-1)(1-q)^(-1/2), the latter factor only necessary in d=3. Interior boundary singularities to the pth power are integrable since p<2. Near a possible endpoint transition, with spherical volume sin^(d-2)(gamma), the integral bound is

C int_(gamma_*)^(C|S|) gamma^(d-2-p) ((gamma-gamma_*)/|S|)^(-p/2) d gamma
 <= C' |S|^(d-1-p),

uniformly finite since p<d-1 and p<2. Outside transitions near endpoints only the sin(gamma)^(-1) factor is needed, also integrable to power p. This proves uniform row L^(3/2) bounds for all two-step paths and their reverse columns.

**Norm convergence and smoothing.** For each path, away from thin fixed neighborhoods of x dot z=+/-1 and the zero-target interior boundary roots, the kernel converges uniformly by its explicit formula and the weight factors converging to constants. The omitted sections have uniformly small sigma measure, and Holder with the uniform L^p bounds makes their row/column L^1 mass uniformly small. After conjugating by sqrt(p_i,T), the block C_T^2 (finite sums of such kernels) thus converges in norm by Schur's test; C_0^2 is compact by truncating its L^p kernels and using the same row/column tail bound. C_0 itself is self-adjoint compact. Strong convergence C_T->C_0 follows on continuous functions by the uniformly continuous latitude geometry and extends by boundedness to L^2. Norm convergence follows from the finite-rank projection argument using C_T^2, as in the equal-weight proof.

Finally the row/column L^(3/2) bounds on the disjoint union of the three spheres give C_T^2:L^1->L^(3/2) and L^3->L^infty, hence by interpolation L^2->L^6. A second application gives C_T^4:L^2->L^infty. Conjugation by the bounded marginal factors does not change these estimates. Thus all operator hypotheses of Section 1 hold.

## 6. Sharpness and uniformity

If the polygon inequality fails, even the uniform laws cannot have a zero weighted sum. At equality the equality case of the Euclidean triangle inequality forces every smaller-weight slot antipodal to the largest-weight slot almost surely in a centered mix. Arbitrarily small centered unequal densities violate this (take one uniform and another with a nonzero degree-two harmonic perturbation). This includes n=2.

In d=2 a strict weighted triangle at zero sum has just two orientation orbits (rotations/reflections of one labeled triangle (z_1,z_2,z_3)). In any coupling its mode-k marginal Fourier coefficient vector lies in the complex span of (z_i^k)_i and (conj(z_i)^k)_i: condition on the orientation and take the kth rotational Fourier coefficient. This span has dimension at most two, so for k=2 choose an arbitrarily small complex vector outside it. The corresponding densities 1+2 Re(c_i exp(-2i theta)) are positive, centered, near uniform, with precisely that vector of second Fourier coefficients. They cannot be jointly mixed. For d=2,n=4 with equal weights, centered zero-sum quadruples pair antipodally (two unit vectors with a prescribed nonzero sum are uniquely determined up to interchange), so identical densities 1+epsilon cos(3theta) fail. These prove necessity in every excluded case.

The local construction is also stable when the weights vary near a fixed admissible positive list. For the smooth reference families, adjust the same designated pair using the perturbed lengths and the small change in total required after keeping other directions; the transverse direction formula remains smooth and pair submersions persist. For weighted triangles, the preceding coarea estimates depend continuously on the fixed lengths, and the endpoint-transition argument works uniformly for small changes of their constant heights (including a root meeting an endpoint); thus the same norm convergence and smoothing hold with weights tending to the base list. The known kernel basis E_T varies continuously with the weights as well. The inverse gap and positivity estimates therefore hold in a common neighborhood of each admissible weight list. A finite cover yields uniform tolerance on any compact set of admissible normalized weights.

This establishes the claimed exact local classification. The theorem concerns robustness for arbitrary heterogeneous marginal lists, not global weighted mixability of all spherical laws, and it does not claim uniform tolerances as a weight approaches zero or a polygon-equality boundary. No additional original problem count. A scoped search found no prior theorem of this form; independent review and broad priority pending.
