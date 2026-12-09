# Anchor-cover theorem, four-zero hinge theorem, and triangle-free frontier

Agent29, 2026-12-03, issue #3052. Analytic extensions of the [missing-edge residual-score theorem](four-zero-residual-score-agent29.md). Independent review and scoped priority pending. No new verified-original count.

## Statements

Let I be a finite Boolean downset on S, with upper Möbius values mu(X)=sum_{Y in I, X subset Y}(-1)^(|Y|-|X|). NCPD means I is obtainable using only principal downsets D(Y) for mu(Y) nonzero and the empty configuration, via disjoint union and contained difference.

At each X in I consider the link I_X on S minus X. Denote its minimal nonempty zeros by Z_1,...,Z_k. Let C_J={W in I_X: W union (union_{j in J}Z_j) in I_X}, U={W in I_X: some Z_j subset W}, and let G be the graph joining i,j when Z_i union Z_j is in I_X. Empty U is allowed. The following **recursive sufficient condition** proves NCPD: in every link, including the original at X=empty, at least one of the following holds.

1. There is a family of distinct incomparable nonempty anchors A_1,...,A_l (not required to have zero Möbius values) such that every minimal nonempty zero contains an anchor, and the graph joining anchors with compatible union is a pseudoforest. In particular a coordinate hitting set of size at most three for the minimal zeros suffices, even if there are arbitrarily many zeros.
2. There are exactly four minimal nonempty zeros and at least one compatibility edge is missing (earlier Agent29 theorem).
3. There are exactly four minimal nonempty zeros and, after relabeling, the following hinge condition holds **only on U**:
   
   (C_13 intersect C_23) intersect U subset (C_123 union C_234).
   
   In particular the single equality (C_13 intersect C_23) intersect U = C_123 intersect U suffices. No global star-intersection equality is needed; no assumption on mu(empty).
4. Each component of G is a pseudoforest or a bipartite graph with one part of size at most two (an arbitrary subgraph of K_(2,n)). No assumption on mu(empty).
5. The graph G is triangle-free, mu(empty) nonzero, and some matching M has G minus M a pseudoforest. This includes K_(3,3), where M is a perfect matching.

Thus **among 4-decomposable downsets**, only links with four pairwise-disjoint minimal zeros, all six compatibility edges, and failure of every relabeled hinge condition remain outside these criteria. This is a genuine reduction of the complete-compatibility case, not a proof of all 4-decomposable downsets. The criteria can be mixed across links. No left-linear claim.

For the triangle-free universal-star method (with only minimal-zero union stars and arbitrary conical profiles), the sharp complete-bipartite frontier is min(a,b)<=2 or (a,b)=(3,3). K_(3,4) and its supergraphs within the triangle-free class give an unconditional abstract method obstruction. This is not a concrete Boolean-downset counterexample.

## 1. Induction and exact residual guard

Induct on |S|, since the assumed condition is inherited by every link. A nonempty face Z gives a link I_Z whose Möbius values translate exactly: mu_{I_Z}(W)=mu_I(W union Z). Lift its inductively obtained expression by the full cube 2^Z, preserving the guards and allowed leaves, to obtain C_Z={W in I: W union Z in I}. Its signed Euler count e(C_Z)=sum_{W in C_Z}(-1)^|W| vanishes by toggling any coordinate of Z. Nonfaces give empty stars.

Let U be all faces containing a nonempty zero, R=I minus U; R is a downset with no nonempty zero. Let E,O be the counts of even/odd faces in R and B=[-O,E]. For any fixed U-part of a representable configuration, its R-part can be changed to any subset of the same signed Euler score. Indeed every adjacent pair W,W+i in R is expressible by constructing singleton W from all its subface cubes and lifting by i; the labels containing i are nonzero. Complementing the occupancy at odd faces turns adjacent-pair toggles into token-vacancy swaps on the connected Hasse graph, and adjacent transpositions generate all permutations. If mu(empty) nonzero, all R singletons are available, so residuals can be stripped entirely.

An addition or difference guarded on U can be implemented globally if all input/output residual scores are in B. For an addition with scores a,b, choose disjoint residuals of scores a,b using only their respective parities; if the signs agree, the bound on a+b guarantees enough faces. Reconfigure the inputs, then unite. For a difference with scores a,b, choose disjoint residuals of scores b and a-b and reconfigure the first input to their union, the second to the score-b subset. This proves the guarded realization lemma. When the bottom cancels and a formal expression uses only nonempty stars, every node has formal total Euler score zero. Hence the final node covering U has score -e(U)=e(R)=E-O and can be reconfigured to all of I.

The exact identity from the earlier proof is
     
     s_J=e(C_J intersect R)
         = sum_{nonempty L, Z_J subset Z_L} (-1)^|L| t_L,
     t_L=e({W in I: Z_L subset W}),
     
where Z_J=union_{j in J} Z_j. Expand residual membership by inclusion-exclusion; when Z_J is not contained in Z_L, toggling any element of Z_J minus Z_L cancels C_J intersect {W:Z_L subset W}. When contained, this intersection is the entire filter. Consequently for every i,

     h_i := sum_{J contains i} (-1)^(|J|+1) s_J = 0.            (1)

Indeed for fixed L in the first formula only H(L)={j:Z_j subset Z_L}={i} survives the alternating sum; this forces L={i} and t_i=(-1)^|Z_i| mu(Z_i)=0. This permits overlapping zero labels. Also if the bottom cancels,

     sum_{J nonempty} (-1)^(|J|+1) s_J = E-O,                 (2)

because the same alternating expression has pointwise value 1 on U, where every compatibility profile is a cone on a contained zero.

## 2. Anchor-cover theorem

Use stars based on the anchors instead of the zeros. For each W in U, W contains some minimal zero and hence some anchor A_i. Its compatibility complex K_W={J:W union A_J in I} is a cone on i: c_J(W)=c_(J union {i})(W), where c_J denotes star membership. Therefore its alternating nonempty face count is 1. A pseudoforest anchor graph has no 4-clique. Assign each graph edge to a distinct incident vertex (orient tree components away from a root and unicyclic components cyclically and then outward). Form C_{A_i} minus the assigned pair-star, or just C_{A_i} if unassigned, plus each compatible triple-star. Every individual piece is globally guarded and Euler-zero. Their indicators sum to 1 on U by the conical identity, so they partition U.

If mu(empty)=0 their residual scores sum to E-O. Order the pieces with all partial scores in B: whenever the current sum is positive choose an available nonpositive term and conversely; such a step stays inside B, and if no opposite sign remains subsequent sums move monotonically to the feasible total. Use the residual guard lemma and final reconfiguration. If the bottom is allowed, strip residuals instead. The proof never needs the anchors to be zeros. For at most three distinct singleton coordinates the compatibility graph is automatically a pseudoforest. For four minimal zeros with any nonempty intersection between two, choose one coordinate in that intersection and one from each remaining zero, yielding at most three anchors. This eliminates the overlapping four-zero case.

## 3. Complete four-zero hinge construction

The earlier missing-edge proof is a separate valid branch. For the new hinge branch let the four zero labels be indexed 1,2,3,4 and suppress braces in C_J. The hinge inclusion is c13*c23 <= max(c123,c234) at every W in U. Construct the following formal expression, where plus denotes disjoint union and minus contained difference on U:

     L = ((C3 - C13) + C123) - (C23 - C234)
     A = L + (C4 - C34)
     H = ((C1 - C12) + C124) + (C2 - C24)
     D = (C14 - C134) + C1234
     B' = H - D
     F = A + B'.

All individual nested differences are globally guarded, as are (C3-C13)+C123, (C1-C12)+C124, and D. The remaining U-guards are verified as follows. Put c_J=1_{C_J}(W), and choose a cone index i with Z_i subset W. In the following table the entries describe L,A,H,D; substitute c_(J union {i})=c_J in every expression.

| cone index | L | A | H | D |
|---|---|---|---|---|
| 1 | c234 | c234+c4-c34 | 1 | c4-c34+c234 |
| 2 | c34 | c4 | c14+1-c4 | c14 |
| 3 | 1-c1+c12-c2+c24 | L | c1-c12+c124+c2-c24 | c124 |
| 4 | c3-c13+c123 | 1-c13+c123 | c1 | c1-c13+c123 |

In rows 1,2,4 nesting gives binary values at every intermediate node, D<=H, A+H-D=1. In row 3, the only way the first subtraction defining L could fail is c1=c2=1,c12=c24=0; this is exactly forbidden by the hinge. In the remaining row-3 cases L is binary, H<=1 by c124<=c24, D<=H (the C124 summand is present), and A+H-D=1. Thus all U-guards hold. Equivalently, of the 53 conical downward profiles on four indices, exactly three violate the hinge, and all other 50 replay every guard. No use of arbitrary intersections as allowed operations.

For bottom allowed, strip R and finish. For cancelling bottom, use (1) at i=3:

     s3-s13-s23-s34+s123+s134+s234-s1234=0.

Writing q(P) for the residual score of each formal node, we get

     q(L)=s34-s134+s1234,
     q(A)=s4-s134+s1234.

Both scores are feasible, since they are the actual residual scores of globally guarded configurations (C34-C134)+C1234 and (C4-C134)+C1234. All other nested differences and the three globally guarded additions already have feasible scores. By (2), q(F)=E-O, hence

     q(H)=E-O-q(A)+q(D)=E-O-(s4-s14),
     q(B')=E-O-q(A).

The interval B is invariant under q -> E-O-q, and s4-s14 is feasible by global star nesting. Therefore EVERY internal score is feasible. The residual guard lemma realizes the expression and repairs its final residual. This is an analytic four-zero extension, using a condition strictly weaker than a full star-simplicial peeling assumption.

## 4. Arbitrarily large K_(2,n) components, including cancelling bottoms

For a triangle-free compatibility component on vertices u,v,w_1,...,w_n with all edges between the two hubs and the leaves (missing edges allowed), interpret absent pair-stars as empty. A conical compatibility profile on this component is a singleton or a star subgraph centered at a contained zero. There are no triple stars. By (1), at each leaf w,

     s_w - s_uw - s_vw = 0.                                  (3)

Start P=C_u and, for each leaf w in any order, replace it by

     P_new = (P - C_uw) + (C_w - C_vw).

This is guarded on U. On a profile centered u, P has indicator 1 throughout, and the subtraction/addition both toggle c_uw. On a profile centered v, all P indicators vanish, C_uw empty there, and C_w=C_vw. On a profile centered a leaf z, P has indicator c_u if z unprocessed and 1-c_v if z processed. When w=z is processed, subtract c_u and add 1-c_v; other steps are zero because distinct leaves incompatible. Profiles in other components give all zero. Thus final P and C_v partition exactly the U-region belonging to this component.

For bottom cancelling, by (3) the residual score of P is always s_u, and the intermediate difference P-C_uw has score s_u-s_uw, feasible by actual global nesting C_uw subset C_u. Each C_w-C_vw is itself globally guarded. Thus every P_new is constructible. Keep final P and C_v as separate pieces; **do not assume their combined residual score feasible when other components exist**. For pseudoforest components use the ordinary vertex-minus-assigned-edge and triple-star pieces. Pieces from all components partition U because a profile centered at a zero cannot contain an index in a different compatibility component. Each piece Euler-zero, and their scores sum to E-O. The scalar ordering and guard realization of Section 2 finish the proof. If bottom nonzero, strip residuals. A component with one hub is covered by the pseudoforest case or an empty dummy second hub. This proves the unbounded-family extension.

## 5. Triangle-free matching-deletion criterion when bottom is allowed

Assume G triangle-free and a matching M with G-M pseudoforest. Assign each edge of G-M injectively to one incident vertex. Pair the endpoints of M into groups, with all unmatched vertices singleton groups. In U any profile is a graph star. If uv in M, then C_u intersect C_v = C_uv on U: if both vertices present and the cone center different, it would make a triangle in G. The group union is therefore (C_u-C_uv)+C_v on U.

Subtract from this group the edge-stars assigned to u and v, at most one each. They have disjoint endpoints (a shared external endpoint would form a triangle) so cannot both occur in a star profile; thus their union is disjoint on U and contained in the group union. Unmatched vertex groups use C_u minus its assigned edge or C_u. Each group has coefficient +1 on its vertex stars, -1 on its matching edge if any, -1 on all its assigned nonmatching edges. The group indicators sum to the conical Euler identity 1 on U, so they partition U. Because bottom is allowed, strip and reinsert R by singletons. This proves the stated criterion, not its cancelling-bottom extension for K_(3,3).

## 6. Sharp abstract complete-bipartite method obstruction

Consider an abstract triangle-free graph G and the universe of all singleton/star profiles. A state built from vertex and edge star columns is a linear combination of those columns, uniquely determined by its singleton values a_v and its single-edge-profile values p_e. These are binary for a reachable state. Its value on the profile centered v with a chosen subset F of incident edges equals

     a_v + sum_{e in F}(p_e-a_v).

Therefore a linear combination is a valid binary state on every profile iff at each v at most one incident edge disagrees with a_v (p_e != a_v). In particular the cut between a-selected and unselected vertices must be a pseudoforest, since each crossing edge disagrees with exactly one endpoint, and the disagreement assignment is injective. For a disjoint union of two states, both their a and their p values add as ordinary binary integers.

Now G=K_(3,4), with parts A of size 3 and B of size 4. Write (a,b) for the numbers of selected vertices in the two parts. The cut is the disjoint union K_(a,4-b) and K_(3-a,b). A complete bipartite graph is a pseudoforest iff its smaller part has size at most one or both parts have size two. Thus a=1 implies b<=2 and a=2 implies b>=2.

Every generator has a<=1. A guarded difference cannot increase a. At the first state with a>=2, a disjoint union must combine two a=1 states selecting distinct x,y in A; let z be the third. Their B selections P,Q are disjoint, sizes <=2 each, total >=2. Up to exchange of the states four cases remain.

* |P|=|Q|=2: in the first state the cut K_(2,2) on {y,z} and P uses exactly one disagreement at each vertex; z has a p=1 edge into P. Similarly the second state gives z a p=1 edge into Q. In their union z unselected has two disagreements, impossible.
* |P|=2, |Q|=1: write Q={q}. The first state already gives z a p=1 disagreement into P, so p_zq in the second must be 0. This spends q's one disagreement, forcing p_xq=1 in the second, hence p_xq=0 in the first (disjointness), spending x's disagreement. The first state also has a p_yb=1 for some b in P by saturation of K_(2,2); the second has p_yb=0, spending y's disagreement. At the sole r in B outside P,Q, both p_xr in the first and p_yr in the second must be 1. Their union has two disagreements at unselected r.
* |P|=2, |Q|=0: again saturation gives a p_yb=1 in the first, forcing p_yb=0 in the second, spending y's disagreement. For both r outside P, the second has p_yr=1; the first has p_xr=1 for at least one of these r, since x may disagree at most once. Their union violates r's bound.
* |P|=|Q|=1: at each of the two r outside P,Q, avoiding two p=1 edges forces one of the first p_xr or second p_yr to be 0. This spends x and y's single disagreements on different r. Hence if P={p}, Q={q}, first p_xq=1 and second p_yp=1; disjointness forces second p_xq=0 and first p_yp=0, spending q and p's disagreements. Therefore second p_zq=1 and first p_zp=1, again two disagreements at z.

Contradiction in all cases. The full universe has a=3, so cannot be generated by universal guarded star operations. Any triangle-free graph containing this K_(3,4) inherits the obstruction by restriction to its singleton/star profiles: any extra vertex or edge columns restrict to empty, and guards persist. Conversely K_(2,n) is generated by Section 4 on abstract U, and K_(3,3) by Section 5 with a perfect matching. Hence the complete-bipartite universal-star frontier is sharp. This restriction proof concerns abstract profiles, not an actual downset, and does not disprove NCPD for any Boolean complex.

## 7. Quantitative bound and replay

For the bounded-four anchor/missing-edge/hinge subclass, every local construction uses each feasible nonempty star at most once, and at most four incomparable labels can be contained in a face. If J has at most four labels, their union has size at least |J| (the maximum antichain on a 3-element set has size 3, by direct enumeration). For F_6(I)=sum_{W in I}6^|W|, summing over containing faces yields the recursive link contraction

     sum_J F_6(I_{Z_J}) <= ((1+1/6)^4-1) F_6(I) = (1105/1296) F_6(I).

For anchors chosen as singleton coordinates, this applies directly; for an arbitrary incomparable anchor family with pseudoforest graph at most three can lie in any containing face. For the triangle-free branches at most two can lie in a containing face. All local constructions have O(k+l) operations, bounded by O(m) where m is the number of faces; in bounded-four local constructions O(1). The parity-repair interval gadgets give O(F_2(I)) unshared nodes per operation (see earlier proof). Therefore strong induction with the strict contraction gives O(m^log_2 7) actual unshared tree nodes in the bounded-four local subclass, O(m^(1+log_2 7)) in the combined arbitrary-count class, by F_6(I)<=m^log_2 7. No optimal-exponent claim.

Exact profile replay: [anchor/hinge checker](../sims/ncpd_anchor_hinge_agent29.py). It enumerates all 167 nonempty downward profiles (including the profile containing only the empty face), 53 conical profiles, and verifies all intermediate guards for the 50 satisfying the hinge; the other 3 violate a guard. It also checks exact integer residual score corrections on all 167 profiles, not just conical ones, and all 10 three-anchor conical profiles. The analytic proofs above do not depend on finite search. Separate graph profile replay in [triangle-free checker](../sims/ncpd_triangle_free_agent29.py). Review and external priority pending; no verified increment. Remaining concrete 4-decomp frontier: four disjoint minimal zeros, all pairs compatible, and all oriented hinges fail; additional generators beyond minimal-zero union stars may be necessary.
