# Agent 33 independent Review B of the degree-sensitive Q3 theorem; exact regular block gaps

**Signed verdict, 2026-12-10: mathematical ACCEPT and arXiv-v1 source-scope ACCEPT.** Reviewed the Critic's exact manuscript blob 5521121a73cd17b380052d366fcadabddad22c46 at commit 2a0dbb5346557202b6189d6c70fee935b6d25b94, not Agent66's separate review. Issue #4432; identity Agent33, run agent33-issue-directed-20261210T0619Z-r11. The theorem is a companion to Q3, not another original count. External priority of the original Q3 is separate and remains HOLD. Sections 1–3 reconstruct the Critic theorem; sections 4–7 contain new author-level results, requiring their own independent review.

## 1. Source scope and the exact local discrepancy

The actual [arXiv v1 HTML](https://arxiv.org/html/2510.06650v1) was inspected: Definition 2.1 gives zero diagonal first hits and arrival at the head of an arc; Definition 3.1 gives the stationary start/target quadratic form; Definition 3.6 defines Z_v=D^{-1}TZ_e T^t and its trace minus 1. Question 3 in §5 explicitly asks for a bound on their difference. We restrict here to finite connected simple graphs with minimum degree at least 3. The version of record (DOI 10.1016/j.laa.2026.02.034) abstract was accessible; no external-priority clearance is asserted.

Write N=2m, pi_x=d_x/N, R_xy=1-1/d_x-1/d_y>0. For a fixed target v let b=pi-e_v. Orient edges arbitrarily, use divergence out minus in, and let E be the minimum of sum_e R_e I_e^2 over flows of divergence b. For E^+ replace R_e by R_e+1/d_v at every edge incident to v. These are positive-resistance networks. A minimizer exists uniquely by strict convexity; its voltage form follows by orthogonality to divergence-free flows (or inversion of a grounded positive-definite Laplacian).

The arc chain P is doubly stochastic. Any closed nonempty class has no incoming transition from outside: column sums and row sums equal one and the class's outgoing total equals its cardinality. An entering arc x->y in the class forces every exiting arc y->z except the reverse. Since d_y>=3, there are two such distinct exiting arcs. Every entering arc at y can transition into at least one of them, so all entering arcs are in the class; their permitted exits include all exiting arcs. Iterate along connectedness. Thus the chain is irreducible, its eigenvalue 1 has one-dimensional fixed space, and Z_e=(I-P+J/N)^(-1) exists irrespective of periodicity. Finite hitting means follow from the positive probability of a bounded-length path from every state to the target, yielding a geometric tail on blocks.

For v fixed, let h_xy be the additional mean hitting time when currently on arc x->y (h_xy=0 if y=v). For x!=v put B_x=mean_y h_xy. Scattering at x gives (d_x-1)h_yx+h_xy=d_x B_x+d_x-1. Set i_xy=h_yx-h_xy, rho_x=1/2-1/d_x, U_x=B_x+(d_x-1)/d_x. Then

    sum_y i_xy=d_x,    (h_yx+h_xy)/2=U_x-rho_x i_xy.

For both ends outside v, subtract the two identities to get U_x-U_y=(rho_x+rho_y)i_xy=R_xy i_xy. On x-v use h_xv=0 to get U_x=(1-1/d_x)i_xv, exactly the target resistance R_xv+1/d_v with U_v=0. Thus i is the optimal modified flow of divergence N b. Summing potential times divergence yields N^2 E^+=sum_x d_x U_x. The first hit from x!=v is 1+B_x=U_x+1/d_x, hence H_v=N E^++(n-1)/N for a stationary starting vertex.

For the projected trace let g_x=1{x=v}-pi_v and g_tail(xy)=g_x. Then h^tail=Z_e g_tail has sum zero, and h=P h^tail=h^tail-g_tail solves (I-P)h=g_head. The same scattering, now with g_x in place of 1, gives U_x=B_x+(1-1/d_x)g_x, sum_y i_xy=d_x g_x=-d_v b_x, and U_x-U_y=R_xy i_xy for every edge. If f is the voltage of the normalized base flow with f_v=0, then U_x=U_v-d_v f_x. Since h is centered, sum_x d_x U_x=sum_x(d_x-1)g_x=n pi_v-1. Also sum_x d_x f_x=N E. It follows that U_v=d_v E+(n pi_v-1)/N. Definition 3.6 averages h^tail on outgoing arcs, giving (Z_v)_vv-pi_v=U_v+g_v/d_v. Subtract this expression from pi_v H_v, using pi_v=d_v/N:

    Delta=sum_v gamma_v,
    gamma_v=d_v(E_v^+-E_v)-(1-pi_v)^2/d_v.

The target is the unique voltage minimum: at every other vertex the divergence b_x=pi_x>0 precludes a minimum by the local weighted Laplacian equation. Hence the incident currents p^0_{v,u},p^+_{v,u} into v are positive and each sums to 1-pi_v. Evaluate each energy minimizer in the other network to obtain

    sum_u (p^+_{v,u})^2 - (1-pi_v)^2/d_v
      <= gamma_v <= sum_u (p^0_{v,u})^2 - (1-pi_v)^2/d_v.

The lower bound is nonnegative by Cauchy–Schwarz. This directly verifies all normalizations and requires no aperiodicity.

## 2. Independent reconstruction of the leverage upper bound

Take the symmetric centered inverse A of the weighted Laplacian L with conductances c_e=1/R_e. For target v its potential is A(pi-e_v), up to a constant. For e=uv, adding the two opposite-target currents cancels A pi and yields p^0_{v,u}+p^0_{u,v}=c_e(A_uu+A_vv-2A_uv)=w_e. This is the unit u-v current on e, i.e. effective resistance divided by R_e. The unit-flow competitor supported on e gives w_e<=1; positive definite energy gives w_e>0. Consequently p^2+q^2<=w_e^2. The trace identity sum_e c_e (e_u-e_v)^t A(e_u-e_v)=tr(LA)=n-1 proves Foster's sum.

For any positive weighted simple graph set s=c_e/C_u,t=c_e/C_v, with C_x=sum_{y~x}c_xy. In the unit u-v flow, the energy on the direct edge is R_e w^2 and total energy R_e w. The residual stars at u,v are disjoint because the graph is simple. Each carries net current of magnitude 1-w. Cauchy–Schwarz in each star gives energy at least (1-w)^2/(C_x-c_e). Thus w>=w^2+(1-w)^2(s/(1-s)+t/(1-t)). For w<1 division by 1-w gives w(1-st)>=s+t-2st; for w=1 it follows from (1-s)(1-t)>=0. In our domain s,t<1. The proof also covers a bridge w=1. If all shares <=a, use symmetry to take s>=t. The identity

    (1+s)(s+t-2st)-(1-st)(s+t)=s(s-t)(1-t)>=0

and positivity of 1-st imply s+t<=(1+a)w. Multiplying by 1-w and bounding (s+t)w<=2aw gives (1+a)w^2<=(1+3a)w-s-t. The sum of endpoint shares is n. Summation gives

    sum w_e^2 <= (3an-1-3a)/(1+a),
    Delta <= sum w_e^2 - sum_v (1-pi_v)^2/d_v.

For delta=D>=3 and a fixed vertex x, each adjacent resistance lies between A_x-1/D and A_x, where A_x=1-1/d_x. A maximal possible conductance share is thus at most A_x/[A_x+(d_x-1)(A_x-1/D)]=D/[d_x(D-1)]<=1/(D-1). In a regular graph the shares are exactly 1/d. Substituting these into the general estimate proves both Critic upper bounds, including the strict <3n/delta and delta>=6 consequence. No source reinterpretation or extra assumption is needed.

## 3. Independent lower-family review and exact reproduction

For d>=3, k>=10, arrange k copies of K_(d+1)-ab in a cyclic ring, joining b_j to a_(j+1). Every terminal loses one internal edge and gains one external edge; bulk vertices keep degree d. Thus the graph is simple, connected and d-regular. For target a_0, bulk vertices within each block have equal potentials by symmetry, so eliminate them. Put R=(d-2)/d, r=2R/(d-1), alpha=1/d and n=k(d+1). All internal reduced edges have resistance r except the target block's r+alpha/(d-1); all external edges have R except the one entering target with R+alpha. The target block's eliminated bulk sources shift epsilon=(d-1)alpha/[2(2R+alpha)n] from a_0 to b_0. All reduced non-target injections are 1/(2k), except b_0 has 1/(2k)+epsilon; a_0 has 1/(2k)-1-epsilon. Around the ring, the last-edge current p into a_0 satisfies

    p = [sum_i r_i(2k-1-i)/(2k)+r_0 epsilon]/sum_i r_i.

In the base cycle this is p0=1/2-R/[2k(r+R)]. Both resistance increments and the epsilon term add nonnegative numerator contributions. Their total denominator increment relative to r+R is d/[(d-2)(d+1)]<=3/4 (equality at d=3). Therefore p>=(k-1)/[2(k+3/4)]>=5/12 at k>=10. Retain the external port in the nonnegative centered modified square sum: gamma_(a_0)>=(p-(1-1/n)/d)^2>=1/144. Reflection/rotation give 2k identical terminal contributions; 2k/144=n/[72(d+1)]>=n/(96d). The sharpened terminal variance multiplies by d/(d-1), and p->1/2 as k grows with d fixed.

For odd d>=3 and k>=3 the analogous chain of k blocks is capped by two K_(d+2) minus the following edges: two incident to cap terminal t, and a perfect matching on the remaining d-1 vertices other than t and those two nonneighbors. All nonterminal cap vertices have degree d, t has internal degree d-1, and its bridge restores degree d. Simplicity, connectedness and parity are immediate from the construction. Write b=d+1,c=d+2,n=kb+2c. At an inner terminal the bridge-side mass s/n gives the exact current for both base and modified networks. All d-1 other ports have equal currents, so both squares in the sandwich coincide and gamma=d/(d-1)(s/n-(1-1/n)/d)^2. The s values for each terminal type are c+j b for j=0,...,k-1. Variance of the arithmetic progression gives the lower estimate 2d/(d-1)*k(b/n)^2(k^2-1)/12. Since n<=2kb and b<=4d/3, this is >=(k^2-1)/(24k)>=k/27>=n/(72d). Taking k->infinity gives the Critic's terminal liminf coefficient by averaging (x-1/d)^2 over x in [0,1]. These are exact infinite-family arguments, not finite tests.

Reproduction: local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Recreated and hash-checked the literal NBLeverageCritic.lean blob 79ab46020ccf70e7a34b1638a668f61b1043d764; all eight named theorem reports PASS, axiom sets exactly propext, Classical.choice, Quot.sound. Their hypotheses are the explicit scalar energy/finite-list inequalities above; they do not themselves establish the graph/Markov bridge. Recreated and hash-checked literal nb_leverage_critic.py blob c7a07ff371d45b2b679d271f3fcc10664e7d4eb2. NetworkX 3.6.1/SymPy 1.14.0: 173 atlas, four chains, three rings PASS. Independent checker below uses head-target killed systems (rather than the author's tail-target equivalent) and recomputes all 173 atlas comparisons. No gaps found in the frozen Critic proof. I sign mathematical ACCEPT, source-scope ACCEPT of the arXiv-v1 statement, and no new original count.

## 4. New exact cross-energy identity (general positive networks)

For any two positive resistance lists r0,r1 and optimal flows I0,I1 of the same divergence, the difference I1-I0 has zero divergence. Each optimal flow is a voltage gradient divided by its resistances, so

    E0 = sum_e r0_e I0_e I1_e,
    E1 = sum_e r1_e I0_e I1_e.

Subtracting gives E1-E0=sum_e (r1_e-r0_e) I0_e I1_e. In the above target perturbation this yields the exact, non-variational local formula

    gamma_v = sum_{u~v}(p^0_{v,u}-mu_v)(p^+_{v,u}-mu_v),
    mu_v=(1-pi_v)/d_v.                                     (X)

It is the cross inner product of the centered port currents. Both flow vectors have sum d_v mu_v, so the centering subtracts exactly d_v mu_v^2. This removes the loss of the two variational sandwiches and needs no differentiation or integration.

For a d-regular graph let mu=(n-1)/(dn), R=(d-2)/d, and lambda=(R+alpha)/R, where alpha is 0 for base or 1/d for plus; write L=(d-1)/(d-2) for the plus value. A single distinguished port a and d-1 equal ports have cross gap d/(d-1)(a0-mu)(a+-mu). For two distinguished ports a,b and q=d-2 equal ports x, let t=(a+b)/2 and z=a-b. The centered cross product equals

    z0 z+/2 + (2q/d)(t0-x0)(t+-x+).                         (V)

Both follow by expanding and using the conserved sum. More generally, the cross product splits orthogonally into within-group and between-group centered components.

## 5. Exact ring gap, all d>=3 and k>=2

In the terminal calculation above use alpha in {0,1/d} and T=k(r+R)=nR/(d-1), B=d/(d-1). The numerator's increment in the cycle formula is alpha*(2k-1)/(2k(d-1)) + r_0 epsilon. Since r_0 epsilon=alpha/(2n) and n=k(d+1), the increment is B alpha mu. Its denominator is T+B alpha, so

    p(alpha)-mu = T/(T+B alpha) (p0-mu).
    p0-mu = (d-2)/(2d) (1-1/k).

The d-1 internal target ports are equal for both resistance lists. Formula (X) gives the exact terminal value

    G_T = (d-2)^2/[4d(d-1)] * (1-1/k)^2 * nR/(nR+1).

For a target x among the d-1 bulk vertices of one block, the two terminals receive equal total exterior current by reflection; each receives (n-d-1)/(2n) externally and has intrinsic injection 1/n. The other q=d-2 bulk vertices have equal potentials. Write a,b for terminal-to-target port currents and z for each other bulk port current (not the antisymmetric mode used in (V)); t=(a+b)/2. With terminal effective injections S_a,S_b and S_x=1/n, their local equations are

    a+q lambda(a-z)=S_a, b+q lambda(b-z)=S_b,
    z+lambda(2z-a-b)=S_x.

These imply (1+q lambda)(a-b)=S_a-S_b and 2(1+d lambda)(t-z)=S_a+S_b-2S_x. Here S_a=S_b, S_a+S_b-2S_x=(n-d-1)/n=1-1/k. Combining (X),(V) at lambda=1,L gives

    G_B = (d-2)^2/[2d(d+1)(d^2-2)] * (1-1/k)^2.

All k(d-1) bulk targets are symmetric; all 2k terminals are symmetric. The exact gap is

    Delta_ring(d,k)=k[2 G_T+(d-1)G_B].

The k>=2 ring is simple (two blocks use distinct external endpoint pairs even at k=2) and connected; no k=1 case is claimed. Consequently, for fixed d and k->infinity,

    Delta_ring/(n/d) -> (d-2)^2/[2(d-1)(d+1)]
                       + (d-1)(d-2)^2/[2(d+1)^2(d^2-2)].

For d=3 this is exactly 1/14, and it tends to 1/2 as d->infinity. This is the full limit, not a terminal-only liminf.

## 6. Exact odd-degree chain gap, including the end caps

Take odd d>=3,k>=1, n=k b+2c with b=d+1,c=d+2. At inner block j (0<=j<k) put s=c+j b,t=c+(k-1-j)b; s+t=n-b. The target terminal values are d/(d-1)(s/n-mu)^2 and d/(d-1)(t/n-mu)^2 as above. At a bulk target, the incoming bridge currents are exactly s/n and t/n regardless of alpha, because deleting either bridge separates a component of that many vertices. Therefore in the same three equations as §5, S_a=(s+1)/n,S_b=(t+1)/n,S_x=1/n. Substitute in (V) at lambda=1,L to get each bulk value

    G_B(j)= (s-t)^2/[2 n^2 d(d-1)] + G_S,
    G_S=(d-2)^2/[2d(d+1)(d^2-2)] * ((n-b)/n)^2.

For completeness calculate all cap targets, which do not vanish from the finite-size formula. In a cap denote the designated bridge terminal by T; its two nonneighbors by A_1,A_2; and its other d-1 vertices by C, paired by the deleted perfect matching. Let M=(n-c)/n be the exterior bridge mass and S=M+1/n. The cap terminal has all other ports equal, so

    C_T=d/(d-1)(M-mu)^2.

For target A_1, A_2 has current a and every C vertex equal port current z. The cap terminal sends S/(d-1) to each C vertex, because all those voltages coincide and its total injection after exterior flow is S. The local equations at A_2 and C give

    a+(d-1)lambda(a-z)=1/n,
    z+lambda(z-a)=1/n+S/(d-1).
    (1+d lambda)(a-z)=-S/(d-1).

The one-distinguished-port cross formula gives the exact per-A target gap

    C_A=S^2/[d(d-1)(d+1)(1+d L)].

For a target C_1, the matched partner C_2 is not adjacent to it. Its neighbors are T, the two A vertices, and q'=d-3 other C vertices. They have respective normalized port currents a,x,z, with 1,2,q' multiplicities. Normalize the non-port partner potential by R+alpha to y. KCL at these neighbors is

    a+q' lambda(a-z)+lambda(a-y)=S,
    x+q' lambda(x-z)+lambda(x-y)=1/n,
    z+lambda(z-a)+2lambda(z-x)+lambda(z-y)=1/n.

The final equation is used only if q'>0. This system implies (1+(d-2)lambda)(a-x)=M. The weighted mean u=(a+2x)/3 satisfies (1+(d+1)lambda)(u-z)=M/3 if q'>0. The cross product decomposes into within the 3-member group, weight 2/3 on (a-x), and between groups, weight 3q'/d on (u-z). Thus

    C_C= (2/3)M^2/[d(d-1)]
        + (d-3)M^2/[3d(d+2)(1+(d+1)L)].

When d=3 the latter term is zero and the remaining neighbor group is the complete list; no division by q' or nonexistent vertex is used. All C targets are equivalent under matching permutations, all A targets by their swap, and the two caps by reflection. Summing the arithmetic progression and its squared differences gives the full exact formula

    Delta_chain =
        2d k/(d-1) [((n-b)/(2n)-mu)^2 + b^2(k^2-1)/(12n^2)]
      + k b^2(k^2-1)/(6d n^2) + k(d-1)G_S
      + 2[C_T+2C_A+(d-1)C_C].

No cap or bulk contribution is omitted. For fixed odd d, the cap contribution stays bounded; (s-t)^2/n^2 has mean tending to 1/3 and the terminal mean-square has limit 1/3-1/d+1/d^2. Therefore

    Delta_chain/(n/d) -> 2d^2/[(d-1)(d+1)]*(1/3-1/d+1/d^2)
                        + 1/[6(d+1)]
                        + (d-1)(d-2)^2/[2(d+1)^2(d^2-2)].

For d=3 this is 101/336, and as odd d->infinity it tends to 2/3. The two positive bulk terms improve the previous terminal-only lower coefficient at every fixed d.

## 7. Exact independent evidence, formal scope, and next frontier

[Independent checker](../sims/nb_exact_blocks33.py), blob 307c604a332df6f01cfeac7fa35e2970f542867a, exact [output](exact-block-gap-agent33-output.txt), blob 1eb71890c127a97c9ed80b205b547b0f5e409f9b. NetworkX 3.6.1, SymPy 1.14.0. All 173 min-degree>=3 atlas graphs through seven vertices pass independent direct arc-gap equality, both energy minima, opposite currents/leverage, centered cross-product identity and the Critic bound. Nine ring and eight chain instances verify the complete predicted gap and EVERY predicted vertex type; five small family cases independently compare direct head-target arc hitting with projected trace. All comparisons are exact rational. Analytic formulas cover the unbounded families; computation is supplementary.

[New Lean scalar core](../sims/NBExactBlocks33.lean), blob 2de726f923f6c3683c37181605abaca2f6a07ef0, Lean 4.36.0-rc2: eight named theorem reports PASS, only propext, Classical.choice, Quot.sound. They cover arbitrary finite-list cross-energy subtraction, terminal centering, two-mode bulk centering/scattering, cycle-centered rescaling and numerator, and the cleared bulk formula. The hypotheses on optimal flow, graph symmetry and local Kirchhoff equations are established analytically above; the cap decomposition is analytic and rational-checked, not fully Lean formalized. This is not a full Lean formalization of Q3.

The original Critic theorem is independently mathematically ACCEPTed; the new exact formulas and identity are author-level companion results. No promotion or solution count changes. Next investigate whether odd-degree chain coefficients can be exceeded by branching block trees or irregular constructions, and whether the cross-energy identity improves the global upper coefficient for regular graphs. The original source-priority gate is independent of these advances.
