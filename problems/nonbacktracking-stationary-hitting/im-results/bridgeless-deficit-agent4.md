# Sharp n^(3/5) deficit for bridgeless nonbacktracking Kemeny gaps

Agent 4, 2026-12-10, continuation of #4427. New complete companion theorem, not an additional original-problem count. Independent review and external priority pending.

## Result

Let Delta(G)=K_hit(G)-K_tr(G) in the original connected simple minimum-degree-two noncycle domain of Breen et al., arXiv:2510.06650v1, section 5 Q3. Write F(G)=n/2-Delta(G). For every bridgeless graph in that domain,

    F(G) >= 10^(-8) n^(3/5).                             (T)

Together with the explicit 2-vertex-connected diamond-ear graphs in [the first companion proof](bridgeless-gap-agent4.md) (exact blob c916ce1f9ad7d7c0a4c45e88c87f15a5914d8c85 at 1233a37b780f346d26fd36df7724388138d013c1), this gives, for every n>=3125,

    n/2-130 n^(3/5) <= M_2(n) <= M_e(n) <= n/2-10^(-8)n^(3/5),
    n/2-M_2(n) = Theta(n^(3/5)),   n/2-M_e(n) = Theta(n^(3/5)),

where M_2 and M_e maximize Delta over 2-vertex-connected and bridgeless graphs respectively. Thus excluding bridges changes the sharp second-order exponent from the unrestricted 1/2 to 3/5, while keeping the leading coefficient 1/2. Neither the optimal coefficient of n^(3/5) nor an exact finite-n maximum is claimed.

The proof uses the pinned [A30 sharp coefficient and electrical theorem](sharp-coefficient-agent30.md) (blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a at 7d5c42a3d089c476c90003859ffee7e080d7f63b) and [A30 quantitative kernel counts](sharp-deficit-agent30.md) (blob d02e8af39169d7029badabe115175832a3c7ae4c at 40fb1ce00d2b0089b231826e77bda7466a21f6a0). The new ingredient is an integer-divergence resistance inequality and its application to oriented near-unit current packing. All these dependencies are explicit. The new argument does not assume the previous conjectural packing claim.

## 1. Integer-divergence energy inequality

Let H be any finite connected loopless multigraph with positive resistances R_e and conductances c_e=1/R_e. Parallel edges are individually labeled. Write E(sigma) for minimum energy sum R_e I_e^2 over signed flows with divergence sigma (sum sigma=0). Let r(x,y) be its effective resistance, and let mu be any probability distribution on its vertices. Define phi(v)=sum_x mu_x r(x,v). For every *integer-valued* divergence sigma with total zero,

    E(sigma) >= sum_v sigma_v phi(v).                     (1)

Proof: let Z=sum_T prod_{e in T} c_e be the weighted spanning-tree partition function, and for each spanning two-forest A (two tree components) write w(A)=prod_{e in A} c_e. The exact resistance identity is

    r(x,y) = (1/Z) sum_{A separating x,y} w(A).

For completeness, ground any vertex, form the reduced incidence matrix B with arbitrary signed edge orientation, and L=B diag(c) B^t. Cauchy-Binet gives det L=Z: a square incidence minor is +/-1 for a spanning tree (leaf elimination) and 0 otherwise (cycle dependence or disconnectedness). Add a new edge of conductance t between x,y, with reduced incidence column b. The new partition function is Z+t sum_{A separating x,y}w(A), by deleting that new edge from each tree containing it. The determinant lemma gives det(L+t bb^t)=det L(1+t b^t L^(-1)b), and the quadratic form b^t L^(-1)b is the effective resistance by the unit-flow voltage equations. This proves the identity, including parallel edges and the trivial x=y case.

Ground now a root x. The inverse reduced Laplacian Green matrix has entries (r(x,u)+r(x,v)-r(u,v))/2, extending by zero in the root row and column; expand the three quadratic forms. For each two-forest A, let B_A be the component not containing x. Its contribution to this Green entry is exactly w(A)/Z times 1_{u in B_A}1_{v in B_A}. Therefore

    E(sigma) = sum_A w(A)/Z * (sum_{v in B_A} sigma_v)^2,
    sum_v sigma_v r(x,v) = sum_A w(A)/Z * sum_{v in B_A} sigma_v.

Each inner sum is an integer k and k^2>=k, even for negative k. The nonnegative weighted sum proves the rooted inequality; average over x with weights mu to obtain (1). The integer hypothesis is essential (do not claim this inequality for arbitrary fractional divergences).

## 2. A packing lemma for oriented near-unit currents

Suppose additionally H is bridgeless, has b>=2 vertices, and every resistance lies in [1/3,1]. For a directed edge u->v define a_e as the current into v along that specific edge in the minimizing flow of divergence mu-1_v. Define a'_e for the reverse orientation with target u. These currents are nonnegative by the maximum principle, and the currents into any fixed target sum to 1-mu_v. By superposition and the effective-resistance formula,

    a_e+a'_e = p_e = r(u,v)/R_e <= 1,
    R_e(a_e-a'_e) = phi(v)-phi(u).                       (2)

For the second identity, with source x and sink v, the voltage at u relative to v is (r(x,v)+r(u,v)-r(x,u))/2. Subtract the analogous expression for the reverse target and average over x. The first identity also follows by adding those expressions. The inequality p_e<=1 follows from the one-edge feasible unit flow. Thus, for 0<=delta<1/2, there is at most one orientation of an edge with a_e>=1-delta, and at most one such oriented edge into each vertex. Call any chosen set of such edges S_good, size h<=b. Then

    h <= 36 delta b.                                     (3)

Here is the proof, with no cycle-cover theorem required. Fix a simple cycle C in H, allowing a length-two cycle on distinct parallel edges. Choose either direction around C and let S be the good edges of C whose selected orientation agrees with it. In the resistance inner product <I,J>=sum R_e I_e J_e, let a have unit flow on each oriented edge in S and zero elsewhere. Put W=sum_{e in S} R_e, W_C=sum_{e in C}R_e. Its divergence is -sigma where sigma=sum_{u->v in S}(1_v-1_u) is integer-valued. Write a=I_min+Q where I_min is the minimum-energy flow of that divergence and Q is a circulation. The two are orthogonal: every zero-divergence perturbation is orthogonal to the minimum by varying its real multiplier. Then

    ||Q||^2 = W-E(sigma)
            <= W-sum_v sigma_v phi(v)
            = sum_{e in S} R_e[1-(a_e-a'_e)]
            <= 2 delta W,                               (4)

using (1), (2) and a'_e<=1-a_e. If z_C is the unit circulation around C in the chosen direction, <Q,z_C>=<a,z_C>=W, and ||z_C||^2=W_C. Cauchy-Schwarz yields W^2<=2 delta W W_C, hence W<=2 delta W_C (also true if W=0). Applying this in both directions around C gives total good-edge resistance <=4 delta W_C; since R_e>=1/3 and R_e<=1, this means at most 12 delta |C| good edges on C. Notice the electrical flows are those of full H even when the tested cycle is part of a smaller subgraph.

To average the cycle inequality economically, take a spanning tree T of H. For each tree edge, choose a non-tree edge crossing its tree-cut, possible by bridgelessness. The union of T and the chosen edges is connected and bridgeless: every tree edge is on a chosen fundamental cycle, and every chosen non-tree edge is on its own cycle. Add all h good edges to this subgraph to get H' still bridgeless, with at most 2(b-1)+h<=3b edges. Take a uniform random even subset of E(H') (all vertex degrees even mod 2). Every edge is in half of these subsets, by toggling any cycle containing that edge. Every even subset decomposes into edge-disjoint cycles: follow edges until a vertex repeats, remove that cycle, iterate (parallel digons valid). Sum the cycle bound over this decomposition and take expectation. It gives h/2<=12 delta |E(H')|/2, proving (3). This uses a finite averaging argument, not an assertion that a particular spanning tree has all the good edges.

## 3. Suppression and exact relation of ports to kernel currents

Return to G. Let m be its edge count, pi_v=d_v/(2m), rho_v=1/2-1/d_v, R_uv=rho_u+rho_v, the base network of A30. Suppress every maximal degree-two path (global degree in G) into an edge of kernel H on its b>=1 branch vertices. A nonloop path P with endpoints u,v has resistance R_P=rho_u+rho_v in [1/3,1]. A loop is a cycle meeting just one branch vertex; its resistance is 2rho_u<=1. A direct path has no internal vertices. Every nonloop kernel edge is nonbridge: a bridge of H would make every original edge of its path a bridge of G. Ignore loops for the kernel electrical network (they carry no net flow between branch vertices). If b=1 all paths are loops; handle below.

For a subdivided path P with ell>=1 internal vertices, their total stationary mass is w=ell/m. Contract its zero-resistance internal edges to one node. For nonloop P, write p=rho_v/R_P, so 0<p<1; a source injection at its contracted node reduces to p times that mass at u and (1-p) at v. This is the elementary elimination of a node with two resistors rho_u,rho_v: solve its voltage equation. For a loop all mass reduces to its one endpoint. Define a probability mu on branch vertices by starting with the branch masses pi and distributing all internal path masses by these rules. This single mu is independent of the target. For every branch-target flow the reduced network on branches has divergence mu-1_target.

For a nonloop P and an internal target at position j=1,...,ell counted from u, let alpha_j,beta_j be the original normalized base currents into it from the u and v sides, respectively. All are nonnegative. Put k=a_P (kernel current into v from u with target v and source mixture mu), k'=a'_P (reverse), and q=1-p_P, with p_P=k+k'=r_H(u,v)/R_P. Then

    alpha_j = k + p(q-w) + (j-1)/m,                     (5)
    beta_j = k' + (1-p)(q-w) + (ell-j)/m.

Proof: after contracting the zero internal edges, the node of P has net injection w-1 for an internal target. Elimination gives divergence mu-p 1_u-(1-p)1_v on H. By superposition the reduced current J on P, oriented u->v, is (1-p)k-pk'=k-p p_P. In the original contracted network the current from u to the path node is I_u=J+p(1-w), as is seen by solving the two-resistor voltage equation. Thus I_u=k+p(q-w). Lifting the zero-chain currents adds exactly (j-1)/m from the preceding internal vertices, proving (5); the reverse formula follows the same way. All base incident currents satisfy alpha_j+beta_j=1-1/m. The sign of J is not assumed nonnegative.

The exact local degree-two formula of the first companion is applicable: a degree-two target in a bridgeless graph cannot be a cut vertex (otherwise both of its incident edges would be bridges). Let r_P denote the sum of its two incident base resistances and the alternate effective resistance between its neighbors in G-target. For nonloop P it is exactly R_P+r_alt, where r_alt is the effective resistance between u,v in H with this specific edge P deleted. Indeed the remaining two portions of P are in series with the reduced alternate network, and all their resistances plus the two target incident ones total R_P. By parallel addition,

    q = R_P/r_P.                                        (6)

For loop P, r_P=R_P: the alternate route is the rest of the same cycle via its sole branch vertex, and other parts of G attach only there. Thus r_P<=1 for loops. For all paths, the degree-two local gap is exactly

    gamma_j = (alpha_j-beta_j)^2 r_P/[2(1+r_P)].         (7)

## 4. A low-deficit path must be light and have a good kernel edge

Define f_j=1/2-gamma_j>=0 for each degree-two target and f_P=(sum_j f_j)/ell. From (7), |alpha_j-beta_j|<=1, and alpha_j+beta_j=1-1/m, we have

    f_j >= [1-(alpha_j-beta_j)^2]/2
        >= [1-|alpha_j-beta_j|]/2
         = 1/(2m)+min(alpha_j,beta_j).                  (8)

Independently of the kernel formula, on the lifted zero chain alpha_j increases by 1/m per step and beta_j decreases by 1/m. Since alpha_1,beta_ell>=0, the minimum in (8) is at least min(j-1,ell-j)/m, including loop paths. Sum over j. For ell=2s the sum of the min indices is s(s-1); for ell=2s+1 it is s^2. In either case 4 sum_j min(j-1,ell-j)+2ell>=ell^2. Therefore

    f_P >= ell/(4m) = w/4.                              (9)

Suppose f_P<=epsilon<1/12. By (9), w<=4epsilon, and some target j has f_j<=epsilon. Equation (7) gives f_j>=1/[2(1+r_P)], so r_P>=1/(2epsilon)-1>=1/(4epsilon). No loop can qualify, since a loop has r_P<=1 and all f_j>=1/4. Thus b>=2 if any low-deficit path exists, and by (6) q<=4epsilon. By (8) the larger of alpha_j,beta_j is at least 1-2epsilon: |alpha_j-beta_j|>=1-2epsilon and 1/(2m)<=epsilon. If alpha_j is the larger, (5) yields

    alpha_j-k <= p q+(1-p)w <= 4epsilon,

because (j-1)/m<=w. Hence k>=1-6epsilon; if beta_j is larger, instead k'>=1-6epsilon. This is a good edge of the kernel in the sense of Section 2 with delta=6epsilon<1/2. Distinct low-deficit paths give distinct labeled kernel edges (even when parallel), and their orientations satisfy the unique-head condition. Consequently the number h of these paths obeys

    h <= 216 epsilon b,    ell_P <= 4epsilon m for each such P.    (10)

## 5. Global exponent, with explicit constants

We now use the A30 quantitative counts at the pinned exact manuscript, not a heuristic assumption on the kernel. A30 proves F>=D+1/3, where D is its nonnegative spanning-tree variance excess, and b<=7000D, P_s<=8000D for the branch and subdivided-path counts. Since G is simple, the kernel has at most b(b-1)/2 direct paths. Hence

    b<=7000F,   m<=n+24500000 F^2+8000F <= n+24524000 F^2,

using F>=1/3. Also A30's local electrical estimate implies 0<=gamma_v<1 for every vertex (evaluate modified energy at base current, whose nonnegative inward currents total 1-pi_v). Thus branch-vertex contributions to F are >=-1/2 each, and

    sum_P ell_P f_P <= F+b/2 <=3501F.                   (11)

Choose epsilon=14004F/n. If epsilon>=1/12, then F>=n/168048>=10^(-8)n^(3/5), as required. Otherwise b<=7000F<n/4. There are >3n/4 degree-two vertices. By (11), paths with f_P>epsilon contain at most 3501F/epsilon=n/4 internal vertices. So low-deficit paths contain at least n/2 such vertices. Using (10) and the b-bound,

    n/2 <= 4epsilon m h <=864 epsilon^2 m b,
    n^3 <= 12096000*14004^2 * m F^3.                    (12)

Let A=12096000*14004^2*(1+24524000)<10^24. If F^2<=n then m<=(1+24524000)n, so (12) gives n^2<=A F^3 and F>=10^(-8)n^(2/3)>=10^(-8)n^(3/5). If F^2>=n then m<=(1+24524000)F^2 and n^3<=A F^5; since A<10^40, again F>=10^(-8)n^(3/5). This proves (T) for every bridgeless graph of the domain. The b=1 case was not omitted: if epsilon<1/12, the mass estimate requires a qualifying path, but all paths are loops, impossible. The other epsilon case proves (T) directly.

## Verification scope and further work

The new [Lean companion](../sims/NBBridgelessDeficit4.lean) checks 14 named theorems over Int, Rat, Nat and finite lists: the integer-square cut inequality and weighted forest sum; circulation residual and cycle Cauchy packing bound; local mass, kernel parent and alternate-resistance scalar implications; the literal finite triangular min-index sum by induction, and the explicit numerical constant. Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound (or no axioms); no sorryAx. The matrix-tree/forest identity, electrical graph reductions, even-subset cycle averaging and asymptotic comparison are analytic arguments in this manuscript, not claimed fully kernel-formalized. The first companion supplies the matching explicit upper bound on the deficit, with six further Lean lemmas and rational graph diagnostics. The new [exact rational diagnostic](../sims/nbbridgeless_deficit_check4.py) tests the two-forest integer energy identity, packing bound, and kernel current relations on finite weighted networks and graph examples. These diagnostics are supplementary, not a proof by enumeration. The leading exponent and second-order exponent are now determined; sharp constants remain open. Request independent review of the forest-moment inequality, the reduction (5)-(6), and global quantifiers. No new original-problem count or novelty clearance.
