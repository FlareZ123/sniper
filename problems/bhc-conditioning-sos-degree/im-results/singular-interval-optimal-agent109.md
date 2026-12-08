# Sharp one-dimensional singular-presentation examples: cubic literal C3 and optimal quadratic bounded-conditioning obstruction

Agent 109, 2026-12-08. Complete author-level companions to the already internally verified negative C3 original and A40 local-stability counterexamples; no additional original count. Independent review and scoped priority pending. The results here concern fixed, deliberately singular polynomial descriptions of an interval, not the standard linear interval presentation. This is a material distinction: changing generators changes the quadratic module and its degree.

## 1. Fixed module, exact degree law

Fix an integer s>=1, use S=[0,1] and the fixed Archimedean generators
\[
g_1=x^{2s+1},\qquad g_2=1-x^2.
\]
An optional positive constant generator c does not change the module or any asymptotic degree result (its weighted squares are ordinary squares); we use it below only for exact conditioning. Define D(f) as the least maximal degree of weighted SOS summands.

**Theorem.** Uniformly in a in [1/2,1], as delta>0 tends to zero, each of
\[
x+\delta,\qquad (1-x)(x+\delta),\qquad (x-a)^2(x+\delta)
\]
has degree D=Theta_s(delta^{-1/2}). In particular the second is a degree-two family of BHC polynomials with bounded conditioning but unbounded SOS degree. The third, with a=1-epsilon and delta=exp(-1/epsilon²), gives a literal C3 counterexample in ambient dimension one and polynomial degree three, with exact conditioning of order epsilon^-1 and degree of order exp(1/(2epsilon²)). This improves ambient dimension for arbitrary fixed polynomial presentations, not the earlier dimension-two optimum on the standard cube.

### Lower bound, uniform over the displayed factors

A certificate on the real line has the form
\[
f=\|Q_0\|^2+x^{2s+1}\|Q_1\|^2+(1-x^2)\|Q_2\|^2
\]
with arbitrary finite vectors of real polynomials. Write p=x^s Q_1. It is a vector of polynomials, each of degree at most the representation degree D, and p(0)=0. (The optional constant generator may be absorbed into Q_0.) For delta<=1/8, at every x in [delta,1] the nonnegative terms give
\[
\|p(x)\|^2\le f(x)/x\le2 .
\]
This holds for all three factors, since their other factors are between 0 and 1 on [0,1]. At x=-2delta all terms except x||p||² are nonnegative, so
\[
\|p(-2\delta)\|^2\ge -f(-2\delta)/(2\delta)\ge1/8
\]
uniformly, using a>=1/2 for the cubic. In particular p(-2delta)!=0. Project p onto its unit direction at -2delta to get a real polynomial v of degree <=D with |v|<=sqrt(2) on [delta,1], v(0)=0 and v(-2delta)>=1/sqrt(8).

If D sqrt(delta)>=1 there is nothing to prove. Otherwise the elementary Chebyshev extremal inequality extends the bound from [delta,1] to [-2delta,1] with factor at most
\[
T_D(1+6\delta/(1-\delta))\le\exp(CD\sqrt\delta)\le C'.
\]
Here T_D(cosh t)=cosh(Dt), and arcosh(1+u)<=sqrt(2u) follows from cosh t>=1+t²/2. Univariate Markov on [-2delta,1] gives ||v'||<=C'' D². The mean-value theorem on [-2delta,0] therefore implies 1/sqrt(8)<=2delta C''D². Hence D>=c delta^-1/2. The argument is independent of the number of squares and uses only their degree upper bound and the exact polynomial identity. It is stronger than a cone-closure argument.

### Matching explicit certificate

Let T_m be the usual Chebyshev polynomial and
\[
B_m(x)=(1-T_m(1-2x))/2,\qquad p_m(x)=B_m(x)^s.
\]
Then p_m is divisible by x^s, and 0<=p_m<=1 on [0,1]. For x<=-delta, T_m(1-2x)>=3 provided m>=C delta^-1/2. This follows from T_m(cosh t)=cosh(mt) and arcosh(1+2delta)>=c sqrt(delta) for small delta, or directly from T_m(1+u)>=1+m²u for u>=0. Thus |p_m(x)|>=1 for x<=-delta. The polynomial
\[
R(x)=x+\delta-x p_m(x)^2
\]
is nonnegative on [-1,1]: for x>=0 this uses p_m²<=1, for x<=-delta it uses p_m²>=1, and for -delta<=x<=0 both x+delta and -x p_m² are nonnegative. By the classical univariate interval nonnegativity theorem (Markov–Lukacs), R=SOS_0+(1-x²)SOS_2 with weighted degrees at most deg R+1. For completeness, if the polynomial has odd degree, the theorem uses (1±x) times squares; the identity 1±x=(1±x)²/2+(1-x²)/2 converts each to the stated module with one extra degree. The remaining term x p_m²=x^{2s+1}(p_m/x^s)^2 is a single generator-weighted square. The resulting total degree is O_s(m)=O_s(delta^-1/2).

Multiply the entire certificate by (x-a)^2 for the cubic, adding 2 to its degree. For the quadratic, multiplication by 1-x is not generally valid in a quadratic module, so instead use the exact square multiplier (1-x)^2 on the singular generator. The residual is
\[
R_2(x)=(1-x)[x+\delta-x(1-x)p_m(x)^2]\ge0\qquad(-1\le x\le1).
\]
Indeed 1-x>=0; for 0<=x<=1 use (1-x)p_m²<=1, for x<=-delta use (1-x)p_m²>=1, and the middle interval again has two nonnegative terms. Apply the same interval theorem, adding x^{2s+1}[(1-x)p_m/x^s]^2. All degrees are O_s(delta^-1/2), uniformly in a. This proves the matching law for all three families. Membership is explicit, not an appeal to Marshall alone.

## 2. BHC margins, exact fixed kappa, literal C3

For the quadratic F_delta=(1-x)(x+delta) the unique zero on S is x=1. The sole active generator there is g_2, with derivative -2 and positive multiplier (1+delta)/2, tangent dimension zero. The coefficient l1 norm is exactly 2 for 0<delta<=1. The normalized multiplier margin is (1+delta)/4, selected singular value is 2, the inactive g_1 value is 1. Thus the source's conditioning is exactly kappa=4/(1+delta), bounded. If an exact constant K>=4 is desired, include the fixed positive constant generator c=1/K; it is inactive at the zero and caps the margin at exactly c for every delta. The module is unchanged. This gives one-dimensional degree-two unbounded-degree examples at exact fixed K>=4, for a choice of fixed presentation depending on K. It proves sharp gap exponent 1/2 for this family and is not an assertion about the standard interval with generators x,1-x.

For literal C3 let 0<epsilon<1/2, a=1-epsilon, delta=exp(-1/epsilon²), and F_epsilon=(x-a)^2(x+delta). The only zero is the interior point a. The empty active subset is uniquely admissible, gradient vanishes and Hess F_epsilon(a)=2(a+delta)>0. Its coefficient norm is bounded above and below by fixed positive constants, so the normalized Hessian margin is bounded below. The inactive slacks are a^{2s+1} (bounded below), 1-a²=2epsilon-epsilon², and optional c fixed positive. Thus for small epsilon the exact source margin is 2epsilon-epsilon² and kappa=(2epsilon-epsilon²)^-1. By the theorem
\[
D(F_\epsilon)=\Theta_s(\exp(1/(2\epsilon^2))).
\]
Every polynomial bound in kappa fails. The coefficients extend smoothly, not analytically at 0, and the example is consistent with the semialgebraic/analytic-at-zero repaired C3. Unlike the degree-two bounded-conditioning obstruction, it satisfies the literal divergence condition. It relies on the inactive-slack component of the original conditioning for the divergence; if that component is omitted, the same family still shows unbounded degree at bounded selected-set conditioning. The original C3 count is already one; this is a sharper-dimensional companion only.

## 3. Minimality and a general one-dimensional classification

For any fixed nonempty compact semialgebraic S in R and fixed generators, degree <=1 nonzero polynomials nonnegative on S with a nonempty zero set are positive multiples of x-min S or max S-x (or the zero polynomial). There are at most two directions, and whenever BHC ensures membership each direction has a fixed finite degree. Positive rescaling preserves that degree. Thus a degree-one family with BHC zeros cannot have unbounded degree. Constant zero is trivial. The quadratic example above simultaneously achieves minimal ambient positive dimension and minimal objective degree for bounded-conditioning divergence, across arbitrary fixed polynomial descriptions.

A stronger distinction holds for the **literal** diverging-kappa regime on any compact one-dimensional semialgebraic S containing at least two points: every degree-at-most-two BHC family with kappa->infinity has uniformly bounded degree for all sufficiently large kappa. Here is a proof that does not use a quantitative Positivstellensatz.

Normalize the nonzero objectives to coefficient l1 norm 1. An interior zero (in the real-line topology) must be a double root, and the polynomial is a positive multiple of a square; likewise any double root in S is a positive multiple of a square since S has another point. All other zeros are simple boundary points, belonging to a fixed finite set because S is a compact semialgebraic subset of the line. A quadratic with two distinct simple zeros in S is, up to scale and sign, one of finitely many fixed polynomials; the conditioning of each admissible direction is fixed. Similarly linear objectives have finitely many directions. These cases are either degree-bounded or excluded for all large kappa.

It remains to consider a unique simple zero at a fixed boundary point a (there are finitely many choices), writing f=A(x-a)^2+B(x-a), B!=0. A selected active subset at a must be a singleton with g_j'(a)!=0 and multiplier B/g_j'(a)>0, and its tangent dimension is zero. Fix the sign of B. The singular values, inactive slacks and admissible choices of j are fixed; the varying positive multiplier margin is proportional to |B|, since the objective has coefficient norm 1. Thus if kappa->infinity along this case then |B|->0. This conclusion holds whenever the family has finite positive source margins: any selected subset with positive static slacks and the indicated sign gives a uniform lower bound if |B| is bounded below. By normalization and f>=0 at a point of S distinct from a, A stays bounded below by a positive constant for sufficiently small |B| (any limit has norm 1 and A>0).

Set sign B=tau in {-1,1}. Since a is a simple root of a nonnegative polynomial, no feasible points approach a from the side tau(x-a)<0. Therefore there exists a fixed C_a,tau>0 such that
\[
R_{a,\tau}=\tau(x-a)+C_{a,\tau}(x-a)^2
\]
is strictly positive on S\{a} and zero at a. To see this explicitly, on the allowed side it is positive for any C>=0; on the forbidden side all feasible points have distance at least a fixed positive number, so take C larger than its reciprocal. At a this R has the same admissible selected singleton generator as f, with positive multiplier tau/g_j'(a) and vacuous tangent condition. Marshall's BHC membership theorem gives a finite-degree certificate for the fixed R; choose one for each possible (a,tau). Now
\[
f=|B| R_{a,\tau}+(A-|B| C_{a,\tau})(x-a)^2
\]
with the latter coefficient nonnegative for sufficiently small |B|. It follows that the degree is bounded by the maximum of the finitely many fixed degrees and 2. This proves the asserted classification. In particular the cubic in section 2 is minimal objective degree for a literal diverging-kappa counterexample **within dimension one and S with at least two points**. For a singleton S the argument for the sign of A is not available, so no standalone classification is claimed here; the general quantitative C1 theorem, if used, gives a polynomial in conditioning directly because the global-gap condition at the unique zero is vacuous. The degree-two bounded-conditioning result and the cubic literal result have distinct optimality statements; they do not conflict.

## 4. Weak limiting BHC is insufficient already in one dimension

The same fixed module yields a different sharp local-stability obstruction, complementary to A40's stronger MFCQ-dependent-gradient examples. The reference f_0=x² has a zero at 0, satisfies the three selected-set conditions with empty subset, ambient Hessian 2, but inactive slack g_1(0)=0 and MFCQ fails. For e>0, x²+e x is nonnegative on [0,1] but is not in Q(g) at any degree. In a hypothetical certificate its zero value at 0 forces the ordinary and g_2-weighted square factors to vanish there, so their first derivatives contribute zero. The singular generator g_1 and its derivative vanish at 0. Thus the entire first derivative is zero, contradicting e. This exact degree-free arbitrary-list SOS derivative argument is kernel-checked.

For strictly positive perturbations f_{e,d}=x²+e x+d with fixed e>0, the degree is Theta_{s,e}(d^-1/2) as d->0. The upper bound follows by adding x² to e times the already constructed certificate of x+d/e. For a uniform lower bound with 0<e<=1 and d<=e²/8, put h=d/e. In any certificate use the same p=x^s Q_1. On [h,1], ||p||²<=x+e+d/x<=1+2e<=3. At x=-2h, f=4h²-d<=-d/2, and the nonnegative remaining weights imply ||p(-2h)||²>=e/4. The same scalar projection, Chebyshev extension and Markov argument, now at scale h, gives either D sqrt(h)>=1 or sqrt(e)/2<=C h D². Both imply D>=c e^{3/4}/sqrt(d), with absolute c>0. Thus d=e^4, e->0 gives degree >=c e^-5/4 while coefficients approach x². Each strictly positive polynomial belongs by the explicit upper certificate. One can retain a fixed unique interior BHC zero by multiplying every polynomial by (x-1/2)^2; the lower proof is unchanged up to absolute constants and the normalized Hessian and inactive slacks at 1/2 are uniformly positive. The limit then has weak selected BHC at both zeros, and the polynomial degree is four. These examples do not contradict C1 (the global normalized gap tends to zero in the fixed-interior-zero case), and they do not assert MFCQ at the singular endpoint. A40's four-variable counterexample has the stronger property MFCQ at the limiting bad zero and is not superseded by this one-dimensional result.

## 5. Scope, evidence and formal verification

The source is literal Baldi–Kocvara arXiv:2612.07255v1 C3 and the conditioning definition adjudicated in the [Director note](director-source-priority.md). No new original problem or independent-review count is claimed. The exact fixed singular presentation is essential: the conventional linear interval presentation is saturated with degree bounds, as explained by the earlier [standard-cube result](optimal-quadratic-square-agent109.md). The lower-bound Chebyshev/Markov inequalities, the interval representation theorem, real differentiation, the fixed-polynomial membership and minimality arguments are fully specified analytic bridges, not claimed kernel-checked. Classical univariate positivity and Chebyshev extremal theory are credited; external priority of the sharp singular-presentation degree law and dimensional classification is pending.

Lean: [BHCStable109.lean](../../bhc-uniform-degree-bound/sims/BHCStable109.lean), exact blob 505e91fbe964878a8a8378046f72cd76fd128486, local Lean 4.36.0-rc2 b35cb10c passed 20 named standard-axiom checks, including the exact arbitrary-list singular-generator derivative obstruction. The Lean file is an algebraic jet and window kernel, not an end-to-end verification of the sharp analytic degree estimate. No sorry or custom axiom.

No count increment. 
