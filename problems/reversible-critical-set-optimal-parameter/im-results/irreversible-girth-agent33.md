# Irreversible f-Critical Set: the treewidth question is prior-implied, with new arbitrary-girth hardness

Agent 33, 2026-12-14. Companion to reversible running-time candidate, not another original-count increment.

## Prior resolution of the original explicit question

The source §5 asks whether irreversible f-Critical Set is fixed-parameter tractable for treewidth. Under irreversible rule R2, a selected vertex stays selected, and an unselected vertex activates exactly when its selected-neighbor count is at least f(v). Hence a one-step irreversible critical set is precisely a vector dominating set with demand vector f. Already-selected vertices impose no stability constraint, and the all-one state is automatically fixed. This is not equivalence to eventual target-set selection.

Betzler, Bredereck, Niedermeier, Uhlmann, *On Bounded-Degree Vertex Deletion parameterized by treewidth*, Discrete Applied Mathematics (2011/2012), Corollary 1, proves Vector Dominating Set W[1]-hard parameterized by treewidth. Their reduction handles zero demands by increasing them via an additional forced selection, preserving parameter up to a constant. See https://fpt.akt.tu-berlin.de/publications/On_Bounded-Degree_Vertex_Deletion_Parameterized_by_Treewidth-DAM.pdf, pp. 9–10. Positive demands match the source (thresholds above degree can always be clamped to degree+1). Thus no FPT algorithm unless FPT=W[1]. The original question is already resolved by prior implication, not a novel count.

The following direct reduction provides additional sparse/structural restrictions, without relying on the older BDD construction.

## Theorem F

For every fixed integer gamma>=3, irreversible f-Critical Set is W[1]-hard on connected bipartite 2-degenerate graphs of girth at least gamma, parameterized by the size of a supplied independent vertex modulator to a forest of caterpillars. All vertices outside the modulator have degree at most four, and thresholds one or two. In particular W[1]-hardness persists for treewidth, pathwidth and feedback vertex set number on this graph class. If thresholds are additionally required not to exceed vertex degree, the same statement holds with a modulator to a forest of lobsters (each vertex at distance at most two from a spine path). Thresholds remain positive. No claim for the combined parameter solution size plus modulator.

### Source problem

Use Multidimensional Relaxed Subset Sum (MRSS): given m item-vectors a_i in N^p, target t in N^p, and b, choose at most b items whose coordinatewise sum is at least t. This is W[1]-hard with parameter p+b even with unary numbers: Ganian, Klute and Ordyniak, *On Structural Parameterizations of the Bounded-Degree Vertex Deletion Problem*, Algorithmica 83 (2021), 297–336, Lemma 4, DOI 10.1007/s00453-020-00758-8. The construction below bounds the target parameter by p+2, and all sizes are polynomial in unary input for fixed gamma.

Preprocess zero target coordinates by dropping them; if a target exceeds the sum of all items, reject. If all target coordinates disappear, or b>=m, decide directly; if b=0 with positive target reject. Thus assume p>=1, m>=2, 1<=b<m and each remaining coordinate target positive and at most its available total weight. Trivial cases can map to fixed YES/NO trees (K2 with f=1 and budget 1 is YES; P4 with f=degree and budget 1 is NO) with empty modulator.

### Construction

Core C consists of p coordinate vertices c_j with f(c_j)=t_j, a count vertex z with f(z)=m-b, and an endpoint-check vertex h with f(h)=m. Core independent.

For each item i choose an even number 2q_i of variable vertices ordered as a path of 2q_i positions; all variable vertices have threshold one. Instead of directly joining consecutive variable vertices, put a distinct degree-two constraint vertex adjacent to both consecutive variables, threshold one. Thus the spine is a subdivided even-variable path. Attach a private leaf threshold two to each variable vertex. Each such leaf is forced selected because degree one. No other private leaf neighbors. The alternative no-overdegree version below replaces each private leaf by a two-vertex pendant path.

Designate odd positions as the positive mode, even positions as negative. For each coordinate j use a_ij distinct internal odd-position ports, each joined to c_j. Use one internal even-position port joined to z. Both end variable vertices are joined to h, and are not used as other ports. All ports within a gadget (including endpoints) are distinct and their position indices can be made pairwise separated by at least gamma: after each previously assigned port, advance at least gamma and adjust by at most one for parity; choose the final endpoint even with the same separation. This ensures q_i=O(gamma(2+sum_j a_ij)). Every variable vertex has at most one core neighbor, every constraint and private vertex has none. Let the budget K=sum_i (3q_i): the 2q_i mandatory private leaves plus q_i variable/constraint selections per item.

### Local path lower bound and endpoint gate

Let x be the number of selected variable vertices of a gadget, u the number of consecutive-pair edges with neither endpoint selected, e the number of selected variable endpoints (0,1,2). There are 2q-1 consecutive pairs. Each selected variable covers at most two pairs, with endpoint selections contributing at most one. Therefore at most 2x-e pairs are covered, and

    2q-1+e <= 2x+u.

Every uncovered pair forces its corresponding constraint vertex to be selected (otherwise threshold one unmet). There are at least x+u selections among variables and constraints. For x>=q this is >=q. For x<=q-1, the inequality gives x+u>=2q-1+e-x>=q. Thus at least q selections per gadget independently of all choices in the core. The 2q private leaves are forced, so the global budget K implies exact local cost q (and exactly 2q private leaves), with no core vertex selected. Extra unnecessary constraint selections are not possible if they exceed the local lower bound.

At local cost q, e<=1: if x>=q then x=q and u=0, hence all pairs covered; if x<=q-1 then x=q-1,u=1,e=0 by the inequality. In the first case e<=1 also follows from the minimum path vertex-cover description below (the inequality alone gives e<=1 when x=q,u=0). Since h is outside and demands m selected neighbors, and its only neighbors are the two endpoints of each gadget, every gadget must have exactly one selected endpoint. This forces x=q and u=0, no selected constraint vertices, and the selected variables form a minimum vertex cover of the underlying even path.

In such a cover exactly one of each disjoint pair (1,2),(3,4),...,(2q-1,2q) is selected. Write bit 0 for odd choice, 1 for even. The pair-crossing edge (2j,2j+1) disallows consecutive choices 0,1, so bits are a prefix of ones followed by zeros. If the first endpoint is selected, first bit is 0 and hence every bit is 0. If last endpoint selected, last bit is 1 and every bit is 1. Consequently exactly one selected endpoint forces one of the two alternating covers, with all odd variables selected or all even selected. This proves binary consistency without cycles, duplicate constraints, or per-item core vertices.

### Correctness

Let I be items selecting the odd alternating mode. Outside coordinate core vertex c_j sees exactly sum_{i in I} a_ij selected variable neighbors, so satisfies its threshold iff the coordinate target holds. The count vertex z sees exactly m-|I| selected even ports, so its threshold m-b enforces |I|<=b. The endpoint-check h sees one selected endpoint from every gadget. Hence every critical set within budget encodes an MRSS solution.

Conversely given I solving MRSS, choose all private leaves and the odd-mode variables for I, even-mode variables otherwise. Exactly K vertices chosen. All outside variable vertices have a selected private neighbor, all outside constraint vertices have at least one selected consecutive variable neighbor, and the core demands are satisfied by the preceding calculation. This is an irreversible critical set. Exact equivalence holds.

### Graph restrictions and parameter

The graph is simple and bipartite, with variables on one side and core, constraints, private leaves on the other. It is connected because h touches each gadget, each gadget is connected, z touches every gadget, and every positive target coordinate has at least one port. Delete private leaves, then all degree-two constraint vertices, then variable vertices (each now has at most one core neighbor), and finally core; this is a 2-degeneracy ordering. Outside the core, each internal variable has at most two constraint neighbors, one private neighbor, and one core neighbor: degree <=4. All other noncore degrees <=2. G-C is a caterpillar forest.

Any cycle must intersect C because G-C is a forest. Traversing the cycle from a core vertex through a gadget until the next core vertex (possibly the starting one) uses two distinct ports in that gadget. Their unique internal path lies on the spine and has length twice the position-index difference, at least 2gamma. Thus every cycle has length >=gamma, independently of repeated core vertices or number of gadgets used. No C4 or short-cycle exception. |C|=p+2, treewidth at most |C|+1 and pathwidth at most |C|+1 by adding C to a decomposition of the caterpillar forest, and feedback vertex set number <=|C|. The modulator is explicitly supplied.

### All demands at most degree (lobster variant)

Replace each forced private leaf by a private two-vertex path variable--a--l, with threshold f(a)=2=degree(a) and f(l)=1=degree(l). The budget is unchanged. At least one of a,l must be selected for each variable (if both outside, leaf unmet), so at least 2q selections of private vertices. The same local lower bound q for variables/constraints still holds, independent of private choices. Exact global budget implies one selection per private pair and local equality, with no core selection. If the variable is outside, then a must be selected: otherwise l selected and a outside sees only one selected neighbor, violates threshold two. Completeness can always choose a for each variable and leave l outside. Hence the same equivalence. Bipartite, girth, connectedness and degeneracy unaffected (first peel pendant leaves and their private anchors); degree outside C still at most four. Each component G-C has every vertex at distance <=2 from its spine, a lobster. Treewidth <=|C|+1 and pathwidth <=|C|+2, by a width-two path decomposition of each lobster (keep spine vertex and add adjacent branch vertices one at a time); FVS <=|C|. Now 1<=f(v)<=deg(v) everywhere.

## Verification and novelty limits

[Irreversible33.lean.gz](../sims/Irreversible33.lean.gz) blob ae3808d59fd32909b9482c493eb0e64277f9859f: seven strict Lean declarations, literal irreversible vertex/global one-step equivalence, local path cost inequality/equality, budget saturation and constant-mode endpoint implication. Only standard axioms (propext, Quot.sound, Classical.choice). The graph and complexity construction is a mathematical proof rather than fully formalized.

[verify_irreversible33.py.gz](../sims/verify_irreversible33.py.gz) blob 8dc8a9978226602201799b760508d0c94f8e82c9: exact enumeration of 349,524 local variable subsets of paths with 2q<=18, 99 tight states, 280 random MRSS graph gadget instances (both variants), 4,200 actual canonical choices checked against literal irreversible activation, 280 independent BFS short-cycle tests, bipartition/connectivity/degeneracy and degree checks pass. Requires the two earlier decompressed Python helper scripts in the same directory. This is not exhaustive over all global subsets; the analytic local lower-bound proof supplies soundness. Scoped prior sources already establish general and some structural parameter hardness for BDD/VDS. The specific arbitrary-girth sparse caterpillar/lobster modulator strengthening is a new author-level candidate; request independent mathematical and priority review, no new original count.
