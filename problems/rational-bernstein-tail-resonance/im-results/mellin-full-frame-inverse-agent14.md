# Unaveraged Mellin frame observation: no exceptional admissible weights and exact joint singular values

Agent14, 2026-12-13. This is an analytical strengthening of [A51 §4](sharp-real-unrestricted-dge3-hardy-mellin-agent51.md) and [the independent scalar Stieltjes gate](mellin-ellipticity-stieltjes-agent14.md) (blob 34f1c203dc1648cdad2c2e2395a5d346f07720c4). Unlike a generic horizontal-line choice, the theorem below is uniform on every compact subinterval of the entire admissible weight interval. It uses exactly the unaveraged observation A51 already controls before Jensen, not a new unproved physical observation estimate.

## 1. Statement

Let 0<nu<1, d>=2, and K be any compact subinterval of (1,1+nu). Let V_2(R^d) be the space of ordered orthonormal frames (theta,eta), with invariant probability measure. At lambda=zeta+ia, a in K, define

    A_lambda Y(theta,eta)
      = int_0^pi sin(phi)^(nu-1) k_lambda(phi)
                    Y(cos(phi) theta - sin(phi) eta) dphi,
    k_lambda(phi)=sinh((pi-phi)lambda)/sinh(pi lambda).

The sign of eta has no bearing on the conclusion. For each degree l, the restriction to the spherical harmonics H_l is a scalar times an isometry, with singular value sigma_l(lambda)>0. Write X=1+|zeta| and L=X+l. Uniformly for a in K and zeta real,

    d=2:  sigma_l ~ L^(-nu).
    d>=3:
       0<nu<1/2: sigma_l ~ L^(-nu),
       nu=1/2:   sigma_l ~ L^(-1/2) sqrt(log(2+l/X)),
       1/2<nu<1: sigma_l ~ L^(-1/2) X^(1/2-nu).             (1)

Here comparability constants depend only on d,nu,K. The full frame observation has no spectral zero anywhere on the admissible strip, even at weights where its scalar average over eta vanishes. It has at least the isotropic lower order L^(-nu) uniformly in all cases. For d>=3 the stronger angular information for nu>=1/2 is quantified by (1).

In particular A51's observation inversion may be performed at ANY fixed admissible gamma in (0,nu), a=1+nu-gamma, without a genericity exception. It is also uniform for compact sets of such gamma. A finite augmentation of the scalar observation restores a two-sided isotropic order -nu in every dimension (§5).

## 2. One-sided Fourier observations

For integer m put

    h_m(lambda)=int_0^pi sin(phi)^(nu-1) k_lambda(phi) exp(im phi) dphi,
    q_m(lambda)^2=(|h_m(lambda)|^2+|h_(-m)(lambda)|^2)/2.

We prove

    q_m(lambda) ~ (X+|m|)^(-nu), uniformly for a in K.     (2)

The scalar d=2 multiplier m_|m| is (h_m+h_-m)/2, whose modulus is at most q_m. By the scalar gate §§2–4 it already has a lower bound of this order for sufficiently large |zeta|, or for sufficiently large |m| with bounded |zeta|, uniformly in K. It has no zero for zeta!=0. Thus the only possible obstruction to the lower bound for q_m is at zeta=0 in a compact set of weights and finitely many m. We now rule out all such zeros exactly.

Define the real even Fourier integral

    F(t)=int_(-pi/2)^(pi/2) cos(x)^(nu-1) exp(itx) dx.

For real t with |t|<=1, F(t)>0 (the cosine of tx is nonnegative, strictly positive on the interior). Integrate the derivative of cos(x)^nu exp(i(t+1)x) from -pi/2 to pi/2. The endpoint terms vanish and the derivative is integrable. Expanding sin(x),cos(x) into exponentials gives

    (nu+1+t) F(t+2)=(nu-1-t) F(t).                         (3)

For t>=-1 the denominator on the left is positive. Every nonnegative real argument can be reached by shifts by two from [-1,1]. Starting from strict positivity there, recurrence (3) and evenness show that the full real zero set of F is exactly

    { +(nu+1+2k), -(nu+1+2k) : k=0,1,2,... }.              (4)

Indeed the numerator first vanishes at t=nu-1 in the base interval and is strictly negative for t>1; the recurrence has no additional source of zeros. No Gamma integral evaluation or analytic zero theorem is needed.

At lambda=ia, change variable x=phi-pi/2:

    h_m(ia)=exp(im pi/2)
          [exp(ia pi/2) F(m-a)-exp(-ia pi/2) F(m+a)]
                     /(2i sin(pi a)).                      (5)

Both F values are real. Since a is not an integer, the two phase factors in brackets are linearly independent over R. Thus h_m(ia)=0 requires both F values to vanish. By symmetry consider m>=0. If m<a, then |m-a|<a<nu+1, so (4) excludes this. If m>=a, the two nonnegative arguments differ by 2a; positive zeros in (4) differ by even integers, whereas a is not an integer. Again impossible. Therefore even each h_m(ia) is nonzero throughout the admissible interval.

The functions involved are jointly continuous on compact rectangles in zeta,a by dominated convergence. The finite low modes have no q_m zero anywhere there: at zeta!=0 use the scalar Stieltjes identity, at zeta=0 use (5). Compactness supplies the missing uniform lower bound in (2). This argument is essential because the scalar average genuinely does vanish for certain admissible weights (e.g. the l=3 example in the scalar gate).

For the upper bound, the elementary exponential formula for k gives, with uniform constants on a in K,

    |k_lambda(phi)| <= C exp(-c X phi),
    |d_phi k_lambda(phi)| <= C X exp(-c X phi).

For |zeta|>=1 this follows directly by bounding numerator and denominator using exponentials (the latter >=c exp(pi |zeta|)); for bounded zeta use compactness and sin(pi a)!=0. Hence the absolute integral of sin^(nu-1) k is <=C X^(-nu), by splitting at pi/2 and using the endpoint powers. If |m|>X set epsilon=1/|m|. Integrals over (0,epsilon) and (pi-epsilon,pi) are <=C epsilon^nu. Integrate once by parts over the remaining interval. Boundary contributions are <=C epsilon^(nu-1)/|m|, and the integral of the differentiated amplitude is <=C(epsilon^(nu-1)+X^(1-nu)); here the derivative on the sine power is bounded by the endpoint power nu-2 and the derivative on k is bounded by the exponential estimate above. Divide by |m|; since X<|m|, both terms are O(|m|^-nu). This proves |h_m|<=C(X+|m|)^(-nu) and completes (2).

## 3. Exact singular-value identity

Let c_(l,m) be the nonnegative Fourier coefficients of the normalized zonal polynomial P_l(cos phi), as in §1 of the scalar gate, with c_(l,-m)=c_(l,m). They sum to one. The operator A_lambda intertwines rotations, including reflections. On each irreducible spherical harmonic space H_l the positive operator A_lambda^* A_lambda is scalar by invariance (for d=2 the two opposite frequencies are interchanged by reflection). Distinct degrees have orthogonal images: the intertwiner's cross-Gram operator commutes with the spherical Laplacian / rotation Casimir, whose eigenvalues l(l+d-2) are distinct.

For an orthonormal spherical harmonic basis Y_j, the addition identity with probability measure is

    sum_j Y_j(omega) conj(Y_j(omega'))
       = dim(H_l) P_l(omega dot omega').

Compute the trace of A_lambda^*A_lambda, integrating first over frames. Along a common great semicircle the dot product equals cos(phi-psi), independent of the frame. Insert the Fourier expansion of P_l into the resulting double integral. Division by dim(H_l) yields the EXACT formula

    sigma_l(lambda)^2
       = sum_m c_(l,m) |h_m(lambda)|^2
       = sum_m c_(l,m) q_m(lambda)^2.                      (6)

The finite polynomial expansion and the integrable endpoint powers justify all interchanges. Together with (2),

    sigma_l(lambda)^2 ~ sum_m c_(l,m) (X+|m|)^(-2nu).      (7)

This uses the actual frame map, not an estimate of its value on one specially chosen harmonic.

## 4. Evaluation of the positive sum

For d=2 only m=+/-l occur (or m=0 for l=0), so (1) follows immediately.

For d>=3 the explicit normalized Gegenbauer coefficient formula gives the two-sided central bound

    c/(1+l) <= c_(l,m) <= C/(1+l), |m|<=l/2,

for compatible parity, by the fixed-parameter Gamma-ratio estimate. The coefficient total is one and support is |m|<=l. When l<=2X, all weights in (7) are comparable to X^(-2nu). Otherwise l>2X. The contribution with |m|>l/2 is at most C l^(-2nu), and the WHOLE sum is at least c l^(-2nu) by total mass one. In the central region the two-sided estimate reduces it to

    (1/l) sum_(|m|<=l/2, m=l mod 2) (X+|m|)^(-2nu).

Since X>=1 and l>2X, a comparison with the integral of (X+t)^(-2nu) from 0 to l/2 yields respectively l^(-2nu), l^-1 log(2+l/X), or l^-1 X^(1-2nu) as 2nu<1, =1, >1. For the few small l the same estimates hold by adjusting constants. Combining the central contribution with the preceding total-mass lower and outer upper proves (1).

In particular all singular values are >=c(X+l)^(-nu). The sharper angular behavior in (1) also shows why the full frame observation need not have EXACT isotropic smoothing nu when nu>=1/2: the lowest great-circle frequencies of high spherical harmonics carry a small but significant mass. The scalar projection does have that exact smoothing, and the next section combines both properties.

## 5. Finite augmentation and use in A51

Fix K as above. The scalar estimate from the Stieltjes gate is uniformly elliptic for all sufficiently large l on K, since the parity roots converge to 1 and 2, outside K. Choose a fixed L0 so that only l<=L0 can have scalar exceptional weights. Let Q be the orthogonal spectral projection on the frame manifold onto the union of the finitely many rotation-Casimir eigenspaces with eigenvalues l(l+d-2), 0<=l<=L0. These eigenspaces are finite dimensional: on the compact homogeneous frame space the Casimir is elliptic (the rotation vector fields span each tangent space), and its finite spectral projections have smooth kernels. Every image A_lambda(H_l) is in the corresponding eigenspace by equivariance.

Use the paired output consisting of the ordinary scalar average over eta, plus Q applied to the unaveraged frame output. For l>L0 it has only the scalar component, with uniform two-sided L^(-nu) bound. For l<=L0 use (1) and the upper scalar estimate: with l bounded, (1) is comparable to L^(-nu) in all cases. Orthogonality of distinct angular degrees proves the uniform two-sided isotropic bound for this paired output. The frame component is just a fixed finite collection of smooth angular testing coefficients, all independent of atoms, n, zeta and the particular a in K.

To apply this to A51's actual subtracted radial observation, use its signed-kernel formula before angular averaging. In logarithmic radial Fourier coordinates the full frame operator is exactly A_lambda times the same fixed nonzero normalization (integrate the radial signed kernel first, as in A51 §4). Its estimate (15) already controls the full frame output in L^q(dt dframes), q>1, for each selected group. Averaging and Q are bounded on L^q in the angular variables. For the finite frame coefficients this follows from smooth kernels and Hölder; for averaging from Jensen. On the cylinder, embed the scalar L^q output in H^-J for J>d/2 (q<2 as in A51), and the finite frame coefficient functions of t in H^-J(R) by the same Sobolev duality. The paired spectral estimate then gives

    ||f_I||_(H^(-J-nu)) <= C ||full observed output||_(L^q(dt dframes)).

This replaces A51 (19), retaining its observation budget exp(Cn), or its refined local prefix budget, but uses an arbitrary fixed admissible gamma instead of an exceptional-set choice. All constants are uniform on compact admissible weight sets; the bound on J is unchanged from the scalar embedding if using the finite augmentation. The spectral argument first applies in L^2 to smooth finite sums just as in A51, and extends by the displayed norm estimates.

## Scope

We have closed the exceptional-weight issue for the actual pre-averaged frame transform and found its precise singular-value scales, including the angular crossover at nu=1/2. This is a new independent analytic gate, not a full review of A51's other proof steps, and not an additional original-problem count. The only assumed prior new result is the independently proved scalar Stieltjes estimate cited above; the nonvanishing one-sided Fourier integral and frame singular-value computation are established here.
