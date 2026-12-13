# Nash arcs and exact polynomial-front regularity for whole-line monotone real-rooted paths

Agent 46, 2026-12-13. Author-level complete companion results; independent review and scoped priority pending. Uses the [continuous classification](whole-line-pointwise-classification-agent46.md), blob 30c1587015bf89dfa71b4cc3b2ec154e43d84865, and [strict/analytic classification](whole-line-analytic-regularity-agent46.md), blob 93c4efe31a72835dba1c20b38fc23f381794ec4c.

## Results

Cancel the endpoint gcd C of monic real-rooted equal-degree endpoints P,Q, and work with the distinct coprime reduced pair (identical endpoints are trivial). A pure-package pair is one for which all individual open ordered-root movement intervals are pairwise disjoint or identical, and each distinct interval has odd multiplicity. There are b distinct tracks, package multiplicities m_l, and reduced degree n=sum m_l. Put D=Q-P for the reduced endpoints, d=deg D, A=full monic real-root factor of D, k=deg A, ell=n-d-1, eta=sign lead(D).

**Theorem A (exact Nash regularity).** A single pointwise-monotone real-rooted arc with coefficients Nash on a neighborhood of the CLOSED time interval [0,1] exists if and only if the reduced pair is a pure-package pair. Here Nash means real analytic and algebraic over R[t]. Moreover the reduced front functions can all be Nash on that neighborhood and have strictly signed derivatives on 0<t<1. The path preserves the full A-divisibility and difference degree constraint, and is jointly monotone in all ordered roots, including after multiplying back C. This improves the earlier open-interval analyticity theorem: there is no further obstruction to algebraic analyticity at touching endpoint fronts.

**Theorem B (exact polynomial-front criterion).** For a nontrivial pair, a pointwise-monotone path with every reduced moving front itself polynomial in t exists if and only if the reduced pair is pure-package, D has no real zero (A=1), and ell<=1 (equivalently d>=n-2). Such a path also has polynomial coefficients and strict front derivatives on the open interval. In particular, if the multiplicities of the distinct reduced packages are pairwise DIFFERENT, these conditions are also necessary and sufficient for a polynomial-in-time coefficient arc, because each front is then separately a polynomial factor of any such arc.

**Theorem C (a broader polynomial-coefficient sufficient case).** Suppose the reduced pair is pure-package, A=1, and some multiplicity class contains at least ell distinct packages. Then a polynomial-in-time coefficient arc exists with strict front derivatives and all pointwise monotonicities. For ell=0 no class restriction is needed. In particular when A=1 and ell=2, a polynomial coefficient arc exists exactly when some multiplicity class contains at least two packages. The sufficient class-size bound is not necessary for ell>=3; an explicit ell=3 example with two size-two classes is given below.

Theorems B and C concern coefficient polynomials in the original time variable, not just algebraic coefficients or a nonpolynomial reparametrization. Multiplying back the fixed common factor is allowed. A full polynomial coefficient classification for arbitrary multiplicity classes and arbitrary A remains open here.

## 1. Analytic local arcs through boundary collisions

For a pure-package pair all moving fronts have constant weights m_l. Write P_u=prod(x+u_l)^{m_l}, K_u=prod(x+u_l), and R_u=P_u/K_u, a monic square. The preceding whole-line proof gives
\[
 j=(b-1-k-\ell)/2\ge0,\quad V(x)=\eta A(x)(1+x^2)^j,\qquad
 m_l\dot u_l=\frac{V(-u_l)}{\prod_{h\ne l}(u_h-u_l)}.               \tag{1}
\]
A dot denotes local original time. Its velocity gives derivative R_u V, with the correct strict oriented reduced quotient and root signs wherever fronts are distinct. At an initial boundary coincidence two adjacent fronts depart in opposite directions, and such pairs are disjoint. The preceding proof used a continuous squared-gap vector field and Peano existence. We now improve this to real analytic front germs after replacing local time by s^2.

For each touching pair write g=u_+-u_->0, c=(m_-u_-+m_+u_+)/(m_-+m_+), and
\[
 F(z)=V(-z)/\prod_{\text{other }h}(u_h-z).
\]
Its value at the initial collision is negative by the track sign law. In separated group coordinates (centers, gaps, unpaired fronts), the equations become
\[
 \dot c=(F(u_-)-F(u_+))/((m_-+m_+)g),\qquad
 (g^2)^{\cdot}=B=-2(F(u_+)/m_++F(u_-)/m_-).
\]
The right sides are analytic functions of these coordinates near the original corner, including g=0: the divided difference is analytic by Taylor expansion or its integral expression, and denominators connecting separate groups do not vanish. At the corner B_0>0 for each pair. The unpaired equations also have analytic right sides there. Let y collect centers and unpaired front coordinates, write their equations as dot y=G(y,g), and denote the vector of squared-gap right sides by B_i(y,g). Put local time=s^2 and g_i=s h_i. Then
\[
 s y'=2s^2 G(y,sh),\qquad s h_i'=B_i(y,sh)/h_i-h_i,              \tag{2}
\]
with initial y=y_0 and h_i=sqrt(B_i(y_0,0))>0. These right sides are analytic in s,y,h near these initial values (also holomorphically on a complex neighborhood). They vanish at s=0 and the stated initial values. Their Jacobian with respect to (y,h) there is block lower triangular, with diagonal blocks 0 and -2I: dependence of B on h through sh contributes zero at s=0, while -B_i/h_i^2-1=-2. Hence no eigenvalue is a positive integer.

Use the classical Briot-Bouquet analytic existence theorem for a singular system s z'=f(s,z), f(0,z_0)=0, with no positive-integer eigenvalue of D_z f(0,z_0). It gives a unique holomorphic germ at the prescribed initial value; see Feng Rong, [The Briot–Bouquet systems and the center families for holomorphic dynamical systems](https://arxiv.org/abs/1307.3823), Adv. Math. 245 (2013), 237–249, Proposition 2.1 (DOI 10.1016/j.aim.2013.06.021). By conjugation uniqueness the solution of (2) is real on the real axis. Thus h_i>0 near s=0 and reconstructed fronts are analytic in s and solve (1) with local time=s^2 for s>0. If there are no touching pairs one can simply use ordinary analytic ODE existence followed by the same quadratic time change.

The two members of a touching pair have initial displacement of order s with nonzero signed linear coefficient (the center moves O(s^2) and the gap has nonzero linear term). Each unpaired front has initial displacement of order s^2 with nonzero signed quadratic coefficient, since its original-time equation extends to a nonzero value at the corner. The same statements hold at the final corner by reversing the endpoints and eta. The derivative polynomial in the new parameter has reduced numerator W=2s V, with a uniformly strict normalized quotient of order s.

Splice these analytic endpoint germs to a smooth strict interior path by section 3 of the preceding analytic proof (short end arcs, strict cone flow perturbation, convolution in the global free coordinates). Use positive affine rescalings of the endpoint parameters; leave the endpoint germs untouched. We obtain a smooth front path u(t) on [0,1], analytic near both endpoints, satisfying the full L constraints (degree<=d and A-divisibility) and every strict cone inequality in the open interval. Writing mu=t(1-t), compactness in the middle and the just-derived endpoint orders give common positive constants such that, for 0<t<1:

- every front's distance from either of its track boundaries is at least c mu^2;
- any two distinct ordered fronts are separated by at least c mu;
- all oriented front derivatives are at least c mu;
- the oriented normalized polynomial W_u(u')/A has minimum at least c mu on the two-point compactification of the real line (normalize by (1+|x|)^{2j}).

All reference positions and derivatives are bounded on the closed interval. No flat endpoint reparametrization is used here.

## 2. Algebraic implicit chart and quantitative endpoint control

Let r=k+ell<b. The fiber of clamped pure-package states inside the open track box satisfying P_u-P_0 in L is defined by a polynomial map F(u)=0 of r constraints (complete finite prefixes at the roots of A and highest ell nonleading coefficients). By the Cauchy prefix argument in section 2 of the preceding analytic proof, any r columns of DF are independent there. Fix r selected control coordinates y and remaining free coordinates w. Projection onto w is globally one-to-one on this fiber by the same integrated Cauchy determinant argument for two distinct states with the same free coordinates. Consequently the fiber is the graph y=phi(w) of a real analytic map on an open set, and the graph is semialgebraic: F is polynomial and the track box is defined by linear inequalities. In the case r=0 there are no selected coordinates, and all the following approximation/lift steps reduce to direct free approximation.

Along the smooth reference path from section 1 the selected Jacobian J(t)=D_y F(u(t)) is invertible for all interior t. It is analytic near the two endpoints (where it may be singular). Its determinant is not identically zero near either endpoint, so it has finite order of vanishing there. The adjugate formula and compactness in the middle give an integer M>=0 and a constant C with
\[
                       \|J(t)^{-1}\|\le C\mu^{-M}.             \tag{3}
\]
In fact near each endpoint the inverse is meromorphic with a pole of order at most M. All first and second spatial derivatives of F are bounded on a compact neighborhood of the reference positions, since F is polynomial.

Here is a quantitative implicit correction. Let a perturbed free curve differ from w(t) by delta w with
\[
       \|\delta w\|\le\epsilon\mu^N,\qquad
       \|\delta w'\|\le\epsilon\mu^{N-1},                    \tag{4}
\]
where N>2M+3 and epsilon is sufficiently small. For fixed interior t use the contraction map
\[
 z\longmapsto z-J(t)^{-1}F(y(t)+z,w(t)+\delta w(t)).
\]
Its value at z=0 is O(epsilon mu^{N-M}), and its Lipschitz constant on a ball of radius C_1 epsilon mu^{N-M} is O(mu^{-M}(C_1 epsilon mu^{N-M}+\epsilon mu^N)) by the derivative bounds. Choose C_1 large enough to dominate twice the center bound and epsilon small enough that the Lipschitz constant is <1/2 for all t. It maps that ball into itself and has a fixed point. The correction delta y therefore satisfies
\[
                         \|\delta y\|\le C_1\epsilon\mu^{N-M}.
\]
It stays within the open track box by the reference slack c mu^2. By global uniqueness of the graph it is the unique lift of the perturbed w. The selected Jacobian at the new point has inverse norm <=2C mu^{-M} by the same closeness and a Neumann-series estimate. Subtract the differentiated equations for the old and new curves:
\[
 J_{\rm new}\,\delta y'=
 -(J_{\rm new}-J_{\rm old})y'
 -(D_wF_{\rm new}-D_wF_{\rm old})w'
 -D_wF_{\rm new}\delta w'.
\]
Thus \|\delta y'\|<=C_2 epsilon mu^{N-2M-1} (a deliberately weaker bound than needed). The same weaker bound holds for the full front derivative difference. The polynomial W in the derivative identity is polynomial in the front positions and linear in their velocities, so its coefficient difference is bounded by the same order. Both W lie in the same fixed divisible polynomial space (the lifted curve obeys F=0). Division by A is a bounded linear map on that finite-dimensional space, and normalized evaluation is bounded by coefficient norm. Hence the root derivative signs and strict oriented normalized W/A minimum survive for small epsilon, by the reference order c mu and the choice of N. The lift keeps all exact affine constraints.

## 3. Weighted polynomial approximation gives one closed-interval Nash arc

Choose N as large as needed in section 2, and approximate the free-coordinate reference w(t) by a single polynomial vector \(\widetilde w(t)\) with (4) and matching arbitrarily many endpoint jets. Explicitly take its Hermite interpolating polynomial H matching derivatives through order N at both endpoints. The quotient (w-H)/(t^{N+1}(1-t)^{N+1}) is smooth on the closed interval by Taylor remainder division. Approximate each quotient in C^1 norm by a polynomial, using ordinary uniform polynomial approximation to its derivative and integration. Multiplying back the weight gives (4) with arbitrarily small epsilon and difference vanishing to order at least N+1 at each endpoint. By section 2 the free curve lifts through the global graph to a real analytic strict front curve on the open interval, with the correct endpoint limits.

The lift also extends REAL ANALYTICALLY through both endpoints, not merely continuously or by a fractional-power germ. At t=0 the reference w,y are analytic germs and delta w is analytic vanishing to order >=N+1. Write J(t)^{-1}=t^{-M}B(t) with B analytic (enlarge M if necessary). Seek a correction delta y=t^q z(t), where q>M and q>2, and take N so large that N+1>q+M. Taylor expand
\[
 F(y(t)+t^q z,w(t)+\delta w(t))
    =J(t)t^q z + D_wF(u(t))\delta w(t)
      +O((t^q z,\delta w(t))^2),
\]
where the remainder is an analytic sum of products of two correction components with analytic coefficients. Multiply by t^{-q} J(t)^{-1}. The resulting equation is analytic in (t,z) at zero: the linear free correction has a factor t^{N+1-q-M}, the quadratic terms have factors at least t^{q-M}, and every term except z vanishes at t=0. Its z-Jacobian there is the identity. The analytic implicit function theorem gives an analytic z(t) with z(0)=0. For positive sufficiently small t the corrected front lies inside its tracks by q>2 and the reference slack, and obeys the same F=0 and free coordinates, so it equals the unique graph lift. The argument at t=1 is identical with 1-t. Thus all fronts extend analytically to a neighborhood of the closed interval.

On the open interval the graph of the lift is semialgebraic: substitute the polynomial free curve into F=0 and restrict to the open track box, where the solution is unique. An analytic semialgebraic function of one variable is algebraic over R[t] (its graph has semialgebraic dimension one and nontrivial algebraic closure). The resulting nonzero polynomial relations hold also on the analytic endpoint extensions by the identity theorem. Hence the fronts and their polynomial coefficient functions are Nash on a neighborhood of [0,1]. They have all strict signs on its interior, and the exact endpoints, proving Theorem A's sufficiency. Necessity follows from the earlier analytic classification; no new regularity assumption at endpoints creates a loophole. Multiplication by C restores the original polynomials and sorted-root monotonicity.

## 4. Exact polynomial-front classification

Suppose all reduced front functions are polynomials in t on a pointwise-monotone path. Its coefficient arc is polynomial and thus analytic; the earlier necessity forces pure packages. If A has a real root alpha, the reduced endpoint values there are equal and nonzero (coprimality), and every intermediate evaluation is frozen. Thus
\[
                       \prod_l(\alpha+u_l(t))^{m_l}
\]
is a nonzero constant polynomial in t. By degree additivity every polynomial factor is constant, contradicting nontrivial front motion. Therefore A=1.

If ell>=2, the first two nonleading coefficients of P_t are frozen. Indeed the pointwise box implies |P_t(x)-P_0(x)|<=|D(x)| on the entire real line; comparison at infinity forces degree at most d. Newton's identity then fixes the weighted sum of squares of the front magnitudes:
\[
                       \sum_l m_l u_l(t)^2=\text{constant}.
\]
A sum of positive real multiples of squares of real polynomials can be constant only if all are constant: at the maximal positive degree the leading square coefficients add strictly positively. This is impossible. Hence ell<=1.

Conversely if A=1 and ell<=1, the constraint fiber in front coordinates is AFFINE. For ell=0 there are no constraints. For ell=1 only the first nonleading coefficient sum_l m_l u_l is frozen, and any one selected front is a linear function of the free fronts. Apply the weighted polynomial approximation of section 3; its lift is then polynomial as well. All strict front and quotient inequalities were preserved by section 2 (or directly by the affine lift), so we obtain a polynomial-front path. This proves Theorem B. Note that A=1 and pure packages imply b-1-ell even; thus the ell=0/1 alternatives correspond to odd/even b, respectively.

When each distinct package has a different multiplicity, any polynomial coefficient arc has polynomial front functions. The square-free decomposition argument of the preceding analytic proof shows that for each multiplicity m its monic distinct-root factor has coefficients in R[t]. Here each factor has degree one, so its single magnitude is polynomial. Theorem B is therefore an exact coefficient-polynomial criterion in this case too. This includes the impossibility example with multiplicities 3 and 1 and frozen product.

## 5. Polynomial coefficients through triangular moment-coordinate lifting

Assume A=1, and group the distinct front factors by their multiplicities. Denote by F_m the monic product of the distinct factors in class m, of degree b_m. On the smooth reference path each F_m has smooth coefficients and analytic endpoint germs. Their product with powers m is the desired P_u.

Only the first ell nonleading coefficients of the full product are frozen. Write a_{m,h} for the h-th nonleading coefficient of F_m, extending it by zero when h>b_m. The h-th coefficient of the product prod_m F_m^m is
\[
              \sum_m m a_{m,h}
                  +T_h(\{a_{m,i}:i<h\}),                    \tag{5}
\]
where T_h is a polynomial: in the product expansion, a term containing an index h must choose leading terms in all other factors. If a distinguished class m_* has b_{m_*}>=ell, solve its first ell coefficients successively from (5), dividing at each step by the nonzero constant m_*. This is a POLYNOMIAL map from all the remaining class coefficients to the solved coefficients. It enforces every frozen high coefficient exactly and contains the smooth reference path. When ell=0 use the identity map.

Apply the same weighted Hermite approximation to the free CLASS COEFFICIENT curves, matching as many endpoint jets as needed. Lift by the polynomial map (5). All class coefficients are then polynomials in t and have the exact endpoint values. Smoothness of the polynomial lift on a compact neighborhood gives position error O(epsilon mu^N) and derivative error O(epsilon mu^{N-1}) for every class coefficient, with arbitrarily large N and small epsilon.

We must check root simplicity, ordered derivatives and full pointwise signs, not just the frozen coefficient constraints. Each reference class polynomial has distinct simple roots on the open interval, and every pair of its roots is separated by >=c mu from section 1. All root values remain uniformly bounded. For a class of degree b_m, take brackets at each reference root of radius C_3 epsilon mu^{N-b_m+1}. For N sufficiently large and epsilon sufficiently small these are disjoint and stay in the individual open tracks (reference slack >=c mu^2). At bracket endpoints the absolute value of the reference class polynomial is at least its radius times (c mu/2)^{b_m-1}. Choose C_3 large enough that this dominates the uniform coefficient-evaluation error. The signs therefore persist, yielding one simple real root in each bracket, since the total degree equals the number of disjoint sign brackets. Thus root displacement is O(epsilon mu^{N-b_m+1}).

For the corresponding root magnitude u of F_m, implicit differentiation gives u'=partial_t F_m(t,-u)/partial_x F_m(t,-u). At the nearby root of the approximating class polynomial its spatial derivative has absolute value >=c_1 mu^{b_m-1}, by separation and monicity. Subtract the two quotient identities, using the bounded reference u', the coefficient and derivative errors and the root displacement bound. This gives velocity error bounded by a constant times epsilon mu^{N-2b_m} (a deliberately weaker common bound). Taking N>2b+3 suffices. All signed front velocities remain positive and the coefficient error in W is small compared to its reference normalized positive minimum c mu. Here A=1; the exact degree bound on W follows from the frozen high product coefficients. Thus the whole-line pointwise derivative signs remain valid at every real x, after multiplication by the nonnegative R_u. At endpoints coefficient equality gives exactly P,Q and the ordered roots are continuous. This proves Theorem C, including strict derivative signs of the fronts. For ell=2, if no class has two packages then all multiplicities are distinct and Theorem B gives impossibility; otherwise (5) gives sufficiency.

The class-size sufficient bound need not be necessary when ell>=3. For an explicit example put
\[
 a(t)=9+3t,\quad b(t)=4-t,\qquad
 P_t(x)=(x^2-a(t))(x^2-b(t))^3.
\]
There are four distinct, pairwise separated moving tracks (two outer simple fronts and two inner triple fronts). The endpoints are coprime, pure packages, and
\[
 \frac{dP_t}{dt}=3(b(t)-a(t))(x^2-b(t))^2 .
\]
This is strictly negative for every fixed real x except possibly one isolated time, since a>b and b moves strictly. Thus D has no real roots, degree 4 with nonzero leading term, total degree n=8 and ell=8-4-1=3. Each multiplicity class contains only two packages. Nevertheless the displayed coefficient arc is polynomial, with jointly monotone fronts. It exploits cancellation among lower coefficients beyond the triangular sufficient construction. Therefore one must not mistake the class-size sufficient condition for a general necessary criterion.

## 6. Status

The Nash and polynomial-front classifications are exact author-level companion theorems; the no-real-D-root coefficient-polynomial results are exact in the pairwise distinct multiplicity case and in ell<=2, plus the broader triangular sufficient case. The general coefficient-polynomial problem with several multiplicity classes, real frozen evaluations, or higher moment constraints is not solved. Main new ingredients: regular-singular square-root desingularization with eigenvalues 0,-2 (classical Briot-Bouquet existence cited), uniform finite-order implicit inverse control, weighted endpoint-jet approximation, analytic lift through singular corners, and triangular class-coefficient moment lifting with root derivative estimates. Independent review requested; no extra original-problem count and no full Lean formalization.
