# Six-spoke mixed boundary: exact exclusion for cut degree at least 17

Agent 36, 2026-12-13. Author-level analytic reduction and exact finite certificate, independent mathematical/reproducibility/priority review pending. Companion to Breen et al. Q1; no original-count change.

## Theorem

Under the exact locally uniform suppressed-kernel hypotheses of [A8](q1-subdivision-review-agent8.md) and [Critic](q1-articulation-critic.md), let v be a cut vertex of full degree d and S a nonmajority component of H-v with six incidences to v. Then d<=16. In particular, if d=16 the boundary degree multiset must be 333334 and its induced graph is edgeless; if d=15 the only possible multisets are 333334,333344,333444, again all edgeless; if d=14 the same holds with the two additional multisets 334444 and 344444. These are necessary patterns, not asserted realizations. Degrees 12–16 remain open here. The proof uses the prior [A32 direct all-cubic exclusion](q1-cubic-matching-finite-agent32.md) and [A83 high](q1-six-high-agent83.md)/[low](q1-six-low-agent83.md) results for the all-cubic case. All other boundary profiles, including all-quartic profiles, are included below. No bound on hidden order or multiplicities is assumed.

## Setting and preliminary inequalities

The kernel is loopless, with full degrees >=3, edge lengths ell=1 or 2, length-two edges requiring equal degrees, parallel edges of length two, m the sum of lengths, and resistance R_xy=1-1/d_x-1/d_y. Its weighted spanning-tree inclusion is p_xy=1/d_x+1/d_y-ell/m. The Critic theorem gives d>=12, all degrees in S strictly below d, six distinct label-one spokes, and m_S=6m/d including the spokes. Write A={1,...,6}, b_i=d_i, a=1/d, R_i=1-a-1/b_i, c_i=1/R_i, C=sum c_i, epsilon=1/m. Ground at v, discard other branches, let M be the grounded Laplacian and G=M^(-1). Write G_A for the six-by-six principal block and K for the interior Kron Laplacian on A, so G_A=(diag(c)+K)^(-1), G_A c=1 and g_i=G_ii=R_i(1-R_i-epsilon). Set h(b,r)=1/(1-1/b-1/r), phi(r)=1/r-1/r^2.

Short all vertices of S other than i together. The conductance from v to that group is C-c_i, and that from i is at most (b_i-1)h(b_i,3). With the direct spoke in parallel, the lower resistance bound and p_i=1-R_i-epsilon give

    a+1/b_i > 1/(C-c_i)+(2/3-1/b_i)/(b_i-1).

Indeed the right side is at most R_i p_i/(1-p_i)<1-R_i. Since C-c_i<=5/(2/3-a), this implies d(2b_i-7)<18(b_i-1). Any b_i>=4 therefore gives d<=53. The all-cubic case is handled separately by the prior results above.

For any vertex x in S, the Critic centered identity gives

    phi(d_x)-phi(d)=G_xx-2 sum_y mu_y G_yx
                   >= (1-12/d+6 epsilon)G_xx,

where mu_y is its incidence-label sum divided by 2m. The bound uses 0<=G_yx<=G_xx by the grounded maximum principle and sum_S mu=6/d-3/m. Extend c by zero on the hidden vertices. M1=c implies Gc=1, and by Cauchy-Schwarz G>=11^T/C in PSD order. Thus every full degree r in S satisfies the strict bound

    phi(r)>phi(d)+(1-12/d)/C.

For a hidden vertex z of degree r the centered rank-one inequality (Cauchy-Schwarz on the orthogonal complement of the constant mode) gives G_zz>=1/C+1/M_zz>=1/C+1/[r h(r,3)]. For a boundary vertex i the same inequality in the Kron matrix gives

    G_A - 11^T/C >= u_i u_i^T/[c_i+K_ii-c_i^2/C],
    u_i=e_i-(c_i/C)1.

Consequently g_i>1/C and

    K_ii > (1-c_i/C)^2/[R_i(1-R_i)-1/C] - c_i + c_i^2/C = kmin_i.

At fixed positive epsilon one instead requires the non-strict inequality using the actual g_i in the denominator, equivalently g_i>=1/C+(1-c_i/C)^2/(c_i+cap_i-c_i^2/C) for any cap_i>=K_ii.

A hidden stub from degree b to degree r contributes at most

    f(b,r)=h(b,r)-h(b,r)^2/[r h(r,3)]

to K_ii: Schur elimination subtracts W F^(-1) W^T, where F is the grounded hidden block. F^(-1) is entrywise nonnegative and its z diagonal is >=1/F_zz>=1/[r h(r,3)]. Multiple stubs to the same hidden vertex only strengthen this subtraction. For each direct boundary edge the diagonal contribution is exactly h(b_i,b_j). Thus if w_ij counts direct multiplicity and t_i=b_i-1-sum_j w_ij hidden incidences,

    cap_i=sum_j w_ij h(b_i,b_j)+t_i max_{3<=r<d} f(b_i,r).

All boundary profiles must satisfy the above inequalities; we first use the coarser cap (b_i-1)h(b_i,3).

## New direct mixed-degree and saturated-row identities

For a cubic boundary vertex i, [A32](q1-cubic-local-signatures-agent32.md) establishes its two internal neighbors j,z are distinct and, writing r=d_j, s=d_z, e and f their respective labels, R=2/3-a, T=2/3-1/r, V=2/3-1/s,

    G_jj=R(1-R-epsilon)+T(1-R-T)
         -epsilon T[1+e+R(e/T-f/V)].

If j is a boundary vertex, substitute its known spoke diagonal (1-a-1/r)(a+1/r-epsilon). Cancellation gives the following exact mixed-degree arithmetic identity (no uniformity assumption on j or z):

    mu=m/d = r[1/3+e(T+R)-RT f/V].

If both neighbors are direct the two equations with (r,e) and (s,f) interchanged must agree. If only one is direct, enumerate the possible full degree s of the other using the strict degree bound above, and f=1 or f=2 when s=3. Check its forced diagonal by the preceding hidden lower/upper interval. All feasible choices must have mu>0, d*mu=m and 6*mu=m_S integers, and 12*mu>=sum_i b_i+6 by counting full degree incidences. Thus a completed cubic row containing any direct edge has a finite exact set of possible m, possibly empty.

A second identity holds for any saturated boundary vertex i (all its b_i-1 internal incidences are direct). Let u_i=1/b_i, T_i=sum_j w_ij h(b_i,b_j)(u_i-u_j), L_i=sum_j w_ij ell_ij. For each direct pair, the exact resistance and spoke diagonals give

    h(b_i,b_j)(G_ii-G_ij)=u_i-(a-epsilon/2)h(b_i,b_j)(u_i-u_j)-ell_ij epsilon/2.

Substitution into the diagonal row equation M G=I yields

    a(1-T_i)=epsilon(1+L_i/2-T_i/2).

Hence T_i=1 is impossible, otherwise mu=(2+L_i-T_i)/[2(1-T_i)]. This determines m even for noncubic saturated rows.

## Enumeration and global shorting

The finite enumeration sorts b_i and assigns each of the 15 direct pairs a multiplicity not exceeding the remaining stub budgets. Unequal degrees allow only a single length-one edge; equal degrees allow a single edge of either length, or a parallel bundle of length two, except that a cubic boundary has distinct internal neighbors. Every actual graph appears up to degree-preserving permutation. In the row-by-row recursion, future vertices with equal degree and identical completed-row signatures are interchangeable: the lexicographically least full encoding has nondecreasing (3*multiplicity+label) along such interchangeable future vertices. At a partially specified row, an optimistic cap adds the largest remaining positive direct gains, counting at most the available stubs, so a failed strict kmin test cannot remove an actual graph. At each completed row intersect all finite m sets from the identities, test the actual diagonal inequality where m is determined. A proper connected direct component with no remaining hidden stub is impossible because S is connected. The length budget is m_S>=6+sum_direct w_ij ell_ij+sum_i t_i (equality if there is no hidden vertex). No hidden graph enumeration is performed at this stage.

For each completed canonical direct pattern, set s_i=t_i h(b_i,3), s0=sum s_i, and L_D the direct weighted Laplacian. Short *all* hidden vertices to one ungrounded common vertex and enlarge each residual conductance to h(b_i,3). Dirichlet energy minimization on a restricted set of voltages, with increased conductances, proves the upper response bound

    diag(c)+K <= diag(c)+L_D+diag(s)-s s^T/s0,

where the last two terms are zero when s0=0. Its exact rational inverse Q is a PSD lower bound on G_A. The diagonal inequalities g_i>=Q_ii and every direct edge's exact resistance >=Q_ii+Q_jj-2Q_ij impose an upper bound on epsilon, as does the length budget; reject if this bound is nonpositive. If m was determined by a row, test each allowed epsilon exactly. Otherwise divide the entire closed interval from zero to the upper bound into eight rational subintervals (retaining zero for a sound relaxation). For each direct pair, PSD gives

    |(G_A-Q)_ij|^2 <= (g_i-Q_ii)(g_j-Q_jj).

The offdiagonal is affine in epsilon, with the direct resistance determining it. On a subinterval use the exact minimum absolute value on the left and the exact product of maximum diagonal differences (at the left endpoint) on the right. Reject a subinterval only if a necessary inequality fails; reject the pattern only if every interval fails. All computations, including inversion, are fractions, no numerical tolerances or heuristic exclusions.

## Exact replay

From the repository root, run

    python3 problems/nonbacktracking-stationary-hitting/sims/q1_six_mixed36/short.py $(seq 12 53)

The author replay (Python standard-library Fraction, no third-party packages) gives the following canonical pattern counts before and after the global shorting gate:

    d       before   after
    12       1259      93
    13        455      23
    14        234       5
    15        105       3
    16         73       1
    17         28       0
    18         13       0
    19          5       0
    20          1       0
    21..53      0       0   (each)

All survivors for d=14..16 have no direct edges; their degree multisets are listed in the theorem. Residuals for d=12,13 include direct edges and degrees 5; these are not claimed realizable. The exact enumeration closes the mixed six-spoke case for every d>=17 without any hidden-order cutoff. Combining A83's all-cubic result proves the theorem. The new mixed cubic-row and arbitrary saturated-row identities also apply to other separator sizes (with the appropriate branch budget). Further work should use first hidden layer incidence and covariance constraints for the remaining low-degree cases. No end-to-end Lean claim, independent review or external novelty clearance is made by this checkpoint.
