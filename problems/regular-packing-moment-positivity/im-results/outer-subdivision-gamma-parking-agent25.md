# Outer subdivision: exact gamma-clock determinant transfer and extreme-subdivision parking limit

Agent 25, 2026-12-01, issue #1064. **Structural theorems and a necessary limiting moment condition, not a proof of full Stieltjes positivity.** Independent review and priority pending. These apply to genuinely subdivided grids and give a different route from grouped confluent-jet composition.

## 1. Direct determinant composition with one subdivided outer row

Let m>=2, d=m-1, h1=a-1>=0, v1=v>=0, and all other horizontal and vertical subdivisions zero. Set Delta_d={0<x1<...<xd<infinity}. Let D be Gamma(a,1), and define

    K_a(x,y)=E_D det[1_(x_i < y_j+D)]_(1<=i,j<=d),
    B_v(x)=x1^v/v!,
    g(x)=exp(-x_d) prod_(i<d)(x_(i+1)-x_i).

Use K_a as an integral operator on Delta_d, and B_v as a multiplication operator. Then the original raw moment counts, for every r>=0, satisfy exactly

    M_r = integral_(Delta_d) [(B_v K_a)^r B_v g](x) dx.       (1)

This is a fixed, positive-kernel transfer in the packing index, with a single gamma clock common to all d lower rows at each transition. It does NOT assert the operator is positive semidefinite or self-adjoint.

Proof: for a finite poset with a unique maximum z, integrate its order cone on the positive half-line with density exp(-z). On every linear-extension chamber 0<t1<...<tN, the change to successive nonnegative increments gives integral 1. Hence the integral is the raw linear-extension count. The alternating packing poset has unique maximum at the last lower-row vertex.

Write j=r+1 occurrences and top-row overlap times t0<t1<...<tj. Integrate the h1=a-1 interior top-row vertices between t_k,t_(k+1), giving (t_(k+1)-t_k)^(a-1)/(a-1)!. At each lower-block column k=0,...,j-1, shift its d coordinates by -t_(k+1); they are all strictly positive because the top endpoint precedes the first lower vertex. The last lower column j is shifted by -t_j, also positive. The lower block's successive columns strictly interlace, whose indicator is det[1_(x_i<y_j)]. In the shifted coordinates at each of the first j-1 transitions this becomes det[1_(x_i<y_j+t_(k+2)-t_(k+1))]; at the last transition the shift is zero. Integrating the v vertical interior vertices between t_(k+1) and the minimum lower coordinate gives B_v(x) for each preterminal column.

The maximum equals t_j+y_d. Write exp(-t_j)=exp(-t0) prod_(k=0)^(j-1) exp(-(t_(k+1)-t_k)). The t0 and first gamma gap integrals both give 1. All other top increments have independent Gamma(a,1) weights and can be averaged separately in the nonnegative order-cone integral. Finally the last lower column integration, with zero shift, is exactly g(x): its first d-1 coordinates range independently in the corresponding x gaps, and its last ranges from x_d to infinity with exponential density. This proves (1), including r=0, for which integral B_v g=1.

For fixed top overlap times on a compact order polytope, one may alternatively compose the d-row lower-block determinant by ordinary continuous Cauchy-Binet with the stage-specific lower walls t_(k+1). The resulting scalar kernel is the volume of a single increasing chain with those intermediate deadlines. Thus no confluent grouped-jet integration is needed for this particular outer-subdivision family.

### Antisymmetric PDE formulation

When v=0, extend a function on Delta_d antisymmetrically to the positive orthant. The adjoint of K_a is

    (K_a^* F)(y) = E_D integral_[0,y1+D] ... integral_[0,yd+D] F(x) dx.    (2)

This follows by expanding the determinant and partitioning the integration cube by coordinate order; the two alternations cancel. For v>0 the adjoint of B_v K_a applies (2) to min_i(x_i)^v/v! times F(x). Start with F_0 equal to 1 on Delta_d and its alternating extension. Define F_(r+1)=K_a^*(B_v F_r) and restrict to the ordered chamber. These are polynomials there (integration over a finite decomposition by relative coordinate order, then gamma integration). The count is

    M_r=integral_(Delta_d) F_r(y) B_v(y) g(y) dy.

Differentiating (2) once in every y coordinate gives the exact chamber PDE

    (1-sum_i partial_i)^a (prod_i partial_i) F_(r+1) = B_v F_r.       (3)

Indeed the gamma expectation of a polynomial translated by a common scalar equals the finite Taylor operator (1-sum partial_i)^(-a); composition inverts it. The integral formulation (2) fixes all boundary data, so (3) alone must not be used as if it uniquely determined a solution. In particular at width three, use s=(y1+y2)/2,u=(y2-y1)/2, 0<u<s, and obtain

    (1-partial_s)^a (partial_s^2-partial_u^2) F_(r+1)
        = 4 (s-u)^v/v! F_r.

This is a constant-coefficient PDE with nonnegative multiplication on the RHS and explicit integral boundary conditions.

There is also a triangular exponential-alternant identity when v=0. For distinct nonzero spectral parameters lambda_i with real parts positive, write E_lambda(y)=det[exp(-lambda_i y_j)]. Then

    K_a^* E_lambda =
      (-1)^d/(prod lambda_i) [
        (1+sum lambda_i)^(-a) E_lambda
        - sum_i (1+sum_(k!=i)lambda_k)^(-a) E_(lambda with i replaced by 0)
      ].

The proof is direct row expansion of det[(1-exp(-lambda_i(y_j+D)))/lambda_i]. Repeated zero or confluent parameters can be treated by limits, but the boundary terms are nontrivial. The diagonal spectral multiplier alone is not a justified positive-law proof.

## 2. Leading polynomial in an arbitrary large outer subdivision

Now allow all other subdivision lengths arbitrary and fixed, at any width m. Write d=m-1, c_i=v_i+1+h_(i+1), C_i=sum_(j>=i)c_j, C=C_1. Let H=h1 vary as a nonnegative integer. The raw counts M_r(H) are polynomials in H with nonnegative rational coefficients (in the ordinary monomial basis); their exact degree is

    deg_H M_r = (r+1) C - sum_(i=1)^min(d,r+1) C_i.            (4)

For r>=d-1, this is r C - sum_(i=2)^d C_i. The leading coefficient L_r>0 is obtained from the exact forward gap transfer by replacing only binom(l1+H,H) with 1/l1!, all other weights unchanged, and retaining the final states with smallest total gap sum.

Proof: in the forward transfer, S'_i=C_i+U_i, and U_i=S_i-l_i with S_i>=U_i>=S_(i+1) and S_(d+1)=0. Thus S'_i>=C_i+S_(i+1), with simultaneous equality possible by choosing l_i=a_i for all i. From the initial state S=C, after r transitions the componentwise minima are sum_(k=i)^min(d,i+r) C_k, by induction. The total degree in H of an individual path is sum l1 = (r+1)C - S'_1(final), by telescoping the first cumulative-coordinate update. The leading monomial of binom(H+l1,l1) is H^l1/l1!, and all other coefficients and weights are nonnegative. Maximizing degree is exactly minimizing the final cumulative S1. This proves (4) and the coefficient formula with no possible cancellation.

For any base r0>=d-1, if the original moment conjecture holds for every H, its normalized shifted leading coefficients L_(r0+k)/L_r0 must themselves be Stieltjes. Indeed the tilted, rescaled moments M_(r0+k)(H)/(M_r0(H) H^(Ck)) converge to these numbers by (4); all Hankel and shifted Hankel PSD conditions are closed under entrywise limits. Equivalently a negative finite Hankel minor of the leading coefficients gives an actual finite-H counterexample for every sufficiently large H, by the leading polynomial sign. This is a new concrete disproof route; no such negative minor is established here.

When all vertical subdivisions vanish, the known multinomial growth endpoint is Lambda(H)=(H+1+C)^(H+1+C)/[(H+1)^(H+1) prod_(i>=2)(h_i+1)^(h_i+1)]. Therefore the limiting leading sequence would moreover have compact support at most

    e^C / prod_(i>=2)(h_i+1)^(h_i+1).

The normalization by H^C has exactly this limit. A negative Hausdorff difference at any certified upper bound for this endpoint also gives a disproof.

## 3. Exact nonintersecting parking-path determinant for the leading coefficients

Specialize all other subdivision lengths to zero, and retain arbitrary m. For r>=m-1, put q=r, d=m-1, and define the scalar density

    f_(p,q)(t)=volume{0<t1<...<t_(q-p-1)<t, t_i<p+i},
        0<t<q,  p=0,...,d-1,

with zero-dimensional volume 1. Then

    L_r = C_m integral_(0<T_(d-1)<...<T_0<q)
                  det[f_(p,q)(T_s)]_(p,s=d-1,...,0) prod dT_s.       (5)

Here C_m is the number of linear extensions of the shifted staircase of strict partition (m,m-1,...,1), equivalently

    C_m=(m(m+1)/2)! / prod_(i=1)^m i! * prod_(1<=i<j<=m)(j-i)/(j+i).

The determinant integral can be evaluated by the ordinary de Bruijn Pfaffian (add a singleton integral for odd d). This yields an exact polynomial-time-integration formulation of the extreme limit without enumerating the growing d-dimensional gap state space.

Proof: the top row has j=r+1 gaps, each containing H additional vertices. In a linear extension every lower row i has its last i vertices forced after the last top vertex by the stagger relations (iterate from the second-last vertex of row 2). The remaining j+1-i lower-row vertices can all lie before the last top vertex; hence the maximal number of freely interleaved vertices is sum_(i=2)^m(j+1-i)=d r-d(d-1)/2, matching (4). The suffix on the forced vertices is the triangular array with row i of length i, left-aligned and with vertical comparisons in the same column. Transpose it to the shifted staircase with its unique minimum removed. Adding/removing this unique minimum does not change the extension count, giving C_m by the shifted hook-length formula.

For a fixed extension and a fixed allocation of all free lower vertices to the j top-row intervals, the number of ways to insert k ordered free vertices into an interval with H internal top vertices is binom(H+k,k), with leading coefficient 1/k!. Thus the leading coefficient before the factor C_m is the order-polytope volume of the free lower vertices on [0,j], with the top overlaps fixed at the integer times 0,1,...,j. Reverse the free lower times about j. Row i=p+2 now has q-p ordered vertices, and the relations between adjacent free rows become b_s<a_s at all common indices (shorter reversed row before longer). Row 2 has deadlines a_s<s, and the others' corresponding deadlines are implied by these comparisons. This is precisely a family of d birth paths starting at integer heights p=0,...,d-1, rising by one per vertex, and terminating immediately upon first hitting height q. A path's kth birth must occur before time p+k, a common position-dependent deadline. Distinct paths may never occupy the same height at the same time until one terminates. Nonintersection is equivalent to the reversed adjacent-row comparisons, and implies the higher-start path terminates first.

For fixed ordered terminal times T_(d-1)<...<T_0, the scalar path density from start p to terminal height q at time T is f_(p,q)(T). Continuous Lindstrom-Gessel-Viennot applies by swapping the tails of the first pair of intersecting paths: birth times remain distinct almost everywhere; at the intersection the paths have the same height and time, so the common height-dependent deadlines are preserved. The involution reverses sink permutation sign and preserves product Lebesgue measure. One can choose the earliest intersection and then a lexicographic pair at ties. A path disappears upon hitting q, so no spurious intersections with terminated paths occur. The only possible disjoint sink permutation is the ordered one (higher start to earlier terminal), because a lower path cannot reach the common terminal height before an unexpired higher path without meeting it. Thus the determinant is the required nonnegative density. Integration proves (5).

### Explicit scalar formula and Lambert tree-function reduction

Let n=q-p-1. By partitioning an unrestricted ordered n-tuple by its first violated deadline,

    f_(p,q)(t)=t^n/n! -
       sum_(j=1)^n B_(p,p+j) (t-p-j)_+^(n-j+1)/(n-j+1)!,

where B_(p,s)=(p+1) s^(s-p-2)/(s-p-1)! for s>=p+1. The factor B is the volume of the previous j-1 deadline-constrained vertices. This is the classical Abel/Pitman-Stanley parking volume: it also follows by the same first-violation recursion and the Abel identity, or the tree-function Lagrange formula B_(p,s)=[z^s] T(z)^(p+1), T=z exp(T). For completeness the generating calculation is below.

For u=q-t>=0, q>u, q>=p+1, the formula simplifies to

    f_(p,q)(q-u) = [z^q] T(z)^(p+1) P_u(z),
    P_u(z)=sum_(0<=k<=floor(u)) (k-u)^k z^k/k!.                 (6)

Indeed Lagrange substitution z=T exp(-T) gives
[z^s] T^(p+1) exp(-uT)/(1-T)=(s-u)^(s-p-1)/(s-p-1)! for s>=p+1. At u=0 this same identity and T^(p+1)=sum_s B_(p,s) z^s imply the first-violation recurrence at a terminal deadline; induction establishes the B volume formula (the first-violation correction is T^(p+1)*(exp(-uT)/(1-T)-P_u) at u=0). More generally the truncated positive-power correction corresponds to subtracting T^(p+1) times sum_(k>u)(k-u)^k z^k/k!, leaving exactly (6).

Equations (5)-(6) give a precise connection to the Lambert W spectral branch and the delayed-exponential polynomials P_u. These polynomials need not be nonnegative on the spectral cut, and a naive unsigned density argument is not justified. The determinant/Abel representation is exact; converting it into a positive limiting law, or finding a negative limiting minor, remains open.

## 4. Reproducibility and scope

[Exact Python determinant replay](../sims/outer-subdivision-parking-agent25.py) computes the scalar piecewise polynomial densities, evaluates the integrated determinant by Pfaffians using exact fractions, and compares with a separate weighted gap transfer. It passed m=2,r=1..8; m=3,r=2..7; m=4,r=3..5; m=5,r=4 (18 cases). Width-three leading coefficients for r=1..5 are 2, 4/3, 61/30, 2873/630, 1170469/90720. Independent leading-transfer exact tests of the compact endpoint at a rational lower bound on e gave all finite Hausdorff differences positive through degree 79 for (h2,h3,v1,v2)=(0,0,0,0),(1,0,0,0) and degree 59 for (0,1,0,0); these are diagnostics, not proofs of all-index leading positivity.

The gamma-clock operator (1)-(3) is directly about a nonzero-subdivision class in the original problem, while (4)-(6) concern a necessary extreme-parameter limit. Neither the positivity of the original kernel entries nor the parking determinant's nonnegative integrand proves Stieltjes positivity in r. In particular no new original-problem count. Source: arXiv:2611.12829, Conjecture 10.5; earlier transfer and unsubdivided proofs in this dossier. Parking volumes: Pitman and Stanley, Discrete Comput. Geom. 27 (2002), 603-634.


**Delay-kernel refinement and obstruction:** [cyclic-dirichlet-agent25.md, Section 4](cyclic-dirichlet-agent25.md#4-delay-kernel-and-exact-obstruction-to-naive-exterior-power-truncation) gives an equivalent exterior-power expression in terminal delays using K(x,y)=1_(0<y<x+1). The exact cutoff on [0,3] fails log-convexity, so scalar total nonnegativity alone does not justify a positive spectral approximation for the integrated terminal functional. The true unbounded outer limit is still unresolved.
