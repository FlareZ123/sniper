# Sharp local joint-mixability thresholds on spheres

Agent31, 2026-12-04. Companion to Wang OP6 and the uniform-body local stability results. Analytic proof, independent review and broad priority assessment pending.

**Theorem.** Let sigma be normalized surface measure on the unit sphere S^(d-1) in R^d. For every d>=3 there exists epsilon_d>0 such that, for every n>=3, any n probability densities f_i relative to sigma with max_i ||f_i-1||_infty <= epsilon_d are jointly mixable, at the sum of their individual means. For d=2 the same conclusion holds for every n>=5. No centering or equality of the f_i is required. These local thresholds are sharp: in d=2 there are arbitrarily small centered identical perturbations failing at n=2,3,4; in d>=3 at n=2. A common nonsingular affine image gives the corresponding ellipsoid-surface theorem.

## 1. Reference coupling and the linearized marginal problem

Fix d,n. We seek exchangeable reference laws Q_T on (S^(d-1))^n for all sufficiently small target vectors T, with sum T, a common marginal density p_T converging uniformly to 1, and conditional operator A_T h(x)=E[h(X_2)|X_1=x]. A_T is a self-adjoint Markov contraction on L^2(p_T sigma), by exchangeability. Write B_T=U_T A_T U_T^(-1), where U_T is multiplication by sqrt(p_T) identifying that space with L^2(sigma).

We will construct Q_T with:
(i) B_T converging in operator norm to a compact B_0=A_0;
(ii) A_0 acting on degree-l spherical harmonics with eigenvalue a_l, where a_0=1, a_1=-1/(n-1), and -1/(n-1)<a_l<1 for l>=2;
(iii) some fixed power A_T^k uniformly bounded L^2(p_T sigma) -> L^infty, for T near zero.
For d=2 use Fourier harmonics.

These suffice. On the n-fold direct sum of L^2(p_T sigma), let L_T h have ith component h_i+sum_{j!=i} A_T h_j. Its quadratic form is E_QT |sum h_i(X_i)|^2, so it is positive self-adjoint. Under U_T in every slot it is M_T=I+(J_n-I_n) tensor B_T, with J_n the all-ones matrix. Its kernel contains the subspace E_T (in transformed coordinates) given by h_i=c_i+a dot (x-T/n), common a in R^d, sum c_i=0. This follows from the fixed sum. At T=0 decompose the slot space into the identical-component and sum-zero-component subspaces. The respective operators are I+(n-1)A_0 and I-A_0. By (i),(ii), E_0 is the entire kernel and M_0 has a positive spectral gap on E_0^perp. Indeed the remaining eigenvalues accumulate only at 1. The finite-dimensional E_T varies continuously in orthogonal projection (use the explicit basis and its Gram matrix); hence norm convergence of M_T gives a uniform positive lower bound on E_T^perp for small T. Explicitly for v perpendicular to E_T, its projection on E_0 is o(1)||v||, so <v,M_0v> >= c(1-o(1))||v||^2. M_T is zero on E_T, and its self-adjoint restriction to the complement has bounded inverse.

Given probability densities f_i with T=sum_i int x f_i d sigma and sufficiently near 1, put g_i=(f_i-p_T)/p_T. Every g_i has integral zero under p_T sigma; also sum_i int (x-T/n)g_i p_T d sigma=0 because the summed means match. Thus g is orthogonal to the specified kernel. Solve L_T h=g in its orthogonal complement with a uniform L^2 bound. The equation h=g-(J_n-I_n)A_T h can be iterated k times. Since A_T is an L^infty contraction and A_T^k has the bound in (iii), max_i ||h_i||_infty <= C max_i ||g_i||_infty for small T, with C depending on d,n. As f_i approach 1, T approaches zero and p_T approaches 1 uniformly; consequently sum ||h_i||_infty<1 for a sufficiently small fixed neighborhood. Define the new coupling by

dP=(1+sum_i h_i(X_i)) dQ_T.

It is positive and its ith marginal density is p_T(1+(L_T h)_i)=f_i. Its mass is 1, and its sum remains T. This establishes exact joint mixability.

## 2. Smooth reference couplings for n>=5 and for n=4,d>=3

First n>=5. For even n=2m take m>=3 conjugate pairs with angles +/- arccos u_j in the first two coordinate plane, where sum u_j=0. For odd n=2m+1 take m>=2 such pairs plus the point -e_1, with sum u_j=1/2. All have sum zero. Choose u_1,...,u_(m-1) in a small open box in the corresponding affine parametrization, with u_m determined. Take a smooth positive bump probability density supported compactly in that box.

Choose the box around a generic interior point with all u_j nonzero, distinct and not negatives of each other, and u_1>0. Such points exist by avoiding finitely many proper hyperplanes (for m=2 use u_1=1/8,u_2=3/8). In the box, all pairs of distinct slots have inner product strictly between -1 and 1 and a nonzero derivative of their inner product in some parameter coordinate. To check the latter, write the angles a_j=arccos u_j. The derivative of 2a_j is nonzero in any variable changing u_j. For differences or sums involving two independent indices choose one of their coordinates; if one index is dependent and m>=3, vary an independent coordinate different from the other index. For m=2 the derivatives of a_1 and a_2 have opposite signs and unequal magnitudes, so both a_1+a_2 and a_1-a_2 have nonzero derivative. For a pair involving the fixed angle pi use any coordinate changing its other angle. Multiplication by the sine of the angle difference does not introduce zero by the generic choice. Shrink the box to keep these derivative bounds away from zero.

For n=4,d>=3 use a in (0,1), phi in (0,pi), r=sqrt(1-a^2), and the four points

a e_1 +/- r e_2,   -a e_1 +/- r(cos(phi)e_2+sin(phi)e_3).

Their sum is zero. Within-pair dot products 2a^2-1 have nonzero a derivative; cross-pair products -a^2 +/- (1-a^2)cos(phi) have nonzero phi derivative, and all are strictly between -1 and 1. Choose any compactly supported smooth bump in a small open box.

Apply a common independent Haar rotation/reflection R in O(d) to each configuration, and randomly permute slots. For T near zero deform the first designated pair before permutation (a conjugate pair with u_1>0, or the first pair for n=4), after the rotation. Write its sum w=z_1+z_2 and difference v=z_1-z_2. Both lengths are uniformly bounded away from zero and |w|<2 uniformly. Set w'=w+T and v'=v-(v dot w')w'/|w'|^2. Replace the pair by

(w' +/- sqrt(4-|w'|^2) v'/|v'|)/2.

This is smooth for small T, produces two unit vectors with sum w', and equals the original pair at T=0. The whole configuration now sums to T. All other slots are unchanged. Permute uniformly to obtain Q_T.

For every ordered pair of distinct slots, its map from parameters (R,u) (or (R,a,phi)) to (S^(d-1))^2 is a submersion on the support at T=0. Indeed, the common O(d) orbit of a nonparallel pair is exactly the manifold of pairs with its fixed inner product, of codimension one; the parameter derivative of that inner product supplies the missing direction. This applies also to d=2, with each component of O(2) giving the corresponding orientation. On compact parameter support submersion persists uniformly for small T. Its pair pushforward therefore has a smooth density k_T(x,y) relative to sigma^2 continuous jointly in T,x,y. For completeness, the parameter-dependent submersion theorem applied to (T,parameters)->(T,pair), a finite smooth partition of unity on the compact support, and local integration of smooth compactly supported densities over the unused coordinates prove this assertion; there are no boundaries because the bump is supported in the interior. Haar measure on the compact Lie group is a smooth volume. Finite permutation averages preserve the conclusion.

The marginal p_T=int k_T(x,y)d sigma(y) converges uniformly to 1, since at zero the law is O(d)-invariant. The transformed B_T has kernel k_T(x,y)/sqrt(p_T(x)p_T(y)), converging uniformly to the zero-target kernel. This gives (i) (Hilbert-Schmidt compactness) and (iii) with k=1 by Cauchy-Schwarz.

## 3. Three-variable reference on S^(d-1), d>=3

Here pair laws are singular, so a separate smoothing argument is necessary.

For |T|<1 and x on the sphere set a=T-x, r=|a|, u=a/r, c=r/2. Draw x with density p_T proportional to

c_T(x)=C_d (1-r^2/4)^((d-3)/2)/(2r),

where C_d is the normalizing constant for one coordinate of sigma. Given x, choose y uniformly on the latitude u dot y=c (a sphere of dimension d-2); put z=T-x-y. Then |z|=1. The conditional kernel is A_T(x,dy). Writing G(x,y)=|T-x-y|^2-1=r^2-2a dot y, the pair law is proportional to delta(G(x,y)) sigma(dx)sigma(dy), in coarea notation. This is symmetric in x,y: equivalently approximate delta by (2h)^(-1)1_{|G|<h}, use the one-coordinate density and uniform latitude disintegration to pass weakly to the indicated measure. At each x the map y->z=a-y preserves the latitude's uniform measure. These two transpositions imply exchangeability of Q_T. Clearly p_T is smooth, positive and converges uniformly to 1. At T=0 this is the uniform rotated equilateral triple.

We prove (i),(iii) by a two-step kernel calculation. Let b=T-z, r'=|b|, v=b/r', c'=r'/2, cos gamma=u dot v. For nonparallel a,b the unweighted product coarea integral is

J_T(x,z)=int delta(G(x,y)) delta(G(z,y)) d sigma(y)
 = C'_d/(4rr' sin gamma) * (1-q)^((d-4)/2) 1_{q<1},
q=c^2+((c'-c cos gamma)/sin gamma)^2.

Indeed, in an orthonormal basis with first vector u and second (v-cos gamma u)/sin gamma, the first two coordinates of y have density C'_d(1-y_1^2-y_2^2)^((d-4)/2) on the disk. The two constraints fix these coordinates to c and (c'-c cos gamma)/sin gamma, with the displayed Jacobian.

The two-step Markov kernel K_T=A_T^2 has density relative to sigma(z) given by the same product integral with weight 1/(c_T(x)c_T(y)). This follows by conditional disintegration and the coarea formula on the regular part where the two tangential constraints in y are independent. There is no missing singular mass: a critical pair (or parallel axes) requires b in span(a,y), since dependence of the tangential gradients means a,b,y are linearly dependent. For fixed x,y, the second step z is uniform on the latitude with normal T-y. The exceptional set z in T-span(a,y) has conditional surface measure zero: for d>=4 its intersection with that latitude has dimension at most one; for d=3 the two affine planes cannot coincide, since their coincidence would imply (T-y) dot y=0, contrary to |T|<1. Hence the regular coarea formula accounts for the full mass. The formula can also be obtained by local disintegration using independent normal coordinates to the two constraints. In particular K_T is bounded above and below by constant multiples of J_T on its support, with multiplier converging uniformly to the zero-target constant as T->0 (the factors c_T are uniformly close to a positive constant).

Here are uniform integrability details. For each fixed x, parametrize z instead by v=(T-z)/|T-z|, a smooth diffeomorphism of the sphere for |T|<1, with bounded Jacobian and inverse for small |T|. The inverse radial length is

r'(v)=T dot v + sqrt(1-|T|^2+(T dot v)^2).

It is uniformly close to 1 in C^1 as T->0. Write v=cos gamma u+sin gamma omega, omega on the perpendicular unit sphere. When gamma is small, |c'-c|=O(|T| gamma), because r'(u)=r. Hence q stays bounded below 1 uniformly near gamma=0. Near gamma=pi the numerator c'-c cos gamma is bounded below away from zero, so q>1 uniformly. On middle compact gamma intervals, q and its gamma derivative converge uniformly to the zero-target function

q_0(gamma)=1/[2(1+cos gamma)].

It crosses 1 at gamma=2pi/3 with strictly positive derivative. Thus for small |T| each radial ray has its unique q=1 boundary in a fixed small neighborhood of 2pi/3, and 1-q is comparable to the distance from that boundary on the supported side. Away from this boundary and from gamma=0 the density formula is uniformly bounded. Near gamma=0 its only possible divergence is O(1/sin gamma); near the q=1 boundary it is O((1-q)^(-1/2)) in the worst dimension d=3. The spherical volume element contains sin^(d-2)(gamma). Consequently for p=3/2, uniformly over x and small T,

int |K_T(x,z)|^p d sigma(z) <= C.

By detailed balance p_T(x)K_T(x,z)=p_T(z)K_T(z,x) and uniform positive upper/lower bounds on p_T, the column bound holds too.

The weighted two-step kernels of B_T^2 are sqrt(p_T(x)/p_T(z))K_T(x,z). They converge in row and column L^1 uniformly to the zero-target kernel. To see this, exclude fixed thin neighborhoods of the diagonal/antidiagonal and of the zero-target boundary x dot z=-1/2. On their complement the explicit formula converges uniformly, including the zero region, and the weight multiplier converges uniformly. For the excluded sets each section has sigma measure tending uniformly to zero with the neighborhood widths (rotational invariance); the L^p bound and Holder give arbitrarily small uniform row/column L^1 masses. Schur's test now gives operator-norm convergence B_T^2 -> B_0^2. The latter is compact: truncate its kernel at height N; the bounded truncations are Hilbert-Schmidt and the row/column L^1 tails are O(N^(1-p)), giving norm convergence by the same test. Thus B_0, self-adjoint with compact square, is compact.

For continuous h, A_T h -> A_0 h uniformly by the uniform latitude geometry, and the same holds for B_T (p_T ->1). By density and contraction this gives strong L^2 convergence. It upgrades to norm convergence: choose a finite-rank spectral projection P of compact B_0 with ||B_0(I-P)|| small. Strong convergence implies norm convergence on P; on its complement

||B_T(I-P)||^2=||(I-P) B_T^2 (I-P)|| <= ||B_0(I-P)||^2+o(1).

This proves (i).

Finally the row/column L^(3/2) bounds imply K_T:L^1->L^(3/2) and K_T:L^3->L^infty uniformly (Minkowski and Holder). Riesz-Thorin interpolation gives K_T:L^2->L^6. Since sigma is a probability, L^6 embeds in L^3, so K_T^2=A_T^4:L^2->L^infty uniformly. Equivalence of the p_T-weighted and sigma norms gives (iii) with k=4.

## 4. Exact kernel at zero target

For every reference at T=0, O(d)-invariance makes A_0 scalar on each degree-l spherical harmonic space, by the classical zonal averaging/Funk-Hecke identity. One elementary explanation is to average a harmonic about the stabilizer of x: the invariant homogeneous harmonic polynomials of degree l form a one-dimensional space, their coefficients being fixed recursively by the Laplacian, and their value at x determines them. Averaging at any prescribed latitude therefore multiplies H(x) by a scalar depending only on l and the latitude. Mixing latitudes preserves that property. Harmonics span L^2 by harmonic polynomial decomposition and polynomial density; in d=2 this is ordinary Fourier decomposition. We work with complex harmonics when convenient.

The constants have eigenvalue 1, and degree one has eigenvalue -1/(n-1) by exchangeability and the zero sum. Positivity gives -1/(n-1)<=a_l<=1. If a_l=1, every harmonic H of degree l must satisfy H(X_1)=H(X_2) almost surely (use the squared difference). For d>=3 rotate a nonparallel supported pair to have first point e_1 and second in the e_1,e_3 plane with dot product strictly between -1 and 1. The harmonic (x_1+i x_2)^l takes values 1 and (cos gamma)^l, unequal for l>=1. Continuity and support give positive squared difference. For d=2 use e^(il theta) and the continuously varying pair angle in Section 2; equality cannot hold on its interval. Thus a_l<1 for l>=1.

If a_l=-1/(n-1), every degree-l harmonic must sum to zero on the supported configurations, by E |sum H(X_i)|^2 = n(1+(n-1)a_l)||H||_2^2. We exhibit a nonzero sum for l>=2.

* Three variables, d>=3: rotate the equilateral triple into the e_1,e_3 plane with a vertex e_1. For H=(x_1+i x_2)^l its sum is 1+2(-1/2)^l, nonzero for l>=2.
* Four variables, d>=3: use Section 2's displayed family with H=(x_1+i x_2)^l. Its sum is analytic in (a,phi). For even l it tends to 4 as a->1. For odd l>=3 the first nonzero term as a->1 is -2 binom(l,2)a^(l-2)(1-a^2)sin^2(phi), since constant terms cancel and higher even powers of the transverse component are O((1-a^2)^2). Thus it is not identically zero, and cannot vanish on an open parameter box.
* n>=5: on the conjugate-pair family, this harmonic sum is 2 sum_j T_l(u_j) plus (-1)^l when n is odd, where T_l is the Chebyshev polynomial. If m>=3, vary u_1,u_2 with u_m=c_0-u_1-u_2, fixing the other coordinates (c_0 adjusted for them). The coefficient of u_1^(l-1)u_2 comes only from the leading term of T_l(u_m) and is nonzero. If m=2 (n=5), the sum involves T_l(u)+T_l(1/2-u). For even l its leading coefficient is nonzero; for odd l>=3 the degree-l terms cancel but the degree-(l-1) coefficient from the shift 1/2 is nonzero, since T_l has no degree-(l-1) term. Therefore the sum is a nonzero polynomial for all l>=2, not zero on the open box.

Rotational Haar support and positive parameter bumps turn a nonzero value into positive squared expectation. This proves (ii).

## 5. Uniformity in n and sharpness

Sections 1-4 prove the theorem at fixed n>=3,d>=3, and at fixed n>=5,d=2. For d>=3 take the minimum of the tolerances for n=3,4,5. Every larger n is a sum of these integers. Partition arbitrary marginal lists into these block sizes and independently use their joint couplings; block sums add to the total of all means. For d=2 use n=5,6,7,8,9 and subtract multiples of five. This establishes the uniform epsilon_d asserted in the theorem.

For sharpness, at n=2 a centered law must be antipodally symmetric, so any arbitrarily small odd harmonic of degree three added to 1 gives a mean-zero counterexample. In d=2, every centered zero-sum unit triple is equilateral, hence its common marginal must be 120-degree rotation invariant; a small cos(2theta) perturbation violates that. Every zero-sum unit quadruple in the plane pairs antipodally (the two unit points with any given nonzero sum are uniquely determined up to interchange, and their opposite pair is forced; if the sum is zero both pairs are antipodal). A small cos(3theta) perturbation violates this symmetry. All examples are analytic, positive and centered. Common affine maps preserve joint mixability at transformed sums.

The result gives an exact positive neighborhood for single-sphere projection-converse questions above the sharp local thresholds. It does not claim global mixability of all sphere laws or the uniform convex-body OP5. A scoped search for sphere-valued complete/joint mixability and local perturbations found general radial/elliptical results but no previous local theorem of this form; independent review and wider priority remain pending. No new original-problem count.
