# Unrestricted capped-petal sharpness in every even degree 82 through 998

Agent 59, issue #4444, 2026-12-12. **Complete author-level companion candidate.** Independent mathematical, reproducibility and scoped novelty reviews pending. No new original-problem count.

For every even integer 82<=d<=998, the exact unrestricted asymptotic coefficient on connected simple d-regular graphs is

    lim_(n->infinity) max_G d Delta(G)/n = d*c(d),
    Delta=K_hit-K_tr,
    c(d)=(2/3-1/d+A_d(d-2))/(d+2),
    A_d(b)=z(z-1)/(d*b*(d+1)*(1+d*lambda))
           +z/((z+1)*(1+(b-1)*lambda))
           +b*(b-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)),
    z=d+1-b, lambda=(d-1)/(d-2).

The finite upper is Delta(G)<=c(d)(n+1)+4 sqrt(2n)+2/d. Combined with the previous all-order d>=1000 theorem and A82's degree 34--80 range, this covers every even d>=34. The individual d=20,22,24,26,28,30,32 candidates cover every even d>=20. The d=16 candidate is separate; d=18 and smaller even degrees are not resolved by this manuscript.

## 1. Dependencies and sufficient local tests

We use [A82's exact variational theorem](even-cap-variational-agent82.md), blob 6872a95f0d964fd3871de3f28c718e314a7a5028, [A70 metric split](even-cap28-metric-dual-agent70.md), 17dcf327d03eabf4d27b6ff149426ec0c6fc7e6c, [A70 balanced reserve](even-cap28-balanced-frontier-agent70.md), 838a4f561d755dd59b22ba17cfb35efdc971ee16, [A70 spectral cancellation and compensated beads](even-cap28-complete-agent70.md), a63bb2c42d4249239dc40e7064ce1156ba316555, [A59 dimension-free quotient estimate and incidence tree](even-cap-eventual-agent59.md), 23c7f8fc9b6217c2247cf39ddab2f0318f1244b6, [A82 finite-mass cut/chain packing](even-cap22-complete-agent82.md), 3603d0b325eee37205386f12016fc36f06bb4e16, [A82 effective threshold and tree comparison](even-cap-effective-agent82.md), 21adb71323f826e277ea05c76cb8d1d353f45e73, [A59 direct flow/adaptive deletion](even-cap-effective10000-agent59.md), 205bdc4af63c04f53c55156e9ca6e298d77869a8, and [A59 per-eigenvalue trace and degree-sensitive loss](even-cap-effective1000-agent59.md), 03161f42cf761100f6b86eb8b41ecccf46e170e9. These are explicit analytic dependencies, not independent reviews. The new method is a **marked entrance and convex mixture of degree-additive quotient/spectral bounds**, using a profile-specific spectral parameter and exact low-degree deletion partition. It does not enumerate degree histograms or graph topologies, and is substantially faster per degree than the previous deficit DP.

Set m=d/2, M0_0=0, M0_j=max(A_d(2j)-(d+1)c,j*(A_d(2)-(d+1)c)), L=M0_(m-1)/(m-1), M_j=max(M0_j,jL-eps), M_0=0. Set h_b=1/d+c-M_((d-b)/2) and R_b=h_b-M_(b/2) for b<d. For each d the exact checker chooses the greatest epsilon on the grid 0,1/1000,...,100/1000 satisfying the two strict root-budget inequalities below. The checker verifies M0_(m-1)=c-2/3+1/d, monotonicity of M0_j/j, and M0_j<=jL. Thus M0 is superadditive, and the linear floor preserves superadditivity: two old branches use M0; mixed branches use M0_j<=jL; two linear branches pay epsilon twice. Also h_2=2/3 and the exact cycle lower bound <=M_1<=c. Minimal caps and cycles are paid by the variational theorem.

Use w0=2/(d+1), A0=3/2-w0, gamma=1/2-w0, a=2/d, alpha=(1-a)/2, sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)), and sigp=sigma-2/d. Let C4(b)=3/2+w0*(1-b/2), s_b=3h_b-C4(b). The exact class endpoint checks are sigma<=alpha+a and sigma+1/(2*(1+a)^2)<=2*(alpha+a). The canonical bead rank-one formula gives reserve at zero conductance >alpha, and deficit coefficient

    kappa=2/(d-1)*((d-3)*(3d+5)/(2*(d-1)*(d+1))
              +(2/(d-1))/(4*(d-1)*(1+a))).

The checker verifies kappa/(1+a)<1/(6*(1+a)^2), kappa/(2*(1+a))<2/d and the root budgets

    3-A0+alpha+sigma-2/d > 3 max R_b,
    3-A0+alpha+sigma-4/d > 3 R_2.

Thus the compensated class-tree reduction of the previous proofs applies. For a final loopless 4-edge-connected metric core of order t>=2 and even branch degrees b in [4,d], let p be virtual paths (length at least 2+a), q original nonunit paths (integer length at least 2), and s=p+q. All other paths are original simple unit edges. The core reserve is

    R4=sum_v s_b+sum_original phi_e+E_T sum_(e in T) l_e*(1/2-2/c_e(T)),
    phi_e=A0*(1-w_e)-1/2-(1-w_e)^2/l_e+l_e*w_e/2,
    w_e=R_eff(e)/l_e.

Here T is weighted UST and c_e(T) counts paths across the fundamental cut. Original chords are nonnegative, nonunit originals pay gamma, and the original core forest contribution is nonnegative. It suffices to prove

    p=0: R4>=req_b:=3R_b-(3-A0) at a marked entrance b<d;
    p>=1, not a canonical bead: R4>=alpha-sigp*(p-1).         (T)

A marked degree-two entrance lies on an original nonunit path, hence q>=1. A branch entrance has b=4,6,...,d-2.

## 2. Exact quotient reduction and finite profile domain

Use B=2d-2, beta=2/B, zeta=1/2-beta and f(v)=v(d+1-v). For K=4,6,...,B-2 use the dimension-free quotient weights rho_K,C_K,chi_K of A59 Section 4, with e_K=cutFloor(K)-w0 if K<d, zero otherwise; delta_K=e_K-e_(K+2), W_K=2/K-2/(K+2), ak_K=W_K-delta_K. Let X(j)=sum chi_K(j), R=sum rho_K, D(t)=sum min(rho_K*t,C_K). Each chi is a max of at most three capped linear terms, plus one capped linear term at K=d-2. The exact low, middle and high threshold hypotheses are checked by the code. Each slope maximization of a linear numerator over f(v)-K or f(v)-2K is attained at one of the endpoints of its prescribed interval: the denominator is positive concave, numerator nonnegative affine, so the ratio is bounded by the max endpoint ratio by linear interpolation. Thus endpoint calculation is exact, not sampling.

Write

    leaf_b(k)=(2/b-beta)*((b-mu)/(b-1))^(b-1),
    mu=max(1,(b-k)*(b+d-2)/(db-1)),
    H_b=3h_b-(C4(b)-zeta)-leaf_b(0)-X(d-b),
    Loss(t)=Rt-D(t)=sum_K max(rho_K*t-C_K,0).

The inherited quotient theorem gives

    R4>=sum_v H_b-Loss(t)-zeta+eta*q-V*p.              (Q)

For incidence costs we use an exact upper bound inc for every (leaf_b(k)-leaf_b(0)+X(d-b+k)-X(d-b))/k, k>=1. The leaf derivative with respect to mu has magnitude <=2/b-beta, and the decrease of mu divided by k is at most min((b+d-2)/(db-1),(b-1)^2/(db-1)). For X, telescope the successive upper-minus-lower grid differences XU[j+1]-XL[j], j=0,...,d-1. Set V=e_4+2inc, eta=min(gamma-e_4,1/2)-2inc. The code checks eta>0 and sigp>V. In the all-full one-virtual family one can use the stronger Vfull=e_4+2*(leaf_d(1)-leaf_d(0)+X(1)) because there are exactly two incidences.

All scalars used for pruning are lower or upper rational enclosures on the integer scale S=10^10. In particular use lower H values (by subtracting upper X and rounding down) and upper Loss from upper rho and lower C, and set Q(t)=t*H_d-Loss(t)-zeta, all with directed bounds. This function is increasing: each slope of Loss is at most the sum of the upper rho and the checker verifies H_d strictly greater than that sum. Define g_b=H_b-H_d for b<d using the **same lower H values** at every vertex, and g=min g_b>0. Subtracting these rounded H values is safe since the resulting sum equals the sum of the individual lower bounds. Then (Q) is at least Q(t)+r*g+eta*q-V*p, where r is the number of deficient (nonfull) vertices. Every t>=tmax is settled by Q(t)>=max(max req_b,alpha+V), with the exact rounded version of this inequality; tmax is found below 5d. This holds for all larger orders by monotonicity, not an assumed cutoff.

For t>=2, (T) can fail only when

    r*g+eta*q+(sigp-V)*p
       < max(max req_b,alpha+sigp)-Q(2),

where for p=0 the last summand is zero. Using lower coefficients and an upper right side gives finite integer upper bounds rmax,pmax,qmax (all <=20 in the checker). These are valid simultaneously for all orders and lengths. If r=t (no full vertex), check t<=rmax, p<=pmax, use Q with q dropped, or use the independent chord reserve

    R4>=sum_v (s_b+gamma*max(0,b-t+1)/2)-gamma*p,

because 2(q+p)>=sum_v max(0,b-t+1). The minimum over all allowed nonfull b multiplied by t is valid; the single requirement is bounded by max req_b. No histogram is needed.

For a full vertex we have t>=d+1-s. With F the set of full vertices, f=|F|=t-r, the total full-degree nonunit incidences is <=2s, giving necessary f*max(0,d+1-t)<=2s. Also every deficient vertex b is at least

    max(4, f-f*max(0,t-d-1)-2s).

Indeed at most f*max(0,t-d-1)+2s pairs from a full vertex to another vertex can be missing unit edges, so at least the displayed number of full neighbors remain at each exception. These are necessary conditions only; the relaxation intentionally includes impossible graphs.

The remaining abstract variables are t,r,p,q and entrance type. For a marked branch use the stronger Q lower margin

    Q(t)+eta*q-V*p+(r-1)*g+min_(4<=b<d)(g_b-req_b),

rather than the maximum req bound. For a degree-two entrance use req_2, for split cores use the second line of (T). This marked cancellation is the first major reduction. Exact monotonicity prunes larger orders in each profile. All residual profiles below are checked without knowing any actual degree histogram.

## 3. Dense-bulk trace estimate with a free parameter

Consider a residual with full set F, f=t-r, s=p+q. Let L_F be the Laplacian of the simple unit graph induced on F. Every unit degree D_v in F is >=Dmin=d-r-s, and <=d. The complement bound gives gap >=G=2d+2-t-r-2s. Each exceptional vertex b has at least a_b=b-(r-1)-s unit neighbors in F. These count bounds are elementary: at most r-1 other exceptions and s nonunit edges can consume its degree. A positive G guarantees connectedness of F.

Optionally delete exactly the z deficient vertices with degree <bcut, keeping k=r-z exceptions. Call the induced metric graph H; its vertex credits h_b remain assigned from the original degree, while C4 uses its induced degree. Only choose spectral parameters for which every possible retained a_b>0. For an integer j>1 use

    (x-y)^2 >= (1-1/j)*x^2-(j-1)*y^2.

Parameterize mean-zero vectors on H by mean-zero bulk coordinates and the k exception coordinates relative to the bulk mean, then center the full vector. Its norm is no larger than the uncentered coordinate norm, and its quadratic energy is at least that of L_F-k(j-1)I on the mean-zero bulk, direct-summed with diag((1-1/j)*a_b) on exceptions. For ell=G-k(j-1)>0, Courant-Fischer therefore gives an eigenvalue-wise lower bound from that direct sum. This is a generalization of the fixed j=2 bound in A59's threshold-1000 proof.

Put v=k(j-1) and M=min(f(r+s),r*d+2s). The full unit degree deficits m_i=d-D_i satisfy sum m_i<=M and 0<=m_i<=r+s. For the f-1 positive bulk eigenvalues lambda_i,

    sum(lambda_i-d)=d-sum m_i,
    sum(lambda_i-d)^2=d(f-d)+sum(m_i^2-m_i).

Consequently for shifted eigenvalues lambda_i-v, the sum of squared deviations from d is at most

    Var=max(0,d(f-d)+(r+s-1)M+2v(M-d)+v^2(f-1)).

For r+s=0, M=0 so this remains valid. The inverse-square identity with lower gap ell yields

    Ubulk=(f-1)/d^2+2*(M-d+v(f-1))/d^3
              +Var*(2ell+d)/(d^3 ell^2),

and hence tr(P_H^2)<=Ubulk+sum_retained 1/((1-1/j)*a_b)^2. Here P_H is the weighted metric Laplacian pseudoinverse. All nonunit conductances can only improve the comparison.

For the reciprocal unit degree sum Hsum=sum 1/(unitdeg_H+1), each full vertex loses at most z+s unit incidences and their total is <=sum_deleted b+2s. Let Den=(d+1)*(d+1-z-s)>0. Then

    Hsum<=f/(d+1)+(sum_deleted b+2s)/Den
           +sum_retained 1/(a_b+1).

The inherited exact spectral reserve (A59 Section 6) is

    R4(H)>=3 sum h_b-(3-A0)-3(Hsum+tr(P_H^2))+q_high/2
       +sum_virtual (1-w_e)*(w0+(l_e-3)*w_e/2).

Each virtual adjustment >=-R_H(e)/4. For full vertices the pseudoinverse diagonal has the direct neighbor-injection bound

    P_F(v,v)<=1/D_v+(1/G)*(1/D_v-1/f)<=P0:=1/Dmin+(1/G)*(1/Dmin-1/f).

The cross term in the decomposition e_v-uniform(F)=L_F e_v/D_v+neighbor_uniform-uniform(F) is nonpositive. Thus pair resistances in F <=4P0. A feasible flow over unit edges from exceptional endpoints to F, followed by a bulk flow between the probability distributions, gives

    R_H(i,j)<=1/a_i+1/a_j+4P0, with 1/a_i=0 on F.

Use the common spectral base

    Sbase=3f*h_d-(3-A0)-3*(f/(d+1)+2s/Den+Ubulk).

With no deletion (z=0), the preceding bounds directly prove

    R4 >= Sbase+q/2-p*P0
          +sum_exceptions [3h_b-3/(a_b+1)-3/((1-1/j)*a_b)^2-p/(4a_b)].   (S0)

The p/(4a_b) bound assigns at most p virtual incidences to any one vertex.

## 4. Degree-sensitive deletion bound

For z>0 put amin=min a_b over the retained degree bin (take d when k=0). Denote by Z the deleted vertices. For a rational tau>0 the feasible-flow diagonal argument of the threshold-10000 proof gives

    E=k^2/(G*f^2*amin), O=k/(f^2*amin), A=(1+1/tau)*E+O,
    dfull=(1+tau)*P0+A, di=1+(1+tau)/G+d*A,
    (P_H)_vv<=dfull on F, (P_H)_ii<=di/a_i otherwise.

For completeness, route exceptional sinks of mass 1/|H| over their uniform unit neighbor flows and the source similarly when exceptional. Their additional centered injection into F has squared norm <=k^2/(f^2 amin). Its bulk energy is bounded by E, and the exceptional sink-edge energy by O. Apply (u+v)^T P_F(u+v)<=(1+tau)u^T P_Fu+(1+1/tau)v^T P_Fv to the remaining bulk flow, and charge source-edge energy <=1/a_i. Since a_i<=d, this proves the displayed diagonals. The edge sets of these flows are disjoint.

The transfer-current trace and Schur complement give the leverage loss delta<=tr(P_H D_cross). Let c_i count nonunit paths from retained exception i to Z. Then

    delta <= dfull*sum_Z b + di*sum_retained (z+c_i)/a_i.

The tree comparison in A82/A59 applies with a profile-specific constant. A cut splitting F has at least Cmin=min(Dmin,floor(f/2)*(Dmin+1-floor(f/2))) unit edges, by concavity of x*(Dmin+1-x) over smaller shore sizes. Only use Cmin>0. On the good event the UST restriction to H is connected, has exactly the weighted UST law of H, and fundamental cuts in G are no smaller. Bad-event probability <=delta (the mean missing tree edge count). Its unit correction over cuts splitting F is <=2(t-1)/Cmin. At most r other retained tree edges can fail to split F (the subtree connecting F has at least f-1 edges); each such cut has at least amin unit edges from an exception to F. Original chord loss is <=2delta plus half the sum of retained nonunit resistances. The forest baseline loss is <=delta/2 plus the same half sum. The entire expected retained nonunit cut correction is <=2 times that sum. Discarded original chords pay gamma*q_low and discarded forest terms are nonnegative. Thus, writing

    L=5/2+2(t-1)/Cmin+2r/amin,

the exact deletion comparison gives

    R4(G)>=R4(H)+sum_Z s_b+gamma*q_low-L*delta
                          -3*sum_internal_nonunit R_H(e).

No upper bound on a metric length is used. Combining the virtual adjustment with this last loss yields at most 13s*P0 in bulk charges and at most (13/4)/a_i per internal nonunit endpoint. If u_i counts its internal nonunit incidences, c_i+u_i<=s. Charge both at max(L*di,13/4). The high original q/2 credit may be replaced by gamma*q since gamma<1/2. Substitute the trace and Hsum estimates:

    R4(G)>=Sbase+gamma*q-13s*P0
          +sum_Z [s_b-(L*dfull+3/Den)*b]
          +sum_retained [3h_b-3/(a_b+1)-3/((1-1/j)*a_b)^2
                  -(L*di*z+max(L*di,13/4)*s)/a_b].           (SZ)

This is the second major new ingredient: all costs are explicit additive functions of the individual degree, with constants depending only on the abstract profile and the deletion bin count.

## 5. Exact convex-mixture certificate

Both (Q) and (S0) or (SZ) are valid for the same graph. For theta in {0,1/8,...,1}, their convex combination is another lower bound, even though their minimizers need not agree. Write the mixed per-degree credit at a deficient vertex as theta*g_b+(1-theta)*credit_b, where credit_b comes from the chosen spectral formula. Use the independent minimum over the appropriate degree bin. For a marked branch entrance replace one occurrence of the bin minimum with the minimum of mixed credit minus req_b in that bin; take the smaller result over the possible entrance bins. This allows the marked root's own h_b to cancel exactly where appropriate. No actual histogram needs to be enumerated. The exact test is the sum of the mixed scalar bases, z times the low minimum, k times the high minimum, and the root adjustment (or subtraction of the constant requirement). All rounding is directed: base/credits down, costs/requirements up; multiply the mixture by 8 before comparing integers.

For each residual profile the checker first tries no deletion. If necessary try bcut in {6,8,10,12,16,20,24,32,40,60}, requiring every feasible integer z=0,...,r to close for the same cut. Within each z it tries j in {2,3,4,5,8,10,16}, tau in {1/100,1/20,1/10,1/5,2/5}, and the convex mixture grid. These are proof parameter searches, not assumptions on the graph or sampling of the degree domain; every vertex degree in each bin is explicitly minimized over, and all z subcases must pass. If any profile fails, the program raises an error. Empty bins are skipped only if the corresponding count is positive and thus impossible. The no-deletion path uses the same min over all admissible degrees. Each retained a_b>0 and gap/denominator condition is checked before use.

## 6. Exact exceptional families and all-order result

The all-full p=1,q=0 case with t=d+1 is the canonical bead: all nonendpoint vertices have d unit neighbors, so the unit graph is K_(d+1) minus the virtual endpoint pair, and the exact class compensation pays it. Smaller t is excluded by incidence. For t>d+1, the stronger Vfull quotient is checked, then the exact A82 near-clique estimate. Put k=t-d, ell=d-k, mu=dt/(t-1). If ell>0,

    Hmax=(t-2)/(d+1)+2/d,
    Varmax=dt*(1-d/(t-1))+4*(mu-d)+5/2,
    Umax=(t-1)/mu^2+4/mu^3+Varmax*(2ell+mu)/(mu^3 ell^2).

The virtual adjustment is at least min(v0,(1-Wv)*v0), where Wv=min(1,2/(ell*(2+a))) and v0=w0-2/ell*(3/(2*(2+a))-1/2). Evaluate the exact spectral reserve. If that fails, use A82's finite-mass cut-chain bound (not a spectral estimate), also valid for t>=2d: with J=0,s=1 the deficit allowance is u=2. For each K let S1=max(j<=d/2:f(j)<=K+u), P1=d+1-S1, and similarly S2,P2 at 2K+u. Count the small shores by sum_{m=2..S1} min(floor(t/m), floor(u/(f(m)-K))) with the latter term omitted when its denominator is nonpositive; and the large-shore quotient by the inherited leaf/branch/large-chain count. In detail the large count maximizes L+U+A+smallmass-1 over L>=2, U<=L-2, mass=t-L*P1-U>=0, A<=floor(mass/P2), smallmass=min(mass-A*P2,(L+U+A-1)S2) when 2S2<P2. In the other branch use the weaker inherited bound as implemented. If S1=d/2 use t-1; otherwise cap the sum of small and large counts by t-1. This is exactly A82's upper_q with J=0,s=1, including the forbidden small-chain interval. Let Q_K be that count. The finite-cut reserve is

    t*(3h_d-(C4(d)-zeta)-leaf_d(0))-zeta
      -sum_(K:Q_K>0) max(0,ak_K*Q_K-delta_K)
      -2*(leaf_d(1)-leaf_d(0)),

with each cost rounded upward. Every such special core passes. The other special case is p=q=0,r=1 with a branch entrance: t=d+1 impossible, t=d+2 is the exact minimal cap (unique complement star plus matching) already paid by its modified score. All remaining one-defect profiles are included in the mixed certificate, not assumed dense enough without checking.

This proves both (T) tests in the entire interval, and the compensated metric decomposition plus the exact rooted-cap variational theorem give the stated all-order upper. The matching capped-petal construction gives equality in the normalized limit. Neither the order tail nor the finite profile search imposes any topology, path-length, or block-tree restriction on input graphs.

## 7. Exact reproduction and scope

From sims/ run `python run_range59.py` (Python 3 with NumPy, default four local processes; NB_WORKERS controls the count). Optional inclusive even endpoints run a partial interval. The inputs are [quotient setup](../sims/range_q59.py) blob 794d093044d0df032f09b192634082c99eac216b, [profile certificate](../sims/range_profile59.py) blob 090a2ae1792bc4d2812bc4ed9945830bfe8ef40d, [all-full family](../sims/range_allfull59.py) blob f172697612963de4806f73d93a6c35c88be9e5ef, [runner](../sims/run_range59.py) blob 8a6775180ec42d74470fe9bcdc44270c7f57c5d0. Use no Python optimization flag. Python Fraction arithmetic and directed int64 calculations only determine acceptance; floating formatting/timing is not part of proof. Int64 guards bound slopes/caps, products and per-bin costs. The exhaustive run produces a deterministic JSON table of counts and checked margins per degree.

All 459 degrees pass with zero residual. The final explicit-check counts are:

| Class | Count |
|---|---:|
| No-full direct incidence | 6,940 |
| No-full quotient | 9,330 |
| Impossible full-incidence | 13,828 |
| Spectral mixture | 1,523,127 |
| Canonical bead | 459 |
| All-full near-clique | 244,503 |
| All-full finite cuts | 716 |
| All-full specialized quotient | 2,672 |
| Impossible one-defect | 459 |
| Minimal cap | 459 |
| Impossible deficient degree | 459 |
| **Total** | **1,802,952** |

Minimum accepted scaled margin among spectral mixtures and the near-clique/finite-cut family tests: 100787/(8*10^10)>0, at d=84. This is not a minimum over every graph. The JSON SHA256 is 03fff34fc99eef618d8cc33e05ca2b14165abc3bf1e6157a1e82ac076360a9d5. All larger orders and unenumerated p,q,r are closed by the proved quotient tails. No formalization of the graph-theoretic dependencies is claimed. Independent review, exact replay and novelty assessment are requested before promotion; no change to the original-problem solution count.
