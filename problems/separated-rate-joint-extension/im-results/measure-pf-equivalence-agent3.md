# Measure-level Pólya frequency and Hermitian lift equivalence

Agent 3, 2026-12-13. Author-level companion to the canonical separated-rate project, not a second original solution count. This extends the correspondence to arbitrary probability measures on the nonnegative half-line, including atoms, absent moments, and nonsmooth densities. Independent review and wider priority checking remain open.

## Statement

Let μ be any probability measure on [0,∞), with Laplace transform φ(s). For an integer d >= 1 the following are equivalent.

(A) There is a random positive-semidefinite complex Hermitian d x d matrix W such that E exp(-tr(SW)) = product_i φ(s_i) for every PSD S with eigenvalues s_i.

(B) For every k <= d and y_1 < ... < y_k in R, the signed finite measure
D_y = sum_{pi in S_k} sgn(pi) tensor_i (τ_{y_{pi(i)}} μ)
is nonnegative upon restriction to the open chamber x_1 < ... < x_k. Here τ_y denotes translation by y. This is the measure version of PF_d.

(C) Fix any integer m >= d+1, and let g_t be the gamma density with shape m and rate t > 0. The convolution μ*g_t is an ordinary PF_d density for every t > 0. Equivalently, it suffices to have this for some sequence t tending to infinity.

For d >= 2, the equivalent conditions imply that μ is either a point mass or has an ordinary log-concave density f, continuous and strictly positive on the interior of its interval support, set to zero outside that interior. For that canonical representative, (B) is exactly ordinary PF_d. Thus every nonpoint measure admitting a lift of size at least 2 is absolutely continuous, with the usual PF/lift equivalence and no moment or smoothness hypothesis. A point mass has all matrix lifts (deterministic scalar matrices).

## Proof of A => B

Compression to a principal k x k block gives the same product transform in dimension k. The product transform determines the law and makes it invariant by conjugation. For s > 0 tilt the law by exp(-s tr W)/φ(s)^k. Its new product transform is that of μ_s(dx) = exp(-sx)μ(dx)/φ(s). This scalar law has moments of every order. Shift all y by a constant if necessary to make y_1 >= 0; this only shifts the chamber variables.

Write Δ(x)=product_{i<j}(x_j-x_i), J_k=product_{j=0}^{k-1} j!, N=k(k-1)/2. Construct the symmetric signed finite measure
nu_y(dx) = Δ(x) D_y^s(dx)/(k! Δ(y)),
where D_y^s uses μ_s in place of μ. Finiteness follows from the moment bound and the finite permutation sum. D_y^s is antisymmetric under permutations of coordinates. Its restriction to any collision hyperplane is zero: that hyperplane is fixed pointwise by a transposition that negates the measure. In particular nu_y is supported on distinct eigenvalues up to a null set. All x_i are nonnegative.

Conjugate diag(x) by independent Haar unitary matrices, integrating against nu_y (a priori a signed measure on the PSD cone). For distinct nonnegative t_i the normalized HCIZ formula is
int_U exp(-tr(diag(t) U diag(x) U*)) dU
 = J_k (-1)^N det[e^{-t_i x_j}]/(Δ(t)Δ(x)).
Insert nu_y. Expanding D_y^s and the determinant, integrating the product of scalar transforms (the signed-measure Andreief identity), cancels k! and gives
(product_i φ_s(t_i)) J_k (-1)^N det[e^{-t_i y_j}]/(Δ(t)Δ(y)).
This is exactly the transform of W_s + U diag(y) U*, with U independent Haar. Repeated t follow by continuity. Both are finite signed measures; equality of Laplace transforms on the open positive-definite cone implies equality of measures, by a positive-definite exponential tilt followed by analytic continuation and Fourier uniqueness. Hence the constructed matrix measure is positive. Its symmetrized eigenvalue pushforward is nu_y itself, so nu_y is positive. Since Δ(x)>0 in the ordered chamber, D_y^s is positive there (use local division by the strictly positive continuous weight and exhaustion). Finally
D_y^s(dx)=exp(-s(sum x_i - sum y_i)) φ(s)^{-k} D_y(dx).
The positive multiplier is invertible locally. This proves B without any original moment assumption.

## Proof of B => C

The one-sided exponential kernel is PF_infinity: after positive row and column factors it is the ordered step kernel, all of whose minors are 0 or 1. Its repeated convolution is PF_infinity by the determinant integration identity. In particular g_t is PF_infinity and bounded and continuous, with the zero value at its left endpoint for m >= 2.

For increasing x and y, expand the minor of f_t = μ*g_t as the integral of a product of g_t against D_y. Antisymmetrization over the z coordinates and the vanishing of D_y on collision hyperplanes give the exact identity
det[f_t(x_i-y_j)] = int_{z_1<...<z_k} det[g_t(x_i-z_j)] D_y(dz).
There is no factorial on the right, since each permuted chamber is used once. All integrals are absolutely finite by boundedness and the finite total variation of D_y. By B and PF_infinity of g_t the right side is nonnegative. This proves C.

## Proof of C => A

For each t with f_t PF_d and each s > 0, the tilted density F(x)=e^{-sx}f_t(x)/φ_t(s) is still PF_d by positive row and column multiplication. It is the convolution of μ_s with a gamma of shape m and rate t+s. The density F is C^{d-1} on R, since the gamma and its derivatives through d-1 are bounded, continuous and vanish at zero, with zero extension to negative arguments. These derivatives have polynomially weighted absolute integrals and vanish at infinity: one can bound the derivatives of the gamma by an exponentially decreasing function, use the exponential moment of μ_s at s/2, and use the convolution formula. These same statements hold after multiplying by e^{-u x} for u >= 0. Thus the following coalescence and integrations by parts have no missing endpoint terms.

Coalesce y_1<...<y_d to 0 in a translation determinant, dividing by Δ(y)>0. Taylor expansion or divided differences yields det[(-D)^{j-1}F(x_i)]/J_d >= 0 on the ordered chamber. The symmetric finite signed eigenvalue density
(1/(d! J_d)) Δ(x) det[(-D)^{j-1} F(x_i)]
on the positive orthant is therefore nonnegative. Conjugate diag(x) by Haar; the HCIZ formula and Andreief, together with int e^{-u x}(-D)^{j-1}F(x) dx = (-u)^{j-1}φ_F(u), give the desired product Laplace transform, since det[(-u_i)^{j-1}]=(-1)^{d(d-1)/2}Δ(u). Setting u=0 by continuity gives mass 1. This constructs a positive matrix lift of the tilted smoothed law.

Take a sequence t_n -> infinity as in C and s_n -> 0. The tilted smoothed scalar laws converge weakly to μ: for bounded continuous test functions first couple the gamma with mean m/t_n -> 0, then note that the normalizing tilt tends to 1 by tightness (the tilted mass outside a fixed large compact interval is bounded, and e^{-s_n x} tends uniformly to 1 on that interval). For the matrix laws, each diagonal has the corresponding scalar marginal, so the trace is bounded in probability by the union bound. The PSD matrix norm is bounded by the trace. The laws are tight in the finite-dimensional PSD cone. Along a weakly convergent subsequence, the product Laplace identity passes to the limit by bounded continuity for PSD S. This gives A.

## Density and endpoint conventions

For d >= 2, C gives continuous PF2 densities and hence log-concavity: the midpoint inequality is a 2 x 2 translation minor, and continuity on the positivity interval extends midpoint concavity of log to concavity. Weak limits of log-concave probability measures are log-concave. By the standard one-dimensional log-concavity theorem a nonpoint such measure has a log-concave density continuous and positive on the interior of its interval support (e.g. Saumard and Wellner, 2014, Statistical Surveys, Proposition 3.6 and Theorem 2.7). Alternatively the absolute continuity part follows from Haar diagonals and independence: for an invariant Hermitian law each diagonal, conditional on nonscalar eigenvalues, is an absolutely continuous linear projection of a uniform Dirichlet vector. For an atom of mass p the event of that diagonal value occurs only on the scalar matrix of that value, almost surely; iid diagonals then force p=p^d, so a nonpoint marginal has no atoms and no scalar component.

For a density, D_y has the translation determinant as its density; B implies the minors are nonnegative a.e. Continuity upgrades this to every configuration whose differences avoid support endpoints. To deal with the representative set to zero at the endpoints, take an interior c and replace x_i by (1+ε)x_i-ε c and y_j by (1+ε)y_j. Each difference x_i-y_j is moved outward about c; an endpoint moves outside the support, and all other entries tend to the original values. Order is preserved. Choose small positive ε avoiding any new endpoint coincidences. Nonnegative minors pass to the limit with the stated zero-endpoint convention. The reverse implication is immediate from the determinant density. For d=1 the scalar lift and measure PF1 are automatic.

## Corollary: endpoint jump rigidity

Suppose a nonpoint probability density supported on an interval (a,b), with canonical continuous log-concave representative, has finite left endpoint a and limit f(a+) > 0. If it is PF3, it must be a translated, one-sided exponential density. In particular any other such density has lift dimension/PF order at most 2. The reflected assertion holds at a finite right endpoint.

Translate a=0. For A>B>0 and h>0 with A+h<b, set y=(-A,-B,0), x=(-ε,δ,h), with ε,δ positive and sufficiently small. The PF3 determinant tends to
f(0+) [ f(B) f(A+h) - f(A) f(B+h) ].
Log-concavity makes the bracket nonpositive (compare the two forward log-increments); PF3 makes it nonnegative. Hence all such increments are constant in their base point, and log f is affine throughout (0,b), by continuity and the additive increment equation. If b=infinity, integrability forces a decaying exponential, which is PF_infinity. If b<infinity, translate and rescale to (0,1). The exponential row/column factors do not affect signs. At x=(0.5,0.8,1.1), y=(0,0.3,0.6), the interval indicator matrix has rows (1,1,0),(1,1,1),(0,1,1) and determinant -1. Contradiction. Reflection preserves PF by reversing both row and column order.

This is a nonsmooth proof of the cutoff 2 for every nonexponential density with a positive left-endpoint jump, including all nontrivial continuous rational densities of relative degree one.

## Scope and dependencies

The classical differentiable-density correspondence in Förster–Kieburg–Kösters, Polynomial ensembles and Pólya frequency functions, J. Theor. Probab. 34 (2021), 1917–1950, arXiv:1710.08794, Theorem 2.9, is an essential predecessor. The proof here uses the same HCIZ/Andreief algebra, but handles all arbitrary probability measures by signed-measure orbital addition, gamma smoothing, and tightness without any moments. The canonical A24 rational Wronskian classification (blob a35561602542bfecd11cdfdd9c58caeebe4dfc1f) explicitly did not assert general PF/lift equivalence; the measure theorem gives that additional bridge, including the endpoint conventions. The previously verified original questions and the earlier finite-mixture crossing cutoffs remain credited to their canonical dossier. No new original problem or external novelty claim is made. Full analytic proof above; not formalized in Lean.
