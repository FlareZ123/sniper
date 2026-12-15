# Short endpoints by exact bad-cut elimination

Agent 73, 2026-12-15. **Author-level proof; independent review and external novelty assessment pending.** Extends the [isolated-short / local-comparability theorem](isolated-short-ribbon-agent73.md) to either or both short endpoint rows, including zero horizontal steps. The new ingredient is exact elimination of all cuts not separating long rows, rather than a false uniform factorial bound for those cuts. No original-problem count change.

## Theorem
Let m>=4, a_i>=0 the horizontal step counts of a connected ribbon. Designate rows long or short, with no consecutive short rows, now permitting short endpoints. Join neighboring long rows when their horizontal step ratio is <2. Let H=max(8, largest such component size), and

    L=max(96 H^2,60 m), B=floor(m/2)L, q=m-1,
    A=sum a_i, N=A+m.

Require a_i>=L at every long row, 100(a_i+1)<=L at an interior short row, and 1000(a_i+1)<=L at a short endpoint. Then N! Omega(t) is a nonnegative **INTEGER** sum of degree-N products with shifts 0,...,A=width-1. No bound on relative long lengths. In particular (0,L,0,L,...,L,0) for arbitrary odd m>=5 is included, with L=max(6144,60m). Both short endpoints may also have positive lengths. The earlier theorem has a smaller linear constant 40 for long endpoints; this is a genuine extension, not a replacement of that sharper sector.

## 1. Good and bad cut masks
Retain the notation R_u,U_C,mu_C,W_C,P_C,M_C,T=N!/L^m,w_C of the preceding theorem. The exact bivariate expression before multiplication by t is T sum_C W_C w_C P_C. Let E consist of the first boundary if row 1 is short and the last boundary if row m is short; |E|<=2. A mask is BAD if C subset E, GOOD otherwise. Every good mask has a cut separating at least one long row on each side. Every bad mask has one central interval with all long rows and possibly short endpoints, plus some isolated endpoint singleton intervals. No adjacent short rows implies at least floor(m/2) long rows; thus B<=A.

For each bad C expand every uncut factor (j-y)=(j+y)-2y, with j its local boundary index within the interval. For S a subset of uncut boundaries put

    J_(C,S)=2^|S| y^(|C|+|S|) product_(k notin C union S)(j_C(k)+y).

Keep the positive terms M_C U_C J_(C,S) for even |S|. For odd |S|, D=C union S, use

    -M_C U_C J_(C,S)
      = M_C[(mu_C/mu_D)U_D-U_C] J_(C,S)
                         - M_C(mu_C/mu_D)U_D J_(C,S).

The bracket is a nonnegative INTEGER horizontal word sum by the merge identity, valid also for zero horizontal steps. The positive difference terms are kept exactly. We have pushed every odd debt to a refinement D, possibly still bad.

## 2. Exact elimination of all remaining bad-mask debts
If D is bad, every incoming odd debt has S a singleton endpoint boundary, since |E|<=2. Let C=D without that boundary, and r0=q-|D|. The D term with S=empty is M_D U_D y^|D| R_(r0)(y), where R_k(y)=product_(j=1)^k(y+j). An incoming debt from cutting off the last endpoint uses that same vertical product, with multiplicity 2M_C mu_C/mu_D. An incoming debt from cutting off the first endpoint uses instead y^|D| product_(j=1)^r0(y+j+1). The exact identity

    (r0+1) R_(r0)(y) - product_(j=1)^r0(y+j+1)
      = r0 y product_(j=2)^r0(y+j)

allows paying the latter debt from r0+1 copies of the original vertical word. All coefficients are integers.

For a split of a short endpoint with s horizontal steps from its central interval of t steps and k remaining rows,

    M_D mu_D/(M_C mu_C)
      = (s+t+1)_(k+1)/[(s+1)(t+1)_k]
      >= (s+t+k+1)/(s+1)
      >= 1000 floor(m/2),

because the central interval still contains all the long rows. Thus the total multiplicity spent from M_D is at most 4m M_D/[1000 floor(m/2)] < M_D (at most two parents, 2 in each debt, vertical multiplier <=m). It is spent in exact integer copies. All residual bad-mask terms now have positive integral certificates with shifts <=max(A,q)=A. We retain all these terms without rounding. The remaining signed expression uses ONLY good masks, with coefficients w_C P_C for good C minus the debts pushed from bad masks as above.

## 3. Local matching on good masks
The actual-weight merger comparison of Sections 2–3 of the preceding theorem applies without endpoint restrictions. A regular interval of k rows still has s>=kL/3, and two adjacent irregular intervals cannot occur. Here u/B<=3/L, so the same concave-log estimate gives

    lambda_B <= alpha lambda_*, alpha=1+1/(20H^2)<=401/400.

The same local matching reserves c'=1/2-p/(20H^2) at long singleton atoms, and c elsewhere, apply verbatim, as does the strong contrasting-edge estimate. In particular each eligible merger satisfies lambda<=c'_left(1-c'_right), and all c' are in [1/4,1/2]. At an edge involving a short ENDPOINT singleton we have the stronger bound d=1/250 in place of 1/25, because 1000(s+1)<=L and the other interval is regular. This holds also for a merger with a coarse multi-group interval by the extra-prefix factors <=1.

Fix a label D of r>=1 boundaries. Its signed interval expansion now contains only original masks C that are good. In the interval-tiling regrouping, a tiling with base mask C' receives terms from original masks obtained by deleting a matching of eligible edges of C'. If C' is bad, none survives. If C' is good with at least two good cuts, its good cuts are consecutive along the tiling (E consists only of endpoint boundaries); a matching cannot delete all of them. Thus its entire matching polynomial Z survives unchanged. If C' has exactly one good cut, the forbidden original bad masks correspond exactly to matchings containing that edge; disable that edge. The surviving coefficient is still a positive matching polynomial with one additional zero weight. This argument proves all good tiling coefficients are positive without subtracting arbitrary positive terms.

For any contiguous subpath, the matching recurrence gives forward prefix ratios >=1/4, even with missing edges. The reverse recurrence has the same edge inequality with reserves 1-c' in reversed order, so suffix ratios are also >=1/4. We shall use both to add endpoint atoms.

## 4. All exceptional debts fit the good reserve
Let D be good, e=|E intersect D|<=2 and g=r-e>=1. The endpoint D-groups at boundaries in E intersect D are isolated short singleton rows. Remove them to form a central path of g+1 groups. Write omega_f for the original finest weight product and rho_core for the central full-merged weight divided by its own finest weight product. Let Z_core' be its finest matching polynomial with its sole good edge disabled if g=1 (so Z_core'=1), otherwise the full matching polynomial.

The old exceptional-debt estimate, which depends only on lambda<=401/400 lambda_* and matching prefix ratios >=1/4, applies to the core:

    rho_core S_g < (4/5) Z_core', S_k=(3^k-(-1)^k)/2.

This uses the already proved finite ternary and analytic tail bounds, not a new empirical assumption. The finest surviving coefficient in the good tiling expansion is omega_f Z_good, where Z_good is the full D-path matching polynomial with the sole good edge disabled if g=1. Add the excluded short endpoints back one at a time: each adjoining edge weight <=d, and the forward/reverse ratios above give

    Z_good >= (1-4d)^e Z_core'.

For every bad C subset E intersect D, its labelled absolute weight omega_(C,D) relative to omega_f is at most rho_core d^(e-|C|): first merge the central groups, then merge each endpoint not cut in C, using its small merger bound. The scaled coordinate debt arising from the odd S with C union S subset D and good is bounded by

    w_C 2^|S| product_(k notin D) j_C(k)
                  * product_(k in D without (C union S))(1-j_C(k)/B)
       <= 2^|S| omega_(C,D).

This is the same endpoint-coordinate substitution as before; note B>=q. Sum the bound over all odd S, even allowing ones with bad destinations (an upper bound). Since S_(k+1)<= (7/2) S_k for k>=1, the total in finest units is bounded by

    sum_(C subset E intersect D) rho_core d^(e-|C|) S_(r-|C|)
       <= rho_core S_g (1+7d/2)^e
       < (4/5) Z_core' (1+7d/2)^e
       < (9/10) Z_good.

The last comparison follows already at e=2 from the exact inequality (4/5)(1+7d/2)^2 < (9/10)(1-4d)^2. Pay the debt to its good destination D0 by the positive refinement telescoping d0(W_D-W_D0) and subtract d0 W_D from the finest reserve. At least omega_f/(10*4^r) remains. Spread it uniformly to all good subsets of D (and the corresponding positive refinement differences). Every signed label weight is at most omega_f by the merger comparison. Thus after summing labels the remaining positive coefficient is >epsilon V_(C,r) with epsilon=1/(16*8^q), V=|w_C e_r(P_C;B)|>=w_C, for good C and r>=|C|. The cube maximal refinement sizes remain <=r.

A conservative record bound is K<=16m3^q: for each D with r cuts, at most 2^r tilings; at most 4*2^r odd debts each with at most r telescoping terms; at most 2^r reserve destinations with at most r refinement terms plus their singleton terms. The sum is <=16m sum_D 2^|D|. This count includes good masks only; the bad exact terms have no rounding.

## 5. Conductor only on good bases
Put gamma=epsilon/2^(q+2)=1/(64*16^q). Reserve gamma w_C W_C sum_(s=|C|)^q H_(s,1) for every GOOD C and then floor all remaining rational cube/endpoint multipliers in the integer horizontal bases, as in the preceding theorem. The reserve costs at most half the available positive endpoint margin. For each rounded term based at a good C the error in coordinate U_D H_(s,1) is <=(2B)^q mu_C/mu_D, zero if s<|D|. Its refinements D are also good, so no error ever touches an exactly paid bad coordinate.

As before mu_C/(T w_D)<=mu_C/A!, by merging rising factorials. But now the factorial estimate is asserted only for GOOD C, which splits the long rows. Thus

    A!/mu_C >= binom(A,L) >= (A/L)^L
             >= floor(m/2)^L >= m^(L/3).

The last holds for all m>=4, including odd m. Since H<=2m, L<=384m^2 and B<=384m^3. Hence

    K(2B)^q/gamma
     <=1024m (3*16*768*m^3)^q
      <2^(10+16q) m^(3q+1)
     <=m^(19q+11)<m^(20m)<=m^(L/3).

The reserved cap-one coordinates strictly absorb every rounding error. Their integrality follows from the original integer formal cut coefficients, exact integral bad-mask subtraction, and rounded integer cube/endpoint multipliers; H_(s,1) is a unit-triangular integer basis. Thus the good residual is a nonnegative integer sum, and all bad terms already had exact positive integer certificates. Specialize x=y=t and multiply by t. All shifts <=A and degree N, with no additional scaling.

## Reproduction and remaining scope
[Exact checker](../sims/ShortEndpointRibbon73.py) reconstructs the changed labelled matching identity by disabling the sole good edge, verifies exact bad-mask expansion and incoming debt budgets, checks the good rational reserve and actual integer residual on selected zero/positive endpoint profiles, and compares independent literal weak-map counts. It imports the earlier checker only for shared exact cut helpers and weak-map evaluation. The infinite theorem is analytic; the diagnostics are not an exhaustive profile classification. Short endpoints now cease to be an obstruction when sufficiently separated in scale. Consecutive short rows, genuinely dense comparable long chains below the stated minimum, and arbitrary nonribbon shapes remain open.
