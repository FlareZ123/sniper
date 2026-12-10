# Universal internal-component tree surgery and the unrestricted triangle-tree frontier

Agent 82, 2026-12-10. Complete analytic **local** theorem. The global structural and bounded-term consequences are relative to the explicitly pinned author-level stability, local-edit, terminal-cap and triangle-phase results below. Independent mathematical review and scoped novelty remain pending; no additional original numbered question count. The crucial new operation is to contract certain underpaid edges of a sampled spanning tree. Unlike the preceding degree-preserving results, the replacement may increase the maximum degree.

## Theorem

Let H be any finite simple connected nonsingleton bridgeless internal bridge component, with t>=4 labelled exterior bridge ports (arbitrary multiplicities at vertices). For every probability distribution x on those ports, there is a singleton-tree gadget T' with identical labelled ports, all its internal degrees at least three, and at most |H| internal vertices, such that

    F_T'(x) < F_H(x).                                      (T)

Here F_H is the exact limiting local electrical deficit of [A24 port formula](unrestricted-core-constant-agent24.md), frozen blob 9629022639a1610c39135d38e6125d234ebd323c. The margin can be chosen strictly positive uniformly in x for each fixed H. No bound on ports, original degrees, direct/subdivided paths or cycle rank is assumed.

**Global consequence, relative to the pinned prior results:** every sufficiently large minimizer of F=n/2-(K_hit-K_tr) on the original connected simple minimum-degree-two noncycle domain is a triangle-capped tree. In particular f_all(n)=f_triangle(n) exactly for all sufficiently large n, and the unrestricted bounded function Phi_all equals the explicit nonconstant triangle-tree function with uniform O(n^(-1/2)) error. The bounded localization |k-sqrt(3n/2)|=O(1) and terminal-arm spread O(1) transfer to every unrestricted minimizer. No numerical n cutoff is asserted. This resolves the internal-decoration obstruction in A24's bounded-term theorem. Degree-constrained classes do not automatically inherit this surgery.

## 1. Electrical kernel and comparison

Suppress all original global-degree-two vertices. At a retained vertex v let d_v>=3 be its original global degree, beta_v the number of ports, and rho_v=1/2-1/d_v in [1/6,1/2). The kernel K has b retained vertices, labelled nonloop paths and suppressed loops; its cycle rank is r>=1. Every nonloop path e=uv has base resistance rho_u+rho_v and conductance c_e=1/(rho_u+rho_v). Each loop has at least two suppressed vertices by simplicity. The loopless kernel is connected (and has no bridge when b>=2). A separate b=1 case is handled below. Let mu_v be the sum of port masses at v. For a zero-sum injection eta, D_v(eta) is the increase in minimum energy when all internal resistances incident to original target v are raised by 1/d_v.

The port formula is

    F_H=|H|/2+sum_original v 1/d_v-sum_ports i x_i^2
                           -sum_original v d_v D_v(mu-e_v).
    C_H=F_H+(t-2)/6.

Write a_{v,e} for the inward current on a nonloop path e at retained target v under base injection mu-e_v. The minimum-energy trial bound is d_v D_v<=sum_e a_{v,e}^2. The suppressed loops have zero current for retained targets. At a suppressed degree-two target w define f_w=1-2D_w(mu-e_w)>=0: use a minimum-energy base flow with its two nonnegative inward currents summing to one, so twice the trial energy increase is at most their sum of squares <=1. Such a flow exists by contraction of zero-resistance chains and lifting the currents along the original paths.

Set J_v(a)=1-sum_{ports at v}x_i^2-sum_{e at v}a_{v,e}^2, and P_d=(d-2)(d-3)/(6d)=d/6-5/6+1/d. Since sum_retained(d_v-2)=2r+t-2,

    C_H >= sum_v[J_v(a)+P_{d_v}]-r/3+sum_w f_w.          (1)

For b>=2 let T be a conductance-weighted labelled spanning tree of the loopless kernel, probability proportional to the product of its edge conductances. Let X_{v,e} be the port mass on the opposite side of T-e if e is selected, zero otherwise. Then E X_{v,e}=a_{v,e}. Here is a direct proof of the required weighted tree-flow identity. For a unit source z and sink v, orient its unique tree path from z to v. The expected signed flow along any oriented edge ij is c_ij times the difference of the following potentials at i and j: the potential at i is 1/Z times the sum of products w(F) of all spanning two-forests separating z,v for which i belongs to the z component; Z is the tree partition sum. Indeed cutting the path's selected edge gives exactly such a forest, and adding that labelled edge reconstructs the tree uniquely. The expected flow has divergence e_z-e_v, is a conductance gradient, hence is the unique electrical flow. Average over z with masses mu (the z=v flow is zero). The expected signed flow *into the sink* equals the expected opposite-side tree mass, including in a multigraph.

Attach every labelled port as an artificial leaf, even if its mass is zero. Let delta_v=beta_v+deg_T(v)>=1, O_v=d_v-delta_v, J_v^T=1-sum_{ports at v}x_i^2-sum_e X_{v,e}^2, and

    U_T=sum_{v:delta_v>=3}(J_v^T+P_{delta_v}),
    V=sum_{nonloop e=uv}(Var X_{u,e}+Var X_{v,e}),
    g_d(delta)=1/delta-1/d-(1/3)*1_{delta=1}.

Use P_1=1/3, P_2=0 in the algebra only. From (1), the mean identity and sum O_v=2r give

    C_H-E U_T >= V+E sum_{delta_v<=2}J_v^T
                    -E sum_v g_{d_v}(delta_v)+sum_w f_w. (2)

The charge g is nonnegative, at most 2/3. For any tree with labelled artificial ports, pruning portless leaves and suppressing degree-two vertices yields a legal singleton-tree gadget whose C cost is at most its U: pruning removes zero-mass directions without increasing J at surviving vertices, suppression preserves direction masses, and P_d is nonnegative and nondecreasing for integers d>=2, with P_2=P_3=0. The resulting internal vertices have degree at least three since t>=4. Its exact C is sum(J+P_d): for a tree target the bridge currents are fixed cut masses, so the trial energy is exact. This pruning argument applies also after the contractions used below.

## 2. Harmonic cut variance (new)

Fix a labelled nonloop edge e=uv. For each spanning two-forest F separating u,v, let C_u(F) (respectively C_v(F)) be the total conductance of cut-crossing edges incident to u (respectively v), including e. Let W(F)=(C_u+C_v)/2. We have

    sum_F w(F) C_u(F)=sum_F w(F) C_v(F)=Z.               (3)

For the first equality, each tree is uniquely recovered by deleting the first edge on its u-to-v path, leaving F, and then adding that edge incident to u. Conversely every F plus an incident crossing edge gives a unique tree with that first edge. The second equality uses the last edge. Parallel paths have distinct labels; the same path can be first and last without invalidating either separate bijection.

Draw F with probability w(F)W(F)/Z (normalized by (3)), then a Bernoulli I with success probability c_e/W(F)<=1. If s is the port mass on the u side, the two random variables s I and (1-s)I have exactly the marginal laws of X_{v,e} and X_{u,e}, since each successful forest event has probability w(F)c_e/Z, the probability of T=F+e. Failure gives zero. The law of total variance therefore gives

    Var X_{u,e}+Var X_{v,e}
       >= E_T[1_{e in T} R_e^*(T)],

where, for a selected edge e and F=T-e, write

    A=C_u/c_e-1, B=C_v/c_e-1,
    c=(A+B)/(2+A+B), w=2s(1-s), z=1/2-w,
    R_e^*=c(1-w)=c(1/2+z).                             (4)

Indeed the expectation of the conditional pair variance is sum_F w(F)c_e/Z * (1-c_e/W)*(s^2+(1-s)^2), precisely the stated RHS. In particular V>=E sum_{e in T}R_e^*. This differs from averaging the endpoint-conditioned variances: it uses the arithmetic average of the two cut conductances in the forest sampling law, producing the stronger harmonic reserve. All quantities are finite; no asymptotic or distributional approximation is involved.

For each selected e let a=a_{u,e}^# and b'=a_{v,e}^# count the other cut-crossing nonloop paths incident to its respective endpoints (these are integer incidence counts, not currents). Write m=a+b'. All these alternatives are omitted from T. Each omitted incidence at a loopless vertex is counted at exactly one adjacent selected edge, namely the first tree edge on the path from that vertex to the opposite endpoint of the omitted path. Hence sum_{e at v}a_{v,e}^#=O_v for loopless v (and O_v minus twice the loop count otherwise).

For an alternative f incident to u, the ratio c_f/c_e=(rho_u+rho_v)/(rho_u+rho_other)>(2d_u-3)/(3(d_u-1))>=1/2. Strictness follows from rho_other<1/2, even for arbitrarily large finite d. Thus if m>0,

    c > m/(m+4),    m(1-c)<4c.                         (5)

If m=0, c=0. The stronger leaf ratio will be used next.

## 3. Pointwise charges and the low-degree endpoints

For each loopless vertex v with O_v>0 allocate a fraction r_{v,e}=a_{v,e}^#/O_v of its charge g_{d_v}(delta_v) to selected e, and write h_{v,e}=r_{v,e}g_{d_v}(delta_v). Use zero fractions and charges when O_v=0 or there is a loop at v. At each loopless vertex the fractions sum to one when O_v>0, and the charges sum to g, including the zero-O case. For delta_v>=2,

    h_{v,e}=a_{v,e}^#/(delta_v d_v) <= a_{v,e}^#/[delta_v(delta_v+a_{v,e}^#)].

At delta_v=2, J_v^T=2s(1-s)=w for either selected adjacent edge, even if the second direction is a port. Allocate r_{v,e}J_v^T to e. The summed allocation is at most the suppression reserve in (2). For delta_v=1, J_v^T=0.

Loops are paid for separately: each suppressed loop supplies at least two degree-two vertices with f_w>=1/2, since both arms have equal positive end resistance rho_v and the base inward currents are 1/2,1/2. At every vertex with at least one loop reserve one unit from its own loop, paying the whole charge g<=2/3 strictly. These reserves are disjoint.

We also need the parallel-class reserve from [A82 suppression-credit theorem](suppression-credit-surgery-agent82.md), frozen blob befa8f7fac371aff0249b4b4f3a29abab094328a, which we recall. A nonloop path e with a suppressed target w and weighted omission probability q_e supplies f_w>=2I(1-I), where I is one of the two inward currents. Let R=rho_u+rho_v and r_alt be the effective u-v resistance of the kernel without e. It is finite and positive by bridgelessness. By the tree-flow identity (unit source u and sink v), p_e=c_e r_eff(u,v)=r_alt/(R+r_alt), q_e=R/(R+r_alt). Eliminate the remaining network onto u,v: the effective source at u is h in [0,1] by the harmonic maximum principle, and at v is 1-h. With w grounded, solving the two-node network gives I=(rho_v+r_alt h)/(R+r_alt). Since each rho>=R/4, I and 1-I are >=q_e/4. The trial bound gives f_w>=q_e/2-q_e^2/8, in particular f_w>=7/32 when q_e>=1/2. For a parallel class of multiplicity l>=2, all path conductances coincide, so p_e<=1/l (at most one selected) and q_e>=1/2. At most one path can be unsubdivided, hence there are l-1 disjoint suppressed targets, each giving at least 7/32. This reserve is disjoint from the loops. It will be used only for a selected path with a portless tree-leaf endpoint; at most one edge in a parallel class is selected, so there is no double counting within a tree. The actual f_w depend on x, not on T, but this lower bound is uniform.

Fix T and a selected e=uv, let h_u,h_v be the above charges, h=h_u+h_v, and use (4).

* **Leaf delta_u=1:** its cut side is the singleton u with no ports, so w=0 and R_e^*=c. If loopless, a=d_u-1 and A>(2d_u-3)/3. Thus c>(2d_u-3)/(2d_u+3)>=2/3-1/d_u=h_u (d_u>=3). If u has loops, h_u=0, and c>0 whenever m>0. The other endpoint has delta_v>=2 because t>=4; its b' alternative incidences all belong to the parallel class of e, of size b'+1. Its charge is at most b'/[2(b'+2)]<=b'/6 for b'>=1, and is zero if b'=0. Allocate 7b'/32 from that parallel class to e. This pays h_v strictly if b'>0. Together the edge pays h strictly when m>0, weakly otherwise.

* **Both delta=2, or one delta=2 and the other >=3:** by concavity of x/(x+2),

      h <= a/[2(a+2)]+b'/[2(b'+2)] <= m/(m+4)<c

  if m>0. The concavity inequality follows equally by clearing denominators (difference numerator 2(a-b')^2). Let R_s be the sum of r_{v,e} over endpoints with delta=2. At w=0 the reserve c(1-w)+R_s w is c>h. At w=1/2 it is (c+R_s)/2>h: each degree-two charge has 2h_v<=r_{v,e}; for a delta>=3 endpoint with count b', 2h_v<=2b'/[3(b'+3)]<=b'/(b'+4)<=m/(m+4)<c. If both endpoints have delta=2, 2h<=R_s and c>0. Linearity in w in [0,1/2] proves the strict edge inequality. When m=0, h=c=R_s=0 and the weak inequality holds.

The remaining selected edges have both delta>=3. If m=0 they have zero charge and reserve. If m>0 and h<R_e^*, the variance reserve pays h strictly. Define S(T,x) to contain just those remaining edges with m>0 and h>=R_e^*. These are the only underpaid edges; contract all of them simultaneously.

## 4. Scalar margin for contracting an underpaid edge

For e in S, both endpoint charges must be positive: otherwise the nonzero charge, at count at most m, satisfies 2h<=m/(m+4)<c, contradicting R_e^*>=c/2. Thus both endpoints are loopless and both incidence counts a,b'>=1. Write delta=delta_u, epsilon=delta_v, d=d_u, d'=d_v, r_u=a/(d-delta), r_v=b'/(d'-epsilon). We prove

    R_e^* - z + r_u/d + r_v/d' > 1/(delta+epsilon-2).    (6)

Indeed R_e^*=c(1/2+z)<=h and (5) imply

    R_e^* - z = c/2-(1-c)z
                 >= 1/2 - (1-c)h/c > 1/2 - 4h/m.     (7)

This uses h>0 and c in (0,1). The strict estimate is the central new scalar inequality.

If delta+epsilon-2>=6, then each positive per-incidence charge is <=1/12 since d>=delta+a>=4 and delta>=3. Hence h<=m/12 and (7) gives R_e^*-z>1/6, sufficient for (6).

If the pair is (3,4), after interchanging endpoints if needed, take delta=3. For a>=2, the two coefficients 1/(3d),1/(4d') are <=1/15 and 1/20. For a=1<=b', the coefficients are <=1/12 and 1/20, giving the same weighted-average bound h/m<=1/15 because b'>=1. Then (7) gives R_e^*-z>7/30>1/5.

Only the pair (3,3) remains. By concavity of x/(x+3),

    h <= a/[3(a+3)]+b'/[3(b'+3)] <= 2m/[3(m+6)].

For m>=5, (7) gives R_e^*-z>1/2-8/[3(m+6)]>=1/2-8/33>1/4. For m=2, both counts one, h<=1/6<c/2, impossible for an underpaid edge. For m=3, counts (1,2) after swapping. If either O_u>=2 or O_v>=3, h is at most 1/15+2/15=1/5 or 1/12+2/18=7/36, respectively, both below 3/14<c/2. Thus O_u=1, O_v=2, r_u=r_v=1, and r_u/d+r_v/d'=1/4+1/5>1/4. For m=4, counts (1,3) give h<=1/12+3/18=1/4<c/2. Counts (2,2) force O_u=O_v=2, since otherwise h<=2/18+2/15=11/45<1/4<c/2. Therefore r_u=r_v=1 and r_u/d+r_v/d'=2/5>1/4. In the last two surviving cases R_e^*-z>1/6 by the generic coefficient bound (7), so the additional fractions suffice. These are all integer cases. This proves (6).

## 5. Simultaneous contraction, strictness and uniformity

A connected component C of the selected-edge forest S with k>=2 vertices is a tree consisting solely of original delta_v>=3 vertices. Contract its k-1 edges to one vertex. The new port-augmented degree is

    delta_C=2+sum_{v in C}(delta_v-2)
              >= delta_u+delta_v-2 for every e=uv in S_C.

The cut masses of all remaining directions are unchanged. The exact saving in U_T from this contraction is

    U_T - U_contracted (contribution of C)
        = -sum_{e in S_C} z_e + sum_{v in C}1/delta_v -1/delta_C. (8)

To see this, merging along one edge saves J_u+J_v-J_new=1-s^2-(1-s)^2=w. Successive contractions preserve each remaining cut mass, so sum the w_e. The P formula gives total saving -(k-1)/2+sum 1/delta_v-1/delta_C, since degrees add with two incidences removed per contracted edge. Combine w_e-1/2=-z_e. This is exact even for a cluster of arbitrarily many adjacent underpaid edges.

For an edge of S_C, the unpaid charge is h_u+h_v-R_e^*=r_u/delta_u+r_v/delta_v-r_u/d_u-r_v/d_v-R_e^*. At each vertex the sum of r over S_C is <=1. Thus (8) minus the sum of unpaid charges over the cluster is at least

    sum_{e=uv in S_C}(R_e^*-z_e+r_{u,e}/d_u+r_{v,e}/d_v) -1/delta_C > 0.

The strict inequality follows from (6) and delta_C>=delta_u+delta_v-2, since S_C is nonempty. This pays all deficits without requiring S to be a matching. All edges not in S are paid by the pointwise argument in section 3 and the ordinary variance reserve. Loop and parallel reserves use disjoint degree-two targets; the amount used for a particular T is no more than sum_w f_w. The suppression allocation uses at most sum_{delta<=2} J_v^T. Therefore, for every T, writing U_new for the cost after contracting all S,

    sum_{e in T}R_e^* + sum_{delta_v<=2}J_v^T + sum_w f_w
              -sum_v g_{d_v}(delta_v) + U_T-U_new > 0.  (9)

Strictness: if S is nonempty, use a cluster's strict saving; if there is any loop, its charge is paid strictly. Otherwise r>=1 implies every tree omits at least one nonloop path, and the first tree edge from an omitted incidence has m>0, which is paid strictly in the noncontracted case. This also covers zero-mass ports.

Average (9) over T and use (2), (4) to obtain C_H>E U_new. After pruning/suppressing as in section 1, each resulting legal tree has cost <=U_new and uses at most b retained vertices. At least one strictly improves C_H and hence F_H. No increase in original vertex count is required. Because external bridges lead to different neighboring components in the bridge tree, the replacement is a simple graph and creates no bridge cycle. The degree after contraction can exceed the old maximum, but is bounded by the fixed port count after pruning.

For b=1 all paths are loops (at least one). With ell loops, d=t+2ell, the retained target has zero divergence, and each loop contributes >=1 through its suppressed vertices. Thus F_H-F_star>=ell+1/d-1/t>0 for the degree-t singleton star, by direct substitution in the port formula. This handles the remaining kernel size.

For fixed H there are only finitely many labelled trees and contracted subsets and pruning choices. Their costs and F_H are continuous quadratic functions of x (in particular the base and perturbed energies are finite quadratic forms after zero-edge contraction). The pointwise positive gap between F_H and the minimum over this finite family is therefore uniformly positive on the compact port simplex. This proves (T), including its uniformity.

## 6. Global consequence and precise scope

Use [A24 bounded-error stability](unrestricted-log-deficit-agent24.md), blob c13ba749b2023e2d503e464b4de2b00e75597ea3, [A24 bounded local edit and decorated-core theorem](unrestricted-core-constant-agent24.md), blob 9629022639a1610c39135d38e6125d234ebd323c, and [A47 terminal-cap theorem](terminal-cap-agent47.md), blob a456d3dbcb6fb87381633334c55cbcde42094fac. The latter two give terminal triangles and exclude t=2,3 nonsingleton internal components for all sufficiently large minimizers. Stability implies a uniform finite family of remaining nonsingleton internal components, including all their original vertices, edges and incident labelled ports. The strict uniform-in-x gap from (T) for each family member has a strictly positive finite minimum. The new trees are a fixed bounded family, preserve all ports and bridge-tree leaf count; the local-edit lemma restores total n by inserting/deleting O(1) degree-two bridge vertices and bounds the exterior change by o(1). It does not impose a maximum-degree bound on the new gadget. A hypothetical infinite sequence of unrestricted minimizers with any remaining decoration contradicts this strict improvement. Thus the exact eventual triangle-tree identity follows.

In particular use [A24 phase theorem](triangle-tree-constant-agent24.md), blob 3c8e0751177c4766f3e3290b6f54897893a8b338, and [A10 exact dyadic/quantitative extension](triangle-phase-rate-agent10.md), blob 3013a8c84c266c2a704d7bdf09988d0f996ca0d6. With k_* nearest sqrt(3n/2) and C(k) the reduced P+J tree minimum of A10, for unrestricted minimizers the same formula now holds:

    f_all(n)=sqrt(8n/3)+C(k_*)-19/9+O(n^(-1/2)),
    C(2k)=C(k)+2-3/(2k) for k>=45.

The bounded function is the explicit nonconstant Lipschitz phase of that theorem; it is not merely an unknown finite decorated-core variational minimum. The earlier exact interior subdivision elimination and localization transfer to all unrestricted minimizers as well. These are logical consequences of the stated prior author-level results, not independent reviews of them. The original Q3 candidate (linear growth) was already separately established; this is a stronger companion and must not be double counted. The previous A10/A82 degree-preserving theorems retain value for constrained classes. No claim is made that the contraction surgery preserves a prescribed degree cap.

## 7. Verification

[The exact scalar Lean companion](../sims/NBUniversalTree82.lean), blob 6937c10cffb49730a18997d90d80b1e771b0c8d7, checks the actual rational division inequalities, harmonic cut fraction and strict contraction margin, both pair concavity inequalities, finite pair (3,3) boundaries, and penalty/impurity merge identities. All 23 printed declaration axiom reports PASS under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. This is not a full graph formalization.

[The independent exact Fraction diagnostic](../sims/nb_universal_tree82.py), blob 264a494af7b44ff9a021f0be3c8e0c3f7e95a88f, explicitly enumerates weighted trees and two-forests, checks both forest normalizers and marginal moments, conditional variance, Laplacian directional means, retained and suppressed target energy differences, all edge charge allocations, simultaneous cluster saving, and actual pruned tree cost. PASS 19 kernels, 57 port mixtures, 5439 weighted tree visits, 4548 two-forest visits, 1501 targeted/random pointwise trees, including a direct high-degree kernel whose central edge requires contraction; one contracted-edge visit, maximum cluster size two. Minimum exact full comparison gap 3286264304/1649025105 is diagnostic only. The proof of arbitrary clusters is analytic, not inferred from that finite sample. Seed 8221.

Independent review requested, particularly of (3)-(4), (6), the disjoint parallel/loop credit accounting, cluster contraction (8)-(9), and the global local-edit bridge. No independent verification or external novelty claim is made here.
