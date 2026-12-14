# Bounded transverse algebraic relations: sharp quasi-Banach Gaussian line-capacity profiles

Agent 30, 2026-12-14. Author-level analytic result; independent review and external novelty verification pending.

## 1. Statement

Normalize the common Gaussian width to one, and use orthonormal coordinates (t,z) in R x R^q, q=d-1>=1. Let S be a sum of n Gaussians centered at (a_i,b_i), |a_i|<=R. Assume the distinct longitudinal nodes A={a_i} are a union of at most M fixed individually kappa^(-1)-separated lists, kappa>=1, or allow arbitrary distinct real longitudinal nodes. Put L=max(1,min(sqrt(n),kappa)) in the separated-list case, L=max(1,sqrt(n)) in the real case.

Fix bounded integers B,D and a constant C_0. For every transverse coordinate j=1,...,q suppose there is a monic polynomial relation of degree 1<=B_j<=B in its transverse coordinate, with polynomial longitudinal coefficients:

    b_(i,j)^B_j + sum_(k=0)^(B_j-1) c_(j,k)(a_i) b_(i,j)^k = 0
    for every center i,
    c_(j,k)(t)=sum_(r=0)^D c_(j,k,r) t^r,
    sum_(r=0)^D |c_(j,k,r)| (R+L)^r <= C_0.                    (1)

These coefficients may vary with the entire input, n,kappa,R. Distinct algebraic roots may collide arbitrarily, and branches need not be labeled or even chosen continuously. The scalar root bound implies all transverse centers lie in a fixed bounded cylinder, but the longitudinal extent R is arbitrary. No lower bound on transverse spacing or branch separation is required.

For every 0<p<=1 and any prescribed finite derivative and decay orders, S has an **exact** decomposition into at most C n anisotropic profiles with one short radius h in [c/L,1] and q unit transverse radii, all with uniform normalized seminorms and p-amplitude mass <=C||S||_p^p. After exact isotropic lifting the count is <=C n L^(d-1). In particular for beta=s/d=1/tau-1/p, gamma=d(1/p-1),

    ||S||_{dot B^s_{tau,tau}} <= C (n L^(d-1)/delta)^beta ||S||_{H^p},
    0<p<1, delta=dist(gamma,N_0)>0.

Fine bands alone have bound C(n L^(d-1))^beta||S||_p when gamma<(d-1)s, including p=1. Constants depend only on fixed d,p,s,M,B,D,C_0 and prescribed orders, not R,n,kappa, coefficients of the Gaussian sum or the algebraic branches. Sharp joint class-wide n,kappa powers follow from the known single-line lower example. This is a new bounded-algebraic-cylinder subdictionary, not the unrestricted density theorem.

**Examples.** For finitely many graphs b=P_l(a), l<=B, with polynomial vector coefficients satisfying sum_r |P_(l,r)|(R+L)^r<=C, use in each transverse coordinate the monic product prod_l(y-P_(l,j)(t)); expansion gives (1) with fixed B,D,C_0 (D may increase by the fixed factor B). In particular:
* Any fixed number of near-parallel affine lines b=b_l+lambda_l a with |b_l|+|lambda_l|(R+L)<=C. This includes three or more genuinely collapsing directions with no lower bound on internal angles. R can be arbitrarily large, provided the indicated scaled slope condition holds. When lambda_l=0, R is completely unrestricted.
* Fixed polynomial graph arcs with coefficients bounded after rescaling their longitudinal interval plus cutoff margin R+L. Nonlinear algebraic branches are allowed as well if their coordinates satisfy (1), even at branch crossings.
* More generally any finite center support satisfying bounded monic transverse algebraic relations of the stated form. The longitudinal projection need not be injective. For a fixed a, the possible transverse tuples have bounded cardinality prod_j B_j; repeated full centers can be merged.

For the graph examples, original separation on each graph implies longitudinal separation up to a fixed factor if the graph slopes on [-R,R] are uniformly bounded, as they are under the coefficient condition. The assumption in the theorem is directly on the longitudinal lists; we do not claim arbitrary projections of lattice sets are separated.

## 2. Bounded functional calculus of the longitudinal center operator

Let X be the span of unit-width Gaussian translates g(t-a), a in A, g(t)=exp(-t^2/2), with Lp quasi-norm. The operator Q=partial_t+t preserves X and acts diagonally on these translates:

    Q g(t-a)=a g(t-a).

We claim its p-operator bound

    ||Q f||_p^p <= C (R+L)^p ||f||_p^p,  f in X.              (2)

The A80 exact line profiles apply to the union A, using the sum of the inverse-square potentials of the fixed M individually separated lists. At y>=1 this is bounded by the count estimate n/y^2 and the fixed-list spacing estimate C_M(kappa/y+1/y^2), so the cutoff is <=C L; the capacity count is O(n). The same construction may use all nodes A even if some coefficients vanish: the Fock residual vanishes at the superset and still gives the exact STFT interpolation for every f in its span. Choose the exact profiles with first derivative control and radii >=c/L. By p-subadditivity,

    ||f'||_p^p <= C L^p ||f||_p^p.

To bound t f, recall the A80 inverse-square potential definition of its slowly varying cutoff: when dist(t,A)>=C L for sufficiently large fixed C, the local unregularized potential sum_(a in A)|t-a|^-2 is below the fixed small threshold. Indeed it is at most |A|/dist^2, and in the separated-list case also at most C_M(dist^-2+kappa/dist), by ordering each list on the line and integrating the one-sided inverse-square tail. Use the first bound if L=sqrt(n), the second if L=kappa. Thus in this region r(t)<=4 in A80 notation, and its exterior estimate (13) gives

    |f(t)| <= C exp(-c dist(t,A)^2) U_1(f)(t),
    U_1(f)(t)^p=int (1+|t-v|)^(-D_0)|f(v)|^p dv,

for any fixed D_0>1. On |t|<=R+C L multiplication by t costs <=C(R+L). Outside, dist(t,A)>=|t|-R>=C L and |t| exp(-c dist^2)<=C(R+L). Integrate U_1^p and use its Lp bound by Tonelli. This yields ||t f||_p^p<=C(R+L)^p||f||_p^p and proves (2). The bound is on the norm of the operator on the Gaussian span, not on the raw coefficients, and is therefore uniform through longitudinal near-collisions.

Iterating (2) (Q preserves X) and using p-subadditivity shows every polynomial operator c_(j,k)(Q) from (1) has uniform p-operator bound:

    ||c_(j,k)(Q) f||_p^p <= C ||f||_p^p.                      (3)

Here the degrees are bounded by D and the coefficients after scaling by R+L are bounded. The proof uses no general spectral multiplier theorem for quasi-Banach spaces.

## 3. A finite companion recurrence in each transverse variable

Factor out the transverse Gaussian g_q(z)=exp(-|z|^2/2). Precisely, after incorporating exp(-|b_i|^2/2) into the coefficients, write

    S(t,z)=g_q(z) F(t,z),
    F(t,z)=sum_i d_i g(t-a_i) exp(b_i dot z).

Thus for fixed z, F(.,z) belongs to X and is entire in the transverse variables. Because Q has center eigenvalues a_i, relation (1) implies the exact operator differential equation, separately for j=1,...,q,

    partial_(z_j)^B_j F
       + sum_(k<B_j) c_(j,k)(Q) partial_(z_j)^k F = 0.        (4)

There is no need to identify or separate the roots b_i. The coefficient operators commute with every transverse derivative, and with one another (all are polynomials in Q). This is an equation in the finite-dimensional quasi-normed space X, with uniformly bounded operator coefficients by (3), independently of its dimension.

We first prove a general one-variable jet stability lemma. Suppose G(z) in X is an entire solution of an order b<=B equation G^(b)+sum_(k<b) C_k G^(k)=0 with uniformly bounded coefficient operators on X in p-norm. Set J_0=sum_(k<b)||G^(k)(0)||_p^p. The companion operator on X^b, with p-sum norm, is bounded by a fixed constant: each shifted component is just a previous jet, and the last row is a fixed sum of bounded operators. Iterating gives

    ||G^(m)(0)||_p^p <= C^{m+1} J_0,     m>=0.                (5)

It also gives the convergent Taylor series estimates by p-subadditivity and factorial summability; the solution here is an actual finite exponential sum, so its Taylor identity holds pointwise and in X. For the polynomial part P(z)=sum_(k<b) G^(k)(0) z^k/k!, finite-dimensional scalar polynomial norm equivalence gives, pointwise in t and then integrated,

    int_{-r}^r ||P(z)||_p^p dz
         >= c r sum_(k<b) r^(kp)||G^(k)(0)||_p^p
         >= c r^((b-1)p+1) J_0,    0<r<=1.

For example this norm equivalence follows from continuity and a positive minimum on the compact unit coefficient sphere for polynomials of degree <b; the polynomial cannot vanish on an interval unless all coefficients vanish. By (5), the integrated p-power Taylor remainder is at most C r^(bp+1) J_0. Since |P|^p<=|G|^p+|G-P|^p pointwise, choose a fixed sufficiently small r>0 so the remainder is absorbed. We obtain the uniform one-variable bound

    sum_(k<b)||G^(k)(0)||_p^p <= C int_{-r}^r ||G(z)||_p^p dz. (6)

This uses no Minkowski integral inequality below p=1 and no ill-conditioned diagonalization. Constants depend on fixed b,p,operator bound. Choose a common r for all the finitely many transverse equations.

Apply (6) to F as a function of its first transverse variable with all other variables fixed, integrate in those variables on their cubes, and repeat for each of the already extracted derivatives in the next variable. Those derivatives satisfy its equation (4), since its coefficients commute with the other transverse derivatives and evaluations. By induction over q coordinates and Tonelli we obtain stable base mixed jets

    J=sum_{alpha: 0<=alpha_j<B_j} ||u_alpha||_p^p
        <= C int_{[-r,r]^q} ||F(.,z)||_p^p dz
        <= C'||S||_{Lp(R^d)}^p,                              (7)
    u_alpha(t)=partial_z^alpha F(t,0).

The last step uses g_q bounded below on this fixed cube. For arbitrary multi-index m>=0, its Taylor coefficient u_m belongs to X, and repeated use of the companion recurrence in each variable gives

    ||u_m||_p^p <= C^{|m|+1} J.                               (8)

To justify this rigorously, apply (5) in one coordinate to the function obtained after differentiating in the other coordinates, with those other derivatives evaluated at zero. It gives the sum of the lower jets in this coordinate. Iterate through all coordinates, ending in the base box of (7). The fixed number q of factors is absorbed in C. No product of unbounded matrix eigenvector condition numbers occurs.

Equations (7)-(8) are the central stability result: all transverse Taylor data of the entire sum are controlled in longitudinal Lp by its true d-dimensional Lp norm, even at algebraic branch collisions.

## 4. A single shared adaptive longitudinal partition

For each u_m individually the A80 line-capacity theorem applies on the *same* node superset A. We emphasize a useful feature of its actual construction, Section 5: the adaptive near radii h_i, centers t_i, cutoff partition chi_i and the unit-scale tail partition depend only on the node geometry, not the coefficients. Take them once, using A with all nodes. Denote the combined finite family of multipliers by w_i(t); it is an exact partition of unity. The near pieces are compactly supported, the tail pieces are the normalized Gaussian quotients times the exterior cutoff. There are N<=C n of them, with h_i in [c/L,1]. For any f in X, define

    a_i(f)^p=int (1+|v-t_i|/h_i)^(-D_0) |f(v)|^p dv.

A80 equations (12)-(14) and its exterior tail proof show that h_i^(1/p) w_i(t_i+h_i u) f(t_i+h_i u) has every prescribed fixed normalized longitudinal Schwartz seminorm <=C a_i(f), and

    sum_i a_i(f)^p <= C ||f||_p^p.                            (9)

For tail profiles h_i=1, t_i is its separated node anchor. All constants are uniform with A and f. If some amplitude vanishes the corresponding function is zero. This statement remains true with the superset A because the same residual and potentials still give the estimates for the smaller actual support. The point is to avoid a separate geometric cover for each of the infinitely many Taylor coefficients.

Set a_(i,m)=a_i(u_m). By (8)-(9),

    sum_i a_(i,m)^p <= C^{|m|+1} J.                           (10)

The exact analytic expansion is

    S(t,z)=sum_(m>=0) u_m(t) g_q(z) z^m/m!,
    m!=prod_j m_j!.

For every prescribed finite transverse derivative and decay order, the normalized transverse Schwartz seminorm c_m of g_q(z) z^m/m! decreases superexponentially in each large index m_j, up to fixed exponential factors. Here is an explicit bound sufficient for (10). A fixed derivative of z_j^r/r! is z_j^(r-k)/(r-k)! (or zero), and fixed Gaussian derivatives and polynomial weights can be absorbed into half of the Gaussian envelope. The maximum of x^a exp(-x^2/4) is (2a/e)^(a/2) for a>0. Dividing by a! >=(a/e)^a gives (2e/a)^(a/2). Finite fixed shifts of a=r and fixed constants preserve superexponential decay as r->infinity. Product bounds over q coordinates, and the finite derivative product rule, therefore give

    sum_(m>=0) c_m^p C^{|m|+1} < infinity                     (11)

for any fixed C. Choose c_m to dominate all the prescribed transverse seminorms (joint decay in all variables is bounded by products of coordinate weights).

Now use the exact finite profile decomposition

    S_i(t,z)=w_i(t) S(t,z),    S=sum_(i=1)^N S_i.

After normalizing its longitudinal coordinate by h_i and translating t_i, the joint longitudinal/transverse seminorm of h_i^(1/p) S_i is bounded by a constant times

    A_i=sum_(m>=0) c_m a_(i,m).

Indeed multiply the respective longitudinal and transverse envelope bounds for each Taylor coefficient; the power series converges absolutely in all the prescribed weighted derivative norms by (10)-(11) and p<=1. More explicitly p-summability of nonnegative terms implies their ordinary sum is finite for p<=1. The actual S_i is a smooth Schwartz function (the Gaussian sum multiplied by A80's smooth partition functions with fixed-order derivative envelopes); the Taylor argument proves its coefficient-condition-free normalized bounds. With a fixed factor absorbed into A_i, each S_i is exactly a normalized anisotropic profile of one radius h_i and q unit radii, centered at (t_i,0). By p-subadditivity and (10)-(11),

    sum_i A_i^p <= C sum_m c_m^p sum_i a_(i,m)^p
                <= C J <= C'||S||_p^p.                       (12)

There are only N<=C n profiles, regardless of the longitudinal extent R or the number of Taylor terms needed. This is why a shared adaptive partition, rather than a uniform fine grid on the cylinder, is essential.

## 5. Isotropic lifting and Hardy consequence

The exact anisotropic profiles have h_i>=c/L and arbitrary prescribed finite joint Schwartz orders, so apply the variable transverse partition lifting of A30 ultra-small-angle Section 7. It works for joint polynomial decay envelopes by reserving sufficiently many initial decay and derivative powers, and assigns O(h_i^(-(d-1))) isotropic profiles to each anisotropic profile with a fixed factor in p-amplitude mass. Thus (12) proves exact count O(n L^(d-1)), all radii <=1. Apply A14's exact-profile Hardy criterion to the whole sum for 0<p<1, noninteger gamma, to obtain the asserted full bound. Its proof only requires finitely many of the fixed seminorms (as explained in A30 collapsing-pair-outliers Section 2). No separate Hardy cancellation of a Taylor coefficient or individual piece is required. Fine bands when gamma<(d-1)s follow from A30's pointwise anisotropic envelope convolution: t<=h gives C A_i h^(beta-s)(t/h)^(J-s), J>s; h<=t<=1 gives C A_i h^(beta-s)(t/h)^((1/p-1)-(d-1)beta). Both tails are geometrically summable in tau-power in the specified regime. Weighted Holder with weights h_i^(-(d-1)) and (12) gives the desired budget. No quasi-Banach convolution inequality is used.

There is an immediate proper-flat log-separated mixed-width extension: if distinct widths satisfy the fixed log-gap and all original centers lie in a common proper affine flat, A80's transverse Mellin stability gives sum_w||S_w||_p^p<=C||S||_p^p. The above algebraic-cylinder hypotheses may vary by width subject to the same fixed constants after normalizing its width; apply separately to S_w, restore physical scales, and sum counts. A14 gives the nonresonant full Hardy bound with total budget sum_w n_w L_w^(d-1). This does not claim general mixed-width stability.

## 6. Pinned dependencies and remaining issue

* [A80 flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, Sections 3-5: local inverse-square potential, exact line profiles, (12)-(14), exterior estimate (13), shared geometric partition; proper-flat width stability.
* [A30 ultra-small angle](ultrasmall-angle-two-lines-agent30.md), blob 88b377e220d443b40cdfe5b10e2c57c05d30aa99, joint anisotropic lifting Section 7.
* [A30 separated parallel clusters](separated-parallel-lines-agent30.md), blob 33a8aad639182beb53f2bd046e6a086a4a2ec892, fine-band envelope summation.
* [A14 exact-profile criterion](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1.

The new bridge is the bounded center-operator functional calculus, transverse monic differential recurrence and stable base mixed jets, followed by one exact shared A80 adaptive partition. It treats arbitrarily close branches and any fixed number of simultaneously collapsing graph-line directions inside the scaled transverse cylinder; it also handles bounded polynomial and monic algebraic branches. The restrictive hypothesis is the bounded scaled longitudinal coefficients (1), not branch separation. Unbounded transverse excursions or arbitrary large offsets/slopes without this condition, unrestricted line-family collapse with unbounded longitudinal extent relative to slopes, and unrestricted lattice geometry are not resolved here. Independent mathematical review and external priority verification pending; no original open-question count changes.
