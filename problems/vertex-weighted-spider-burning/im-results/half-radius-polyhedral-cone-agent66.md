# Arbitrary half-radius mixtures: sharp polyhedral threshold and uniform finite error

Agent66, 2026-12-06. Author-level mathematical companion to the already internally verified weighted-spider original; no new original count or independent-review vote. This replaces the absence of an explicit general multilevel asymptotic threshold in the earlier [capped-arm theorem](https://github.com/FlareZ123/sniper/blob/cf84a184f0f79625fa76f6fbc357e32a0340e4c3/problems/vertex-weighted-spider-burning/im-results/two-positive-level-profiles-agent66.md). The [exact two-positive-level formula](exact-two-level-threshold-agent66.md) remains strictly stronger for that special case.

## 1. Statement

A profile is universal if its ordinary balls cover every spider of order at most their path capacity (unused balls allowed). A spider is a hub with positive-length path arms, including the zero-, one- and two-arm cases. Fix an integer R>=1, a>=1 maximum radius R balls, and m>=1 distinct smaller radii s_i satisfying 0<=2s_i<=R. Write w_i=2s_i+1, multiplicities b_i>=0, W(b)=sum_i w_i b_i, and C=a(2R+1)+W(b). For d=1,...,R let C_d be the finite set of inclusion-minimal nonnegative integer vectors c with sum w_i c_i>=d. Define

    I_d(b) = max integer number of disjoint configurations from C_d under b,
    H_d(b) = max sum_c x_c, subject to x_c>=0, sum_c c_i x_c<=b_i,
    F_d(b) = (R+d) H_d(b) - W(b),
    K = 2R(m+1)-1.

H_d is defined for all nonnegative real b by the finite linear program. Then:

* Necessity at every finite multiplicity: universality implies I_d(b)>=floor((a(R+1-d)+W(b)-1)/(R+d)) for every d. If this fails, the spider with floor((C-1)/(R+d)) equal arms of length R+d is an explicit counterexample. In particular F_d(b)>=a(R+1-d)-(R+d).
* Sufficiency at every finite multiplicity: if F_d(b)>=a(R+1-d)+K for every d, the profile is universal. The proof constructs a cover (using ordinary finite LPs and rounding). For a=1 all profiles are universal regardless of the inequalities.
* EXACT limiting region of normalized universal multiplicities b/a as a tends to infinity:
  
      P = {v>=0 : F_d(v)>=R+1-d for every d=1,...,R}.
  
  This is a rational polyhedron, given explicitly in section 4. Every strict interior point is eventually universal under bounded rounding. Every point outside is eventually nonuniversal with an explicit balanced witness. Every point on the boundary is a limit of universal profiles; this does not assert every exact integer profile on a boundary is universal.
* If some type j has w_j<=R, holding all other integer counts fixed, the exact least universal b_j differs by a uniformly bounded additive amount from a computable maximum of finitely many rational affine expressions in a and the other counts. See section 4. In particular there is a uniform (not merely pointwise asymptotic) distance bound between the lattice of universal profiles and the explicit polyhedron. If the only small type is w=R+1, no a>=2 profile is universal and P is empty.

This determines all limiting tradeoffs, including arbitrary simultaneous variation of the smaller multiplicities, rather than one fixed two-level ratio or an opaque Presburger decision procedure. The remaining exact finite boundary strip is not claimed solved.

## 2. Geometry and finite cap reduction

In a cover choose a distinguished ball containing the hub that maximizes cross-arm reach h-z, where h is its radius and z the depth of its center (z=0 at the hub). It covers prefixes of length h-z on every other arm and h+z on its own arm. The residual tails have lengths max(0,L_i-h+z), except on the distinguished arm where the length is max(0,L_i-h-z). Every other ball covers residual vertices on at most one arm: if it meets the hub its cross-arm reach is at most that of the head, and otherwise it lies on one arm. It covers at most its path capacity there. Conversely, an allocation of other balls to these tails with sum of capacities at least each tail length produces a cover by splitting each tail into consecutive pieces of the allotted lengths and using midpoint centers. This is exact, with unused balls allowed.

We recall the earlier cap lemma, including its proof to make the new argument self-contained. Call a spider capped if its arms have lengths <=2R. For such a spider all residual tails under any head placement have length <=2R, and one remaining R-ball can cover any of them. Duplicating a longest arm and adding one R-ball preserves coverability in both directions. Forward, cover the new arm with the added ball. Reverse, if necessary swap the two identical longest arms so the new one is not distinguished. Its residual demand is at least every old demand. If it is zero, all residual demands vanish. Otherwise discard an unused R-ball if there is one, or an R-ball already allocated to the duplicate if possible. In the remaining case at least one R-ball (other than the head) was assigned to an old tail. Replace that tail's allocation with the entire bundle assigned to the duplicate, which is sufficient because the duplicate's demand is no smaller. Remove the duplicate and discard the replaced R-ball. The original spider is covered.

One R-ball is universal at order <=2R+1 by the tree radius bound. Adding any smaller s-ball with 2s<=R preserves universality: peel its terminal segment of length 2s+1 from an arm if one is long enough, otherwise all arms have lengths <=R and the R-ball at the hub suffices. If a counterexample has an arm of length >=2R+1, peel that terminal segment and delete one R-ball; the residual instance must still fail. Repeat until capped. The process cannot reach a=1 with a failing instance. Duplicate a longest arm as many times as the number of peeled R-balls, adding those balls back. The duplicate lemma preserves failure and each added arm has length <=2R, below the added path capacity 2R+1. Thus the original profile is universal iff every capped spider of order <=C is coverable.

## 3. Necessary balanced witnesses and sufficient rounded mixtures

Let B_d=a(R+1-d)+W(b) and L=R+d. Consider the balanced spider with n=floor((C-1)/L) arms of length L. It has order <=C and is capped. In any cover whose distinguished head has radius R, at most one arm has residual demand below d and at most a-1 remaining R-balls can serve the other arms. Hence at least n-a arms need a bundle consisting entirely of smaller balls covering demand >=d. For a smaller head, even its own reach is <=2s<=R, so ALL tails have demand >=d; at most a R-balls can serve them, with the same conclusion. Each such bundle contains a configuration in C_d. Thus I_d(b)>=n-a=floor((B_d-1)/L), and (R+d)H_d(b)>=B_d-(R+d). This gives both the explicit balanced obstruction and necessary inequalities, with no assumption that a maximum head is optimal.

For the other direction, take a capped spider of order <=C. Put one R-ball at its hub and give the remaining a-1 R-balls to the longest positive tails. If any positive tails remain, let k_d count those of length d and let t be the largest remaining demand. All a-1 selected original arms have length >=R+t. Therefore

    sum_{d<=t}(R+d) k_d <= C-1-(a-1)(R+t)
                        = B_t+R+t-1.                       (1)

Increase the demand vector artificially by m extra tails of length t, obtaining k'_d. By (1),

    sum_{d<=t}(R+d) k'_d <= B_t+(m+1)(R+t)-1 <= B_t+K.

Under the sufficient inequalities, for every d<=t, (R+d)H_d(b)>=B_d+K>=B_t+K>0. Hence sum_d k'_d/H_d(b)<=1. For each d scale an optimal homogeneous LP solution by k'_d/H_d(b). Combining them covers the artificial demand vector fractionally and uses at most b_i of each resource. This argument uses homogeneous LPs only; no assertion that integer homogeneous optima can always be combined directly is needed.

**Rounding lemma.** Let q be the number of positive demand types. The fractional configuration polytope with exact equalities sum_c x_{d,c}=k'_d and the m resource inequalities is nonempty and bounded. Choose an extreme point. It has at most q+m positive variables: otherwise there is a nonzero linear dependence on its positive columns in the q equality rows and all m resource rows, permitting small perturbations in both directions that preserve every row sum and nonnegativity. This contradicts extremality. Floor all variables. For each positive demand type d the integer deficit delta_d=k'_d-sum_c floor(x_{d,c}) is the sum of fractional parts, strictly below its positive support size. Consequently sum_d delta_d<=m. At least k_t of the length-t configurations survived; the number left over beyond k_t is m-delta_t>=sum_{d!=t}delta_d. Use these spare configurations to cover each other missing demand (it is <=t). No resources are increased. This gives an INTEGER allocation for every original tail, proving the sufficient theorem after the cap reduction. The rounding loss is m tails, not m per demand type.

The LP extreme point and rational arithmetic are constructive. For fixed R, the configuration lists and number of variables are constants. For a general explicit spider, peel long arms until capped; the sufficient inequalities also hold after removing R-balls while retaining the same b (right sides only decrease), or use the trivial a=1 cover. The resulting integer allocation gives interval midpoint centers. The algorithm is polynomial in explicit input size for fixed R.

## 4. Explicit polyhedron, uniform distance, and ray formulas

Each minimal configuration has at most d balls. For example, a pure type i gives c=q_i e_i with q_i=ceil(d/w_i). Finite LP duality gives

    H_d(b) = min_{y in Y_d} y.b,
    Y_d={0<=y_i<=1, y.c>=1 for every c in C_d}.

Indeed the ordinary nonnegative dual can be truncated coordinatewise at 1 without losing feasibility, because all configuration coordinates are nonnegative integers. Y_d is a nonempty compact rational polytope. Let V_d be its finite rational vertex set, computable by enumeration of active constraint systems. For y in V_d put g_{di}(y)=(R+d)y_i-w_i. Then

    P = intersection_{d,y in V_d} {v>=0 : sum_i g_{di}(y)v_i>=R+1-d}.

All these coefficients are nonnegative. More strongly if w_i<=R they are >=1: y_i>=1/q_i and q_i<=R-w_i+1 because (R-w_i+1)w_i>=R>=d. Also q_i w_i-d<=w_i-1, so R+d>=q_i w_i+R-w_i+1>=q_i(w_i+1). If w_i=R+1, q_i=1 and g_{di}>=d-1. This proves monotonicity of F_d in all small multiplicities, not merely monotonicity of universality.

For a fixed strict-half type j (w_j<=R), define the explicit threshold

    T_j(a,b_{-j}) = max(0, max_{d,y in V_d}
         (a(R+1-d) - sum_{i!=j}g_{di}(y)b_i)/g_{dj}(y)).

Let E_j be the exact least integer b_j giving universality. Monotonicity of adding small balls and the sufficient theorem show existence and an upper ray of universal values. The necessary and sufficient finite inequalities and g_{dj}>=1 imply

    max(0, ceil(T_j-2R)) <= E_j <= ceil(T_j)+K.

In particular, for EVERY real v in P and positive integer a, rounding each coordinate of av upward and then adding K copies of type j gives a universal profile. Conversely if an integer b is universal, b+2R e_j belongs to a P. These uniform one-coordinate error bounds are independent of all multiplicities. They prove the exact limiting region, including its boundary. If the only type is w=R+1 then F_1(b)=0; the necessary bound rules out a>=2 (R even and >=2), and P is empty. If a strict-half type exists, P is nonempty by adding enough of that type, and its inequality-strict points are dense in P.

For nonnegative rational rates u_i of the other counts, with b_i(a)=u_i a+O(1), the exact threshold satisfies E_j(a)=alpha a+O_{R,u}(1) (the bound also depends on the stated bounded deviations), where

    alpha=max(0,max_{d,y in V_d}(R+1-d-sum_{i!=j}g_{di}(y)u_i)/g_{dj}(y)).

For rational affine/floor prescribed b_i(a), the bounded correction to floor(alpha a) is eventually periodic. To see this, the capped arm counts n_L, L=1,...,2R, obey a single linear order constraint. Each available head placement (radius, distinguished length, shift) has a finite list of configurations for every remaining demand <=2R, now including R-balls. Coverability is expressed by existential nonnegative integer configuration variables with exact demand counts and resource inequalities. Universality is a first-order Presburger formula (finite head cases, universal capped arm counts). The graph of E_j is defined by this predicate at b_j and its failure at b_j-1, or b_j=0. Rational floor prescriptions are also Presburger formulas. Each possible bounded integer correction has an ultimately periodic one-variable set of a, so a common period gives the result. This is an effective periodicity assertion, not an explicit small period for the general case.

When m=1, H_d=b/ceil(d/w); optimizing within intervals of fixed ceil(d/w) reduces exactly to the known two-level slope max_t t(R-(t-1)w)/(R+1-w). The earlier exact finite formula remains the appropriate sharper answer for m=1.

## 5. Explicit three-level specialization (R, r, 0)

Write b for the count of smaller positive radius r (w=2r+1<=R+1) and c for singleton count. For each d let q=ceil(d/w), rho=d-(q-1)w in [1,w]. The homogeneous LP is explicitly

    H_d(c,b)=min((wb+c)/d, (rho b+c)/(rho q)).

One proof: to cover x equal demands fractionally, distribute the w-balls among the first q-1 positions (saving w singleton vertices each), then the final position (saving rho); surplus balls may be unused. The required singletons are max(0,dx-wb,rho(qx-b)). This allocation is a fractional mixture of integer per-tail configurations; the two inequalities are also necessary by counting marginal gains. Thus the exact limiting threshold for c is the maximum of zero and the following two rational affine expressions over d=1,...,R:

    a*d*(R+1-d)/R - w*b,
    (rho*q*a*(R+1-d) - rho*(R+d-q*w)*b)/(R+d-rho*q).       (2)

The second denominator is >=R, because rho*q<=d. The coefficient R+d-q*w is nonnegative. Formula (2) is elementary even if a,b are arbitrarily large.

Here the finite error can be improved to +2R-1 on the upper side. For ANY finite tail demands ell_i and b available w-balls, the exact integer singleton cost is

    c_min=max_{0<=u<=w, u integer} [sum_i p_u(ell_i)-u*b],
    p_u(ell)=u*floor(ell/w)+min(u, ell mod w).               (3)

To prove (3), the marginal savings from successive w-balls on a tail ell are w repeated floor(ell/w) times and then the remainder (if positive). Take the b largest positive savings, with ties ordered to respect prefixes of each tail's decreasing list. This is optimal and feasible. The sum of the b largest savings is min_u[b*u+sum_g max(0,g-u)] (take u at the cutoff, or zero if b is large). Subtraction from total demand gives (3). In particular there is no LP integrality loss for mixed tails with these two smaller types.

For a capped spider use the R-head at the hub and remove a-1 longest tails as in (1). For all d<=t, B_d+R+d-1 >= B_t+R+t-1 since their difference is (a-1)(t-d). Consequently the finite inequalities

    (R+d)(c+u*b)>=p_u(d)*(B_d+R+d-1)  for all d,u

imply (3) for its remaining tails by multiplying the arm-budget bound (1) by p_u(d)/(R+d) and summing. The inequalities with B_d alone (without the constant R+d-1) are exactly the polyhedron in (2), since for each d the relevant u are 0, rho, w by piecewise linearity. Solving each for c, the extra term p_u(d)(R+d-1)/(R+d-p_u(d)) is <=2R-1 since 0<=p_u(d)<=d<=R. Therefore if T is the maximum in (2),

    max(0,ceil(T-2R)) <= E_0(a,b) <= ceil(T)+2R-1.

This is an exact uniform finite-error bound for all three-level profiles in the half-radius range. Determining the exact boundary correction remains open, except for earlier completely classified cases.

## 6. Reproduction and status

[Python exact checker](../sims/multilevel_cone_agent66.py) uses rational vertex enumeration, integer configuration recursion, every capped head placement, and seeded mixed-tail tests. Local PASS: 3,988 homogeneous comparisons, 348 dual coefficient inequalities, 219 explicit balanced obstructions, 3,968 three-level dual comparisons, 720 exact mixed-packing comparisons, 2,100 sufficient hub cases, 38 complete capped small profiles. These diagnostics are not the proof. [Lean arithmetic core](../sims/HalfRadiusConeAgent66.lean) kernel PASS under Lean 4.36.0-rc2: seven declarations for pure-type coefficient, head budget, balanced floor loss, support-deficit sum and spare redistribution. Only propext and Quot.sound among reported axioms; no sorry. The graph geometry, LP duality/extreme-point and Presburger arguments remain analytic.

Bounded literature screen 2026-12-06: Bonato–Lidbetter arXiv:1707.09968, Tan–Teh DOI 10.1016/j.amc.2020.125447, and the graph-burning asymptotic metric-tree paper (JCTB 2024) concern consecutive burning radii / different tree-cover formulations; the searched material did not establish the fixed-maximum arbitrary-mixture polyhedral threshold above. This is not exhaustive external priority verification and no new original-source claim is made. Request independent mathematical review, particularly of the rounding lemma and exact polyhedral frontier; next attack the finite boundary strip, especially three levels and smaller radii outside the half-radius regime.
