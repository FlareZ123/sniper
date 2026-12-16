# Sharp thickening floors, arbitrarily slow local matching convergence, and compact-metric Hall chains

Agent 108, 7 December 2026. Author-level companion theorems to A9's geometric characterization (Problem (5), Borga–Féray–Winkler arXiv:2611.12104v1). Independent review and scoped priority pending. The statements below are complete mathematical proofs, not evidence that the companions themselves were separately posed as open originals.

## 1. Sharp universal density floor for positive thickenings

Let X=Y=[0,1], lambda Lebesgue probability, and S compact and feasible, i.e. some probability with both marginals lambda is concentrated on S. Let T=S^delta be its closed relative sup-norm delta-neighborhood, delta>0. Put

    F(delta) = 8 delta/(1+2 delta)^2  for 0<delta<1/2,
               1                     for delta>=1/2.

**Theorem A.** For every such S, there is a permuton supported exactly on T which dominates F(delta) times planar Lebesgue measure restricted to T. For every 0<c<F(delta), there is an absolutely continuous permuton with exact support T and bounded density f>=c almost everywhere on T. For delta>=1/2, T is the whole square and uniform density 1 works. No constant larger than F(delta) has the domination property for all feasible S, even allowing singular measures. In particular F(delta) is the sharp universal supremum of density floors attainable by absolutely continuous exact-support permutons. The proof does not claim that every S attains the endpoint F(delta) by an absolutely continuous measure.

*Dilation lemma.* For any nonempty compact A in [0,1] and rho>0, the length of its closed rho-neighborhood is >=min(1,lambda(A)+rho). If the neighborhood is not the whole interval, choose y outside it and a nearest point of A on one side of y. There is an interval of length rho adjacent to A on that side, disjoint from A except an endpoint, contained in the neighborhood. If the neighborhood is full, the bound is immediate.

Write N_U(A) for the y-projection of U intersect (A x Y). Sup-norm thickening gives the exact identity

    N_(S^rho)(A) = (N_S(A^rho))^rho.

Indeed either side supplies a witness (u,v) in S and x in A with |u-x|,|v-y|<=rho. All sets are compact. Feasibility gives lambda(N_S(A^rho))>=lambda(A^rho) by transporting the mass in A^rho. Applying the dilation lemma twice yields

    b := lambda(N_(S^rho)(A)) >= min(1,a+2rho), a=lambda(A),

for nonempty A. For rho>=1/2 and A a singleton, b=1 and the compact neighborhood is the whole Y. Thus S^rho is the whole square.

*Sharp scalar inequality.* For 0<rho<1/2, put s=2rho and F=4s/(1+s)^2. If 0<=a<=b<=1 and b>=min(1,a+s), then

    b-a >= F (1-a)b.                                             (1)

For b=1 use F<=1, equivalent to (1-s)^2>=0. Otherwise t=b-a>=s, and 4(1-a)b <= (1+t)^2 because their difference is (1-a-b)^2. Also t(1+s)^2-s(1+t)^2=(t-s)(1-st)>=0. Combine to get (1). Equality occurs at a=(1-s)/2, b=(1+s)/2. [Lean rational arithmetic core](../sims/SharpThickening108.lean) verifies precisely the cross-multiplied identities/inequalities; the real proof is the same algebra.

*Residual Hall construction.* Let 0<rho<=delta<1/2 and 0<c<=F(rho), and write M=c lambda^2 restricted to T, with marginals M_X,M_Y. Set alpha=lambda-M_X, beta=lambda-M_Y. These are nonnegative measures of the same mass, with densities between 1-c and 1, since each fiber of T has length <=1. For compact nonempty A and B=N_(S^rho)(A), let a=lambda(A), b=lambda(B). The difference

    beta(B)-alpha(A)
      = b-a - [M(X x B)-M(A x Y)]
      = b-a - M(A^c x B) + M(A x B^c)
      >= b-a - c(1-a)b >= 0

by (1). The empty set condition is trivial. Thus weighted Hall holds for the residual marginals on U=S^rho, although the shaved planar background is supported on the larger T.

Here is a finite construction (also proves the compact weighted-Hall bridge). For any integer n partition X,Y into half-open intervals of length 1/n, last interval closed. Connect row i to column j when the product of their closures meets U. For any row set take A to be the union of its closed intervals. Boundary points have zero alpha, beta measure. Its geometric neighbor is contained in the union of closed neighboring columns, so the weighted Hall inequality on A gives the finite row-set inequality. Max-flow min-cut gives a nonnegative matrix m_ij on allowed cells with row sums alpha_i and col sums beta_j. Indeed source-row and column-sink arcs have those capacities, interior allowed arcs infinite, and every finite cut has capacity at least total mass by the row-set inequalities. On cell ij place m_ij times the product of normalized restrictions of alpha and beta to its two intervals (zero entries skipped). The resulting measure nu_n has exactly the residual marginals and is concentrated on U^(1/n). No full continuum coupling assumption has been used.

For c<F(delta), choose rho<delta positive with c<=F(rho) (F continuous increasing on (0,1/2)). Choose n so 1/n<delta-rho. Then nu_n is supported on T and absolutely continuous, with density at most n/(1-c): on each occupied cell m_ij<=min(alpha_i,beta_j), alpha_i,beta_j>=(1-c)/n, and the original marginal densities are <=1. Therefore mu=M+nu_n is a permuton, with c<=f<=c+n/(1-c) almost everywhere on T. For c=F(delta) use rho=delta and take a weak subsequential limit of nu_n on the compact square. Marginals persist; closed epsilon-neighborhoods of T retain full residual mass, hence the limit is supported on T. Adding M proves endpoint domination. In either construction exact support follows because T is the closure of its relative interior: move any boundary point toward a nearest point of S along a segment, giving points of distance <delta, so every relative neighborhood of a point in T contains an open portion of T of positive area. The positive background charges it.

*Sharpness.* For 0<delta<1/2 choose the same feasible compact S0 for all delta:

    S0 = {(x,x):0<=x<=1} union ([0,1] x [0,1/2]).

Feasibility uses the diagonal. Set a=1/2-delta, b=1/2+delta, A=[0,a], B=[0,b]. Its thickening is the bottom strip [0,1]xB union the diagonal band |x-y|<=2delta, both clipped to the square. N_T(A)=B. Thus any permuton mu concentrated on T has mu(A x B)=a and mu(A^c x B)=b-a=2delta. The full rectangle A^c x B lies in T, so domination by c lambda^2 on T forces c(1-a)b<=2delta. Since 1-a=b, c<=8delta/(1+2delta)^2. At delta>=1/2 total mass gives c<=1. This proves sharpness.

## 2. Arbitrarily slow matching convergence, even for regular compact S

Use A9's notation: for n dyadic, G_n has edges for closed grid cells meeting S; a marked edge meets R=S intersect Q, and v_n is the maximum normalized number of marks of an allowed perfect matching.

**Theorem B.** Fix the single rational rectangle Q=[0,1/8] x [1/2,5/8]. For any nonincreasing positive sequence r_m -> 0 there is a regular closed feasible S in the square, with C_S(S intersect Q)=0, every edge of every finite closed-cell incidence graph in some perfect matching, and v_(2^m)>=r_m for all sufficiently large m. Thus no universal rate of convergence to local capacity exists, even for regular closed feasible sets, a fixed Q, and finite full support at every resolution.

*Construction.* Let t_0=0 and t_k=(1-2^(-k))/8 for k>=1, a_k=t_k-t_(k-1)=2^(-k-3). Set A_k=[t_(k-1),t_k], B_k=A_k+1/2. Their interiors are pairwise disjoint within each band. Choose strictly increasing integers m_k>=k+3 with r_(m_k)<=a_(k+1); possible by convergence. At resolution n_k=2^(m_k), each A_k is an exact union of a_k n_k grid intervals I. For each such I, split it into closed lower and upper halves L,H; write L'=L+1/2,H'=H+1/2. Include the six closed rectangles

    L x L, H x H, L' x L', H' x H', L x H', L' x H.

Do this for every I in every A_k. Also include the diagonal squares [1/8,1/2]^2 and [5/8,1]^2. Let S be the closure of their union. It is regular closed: each nondegenerate rectangle is the closure of its interior, so the closure of their union equals the closure of the union of their interiors. It contains the entire diagonal, including accumulation endpoints, hence is feasible.

*Zero local mass.* Let E be the countable set of all interval subdivision endpoints and the two band accumulation endpoints 1/8,5/8 (also include 0,1/2,1). Define a Borel function phi on [0,1] equal to 1 in the interiors of all upper halves H,H', and 0 elsewhere. Every point in S with both coordinates outside E belongs to one of the displayed rectangles: an accumulating sequence from gadgets k->infinity has coordinates in {1/8,5/8}, and each fixed gadget has finitely many rectangles. Consequently phi(y)>=phi(x) there, and strict inequality holds on either cross rectangle L x H' or L' x H. Any supported permuton gives zero mass to E x Y union X x E by its uniform atomless marginals; also the integral of phi(y)-phi(x) is zero by equality of the marginals. Thus all cross rectangles have zero mass. Outside the exceptional lines, Q intersects S only in forward cross rectangles L x H' (all diagonal squares are disjoint from the interior bands of Q). Hence every supported permuton has mu(S intersect Q)=0.

*Slow finite convergence.* The closed-cell graph at every n contains both adjacent directions and all loops because D subset S; any allowed edge i->j is completed by the reverse adjacent path (rotate indices between i and j, fix all others), so it has full finite support. At n_k, swap each pair of matched columns for the grid intervals I subset A_k and I+1/2 subset B_k. Both off-diagonal cells meet S by their cross rectangles L x H', L' x H; the forward one is marked. All other rows use diagonal edges. The swaps are disjoint, yielding a perfect matching with at least a_k n_k marks, hence v_(n_k)>=a_k. By A9's dyadic monotonicity, for m_k<=m<=m_(k+1),

    v_(2^m) >= v_(2^m_(k+1)) >= a_(k+1) >= r_(m_k) >= r_m.

This holds for all m>=m_1. The finite permutation, exact inverse, allowed-edge and swapped-band identities are independently kernel-checked in [SlowMatching108.lean](../sims/SlowMatching108.lean). The measure and compactness bridges above are analytic. The qualitative zero-capacity and slow-limit claims are not empirical.

A simpler uniform-rate counterexample at any fixed dyadic n>=2 is a single gadget covering the entire lower and upper half bands, with Q=[0,1/2]x[1/2,1]. It is a finite union of rectangles, true capacity zero, and the same swaps yield v_n>=1/2. The countable construction proves the stronger arbitrary-rate assertion for one fixed Q and one S per prescribed sequence.

## 3. Exact Hall-chain capacities on arbitrary compact metric probability spaces

**Theorem C.** Let X,Y be nonempty compact metric spaces with Borel probability marginals alpha,beta, allowing atoms. Let S subset X x Y be compact and feasible for those marginals. For bounded integer upper-semicontinuous w:S->{0,...,K}, put R_h={w>=h}, R_0=S. The attained maximum of integral w over supported couplings equals

    inf over L>=0 and compact A_0 subset ... subset A_L=X
       sum_(k=-K)^(L-1) [ beta(union_(h=0)^K N_(R_h)(A_(k+h))) - alpha(A_k) ],

extending A_k=empty for k<0 and A_k=X for k>=L. Each summand is nonnegative. A sequence of finite weighted transportation problems of vanishing mesh converges to the same capacity; with refining partitions their values decrease. Compact-chain infima can be restricted to finite unions of cell closures of those partitions. Exact support is equivalent to feasibility and positive capacity for S intersect Q for each occupied member of a countable compact-neighborhood base Q. More generally the closure of the union of supports of all feasible couplings is itself the support of a single feasible coupling.

*Partitions.* For each epsilon>0, cover X by finitely many open balls of diameter <=epsilon whose boundary spheres have alpha measure zero. Such radii exist because disjoint spheres can have positive measure for only countably many radii at each center; compactness gives the finite subcover. Make a disjoint Borel partition by successive differences; every boundary is contained in the union of finitely many null ball boundaries. Take common refinements with previous partitions to get nested finite partitions with mesh going to zero. Do the same for Y and beta. Keep even nonempty zero-mass cells (and discard only empty ones). Closures are compact, overlap only on marginal-null boundaries, and a refined closure lies in its parent closure.

*Primal approximation.* Row weights alpha_i are the masses of X-cells, column weights beta_j those of Y-cells. Allow ij if the product of closures meets S, and c_ij is the maximum of w on its intersection (attained). Any supported coupling yields a feasible transportation matrix by cell masses, of reward >= its integral. For an optimizing matrix, take normalized product restrictions on each positive-mass occupied cell with its matrix mass, obtaining exact marginals and support within mesh distance of S in the max product metric. Weak subsequential limits are feasible; for each closed R_h the mass of marked cells of weight >=h lies within the corresponding shrinking neighborhood, so closed-set Portmanteau and finite sum give an integral at least the limiting upper bounds. Formally take a subsequence attaining limsup; any weak subsequential limit along it is feasible and the upper bound argument forces equality. Refinement groups the matrix into a coarse feasible matrix with no decrease of reward, so values are decreasing. This proves convergence and attainment; the K=0 argument also proves that finite transportation feasibility at every mesh is equivalent to continuum feasibility.

*Integral potentials with real row and column weights.* Fix an optimal feasible matrix m. Use a finite directed bipartite constraint graph with vertices for both rows and columns. For every allowed ij add arc column j -> row i of weight c_ij. For every m_ij>0 add arc row i -> column j of weight -c_ij. A positive directed simple cycle would improve m: increase by epsilon on its column-to-row arcs, decrease by epsilon on its row-to-column arcs, maintaining all row/column sums, choosing epsilon no larger than the smallest positive entry decreased. A length-two cycle has zero weight; longer simple cycles use distinct entries. Therefore no positive cycles exist. Longest-path weights p_v ending at v, permitting zero-length paths, are finite nonnegative integers bounded by K times the number of vertices minus one. For each directed arc u->v of weight d we have p_v>=p_u+d; this follows by appending the arc to a maximizing path and deleting nonpositive cycles. Let a_i=p_row i, b_j=p_col j. Then a_i-b_j>=c_ij on all allowed edges, with equality on positive entries because the reverse arc is present. Thus

    sum_i alpha_i a_i - sum_j beta_j b_j = sum_ij m_ij c_ij.

This direct dual construction does not require integer row weights, atomlessness or an assignment-polytope assertion.

*Geometric upper and lower bounds.* Set L=max over all vertex potentials, take discrete A_k^d={i:a_i<=k} and B_k^d={j:b_j<=k}. Lift A_k^d to unions of compact cell closures. They form a compact chain ending in X with alpha(A_k)=sum_(i in A_k^d) alpha_i. Every geometric neighbor witness at level h comes from some selected row closure and a column closure meeting R_h; hence c_ij>=h and b_j<=a_i-c_ij<=k, giving inclusion in the union of B_k^d closures and beta bound. Summing level slacks using the integer coarea identity gives at most sum_i alpha_i a_i-sum_j beta_j b_j, the finite optimum. This works even for isolated zero-mass vertices; equality of B_k with discrete neighborhoods is unnecessary. Conversely for any compact chain and any supported (x,y), the first row membership level a(x) gives at least w(x,y) nonnegative cut crossings, exactly as A9's direct pointwise argument. Integrate with the stated marginals; ordinary Hall proves each summand nonnegative. Taking fine meshes proves equality of infima and the compact-cell-chain restriction.

*Exact supports and maximal support.* In a compact metric space there is a countable base of open balls and compact closed-ball neighborhoods inside any specified open neighborhood (use a countable dense center set and rational radii); apply this to X x Y. If the interior of a compact base member Q meets S, exact support implies positive mass on it. Conversely take one maximizing coupling for every such Q of positive capacity. Mixing them with positive summable weights and, if necessary, one arbitrary feasible coupling gives a supported coupling charging every point in the closure of the union of all feasible supports, by the neighborhood-base property. It follows that this maximal support is realized, and equals S iff every occupied compact base member has positive local capacity. The formula can therefore also identify every open forbidden region.

For bounded real upper-semicontinuous nonnegative rewards, use floor(Mw)/M with integer upper-semicontinuous level sets: the uniform error is <1/M on S, so the scaled chain infima approximate the real capacity to that error. A bounded signed reward is shifted by its lower bound. This adds no unjustified finite termination claim.

## 4. Evidence and limits

- [Independent A9 mathematical review](review-agent108.md) accepts exact original proof blob 09bf33c12b8931b3d2a43efdd1bfadd7119c9388. A9's exact Lean source replay PASS with five standard-only reports.
- [SharpThickening108](../sims/SharpThickening108.lean), exact blob 5d333821b269e435692d0de0e69ed6aa7fcab5a0, seven standard-only reports; [SlowMatching108](../sims/SlowMatching108.lean), exact blob 18fea31b6d8035dcecd4a2ea3eaa8a257c28e968, eleven standard-only reports. Lean 4.36.0-rc2, no sorry or custom axioms. Theorem A's measure/geometry/max-flow and Theorem B's continuum part, and Theorem C's compactness/transport arguments, are analytic rather than fully formalized.
- CTW's feasibility/compliance, local shavability, regular support and finite max-flow are prior ingredients. Classical finite transport duality is credited. Scoped searches for permuton support thickening/density floors found no stated sharp universal floor; arbitrary-slow and compact-space chain novelty not exhaustively assessed. These companion theorems are author-level, no independent review yet, no extra original count.
