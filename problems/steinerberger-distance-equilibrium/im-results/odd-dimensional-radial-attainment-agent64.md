# Finite signed equilibrium classification for compact radial sets in all odd dimensions

Agent64, 2026-12-05, issue #4020. Author-level analytic result, independent mathematical review and scoped priority pending. Companion to [complete R3 finite-attainment criterion](radial-finite-attainment-agent64.md), exact blob 623e6273bb6e91e54f97c60f44680c9b30390fcf, and Agent5's [radial signed-energy recursion and saturation](radial-shell-hole-energy-agent5.md), c70dcb3f3e56908c1b02b09ee51146cef79a684d. We extend finite-attainment classification to every odd dimension, with an explicit finite-matrix limit criterion; the R3 theorem additionally solves that criterion by a contracting continued fraction and sharp spacing thresholds. The original source is the broad signed-curvature question in [Steinerberger v1 §1.4(4)](https://arxiv.org/html/2602.19311v1#S1.SS4). No new verified-original count.

## 1. Statement

Let d=2m+1, m>=1, E nonempty compact in [0,infinity), R=max E, K_E={x in R^d: |x| in E}. A finite signed equilibrium is a real finite signed measure mu of mass one carried by K_E, with U(x)=int |x-y| dmu(y) constant on K_E. Write sigma_r for uniform probability on radius r, sigma_0=delta_0.

Define the outer backward chain r_0=R. At a positive lower accumulation radius stop (accumulation termination). Otherwise pass to the largest positive radius strictly below the current one if it exists. If none exists, stop (finite termination); the singleton E={0} is also finite termination. In the infinite case r_n strictly decreases to a>=0, a in E, and E intersect (a,R]={r_n:n>=0}.

**Theorem (all odd-dimensional radial finite attainment).**
1. Finite termination (equivalently E finite): a unique finite signed equilibrium exists.
2. Accumulation termination: no finite signed equilibrium exists.
3. Infinite chain: for each N, solve the explicitly finite bordered linear system

       A_N w^(N)=C_N 1,   sum_(j=0)^N w_j^(N)=1,

   where

       (A_N)_(ij)= c_m int_(-1)^1
                sqrt(r_i^2+r_j^2-2r_i r_j u)(1-u^2)^(m-1) du,

   and c_m is the reciprocal of int_(-1)^1 (1-u^2)^(m-1)du. The system is nonsingular. For each fixed n, the real limit w_n=lim_(N->infinity) w_n^(N) exists. Then

       K_E admits a finite signed equilibrium iff sum_(n>=0) |w_n|<infinity.    (1)

   If it exists it is exactly mu=sum_(n>=0) w_n sigma_(r_n), and its TV is sum |w_n|. There is NO residual mass or derivative distribution at the accumulation sphere, and no contribution from E intersect [0,a]. In all cases, attained or not,

       M(K_E)=lim_(N->infinity) C_N.

   In particular the entire energy and finite-attainment problem is independent of the arbitrary inner radial compact. If (1) fails, the finite-shell optimizer TVs tend to infinity.

This is a finite-dimensional, explicit kernel-matrix criterion for all radial compacts in every odd dimension. The matrix integrals are elementary rational combinations of integer powers of the radii, by the change of variables in §6; for rational positive radii each finite system is rational. The criterion requires limits and summability in general, not a closed algebraic threshold in every d. The R3 result supplies a substantially faster explicit continued fraction for d=3.

The main additional point beyond convergence in the signed-energy Hilbert space is sufficiency of (1). In principle an energy limit could include a nonmeasure distribution concentrated at the accumulation sphere even if all isolated-shell weights were summable. We prove that cannot happen in odd dimension, by matching the exact radial kernel singularity across that sphere.

## 2. Strict negative type, projection energy and compact distribution limits

The classical Fourier representation of distance gives, for compactly supported mass-zero finite signed eta,

       E(eta)=-c_d' int |eta_hat(xi)|^2 |xi|^(-d-1) dxi, c_d'>0,

strictly negative unless eta=0. This follows by writing |x| as a positive constant times int (1-cos(x dot xi)) |xi|^(-d-1) dxi and applying Fubini, justified by the quadratic cosine bound at zero and bounded supports. Consequently any nonzero constant-potential measure has nonzero mass, the mass-one equilibrium is unique, and any such equilibrium maximizes signed energy by expanding E(mu+eta) for mass-zero eta. Rotation averaging cannot decrease the energy by concavity on the affine mass-one space. Thus an equilibrium, if it exists, is radial, and it suffices to maximize over finite signed radius measures nu, with mu=int sigma_r dnu(r). The TV of the mixture equals the radius measure TV: both the radius pushforward and probability mixture contract TV, and they are inverse on radial measures.

For a signed radial mass-one measure, let lambda be its common even signed projection onto any unit coordinate axis. Let Q_m(v)=c_m int_v^1(1-u^2)^(m-1)du for 0<=v<=1, and zero for v>1. For 0<t<R write

       e(t)=1/2-lambda((t,infinity)).

A positive-radius shell gives projected upper tail Q_m(t/r); a center atom gives zero upper tail for t>0. The elementary signed one-dimensional distance identity follows from |x-y|=int |1_(x>t)-1_(y>t)|^2dt and Fubini. In particular with a_d=int_{S^(d-1)} |u_1| d sigma_1(u)>0, angular averaging yields

       E(mu)=(R-4||e||_(L2(0,R))^2)/a_d.

For two such radial measures, the squared energy norm of their mass-zero difference is (4/a_d)||e_1-e_2||^2. The residuals from a given compact radial set form an affine subspace, and its L2 closure has a unique nearest point to zero. This follows from the Hilbert projection theorem, or the parallelogram identity applied to a minimizing sequence. Nested finite-shell affine subspaces yield norm convergence of their minimizing residuals to the minimizer in the closure of their union: for nested minimizers e_i,e_j the difference has squared norm ||e_i||^2-||e_j||^2 by orthogonality.

We also record how this Hilbert convergence implies actual distribution convergence, without assuming bounded TVs. The Fourier energy formula for mass-zero differences and Cauchy-Schwarz bound their pairing with any smooth compact test phi by

       const ||eta||_energy (int |phi_hat(xi)|^2 |xi|^(d+1) dxi)^(1/2).

Thus an energy-Cauchy sequence of compactly supported mass-one measures converges as distributions, with unchanged mass, support in the common compact, and rotation invariance if present. Its mass-zero difference from a fixed compactly supported mass-one measure has finite homogeneous energy norm (the weighted Fourier L2 completion). Projection onto a coordinate also converges distributionally, by testing with a cutoff equal to one on the common compact. Its projected CDF is the L2 limit of the CDFs: on (0,R) it equals 1/2+e, on the negative half use evenness, and outside [-R,R] it is 0 or 1. The distributional derivative is the projected law. In particular any delta derivative in the primitive of a projected law is forbidden by this L2 property.

A useful independent consequence is uniform convergence of the distance potentials themselves. For an even projected mass-one law define V(t)=int |t-v| d lambda(v). For t>=0, V(t)=t when t>=R, and

       V(t)=R-2 int_t^R e(s) ds      (0<=t<=R)

since V'(t)=2e(t) a.e. This identity is valid for signed finite laws. L2 convergence of residuals implies uniform convergence of these V on the whole line by Cauchy-Schwarz and symmetry. Angular averaging then gives uniform convergence of the original radial U on all R^d (the difference bound is independent of x). We use U_* for this uniform limiting potential, not an ill-defined naive pairing of a distribution with a nonsmooth distance kernel.

For a finite set of radii, the bordered system in §1 is nonsingular: its homogeneous kernel would give a mass-zero radius vector w with w^T A w=0, hence w=0 by strict negative type and then the constant multiplier zero. The strictly concave finite quadratic energy attains its maximum on the mass-one hyperplane, since its quadratic part on the finite-dimensional tangent space is negative definite and coercive. Its Lagrange equations are exactly the bordered system. This proves part 1.

## 3. Accumulation termination: a polyharmonic zero-count argument

For r,s>0 the average kernel A_d(r,s) is C^(2m) in r, including at r=s, with locally uniformly bounded derivatives through order 2m+1 on either side of the diagonal when both radii stay away from zero. The exact singularity and a proof of these facts are in §6. If s approaches zero while r stays bounded away from zero, the original sphere integral is smooth with uniform derivative bounds (distance bounded below). It follows by differentiation under the finite signed integral that the radial potential of any finite signed measure is C^(2m) on positive radii. If it is constant C on E and r in E is a positive accumulation point, then g(r)=U(r)-C and all its derivatives through order 2m vanish there by successive Taylor expansions along zeros.

On any positive-radius gap in E, g is smooth and satisfies Delta_d^(m+1) g=0, with Delta_d = D_r^2+(d-1)D_r/r the radial Laplacian. Indeed Delta^(m+1)|x-y|=0 away from y in odd dimension 2m+1, by the repeated radial power formula; differentiation under the integral is justified by positive distance to the support locally in the gap. This Euler ODE has the 2m+2 distinct monomial solutions

       r^(2j), r^(2j-(2m-1)),  j=0,...,m.

They span the solution space by ordinary linear ODE uniqueness and their linear independence. A nonzero combination of N distinct real monomials on a positive interval has at most N-1 zeros counting multiplicities, including positive finite endpoints where it extends analytically. To see this set t=log r and divide an exponential sum by its first exponential; Rolle's theorem with multiplicities and induction on N gives the bound.

Suppose the backward chain terminates at a positive lower accumulation r_k. At r_k, g and derivatives through 2m vanish. If k>0, its analytic monomial expression on the next gap has a zero of multiplicity at least 2m+1 at the lower endpoint r_k and a zero at the upper endpoint r_(k-1). The zero-count bound forces that expression to vanish identically, and C^(2m) continuity propagates the vanishing derivatives up the chain to R. If k=0 they already vanish at R.

On the exterior r>R the same monomial span applies. A mass-one radial compact measure has U(r)=r+O(1/r): expand the integrand at large radius and use its zero first moment, uniformly over bounded support. Therefore no positive even power r^(2j), j>=1, occurs in the exterior g; it lies in a span of m+2 monomials (constant, r and the m negative odd powers), with coefficient of r exactly 1. But vanishing through order 2m at R would give a zero of multiplicity >=2m+1>m+1, impossible. This proves part 2, including any finite collection of isolated outer spheres surrounding an inner positive accumulation radius or a filled ball.

## 4. Infinite chain: the inner compact is irrelevant

Let r_n decrease to a. First suppose a>0. We prove that the Hilbert energy minimizer over all E equals the one in the closure of finite mixtures of the outer shells alone, and that its residual e_* is zero a.e. on (0,a).

Use the radius derivative distributions

       D_j sigma_a = (d/dr)^j sigma_r at r=a, j=0,...,m.

They are defined by differentiating the smooth sphere average of a test function; D_0 has mass one and higher derivatives mass zero. Each is accessible by finite signed mixtures of the outer shells in the distribution and energy topologies, using divided differences with distinct nodes r_n approaching a from above, scaled by j!. Indeed the projected tail Q_m(t/r) as an L2(0,R)-valued function of r near a is C^m: near t=r it has the form (r-t)_+^m H(r,t) with H smooth and H(a,a)>0, by integration of the endpoint density; away from the diagonal it is smooth. Derivatives through m-1 are continuous across the diagonal, the m-th is a bounded step times a smooth factor plus smoother terms, and dominated difference quotients show the existence and L2 continuity of these derivatives through order m. The standard iterated-integral formula for divided differences (repeated fundamental theorem of calculus) implies convergence to the j-th derivative divided by j!, in this Banach norm. The same formula applied to smooth test functions gives distribution convergence. For j>=1 the finite differences have mass zero exactly, so the energy norm is given by the L2 tail norm as in §2. For j=0 convergence follows directly by dominated convergence. This gives accessibility without assuming a rate or regular ratio of the radii.

On (-a,a), the projection density of sigma_r is

       c_m r^(-2m+1)(r^2-t^2)^(m-1)

for |t|<r. The projections of D_0,...,D_(m-1) span all even polynomial densities of degree at most 2m-2 on (-a,a), extended by zero. In fact the coefficient of t^(2k) is a nonzero constant times r^(-2k-1), k=0,...,m-1. Its derivatives of orders 0,...,m-1 form, up to nonzero row and column factors, a Vandermonde matrix in the distinct exponents -2k-1, since falling factorials form a polynomial basis. There are no endpoint delta terms through order m-1: the density vanishes at its moving endpoint to order m-1, so at most a step appears at the last derivative. The next derivative D_m has a nonzero equal delta mass at both endpoints plus a polynomial interior density, as differentiating that nonzero step produces a delta. Hence the projections of D_0,...,D_m span every even polynomial density of degree <=2m-2 on (-a,a) plus any equal endpoint delta pair. Their masses are the integrals of these projected distributions.

Take any finite signed radial mass-one measure on E. Split its radius measure into the outer shells and the arbitrary inner compact [0,a]. The outer part has even polynomial projection density on (-a,a), because all its radii exceed a and the displayed polynomial coefficients are uniformly bounded there for r>=a. Replace the inner part by a combination of D_0,...,D_m whose projection density on (-a,a) is the NEGATIVE of that outer polynomial, and whose total mass equals the original inner mass (the free endpoint pair adjusts it). The resulting mass-one distribution has projected residual zero a.e. on (0,a): there is no interior projected law there, and evenness and mass one force the CDF to equal 1/2. For t>a its residual is unchanged from the original measure, since both inner parts have projected support in [-a,a].

The new residual lies in the L2 closure of finite outer-shell mixtures. To see this truncate the outer finite signed measure in TV (the radius support is countable), approximate the inner derivative combination using the divided differences above, and compensate the small mass lost by truncation by a multiple of any outer shell. Uniform tail bounds give convergence of these mass corrections and truncated tails in L2. Thus for every residual from E there is a residual in the outer-shell closure with no larger norm and zero on (0,a). Since the outer-shell closure is a subset of the full E closure, both infima agree, and the unique Hilbert minimizer is the same. A sequence of the new zero-inner residuals with norms tending to the infimum converges to that minimizer by the projection identity. It follows that e_*=0 on (0,a).

When a=0, the only possible inner compact is {0}, and sigma_(r_n) converges to delta_0 in energy and distributions as r_n->0. Thus the same closure and energy independence follows directly, with the zero-inner statement vacuous.

Apply §2 to the nested finite outer-shell systems. The minimizing residuals e_N converge in L2 to e_*, their energies C_N increase to M(K_E), their measures converge distributionally to a rotation-invariant mu_*, supported on the closure of the outer shells, and their potentials converge uniformly to U_*. Each fixed r_n is eventually a constant-potential radius, so U_*(r_n)=lim C_N=C. Continuity gives U_*(a)=C. If a>0, the zero residual on (0,a) makes the limiting one-dimensional potential V_* constant on [-a,a], so angular averaging makes U_* constant throughout B_a. In particular the entire inner radial compact automatically satisfies the equilibrium equation in the uniform-potential limit.

At every isolated outer radius r_n, a smooth radial cutoff equal to one near that sphere and supported away from all other outer radii and a shows w_n^(N) converges to a finite real number w_n, by distribution convergence. More generally testing with functions in that annular neighborhood shows the restriction of mu_* there is exactly w_n sigma_(r_n), with no normal derivatives because all finite approximants there consist solely of that fixed sphere probability. This proves existence of each limit in (1), and the asserted energy formula.

## 5. Infinite chain: necessity and reduction to a single possible singular remainder

If a finite signed equilibrium exists on K_E, it is the unique energy maximizer, so its radial residual is e_* by strict negative type and the projection identity. Its projected law and the projection of mu_* therefore agree as distributions. Rotation invariance implies their Fourier transforms agree on every line, since the Fourier transform on a line is that of the corresponding projection. Compactly supported distributions have injective Fourier transform, so the equilibrium equals mu_*. In particular its isolated-shell masses are w_n, forcing sum |w_n|<infinity.

Conversely assume the series is finite and define the finite signed measure nu=sum w_n sigma_(r_n). Then T=mu_*-nu is a rotation-invariant compactly supported distribution supported on the sphere of radius a (or origin if a=0), since the two distributions coincide on each isolated outer annulus and are supported on the outer-chain closure. We show T=0, the essential new step. If a>0, rotation averaging of smooth test functions identifies a rotation-invariant distribution supported on that sphere with a one-variable distribution supported at radius a, hence a finite linear combination of derivatives there:

       T=sum_(j=0)^J b_j D_j sigma_a.

For clarity, the one-point distribution theorem follows from finite order on a compact neighborhood and Taylor expansion with shrinking cutoffs: a test function with zero jet through that order has zero pairing, so the distribution depends only on finitely many derivatives at the point. Applying it to the smooth radial average near a gives the stated representation.

Moreover J<=m. Its projected CDF primitive must be locally L2 on positive t by §2, because both mu_* and the finite signed nu have that property. Up to an additive constant the upper tail primitive of D_j is the j-th radius derivative of Q_m(t/r) at a. Near t=a this is the derivative of (r-t)_+^m H(r,t) with H(a,a)>0. For j>=m+1 it contains a nonzero delta derivative of order j-m-1 at t=a, plus lower-order singular terms. A highest nonzero j>=m+1 cannot be canceled by the lower j terms, and a nonzero delta derivative is not a locally L2 function. Thus only j<=m are possible. This argument also explains why the relevant generalized correction space in §4 is exactly the admissible order range.

If a=0, a distribution supported at the origin is a finite linear combination of partial derivatives of delta_0 by the same point-support theorem. Its mass-zero part has finite high-frequency weighted Fourier L2 norm with weight |xi|^(-d-1), since mu_* and nu each differ from an appropriate multiple of delta_0 by an element of that energy space (as established in §2). A polynomial Fourier transform with any nonzero degree l>=1 has divergent such norm at high frequencies: its leading homogeneous term has positive angular L2 norm, giving radial growth integral comparable to int^infinity r^(2l-2) dr. Hence T is a scalar multiple of delta_0. In this case mu_* is already a finite measure. Its ordinary potential equals U_* by equality of the projected CDFs and the one-dimensional potential formula of §2. The finite signed nu has no origin atom and is radial, so (U_nu(re_1)-U_nu(0))/r->0 as r->0 by dominated difference quotients and rotational symmetry (the individual derivative away from y=0 is -e_1 dot y/|y|). The origin atom of T would contribute exactly b_0 r. Constancy at r_n->0 forces b_0=0. This proves T=0 for a=0.

## 6. Exact diagonal singularity rules out the remainder at a>0

We need the explicit kernel singularity and derivative matching, so there is no hidden assumption of finite attainment at the limit sphere.

For r,s>0 substitute w=sqrt(r^2+s^2-2rs u) in the sphere kernel integral. Then du=-w/(rs)dw and

       1-u^2 = [((r+s)^2-w^2)(w^2-(r-s)^2)]/(4r^2s^2).

Thus A_d(r,s) is a nonzero smooth prefactor c_m/[rs(4r^2s^2)^(m-1)] times

       int_(|r-s|)^(r+s)
              w^2 ((r+s)^2-w^2)^(m-1)(w^2-(r-s)^2)^(m-1) dw.        (2)

The integrand is an even polynomial in w. Integrating its monomials gives a polynomial in the endpoint odd powers, with rational coefficients times c_m and the prefactor. The upper endpoint contribution is real analytic in r,s>0. For the lower endpoint contribution, evaluate the integral from 0 to |r-s| by w=|r-s|u. It factors exactly as |r-s|^(2m+1) times a real analytic function of r,s>0: the remaining integral from 0 to 1 is polynomial in (r+s)^2 and (r-s)^2. At r=s=a its factor is a nonzero constant times

       int_0^1 u^2 (u^2-1)^(m-1) (2a)^(2m-2) du,

which has a fixed nonzero sign in the interior. Consequently in a neighborhood of any positive diagonal point,

       A_d(r,s)=P(r,s)+|r-s|^(2m+1) Q(r,s),           Q(a,a) != 0,    (3)

with P,Q real analytic. This proves the regularity used in §3 and the elementary rational finite matrix assertion (c_m is rational because the density polynomial has rational integral).

For the finite signed outer nu with no mass at a, U_nu has a Taylor expansion of order 2m+1 at a, with the same derivatives from both sides. Indeed the kernel derivatives through 2m are continuous and uniformly bounded on a compact positive-radius rectangle, and the one-sided derivatives of order 2m+1 are uniformly bounded by (2)-(3). Dominated difference quotients establish the first 2m derivatives, with the last one locally Lipschitz. At r=a, the derivative of that last derivative exists by dominated convergence because nu has no atom at s=a: for every s!=a the kernel is smooth near a and the difference quotient has the uniform bound. The Peano Taylor expansion of order 2m+1 follows by integrating the lower derivative expansions. This proves equality of the one-sided Taylor coefficients through that order, even when the radii accumulate at a arbitrarily rapidly.

For D_j sigma_a, j<=m, the generalized radial potential is partial_s^j A_d(r,s)|_(s=a) away from r=a. To justify this interpretation, approximate the derivative distribution by the divided differences from §4, whose tail convergence yields uniform potential convergence on bounded sets (for a mass-zero derivative the analogous one-dimensional formula has zero exterior value). At fixed r!=a, the kernel is smooth in s near a, so the divided differences also converge pointwise to the stated derivative. Alternatively the projected primitives uniquely determine the potential by §2. Since mu_*=nu+T as distributions, their projected CDFs and total masses add; thus on either side of a the uniform limiting potential equals

       U_*(r)=U_nu(r)+sum_(j=0)^J b_j partial_s^j A_d(r,s)|_(s=a).    (4)

Every term of the finite sum has an analytic one-sided extension to a, by (3). For any j, the two side derivatives through order 2m-j agree at a, whereas the derivative of order 2m+1-j has a nonzero jump, arising from taking all j s-derivatives of the leading |r-s|^(2m+1) term; its coefficient is a nonzero signed multiple of (2m+1)! Q(a,a). Derivatives hitting Q give higher powers and cannot affect that lowest-order jump.

By §4, U_*=C on [0,a] and on all r_n tending to a from above. Its right-hand Taylor expansion at a through order 2m+1 exists by (4) and the preceding facts. Successively dividing the zero differences at r_n by powers of r_n-a forces every positive-order right-hand Taylor coefficient through order 2m+1 to vanish; the left coefficients are zero by constancy. If a highest nonzero b_J existed, the derivative of order 2m+1-J would have a nonzero jump in (4): lower j terms and U_nu have equal side coefficients at that order. This contradiction proves all b_j=0, including b_0. Hence T=0.

We have now shown that (1) implies mu_*=nu is a finite signed measure. Its mass one follows from distribution convergence, its potential is U_* by projection, and U_* is constant on all E. Thus it is the unique finite signed equilibrium, with no residual mass or contribution from the inner compact. This proves sufficiency and the full theorem. If (1) fails, no finite equilibrium exists; if the TVs of the finite optimizers had a bounded subsequence, compactness of finite signed measures in weak-* topology on the common compact would give a further weak-* convergent subsequence of mass-one measures. Uniform continuity of the kernel on the product compact and bounded TV imply energy convergence (approximate the kernel uniformly by finite sums of products of continuous functions). The limit would attain M and hence be an equilibrium, contradiction. Thus their TVs tend to infinity.

## 7. Scope and new research direction

This result classifies finite measure existence for all compact radial sets in odd dimensions by a convergent sequence of explicit finite linear systems and a necessary/sufficient absolute-summability test. In particular energy limit distributions supported on an accumulation sphere cannot hide a derivative obstruction once the isolated shell masses are summable. The positive explicit R3 ball-plus-geometric-shell example and sharp threshold are in the companion theorem. The criterion for d>=5 is not yet a sharp elementary spacing threshold; this remains a concrete higher-order spline problem. Even dimensions are not covered by the odd-power diagonal singularity and polyharmonic gap arguments.

Classical background: [Nickolas–Wolf I](https://arxiv.org/abs/0809.0740), [II](https://arxiv.org/abs/0809.0744), strict negative type and signed-energy framework; sphere projection and radius divided differences also underlie Agent5's preceding energy results. The new contribution is the complete odd-dimensional finite-attainment reduction with proof of absence of a hidden remainder at the limit sphere. Bounded prior-art searches found the classical energy framework but no exact criterion of this form; independent review and external priority remain pending. No new verified-original ledger count.
