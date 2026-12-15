# D=8 high-cut final cores: arbitrary nested series classes completely covered

Agent 57, 2026-12-15. **Author-level complete high-cut final-core subclass**, including arbitrary two-edge-cut classes and all virtual metric lengths. Independent graph-proof review, certificate replay and scoped novelty remain pending. This does not claim the unrestricted fixed-eight coefficient, nor a new original verified solution.

## 1. Theorem and exact reduction

Let B be any finite simple Eulerian biconnected noncycle block of degrees 2,4,6,8, with a permitted entrance of degree 2,4 or 6. Suppress its degree-two paths; recursively split all nontrivial series classes as in [A82](metric-reserves-agent82.md), Section 3, obtaining a tree of final loopless 4-edge-connected metric cores and class nodes. Suppose **every final core has every nonsingleton cut of size at least eight**, counting multiplicities. Then

    Jcross(B,entrance) <= sum_(v in B) h_deg(v)-R,

with the rebalanced potentials h2=2/3, h_d=A-(8-d)M/2 for d=4,6,8, A=1674427/8769900, M=-4172173/26309700, R=21711973/26309700 of [A117](even-cap8-bead-agent117.md).

No bound on graph order, number or depth of two-cut classes, original path lengths or real virtual lengths is assumed. The unsplit case is the [prior integral high-cut theorem](degree-eight-highcut-metric-agent57.md) and its unit predecessor. For split trees the new proof combines the [direct series compensation and oriented-leaf estimate](degree-eight-series-compensation-agent57.md) with the bead correction of A117 and the finite local bridge below. The **remaining unrestricted obligation is 4/6-edge nonsingleton cuts inside final 4-edge-connected cores**, not series-class compensation in the high-cut lane.

For core i write n_i branch vertices, m_i edges, metric length L_i, score Q_i as defined by A82, and p_i virtual and q_i original nonunit paths; s_i=p_i+q_i. Let
    E_i=3 sum_(branch v) h_deg(v)+2(L_i-m_i)-3Q_i-3R.
Every class of k edges and total resistance circumference T produces exact penalty (k-1)(3-3R-1/T) in the sum of E_i, by A82's metric score split identity. The original Jcross margin is at least the sum of E_i minus these penalties, plus the threefold actual star-contraction losses on canonical beads (all other star losses nonnegative).

Write tau=2/9, D0=41/108, B0=1-tau, beta_d=1-2/d, rho_d=(d+4)/(7d-8). For a virtual length v_i=T-r_i with leverage w_i=r_i/T and minimum terminal degree d_i, the class charge is
    C_i=D(v_i,w_i,d_i)-D0+eps_d,
    D(l,w,d)=B0*(1-w)-(1-w)^2/l+(l-1)*beta_d*w,
    eps_4=22/1000, eps_6=25/1000, eps_8=30/1000.

The local theorem proved in Sections 3--6 is that **every nonbead final high-cut core with p>=1 has E_i >= sum of its C_i**, in fact strictly. In bounding this adjusted margin it suffices to replace the original nonunit reserves by D0 and each virtual reserve by D0-eps_d. We use D0-3/100 for all s paths unless s=1 (then the sole nonunit is virtual, and d is fixed by its endpoint-degree incidences). The original integral reserves remain valid; this relaxation only reduces them.

## 2. Bead-inclusive compensation for every class

For any class with no beads, the uniform eps=1/100 charge of the direct series theorem already pays the exact penalty. Enlarging eps only helps. A canonical bead is n=9, all degrees eight, with p=1,q=0: its unit graph is K9 minus the terminal pair, and its sole virtual edge replaces that pair. It is not a root-bearing core because all its vertices have degree eight. Its terminal resistance is r0=2/7. It has exactly one virtual incidence, so all beads are leaves of the incidence tree.

For a bead use the uniform eps=1/100 nominal charge C0 and the actual A117 star loss. Put A0=23/18 and w=r0/T. A117 gives the exact bead forest reserve
    R_bead(w)=11388337/26309700-(145/126)w-w^2/14
and threefold star loss at least 135/(791T)+7/558. The reserve identity (A82 section 4, with A0 for degree eight) gives the bead's E as
    E=3-A0-3R+R_bead(w)+D_old(v,w),
    D_old=(1-tau)(1-w)-(1-w)^2/v+(v-1)w/2.
Subtract the nominal C0, add the star loss, and substitute v=T-r0. The resulting bead adjusted gap is bounded below by
    H(T)= -2738417/276251850 -6607/(99666T) -2/(343T^2).
It increases with T and exceeds -1/25 at T>=5/2. This loss uses only bead targets and is valid for their actual exterior network and original entrance, as proved in A117; losses on distinct beads add.

For k>=3 the uniform nominal charge has class margin at least
    (k-1)*(B0-c+3/16)-k*(D0-1/100)+(5/7)*(B0-4/(5k)), c=3-3R.
By the direct series theorem this exceeds 3/25 at k=3 and its increasing linear slope exceeds 1/25. Thus it exceeds k/25 for all k>=3 and pays every possible bead loss H, even if all k pieces are beads. For k=2 with exactly one bead, add H(T) to the nominal class margin and increase the other incidence epsilon to eps_d. The nominal margin is increasing in the nonbead terminal resistance r>=rho_d by the direct theorem; H also increases with T. With r=rho_d fixed, the nominal margin and H increase in L>=2. At the endpoint L=2,r=rho_d the exact three margins, for d=4,6,8 respectively, are
    21717328327/98510225773500,
    755040425299/1681211456573400,
    9149219311/22480310010150.
All are positive. If k=2 has two beads, the entire incidence tree consists of these beads and that class. The root must lie on an original class path, so total original length L>=3; A117 Section 4 gives a strict positive rootless margin for every such length. This exhausts all class types. Consequently the nonbead local theorem proves the claimed global Jcross bound for arbitrary nested classes.

## 3. Local infinite tail and profile relaxation

Use the metric score and unit/nonunit reserves of the integral high-cut theorem, now allowing real virtual lengths >=9/4. The direct series theorem proves D(l,w,d)>=D0 for all real l>=2. After charging, the local score upper bound, with N=n-1, m=2a+3b+4z, is
    (1+tau)N-tau*m+F_cut-sum_unit (w-tau)(1-w)-(D0-eps)*s,
where F_cut=E sum_(e in T)2/c_e. For s=1 use the actual eps_d, else eps=3/100. Compare to target=3((a+b+z)A-M(2a+b)-R). All other graph reductions are exactly those of the prior integral theorem (marked cut packing, neighborhood reserve H, transfer-current leaf probability, Foster trace, linear chord minimization). For n>=11 the oriented-tail slopes g_d,C0,S of the direct theorem give the sufficient condition
    g4*a+g6*b+g8*z+C0+(S-3/100)*s>0.
All coefficients except C0 are positive. This covers all unbounded profiles. For n<=10, the coarse forest bound N/2 and D0-3/100 reserve cover any target strictly exceeding (3/2+tau)N-tau*m-(D0-3/100)*s. The rest are exactly the finite histograms enumerated by the script. Since every final core in a nontrivial split tree has p>=1, s>=1.

For each remaining profile enumerate the unit-edge type counts and nonunit incidence counts as in the earlier integral checker, adding the necessary condition i_d<=n_d*s (one incidence of any nonloop edge at a given vertex). For unit edges of degree types d,e put j_d=max possible nonunit incidence at one degree-d vertex=min(s,d,i_d). After removing all s nonunits, every cut separating the unit endpoints has size >=min(d-j_d,e-j_e,8-s) because any nonsingleton cut lost at most s edges. Delete the tested unit edge and apply the prior simple-unit acyclic-flow bound U(n,p) with p=min(d-j_d,e-j_e,8-s)-1. If p<=0 use 1. This strengthens the uniform d-1-s bound.

A second upper lever bound comes from the complement of the unit graph. Its maximum degree is <=Delta=max_(d present)(n-1-d+j_d). On the zero-sum subspace the unit graph Laplacian is nI-L_comp, with spectrum of L_comp in [0,2Delta]. If gap=n-2Delta>0, the scalar inequality 1/(n-x)<=1/n+x/(n*gap) gives
    R_unit(u,v)<=2/n+(k_u+k_v+2*1_(uv absent))/(n*gap),
where k_u,k_v are actual complement degrees. For a tested unit edge the absent term is zero and k_u+k_v<=2(n-1)-d-e+min(j_d+j_e,i_d+i_e for d!=e, or i_d for d=e). For a nonunit edge's alternative resistance use the safe upper 2/n+(2Delta+2)/(n*gap); even if another nonunit is deleted this remains a valid upper from the unit-only subgraph. Take the smaller of these and the prior U bounds. For all nonunits use total trace interval [0,s*Umax] and the uniform charged reserve, not the original affine D(w) minorants (those would overcount class payments).

The oriented-leaf gain from the direct theorem is applied for each forest baseline beta=2/B, B=10,12,14,16,18. Use baseline C=9/40 (or tau for n<=10) at ordinary non-twin endpoints and ell(d,8) at deficient endpoints; true twins at n>=11 have tau. The exact unit secant theta is the minimum over degrees present of (2/d-beta)[phi_d(d*l_d)-phi_d(d*l_d+1)], phi_d(x)=((d-x)/(d-1))^(d-1). The total orientation load lower bound is
    max(0,N-sum_(types) m_de*max(l_d,l_e)-sum_d i_d/d).
The earlier improvement on clean ordinary vertices from deficient neighbors is also valid, but the two improvements may overlap, so use their maximum rather than sum. The linear Foster allocation and qmass/qlam bounds of the earlier integral proof are otherwise unchanged. The score certificate is entirely rational.

## 4. New endpoint-token packing and exact quotient-chain resource DP

In the marked quotient proof one need not mark both endpoints of a nonunit. Assign one token to either endpoint of each nonunit path, and one token to each degree-deficient vertex. Count multiplicity when tokens coincide. For any vertex subset X the number of internal nonunits is at most the number of its path tokens, so a subset with no tokens has the full unit simplicity cut lower bound. A small leaf (mass 2..7) must have at least two tokens: one deficit vertex costs at most four, or one internal nonunit at most two, and s_mass*(9-s_mass)>=14. The old skeleton argument 13q8<=6n-69+21E+6Delta_leaf therefore gives
    13q8<=6n-69+21(a+b+s), for q8>0.
Combine with the previous endpoint-mark bound using a+b+d8; use the smaller. This is a genuine improvement for sparse nonunit profiles.

The sharper finite chain relaxation uses defect units of size two: assign 2 units to each degree-four vertex, 1 to each degree-six vertex, and 1 to one endpoint of every nonunit path. Total budget D=2a+b+s. For every set X, its cut is >=|X|(9-|X|)-2*units(X). In the quotient tree of selected nonsingleton eight-edge fundamental cuts, each leaf block has mass >=2 and must satisfy mass*(9-mass)-2*units<=8. A chain of quotient-degree-two blocks has every contiguous segment's boundary <=16, so every contiguous segment of total mass t and defect budget j must satisfy
    t(9-t)-2j<=16.
Only masses 3,4,5,6 can violate this inequality; thus a DP appending positive-mass blocks need only retain the suffix of total mass at most six. For each exact mass and defect budget obtain the maximum chain block count, allowing empty chains. Pack L leaves by their minimum admissible masses, B branch blocks by the safe minimum one each, and P=L+B-1 chains, with L>=2 and 0<=B<=L-2, total mass <=n and budget <=D. The maximum possible number of blocks minus one bounds q8. Resource units may split freely (a relaxation). When s=1, precisely one deficient vertex exists and is incident to the nonunit edge, assign its path token there: all D units then occupy the same vertex. Impose the stronger rule that the entire budget may only appear in one block. The DP implements this rule with whole=True. No actual quotient is excluded. Combine this q8 bound with the previous qmass, marked, and laminar bounds; for higher thresholds use the earlier qlam recurrence.

Stage 1 covers 3,643 histograms, 55,959 incidence/type tuples, with 71 infeasible histograms and 86 residuals. The smallest positive exact margin is 310626838551900520741999871/360348376524022643097600000000. Stage 2 applies the new chain DP and all five forest baselines to the residual tuples. Only the following ten profiles remain:
    (a,b,z,s)=(0,0,9,1),(0,0,10,1),(0,1,9,1),(0,0,11,1),
                (1,0,z,1), z=23,24,25,26,27,28.
The smallest positive Stage 2 margin (among remaining feasible processed profiles) is 4161295528892518943/33316218616499804916000. The residuals are an exhaustive scalar relaxation, not a census of graphs.

## 5. All real lengths in the eight n>=11 or deficient residual profiles

All residuals have exactly one virtual nonunit edge and at most one deficient vertex. Label its distinct endpoints and the deficient vertex if any (at most three special vertices). Enumerate every binary unit adjacency among the special vertices. Their remaining unit degrees determine their counts of unit edges to the clean ordinary group; the group's total unit degree determines its internal edge count. Require nonnegative counts, simple capacities and agreement with the preceding edge-type tuple. This enumerates every possible flagged type without requiring graph realization.

Partition its conductance g=1/v into 32 closed rational intervals covering [0,4/9]. Zero is merely a limit; all genuine lengths are finite. On [glo,ghi], replace conductance by ghi for a lower leverage bound. For a unit edge with endpoint degrees d,e and nonunit flags j,k in {0,1}, total conductances are a=d-j+j*ghi, b=e-k+k*ghi. Direct conductance c=1+ghi if the two virtual terminals are unit-adjacent, else 1. Short all other branch vertices to get the lower bound
    w>=1/[c+(a-c)(b-c)/(a+b-2c)],
with zero second term if denominator zero. Take also the old ell(d,e) floor, and C on dirty-clean ordinary unit edges for n>=11 (they cannot be true twins, since only the dirty vertex is adjacent to a nonunit interior vertex). Virtual leverage is >=rho_d*glo/(1+rho_d*glo).

For unit upper bounds use the improved unit-only cut floor with exact flags. Also, if glo>0, use p=min(d,e)-1 edge-disjoint alternative paths in the full kernel. The acyclic flow bound on branch-edge count is L(n,p)+1: compared to the simple unit graph block argument there is at most one extra parallel edge in one block. Its total weighted path cost is at most L(n,p)+1/glo, since replacing that extra edge length one by v adds at most 1/glo-1. Equal flow gives upper w<=W/(W+p^2) for W=L(n,p)+1/glo. Take the smaller upper, also the complement spectral upper when gap>0 using actual flags. For the virtual edge the alternative unit resistance is <=L(n,dmin-1)/(dmin-1)^2 (or the spectral bound). Its leverage is at most rmax*ghi/(1+rmax*ghi). This includes arbitrarily large lengths in the first interval.

Leaf bounds use each special vertex's actual sum of improved lower edge floors (including the virtual lower floor), clamped below by one. For the clean ordinary group, use the old twin baseline (all twins among clean vertices), then subtract derivative times total strengthened floors from the special neighbors; the derivative lower bound is max(0,31/35-shift/7)^6 for n>=11, or max(0,8/9-shift/7)^6 for n<=10, where shift is the sum of excess floors over C (or tau) across the at most three special neighbor types. This follows by the same integration argument as the old clean-star bound. The oriented gain can now be added, since the orientation endpoint baselines include those very strengthened floors. For clean vertices, their maximal starting trace is <=8*C+shift (or 8*tau+shift); for special vertices it is their exact lower trace clamped at one. Use the minimum unit secant theta over these baselines (zero if a unit increment would exceed degree). The total load lower bound subtracts the sum of all chosen common floors, using C for clean-clean edges, and deficits (1-l_v)_+ only at special vertices. Thus no gain is counted twice.

For unit reserve linear minimization use individual flagged-type chords. For clean-clean edges retain the aggregate neighborhood lower H_clean=max(0,H-d7*(m88-m_clean)), since d_j<=d7 on other ordinary unit edges. Independently use a second relaxation lumping all ordinary unit edges with H, the maximum upper U and summed typewise trace interval. Both reserve minima are valid, so use their maximum. Use the constant charged virtual reserve, not an affine original nonunit reserve.

For each interval and flagged type test all five forest baselines. This exact Fraction stage closes the eight residual profiles other than n=9,10 all-ordinary. There are 64 interval/type checks per profile, 512 total. The smallest positive margin is approximately 0.00617 (n=11 all ordinary); this decimal is descriptive only, the code tests exact positivity.

## 6. The last two orders, exactly for every virtual length

At n=9 all-ordinary s=1 the unit complement is the single terminal pair, hence this is exactly the canonical bead already paid in Section 2.

At n=10 all-ordinary s=1, the unit complement degrees are 2 at both terminals, 1 elsewhere. If the terminals are adjacent in the complement, it consists of their length-three path plus a matching. Otherwise they are centers of two disjoint length-two paths plus a matching. These are the only two isomorphism types, as all other vertices have complement degree one.

Ground terminal 1, invert the unit graph Laplacian P exactly over rationals, set q=P e_0 and r=P_00. Adding virtual conductance g gives U=P-t q q^T by rank-one inversion, t=g/(1+gr). The range is 0<=t<=(4/9)/(1+4r/9). Unit leverages and grounded diagonal entries are affine in t; virtual w=rt, virtual effective resistance r_eff=r(1-w). The metric gradient energy equals sum_unit(U_uu-U_vv)^2+r^2*t*(1-rt). The integrated resistance derivative formula of A82 gives
    3Q=(3/2)(L-2g_cycle)+sum x_e^2/l_e+(3/2)grad+(1/2)sum l_e*x_e^2.
After subtracting the class charge, combine the terms on the virtual edge using l*w=r_eff. The resulting adjusted gap is the quadratic polynomial in t
    E_adj=target-2m+3g_cycle
       +sum_unit[1/2-(3/2)(1-w_e)^2]-(3/2)grad
       +(1/4-w/2)*r_eff+(3/4+B0)*w-B0+D0-eps_8.
Evaluate at 0,1,2 algebraically to recover its coefficients. On the given t interval its three degree-two Bernstein coefficients are, for the complement-adjacent case,
    10758181933/78297667200,
    1590670981/17680118400,
    166182941/3992284800;
and for the other case,
    1535027/11881800,
    40508149/463390200,
    16884679711/379516573800.
Every coefficient is strictly positive, proving positivity on the entire real interval. No length cutoff, tolerance or graph sampling is used. This finishes the local theorem and, by Section 2, the global high-cut final-core theorem.

## Reproducibility and status

[Exact Python certificate](../sims/nb_cap8_highcut_series_complete_agent57.py), Python stdlib only, imports the prior mixed and metric checker constants and exact profile primitives. It checks the three one-bead class endpoints, all finite profile stages, 512 real-interval/type cases and the two exact Bernstein polynomials. Local exact replay PASS using a local transcription of the inherited primitives. Push-only CI replays the repository versions separately. Analytic graph/metric proofs and inherited star identities still require independent review; this is not end-to-end Lean formalization. The new proof eliminates the high-cut virtual-core bridge and canonical-bead debt noted in the direct-series manuscript. Low nonsingleton four/six-cut final cores remain to be solved. No original verified count change.
