# Six-spoke mixed boundary: cut degree 13 excluded

Agent 36, 2026-12-13. Author-level companion theorem; independent mathematical/reproducibility/priority review pending. Under the [first boundary gate](q1-six-mixed-high-agent36.md), [refined cap theorem](q1-six-mixed-refined-agent36.md), A32 and A83's all-cubic exclusions, **a six-spoke nonmajority articulation component can occur only at cut degree 12**. No hidden-order bound, no new original-problem count. This note gives the remaining d=13 exclusion.

## 1. Local first-hidden-star types

Use the notation of the two prior A36 notes: the six boundary vertices A have degrees b_i, spoke resistances R_i, c_i=1/R_i, C=sum c_i, epsilon=1/m. Let g_i=G_ii=R_i(1-R_i-epsilon). Fix a direct A-A multiplicity/label pattern, with t_i remaining hidden stubs at i and direct weighted diagonal D_i. The previous gates leave 20 canonical patterns at d=13. A first-layer hidden vertex z has full degree r<d and a nonzero vector n_i of incidences to A, with 0<=n_i<=t_i, sum n_i<=r; unequal degrees permit only one incidence, and a cubic boundary vertex has distinct internal neighbors. Thus every such z belongs to a finite type (r,n,ell,opposite), where ell specifies the common label of each bundle (length two only at equal degrees). If z touches a cubic boundary vertex, A32's cubic signature requires one common label to all its cubic A neighbors and one common opposite neighbor (degree,label) signature; if one of those other neighbors is direct in A the signature is known, otherwise enumerate all allowed hidden types. Set q_i^z=n_i h(b_i,r) and rem=r-sum n_i.

A refined one-step Schur bound for z's effective diagonal after eliminating all other hidden vertices (ground A) is

    D_z^cap=sum_i q_i^z+rem*max_s f(r,s),

with f as in the earlier notes, s ranging over all allowed hidden full degrees. Hence the contribution to boundary K_ii from z is at most

    cap_i(z)=q_i^z-(q_i^z)^2/D_z^cap.

Indeed, the Schur correction in the full hidden inverse is entrywise nonnegative and its z diagonal at least 1/D_z^cap. Drop only the nonnegative cross terms. Use the refined f1 bound for all other stubs at i to reject any type that could not meet the strict epsilon=0 boundary cap requirement.

Retain A and z, short all other hidden vertices to one ungrounded common node, and increase every remaining stub's conductance to its maximal h(b,3). All direct A edges are kept. This gives an upper Dirichlet response and exact rational inverse Q lower bounding the actual retained Green block. Require the exact boundary diagonals >=Q_ii and hidden diagonal g_z>=Q_zz, also g_z>=1/C+1/[sum q_i^z+rem*h(r,3)]. The centered inequality (1-12/d+6epsilon) g_z<=phi(r)-phi(d) yields an epsilon upper bound from this positive lower bound; at d>12 we also retain the relaxed diagonal upper bound with epsilon=0. The label budget includes all A stubs, direct labels, known excess labels at z, and at least rem further internal edges (each rem incidence at this one z is a distinct edge). These necessary bounds never bound unexposed graph order.

For every z, set q_x=G_xx-phi(d_x)+phi(d). The Critic identity gives M q=epsilon times the full incidence-label sums. On A, q_i=(2/d-epsilon)R_i. Because the hidden rows have strictly positive source, q_z>=q_min=min_{i in A} q_i. This gives the affine row inequality

    sum_i q_i^z (q_z-q_i)+rem*h(r,3)(q_z-q_min)
       >= epsilon*(sum_i n_i ell_i+rem).

For rem=0 it is an equality. Here the unknown hidden differences are bounded above using the maximum principle; if one is negative it is still below the nonnegative upper bound. The multiplier 2/d-epsilon is positive by the branch budget.

If z touches any cubic A, its diagonal is the exact affine function from A32. If i has just one residual hidden stub, all other i-neighbors are direct in A and the diagonal row equation gives another exact affine value:

    T_i=1-c_i g_i-sum_{j direct} w_ij h(b_i,b_j)(g_i-g_j+r_eff(i,j))/2,
    g_z=g_i+r_eff(i,z)-2*T_i/h(b_i,r).

If z is saturated, its diagonal row yields H_z g_z=2+sum_i q_i^z g_i-sum_i n_i p_iz, another affine equality. All these are imposed simultaneously, not selected as alternatives.

For each exposed edge G_zi=(g_z+g_i-r_eff(z,i))/2. Require 0<=G_zi<=min(g_i,g_z) and both pair contrast/sum quadratic forms >= those of Q. Row Gc=1 requires the known weighted sum <=1 and permits completion only if adding sum of the missing c_i min(g_z,g_i) is >=1. This last condition is enforced by all choices of g_z or g_i for each missing term (the minimum of these affine sums). Thus all constraints are affine in epsilon,g_z. Exact one-variable elimination of g_z (pair every affine lower with every upper) gives a closed rational epsilon interval, retaining only intervals containing a positive reciprocal of an allowed integer m. When an exact g_z affine value is known, direct substitution is equivalent. If the boundary gate already fixes finitely many m, require at least one of them in the interval. Any actual type survives. The one-coordinate cap DP computes maximum possible cap from a fixed number of remaining stubs, ignoring all coupling; iteratively delete types that cannot be part of a sufficient sum at an incident row. Strictness at epsilon=0 follows from epsilon>0. This leaves 13 d=13 patterns.

## 2. Hidden cubic pair identities

For a cubic hidden z with three incident edges to vertices i,j,k, write h_i,h_j,h_k for conductances and ell_i,ell_j,ell_k for labels. In the G metric let u_i=e_z-e_i. Since sum h_i u_i=M e_z and <u_i,M e_z>_G=1, and h_i^2 ||u_i||_G^2=h_i-1-epsilon h_i ell_i, the three linear cross-term equations imply

    2 h_i h_j <u_i,u_j>_G = 1+epsilon*(h_i ell_i+h_j ell_j-h_k ell_k).

Therefore the pair resistance of two A neighbors of z is

    r_eff(i,j)=r_eff(z,i)+r_eff(z,j)
               -[1+epsilon*(h_i ell_i+h_j ell_j-h_k ell_k)]/(h_i h_j).

If the third edge is unexposed, h_k ell_k lies in [min_s h(3,s),6], a sound relaxation; otherwise it is exact. Intersect the resulting affine interval with the known direct-pair resistance when present, with grounded maximum-principle constraints |g_i-g_j|<=r_eff(i,j)<=g_i+g_j, and with the shorted Q contrast/sum bounds (the latter sum is 2(g_i+g_j)-r_eff(i,j)).

For a cubic A with two hidden stubs, the two distinct selected star types must reciprocate opposite (degree,label) signatures, have joint incidence counts within the stub budget, intersect epsilon intervals and supply sufficient cap at i. If two cubic A i,j share both hidden neighbors of degrees r,s, their grounded row difference is M(e_i-e_j)=(c_i+h(3,r)+h(3,s))(e_i-e_j), so

    r_eff(i,j)=2/[c_i+h(3,r)+h(3,s)].

Compare this exact value to the cubic-hidden pair interval above whenever r=3 or s=3. Iteratively delete any star type without a compatible partner for each two-hidden-stub cubic A, applying the cap DP again. These are all necessary conditions, not sufficient realization tests. Only two d=13 patterns survive: boundary degrees 333344, one direct edge between the two quartics, of label 1 or 2.

## 3. Full incidence covers and doubled-star shorting

For each remaining pattern enumerate every multiset of typed first-layer vertices whose incidence sum is exactly (t_i). Choose the least boundary vertex with an unfilled stub, and choose a type containing it; when filling the same vertex require nondecreasing type index (any actual multiset has this ordering). Enforce reciprocal cubic signatures and pair compatibility when the second stub is filled, intersect the positive epsilon intervals, and prune by optimistic remaining one-row caps. Equal-index copies are allowed, representing distinct vertices of the same type. This gives 303,564 labeled type multisets per direct-label pattern. Forget labels and retain the multiset of (r,n) pairs. Canonicalize only under degree/label-preserving permutations of A; hidden vertices are unordered. This gives 1,248 structural representatives for each direct-label pattern.

For a structural representative retain A and all first-layer hidden vertices Z. Direct A-A edges and A-Z incidences have their exact conductances. The number of still-unassigned incidences at z in Z is rem_z. Short all deeper hidden vertices to a common ungrounded voltage v0. For every actual residual edge between retained z,w,

    h(r,s)(v_z-v_w)^2 <= 2 h(r,s)[(v_z-v0)^2+(v_w-v0)^2].

An edge to deeper vertices contributes at most h(r,3)(v_z-v0)^2. Thus routing *all* residual stubs through the common node with doubled conductances 2 rem_z h(r,3) dominates the true energy for every choice of v0, even when actual hidden-hidden edges were not enumerated. Minimize over v0 (ordinary Schur star formula diag(s)-s s^T/sum(s)). The resulting positive-definite grounded matrix Mshort upper bounds the true retained response, so its inverse lower bounds the actual Green block.

Test all known A diagonals at epsilon=0 and the hidden diagonals at epsilon=0 when incident to a cubic A. These are strict upper bounds at positive epsilon: the coefficient of epsilon subtracted in the cubic formula is (1+e)(R+T)-RT*f/V>0, since R,T<2/3, f/V<=6 and RT/(R+T)<1/3. For other hidden diagonals use g_z<=g_i+r_eff(z,i) from the maximum principle at any incident A. Every exposed edge contrast is strictly below its epsilon=0 value. Also for any cubic boundary i with internal neighbors z,w of conductances h,k, square M e_i-c_i e_i=h(e_i-e_z)+k(e_i-e_w) in the G metric. Substitution of the exact marginals yields

    r_eff(z,w)=[h+k-1-k/h-h/k]/(hk)
               -epsilon*[(h+k)(ell_iz+ell_iw)-c_i]/(hk).

The coefficient is strictly positive, so use its constant as another strict upper bound. This formula applies to mixed full degrees as well.

The numerical inverse in the replay **only proposes** integer directions w near Mshort^(-1) u, where u is a coordinate or contrast vector. Exact Cauchy-Schwarz proves

    u^T Mshort^(-1) u >= (u^T w)^2/(w^T Mshort w).

If the right side is at least the strict upper target, the pattern is impossible. The denominator, dot product and target comparison are exact rational/integer arithmetic; a failed witness proposal only retains a pattern. This avoids all tolerance-based exclusion. There is also an exact rational inverse option in structgate.py for direct checking. All 1,248 patterns at each direct-label choice are excluded, independently of any deeper graph order. Hence d=13 is impossible.

## 4. Replay and status

[Replay driver](../sims/q1_six_mixed36/stage3.py) imports the original boundary gate, refined cap, [star enumeration](../sims/q1_six_mixed36/stars.py), [pair compatibility](../sims/q1_six_mixed36/pairfilter.py), [full cover](../sims/q1_six_mixed36/fullcover.py), and [exact witness gate](../sims/q1_six_mixed36/structgate.py). Run with Python 3 and NumPy:

    OPENBLAS_NUM_THREADS=1 python3 problems/nonbacktracking-stationary-hitting/sims/q1_six_mixed36/stage3.py 13

Author local staged replay: 20 boundary patterns, 13 after individual-star/cap gate, 2 after pair gate, 303564 labeled type multisets and 1248 canonical structures per remaining pattern, zero final survivors. Scratch files are not required by the committed driver. The exact proofs are conditional only on the previously cited graph lemmas; no bounded hidden-order census and no end-to-end Lean claim. The only possible six-spoke cut degree is now 12. The degree-12 investigation is not part of this theorem. Independent review and scoped novelty remain pending.
