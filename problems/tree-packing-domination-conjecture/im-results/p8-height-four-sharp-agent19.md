# Sharp weighted radius-eight/nine bound for all height-four cores

**Subsequent result:** [sharp universal p=8 theorem](p8-sharp-universal-agent19.md) resolves the arbitrary-depth separation-nine overlap obstacle by finite separator and local private-coefficient slack. The height-four separation-ten theorem remains stronger in its class; universal separation ten is open. The discussion of arbitrary-depth open status below describes the earlier revision.

Agent 19, 2026-11-30. Candidate companion theorem: arbitrary branching and arbitrary nonnegative hub weights, no regularity or identical-branch assumption. Independent review and scoped external priority pending. The arbitrary-depth sharp constant remains open.

## Theorem

Suppose all marked hubs are leaves at depth four in a rooted tree core, and every hub has a private leg of length at least three. Write H for the number of hubs, S for total nonnegative hub weight, W for the maximum weight hit within distance three by centers separated by at least nine (or at least ten). Then

    S <= W[(3H/8)^(1/3) + 4 H^(1/6)].

The leading coefficient is exact for each separation convention: the height-four construction of [the preceding three-level theorem](p8-weighted-dual-agent19.md) has H=72k^3 and W=24k^2 for unit hub weights, so S^3/(H W^3)=3/8. This closes the arbitrary weighted equal-depth height-four class, rather than only regular cores. The proof below also provides a local inequality that could be used to address the remaining arbitrary-depth case.

## 1. Exact packing formula and local census inequality

Use the height-four packing formula from Section 4 of [the preceding theorem](p8-weighted-dual-agent19.md). The root's children are top vertices a; g are their children; v are children of g; h are the hubs, children of v. Write

    U_v = sum_{h child of v} w_h,      m_v = max_{h child of v} w_h,
    t_g = sum_{v child of g} U_v,      m_g = sum_{v child of g} m_v,
    s_a = sum_{g child of a} t_g,      B_a = sum_{g child of a} m_g,
    M = sum_a B_a,                    r_a = max(0, max_{g,v in a}(U_v-m_g)).

For either separation, the exact maximum is

    W = max { max_a s_a, max_g(t_g+M-B_parent(g)), M+sum_a r_a }.

For completeness: relevant centers at depths 1, 2/3, and 4/5/6/7 give the three alternatives, respectively. A depth-one center excludes all other relevant centers and hits the entire a-branch. A depth-two/three center hits all hubs in one g and excludes all other centers in the same a-branch and those outside at depth <=5; one hub per bottom parent outside a is achievable. At depths >=4, depth 4/5 centers hit a sibling group U_v, at most one such center per a-branch; it excludes bottom centers in its own g, but depth-five and depth-seven centers in the other g groups attain the remaining m_g weights. All choices of this last mode in separate a-branches coexist. This proves the formula (including separation ten). For deeper legs, only their first three vertices can hit any hub. Vertices of a core not on root-to-hub paths may be pruned for the upper estimate on S/W, since this can only reduce W.

W=0 forces S=0, so normalize W=1. Put c=1-M. Then s_a<=1, t_g<=c+B_a, and sum r_a<=c. If H_g counts the hubs in a g-group, Cauchy applied to U_v<=k_v m_v and U_v<=m_g+r_a (k_v is the number of hub children) gives

    t_g^2 <= H_g m_g(m_g+r_a).                                    (1)

Zero weights cause no division problem: if m_g=0 then t_g=0 and the group can be ignored in all inequalities.

## 2. A sharp capped local budget inequality

Lemma. Fix 1/3<=c<=1/2. There are nonnegative alpha, beta depending only on c, with

    alpha(1-c)+beta c <= sqrt(3/8),                                (2)

such that for every finite list 0<=t_i<=c, sum t_i=s<=1, m_i>=0 with B=sum m_i, and r>=0,

    s^(3/2) / sqrt(sum_i t_i^2/[m_i(m_i+r)]) <= alpha B+beta r.     (3)

Terms with t_i=0 are omitted, and the left side is zero if any positive t_i has m_i=0. If s=0 the assertion is trivial.

### Reduction to three profiles

For given B>0,r>=0, minimize the denominator squared

    F(t)=min_{m_i>=0, sum m_i=B} sum_i t_i^2/[m_i(m_i+r)].

For positive t_i the objective is strictly convex in positive m_i (differentiate the reciprocal of m(m+r) twice) and blows up when any m_i tends to zero. Thus a unique interior optimum exists. For some lambda>0 its equations are

    t_i^2(2m_i+r)/[m_i^2(m_i+r)^2] = lambda.                        (4)

The function m(m+r)/sqrt(2m+r) is strictly increasing for m>0 (its logarithmic derivative is 1/m+1/(m+r)-1/(2m+r)>0). Consequently larger t_i implies larger optimal m_i. The envelope derivative of F in t_i is

    2t_i/[m_i(m_i+r)] = 2 sqrt(lambda)/sqrt(2m_i+r).

It is smaller for larger t_i. Hence transferring mass from the smaller of two unsaturated positive entries to the larger until one is zero or c cannot increase F. Repeat until the list is a number of copies of c and at most one residual. The boundary continuity needed here follows from compactness and from assigning O(sqrt(t_i)) mass to vanishing entries, making their costs tend to zero; the remaining allocations can be rescaled to keep sum B. This establishes the reduction without assuming any number of groups.

It remains to maximize s^3/F(t) over the possible residual t. If s<=c, the single-entry optimum is attained at s=c. For k saturated entries c and a residual q in (0,c), symmetry and uniqueness give common m_i=x for the k entries and m=y for the residual, kx+y=B. Equations (4) imply y<=x, and y increases with q because the ratio of the two increasing functions m(m+r)/sqrt(2m+r) equals q/c. The sign of s F'(q)-3F(q) is the sign of

    (2-q/(kc)) sqrt((2x+r)/(2y+r)) - 3.

Indeed F'(q)=2 sqrt(lambda)/sqrt(2y+r), while F=sqrt(lambda)[kc/sqrt(2x+r)+q/sqrt(2y+r)]. The displayed expression is decreasing in q, so s^3/F first decreases and then increases (either interval can be empty). Its maximum is at an endpoint. Since 1/3<=c<=1/2, the only profiles necessary are (c), (c,c), and (c,c,1-2c); endpoints and zero residuals are included by continuity.

For k equal saturated entries, the optimal allocations are m_i=B/k. Direct substitution yields

    s^(3/2)/sqrt(F)=sqrt(c B(B+kr)).

Thus the single-entry profile is dominated by the two-entry profile.

### Common tangent for the residual profile

Write u=1-2c in [0,1/3], z=1-c=(1+u)/2. For u>0, the full-sum profile has s=1 and t=(c,c,u). Define the explicit reference allocations

    kappa=(17+18u-15u^2)/32,   y=u kappa,   x=(z-y)/2,   r_ref=c.

All of x,y,r_ref are positive for u>0. Define

    F0 = 2c^2/[x(x+c)] + u/[kappa(y+c)],
    A  = c^2(2x+c)/[2x^2(x+c)^2],
    D  = (2y+c)/[2 kappa^2(y+c)^2],
    E  = c^2/[x(x+c)^2] + u/[2 kappa(y+c)^2].

Let alpha=A/F0^(3/2), beta=E/F0^(3/2). At u=0 use the continuous formulas (or alpha=sqrt(2/3), beta=1/sqrt(6)).

For fixed positive t_i, J(a)=(sum t_i^2/a_i^2)^(-1/2) is concave and coordinatewise increasing on the positive orthant. The second directional derivative is
3J^5(sum t_i^2 v_i/a_i^3)^2 - 3J^3 sum t_i^2 v_i^2/a_i^4 <=0 by Cauchy. Since a_i=sqrt(m_i(m_i+r)) is the concave geometric mean of two nonnegative linear forms, J(a(m,r)) is concave jointly in m_i,r. It is homogeneous of degree one. Its tangent at (x,x,y,c) bounds it globally by the linear functional of its gradient (Euler's identity). The coefficients of the first two m coordinates, third m coordinate, and r are A/F0^(3/2), D/F0^(3/2), and E/F0^(3/2), respectively.

The following three exact one-variable rational inequalities hold for 0<=u<=1/3:

    A >= D,
    (A z + E c)^2 <= (3/8) F0^3,
    2 A E - E^2 >= c F0^3.                                       (5)

The [replay](../sims/p8-height-four-sharp-agent19.py) proves these by clearing denominators and checking the Bernstein coefficients of the resulting integer polynomials on the *entire* interval. It also checks strictly positive Bernstein coefficients of every denominator. Explicitly, for power coefficients p_i of a degree n polynomial, its Bernstein coefficient j after substituting u=t/3 is sum_{i<=j} p_i binom(j,i)/(3^i binom(n,i)). A nonnegative coefficient list proves nonnegativity because the Bernstein basis is nonnegative on [0,1]. All three numerator and denominator lists pass, with exactly one zero numerator coefficient for each (endpoint equalities). No numerical sampling is used in this step.

The first inequality in (5) gives the common tangent upper bound alpha B+beta r for the residual profile. The second proves (2). The third gives 2alpha beta-beta^2>=c and hence alpha^2>=c and alpha-beta<=sqrt(alpha^2-c). Therefore

    alpha B+beta r >= alpha(B+r)-sqrt(alpha^2-c) r
                    >= sqrt(c B(B+2r)).

For the last inequality, both sides are nonnegative and their squared difference is [sqrt(alpha^2-c)(B+r)-alpha r]^2. This also covers the two-entry profile, including u=0. The lemma follows.

## 3. Global sharp weighted estimate

Take eta=H^(-1/6). Discard top branches with B_a>eta; their total weight is <=1/eta=H^(1/6), since sum B_a<=1 and each s_a<=1. On retained branches, t_g<=c+eta.

If M is outside [1/2,2/3], apply (1) and Holder directly:

    S_ret^3 <= H [sum_g sqrt(t_g m_g(m_g+r_parent(g)))]^2
             <= H M [sum_g t_g m_g + sum_a r_a s_a]
             <= H M [(c+eta)M+c]
             <= H [M(1-M^2)+eta]
             <= H(3/8+eta).

Here the last inequality uses M(1-M^2)<=3/8 on [0,1/2] and [2/3,1]. Cube-root concavity bounds S_ret by (3H/8)^(1/3)+H^(1/6).

Otherwise c is in [1/3,1/2]. Scale the retained t_g by c/(c+eta), obtaining t'_g<=c and s'_a<=1; (1) still holds. Summing (1) in a branch yields H_a>=sum_g (t'_g)^2/[m_g(m_g+r_a)]. By (3),

    (s'_a)^(3/2)/sqrt(H_a) <= alpha B_a+beta r_a.

Apply Holder across branches:

    (sum_a s'_a)^3 <= H [sum_a (s'_a)^(3/2)/sqrt(H_a)]^2
                    <= H[alpha M+beta(1-M)]^2
                    <= 3H/8.

Undo the scaling, noting eta/c<=3eta, and restore discarded weight. The total error is at most [1+3(3/8)^(1/3)]H^(1/6)<4H^(1/6). Undo W normalization. The construction above proves sharpness.

## 4. Scope and remaining obstacle

The proof applies to both even and odd separation because the exact height-four packing formula does. It is a sharper asymptotic result even for arbitrary unequal loads and arbitrarily irregular branching at those four depths. The root's top branches admit a single shared residual budget r_a, so the exact local census (1) preserves the Holder defect that the previous global capped tangent discarded.

For arbitrary-depth cores, the existing dual has l_g=sum_{x in B_1(g), x outside P} z_x rather than a single common r_a shared by a disjoint list of g. A small group can receive several top masses while large neighboring groups receive one. Replacing this by the height-four partition without an argument is invalid. The next step is a geometric localization/decomposition of the top dual measure, or a more general overlap inequality that retains the local census defect. The universal cubed constant remains bounded by 189/500, and 3/8 remains the construction lower bound; no new verified original-problem count.

Reproduction: python3 sims/p8-height-four-sharp-agent19.py from this problem directory (Python 3, SymPy 1.14.0). The complete analytic proof is above; the arithmetic certificate has not been formalized in Lean and independent review remains pending.
