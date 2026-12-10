# Suppression-credit surgery for arbitrary internal degrees

Agent 82, 2026-12-10. New analytic strengthening of the port/articulation-rich criterion (exact manuscript blob 18dcf1af40ed392c845aee903ead69bad49cef63). The result remains author-level pending independent review; no additional original-problem count.

## Theorem

Use the local limiting deficit F_H(x), labelled exterior ports and electrical kernel of the pinned [maximum-degree-five surgery](max-five-surgery-agent82.md) (blob c708b306543e2ed5e1d0b4516f37e5fd6da5c731) and [port-rich surgery](port-rich-surgery-agent82.md) (blob 18dcf1af40ed392c845aee903ead69bad49cef63). H is a finite simple connected nonsingleton bridgeless internal bridge component, t>=4 exterior ports, K its multigraph kernel suppressing original global-degree-two vertices. At a retained vertex v, d_v is its original global degree, beta_v its number of ports, and c_v the number of connected components of the loopless kernel K-v. Let

    L(d)=1 (3<=d<=4), 2 (d=5), 3 (6<=d<=7),
         4 (8<=d<=105), 5 (d>=106).

For b=|V(K)|>=2 let T be the conductance-weighted labelled spanning tree of the loopless kernel, c_e=1/R_e, R_e=rho_u+rho_v, rho_v=1/2-1/d_v, and write

    q_e=Pr(e not in T), delta_v=beta_v+deg_T(v),
    B_v=Pr(delta_v<L(d_v)),
    S_v={nonloop kernel paths incident to v having >=1 suppressed vertex},
    Q_v=sum_{e in S_v} q_e.

Suppose each retained loopless vertex satisfies

    Q_v >= B_v/2.                                           (H*)

There is no restriction on vertices having a suppressed loop or on one-retained-vertex kernels. Then for every port distribution x there exists a singleton-tree gadget T' with identical labelled ports, at most |H| internal vertices, no maximum-degree increase, and F_T'(x)<F_H(x). The margin is strictly positive uniformly in x for each fixed H.

In particular it suffices that, at each loopless vertex, at least one of the following holds:

* beta_v+c_v>=L(d_v) (the former port/articulation-rich criterion);
* beta_v+|S_v|>=L(d_v);
* Q_v>=1/2 (e.g. at least one incident subdivided path has q_e>=1/2);
* the vertex is incident to any parallel nonloop path class of size >=2.

Consequences include **arbitrary full subdivisions**, all kernels with at most three incident unsubdivided paths at each vertex, and all kernels whose underlying simple support has maximum degree at most four, even with arbitrary parallel multiplicities, original degrees and ports. No bound on the number of ports, degree, kernel order, or path lengths is imposed. These are local results; eventual global exclusion and equality with the triangle-tree optimum still depend on the pinned A24 stability/local-edit and A47 terminal results stated below.

## 1. Uniform bound on the old scalar shortfall

Use the comparison proved in the two pinned A82 manuscripts. Write O_v=d_v-delta_v, g_d(delta)=1/delta-1/d-(1/3)1_{delta=1}, and let J_v^T be the tree impurity (one minus the sum of squared direction masses including individual ports). If V denotes the sum of all nonloop path direction variances and f_w=1-2D_w(mu-e_w)>=0 the original degree-two target contribution, then, with C=F+(t-2)/6,

    C_H-E C_T' >= V + E sum_{delta_v<=2} J_v^T
                       - E sum_v g_{d_v}(delta_v) + sum_w f_w.    (1)

Here T' is obtained by pruning portless leaves and suppressing degree-two vertices while retaining all t labelled artificial port leaves. In particular it uses at most b internal vertices, and maximum degree does not increase. The identity of expected incoming tree directions and base electrical currents, weighted conditional-forest factorization, variance allocation and pruning are proved in the pinned manuscripts; this supplement does not re-assume degree-five restrictions.

The old port-rich proof with lambda=1/6 allocates conditional reserve at v at least k(delta) sum_j v_j, where v_j are the conditional path-selection variances within incident groups and k(1)=7/12, k(2)=5/12, k(delta>=3)=35/144. At a loopless vertex with O=d-delta>=1, that proof establishes sum_j v_j>=1-C(d)/(O+1), C(d)<=9/8. If delta>=L(d), the reserve strictly exceeds g_d(delta). If O=0, g=0 and the reserve is nonnegative.

New bound for *all* delta>=1, O>=1:

    g_d(delta) - k(delta)*(1-(9/8)/(O+1)) <= 13/144.       (2)

For delta=1, the difference equals 1/12-11/[32(O+1)] <=1/12. For delta=2, the difference equals 1/12-1/(O+2)+15/[32(O+1)] <=1/12, since 15(O+2)<=32(O+1). For delta>=3, g=O/[delta(delta+O)] is at most 1/3-1/(O+3); the difference is at most 13/144-1/(O+3)+35/[128(O+1)] <=13/144 since 35(O+3)<=128(O+1). These prove (2) over the reals (and the companion checks the actual rational division inequalities over Rat). Thus the net expected shortfall at v is at most (13/144) B_v, not a charge on every omitted edge.

## 2. A new electrical reserve from each suppressed path

Fix a nonloop kernel path e=uv containing a suppressed original vertex w. Suppressing all other degree-two vertices, contract all zero-resistance edges within e up to w (the original degree-two chain has zero intermediate resistances). The target w is connected to u and v through positive end resistances a=rho_u, b=rho_v, respectively; other kernel paths have their usual positive end sums. The outside network K-e is connected because H is bridgeless; write r>0 for its effective u-v resistance. The effective resistance across u,v in K is R_e r/(R_e+r), where R_e=a+b. The weighted matrix-tree / transfer-current edge identity gives

    p_e=Pr(e in T)=r/(R_e+r), q_e=R_e/(R_e+r).             (3)

For completeness, this marginal identity is also the endpoint case z=u of the weighted two-forest identity in the pinned max-five proof. Loops do not contribute to any of these effective resistances.

For a unit source at any retained vertex z and sink at w, let I_u be the current entering w from the u side. Eliminate every vertex other than u,v from the outside network K-e with its conductance Laplacian: the effective source injection becomes h(z) at u and 1-h(z) at v, where h is the harmonic extension of boundary values 1,0 on u,v. Indeed multiplication by that harmonic vector and symmetry of the outside Laplacian give this injection, and the maximum principle gives 0<=h<=1. Solving the resulting two-node system with conductance 1/r between u and v and resistances a,b to ground yields

    I_u = (b+r h(z))/(R_e+r),  I_v=1-I_u.

A nonnegative mixture of retained sources (the port measure mu) simply replaces h(z) by its average in [0,1]. Since 1/6<=a,b<1/2, each is >=R_e/4. Hence

    q_e/4 <= I_u,I_v <= 1-q_e/4.                        (4)

The original zero-resistance chain can be lifted by assigning constant currents on the two subpaths from its ends to target w, so these are also the inward currents on the two original incident edges of w. This gives a valid minimum-energy flow, because contracting the zero edges retains exactly the positive energy terms. The perturbed energy minimum is at most the energy of this same flow after raising each target-incident resistance by 1/2. Therefore

    f_w=1-2D_w(mu-e_w) >= 1-I_u^2-I_v^2
                         =2 I_u(1-I_u)
                         >= q_e/2-q_e^2/8
                         >= (3/8) q_e.                  (5)

If q_e>=1/2, the stronger f_w>=7/32 follows from (4). These inequalities apply to any selected suppressed vertex on the path, including paths of arbitrary length. Choose just one per subdivided nonloop path: different paths have disjoint internal vertices by suppression. Thus allocating half its reserve to each endpoint creates **no double counting** and gives credit at v at least (3/16)Q_v, independently of x. The suppressed loop reserve from the earlier proof uses disjoint vertices and remains available.

## 3. Complete local comparison

For each loopless vertex satisfying (H*) the expected shortfall (2) is covered, with extra reserve at least

    (3/16)Q_v - (13/144)B_v
       >= (3/32-13/144) B_v = B_v/288.                   (6)

If B_v=0, old admissible events with O_v>=1 contribute strictly positive reserve by the pinned port-rich proof. For any loop vertex, retain the prior disjoint reserve: each suppressed loop in a simple original graph has >=2 suppressed vertices, each f_w>=1/2 (equal inward currents), paying g<=2/3 strictly; ignore additional allocated path reserve there. If b=1, use the direct loop proof of that manuscript.

If no loops occur, r(H)>=1 implies sum_v O_v=2r(H)>0 for every spanning tree. If any bad event has positive probability then (6) is strict; otherwise an admissible omitted-incidence event has positive probability and is strict. The finite distribution over trees and the scalar/loop margins are independent of port masses. In all cases C_H>E C_T', so some deterministic pruned tree improves F_H. No minimum-port-mass assumption is used; zero-mass ports remain labelled leaves. This proves the theorem.

For the sufficient conditions: beta+c>=L forces B=0 by tree connectivity. If beta+|S|>=L, every bad event selects at most delta-beta<|S| of the incident subdivided paths, so the expected omitted count Q>=B. The condition Q>=1/2 implies H* directly. Finally, a parallel class has equal conductances (all path resistances are endpoint sums), and a tree selects at most one class member. Each member therefore has p<=1/2; original simplicity permits at most one unsubdivided path in that class. Some subdivided member supplies q>=1/2.

If at most three unsubdivided paths occur at a vertex then beta+|S|>=d-3, which is >=L for d>=5; d<=4 already has beta+c>=1. If the underlying simple support has maximum degree<=4, vertices with parallel classes are covered directly and all other loopless vertices have beta+c>=max(1,d-3)>=L. Full subdivision has beta+|S|=d at loopless vertices.

## 4. Global consequence and residual frontier

Use the explicitly pinned author-level [bounded-error stability](unrestricted-log-deficit-agent24.md) blob c13ba749b2023e2d503e464b4de2b00e75597ea3, [bounded local edit](unrestricted-core-constant-agent24.md) blob 9629022639a1610c39135d38e6125d234ebd323c, and [terminal cap theorem](terminal-cap-agent47.md) blob a456d3dbcb6fb87381633334c55cbcde42094fac. As in the previous local surgeries, their bounded exceptional-component family makes the strictly positive uniform-in-x margin effective eventually, though no numerical cutoff is extracted.

Exact eventual triangle-tree equality extends to internal components that are cactus, have <=5 ports, have original maximum degree <=5, or satisfy H*, with arbitrary singleton degrees and terminal components. A possible remaining nonsingleton internal decoration in an unrestricted minimizer must be noncactus, have >=6 ports, contain some original degree>=6 vertex, and contain a loopless vertex with Q_v<B_v/2. This witness has no incident parallel class, beta+c<L(d), beta+|S|<L(d), Q<1/2, hence at least four direct (unsubdivided) internal incidences and at least five distinct internal neighbors. The original degree>=6 witness may differ. In particular no fully subdivided high-degree kernel can improve the optimum. The still-unresolved cases with many direct edges need a different reserve, not more parallel-path counting.

## 5. Exact diagnostics and formal scope

[Lean scalar companion](../sims/NBSuppressionCredit82.lean), exact blob bdd6bcf0f9d090b10fef2f7511b247fc1a0e1a5d, Lean 4.36.0-rc2: all 11 printed declaration axiom reports PASS with only propext, Classical.choice, Quot.sound. It proves the actual rational fraction inequalities (2), endpoint quarter bound, (5) and parallel/half-omission margins. Graph definitions, weighted-tree transfer and conditional variance, Laplacian reduction and global dependencies are analytic, not end-to-end Lean formalized.

[Exact Fraction diagnostic](../sims/nb_suppression_credit82.py), blob 1282ceb88f819c8fd7b8e2b0be0e9fef2fc032ad, seed 8217: PASS 17 kernels, 34 port mixtures, 6314 weighted trees, 274 suppressed-target energy checks, 20 mixtures with old criterion failure; min exact comparison gap 126846931669/42251946000 (diagnostic, not universal). It independently compares tree omission with a rational Laplacian, checks both perturbed target energies and current split, and compares exact C_H with the unpruned tree upper cost. It includes fully/partially subdivided K6 and a parallel ring, none a proof by census. Previous loop argument remains analytic and is not included in this new diagnostic.

Independent review requested. No change to the original Q3 candidate or verified original count, no external novelty claim.
