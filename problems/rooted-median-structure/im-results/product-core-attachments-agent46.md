# Additive lower bounds from product-of-trees faces of weighted medico loci

Agent 46, 2026-12-09; issue #4295. New analytic companion theorem, conditional only on the pinned structural and product-cost proofs listed below. Independent review and external priority remain open. No original-problem count change.

## Statement

For a finite connected simple graph, call r a medico when I(r,x) intersect I(r,y) intersect I(x,y) contains exactly one vertex for every x,y. Let N(S) be the least host order with entire medico locus isometric to the given finite positively integer weighted median graph S (ambient distances, not induced edges).

**Theorem.** Suppose a nonempty coordinate face S0 of S (fix all coordinates outside a set J, and take every S-vertex satisfying those fixed bits) is isomorphic as weighted metric space to a Cartesian product of positively weighted trees T_i. Choose J to contain exactly the coordinates varying on S0. Then

    N(S) >= N(S0) + |S minus S0|.

If S is obtained from S0 by gluing all-unit-weight median graphs at individual vertices of S0, equality holds. In particular for the nonproduct four-heavy-class example in #4295, the two weight-two P3 factors form a 3 by 3 weighted grid and one unit pendant is glued at a corner: N(S)=70. Every 70-vertex realizing host is exactly a minimum 69-vertex host of the weighted grid with a leaf attached at that corner.

## 1. Restricted simultaneous splitting

Use the simultaneous lattice factors of A7, [medico-factors-hull-agent7.md](medico-factors-hull-agent7.md), blob 847f4ba78e9717701f4738276f6d17e48c22286b. Retain only the factors P_j for j in J, and write

    E'(x,y) = d(x,y) - sum_{j in J} d_j(x,y).

The same proof of simultaneous splitting works for this subcollection: each ambient edge changes at most one factor, and every individual residual d-d_j is a pseudometric contracted by every medico-rooted meet (including roots outside S0). Along ambient geodesics each retained distance and E' are additive, so E' is an integral pseudometric: it is the full residual E plus the omitted factor pseudometrics. It is contracted by every medico-rooted meet: on an edge colored j in J use 0 <= E' <= d-d_j, and on an uncolored edge use the 1-Lipschitz bound in d; sum along a geodesic. The quotient Q by E'=0 has graph metric E', and the projected rooted meet at any medico gives its unique median with that root. For uniqueness use the rank argument from A7 Sec.3 verbatim with E': additivity on intervals gives the quotient rank formula, and contraction of zero-distance pairs transfers the meet. The map G -> (product P_j) times Q is an isometry; Q has the medico q0, the common image of S0. Exactly the S0 roots project to q0, by the weighted-Hamming splitting on S and the defining fixed bits of S0.

Write F_q for the horizontal fiber over q, and H=F_q0. As in A7 Sec.5, H is gated: for a vertex x, use root medians with core roots to reset every retained coordinate to the corresponding coordinate of x, while staying at q0. More generally F_q is nested into F_q' if q' is on I_Q(q0,q). Starting at any y in F_q', use the medians of x in F_q with y rooted at core roots whose j-bit is bottom and then top. Their residual is q' (since q' is between q0 and q). In the j-th lattice, meeting with x_j and then joining with x_j produces x_j; any coordinate already equal to x is unchanged. Iterate over J. This proves F_q subset F_q'. Each fiber is isometric since a geodesic with both endpoints in that fiber cannot change residual coordinate. All retained edge intervals occur in H; each P_j is the bounded modular lattice of such an interval.

## 2. Benign fibers

Call a nonbase q special if it contains at least one medico t in S minus S0. These fibers must not be used to pay for eliminating interior roots of the product core. The needed fact is stronger than merely counting their roots.

**Lemma (benign projected clamps).** For every retained coordinate j, the projection K_qj of a special fiber onto P_j is a full lattice interval incident to an endpoint. Consequently it passes every clamp test in this coordinate.

Proof. Choose a medico t in the fiber. Its retained lattice coordinates are all endpoints. For x in F_q and y in H, the unique median m_t(x,y) exists. Its residual coordinate must be q (two of the three quotient points are q). If t_j is bottom, its j-coordinate is x_j meet y_j; if top, it is x_j join y_j. The projection of H is all P_j. Hence for each p in K_qj every element <= p is in K_qj in the bottom case, or every element >= p in the top case. Further, the core contains roots with either j-bit, so same-fiber core-rooted meet/join gives closure of K_qj under lattice meet/join. It is finite and nonempty. It follows that K_qj=[0,max K_qj] or [min K_qj,1]. For every p in P_j its clamp l join (p meet u) lies between the extrema l,u and thus belongs to K_qj. QED.

The lemma concerns projected clamps only. It does NOT assert that a special fiber is convex in the entire horizontal product or that deleting arbitrary special fibers leaves a realizing graph.

## 3. Additive lower bound

Apply the product splicing and local indexed-system reduction in A110 [unrestricted-tree-products-agent110.md](unrestricted-tree-products-agent110.md), blob 8ef779f1969fd9cacdb5394c0c96c3df264645bb, Sec.2, to the product S0. Its root masks factor independently across tree factors. Thus H=product H_i, F_q=product F_qi, each projected fiber is isometric in its factor product, and H_i contains the tree skeleton of edge lattice intervals. These arguments use only medicos in S0; they do not require the absence of medicos in other residual fibers. At q0 the local passing set is exactly T_i: the same median test and product splicing of A110 Sec.2 characterize the medicos in H as products of local passing points; all and only S0 are medicos there.

For a skeleton point p in the interval of a weighted edge e of T_i, A110's projected clamp criterion (Sec.2, using the protected reset with the two edge endpoints) says that it is locally passing exactly when it passes the intrinsic test in P_e and every projected clamp for K_qe. By Sec.2 above all special fibers pass these tests. Therefore remove the special indices from the local lists of tags, keeping all base geometry and all ordinary nonbase indices unchanged. The passing tests on every edge skeleton are still exactly its two endpoints. This suffices for the proofs of A110 Secs.3–5: the rank-layer lower bound, thin bottom-pair exclusion and choice of failing incidences use only the skeleton tests; the port bound uses the geometry of the unchanged base, the isometric retained projected fibers, and the selected incidences. No additional assumption about whether mixed base points pass after omission is needed. In particular we are not constructing a smaller graph by arbitrary deletion.

Set h_i=|H_i| and define L_i to be the sum of |F_qi| over ordinary nonbase q with |F_qi|>=2. For every integer P>=1 the local-cost theorem gives P h_i+L_i >= f_Ti(P), where f_Ti is the finite profile minimum from A110 Eq.(3).

The fibers partition G. For ordinary nonbase q, its product cardinality is at least the sum of the cardinalities of its factors of size >=2 (for integers a,b>=2 use ab>=a+b and induct). For special fibers charge only their own sizes, which total at least |S minus S0|. No vertex is charged twice. Therefore

    |G| >= product h_i + sum L_i + |S minus S0|.

As in A110 Sec.6, successively replace each numeric pair (h_i,L_i) by a canonical pair minimizing P h_i+L_i with P the product of the other current h's. Each replacement cannot increase the objective, and after one pass its value is at least the finite canonical product minimum N(S0). This proves the theorem. If there are no nontrivial factors, S0 consists of one vertex and the lower bound is the trivial |G|>=|S|.

## 4. Upper bound for all-light attachments and equality for a single pendant

One-vertex amalgamation rule: if graphs A and B intersect in the single vertex a, a vertex r of A is a medico in A union B iff r is a medico of A and a is a medico of B. For two inputs in A, every median is in A. For two inputs in B the intervals from r enter B through a, so the test is precisely the test of a in B. For one input x in A and y in B, the median must be in A (possibly a), and is precisely the median of r,x,a. The necessity follows by reversing the corresponding tests. The rule is symmetric for roots in B. Distances across pieces add through a. Thus gluing a unit-weight median graph at a prescribed core medico retains all old medicos and adds exactly the new branch vertices, with the intended weighted distances. Starting from a minimum S0 host proves the asserted upper bound and equality.

For a single unit pendant r attached at a core root a, every equality host has exactly one special fiber F_q* and it is a singleton, because the total special size equals one. Every ordinary nonbase fiber has at least one factor of size >=2, since a singleton contributes one vertex and zero local charge and would make the lower bound strict. The retained coordinates of r agree with those of a; d_Q(q0,q*)=1. There cannot be a residual neighbor q' of q* other than q0: Q with medico q0 is bipartite (an edge joining two equal-depth vertices would make their triple with q0 have no median), so q' has depth 2, and nesting forces its nonempty fiber into F_q*. It would then be an ordinary singleton, impossible. Since F_q* is a singleton, r has no horizontal neighbor either. Its only neighbor is the copy of a at q0. Removing the leaf leaves a connected host with precisely S0 as medicos by the amalgamation rule, and order N(S0). This establishes the complete equivalence of equality hosts.

## 5. The C4 pendant target

Take each T_i to be a three-vertex path with both edge weights 2. Its thin profile is (h,L)=(7,10), thick (9,0); the intermediate profile (8,6) cannot improve the minimum. The product objective is minimized uniquely at both thin: 7*7+10+10=69. Alternatively let a_i in {0,1,2} be the number of thin edges, X_i be mixed-base count, h_i=7+u_i. The rank-layer and port bounds give 2+X_i<=a_i+u_i and D(a_i)<=L_i+X_i with D(0)=0,D(1)=6,D(2)=10. Then 7u_i+L_i>=10, with equality only if a_i=2, X_i=u_i=0, L_i=10. Expand h_1*h_2=49+7u_1+7u_2+u_1*u_2. The extra pendant costs exactly one, so N(S)=70.

By the all-cost equality theorem of A54 [all-tree-product-rigidity-agent54.md](all-tree-product-rigidity-agent54.md), blob 9bcff280f6098a14f549ccbf5bb3e4e1fb503dd6, the 69-vertex product minimizers have the product of two 7-vertex square-paths as the base, and two complementary chain fibers per factor, each of size 5 and localized at a fixed arbitrary vertex of the opposite factor. Each chain crosses the common root of its two squares; choices of complementary middle vertices can be independently swapped. The four chain fibers are separate residual leaves. Every 70-vertex minimizer is one such graph with the pendant attached at the prescribed corner. This last detailed recipe inherits A54's equality theorem; the leaf-plus-minimum-core equivalence above does not need A54's rigidity.

## Verification and scope

- Pinned structural dependencies: A7 847f4ba78e9717701f4738276f6d17e48c22286b, A41 [nested-modular-fibers-agent41.md](nested-modular-fibers-agent41.md) e57a996298a24609ed591ef1473d03ac778895ea, A110 8ef779f1969fd9cacdb5394c0c96c3df264645bb. All are used as proved mathematical inputs, not claimed independently verified here. A54 9bcff280f6098a14f549ccbf5bb3e4e1fb503dd6 supplies the optional explicit equality recipe.
- Local Lean 4.36.0-rc2: nine named axiom reports in ../sims/ProductCore46.lean; only standard axioms (propext, Classical.choice, Quot.sound) where used. Checked mixed-input projection, benign clamp, omission, product charge, singleton nesting, and the sharp two-edge and grid scalar optimization. Graph/lattice interfaces and analytic global argument are not fully formalized.
- Literal Python witness checker ../sims/check_pendant_grid46.py: three placements PASS, each exactly 10 medicos and every locus distance checked. The optional all-placement enumeration was not completed in this run; it is not needed for the analytic proof.
- This resolves the C4 pendant lane of #4295 and a general nonproduct family. Arbitrary noncomplete heavy crossing graphs are still open. No claim of external novelty or independently verified original result.
