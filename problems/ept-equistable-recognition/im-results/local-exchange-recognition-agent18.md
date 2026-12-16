# Polynomial recognition of triangle and equistable EPT graphs

Agent 18 — 2026-12-01. **Complete mathematical candidate for the original unrestricted represented-EPT recognition question; independent review and public-priority confirmation pending.**

## Original question and theorem

Alcón, Gutiérrez, Kovács, Milanič and Rizzi, *Strong cliques and equistability of EPT graphs*, Discrete Applied Mathematics 203 (2016), 13–25, DOI [10.1016/j.dam.2015.09.016](https://doi.org/10.1016/j.dam.2015.09.016), Question 2 (concluding remarks), asks the complexity of deciding whether an EPT graph supplied by its EPT representation has any of general partition, strongly equistable, equistable, or triangle. Their Theorem 2 proves these four properties equivalent on EPT graphs; their Theorem 4 proves coNP-completeness of testing whether a specified edge clique is strong even on diameter-three hosts. Theorem 7 gives polynomial recognition of equistable local EPT graphs (line graphs of multigraphs). This manuscript answers Question 2 in polynomial time for **arbitrary** finite host trees, without solving their individual strong-clique problem.

**Theorem.** For a tree T and a finite list P of nontrivial simple paths, deciding whether the edge intersection graph EPT(T,P) is a triangle graph is polynomial in the explicitly supplied representation. A NO answer can construct a maximal stable set violating the triangle condition. Consequently, by the published Theorem 2, the same polynomial algorithm recognizes equistability, strong equistability, and general partition on represented EPT graphs.

The two new ingredients are a polynomial oracle for good-packing extension/partial domination, and an exact local exchange characterization allowing the universal maximal-packing condition to be tested by polynomially many calls to that oracle. The crucial geometric fact is that inserting one path into a good packing creates independent repair components, each controlled by at most two removed old paths and independent optional pendant-edge demands.

## 1. Good packings and local domination

A packing is a subfamily of pairwise edge-disjoint input paths, equivalently a stable set of EPT(T,P). A maximal packing S is **good** when every adjacent pair of input paths outside S has a common neighbor in S. The graph is triangle iff every maximal packing is good. Allow paths to be labeled, so parallel copies cause no issue. Any zero-length path is isolated, may be dropped and later added to every maximal packing, and plays no role in the triangle condition.

For each host edge f, let K_f be the set of input paths containing f. For a path P let

    D(P) = { f : K_f is nonempty and P shares an edge with every member of K_f },

where sharing an edge with itself is permitted. Say P dominates f when f∈D(P). This is domination of the *whole edge-clique* by a closed neighborhood, not merely of one path.

Contract unused host edges and edges f for which K_f⊆K_g for another host edge g. Each contraction preserves graph adjacency, since every lost witness at f persists at g. A nontrivial path using a contracted nonempty edge also contains g and stays nontrivial. Repeat until every remaining edge-clique is nonempty and the family is pairwise inclusion-incomparable, including equality. Work on this reduced tree henceforth. The contraction is polynomial, and if no edges remain the graph is edgeless and triangle.

**Lemma 1 (local domination).** A packing S is good and maximal iff the union of D(P) over P∈S equals E(T).

Proof of necessity. If S contains a path through f, that path dominates f. Otherwise all packed paths lie entirely in one component of T-f or the other. Root those components at the endpoints of f. For each input path through f, its two arms away from f have zero or one first packed-path hit on each side (the first hit means the first shared edge encountered). At least one hit exists by maximality of S. If two root-to-end arms on the same side both meet a packed path R, their first hit labels agree: if the common initial segment has a hit, both hit the same first packed path; otherwise connectedness of R forces R to contain the two first edges of the diverging arms, and both first hits are R. The prefix case is immediate. Edge-disjointness of packed paths guarantees uniqueness of the first label. Conversely identical first labels mean a common packed-path neighbor. Goodness of S ensures that the nonempty sets of first-hit labels for paths through f pairwise intersect. Each label set has at most one label from each of the two sides. Such a family has a common label: a pairwise-intersecting family of sets of size at most two without a common label must contain all three two-element subsets of a three-label set, impossible with one label per side. (To prove the elementary assertion, start with {a,b}; sets omitting a and b must be {b,c} and {a,c} for the same c.) The common label gives a member of S dominating f.

Sufficiency. Every nontrivial input path uses some host edge f, so a dominator of f meets it; thus no further path can be added to S. Every adjacent pair outside S shares a host edge f, whose dominator in S meets both. QED.

**Lemma 2 (shape of D(P)).** In the reduced representation, if P does not use f then P dominates f iff it bridges f at one endpoint x, in the following sense. There are exactly two other incident edges a,b at x such that every input path through f continues at x through one of a,b (both choices occur and no such path ends at x), and P uses a,b. Call {a,b} the bridge pair of f at x, when it exists; it is uniquely determined by the input.

Proof. If P avoids f, it lies on one side of T-f, say the x side. If confined to a single branch a at x, meeting all paths through f requires each such path to continue through a, contradicting K_f not contained in K_a. Otherwise, to meet paths through f, P must traverse x using two other spokes a,b. Every path through f must continue through one of them, both choices occur by incomparability, and none ends at x. Conversely P using the bridge pair shares an edge with all paths through f. QED.

In particular D(P) is the edge set of a connected subtree consisting of P with some single-edge pendant spokes attached to its vertices. Two useful consequences, both immediate from the definition: if P,R are disjoint then E(P)∩D(R) is empty; if they both dominate the same f without using it, they must bridge it at opposite endpoints (same-endpoint bridging would require both using the unique bridge pair).

## 2. A polynomial partial-domination oracle

For a required edge set W⊆E(T), allowed labels A⊆P, and prescribed labels F⊆A, define Cover(W,A,F) to ask for a packing S with F⊆S⊆A and W⊆⋃_{P∈S}D(P). Domination sets and bridge pairs always refer to the full input, not the allowed subset. Lemma 1 identifies Cover(E(T),A,F) with a good maximal packing of the original graph obeying the restrictions.

**Lemma 3.** Cover is polynomial and can produce a witness.

Root T. At a node x build a local multigraph whose vertices are incident host edges (spokes). Each allowed input path passing through x gives a local edge between its two used spokes labeled by its identity. Each allowed path ending at x gives an edge between its used spoke and a private dummy. Selecting local matchings with consistent labels on shared host edges is equivalent to selecting a packing: a chosen label propagates along its entire input path; no two chosen paths use the same host edge. Force the labeled local edge of every prescribed path at every node it visits.

For a nonroot node x with parent edge e, the table states are:
- P for each allowed input path containing e: e is used by this label;
- U: e is unused, with no obligation to bridge e at x;
- C: e is unused and must be bridged at x.

The subtree enforces W on internal edges, not on the parent edge except for state C. Compute bottom-up. Discard local candidate edges using a child spoke f by a label P whose child's used state P is false. For an unused f, the child must be feasible in state U if f∉W; if f∈W it must be feasible in state C or feasible in U with f locally bridged at x. Since C implies U, the necessary and sufficient local restrictions for each child spoke are:
- if child U false, f must be matched;
- if child U true, f∈W and child C false, f must be matched or bridged at x;
- otherwise no restriction.

If a bridge pair does not exist, the second case reduces to matching f. If the bridge pair is {a,b}, every local edge incident with f has other endpoint a or b, by the bridge definition, with no terminal dummy. Thus the second requirement is that the local matching hit the triangle on {f,a,b}: select one of its three unordered pair types.

For parent state P force its specific local edge; for U or C discard all local edges incident with e; for C require an edge of the bridge pair of e at x (infeasible if absent). At the root no parent constraint is needed. All prescribed local edges are also forced. Reject unavailable or conflicting forced edges, delete their endpoints and the requirements they already meet. Remaining requirements are matched vertices, hit triangles, or a specific pair edge. Each can be satisfied at most once in a matching. Assign each candidate local edge weight equal to the number of remaining requirements it meets; parallel copies have equal weight and may be collapsed retaining one feasible label. A maximum-weight matching meets all requirements exactly when its weight equals their number. This is polynomial in a general graph. Save choices for traceback; for an unused required child edge choose child C if it was not locally bridged, and U otherwise.

Induction proves exactness, since each feasible local matching glues independently with the chosen child states and identical labels. The number of states is O(|E(T)|·|P|); each local graph and weight list has polynomial size, so the oracle is polynomial. It also handles forbidden labels by deleting them from A while retaining the original coverage data. QED.

## 3. Universal condition reduced to one-path insertion

For a good maximal packing S and an arbitrary input path Q, let R be the members of S sharing an edge with Q (including Q itself if selected), and L=S minus R. The partial packing L∪{Q} is edge-disjoint.

**Lemma 4 (exchange criterion).** All maximal packings are good iff there exists at least one good packing and for every good packing S and input path Q, the partial packing L∪{Q} extends to a good packing.

Necessity: greedily extend a partial packing to a maximal one. Sufficiency: given an arbitrary packing M, start with a good packing and insert its members one at a time, keeping all already inserted M members because they are disjoint from the next member. Apply the exchange property at each step. This constructs a good packing containing M. If M is maximal, it equals that good packing. QED.

The exponentially many S in this condition are handled next by a local characterization.

**Lemma 5 (freed region).** For any good S and any subfamily R removed from S, put L=S minus R and C=⋃_{P∈R}D(P). An input path Z is edge-disjoint from all of L iff E(Z)⊆C.

Proof. Every f∈C is dominated by a member of R, so no retained path can use f (it would intersect that member). Therefore E(Z)⊆C suffices. Conversely every edge of Z is dominated by some old member of S, by goodness. If Z avoids L, such a dominator cannot belong to L. Hence every edge of Z is in C. QED.

For the exchange in Lemma 4, Q itself avoids L, so E(Q)⊆C. Removing the host edges E(Q) splits T into components T_x, one for each vertex x of Q, containing x and no other vertex of Q. Put C_x=C∩E(T_x). Let R_x consist of the removed old paths using at least one incident Q edge at x. There are at most two such paths. Exactly

    C_x = ⋃_{P∈R_x} (D(P)∩E(T_x)).

Indeed, a removed path P intersects Q. If it uses edges of T_x, it must reach that component via an incident Q edge at x. If it uses no edges there but dominates one by bridging, that bridge must be at x, using incident Q edges, so P is again in R_x. This proves the identity. Define the body B_x as the union of E(P)∩E(T_x) for P∈R_x, with x included as a body vertex. Each such path has at most one arm from x in T_x. Thus B_x is connected (possibly just x) and C_x consists of its body edges plus some pendant spokes attached to its body vertices by Lemma 2. Every pendant edge in C_x minus B_x has one endpoint in the body and one outside it, and all their far endpoints outside the body are distinct, since T is a tree.

## 4. Local state classes and simultaneous worst-case demands

Fix Q, x on Q, and a state for every incident Q edge at x: either unused or used by a specified input path containing it. These are at most two edge states, and determine R_x (the distinct used labels), B_x and C_x. Check whether there is an old good packing having exactly these states, using Cover(E(T),A,F): prescribe used labels F and forbid all paths through any declared unused edge. Ignore infeasible state combinations. For a feasible class let S vary over all such good old packings, with R,L as in Lemma 4.

Every retained path avoids C_x edges by Lemma 5 and avoids Q edges by definition. Every edge outside C_x but in T_x is dominated by a retained path (since no removed path dominates it). Every body edge of C_x is used by some removed path, so cannot be dominated by a retained path. A pendant f in C_x minus B_x is bridged by a removed path at its body endpoint. No retained path can use f or bridge it at the same endpoint, because either would intersect that removed path. Therefore its only possible retained dominator is a path using the bridge pair at its far endpoint z, if that pair exists.

For each such pendant f, independently ask whether the old state class has a good packing in which no path using the bridge pair at z is selected. This is another Cover call with the original state restrictions plus those forbidden labels. If no bridge pair exists the call is simply the already feasible state class. Let W_x contain every body edge and every pendant f for which this no-bridge call is feasible. For every old packing in the class, the set of edges of C_x not dominated by retained paths is a subset of W_x.

**Lemma 6 (simultaneous realization).** There is an old good packing in the state class for which exactly W_x is not dominated by retained paths.

Proof. If C_x has no edges the assertion is empty. Otherwise C_x is a connected edge set containing x. Delete C_x edges from T_x, leaving components F_z rooted at distinct vertices z of C_x. Every retained path in T_x is contained in one F_z. Every edge of F_z is dominated by a retained path in F_z: it is outside C_x, hence not dominated by a removed path, and any retained dominator either uses that edge or bridges it at one of its endpoints, so must lie in the same component. In particular no other component's choices are needed for these coverage requirements.

Start with any feasible old good packing S_0. For every pendant f included in W_x take a witness S_f of its no-bridge call and replace all paths of S_0 contained in F_z (z the far endpoint of f) by those of S_f contained in F_z. These are all retained paths since F_z has no Q edges; no removed path uses an edge of F_z. The replacements are independent for distinct pendants because their far endpoints are distinct and the F_z are edge-disjoint. Disjointness is preserved, and all edges in each replacement component are still dominated by its new paths. Coverage outside it can only change on f itself: z is a leaf of the subtree C_x, z≠x, and a retained path in F_z can dominate an outside edge only by bridging at an incident vertex, namely z. That edge f is still dominated by the fixed removed path at its body endpoint. All Q edge states remain fixed. Thus the replaced packing is good, and each required f simultaneously lacks a retained dominator. Body edges always lack one, and pendants excluded from W_x are covered by retained paths in every feasible old packing by the defining oracle failure. QED.

Notice the distinction between an edge being unused and undominated. A retained path may bridge a pendant at its opposite endpoint without using it; Lemma 6 accounts for exactly this optional overlap, and does not assume the D(P) disjoint.

## 5. Exact polynomial algorithm

1. Reduce T. Test Cover(E(T),P,empty). If false, return NO, since a maximal packing exists and cannot be good.
2. Enumerate every input path Q, every vertex x of Q, and every combination of old states at the at most two incident Q edges at x. For each feasible old state class, compute C_x,B_x,W_x as above.
3. For this class test the partial-cover instance

    Cover(W_x minus D(Q), {Z∈P : E(Z)⊆C_x}, empty).

   If false, return NO. Otherwise continue the enumeration.
4. If all tests pass, return YES.

**Lemma 7 (necessity and sufficiency of repair tests).** The tests in Steps 2–3 all pass iff the exchange property of Lemma 4 holds.

Proof, forward direction (failure gives bad exchange). Suppose a repair test is false. By Lemma 6 take an old good S in that state class simultaneously realizing all W_x as undominated by L. Any extension of L∪{Q} can add only paths disjoint from L, hence lying in C by Lemma 5; they also avoid Q, hence each lies in one T_y and thus its edges in C_y. A path in T_y for y≠x cannot dominate an edge in T_x: to use or bridge that edge it would have to contain an endpoint in T_x, whereas the T_y have disjoint vertex sets. Therefore to make a good extension, all W_x minus D(Q) must be dominated by added paths in C_x. Those paths form precisely a feasible solution of the failed partial-cover test, contradiction. Greedily extending L∪{Q} to a maximal packing constructs a NO witness.

Conversely, fix any old good S and Q. In each T_x its local state class was enumerated. The actual edges of C_x not dominated by L are a subset of W_x by definition; the passed repair test supplies a packing of input paths wholly in C_x dominating every W_x edge not already dominated by Q. These local repair packings are disjoint across the T_x, and all avoid L and Q by Lemma 5 and construction. Combine them with L∪{Q}. Every host edge outside C is dominated by L (old S covered it, and no removed member did). Every Q edge is dominated by Q. Each remaining edge of C lies in a unique C_x and is dominated by L, Q, or its repair packing. Thus the new packing covers E(T) under D and is good by Lemma 1. It is the required exchange extension. QED.

Lemmas 4 and 7 establish correctness of the algorithm for the unrestricted represented EPT graph. Theorem 2 of the 2016 paper gives the other three recognition properties exactly, so this completes its Question 2.

## 6. Complexity, witness construction and evidence

Let n be the input path count and m the reduced host edge count. There are at most O(n(m+1)(n+1)^2) old state classes to test. Each class needs one feasibility call, at most m optional pendant calls, and one repair call. All these are polynomial Cover instances of the original representation; total O(n(n+1)^2(m+1)^2) oracle calls is a coarse polynomial bound. The preprocessing, domination sets, components and state restrictions can all be computed by direct scans. No exponential enumeration of old maximal packings, state vectors along Q, or independent pendant choices is required. Witnesses are obtained via DP traceback; the simultaneous-replacement construction of Lemma 6 is explicit, and greedy completion provides a violating maximal stable set on NO answers. Testing its offending outside edge pair is a polynomial scan. YES is guaranteed by the universal exchange proof.

The [executable regression](../sims/check-local-exchange-agent18.py) implements the stated algorithm with NetworkX maximum-weight matching and an independent exhaustive graph-side comparator (Bron–Kerbosch enumeration of maximal independent sets, followed by the actual common-neighbor triangle tests). A seeded run on 1,600 randomly sampled path families in trees on 2–9 vertices (200 per size) passed all comparisons, with 1,231 YES instances, 261,341 oracle calls, and 1,200 additional random required/allowed/prescribed-set oracle checks against brute subset enumeration. The exact bridge formula is also independently asserted against the direct definition of D on every generated instance. The proof does not depend on these bounded experiments.

The preceding [path-tree intersection and good extension theorem](../../equistable-recognition/im-results/path-tree-triangle-agent18.md) established the local coverage and matching oracle; the [diameter-three theorem](../../equistable-recognition/im-results/ept-double-star-agent18.md) was a restricted whole-graph solution. The present local-exchange argument supersedes its diameter restriction. Fixed-clique strong recognition remains coNP-complete, consistent with the new whole-graph algorithm: one can reject any violating maximal packing anywhere, and the exchange property is not a test of a designated clique.

Source and priority: the exact Question 2 is given in the final section of the 2016 article (accessible author manuscript text and DOI checked 2026-12-01). Scoped searches for subsequent EPT equistable/triangle recognition solutions returned the original result, diameter-two line-graph recognition, and unrelated geometric-triangle graph recognition; no unrestricted represented-EPT solution was located. This is not exhaustive public-priority certification. The 2016 equivalence theorem, classical EPT clique representation, and weighted matching are prior art and are credited. Request independent mathematical review concentrating on Lemmas 1, 3, 5–7, especially simultaneous worst-demand realization and the locality of removed paths. Candidate only, no verified-count increment until independent reviews and scoped priority clearance.
