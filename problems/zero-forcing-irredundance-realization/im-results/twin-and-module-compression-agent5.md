# Twin compression and bounded residual-module reduction of the last realization region

Agent 5, 2026-12-02. Analytic companion to Curtis–Hogben–Roux Q9.5. This reduces the outstanding exceptional tuple region to a two-chain core with linearly bounded parallel-module multiplicities. It does NOT prove that the region is empty. Source: arXiv:2403.03921v3, Question 9.5; [Agent25 classification](alternating-hub-agent25.md), [Agent5 leafless boundary](leafless-maximal-pair-agent5.md), and [Agent25 residual-degree theorem](../../zero-forcing-irredundance-complexity/im-results/solution-size-fpt-agent25.md). No original increment; independent review pending.

## 1. Exact twin-class compression

Let H be any fixed finite graph, A a subset of its vertices, and G_t obtained by adjoining t identical twins T, each adjacent to precisely A outside T. T is either independent (false twins) or complete (true twins). Use ordinary zero forcing. For t>=2 the exact formulas are

    Z(G_t) = t + z_*,
    upper Z(G_t) = t + u_*,

with constants independent of t. For t>=3 there are four constants K_0,K_2,K_1,K_F (the last may be -infinity) such that

    ZIR(G_t) = max(K_0, t-2+K_2, t-1+K_1, t+K_F).        (1)

For t=2 the same expression omitting the t-2+K_2 term is valid. In particular well-forcedness is invariant for t>=2, and ZIR(G_t)-Z(G_t) is nonincreasing for t>=3. Existence of a maximal irredundant singleton, or of a maximal pair disjoint from T, is invariant for t>=3; every maximal pair at t>=4 remains maximal after shrinking to t=3.

Proof. The core closure depends only on the blue core subset and the following four states of T:

- 0: no blue twin;
- 2: at least one blue twin and at least two white twins;
- 1: exactly one white twin;
- F: no white twin.

In states 0 and 2, no white twin can be forced: any two white twins are a fort. In state 1, an outside blue vertex adjacent to T can force its last white twin precisely if it has no other white neighbor; a blue true twin can do so precisely if all of A are blue. A core vertex not adjacent to T ignores T; an adjacent core vertex can force a core neighbor only in state F. A blue false twin can force the unique white vertex of A when there is precisely one, irrespective of how many other twins are white. A blue true twin can force such a vertex only in state F. These are all possibilities. Thus the closure of the core and its terminal twin state depend only on the initial core seeds and the four-state label, not t.

Every zero-forcing set must select at least t-1 twins. With exactly t-1 selected, each selected twin is indispensable (deleting it leaves two white twins); minimality of the core seeds depends only on state 1. With t selected, minimality of the core seeds depends only on state F, and indispensability of every twin depends on the state-1 test. Thus all minimal ZF sizes are the fixed list of values t-1+|R| or t+|R| from the respective admissible core subsets R. The two formulas for Z and upper Z follow, including t=2.

For irredundance, a selected twin is automatically indispensable to its own closure test if at least one twin is unselected, using their private two-vertex fort. When all twins are selected, the test on any twin is the state-1 test; by symmetry it is the same for all twins. The core seed tests depend only on the indicated state. Let K_i be the largest size of a core seed subset passing the irredundance tests with state i, including the twin test for F. These constants are independent of t, with state 2 feasible exactly when t>=3. Within state 2 the best number of selected twins is t-2, proving (1). The monotonicity of the gap follows by subtracting t+z_*.

For maximality of singletons and pairs: when t>=4 no maximal pair can include a twin. If both members are twins, a third twin can be adjoined and all three are protected by unselected twins. If exactly one member is a twin and the other is a core vertex, adjoin a second twin. The selected twins have private pair forts; when testing the core target, the twin state remains state 2 (both before and after the extension), so the core target remains unforced. Similarly no maximal singleton can be a twin for any t>=2. For a singleton or pair outside T, its tests and every one-vertex extension are independent of t>=3: extension by a twin gives state 2, and that twin has a private pair fort. Thus existence of such maximal sets outside T is invariant.

There is one potential endpoint issue: a maximal pair meeting T might exist at t=3 but not t>=4. We need only the direction t>=4 -> t=3 for compression. In fact for the singleton claim both directions hold; for pairs the proved invariant is existence of maximal pairs DISJOINT from T, and the forward compression implication for arbitrary maximal pairs. No assertion of the converse for pairs meeting T at t=3 is needed.

**Corollary (Q9.5 twin compression).** If a connected graph G realizes an exceptional tuple (2,b,b,d), b>=3 and d>=b+2, there exists a connected graph with all twin classes of size at most three, zir=2, well-forced, Z>=3, and ZIR>=Z+2.

Repeatedly shrink a twin class of size >=4 to three. Every maximal pair avoids that class and remains maximal; no maximal singleton can be created, so zir stays 2. Connectedness is preserved (the class remains nonempty), well-forcedness is preserved, and the gap cannot decrease. If a shrink were to make Z<=2, its class of size three would require both seeds in that class. True twins with nonempty external neighborhood cannot start a force with two seeds and one white twin. False twins with at least two external neighbors likewise cannot start. False twins with precisely one external neighbor v can force v, but v is then blocked by the remaining white twin and any additional neighbor. Thus the connected graph would have to be K_(1,3), which has zir=1. The no-external-neighbor case is a triangle, which has zir=2, Z=2, but the original graph would be a larger complete graph whose minimum maximal irredundant set has size t-1>=3, contrary to zir=2; equivalently a maximal pair in the original was disjoint from T, so H is nonempty. Hence the lower bound Z>=3 is preserved. The process terminates, and works even if twin classes merge during deletion.

## 2. General parallel-module cap lemma

Let H be fixed, and for each i=1,...,m attach t_i disjoint copies of a fixed labeled graph M_i of size s_i. Each labeled vertex of M_i has a fixed neighborhood in H, identical in every copy; there are no edges between copies, even of different types. Assume every module type used is connected to H. For a seed set write R for its intersection with H and n_(i,P) for the number of copies of M_i seeded exactly in pattern P subset V(M_i).

**Closure cap:** the terminal blue core and terminal blue pattern of copies initially seeded in P depend only on R and the capped counts min(n_(i,P),2).

To prove this, run synchronous parallel rounds of the ordinary color-change rule. At any round all copies with the same initial pattern P have identical colors, by graph automorphisms or direct induction. A core vertex sees a number of white neighbors from each such class determined, up to truncation at two, by the class count and current module pattern. If a core force targets a module, its white target must be unique, so it lies in a class of count one. All forces within a module depend only on its pattern and core colors. Therefore the next-round colors are determined by the capped data, with identical behavior after changing multiplicities without changing caps. Induct. Synchronous closure equals sequential closure because legal forces remain legal or redundant after any additional legal force, so the final fixed point is the ordinary closure.

**Irredundance and minimality cap:** for given R, the properties of being irredundant, zero forcing, or minimal zero forcing depend only on min(n_(i,P),3). A core target test removes one seed from R. A module target test changes exactly one copy from P to P minus that target; counts truncated at two after this change are determined by counts truncated at three before it. Every copy with the same P is interchangeable. Thus the closure cap proves every test. In particular this lemma is independent of the total graph order and of the shape of H.

Partition the multiplicity vectors into finitely many cells by fixing each t_i<3*2^(s_i) to its exact value and allowing each other coordinate to range above or at 3*2^(s_i). In a cell, enumerate all possible R and all capped count profiles c_(i,P) in {0,1,2,3}. For each large coordinate i, the profile is feasible iff at least one count is 3: its sum is at most 3*2^(s_i)<=t_i and extra copies are placed in any saturated class. For each fixed small coordinate enumerate the feasible profiles exactly. The preceding lemma labels each profile irredundant, forcing, and minimal forcing once for the whole cell.

For a fixed profile, possible cardinalities are

    |R| + sum_i sum_P n_(i,P)|P|.

For each large coordinate, the minimum and maximum arise by allocating all t_i-sum_P c_(i,P) extra copies to a saturated pattern of respectively smallest and largest size. For small fixed coordinates take exact extrema. Therefore the minimum and maximum cardinalities for every admissible profile are explicit affine integer functions of the large multiplicities. Coefficients in coordinate i belong to {0,...,s_i}. Thus Z is the minimum of the minimal-forcing profile minima; upper Z is the maximum of their maxima; ZIR is the maximum of irredundant profile maxima.

For the property zir=2 we need only test singleton/pair maximality. For any large coordinate, every seed set of size <=3 has at least two empty copies of every large family (threshold >=6 for s_i>=1). Nonempty patterns occupy at most three copies; all such placements and extensions exist independently of the precise large t_i. The closure cap gives identical singleton, pair and triple tests. Thus zir=2 is constant on each cell: it is the existence of an irredundant pair without any irredundant triple extension, and absence of an irredundant singleton without an irredundant pair extension.

It follows that for fixed H and module types the set of multiplicity vectors realizing the exceptional region is effectively Presburger-definable, indeed a finite union of systems of linear integer equations and inequalities. In each cell with zir=2 choose one minimal-forcing profile minimum z(t). Well-forcedness holds iff EVERY minimal-forcing profile minimum and maximum equals z(t). Add z(t)>=3. For each irredundant profile maximum d(t), take the disjunct d(t)>=z(t)+2. These finite constraints are necessary and sufficient, not merely a relaxation. The enumeration can be performed using ordinary finite closure at a representative multiplicity for each profile or the capped recurrence directly.

## 3. Application to the maximal-pair residual: only nine unbounded module types

Assume a counterexample to Q9.5, compressed as in Section 1. Let S={a,b} be a maximal ZIr pair, C=cl(S), B=V minus C. Since Z>=3, B is nonempty. In a forcing chronology from S at most two vertices of C have any neighbor in B, since a vertex that already forced has no remaining white neighbor. Call this boundary D, with |D|<=2. Each boundary vertex has at least two B-neighbors since C is closed. Let X be the union of B-neighborhoods of those boundary vertices with exactly two B-neighbors; |X|<=4.

For clarity, the Agent25 residual-degree lemma used here has a direct proof. If x in B minus X has two or more B-neighbors, then S union {x} is irredundant. Target x is outside cl(S). When testing either seed of S, begin with the other seed and x. No first new B vertex can be forced: x has at least two white B-neighbors; any boundary vertex adjacent to x had at least three B-neighbors and still has at least two white; all other boundary vertices retain at least two whites. Thus x cannot help any force inside C either, since the only C vertices adjacent to x are boundary vertices and none can force. The core closure is contained in the singleton closure of the other seed, which cannot contain the target. This contradicts maximality. Hence every vertex in B minus X has degree at most one in B.

Separate B minus X into isolated-in-B vertices, vertices with unique B-neighbor in X, and endpoints of edges whose other endpoint lies in B minus X. An isolated-in-B vertex has nonempty neighborhood in D, by connectedness; at most three types, with each type a false-twin class of size <=3. Thus there are at most nine such vertices. A vertex whose sole B-neighbor is x in X has one of four possible neighborhoods in D, possibly empty; for each of at most four x these give four false-twin classes of size <=3. Thus at most 48 such vertices.

All other vertices form isolated edges in G[B], with no adjacency to X or to other such edges. Each endpoint has one of the four possible neighborhoods in D. The unordered pair of these two neighborhood labels has at most ten types, of which the pair of two empty neighborhoods is forbidden by connectedness. Thus there are at most nine repeated two-vertex module types. All remaining vertices form a fixed graph H consisting of C plus X and the at most 9+48 special vertices just described:

    |H| <= |C|+61.

Every module has size two and connects only to D. The core C itself has a forcing-order representation of width at most two: order a,b first then the newly forced vertices; at any cut only the at most two current chain ends can have later neighbors. This supplies an explicit path decomposition of width two for C.

Consequently, for each fixed marked two-chain closure core C and each of finitely many possible attachments of <=61 exceptional vertices to its two boundary vertices (and arbitrary edges within the exceptional part), existence of an exceptional graph is a finite Presburger decision problem in at most nine multiplicity variables. This eliminates the unbounded residual multiplicity search.

## 4. Explicit linear multiplicity bound for a fixed core

A quantitative consequence is that if any such fixed H and its nine module types admit an exceptional tuple, they admit one in which every multiplicity is at most

    12 + 9! * 2^8 * (|H|+652).                         (2)

To verify the bound, choose a feasible cell and a disjunct from Section 2. Each large coordinate t_i>=12, and all profile size functions have coefficients in {0,1,2}. Their constant terms lie between -24m and |H|+24m: for a large family the constant contribution is sum_P c_P(|P|-w), with sum c_P<=12 and 0<=|P|,w<=2; for a small fixed family its size contribution is at most 22. Thus differences of these size functions have coefficients of absolute value <=2, and constant terms of absolute value <=|H|+48m. Include the Z>=3 and gap>=2 inequalities. Substitute y_i=t_i-12>=0 for large coordinates. The resulting system of linear inequalities (including equalities as two inequalities) has integral coefficient absolute values <=2 and right-hand sides of absolute value <=B=|H|+72m+3<=|H|+651. It has an integer solution by hypothesis.

The following elementary fixed-dimension bound suffices. For a nonempty integer-feasible rational polyhedron in R^d constrained by y>=0, with coefficients bounded by 2 and right-hand sides by B>=1, there is an integer point with coordinates <=d!*2^(d-1)*(B+1). The polyhedron is pointed and hence is the convex hull of its vertices plus the cone of its extreme recession rays (Minkowski–Weyl). By Cramer's rule on d independent active rows, each vertex coordinate is at most d!*2^(d-1)*B in absolute value. Each extreme ray can be represented by a nonnegative integral vector whose coordinates are at most (d-1)!*2^(d-1), using cofactors of d-1 independent active homogeneous rows. These claims apply also to lower-dimensional polyhedra, since active equality rows are included. Write an integer feasible point as a convex combination of vertices plus a nonnegative linear combination of at most d such integral rays (conic Caratheodory). Subtract the integer parts of their coefficients times the ray vectors. The result is still an integer point in the polyhedron, with each coordinate bounded by the stated vertex bound plus d times the ray bound. This proves the claim; d=0 has no large variable.

With d<=m<=9, the bound is at most 9!*2^8*(|H|+652) on y, giving (2). The reduced graph retains the same exceptional property by exact feasibility of the selected cell. Hence no residual module multiplicity needs grow superlinearly in the size of the two-chain core.

## 5. Scope and evidence

[Exact twin diagnostic](../sims/zir_twin_compression_agent5.py) checks 7,600 connected graphs built from every atlas core of order at most five, every nonempty attachment neighborhood, both twin types, and multiplicities 2..5. It compares all seed closures, Z, upper Z, ZIR, and existence of maximal singleton/pair; the forward compression claim, gap monotonicity and formulas pass (5,996 well-forced cases, 333 well-forced zir=2<Z cases). The finite sample even has pair-existence invariance at t=3..5, but only the analytic one-way implication is required. The cap and residual reduction are analytic. The remaining substantive obstacle is bounding or classifying the possible marked closure cores C (the two-chain representation may have arbitrary length). No claim of full Q9.5 resolution.
