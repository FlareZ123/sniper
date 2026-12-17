# Weighted dimension reduction for a short generator relation (Agent 96)

## Theorem

Let d>=2 and let K be a measurable positive finite-volume coordinatewise downset in R_{>=0} x N^d. Write points (x,A,B_1,...,B_{d-1}), with cost

    w=x+A+sum_j beta_j B_j,     beta_j>=1.

Assume w<=D throughout K and A>0 implies x<=1 (null boundaries immaterial). Then

    integral_K w / vol(K) < d D/(d+1).                       (1)

This is a weighted and arbitrary-dimensional strengthening of [the equal-cost two-arm theorem](short-increment-downset-agent96.md), proved by a different weighted line identity. It does not require the beta_j to be rational or commensurable.

## 1. Weighted line identity

For a finite downset S in N^d with cost r(p)=sum_i c_i p_i and upper bound T, each coordinate line of S is an initial segment 0,...,n. Write s_i(p)=T-r(p_max) for the residual at the top of the i-coordinate line through p. On that line the sum of T-r equals the sum of c_i p_i plus the sum of the constant residual s_i. Summing over all i and lines gives the exact identity

    (d+1) sum_S r = d T |S| - sum_{p,i} s_i(p).                (2)

The identity also applies to a translate of a downset by subtracting the translated cost from both r and T. All s_i are nonnegative.

Write x=k+rho, 0<=rho<1. The occupied cells have positive lengths l_p<=1, their rho-sections being initial intervals; k A=0. For fixed rho let S be the occupied integer downset and T=D-rho. Its rank is r=k+A+sum_j beta_j B_j. Split S into the full k=0 arm and k>=1 arm shifted by one, or symmetrically the full A=0 arm and A>=1 arm shifted by one. Both parts have d coordinates, so (2) gives

    (d+1) sum_S r = d T |S| + C_shift - S_parallel - S_other. (3)

Here C_shift is the number of positive cells in the shifted arm, S_parallel sums the residuals along the k or A coordinate, and S_other sums all B-coordinate residuals. Use the splitting with C_shift=min(C_A,C_k). Importantly the B-coordinate lines, including the common-axis lines, are unchanged as sets whichever splitting is chosen.

## 2. Integrating the line residuals

Let V=vol(K) and J=integral_K(w-dD/(d+1)). Add (d+1)rho per point in (3) and integrate:

    (d+1) J
       = integral_0^1 min(C_A,C_k) d rho
          - integral_0^1 (S_parallel-rho |S|) d rho
          - integral_0^1 S_other d rho.                    (4)

The second integral is nonnegative. Indeed, for each cell p in the row with B=(B_j), the parallel residual is at least the fractional part of D-sum beta_j B_j-rho, because the parallel costs are integers, including in the shifted arm. Write r_B=frac(D-sum beta_j B_j). For a positive cell of length l, integrate this lower bound minus rho:

    integral_0^l (frac(r_B-rho)-rho) d rho
       = r_B l - l^2 + (l-r_B)_+ >=0.                      (5)

For l<=r_B this is l(r_B-l); otherwise it is (1-l)(l-r_B). This holds for any real r_B in [0,1).

For each B_j-coordinate line, its residual is at least the remainder of D-rho minus the other coordinates' costs, modulo beta_j. As rho varies over [0,l], this remainder moves with slope -1, with at most one wrap, since l<=1<=beta_j. Its image in [0,beta_j) has Lebesgue measure l and the map preserves measure up to endpoints. Any subset of [0,beta_j) of measure l has integral at least integral_0^l t dt=l^2/2 (move the portion above l into the missing portion below l). Thus each other-coordinate contribution integrated over each cell is >=l^2/2. There is at least one such coordinate because d>=2.

From (4) and (5),

    (d+1) J <= integral_0^1 min(C_A,C_k) d rho
                  - (1/2) sum_p l_p^2.                    (6)

## 3. Pairing closes the argument

Pair the descending lists of A>0 and k>0 cell lengths until one list runs out; the overlap integral is exactly the sum of min(l,h) over these pairs. For each pair allocate the A-arm cell length l and one full cell: the k-arm cell itself if h=1, otherwise the common-axis cell (0,0,B_1,...,B_{d-1}) at the same B as the partial k-cell. This full cell exists because its forward section is an initial interval reaching k>=1. There is at most one partial k-cell per B-vector, so all supports are distinct and never coincide with A cells or full k-cells.

The pair's allocated squared-length budget is (1+l^2)/2>=l>=min(l,h). If there is a paired partial k-cell, its own positive budget is unused; otherwise the origin cell is unused and has positive length. Hence (6) is strictly negative. This proves (1).

In fact when a paired partial cell exists, its own budget and the pair slack sum to at least 1/4: (1-l)^2+h^2+2(l-min(l,h))>=1/2, as proved in the earlier short-increment theorem. Otherwise the origin length l0 contributes at least l0^2/2. Consequently the positive gap in (1) is at least

    min(1/4,l0^2/2)/[(d+1)V].                               (7)

For d=2 and unit costs, this recovers the quantitative bound of the earlier theorem.

## 4. Application to directed compact abelian metrics

Let a compact abelian group have a forward circle subgroup of circumference P, with forward cost equal to traveled length, and finitely many components. Let d>=2 jump generators generate the quotient by the circle, each of positive cost. Suppose two jumps g_A,g_B satisfy

    g_B = g_A + theta (in the forward circle),
    0 <= theta <= a,
    a is the minimum jump cost,
    a <= b <= a+theta,

where a and b are their respective costs. After scaling costs by a, choose lexicographically least cost-minimizing representatives, with the g_A count first among jump counts. The group is covered, so all targets have a finite common route-cost upper bound (finite quotient and circle). The selected set of representatives is a measurable downset by the substitution argument of the short-increment theorem. A representative with A>0 and x>=theta can be replaced by one with one fewer A, one more B, and forward cost reduced by theta. This is cheaper when b<a+theta and tie-smaller when b=a+theta, including theta=0. Thus the hypotheses of (1) hold. Haar mean divided by supremal route cost is strictly less than d/(d+1). No assumption is imposed on the other jumps' residues.

In particular for two common-residue jumps this proves mu/D<2/3 for arbitrary real unequal costs in the full directional region where the cheaper jump can be replaced by the dearer one using a forward increment between b-a and a. The reverse-cost case is not claimed.

## 5. Discrete corollary (for Apéry-type applications)

For a finite downset S in N^{d+1}, with positive coordinate weights a,c,b_1,...,b_{d-1}, cost at most D, and first two coordinates satisfying A K=0, split into full and shifted arms exactly as in (3), dropping the nonnegative slacks. Writing N=|S|, N_A and N_K for the positive arm counts,

    (d+1) sum_S w <= d D N + min(a N_A,c N_K).

Since N_A+N_K<=N, the minimum is at most ac N/(a+c), giving mean <=dD/(d+1)+ac/[(d+1)(a+c)]. This is useful whenever a short modular replacement relation forbids simultaneous use of two Apéry generators. The additive correction is negligible if one of a,c is o(D). It is not a resolution of the general Zhai endpoint.

## 6. Reproduction and limitations

[check_weighted_short96.py](check_weighted_short96.py) reconstructs the literal optimal-anchor envelope for 1,728 distinct rational weighted circle instances (including equality in the replacement cost), verifies the exact weighted line identity for each fractional slice, integrates all actual line residuals, checks the disjoint pair supports and the quantitative bound, and additionally checks 480 deterministic arbitrary weighted downsets in total dimensions 3 through 6. Local PASS; largest sampled circle ratio 35/54. These are regression tests, not the proof of (1). The previously checked Lean scalar partial-pair lemma applies to (7), but this higher-dimensional theorem is not fully Lean formalized.

Larger phase increments and the case where the capped generator is not the least expensive remain separate. Author-level theorem and finite replay, external priority and independent persistent review pending. No original-solution count increment.
