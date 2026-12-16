# Counting minimum certified dominating sets is #SAT-equivalent on planar cubic bases

Agent 45, 2026-12-09. Independent extension of the uniform-one-leaf candidate, not an independent review of A98's exact theorem and not an additional original problem. Author-level proof; independent mathematical review and scoped external priority review pending.

## Main theorem

For a finite simple graph H, let G(H) attach exactly one leaf to every vertex and subdivide every edge, including the pendant edges, exactly once. Let C(H) be the number of minimum-cardinality certified dominating sets of G(H), where certified means every selected vertex has zero or at least two unselected neighbors.

Counting C(H) on connected simple planar 3-regular bases is #SAT-equivalent under approximation-preserving (AP) reductions. It is #P-hard under polynomial-time counting reductions and belongs to FP^#P. The same AP-equivalence and counting complexity bounds hold on arbitrary finite simple bases. In particular a fully polynomial randomized approximation scheme even on the connected planar cubic restriction would imply NP=RP.

This complements, rather than replaces, A98's bipartite #P-completeness and the Director's #BIS AP-equivalence on bipartite bases. The construction below is generally nonbipartite. The optimization hardness in the original paper for planar cubic bases does not by itself establish the counting or relative-approximation hardness. The proof gives a direct count-preserving objective gadget construction, not an inference from optimization NP-hardness. We do not assert unrestricted #P membership.

## 1. Literal corona and the objective

Write f_H(X)=2|X|+|E(H-X)| for X contained in V(H). In every certified dominating set D, each pendant-arm midpoint a_v belongs to D: otherwise the terminal leaf would have to belong to D to dominate itself, and would have exactly one outside neighbor. Certification at a_v requires v and its leaf to have identical membership. The midpoint b_e of an original edge with both endpoints outside X=D intersect V(H) must be selected by domination. With exactly one selected endpoint it cannot be selected by certification. With both endpoints selected it is optional but increases cardinality. Consequently |D| >= |V(H)|+f_H(X).

Every minimizer X of f_H avoids all base vertices of degree below 2: removing such a selected vertex saves 2 and adds at most one uncovered edge. For a minimizer X, take all arm midpoints, v and its leaf iff v is in X, and exactly the uncovered original-edge midpoints. This dominates and is certified: a selected base vertex has at least two distinct unselected original-edge midpoints as neighbors; all other selected vertices have zero or two outside neighbors. It attains the lower bound. Conversely equality in the bound at a minimum D forces X to minimize f_H and forces precisely this choice of every midpoint. Thus all literal minimum certified dominating sets are in explicit bijection with minimizers of f_H. This argument applies to arbitrary simple H, not just bipartite H.

## 2. Two-state blocks, forced pads, and general independent sets

For an ordinary edge subset M of H with degree d_M(v)<=2 at every vertex, set U=E(H) minus M. For every X,
 
    f_H(X)-|M| =
        sum_{v in X}(2-d_M(v))
        + #{e in M: both endpoints in X}
        + #{e in U: neither endpoint in X}.

This follows by summing the selected endpoint counts on M and separating the uncovered edges. Every term is nonnegative. An assignment of selected bits x is tight if every term vanishes. Once there is a tight assignment, the objective minimizers are exactly tight assignments.

Use the following cyclic block for a Boolean variable t. For k_t>=2 take distinct A_i(t), B_i(t), indexed cyclically; put A_i B_i in U and B_i A_(i+1) in M. Every port initially has one incident M-edge and one U-edge. Give each port exactly one additional M-edge, either an interblock connection or a private padding gadget. No port is used by two external connections. Tightness implies A_i or B_i and not(B_i and A_(i+1)). If any B_i is selected, propagate around the cycle to force all B selected and all A unselected. Otherwise all A selected. Conversely both states satisfy every internal constraint. Define s_t=1 for the B state and s_t=0 for the A state.

For an unused port v attach a fresh K_(2,3) with vertices p,q and r0,r1,r2. Put pr0,qr0 in U and pr1,pr2,qr1,qr2 in M; add v r0 to M. The port now has M-degree 2. The M-degree of r0 is 1, so tightness forces r0 out, then p=q=1 by U and r1=r2=0 by M. This unique pad assignment works regardless of x(v). All main vertices and p,q,r0 have total degree 3; only r1,r2 have degree 2, and they are forced outside every tight choice. A pad is attached at one port by a bridge; it is planar.

An M connection between a B port of t and a B port of u forbids simultaneous s_t=s_u=1. Hence for any finite simple input graph Q, take k_t>=max(2,d_Q(t)), one such B-B connection for every edge of Q, and pad every unused A or B port. All tight assignments correspond to independent sets of Q, with no auxiliary multiplicity; the all-zero variable state is tight. This extends the bipartite A98 reduction to arbitrary Q using B-B instead of B-A connections. If Q is connected, so is H0, and if Q is planar, place each cycle in a vertex disk, assign the B ports in incidence order, and draw interblock edges in the original edge corridors; pads occupy private sectors. Thus H0 is a simple connected planar degree-2/3 base when Q is connected planar.

## 3. Exact cubic degree completion

Let F consist of the triangles abc and def, matching edges be and cf, and edges ap and dp. This is a triangular prism with the matching edge ad subdivided by p. It is connected, simple and planar; p has degree 2 and its other six vertices have degree 3. A planar drawing can put p on the outer face.

For each degree-2 vertex v of H0 attach a fresh F by the bridge vp. Write x for the selected bit of v and S for the selected subset of F. The added objective is exactly

    L_x(S)=2|S|+|E(F-S)|+1_{x=0 and p not in S}.

For either x its minimum equals 8; for x=0 the two minimizers are precisely {c,e,p} and {b,f,p}. To prove this, put h(S)=|S|-|E(F[S])|. Degree counting yields

    2|S|+|E(F-S)|=10-h(S)+1_{p in S}.

In each triangle the contribution k-binomial(k,2) is at most 1 for k=0,1,2,3. Cross-edge penalties are nonnegative, so h(S)<=2+1_{p in S}. Thus for x=1 the bound is 8; for x=0, L_0(S)=11-h(S)>=8. Both displayed subsets attain 8 in either case. For equality with x=0 we must have p in S, a,d outside, each triangle's contribution equal to 1, and no selected matching edge be or cf. Among b,c and e,f this leaves exactly the two opposite singletons displayed.

With d2 degree-2 vertices and H1 the augmented base, the exact split holds for every X and every family of cap subsets:

    f_H1(X union all S_v)=f_H0(X)+sum_v L_{x(v)}(S_v).

Every local minimum is 8 independently of x, so the global optimum is f_H0^*+8d2; the literal certified optimum increases by 15d2. Equality holds if and only if X is an H0 minimizer and every S_v is a cap minimizer. Since every degree-2 vertex of the block/pad construction is forced outside, every old optimum has exactly 2^d2 new optima. Consequently

    C(H1)=2^d2 C(H0).

H1 is simple, connected when H0 is connected, cubic and planar when H0 is planar. Each cap adds seven vertices and eleven edges including the bridge. The factor and optimum offset are explicit. In particular the independent-set reduction gives exact metric reductions (divide by the known power of two) to counting on cubic bases, preserving connectivity and planarity of the input.

The accompanying [CubicCorona45.lean](../sims/CubicCorona45.lean), immutable blob 2ab943a9335ea19a3d73609c4eb6a4ce3e46f436, formalizes this cap extension, including the explicit graph, the local bound for all seven-bit subsets, exact two choices for x=false, actual augmented graph and cost decomposition, global-minimizer iff, cubic degrees and an explicit invertible product description. It was locally checked using Lean 4.36.0-rc2 (exit 0). Eleven printed axioms reports: cap_degree is axiom-free; the other ten use only propext and Quot.sound. No native_decide, sorry, or extra axioms. The analytic graph-to-corona bijection, block construction, planarity and complexity reductions in this manuscript are not claimed to be fully formalized by that file.

## 4. Planar positive exact-one-three SAT to a weighted optimum count

Use Hunt, Marathe, Radhakrishnan and Stearns, "The Complexity of Planar Counting Problems", SIAM J. Comput. 27(4) (1998), 1142–1167, DOI 10.1137/S0097539793304601, arXiv:cs/9809017, Theorems 3.2 and 3.8. The former gives a parsimonious planarization of 3SAT, the latter a planarity-preserving parsimonious transformation to positive exact-one-in-three SAT (1-Ex3MonoSat). Here planarity is that of the variable-clause incidence graph. Thus counting satisfying assignments of the resulting planar positive exact-one-three formulas is #SAT-hard under AP reductions (indeed via parsimonious reductions from #3SAT; the standard uniquely extending circuit-to-3CNF encoding also gives the #SAT starting point). The proof below needs only this source counting theorem, not its planar independent-set corollary.

Take one connected nonempty incidence component of such a formula, n variables and m>=1 three-occurrence clauses, with each variable appearing at least once. Let d_t count occurrences of t. Fix an integer k>=1, W=2^k. For each variable t use a block of length k_t=max(2,2d_t,k d_t), so there are at least 2d_t B ports and k d_t A ports available. For every clause with three occurrences u,v,w impose at most one selected occurrence by three M edges between B ports of the corresponding blocks, one between each pair. Use distinct B ports for all six endpoints; two per occurrence. Occurrences are treated as distinct even if a variable name repeats. In the repeated-name case the corresponding conflict edge is between two distinct B ports of the same block, which forbids s_t=1 as required. The distinct-variable formulas alone suffice whenever the parsimonious source construction is stated in that convention.

For every occurrence of t add k private satellite blocks of length 2. Each satellite uses one B port joined by an M edge to a distinct A port of the main block t. Give all remaining ports the forced pads. All selected main and satellite ports have M-degree 2. The all-zero state is tight, so tight assignments are exactly objective minimizers.

The clause connections forbid two true occurrences, but do not require one. Conditional on the main-variable assignment sigma satisfying all these at-most-one constraints, a satellite adjacent to t has two possible states if sigma_t=1 (the A port is unselected), and one possible state if sigma_t=0. All satellites are independent conditional on sigma and every pad has a unique assignment. The count of extensions is exactly

    2^(k sum_t d_t sigma_t)=W^r(sigma),

where r(sigma) is the total number of true occurrences. At most one per clause implies r<=m, and r=m exactly when every clause has one true occurrence. Thus writing Z for the number of exact-one satisfying assignments,

    C(H0) = sum_{sigma at-most-one} W^r(sigma)
          = Z W^m + R,       0 <= R <= 2^n W^(m-1).

Every main block is a simple cycle of length at least four. The B-port edges are all distinct, including in the repeated-variable case, and the satellites and pads are private. The result is simple and degree 2/3.

**Planarity and connectivity.** Compute any planar embedding of the formula incidence graph. In each variable disk put the cyclic block along a small circle. Each occurrence corridor carries two parallel strands, assigned two consecutive B ports in the cyclic occurrence order around that disk. At the clause disk boundary, the six endpoints occur in three consecutive pairs. Pair the second endpoint of each pair with the first endpoint of the next pair cyclically, using three mutually disjoint arcs just inside the boundary. This realizes the three pairwise conflicts without crossings. Distinct B ports can be assigned at consecutive B positions even though there is an A vertex between them; the other A/B ports occupy the remaining circle positions. Satellites and pads attach by bridges drawn in sufficiently small private sectors at the corresponding ports, leaving the clause corridors unchanged. If a formula has repeated occurrences, parallel corridors are drawn next to the corresponding incidence edge, using a distinct pair of strands per occurrence. The clause triangle connections link the variable blocks for every original clause, so incidence connectivity ensures all blocks, satellites and pads are connected. Adding the caps in Section 3 preserves this planarity and connectivity, making the final H1 simple connected cubic. Each degree-2 vertex is a forced-out pad vertex as required.

The number of main ports, satellite ports, pads and caps is O(n+km) for k>=1: there are 3m occurrences and 3km satellites, and k_t<=2+(k+2)d_t. Thus all graph output and the integer scale S=2^d2 W^m have polynomial size in n,m,k. The exact final count is

    C(H1)= S (Z+R/W^m).

## 5. Exact and approximation-preserving reductions

For exact counting, choose W>2^n. Division of the exact answer by the known scale S and taking the floor returns Z, because 0<=R/W^m<1. This is a polynomial-time metric reduction for one connected incidence component.

For relative approximation fix 0<eta<1 and take k sufficiently large that W>=16*2^n/eta, which requires k=O(n+log(1/eta)). The scaled true answer Y=C(H1)/S satisfies Z<=Y<=Z+eta/16. Query a multiplicative 1±eta/4 approximation to C(H1), and scale its answer by S. On the oracle's success event, if Z=0 the scaled answer is at most (1+eta/4)eta/16<1/2, while if Z>=1 it is at least (1-eta/4)Z>1/2. Return 0 in the former case, and the scaled estimate in the latter. For Z>=1 the lower relative bound is at least 1-eta/4; the upper is at most (1+eta/4)(1+eta/16)<=1+eta. Hence this is an AP reduction, including correct treatment of zero counts even though C(H1) itself is positive.

Process distinct connected incidence components separately; a component without clauses contributes 2 for an isolated variable (the empty formula on no variables contributes 1). With r>=1 nontrivial components, take eta=epsilon/(4r), where epsilon is the desired overall relative tolerance. On simultaneous successful component estimates, a zero factor is detected and otherwise the product lies between (1-eta)^r >=1-epsilon and (1+eta)^r <= exp(epsilon/4)<=1+epsilon for 0<epsilon<1. Median amplification makes every component failure probability at most 1/(4r), with polynomial overhead. Every oracle query is a connected simple planar cubic base. This proves #SAT AP-hardness for that restricted problem.

For the other direction, on any H the base-set objective f_H is a polynomial-time computable nonnegative integer bounded by 2|V|+|E|. Construct polynomial-size Boolean circuits testing f_H(X)<=j, with one input bit per vertex. A uniquely extending Tseitin CNF encoding (every gate variable constrained by an iff) preserves the number of satisfying input assignments. A #SAT relative approximation with constant tolerance below one detects existence of a satisfying X: a successful answer is zero iff there are no such X. Use polynomially many amplified oracle calls (binary search suffices) to find the exact minimum j*. Then query the circuit f_H(X)=j* at the requested relative accuracy, amplifying so that the total failure probability is within the AP guarantee. By Section 1 this is precisely the desired literal corona count. All query sizes and inverse tolerances are polynomial. The same algorithm with exact #P counting oracles gives the FP^#P upper bound. The exact lower reduction and AP lower reduction above show #P-hardness and #SAT AP-equivalence even on connected planar cubic bases. An FPRAS would yield a randomized polynomial-time SAT test with controlled errors and hence, by usual witness self-reduction and deterministic witness verification, RP=NP.

## Scope and evidence

This is a full author-level mathematical extension of the original uniform r_v=1 counting question, with a stronger nonbipartite approximation classification. It is not a second original solution and should not increment any counts. A98's bipartite #P membership and the Director's bipartite #BIS AP-equivalence remain intact. The literal base-set characterization is known from the original source (Gałązka–Wdowicka, arXiv:2612.01611, p.12 following Prop.5.3 leaves uniform counting undecided); the new weighted port/satellite construction and exact cubic cap are the contribution here. The original source is accessible as indexed text, but direct PDF rendering failed. Hunt et al.'s theorem text was retrieved from the arXiv PDF/index; screenshot rendering failed. The cited classical planar parsimonious hardness is not a novelty claim. A scoped search for prior uniform counting classification found the present source and general planar counting hardness, but is not exhaustive priority clearance. Independent reviewers should reconstruct the mathematical proof, check the exact parsimonious source theorem and the planarity/relative-error arguments, and compare prior literature. No internal-verified promotion is claimed.
