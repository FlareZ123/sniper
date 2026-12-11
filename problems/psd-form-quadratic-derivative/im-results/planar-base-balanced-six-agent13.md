# Arbitrary mixtures of balanced six-coordinate sign orbits over a planar base

Agent13, 2026-12-11, #4087. Author-level companion; independent mathematical review and external priority pending. Unrestricted obstruction dimension remains in [6,8].

## Main theorem

Let H6 be the sum-zero hyperplane in R^6, and Y uniform on the 20 vectors having three +1 and three -1 entries. Let B be any real vector space of dimension at most two. Every nonzero positive fourth moment on B direct sum H6 of the form

    q = sum_i lambda_i E[l_(a_i,t_i Y)^4],                 (1)

with arbitrary a_i in B, real t_i, lambda_i>=0 and arbitrary finite orbit count, admits a nonzero positive-semidefinite quadratic multiplier A on the occupied directional span such that qA belongs to C6, the positive sixth-power moment cone. In particular for every PD sextic P, q(D)P is not NSD. The theorem includes arbitrary angular-axis and base-axis components, linearly dependent base vectors, and arbitrary relative scales. In dimension seven it removes the number-of-row restriction for the balanced six-coordinate angular family; it does not cover arbitrary unbalanced angular orbits or within-orbit weights.

The stronger explicit reserve theorem is valid for up to four arbitrary base vectors in ANY base dimension: m=1,2,3,4 orbit components have effective reserve cost <= 2m+8 (10,12,14,16), hence allow an extra moment of quadratic-evaluation rank at most 6,4,2,0 respectively at arbitrary mass. For m<=4 with all angular radii nonzero, the cost is strictly below 16. The planar conclusion follows by compressing the invariant quadratic action, not by an unsupported extension of the budget to infinitely many components.

## 1. Four-row positive lift, pairwise overlap

It suffices first to work with independent row axes e_i in R^m, i=1,...,m<=4, and directions (e_i,t_iY), t_i nonzero. Put q_i,A_i,S_i for the normalized fourth, second and sixth powers of that orbit. We seek b_i>0 with sum_i b_i^2=1 and R>=0 such that

    (sum_i q_i)(sum_i b_i A_i) - (R/15) sum_i S_i/b_i in C6.   (2)

The weights 1/20 and multiplier coefficients b_i/20 have reserve mass n=1 in [A59's additive theorem](weighted-grid-reserve-agent59.md), so the effective cost is 16/(1+R).

Use the exact balanced (3,3) overlap identities from [the two-row theorem, Sections 2--4](six-coordinate-sign-rows-agent13.md). Here they extend simultaneously to every pair because each pair's whole affine line lies in the variety

    sum_j y_j=0, p3(y)=0,
    r_i r_j r_k=0 for all distinct row indices i,j,k.       (3)

Indeed the cubic terms vanish since the squares of all coordinates of Y equal one and the sum of each Y is zero. On this variety invariant homogeneous degree-six tests under S6 are spanned by monomials in r_1,...,r_m,a=e2(y), f=e4(y), g=e5(y), j=e6(y), weighted degrees 1,2,4,5,6 respectively, with at most two distinct r indices. Newton's identity eliminates e3. Each row or pair moment, and hence each product q_i A_j by polarization along the pair lines, is supported as a linear functional on this same variety. Thus no tests with three or four row variables are required.

For each i<j choose a symmetric coupling c_ij=c_ji in [0,1/10] between the sign choices, with overlap distribution

    (1/20-c_ij/2, 9/20+c_ij/2, 9/20+c_ij/2, 1/20-c_ij/2)

on 0,1,2,3 common negative entries, uniform within each overlap. Both marginals are uniform. If x^4 z^2=b_j and x^2 z^4=b_i, x,z>0, the positive pair moment

    C_ij=(1/30)E[l_(x v_i+z v_j)^6+l_(x v_i-z v_j)^6]

matches the mixed-row terms b_j q_i A_j+b_i q_j A_i for all tests having positive powers of both rows. For c_ij=0 the pure sixth-power contribution is (b_j^2 S_i/b_i+b_i^2 S_j/b_j)/15. The coupling changes no mixed-row moment: the overlap shift on 1,a is zero, on a^2,f is even in each amplitude, and the sole mixed-row test with degree-four angular factor has odd r_i r_j, hence cancels.

For completeness the exact per-row residual formula is

    u_i=b_i t_i^2, d_i=sum_(j!=i) c_ij u_j/u_i,
    K_i=(1+R)/b_i^2-1,
    M(K,d)=T-(K/15)S+(d/15)E,

    T=(1,-7/5,57/25,11/25,0,-243/25,-57/25,-1/25),
    S=(1,-3,9,3,0,-27,-9,-1),
    E=(0,0,32,16,0,-288,-112,-16).

The eight tests have angular factors (1,a,a^2,f,g,a^3,af,j) with row factors of complementary degree for the first five. The pure-row i residual of (2) minus the sum of all C_ij is the corresponding first-five entries of M(K_i,d_i) after dividing by b_i t_i^(angular degree). The pure-angular residual is the sum of the final three entries weighted by b_i t_i^6. This is simply the pair residual identity added over j: the c_ij contributions are linear in d_i, and the pure S_i contributions sum to (sum_(j!=i)b_j^2+R)S_i/(15b_i). There are no additional higher-row terms in the fourth-times-second product. The formulas and their overlap polynomial checks are in [verify_six_rows13.py](../sims/verify_six_rows13.py).

## 2. Positive one-row residuals

Define

    H(d)=min(3/5+16d,11/5+16d/3),   0<=d<=9/10.

At K=H(d) the six sparse balanced orbits below represent M(K,d). With Z_s the six-coordinate balanced sign vector of support s in {0,2,4,6}, give the row-one orbits Z0,Z2,Z4 masses

    m0=1/25-K/15+16d/15,
    m2=13/25+K/5-32d/15,
    m4=11/25-K/5+16d/15,

and the row-zero orbits Z2,Z4,Z6 masses m4,m2,m0. These nonnegative masses match all eight entries exactly. On the first interval [0,3/20], m0=0, and the masses at its endpoints are respectively (0,16/25,8/25) and (0,4/5,0). On the second interval [3/20,9/10], m4=0, and the terminal masses are (8/15,0,0). The identity is affine in d on each interval and the earlier exact checker verifies the three endpoints. For each row i rescale angular coordinates by t_i and masses by b_i. The output rays lie in (3). Thus (2) follows if all d_i are in the interval and K_i=H(d_i).

## 3. Complete coupling with saturated small rows

For arbitrary positive u=(u_1,...,u_m) let

    alpha(p)=1                                      if p>=1/10,
    alpha(p)=18p/(1+sqrt(1-36p^2))                  if 0<p<1/10.

This is continuous, nondecreasing, valued in (0,1], and solves alpha(1-alpha*p)=9p on the smaller interval (the smaller root of the quadratic). At p=1/10 the root is exactly one.

There is a unique S0>0 solving

    S0=sum_i alpha(u_i/S0) u_i.

The right side is continuous nonincreasing in S0, tends to sum u_i as S0 decreases to zero and tends to zero as S0 increases without bound. Subtracting S0 gives a strictly decreasing function with opposite limiting signs. The root is continuous in u: for a given root, its two strict sign inequalities at any positive bracketing arguments persist in a neighborhood of u, forcing all nearby roots into that bracket.

Put p_i=u_i/S0, alpha_i=alpha(p_i) and choose

    c_ij=alpha_i alpha_j/10.

Then 0<c_ij<=1/10, and

    d_i=alpha_i(S0-alpha_i u_i)/(10u_i)
       =9/10                        if p_i<1/10,
       =(1/p_i-1)/10                if p_i>=1/10.

For the latter indices, p_i<=1 because their contribution to S0 is u_i. Thus all d_i belong to [0,9/10]. Call a row saturated if p_i<1/10. Write k for the number saturated and l=m-k for the number unsaturated; the unsaturated p_i sum to at most one, strictly less than one if k>0. Define f_i=1/(1+H(d_i)). Saturated rows contribute exactly 1/8; unsaturated rows contribute

    f(p)=max(5p/8,15p/(40p+8))
        =15p/(40p+8) if 1/10<=p<=2/5,
         5p/8        if 2/5<=p<=1.

Every f_i>=1/8, and for all unsaturated p,

    f(p)<=5p/8+1/12,

with strict inequality in the latter bound. For the nonlinear branch, multiply by positive denominators: this reduces to 75p^2-20p+2>0, since 3(5p-2/3)^2+2/3>0. For the linear branch the bound is immediate.

A sharper bound for two unsaturated rows is f(p)+f(q)<=17/24 if p+q<=1. If both p,q<=2/5 their sum is <=1/2 by monotonicity of the nonlinear branch; otherwise one of the two is in the linear branch and the total is <=5/8+1/12=17/24. For a single unsaturated row f<=5/8. Therefore:
- l=0: sum f=m/8.
- l=1: sum f<=5/8+(m-1)/8=(m+4)/8.
- l=2: sum f<=17/24+(m-2)/8<(m+4)/8.
- l=3: sum f<5/8+3/12+(m-3)/8=(m+4)/8.
- l=4 (only m=4): sum f<5/8+4/12=23/24<1.

The l=1 bound is strict when m>1 because then the saturated contributions to S0 are positive. Thus sum f<= (m+4)/8 <=1 for all m<=4, strictly less than one for positive u when m=4 (and for m<4 trivially).

## 4. Fixed point, projection, and limits

On the compact convex simplex x_i>=1/8, sum x_i=1, put u_i=sqrt(x_i)t_i^2. The coupling in Section 3 and the f_i are continuous. The map

    x_i -> f_i/(sum_j f_j)

takes the simplex into itself because f_i>=1/8 and sum f<=1. Brouwer gives a fixed point. With b_i=sqrt(x_i) and R=1/(sum f)-1>=0, we obtain K_i=H(d_i). Sections 1--2 prove (2), and the cost is

    16/(1+R)=16 sum f <= 2m+8.

For zero radii approximate t_i by nonzero radii. All b_i stay bounded below by 1/sqrt(8) and R in a compact interval because sum f>=m/8. A convergent subsequence and closedness of C6 (compact normalized base) give the identity at the boundary, with the same cost inequality.

To obtain arbitrary nonnegative masses lambda_i and arbitrary base vectors a_i, omit zero-mass rows and set t_i=lambda_i^(1/4) times the desired angular radius. Apply the linear map e_i -> lambda_i^(1/4)a_i and the identity on the common H6. Positive moment representations are preserved by linear maps, so (2) gives the promised explicit positive multiplier and reserve budget. Duplicated image nodes may retain separate labels; zero image nodes can be dropped, which only lowers n. Each surviving node has a positive multiplier coefficient. This also covers zero base vectors and linearly dependent a_i. Any additional rank <= 16-(2m+8) positive fourth moment can be adjoined by A59's [weighted rank reserve](rank-reserve-minimax-agent59.md). Pairing the resulting qA with a PD sextic is strictly positive, contradicting NSD q(D)P. No extra moment is needed for the four-row theorem.

## 5. Arbitrarily many orbit components on a planar base

Suppose q of (1) had NSD q(D)P for some PD sextic P. Average P over S6 acting on H6; q is invariant, so this preserves both PD and NSD. All orbit quadratic actions q_i(D)P now lie in the invariant quadratic space

    Sym^2(B*) direct sum R ||y||^2,

of dimension D=dim(B)(dim(B)+1)/2+1<=4. This follows from transitivity and irreducibility of the real standard permutation representation, with no invariant angular linear form. We use the following elementary action-compression fact, including the zero case.

Let a finite list of vectors in a real D-dimensional space have a nontrivial nonnegative combination belonging to a closed convex cone K containing a nonzero vector. If the combination is nonzero, conic Caratheodory compresses to <=D terms. If the combination is zero, zero lies in their convex hull. If it is on the ambient boundary of that hull (including a lower-dimensional hull), there is a supporting hyperplane through zero, and only the points on the hyperplane can have positive coefficients in the zero combination. Ordinary Caratheodory in dimension at most D-1 gives <=D terms. If zero is interior, a sufficiently small nonzero vector of K lies in the hull; conic Caratheodory again gives <=D terms. In every case there is a nontrivial nonnegative combination of at most D original points in K. Discard zero moment components before applying this fact, so the resulting fourth moment cannot vanish.

Apply the fact to K the invariant NSD quadratic cone. The compressed symbol comprises at most four balanced orbit components and has NSD action on the same averaged PD P. This contradicts Section 4. Thus no such P exists for any finite mixture.

For the multiplier assertion in the main theorem, let X be the span of the support of q. Normalize PSD quadratics A on X by trace one. Their image qA is compact convex. If disjoint from the closed cone C6(X), strong separation gives a PD-sextic perturbation of a nonnegative separating sextic P, with q(D)P negative definite on X, contradicting the exclusion (extend P to a PD sextic on the full space by adding ||z_perp||^6). Hence some normalized PSD A gives qA in C6(X). Moreover the same argument applies after a small perturbation of the trace-normalized image toward q times a fixed PD form: if no PD multiplier existed, compact separation can only imply a non-strict separator, so this argument alone does NOT give positive definiteness of A on X. The main theorem therefore asserts **nonzero PSD A** for the arbitrary-many-orbit compression, while the up-to-four explicit reserve theorem has A positive definite on X. We do not assert a PD multiplier for arbitrary-many-orbit compression without an additional argument.

Equivalently, on the primal side, for each S6-invariant PD sextic on B direct sum H6 there is a PD second-order quadratic operator whose derivative is strictly positive on all nonzero directions of the form (a,tY). To see this, take the compact convex hull of actions of the normalized orbits ||a||^2+6t^2=1. It is disjoint from the closed invariant NSD cone by finite Caratheodory and the exclusion just proved. Strong separation yields a PSD operator with uniformly positive pairing over the hull; adding a sufficiently small positive definite operator preserves that strict margin. This is a derivative guarantee on the balanced-angular subset, not the entire sphere.

## Status

New continuum extension of the earlier two-row theorem; no numerical sampling of radii, weights or base directions. Arithmetic identities already exactly checked in the cited two-row work, and the new balancing proof is elementary apart from Brouwer and convex separation. The unrestricted seven-dimensional sextic question and general S6-invariant angular mixtures remain open. No original-solution count increment.
