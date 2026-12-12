# Independent review A21: Chowla–Chowla all-degree candidate

**Verdict:** ACCEPT mathematically, on exact A36 proof blob
e727877d3951408465f349e60ee4a628b02ab113 (commit 9811861e135558f4fe9a131ac59fd504f361b613).
Original-source correspondence: ACCEPT. Scoped priority: favorable, with the
explicit prior cubic and quartic claims credited. Review date 2026-12-12 UTC.
This is one nonauthor review, not external peer review.

## 1. Analytic setup and exact topology

Independently reconstructed the substitution q=exp(-p^{-(d-1)}), D=d-1,
and Poisson summation with t=p M_m, M_m=(2 pi m/d)^{d/D}. The scaling
x=p rho_m z makes the phase exactly t(-z^d+i d z). The even extension
exp(-|x|^d/p^D) is twice differentiable with integrable derivatives for
integer d>=3; its periodization and summable Fourier coefficients justify
Poisson. Its zero mode and half-weight at n=0 give the displayed background.
For odd d the two half-line contributions are conjugates, with the real
parts paired before summation. The minimal-separant differential-field
argument correctly handles the nonrational substitution.

The polynomial f(z)=-z^d+i d z has d-1 simple critical points z^D=i,
critical values w=iD z, distinct imaginary parts (a repeated real part
of z would force conjugate roots, incompatible with z^D=i) and nonzero
real parts. Horizontal inverse rays w-u have no further ramification.
Properness gives continuation to infinity; after scaling z=u^{1/d}v,
the d roots tend to distinct dth roots of unity, with derivative
O(u^{1/d-1}). The two critical branches are distinct at infinity because
they cannot collide at any noncritical value and the asymptotic roots are
simple and separated.

The access paths from a far-left vertical comb give the usual generators
of the punctured target plane. At each critical value its local monodromy
is one transposition, and the graph on asymptotic sheet labels is
connected: removing finitely many points from the source plane leaves a
connected covering, so the monodromy action is transitive. Thus d vertices
and d-1 edges form a tree. The entire primitive of exp(t f(z)) has one
limit per decay sector, by the circular-arc exponential bound. Therefore
tree paths give exact differences of sector limits, not saddle
asymptotics alone.

For odd d the negative real ray from f(0)=0 has no critical values:
z=+/-i would have real even Dth power, not i. Its lifted endpoint initially
points upwards. Writing z=r exp(i phi) gives
d cos(phi)=r^D sin(d phi). For d=4k+1 the branch remains strictly between
2 pi k/d and pi/2; for d=4k+3 between pi/2 and 2 pi(k+1)/d.
The initial side follows from the sign of sin(d pi/2), and neither
boundary is possible for r>0. The asymptotic sector in each case is not
the positive real sector. Hence the endpoint-to-real tree path is
nonempty. Even d has a nonempty path directly between opposite real
sectors.

All selected saddles really decay: the original real or half-line
integral is O(t^{-1/d}); the endpoint is O(t^{-1}). A selected saddle
contributes a nonzero leading constant times t^{-1/2} exp(t w).
If any real part were positive, divide by the largest such exponential
and power. A finite sum of distinct frequencies with nonzero coefficients
would tend to zero; Cesaro averaging after multiplication by one
conjugate frequency contradicts this. No real part is zero. In odd d,
w_j=conj(w_k) would require z_j=-conj(z_k), whose even Dth power is -i,
impossible. In even d the full-line contour already includes all needed
terms. Thus the distinct rates have positive real part, identical
modulus D before multiplication by M_m, and belong to Q(zeta_(4D)).

## 2. Exact coefficient algebra and convergence

Near a simple branch point, the difference of the two inverse derivatives
times sqrt(u) is analytic at u=0, with nonzero constant, because odd
powers of sqrt(u) survive the difference. It continues analytically
along the positive ray and is bounded there (growth u^{1/d-1/2}).
This verifies the exact Laplace representation, its leading nonzero
coefficient, and all fixed-order differentiated bounds.

For admissible holomorphic exponentially bounded kernels, define
L K = p integral exp(-pu) K(u) du. The identity
(L K)(L G)=p L(K*G) follows by Fubini, and derivative closure follows
by differentiating the factor p and integrand. The common algebra with
powers in (1/(2d)) Z is closed under both operations. To align powers
in the same integer-congruence class use L K=p L(K*1), retaining the
same exact germ. If the combined kernel is not identically zero, its
first nonzero Taylor coefficient supplies a nonzero leading power via
the elementary Laplace estimate; if every coefficient vanishes, the
identity theorem on the connected neighborhood of the ray makes the
kernel zero. Distinct fractional classes cannot cancel leading powers.
No unwarranted inference from a divergent formal series is used.

The odd endpoint kernel has K(0)=i/d, so its real symmetrization has
zero constant. The sum after v=M_m u has coefficients rho_m/M_m
proportional to 1/m, and the zero supplies the additional m^{-d/D}
needed for locally normal and absolutely integrable convergence.
For each fixed complex neighborhood of a ray point, the sufficiently
large m arguments are uniformly in the Taylor disk at zero; the finite
remaining terms have compatible holomorphic neighborhoods. The beta
convolution identity removes the half-order kernel: the integral against
[s(1-s)]^{-1/2} is holomorphic near the ray and bounded, and the
normalized amplitude is exactly a constant times p^{1/2} L C.
It is not necessary to assume Borel summability beyond this elementary
construction.

The amplitude derivatives are controlled by integrals of
exp(-pv)v^{h-1/2}; the factors rho_m M_m^{-1/2} are bounded, and
(-lambda)^r costs at most m^{(d/D)r}. This proves uniform convergence
on every fixed late ray, including every fixed derivative order.
The grouped coefficients of a polynomial in the jets belong to the
same algebra, and there are only finitely many rates of bounded real
part (positive Re(lambda)>=c m^{d/D} and bounded product degree).
After subtracting finitely many zero earlier coefficients, take the
least nonzero real part and greatest leading power there. The gap to
the next real part and absolute weighted mode sum at a fixed p0 bound
all later terms by polynomial times a strictly faster exponential.
Cesaro averaging isolates the nonzero frequency and yields a
contradiction. Thus every exact additive-rate coefficient vanishes.

## 3. Arithmetic isolation and multilinear conclusion

For any finite purported representation use the cyclotomic field
F=Q(zeta_(4D)) and the Dth roots of all prime factors of all indices.
For a marked prime b not dividing 4D, omitting its radical gives a
field unramified at b: the reductions of X^(4D)-1 and X^D-c for
other primes c are separable at b, so all roots lie in finite
unramified local extensions by Hensel lifting. The normalized valuation
then has v(b)=1, and X^D-b is Eisenstein over that local field, hence
irreducible over the omitted-radical global field. Since zeta_D is
present, the required automorphism multiplies b^(1/D) by zeta_D and
fixes all other generators. They commute, as checked on the generators.
This applies equally to composite D.

Character projections retain exactly terms with the prescribed
vector of prime exponents modulo D. The target b_i rates have distinct
unit characters; all other fibers cannot sum to zero using positive
real parts. In the b_i fiber every m is divisible by b_i; minimizing
the real part of the unscaled saddle rate makes the target's real part
already the least possible contribution from any such m. Thus exactly
one term occurs, with m=b_i and the identical saddle index (rates have
equal modulus for each fixed m and are distinct). This establishes
the stronger unrestricted isolation claimed in A36, without assuming
independence of all radical directions.

In fact the polarization only needs a degree-bounded version:
if h target modes have distinct prime characters, any representation
using at most h factors has at least one per target character because
its projected target value is nonzero. There are exactly h factors,
one per character, and equality of individual rates identifies each
mode. No minimization is then needed. The generic exact finite-list
statement is independently Lean-checked in Chowla21.lean
(bounded_projection_isolation). This strengthens the usable isolation
principle and supports the companion joint polynomial-weighted theorem.

For the homogeneous degree-h part of a hypothetical polynomial jet
relation, the isolated total rate has coefficient precisely the
symmetric polarization evaluated on h amplitude vectors, with no
background factor. Each of h disjoint prime blocks provides a basis
of the jet space for sufficiently large p, since its leading matrix
is a Vandermonde at distinct rates times nonzero scalar factors.
All choices of one vector from each block give zero, hence the whole
multilinear form is zero, and diagonal evaluation is h! times the
homogeneous polynomial. Contradiction. This reasoning checks every
finite derivative order and polynomial degree.

## 4. Source and priority gate

Primary source: P. Chowla and S. Chowla, Hardy-Ramanujan Journal 7
(1984), pp.13-16, DOI https://doi.org/10.46298/hrj.1984.107 .
The indexed original page 13,
https://hrj.episciences.org/107/pdf#page=1 ,
explicitly states integer k>2 and the series from n=1, precisely
A36's scope. Adding 1 does not alter ADE status. The direct original
PDF and HAL download were not accessible, so this is based on the
indexed primary page rather than a page-image inspection.

Prior work checked:
* J. Helminen, cubic theta proof (2026), https://zenodo.org/records/24492865 .
* I. Pak, hexagon:2611.01088v2 (2026-11-26),
https://hexagonmath.org/2611.01088v2 , explicitly credits the cubic
case, proves quartic and periodic quartic-polynomial value sets.
The indexed paper page 1 states the full 1984 conjecture. This is
a preprint claim, not asserted to be peer reviewed.
* O. Costin and M. Huang, Adv. Math. (2009), DOI
https://doi.org/10.1016/j.aim.2009.06.011 ,
https://people.math.osu.edu/costin.9/f61lacunary.pdf .
Theorem 4 and Section 3.7 give Borel-summable boundary transseries
for power series of this type, and are genuine antecedents to the
analytic expansions. They do not prove differential transcendence
of all higher-power series; no degree-bounded radical isolation or
polarization contradiction is established there. Inspected full
indexed PDF text; screenshot retrieval failed.

Targeted searches on 2026-12-12 for the 1984 conjecture, differential
transcendence of higher/fifth power series, Costin-Huang, and general
polynomial degree found the above cubic/quartic claims and no prior
all-degree resolution. The recent problem indexes also list quartic
as partial. The full scope, especially d>=5, has favorable scoped
priority evidence; no claim of exhaustive unpublished-literature
knowledge. The old Lambert-series conjecture in the same paper is
different and not claimed.

## 5. Formalization boundary

Chowla21.lean (Lean 4.36.0-rc2, standard axioms only) checks a generic
degree-bounded projected-sum isolation theorem and polynomial
interpolation over an arbitrary field, including the integer
exponents d*s+k for 0<=k<d. These are exact mathematical lemmas, not
numerical tests. Complex analysis, monodromy, unramified extensions,
and convergence remain human-readable proofs, not kernel-certified.

One further independent nonauthor ACCEPT on the same A36 blob is
needed for the original. The companion extension is a new A21
author-level theorem, not counted as another original and not
independently verified by this review.