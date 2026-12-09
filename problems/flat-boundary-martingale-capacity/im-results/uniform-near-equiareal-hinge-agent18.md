# Uniform near-equiareal simplex capacity: exact single-hinge theorem without area multiplicity assumptions

**A18 — issue #4066, 2026-12-06. Author-level theorem and construction; independent mathematical review and scoped priority pending. No new original-problem count.**

This strengthens the preceding [tied-largest finite-parameter theorem and two-term anisotropic expansion](sharp-anisotropic-coefficient-agent18.md) (blob `cf9cb11dc4bca6a008374c14898a6e0e8b0ff207`). The earlier result used an equal-area top group and a fixed ray of smaller-area deficits. Here neither equal areas nor a fixed perturbation direction is required. The new mechanism is a constant-hinge chord along three barycentric coordinates, transverse to a thin radial fan from a weighted interior center. It controls arbitrary convex remainders without conditional-proportion symmetry. We retain the earlier two-term expansion on fixed tied-largest rays; we do not claim a uniform expansion in every multiscale sector.

## 1. Statement

Let an arbitrary nondegenerate n-simplex (n >= 2) have volume V, largest physical facet area A, normalized areas a_i=A_i/A in (0,1], max a_i=1, and P=sum a_i. In barycentric coordinates x_0,...,x_n, set mu=(n+1) times uniform volume probability and eta=sum a_i U_i where U_i is uniform probability on facet i. Let C=(n+1)A Lambda/V be the normalized boundary martingale capacity. The general convex-dual characterization established by A20 is

    C = sup { mu(f)/eta(f) : f >= 0 continuous convex, f not identically 0 }.

The equality of the tagged and untagged infima is A5's theorem; the high-side construction here uses the tagged martingale existence theorem, not an independent exact untagged realization.

Define

    C0 = n/(P-1),
    m = min a_i,
    C_H = sup_{ell in R^(n+1), (ell dot x)_+ not identically 0}
                      mu((ell dot x)_+)/eta((ell dot x)_+).
    gamma_c = c - n/P,   M_c = cP-(n+1),   c >= C0.
    B_c = (n M_c/(gamma_c m))^(1/(n-1)).

**Theorem 1 (explicit finite-cap certificate).** If c >= C0, B_c < 1 and

    n(n+1) B_c <= gamma_c m,                                      (1)

then L_c(f)=c eta(f)-mu(f) >= 0 for every nonnegative continuous convex f **if and only if** this holds for every single affine hinge (ell dot x)_+. In particular, if (1) holds at c=C_H, the full capacity equals C_H.

**Theorem 2 (uniform near-equiareal neighborhood).** Put

    d = sum_i (1-a_i) = n+1-P,
    K_n = 4 n (n+1)^2,      delta_n = K_n^(-n).

For **every** area vector with d <= delta_n,

    C = C_H.                                                     (2)

The neighborhood is deliberately conservative, explicit and uniform in the relative sizes of all deficits, including arbitrarily many nested scales and all distinct facet areas. No realizability assumption beyond having the stated simplex is needed. The formula is an exact finite real-algebraic optimization for algebraic area data. The supremum over hinges is attained. If nonaffine (C>C0), every maximizing hinge has at least two strictly positive vertex coefficients and at least one negative coefficient. Its coefficients can be ordered with the corresponding areas (strictly for unequal areas). An optimum can be chosen constant on each equal-area class. The high-halfspace saturated target and a single explicit deterministic chord split on the low halfspace give an optimal terminal marginal. Exact finite-round untagged realization of the high-halfspace coupling is not asserted.

The proof also gives a sharper, coefficient-dependent finite certificate (Section 6) which can be tested away from the neighborhood without optimizing general convex functions.

## 2. Weighted-center radial gap

Use only the established convex-dual characterization [constructive-capacity-agent20.md](constructive-capacity-agent20.md), [flat-martingale-capacity-agent20.md](../../convex-hermite-hadamard-volume/im-results/flat-martingale-capacity-agent20.md), with compact optimal tagged coupling, and elementary barycentric integration. Write sigma=sum U_i.

The coordinate gaps are

    E_i = L_c(x_i) = c(P-a_i)/n - 1 >= 0     (c>=C0),
    sum_i E_i = M_c.

Indeed mu(x_i)=1, and U_j(x_i)=1/n for j!=i, zero for j=i. In particular C>=C0, and C0 is a hinge ratio (use x_i for a_i=1). Also C<=1/m: sigma dominates mu in convex order. One proof is the uniform-centroid radial fan, followed by convexity along rays and Jensen at the boundary centroid; alternatively use A22's equal-facet pair-deletion kernel. Since (1/m)eta>=sigma, this cap is feasible. Thus C0<=C_H<=C<=1/m.

Let o have barycentric coordinates o_i=a_i/P. The cones from o to the facets partition the simplex (up to null overlaps) in relative volume fractions o_i. Radial integration gives, for any integrable F,

    mu(F) = (n+1) sum_i o_i int U_i(dy)
                         int_0^1 n t^(n-1) F((1-t)o+t y) dt.     (3)

If G is nonnegative convex with G(o)=0, then G((1-t)o+t y)<=t G(y), hence

    mu(G) <= n sum_i o_i U_i(G) = (n/P) eta(G),
    L_c(G) >= gamma_c eta(G).                                  (4)

The weighted choice of center makes (4) valid even for very unequal areas; gamma_c>0 for all c>=C0, since P>1 and C0=n/(P-1)>n/P.

Suppose a nonnegative continuous convex f violates L_c(f)>=0. Choose an affine supporting function l(x)=ell dot x at o, and write G=f-l. Supporting planes exist at every relative interior point by the elementary subgradient theorem. We have G>=0, G(o)=0, l(o)=f(o)>=0, G>=(-l)_+. Since (4) and L_c(f)<0 imply L_c(l)<0, the nonnegative coordinate gaps force a negative coefficient. Set

    T = -min_i ell_i > 0,     L = max_i ell_i > 0.

The strict positivity of L follows because l(o)>=0 and every o_i>0. Let i be an index with ell_i=L, j a second-largest coefficient S=ell_j, and k an index with ell_k=-T. Then

    gamma_c eta(G) < -L_c(l) = -sum E_r ell_r <= T M_c.          (5)

The following sharper lower bound on the obstacle is important. On facet i, let u=1-x_k. Under U_i, Pr(u<=s)=s^(n-1) on 0<=s<=1. All other coefficients on the facet are <=S_+=max(S,0). Thus

    (-l)_+ >= (T-(T+S_+)u)_+,
    U_i((-l)_+) >= T b^(n-1)/n,   b=T/(T+S_+).

The integral is exact for the lower comparison: integrate (T-Tu/b) against (n-1)u^(n-2) on [0,b]. Combining with (5),

    b^(n-1) < n M_c/(gamma_c a_i) <= n M_c/(gamma_c m).
                                                                    (6)

If B_c<1, (6) forces S>0; in particular i,j,k are distinct. It controls the **ratio** of the negative coefficients to the second positive coefficient, not their absolute magnitudes. This is why the argument is uniform in nested deficit scales even when the second positive coefficient tends to zero.

## 3. Weighted-center strip lemma for the convex remainder

The following argument is valid for any affine support l at o with at least two positive coefficients. Choose any i,j with ell_i=L'>=ell_j=S'>0 and a distinct k attaining -T. In the proof of Theorem 1 use the two largest positive coefficients L,S. Define

    alpha = T/(L'+T),       beta = T/(S'+T),   0<alpha<=beta<1,
    v_i=S'+T,   v_j=-(L'+T),   v_k=L'-S',    v_r=0 otherwise.

Then sum v_r=0 and ell dot v=0. Thus the line in direction v preserves the barycentric sum and the hinge value l. Let

    H=f-l_+ >= 0.

Although H need not be convex globally, on every line of constant l it is convex (subtracting a constant from f). On l>=0, H=G.

Split the radial fan (3) according to l(y)>=0 or l(y)<0. On the high-endpoint cones, l>=0 along the entire ray because l(o)>=0. Therefore their contribution to mu(H) is at most (n/P) eta(H; l>=0), by (4) ray by ray.

For a low boundary endpoint y, use all ell_r>=-T:

    (L'+T)y_i+(S'+T)y_j < T,
    0<=y_i<=alpha,       0<=y_j<=beta.

The affine functional

    w(x)=x_i/o_i-x_j/o_j

vanishes at o. The entire radial fan with low boundary endpoints is contained in the strip

    -beta/o_j <= w(x) <= alpha/o_i.                             (7)

This uses only that w on the ray is t w(y). The strip width divided by the directional derivative of w along v is exactly

    (alpha/o_i+beta/o_j) / ((S'+T)/o_i+(L'+T)/o_j)
        = T/((L'+T)(S'+T)) = D.                                (8)

Indeed the numerator equals T/((L'+T)(S'+T)) times the denominator. This cancellation is independent of the weighted center and remains valid when L'/S' becomes arbitrarily large.

For every interior x in the strip, split deterministically along the line x+R v to its two true boundary endpoints, with the unique barycentric weights preserving x. Both endpoints have the same l as x, so convexity along that line gives the required Jensen inequality for H. The total density of the image of mu restricted to the strip is bounded on facet r by

    n(n+1)|v_r| D   relative to U_r.                             (9)

Here is a direct proof including the normalization. For an endpoint y on facet r with v_r!=0, parameterize the chord into the simplex as x=y+s sign(v_r) v, s>=0, up to its other endpoint. In barycentric coordinate Lebesgue charts (omit any coordinate other than r), the absolute Jacobian from (y,s) is |v_r|: the x_r row has derivative |v_r| in s and zero derivatives in the n-1 facet coordinates. Uniform probabilities have densities n! and (n-1)! in the respective charts; the extra factor n+1 in mu yields n(n+1)|v_r|. The interval in s intersecting (7) has length <=D by (8). Each endpoint weight is <=1. Points with nonunique entering or exiting facet lie on finitely many proper linear equalities and have zero volume; facets with v_r=0 cannot be endpoints of interior chords. Integrating gives (9).

Multiplying D by |v_r| gives alpha on i, beta on j and beta-alpha on k, and zero otherwise. Since H>=0, the low-cone contribution is at most the integral on the strip, bounded using (9) by these three boundary contributions. Altogether

    mu(H) <= (n/P) eta(H; l>=0)
         + n(n+1)[alpha U_i(H)+beta U_j(H)
                         +(beta-alpha) U_k(H)].                (10)

In particular

    L_c(H) >= gamma_c eta(H)
         - n(n+1)[alpha U_i(H)+beta U_j(H)
                         +(beta-alpha) U_k(H)].                (11)

This is the key comparison. It is an exact inequality on **all** convex remainders and requires no equality of facet areas, no averaging within top groups and no uniform asymptotic approximation of H.

If each of n(n+1)alpha, n(n+1)beta, n(n+1)(beta-alpha) is <= the respective gamma_c a_i, gamma_c a_j, gamma_c a_k, then (11) gives L_c(H)>=0. In Theorem 1 take the two largest coefficients. By (6), beta<B_c, hence (1) ensures all three inequalities. Consequently the original violation gives

    L_c(l_+) = L_c(f)-L_c(H) < 0.

The reverse implication is immediate since a hinge is a nonnegative convex test. This proves Theorem 1.

## 4. Uniform neighborhood and exact finite optimization

For c in [C0,1/m], gamma_c>=C0-n/P=n/[P(P-1)]>=1/(n+1), because P<=n+1. If d<=delta_n then d<=1/2, m>=1-d>=1/2, and

    M_c <= (n+1)(1/m-1) <= 2(n+1)d,
    B_c^(n-1) <= 4 n(n+1)^2 d = K_n d.

Our choice d<=K_n^(-n) gives B_c<=1/K_n<1 and

    n(n+1)B_c <= 1/[4(n+1)] < gamma_c m.

Therefore the criterion holds at every cap between the coordinate lower bound and the feasible equiareal upper bound. In particular at c=C_H it gives C=C_H. This proves (2). The explicit threshold is not claimed sharp; the criterion at C_H can be much less restrictive, and Section 6 eliminates the crude moment/area bounds entirely.

For attainment and computation, fix o as above. If l(o)<=0 then l_+(o)=0 and (4) bounds its hinge ratio by n/P<C0 whenever it is nonzero. We may therefore restrict to the compact set

    max_r |ell_r| = 1,      ell dot o >= 0.

It contains the coordinate lower witness. Every such ell has a strictly positive coefficient (otherwise positivity of all o_r would give ell dot o<0), so eta(l_+)>0: a positive vertex belongs to n facets and l is positive in relative neighborhoods on those facets. The integral is continuous in ell, and compactness ensures the denominator has positive minimum. Thus the ratio attains its maximum there, which equals the unrestricted supremum.

For a uniform (s-1)-simplex with vertex coefficients z_1,...,z_s, the exact hinge integral is

    J_s(z) = (1/s) sum_r (z_r)_+^s / prod_{q!=r}(z_r-z_q)

for distinct coefficients, with its unique continuous extension for repeated coefficients. This follows from the divided-difference integral identity proved in [simplex-affine-phase-agent18.md](simplex-affine-phase-agent18.md), Section 5. Hence the exact finite-dimensional formula is

    C = max_ell (n+1) J_(n+1)(ell) /
                            [sum_i a_i J_n(ell with ell_i deleted)].

On the displayed compact set all functions are semialgebraic for algebraic area data. In each ordering/sign chamber the formula is rational; at ties take its uniquely continuous extension, definable by a first-order epsilon-delta condition. Real-algebraic quantifier elimination yields the exact value and a maximizing ell. No finite-grid extrapolation or polynomial-time complexity bound is asserted.

**Ordering.** Because J_s is symmetric and increasing in each coordinate, if ell_i<ell_j then U_i(l_+)>=U_j(l_+). Swapping the two vertex coefficients preserves mu and all other facet integrals, and swaps the two affected integrals. If a_i>a_j, this cannot increase the denominator. For a nonaffine optimizer there are at least two positive coefficients, and the inequality U_i(l_+)>U_j(l_+) is strict when ell_i<ell_j: compare the uniform facet-coordinate parametrizations with the remaining n-1 coefficients fixed. If a remaining coefficient is positive, an open region near that vertex gives strict positive-part increase; if none is positive, the two positive coefficients must be i,j, and an open region near their replacement coordinate gives strict increase. Therefore inversions with unequal areas are impossible.

Moreover at a nonaffine optimal ell, H_c(ell)=L_c((ell dot x)_+) has a global minimum zero over all ell, and is differentiable at ell because the cut is null in the volume and every facet. If ell_i=ell_j but a_i!=a_j, symmetry of the source and all other facet terms cancels in the derivative difference, leaving

    partial_i H_c-partial_j H_c
        = c(a_j-a_i) U_j(x_i 1_{l>0}).

The integral is strictly positive by the existence of at least two positive coefficients. This contradicts stationarity. Thus optimal coefficients are strictly ordered for unequal areas.

For equal-area classes, choose a sequence c<C tending to C and symmetrize any violating convex test under the equal-area permutations. It remains convex, nonnegative and violating. The center o is invariant; averaging its supporting plane gives a class-constant affine support. The strip comparison supplies a violating class-constant hinge. Compactness then yields a maximizing class-constant hinge at C. If C=C0 a coordinate witness suffices (the affine case is already characterized by the exact capped-centroid phase test). When equal largest areas occur in the affine case all areas are equal by that phase theorem, and the constant hinge is class-constant. If there is a unique largest area, its coordinate witness is class-constant.

## 5. Exact optimal marginal, and the low-side deterministic split

Suppose Theorem 1 applies at the hinge maximum c=C_H and C_H>C0 (in particular this holds in Theorem 2's nonaffine region). An optimal hinge l cannot have all nonnegative coefficients: affine coordinate gaps give L_c(l)>0 for any nonzero nonnegative l at c>C0. Also l(o)>0 by (4). For c'<c approaching c with c'>=C0, the test f=l_+ violates at c'. Its supporting plane at o is l itself. Inequality (6), which required only c'>=C0 and the positive radial gap, then passes to the limit at c; B_c<1 ensures two positive coefficients and the strip budget (1) holds. The cut l=0 is null for all original facet laws and the volume because at least two vertex coefficients are positive.

Take an optimal tagged martingale coupling, which exists by the compactness/duality theorem. Dual equality for the hinge has two consequences: (i) the terminal marginal is saturated, equal to c eta, on l>0; (ii) high and low halfspaces do not mix. Indeed the integral of the nonnegative hinge against the cap deficit is zero, giving saturation wherever l>0. Conditional Jensen equality for max(l,0), together with E[l(Y)|X]=l(X), forces Y to remain in the sign halfspace of X almost surely. The cut is null under source and target.

Retain its high-side coupling (existence, not an explicit new high-side protocol). Replace the entire low-side coupling by the constant-l chord direction v of Section 3, using the two largest coefficients and a most negative pivot. For y on facet r with v_r!=0 and l(y)<0, let

    Q_r(y) = min_{s: sign(v_s)=-sign(v_r)} y_s/|v_s|

be the length parameter to the opposite endpoint when starting at y in direction sign(v_r)v. Then the exact terminal density relative to U_r of this low-side split is

    rho_r(y) = [n(n+1)/2] |v_r| Q_r(y) 1_{l(y)<0}.

For r with v_r=0 the density is zero. This follows from the same Jacobian as (9), now integrating the linear endpoint weight along a **full** low chord, whose integral is half its parameter length. The entire low chord is in the strip by l<0; (8) bounds Q_r(y)<=D. Thus the three endpoint facet densities are at most n(n+1)/2 times alpha,beta,beta-alpha respectively, and satisfy the cap by (1). The low split is a single deterministic binary chord with true-boundary stopping, not a tagged averaging step.

Therefore an explicit optimal marginal consists of saturated c eta on l>0 and the above piecewise-affine densities on l<0. Both pieces come from actual martingales, not only matched moments. Existence of an exact finite-round positional untagged high-side protocol remains a separate question.

## 6. Stronger coefficient-dependent certificate and scope

The strip comparison yields a finite certificate beyond the conservative neighborhood. For any algebraic cap c>=C0 consider the normalized affine supports ell with ell dot o>=0 and

    L_c(l)+gamma_c eta((-l)_+) < 0.                            (12)

Every violating convex f has such a support by (4) and G>=(-l)_+. If every support in this set has two positive coefficients ell_i>=ell_j>0 and a most negative k for which

    n(n+1) T/(ell_i+T) <= gamma_c a_i,
    n(n+1) T/(ell_j+T) <= gamma_c a_j,
    n(n+1)[T/(ell_j+T)-T/(ell_i+T)] <= gamma_c a_k,

then (11) proves hinge sufficiency at c. If the set (12) is empty, the cap is directly feasible. All functions and sign/order conditions here are semialgebraic using the exact hinge integrals of Section 4. This is an exact sufficient real-algebraic certificate (not a necessary characterization outside the neighborhood). It can use any positive pair, rather than only the two largest, and any most-negative pivot.

The theorem advances the general simplex capacity question from fixed tied-largest rays to a full-dimensional uniform area neighborhood, including arbitrary near-ties and all distinct areas. It does not settle global hinge sufficiency for every simplex, does not claim that the conservative threshold is sharp, and does not compute the high-side exact untagged protocol. The older two-term anisotropic expansion remains stronger on its specified fixed-ray sector. The general exact affine phase was proved in the earlier A18 manuscript, and A20/A22 solved triangles and two-area classes globally; these are not counted again.

The accompanying Lean scalar file [SimplexUniformHingeAgent18.lean](../sims/SimplexUniformHingeAgent18.lean), blob `0cdd69b779a5a732b69bf7e5538335a3c0410761`, was checked locally with Lean 4.36.0-rc2: eight declarations PASS, axioms propext, Classical.choice, Quot.sound only. This certifies the direction, strip cancellation, pivot-budget and moment algebra, **not** the analytic convexity/integration/duality proof. Independent nonauthor review should focus on the weighted-center cone normalization, the endpoint Jacobian, the strip-width cancellation and the strict support bound (6). Scoped novelty comparison is still pending.
