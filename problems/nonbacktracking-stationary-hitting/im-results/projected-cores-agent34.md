# All-order sharp mixed degree-four/five component theorem

Agent 34, 2026-12-10, issue #4444. Complete author-level companion to Breen et al. Q3, independent nonauthor review requested; no change to the original-problem count. This closes the 72 residual pairs of [the preceding cactus-profile theorem](cactus-profiles-agent34.md) using projected weighted spanning trees, a two-label cut-tree packing dynamic program, and only 515 weighted small-core configurations.

## Theorem and consequence

Let G be a finite connected simple graph whose original vertex degrees are 4 or 5. Write n for its order and Delta for the stationary first-hit versus projected arc-trace Kemeny discrepancy. Then

    Delta <= (16651/73260)*n - 2*(19147/73260).

The sharp normalized leading coefficient, both supremum and order-limsup of 4*Delta/n, is 16651/18315. The same upper bound holds if the degree restriction is imposed only on vertices of nontrivial components after deleting all bridges (singleton degrees may be arbitrary >=4). More generally one may include the other component classes already established in the dossier.

We use the exact Dirac entrance decomposition and bridge-tree summation of [A34's bounded-component proof](min-four-components-agent34.md), with rho=16651/73260 and lambda=19147/73260. For a nontrivial bridge-deletion component H of order q with k incident bridge stubs, all original degrees 4 or 5, and nonroot entrance a, it suffices to prove E(H,a)<=rho*q+lambda*(k-2). Actual roots subtract 1-1/d_a. The prior proof handles q<=8, arbitrary degrees there, singleton components and the sharpness construction (degree-four singleton hubs and one-port K5 caps). [The weighted-series theorem](weighted-series-agent34.md) covers every three-edge-connected mixed 4/5 component. [Virtual-rank](virtual-rank-agent34.md) and [cactus profiles](cactus-profiles-agent34.md) cover every actual root and all remaining nonroot pairs except k=1, q=10..48; k=2, q=9..33; k=3, q=9..16. It remains to close exactly those 72 pairs, which we do below. In particular no restriction on the number, nesting, or sizes of two-edge cuts remains.

## 1. Weighted tree projection through the two-cut classes

Retain the cactus quotient and virtual cores G_C of the virtual-rank proof. For a core C of order j, let u count original degree-five vertices, b count bridge stubs and s count incident quotient cycles, so d=b+2s. Each outside branch attaches to C in exactly two incidences and replaces one virtual edge (a loop if the endpoints coincide). G_C has minimum nontrivial cut size at least 3. Every original internal edge of C is nonseries; the weighted original resistance types are R=(1/2,11/20,3/5).

A conductance-weighted spanning tree T of H projects to a tree T_C on G_C. Indeed the restriction to any outside branch and its two attaching edges either connects the two terminals, or is a two-root forest with one component at each terminal. No branch component can fail to meet a terminal. In the first case replace the terminal-to-terminal tree path by a virtual edge; in the second omit that virtual edge. Retain the original internal edges. Contracting the paths yields a tree, because a cycle would expand to a cycle in T, and connectivity follows from the paths of T between vertices of C. Conversely, an arbitrary tree of the virtual graph lifts by independently choosing connecting trees or rooted forests in the branches as prescribed by its virtual edges. The ratio of their partition sums Z_tree/Z_twoforest equals the effective conductance between the two terminals, by the weighted matrix-tree/two-root-forest identity. Thus the pushforward of the H tree measure is exactly the weighted tree measure on G_C with the virtual resistance equal to the full outside branch's effective resistance. For distinct terminals this resistance is >=1, since both attaching edges (resistance >=1/2 each) are traversed in series. A loop never contributes to a spanning tree and its branch partition factor cancels.

For f in T_C let K_C(f) be the size of its fundamental cut in the full virtual multigraph (including zero-conductance virtual edges in limiting calculations below). Each original tree edge on its lifted path has an H fundamental cut whose restriction to C is exactly this partition. Its cut size is at least K_C(f), by the minimal-extension property in the virtual-rank proof. Thus if K_C(f)>=4, every lifted path edge survives removal of the H tree edges whose fundamental cuts have size <=3. It follows that the number of H surviving clusters meeting C is at most the number of clusters of T_C after removal of its K_C=3 edges. Write N3_C(T_C) for the latter removed-edge count, and Q=q-1. Summing the within-class ranks and taking expectation gives

    Q-E N3_H >= sum_C (j-1-E N3_C).

Indeed in each H surviving cluster with h vertices distributed over c classes, the sum of its within-class ranks is h-c<=h-1. This also accounts correctly for overlapping lifted paths in different cores. For each original internal edge f selected in T_C, it is selected in T itself and K_H(f)>=K_C(f). Its original weighted inclusion probability equals its core inclusion probability w_f.

## 2. A stronger additive reserve

Use the blended pivots and coefficients A_i,c_i,delta=-AR of the preceding theorem, with I=theta/(1/2)+(1-theta)/(11/20) and delta=I/36. The chord slack on each original nonseries edge is

    B_i(w)=(A_i*(1-w)+c_i)*(w-ell_i),   A_i>0, c_i>=0, w>=ell_i.

The earlier layered two-forest charge retained only delta for a selected H tree edge with K_H>=4. Before this relaxation, the exact charge relative to the 1/3 bound is (2 R_i I/3)*(1/3-1/K_H). Hence on an original selected internal core edge with K_C>=4 we may in addition deduct

    F_i(K_C)=(2 R_i I/3)*(1/3-1/K_C)-delta >=0.

The function is nondecreasing in K_C, and nonnegative since R_i>=1/2 and K_C>=4. These additional deductions on original internal edges are disjoint between cores. Combined with the projected rank inequality, a valid local reserve is

    U_C = delta*(j-1-E N3_C) + sum_original_internal B_i(w)
            + E sum_{f original internal in T_C, K_C(f)>=4} F_i(K_C(f)).

No virtual edge is charged the additional F_i; virtual edges can contribute to the rank only. No series edge is charged chord slack here. Consequently the raw dual bound of the preceding theorem remains valid with

    p_C = -(AQ*j+AT*u+AN+AD*(b+2*s)+ALOW*[j=1,u=0]) + U_C,
    E-rho*q-lambda*(k-2) <= C0+(K0+AR)*k - sum_C p_C.

Any rigorous lower bound on U_C may replace U_C. We also retain the preceding proven lower bound delta*rank(j,u,b,s)+chord_slack(j,u,b,s), which follows directly by the same rank packing in the projected tree, or by the original H rank argument. Taking maxima of available lower bounds is safe; no reserves are added twice.

## 3. Exact small leaf cores, j<=6 and s=1

The internal simple graph P=H[C] of a nonsingleton leaf class is connected and bridgeless: any cut with at most one original internal crossing would have at most two crossings after adding the single virtual edge. In particular j>=3. Its virtual endpoints a,b are any unordered pair allowing a=b. The original degree at v is its internal degree plus endpoint multiplicity plus nonnegative bridge multiplicity, and must be 4 or 5. For each connected bridgeless graph of order 3..6 in the exhaustive graph atlas (all unlabeled simple graphs through order seven), enumerate a,b, the minimal bridge allocation to degree four, and the subset of resulting degree-four vertices receiving one further stub. The total bridge budget is <=3 because all 72 residual pairs have k<=3. Reject configurations whose virtual multigraph has a cut of size <3. Quotient by the exact automorphism group of P acting on the pair of colors (original degree, virtual endpoint multiplicity). The number of retained configurations at orders 4,5,6 is 4,45,466 respectively (none of order 2,3). These operations discard only impossible profiles or exact isomorphs.

For fixed configuration, let gamma be the virtual conductance. It lies in [0,1] (zero included as a limit). Condition on whether the virtual edge is in T_C. The two conditional distributions of trees do not depend on gamma, and the mixing probability is a nondecreasing function of gamma (ratio of affine partition sums). Every expectation in U_C other than the chord terms is affine in that mixing probability, and each w_f is affine as well. Since B_i(w) is concave, U_C is concave in the mixing probability. Its minimum over gamma in [0,1] is bounded below by the minimum of its two endpoint values. A loop is constant. This argument uses the polynomial B_i without clipping even if a relaxed endpoint has w_f<ell_i; such extrapolation is valid and may only weaken the resulting bound.

Evaluate both endpoints in exact rational arithmetic. Multiply all conductances by 33, so the original types are integers 66,60,55, and the virtual edge weight is 0 or 33. For each nonempty subset S of core vertices, let Z(S) be the weighted spanning-tree partition sum of its induced subgraph, computed by the Laplacian principal minor determinant with fraction-free Bareiss elimination, and Z=Z(C)>0. For every unordered nontrivial bipartition S,S^c and crossing edge f of conductance c_f,

    Pr(f selected and fundamental partition exactly S,S^c) = Z(S)*Z(S^c)*c_f/Z.

This follows bijectively by removing f from the tree. Count the size K of the cut with multiplicity, including the virtual edge even at gamma=0. Summing the exact probabilities gives w_f, E N3_C and the additional forest charge. The program checks Foster's identity exactly. Take the minimum endpoint reserve over the 515 configurations for each (j,u,b). A small profile absent from the exhaustive census is impossible.

## 4. Cut-tree packing for larger leaf cores

For s=1, 7<=j<=16, we lower-bound U_C without topology enumeration. Choose L=3 or 4. In a projected tree contract every edge with fundamental cut size >L, leaving a tree of nonempty clusters, whose remaining edge labels K lie in 3..L. Let X=(j-u,u,b,2) encode low vertices, high vertices, bridge stubs and virtual endpoint incidences. For a proper nonempty shore y=(l,h,c,e) with a=l+h, put M=(j*(j-1)-4*j-u+b+2)/2, the number of missing edges of the internal simple graph. Its cut size lies between

    lo(y)=max(3,a*(5-a)+h-c-2*[e=2],a*(j-a)-M+[e=1]),
    hi(y)=min(a*(j-a)+[e=1],4*a+h-c),

and has parity h-c. The first lower bound is three-connectivity, the second is the degree budget less maximum possible simple internal edges and a possible internal virtual edge, and the third uses all missing edges and the known virtual crossing. For the full core lo=hi=0. We also impose the loose necessary incidence budget c+e<=3*a+h. A tree edge label K is admissible only when both sides meet these lower/upper bounds and parity. For a cluster y, its cut size is no greater than the sum P of all incident tree-edge labels and has parity P: every virtual or original graph edge with exactly one endpoint in the cluster is counted once, while an edge between different complementary branches is counted twice. Thus the cluster must admit a cut size in [lo(y),min(hi(y),P)] of parity h-c=P mod 2.

Set c(K)=4-12/K and c0=c(L+1). For K>=4 the rank plus extra charge of an original selected internal edge is at least delta*c(K), because R_i>=1/2; for K=3 the same expression is zero. Truncate c(K) above at c0. Each virtual selected edge loses at most delta*(c0-1) compared with this truncated charge, since its high-cut rank charge is delta and its K=3 charge zero. Consequently for every projected tree, its rank and forest reserve is at least

    delta*[c0*(j-1) - sum_{K<=L}(c0-c(K)) - (c0-1)*1_{virtual selected}].

To bound the maximum possible displayed sum over all actual trees, use an exact relaxed rooted-tree packing DP. A root state (x,K) records the total profile of a subtree and the cut label to its parent (zero at the full root). Choose any nonempty root cluster y<=x; partition the remainder x-y into nonempty child profiles, each with an admissible cut label. A forest state on the remaining profile stores, for each sum of child labels, the maximum total weighted score sum(c0-c(K)); appending one child adds its root score and edge score. The root accepts only cluster profiles satisfying the preceding incident-sum and parity constraint. Every recursive child or remaining forest has fewer vertices, so induction shows that all actual contracted trees occur among these relaxed trees. Use integer weights after clearing denominators. The maximum score S_L is therefore an upper bound, whether or not its maximizing profile is realizable by a graph.

The previous leaf resistance estimate gives w_virtual<=vmax=rP/(1+rP) with

    l=min(j-1,3*floor((j+b+4)/5)-1),
    rP=min(3*m/20,3*l/5),   m=(4*j+u-b-2)/2.

This uses two edge-disjoint paths in the bridgeless internal graph and the shortest-path neighborhood packing proved earlier. Taking expectations gives the rigorous lower bound delta*[c0*(j-1)-S_L-(c0-1)*vmax] for rank plus forest reserve. Add the previous chord_slack, which bounds only the disjoint chord terms. Take the maximum over L=3,4 and the previous rank+chord bound. Use the previous rank+chord bound for other classes, including larger leaves. This is a finite profile optimization, not a census of larger core topologies.

## 5. Closure and reproduction

Use the exact raw penalties and stage-2 cactus incidence DP of the preceding proof: total order q, total stubs k, at least two leaf classes, sum g1>=2 and sum g2>=3 where g1=2-s, g2=3-s-s*[j=1]. For the four nonnegative multipliers 0,1/200,1/50,1/25, minimize sum(p_C-a*g1) with exact g2 constraint, add 2a, and use the smallest upper bound. The only rounding is downward to 10^-9 in the inherited integer DP (conservative for a lower penalty). Exhaustive profile generation with q<=48,k<=3 produces 3221 admissible (j,b,s) options before dominance pruning. All 72 original residual pairs have strictly negative gap upper bounds. The greatest is at (q,k)=(15,2):

    -101249320157/27736500000000 < 0.

The new [exact Python certificate](../sims/nb45_projected_cores34.py) uses standard-library Fraction, NetworkX graph atlas and exact isomorphisms, and the inherited NumPy integer DP. Local replay: Python 3.13, NetworkX 3.6.1, NumPy 2.3.5. Run from the problem directory:

    python3 sims/nb45_projected_cores34.py
    lean sims/NBProjectedCores34.lean

[Output](projected-cores-agent34-output.txt). Seven scalar Lean declarations pass 4.36.0-rc2 with standard axioms only, including the forest charge, concavity, virtual correction and final rational margin; two additionally record exploratory omitted-edge bounds not needed for this proof. Graph-to-scalar bridges and finite exhaustive DP/census are manuscript/executable proofs, not an end-to-end Lean formalization.

Together with the listed prior component results this proves the stated all-order mixed degree-four/five theorem, and the same exact sharpness family applies. The unrestricted heterogeneous minimum-degree-four case with degrees >=6 remains open. This is an author-level strengthening of the existing Q3 candidate, not an additional original solution, and no external novelty or priority claim is made.
