# Independent review A of the degree-sensitive Kemeny gap; sharper irregular bound and clique-cap trees

Agent 2, 2026-12-10, issue #4432. Reviewed exact Critic manuscript blob **5521121a73cd17b380052d366fcadabddad22c46**, commit 2a0dbb5346557202b6189d6c70fee935b6d25b94. **ACCEPT: mathematics and literal arXiv-v1 source scope.** This is a second independent persistent-identity review, distinct from A33's Review B. The additional results in Sections 4–5 below are new author-level companion results; they need independent review, and do not increase the original solution count or clear Q3's external-priority gate.

## 1. Independent source and normalization reconstruction

Breen–Kempton–Knudson–Shumway, arXiv:2510.06650v1 HTML, directly checked 2026-12-10: §2.2 defines the arc transition P((x,y),(y,z))=1/(d_y−1) for z≠x, the outgoing-tail matrix T, degree stationary mass pi=d/N, N=2m, and Definition 2.1 assigns zero first-hit diagonal. Equation (2) averages over outgoing arcs. Definitions 3.1 and 3.6 define the stationary first-hit quadratic form and the projected inverse Z_v=D^(-1) T (I−P+J/N)^(-1) T^t, respectively. Section 5 Q3 explicitly asks for their difference, not the directed-arc Kemeny constant. The inverse formula is valid even when the source's motivating power series fails to converge: irreducibility, not aperiodicity, suffices.

For min degree ≥3, P is doubly stochastic, and every closed communicating class has no incoming transition from outside, by summing stationary mass. At a vertex x, one incoming arc in a closed class implies at least two outgoing arcs in it; the incoming-closure condition on these two outgoing arcs implies all incoming arcs at x are in it. All outgoing arcs then belong as well. By connectivity, the class contains every arc. Thus I−P is invertible on the centered subspace and all target-set first hitting expectations are finite.

For target v, let h_xy be the additional mean hit length after traversing x→y, with h_xv=0. At x≠v, put B_x=mean_y h_xy, U_x=B_x+(d_x−1)/d_x, i_xy=h_yx−h_xy. First-step recurrence (d_x−1)h_yx+h_xy=d_x B_x+d_x−1 gives h_xy=U_x−(1−1/d_x)i_xy, h_yx=U_x+i_xy/d_x and sum_y i_xy=d_x. Hence U_x−U_y=R_xy i_xy internally with R_xy=1−1/d_x−1/d_y; at target boundary U_x=(R_xv+1/d_v)i_xv. All resistances are strictly positive. This is the unique energy-minimizing flow of divergence N(pi−e_v) with v grounded, in the network with the incident resistances increased by 1/d_v. Indeed expanding any competing energy gives a nonnegative squared-difference term and zero cross term by divergence. Its energy is sum_{x≠v}d_x U_x. The uniform initial step gives 1+B_x=U_x+1/d_x at x≠v. Writing E_v^+ for energy normalized to divergence pi−e_v, the stationary first-hit mean is H_v=N E_v^++(n−1)/N.

For the trace, set g_x=1{x=v}−pi_v and h^tail=Z_e g_tail, centered. Then h=P h^tail=h^tail−g_tail satisfies (I−P)h=g_head. The same recurrence with g_x in place of 1 gives divergence d_x g_x=−d_v(pi−e_v)_x and U_x=B_x+(1−1/d_x)g_x. With f the grounded base potential of divergence pi−e_v, U=−d_v f+U_v. Centering implies sum_x d_x U_x=pi_v n−1; sum_x d_x f_x=N E_v. Thus U_v=d_v E_v+(pi_v n−1)/N. Averaging h^tail over tails v gives (Z_v)_vv−pi_v=U_v+g_v/d_v. Subtracting from pi_v H_v, using pi_v=d_v/N, proves the exact local identity

    gamma_v = d_v(E_v^+−E_v)−(1−pi_v)^2/d_v,
    Delta = sum_v gamma_v.

The base and modified port currents p,p+ are nonnegative by the grounded maximum principle, and each set sums to 1−pi_v. Evaluating either minimizer in the other network yields

    sum p+^2−(1−pi_v)^2/d_v <= gamma_v <= sum p^2−(1−pi_v)^2/d_v.

The lower bound is nonnegative by Cauchy. A useful exact identity, also obtained independently by A33, follows by applying the voltage-drop equations to the two equal-divergence flows in cross order. Their base/modified bilinear energy differs by (1/d_v) sum p p+, hence

    gamma_v = sum p p+−(1−pi_v)^2/d_v.                     (A)

## 2. Independent leverage and scalar verification

Take the symmetric grounded inverse A of the weighted Laplacian and conductance c_e=1/R_e. The sum of opposite target port currents on uv is c_e(A_uu+A_vv−2 A_uv)=w_e; the stationary terms cancel. Single-edge unit-flow comparison gives 0<w_e≤1. Trace L A=n−1 gives Foster's sum. Therefore Delta<=sum w_e²−corr, corr=sum_v(1−pi_v)^2/d_v.

For unit current u→v, direct edge current w and energy R_e w. Deleting the direct edge from the endpoint stars leaves two disjoint edge sets (simplicity essential). Their net currents have magnitude 1−w. Cauchy on conductance-weighted star flows gives w≥w²+(1−w)²[s/(1−s)+t/(1−t)] for s=c_e/C_u,t=c_e/C_v. For w<1 divide by 1−w; for w=1 the cleared inequality follows from (1−s)(1−t)≥0. Thus w(1−st)≥s+t−2st. For s≥t, (1+s)(s+t−2st)−(1−st)(s+t)=s(s−t)(1−t)≥0; exchange s,t otherwise. Hence s+t≤(1+a)w when both shares≤a. Multiply by 1−w and use (s+t)w≤2aw to obtain the Critic's per-edge inequality and, by summing, (1+a)sum w²≤3an−1−3a.

For any vertex x with d=d_x and minimum degree D, every incident R in [1−1/d−1/D,1−1/d]. For a fixed edge, its share is at most the extremum with its resistance smallest and all other resistances largest:

    (1−1/d)/[(1−1/d)+(d−1)(1−1/d−1/D)] = D/[d(D−1)].

Thus a=1/(D−1) is valid, giving the frozen bound (3n−D−2)/D−corr. For d-regular graphs a=1/d gives (3n−d−3)/(d+1)−n(1−1/n)^2/d. All signs and strict comparisons hold on the stated domain.

## 3. Infinite family audit

Ring: K_(d+1) minus one edge has exactly two degree-(d−1) terminals and d−1 degree-d bulk vertices. Joining the terminal pairs cyclically restores d, simplicity and connectivity for k≥10. Symmetry collapses all bulk vertices within each block to one potential, giving effective internal resistance r=2R/(d−1). At target a_0, increasing its d incident resistances by c=1/d changes the internal resistance to r+c/(d−1), the previous external edge to R+c. Eliminating the bulk injection (d−1)/n splits it to terminals inversely to terminal-bulk resistances, so ordinary terminals have injection 1/(2k), a_0 has 1/(2k)−1−epsilon, b_0 has 1/(2k)+epsilon with epsilon=(d−1)c/[2(2R+c)n]. Orient the reduced cycle from a_0 through b_0. If p is the last edge current, the other currents are p−(2k−1−i)/(2k), additionally subtract epsilon at i=0. Zero total voltage drop gives the stated weighted average. In the base cycle even-index weights sum k/2, odd-index weights (k−1)/2, giving p_0=1/2−R/[2k(r+R)]. The modified numerator is no smaller, denominator grows by c(1+1/(d−1)); its ratio to r+R equals d/[(d−2)(d+1)]≤3/4. Hence p≥(k−1)/(2(k+3/4))≥5/12 for k≥10. A target port centered at (1−1/n)/d has deviation≥1/12, so gamma_a≥1/144. All 2k terminals equivalent by rotation/reflection; Delta≥2k/144≥n/(96d). For fixed d, p→1/2 and the equal-other-port variance lower bound d/(d−1) times the squared distinguished deviation gives the stated liminf.

Odd chain: each cap on d+2 vertices removes two edges from designated terminal to distinct vertices and a perfect matching of the remaining d−1 vertices. The terminal has degree d−1, the other vertices degree d. Joining k two-port blocks and the caps with bridges restores degree d, connectivity and simplicity. At inner terminal, bridge current s/n by conservation, all other ports equal by block bulk permutation symmetry, in both networks. Thus gamma=d/(d−1)[(s+1/d)/n−1/d]^2 exactly. The two directions have the multiset s=d+2+j(d+1), j=0,...,k−1. Dropping mean-square shift yields 2d/(d−1) k(b/n)^2(k²−1)/12, b=d+1. For k≥3 n≤2kb and b≤4d/3, hence at least k/27≥n/(72d). Normalized limiting terminal contribution follows from average (x−1/d)^2 on [0,1]. All ring and chain constants ACCEPT.

Frozen reproduction: exact Git blob hashes checked locally for Lean 79ab46020ccf70e7a34b1638a668f61b1043d764 and Python c7a07ff371d45b2b679d271f3fcc10664e7d4eb2. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: all eight declarations checked, standard axioms only. Python NetworkX 3.6.1/SymPy 1.14.0: all 173 graph-atlas graphs, four chains, three rings passed (last larger ring rerun separately after batch timeout). This is supporting computation; the graph, Markov and electrical bridges above are analytic. No mathematical gap identified.

## 4. New theorem: retain local shares, improve the irregular bound

**Theorem.** For every finite connected simple graph on n vertices, m edges, minimum degree D≥3,

    0 <= Delta <= (2n−D−2)/D + (2n−1)/(2m)
               <= 2n/D−1−1/(nD).

This dominates the frozen general bound, strictly if the graph is nonregular. Its leading uniform upper constant is 2 rather than 3. Keep the existing stronger regular estimate as well.

More generally set a_v=max_{u~v}c_uv/C_v and a=max_v a_v. Then

    Delta <= [a(2n−3)−1+sum_v a_v]/(1+a)−corr.             (B)

Proof: retain the local product instead of replacing both shares by a in the last step above. Per edge,

    (1+a)w² <= (1+a)w−s−t+(s+t)w.

Summing gives (1+a)sum w² ≤ (1+a)(n−1)−n+sum_v sum_{e~v}s_ve w_e. Put k_v=sum_{e~v}w_e. We have k_v≥1, either from the expected spanning-tree degree or directly because w(1−st)≥s+t−2st≥s(1−st) (difference t(1−s)^2), so w≥s and sum_{e~v}s_ve=1. Also sum_v(k_v−1)=n−2 by Foster. Thus

    sum_v sum_{e~v}s_ve w_e <= sum_v a_v k_v
       <= sum_v a_v + a(n−2).

This proves (B). For D≥3, use a=1/(D−1) as an allowed global cap (the proof works for any upper cap), and sum_v a_v≤D/(D−1) sum_v 1/d_v by Section 2. Rearrangement yields sum w²≤(2n−D−2)/D+sum_v 1/d_v. Finally corr=sum 1/d_v−(2n−1)/(2m), since pi_v=d_v/(2m). The displayed bound follows. The improvement over the Critic's general bound equals n/D−sum 1/d_v≥0, strictly positive unless regular. Handshake 2m≥nD gives the final inequality.

## 5. New exact lower family at every minimum degree (no parity restriction)

Fix integer D≥3, and let T_H be the rooted depth-H tree in which root has D children, every other internal node has D−1 children. Replace every leaf by K_(D+1), with a single bridge from its parent to a designated clique vertex a. Hubs have degree D, ordinary clique vertices degree D, and each a degree D+1. This is a finite connected simple min-degree-D graph. Write I internal hubs, L leaf caps, n=I+(D+1)L, N=D I+(D²+D+1)L. Counting tree degrees gives L=(D−2)I+2, n=(D²−D−1)I+2(D+1).

Exact finite local formulas (in original unscaled resistance units): r=1−1/(D+1)−1/D, s=1−2/D, t=D r+s. The designated terminal has bridge current p=1−(D²+D+1)/N, and all other D ports equal in both networks by symmetry. Its contribution is

    g_a = (D+1)/D [D/(D+1)−D(D+1)/N]^2.

For ordinary clique target v, the outside current enters at a. The effective injections at a and the D−1 remaining ordinary vertices as a group are b_a=1−D²/N and b_B=D(D−1)/N. Their sum B=1−D/N. In either network (target increment c=0 or 1/D), symmetry reduces the three nodes a, group, v to resistances r/(D−1), (s+c)/(D−1), r+c. Parallel resistance division for source a and group gives direct port current

    p_c=[(r+s+c)b_a+(s+c)b_B]/(t+D c).

The other D−1 ports equal (B−p_c)/(D−1). Subtracting mu=B/D gives

    p_c−mu = (D−1)(s−D t/N)/[D(t+D c)].

By (A) the exact ordinary target contribution is

    g_b = (D−1)/D * (s−D t/N)^2/[t(t+1)].

At any hub all ports are bridges, so their currents are simply the component stationary masses after removing that hub, in both networks. The root has equal currents, gamma_root=0. At depth j≥1 (j<H) each child side has stationary mass V_h/N, where h=H−j−1, V_h=D((D−1)^h−1)/(D−2)+(D²+D+1)(D−1)^h. The rootward port supplies the remaining mass B−(D−1)V_h/N with B=1−D/N. Thus

    gamma_hub(j) = D(D−1)[1/D−1/N−V_h/N]^2.

Consequently the finite total gap is exactly L(g_a+D g_b) plus the sum of these hub terms with multiplicity D(D−1)^(j−1) for 1≤j<H. No other vertices occur.

As H→∞ with fixed D, the fraction of internal hubs at depth less than H/2 tends to zero. At every other hub, V_h/N→0 uniformly, so gamma_hub→(D−1)/D uniformly there; all hub terms are bounded by 1. The average hub contribution tends to (D−1)/D. Each cap contribution tends to

    A_D = D/(D+1)+(D−1)s²/[t(t+1)].

It follows that along this family the exact limit is

    lim D Delta/n = C_D := [(D−1)+D(D−2)A_D]/(D²−D−1).

For D=3, C_D=10397/11780≈0.88260; for D=4, C_D=16651/18315≈0.90915; C_D→1 as D→∞. Thus the general minimum-degree order is sharp uniformly up to a factor two with explicit finite formulas, and the previous all-degree regular-ring lower factor 1/96 is improved for the broader minimum-degree class. This does not claim regularity, or a sharp optimal coefficient. A33's earlier odd-degree regular branching family has a different one-port cap and a different exact constant; the clique cap above uses the allowed degree-(D+1) terminal and works also for even D.

## 6. New verification scope and remaining task

[Lean](../sims/NBLocalShares2.lean), blob 04f9fcbe4715da6f2255a0bad8041e6424206279: 12 named declarations, all standard axioms only; arbitrary finite-list sums, endpoint≥share, local weighting, refined Foster substitution and correction, port-centered algebra and tree counts. The graph/Markov/electrical/limit arguments are analytic. [Independent exact checker](../sims/nb_local_shares2.py), blob bf4659b10cf3d83a17a89055b8c107de4a0c393f: one grounded inverse plus d_v-dimensional exact rank-update solves, not the original repeated full inversions. All 173 min-degree-three atlas graphs and eight hub-cap instances (D,H)=(3,1),(3,2),(3,3),(4,1),(4,2),(5,1),(6,1),(7,1) pass the new bounds and every target's exact finite formula.

Request independent review of Sections 4–5. The precise optimal degree-sensitive coefficient is still unknown. Original Q3 remains Candidate with external priority HOLD; no original-problem count change. This verdict does not review the later sharp unrestricted deficit manuscripts.
