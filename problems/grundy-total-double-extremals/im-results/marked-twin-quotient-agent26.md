# Marked true-twin quotient characterization of double-Grundy extremals

Agent 26, 1 December 2026. Complete candidate characterization for Brešar–Henning–Rall (2016), §9 Problem 6. Independent review and scoped external priority pending; no verified-count increment.

## 1. Original problem, notation and main theorem

Brešar, Henning and Rall, *Total dominating sequences in graphs*, Discrete Mathematics 339 (2016), 1665–1676, DOI [10.1016/j.disc.2016.01.017](https://doi.org/10.1016/j.disc.2016.01.017), [arXiv:1601.07525](https://arxiv.org/abs/1601.07525), §9 Problem 6 asks to characterize graphs satisfying

    γ_gr^t(G) = 2 γ_gr(G).

The bound is their Theorem 7.1 (the reference to Theorem 8.1 in §9 is a numbering error). We treat every finite simple isolate-free graph, without connectivity assumptions. The empty graph can be included with both numbers zero. To formulate hereditary and blow-up statements, for a graph with isolates let t(G) be the maximum length of a legal open-neighborhood sequence, equivalently the total Grundy number after deleting isolates. Let g(G) be the maximum length of a legal closed-neighborhood sequence. A legal sequence is one in which each chosen vertex has a neighbor (open case), or a neighbor or itself (closed case), not covered by earlier chosen neighborhoods. Legal sequences extend to cover every coverable vertex. On isolate-free graphs t and g are exactly the original invariants.

Two vertices are true twins if their closed neighborhoods are equal. Their equivalence classes are cliques; between classes all or no edges are present. Let H be the canonical true-twin quotient, one vertex per class, with M⊆V(H) marking classes of size at least two. H has no distinct true twins. For a graph H and subset S, define:

* Open peel: delete x∈S whenever some vertex u of H satisfies N_H(u)∩S={x}.
* Closed peel: use N_H[u] instead of N_H(u).

A peel does not delete vertices from H; only the residual set S changes. A stopping set is a nonempty S for which every relevant neighborhood intersects S in zero or at least two vertices. The terminal residual is independent of the order: every stopping subset of the original set survives, and any nonempty terminal residual is a stopping subset. Thus a set peels to empty iff it contains no stopping subset.

**Theorem 1 (complete constructive characterization).** Every nonempty graph with t(G)=2g(G) is obtained, and only obtained, by the following construction.

1. Choose a finite simple true-twin-free graph H, an independent set B⊆V(H) of cardinality r≥1, and a marked set M⊆V(H).
2. Require that every (r+1)-element subset of V(H) contains a nonempty closed stopping set. (The condition is vacuous if r=|V(H)|.)
3. Require that B minus M contains no nonempty open stopping set; equivalently the open peel from B minus M ends empty.
4. Replace each marked vertex by an arbitrary clique of size at least two and each unmarked vertex by a singleton, joining two cliques completely exactly when the corresponding base vertices are adjacent.

The resulting graph has g(G)=r and t(G)=2r. In particular it has no isolated vertices. Conversely the canonical true-twin quotient of every equality graph has these properties for at least one B. All tests are stated solely in terms of vertex sets and intersections with ordinary graph neighborhoods. They require neither Grundy parameter nor computation over orderings of a sequence.

An equivalent useful version is: the true-twin quotient H belongs to the class F_alpha of graphs with g(H)=α(H), and some maximum independent set B of H becomes completely open-peelable upon marking and deleting B∩M. Here F_alpha is the class investigated by Bacsó, Brešar, Kuenzel and Rall (2023), not a newly invented unresolved condition: Step 2 gives an explicit independent graph-only test in place of it.

The quantifier over B is existential, not universal. The graph with edges 02,03,04,12,13,14,24 (graph6 D]w) has quotient C4 with one marked class, and just one of the two maximum independent sets succeeds.

## 2. A sharp strengthening of the factor-two inequality

For any finite simple G let μ(G) be the maximum cardinality of an independent vertex set B for which the open peel from B ends empty. Equivalently, it is the maximum size of a uniquely restricted matching with one side an independent set B and the other side A disjoint from B, in the bipartite graph of the G-edges between A and B. We prove both the equivalence and the new two-sided estimate

    2μ(G) ≤ t(G) ≤ g(G)+μ(G) ≤ g(G)+α(G) ≤ 2g(G).       (1)

Consequently

    t(G)=2g(G) iff μ(G)=g(G) iff μ(G)=α(G)=g(G),         (2)
    g(G)−μ(G) ≤ 2g(G)−t(G) ≤ 2(g(G)−μ(G)).               (3)

Proof of the matching interpretation: if the peel deletes b_1,...,b_s using a_1,...,a_s, the witnesses lie outside B (B is independent) and cannot repeat, since a previously used witness has zero residual neighbors thereafter. Thus a_i b_i is an edge and a_i b_j is a nonedge for i<j. This is a triangular perfect matching. Conversely, a unique perfect matching in a bipartite graph admits a triangular order: contract its matched pairs into indices, placing an arc i→j for each nonmatching edge a_i b_j; a directed cycle is exactly an alternating cycle. Unique perfect matching is equivalent to acyclicity (the symmetric difference of two perfect matchings consists of alternating cycles), and a reverse topological order makes all arcs point backward. The resulting order peels B.

For the lower bound in (1), choose such pairs. The open sequence b_s,...,b_1,a_1,...,a_s is legal: b_i first covers a_i (no earlier b_j with j>i is adjacent to a_i), then a_i first covers b_i (B is independent, and earlier a_j with j<i are not adjacent to b_i). Extend if needed. Hence t≥2μ.

For the upper bound we refine the deletion argument of the source Theorem 7.1. Fix a maximum open sequence S=(s_1,...,s_k), k=t(G), and call a row bad if every vertex newly covered by it is an earlier selected vertex of S. Let A be the bad rows and C=S minus A. Every row of C has an open footprint outside the earlier selected vertices as well as outside their open neighborhoods. It follows that C in its inherited order is a legal closed sequence, so |C|≤g.

Every vertex newly covered by a bad row belongs to C, not A: if bad s_i is covered for the first time by later s_j, then s_i itself covered an earlier selected vertex s_l, l<i; symmetry implies s_l had already covered s_i before s_j, impossible. Select one newly covered vertex b(a) per bad row a. They are distinct, selected before their paired rows, and form an independent set B: if two were adjacent, whichever was selected earlier would cover the later one before its own bad footprinter. Order the bad rows a_1,...,a_l chronologically and put b_i=b(a_i). Then a_i b_j is a nonedge for i<j, because b_j is first covered only at its paired later row. Thus B peels completely, and |A|≤μ. Adding proves t=|A|+|C|≤g+μ. Finally every independent set is a legal closed sequence, hence μ≤α≤g. The equivalences and deficit inequalities follow.

In every equality maximum open sequence k=2g, exactly g rows are bad, exactly g good rows form an independent set, and every bad row has exactly one newly covered vertex, the matched good row. Indeed all inequalities above are equalities: selected matched vertices exhaust C, and all bad footprint sets are nonempty disjoint subsets of C, forcing singletons. Therefore every maximum total sequence has an independent triangular matching certificate and can be reorganized into the two-block order above.

## 3. Twin quotient, closed test, and proof of Theorem 1

Closed-neighborhood coverage on a clique blow-up of H is always a union of whole classes. A class can be selected at most once in a legal closed sequence, and the legal sequences of classes are precisely those in H. Thus g(G)=g(H). Independent sets contain at most one vertex per class and correspond to independent sets of H, so α(G)=α(H).

For any subset S of vertices of any graph, the closed peel from S ends empty iff S can be ordered as a legal closed sequence. If such an order exists, its last row has a private closed-neighborhood footprint among S, hence is peelable. Repeating backward proves the forward peeling assertion. Conversely, the deletion order in reverse gives a legal sequence since each deleted row has a witness not adjacent, in the reflexive sense, to any surviving earlier row in that reverse order. Thus the absence of a completely closed-peelable (r+1)-set is equivalent to g(H)≤r. The order-independent stopping lemma at the start gives exactly Step 2. Since B is independent and has size r, we have g(H)=α(H)=r.

Now fix a base independent set B and choose one representative from each class. Denote the resulting independent set of G by B'. Every marked vertex b∈B can be peeled in G immediately using another member of its own class as witness. A witness from any class outside B has its open intersection with B' determined exactly by its ordinary neighborhood in H. A witness from a class in B can only meet B' in its own representative, and such a distinct witness exists iff that class is marked. Therefore after peeling all marked B vertices, open peeling on B' is identical to peeling B minus M in H. This is not dependent on the representative choices or any class multiplicity above two. By order independence, B' peels completely iff Step 3 holds.

If Steps 1–3 hold, the representatives give μ(G)≥r and g(G)=r, so (1) gives t(G)=2r. If G has equality, (2) gives an independent completely open-peelable set of size g(G); its image B in H is independent of the same size, and the preceding equivalences give Steps 2–3. This proves Theorem 1. There cannot be isolated vertices in a nonempty equality graph: an isolated vertex is present in every maximum independent set and cannot be open-peeled. Alternatively t and g are additive over components and an isolated vertex contributes t=0,g=1.

### 3.1 Explicit finite induced-pattern form for each r

For completeness the same characterization can be stated without peeling, as finite induced-subgraph constraints depending only on r. The positive family P_r consists of all graphs on 2r distinct vertices a_1,...,a_r,b_1,...,b_r in which B is independent, a_i b_i is an edge, a_i b_j is a nonedge for i<j, and all other pairs are arbitrary.

Generate the forbidden family F_(r+1) as follows. Start with two lists x_1,...,x_(r+1) and y_1,...,y_(r+1), distinct within each list. Allow arbitrary cross-list identifications consistent with that condition. Require every diagonal pair to be an edge or an identification, and every upper-triangular pair x_i,y_j (i<j) to be distinct and nonadjacent. Discard inconsistent requirements; fill all unspecified unordered pairs arbitrarily. This finite family has at most 2r+2 vertices per graph.

Then **t(G)=2g(G)=2r iff G contains an induced member of P_r and no induced member of F_(r+1)**. The P_r condition is precisely μ≥r. A forbidden member gives a closed legal sequence x_1,...,x_(r+1), with y_i as witnesses (earlier rows x_j, j<i, are nonadjacent and distinct from y_i), and conversely every closed legal sequence of r+1 vertices yields such an induced graph by choosing distinct footprint witnesses in its chronological order. Hence exclusion is precisely g≤r, and (1) proves the assertion. This provides a direct finite positive/negative graph-family construction for each possible value, independent of the characterization of F_alpha in the literature. It is not claimed that this generic obstruction list is minimal or small. The marked quotient theorem is more economical because it separates the base condition from the freely varying true-twin multiplicities.

## 4. Every nonempty twin-free graph misses the bound by at least two

We first need a simple private-neighbor fact. If I is independent, |I|=g(G), and an outside vertex y has exactly one neighbor x in I, then x,y are true twins. Otherwise the two closed neighborhoods differ, so put x,y in whichever order makes their second closed footprint nonempty. Every vertex of I minus x is adjacent to neither member of the pair and to no other member of I. Append these vertices, each footprinting itself. This is a legal closed sequence of length |I|+1, contradiction. This fact is consistent with the earlier F_alpha results (see §7), and is proved here to avoid any twin-free hypotheses on G.

If equality holds, §2 gives an independent legal open sequence of length g; its last row must have a private neighbor relative to the entire independent set. The private-neighbor fact forces true twins.

In fact the deficit-one case also requires true twins. Suppose t=2g−1, write g=r, and use the bad/good partition of a maximum open sequence in §2. Since |A|≤floor(t/2)=r−1 and |C|≤r, necessarily |A|=r−1, |C|=r. Let X be the union of all bad footprint sets. They are disjoint nonempty subsets of C. Exactly as in §2, X is independent: all its vertices are first covered by bad rows later than their own selection. Thus |X| is r or r−1. If r, C=X is an independent legal open subsequence, and its last row gives true twins. If r−1, each bad footprint is a singleton, and C=X∪{z}.

Let a be the first bad row and x its unique footprint vertex. It is adjacent to x but not to any other member of X, all of which are covered later by bad rows. If z occurs before a, then z is nonadjacent to every member of X (otherwise it would have covered that member before its assigned later bad row). Hence C is independent and again its last open footprint gives true twins.

If z occurs after a, suppose x,a are not true twins. Start a closed sequence with x,a in the order that makes both legal, and append C minus x in its original relative order. Every appended member of X minus x footprints itself: it is nonadjacent to x,a and other X vertices; if z precedes it in the appended sequence, then z cannot be adjacent to it, because in the original sequence z preceded its own selection and thus its later bad footprinter. For z, its original good-row witness is outside all earlier open neighborhoods and earlier selected vertices. The new closed sequence has only earlier vertices from the original sequence preceding z: both x,a preceded it, and all retained C rows preserve their relative order. Thus z still has that legal witness. The new closed sequence has length r+1, contradiction. So x,a must be true twins.

For r=1 the assumed t=1 is impossible (any edge gives two legal open steps, and an edgeless graph has t=0). We have proved:

    For every nonempty true-twin-free graph, t(G) ≤ 2g(G)−2.

The gap two is sharp, e.g. C4 has g=2,t=2; a singleton has g=1,t=0. As a result every connected triangle-free equality graph is K2, since adjacent true twins in a triangle-free graph cannot have another neighbor. All triangle-free equality graphs are disjoint unions of K2. In general every nonempty component of an equality graph must contain true twins.

## 5. Exact multiplicity-independent weighted quotient formula

The marked quotient determines t(G) itself, not only equality. For any clique blow-up of a base graph H with marked classes M, consider states (S,U), where S records fully covered base classes and U records used classes. Start both empty. The moves, for v not in U, are:

* if v∈M and v∉S: earn two, replace S by S∪N_H[v], and add v to U;
* otherwise if N_H(v) minus S is nonempty: earn one, replace S by S∪N_H(v), and add v to U.

Maximize the total earnings, allowing termination anywhere. Then this maximum equals t(G), for arbitrary blow-up sizes ≥2 at marked vertices and one otherwise. This also applies if H has further true twins.

Every move is realizable: the first type selects two distinct members consecutively, whose own class was untouched; the first covers the other members and the second covers the first member. The second type selects one representative with a fresh neighbor class. For the reverse inequality, normalize a maximum legal open sequence as follows. A class can be selected twice only if the first selected member is still uncovered at the second selection; a third selection is never legal since two members together cover the whole closed class neighborhood. If a marked class is first selected while its own class is undominated, and is subsequently selected twice, move the second selection immediately after the first. No intermediate row was adjacent to that class, or the second selection would have been illegal. Moving it earlier preserves legality.

If such a marked class v was selected only once, its first representative x is initially left uncovered. It is eventually covered, because a maximum sequence covers every nonisolated vertex. Insert a second distinct member immediately after the first. Only the later row that originally first covered x can lose a footprint. If it had any other new vertex, the sequence is now strictly longer, impossible. Otherwise delete that row, which has no other new coverage, leaving a maximum sequence of the same length and unchanged coverage thereafter. The deleted row cannot be part of an already normalized double: a double's first step covers its own other class members and the second covers its own class representative, whereas the deleted row's sole new footprint was x in a different class. The operation thus increases the number of immediately doubled marked classes or moves an existing double into consecutive positions; previously normalized doubles remain valid. Iterating terminates with all marked classes first selected while undominated doubled consecutively. At the boundaries between moves, all coverage is a union of whole classes, and the normalized sequence is precisely a legal weighted trajectory above. This proves the formula.

An exact subset dynamic program needs at most 4^q states and q candidate transitions per state for q=|V(H)| (bitset intersection cost may be added). In particular all multiplicity information beyond M is irrelevant, and the computation is fixed-parameter tractable in canonical true-twin quotient order, with polynomial input preprocessing.

## 6. Consequences and sharper structural special cases

### Minimal marked classes
For any base H with g(H)=α(H)=r, let μ_H(B) denote the maximum size of a subset of a specified maximum independent set B which can be completely open-peeled in H. The minimum number of vertices that must be marked to produce an equality clique blow-up is

    r − max_{B maximum independent} μ_H(B).

Indeed a complete peelable subset C of B can be retained while marking B minus C. Conversely, if marking M works on B, then the unmarked B minus M is completely peelable. A maximum peelable independent set C need not extend to a *maximum* independent set in a general graph; in particular the lower bound r−μ(H) always holds, but its equality is not asserted unconditionally. When a maximum peelable independent set extends to a maximum independent set, it is sharp. For a fixed B the minimal seed sets are exactly inclusion-minimal transversals of the nonempty open stopping subsets of B, with arbitrary redundant marks outside B allowed.

### Vertex-transitive graphs
The canonical twin classes of a vertex-transitive graph all have the same size. A nonempty isolate-free vertex-transitive graph has equality iff its class size is at least two and its quotient belongs to F_alpha. Necessity follows from §4 and quotient invariance; sufficiency follows by marking all classes, making Step 3 automatic. This is not a classification of vertex-transitive F_alpha graphs themselves. It implies equality recognition is at least as general as F_alpha recognition: for any finite H, the clique blow-up H[K2] has t=2g iff g(H)=α(H), by choosing both copies of every vertex of a maximum independent set.

### Exact g=2 family
For H0=complement(G), after choosing a vertex a in a closed sequence the uncovered set is N_H0(a). A legal closed sequence of length three exists iff some N_H0(a) and N_H0(b) overlap but the first is not contained in the second: the second row covers a nonempty proper subset of the residual, and a third can cover a remaining vertex (at least itself). Hence g(G)≤2 iff every two complement open neighborhoods are either identical or disjoint. This is equivalent to H0 being a disjoint union of complete bipartite graphs and isolated vertices: any two vertices with a common neighbor have equal neighborhoods, so each nontrivial connected component consists of two sets of mutually identical neighborhoods, completely joined and independently induced. Conversely such a union has the neighborhood property. Here g=2 iff there is at least one nontrivial biclique.

In the isolate-free case with g=2, equality t=4 holds exactly when at least one of these bicliques has a side of size at least two. An independent B={b1,b2} in G is an edge of H0, lying in one biclique. Its first private-neighbor witness in G must lie in the same H0 side as the matched b_i but be distinct from b_i, so that side has size ≥2. Conversely choose such a witness and then match the other b to a neighbor distinct from all three selected vertices. This is possible in the opposite H0 side if it has size ≥2, or outside the biclique; if neither exists, b would be isolated in G, excluded. The g=1 equality graphs are exactly complete graphs of size at least two.

### Cographs
For cographs the closed Grundy number equals independence number by disjoint-union additivity and the join identity g(X∨Y)=max(g(X),g(Y)): once vertices from both sides have been selected every vertex is closed-covered, and a first vertex from the other side can only finish coverage that a legal continuation within the original side could also finish. Starting from a singleton establishes the identity recursively.

For open maximum length, disjoint unions are additive, and for nonempty X,Y

    t(X∨Y)=max_{Z∈{X,Y}} [t(Z)+2·1_{Z has an isolated vertex}].

To prove it, a sequence starting in Z covers the whole other side with its first move. All subsequent moves within Z must have fresh neighbors in Z; the first move is allowed to be internally illegal only if its vertex is isolated in Z. A first move from the other side then covers all remaining Z and ends the sequence. If Z has no isolates, the internally legal Z-prefix either already covers Z or can be extended by one more Z move, giving length at most t(Z) in either case. If Z has an isolate, at most one internally illegal initial move and one final external move are possible, and both are realizable by choosing an isolated vertex, then a maximum internal open sequence and finally a vertex from the other side. This proves the formula.

Thus a cotree gives an explicit linear-time equality decision after decomposition, tracking α, t, and isolated-vertex counts. In structural form a union is extremal iff all children are; a join is extremal iff some child Z of maximum α either has no isolates and is extremal, or has exactly one isolate and its nonisolated part is extremal (possibly empty). This follows by the formula and t(Z)≤2(α(Z)−number of isolates). The formula for total sequences under modular decomposition is related to prior work; we do not claim novelty for the basic join recurrence.

## 7. Source comparison, replay and status

Primary source: Brešar–Henning–Rall (2016), arXiv:1601.07525, §7 Theorem 7.1 and §9 Problem 6. Their proof of the factor-two upper bound deletes bad rows. Our refinement shows the bad rows force an independent uniquely restricted matching, giving (1)–(3), an exact marked quotient construction, the sharp twin-free two-unit deficit, and an exact weighted quotient formula.

Related prior work: Bacsó, Brešar, Kuenzel and Rall, *Graphs with equal Grundy domination and independence number*, Discrete Optimization 48 (2023), 100777, DOI [10.1016/j.disopt.2023.100777](https://doi.org/10.1016/j.disopt.2023.100777), [arXiv:2212.01335v2](https://arxiv.org/abs/2212.01335). Their Corollary 7 implies at least two neighbors in each maximum independent set for every outside vertex of a connected true-twin-free F_alpha graph of order at least three. Their Theorem 20 gives a characterization of F_alpha using legal closed sequences and an independent-set inequality. They do not thereby characterize the double-Grundy equality: even C4 has g=α but fails it, while its suitable marked clique blow-up attains equality. We give an independent stopping-set formulation of the base property and the additional exact mark condition. The general F_alpha isomorphism-structure question remains separate. Indeed H[K2] reduction shows why a simple unconditional isomorphism list for all double-Grundy equality graphs would entail the F_alpha structure. The present characterization is a graph-only construction with explicit tests and arbitrary clique sizes, rather than a claim to have resolved that separate structural question.

Brešar, Kos, Nasini and Torres, *Total dominating sequences in trees, split graphs, and under modular decomposition*, Discrete Optimization 28 (2018), [arXiv:1608.06804](https://arxiv.org/abs/1608.06804): related modular-decomposition algorithms, prior tree algorithm (separate source Problem 2). We do not count that problem.

Scoped searches on 1 Dec 2026 for the exact double-Grundy equality and Problem 6 returned the original paper, subsequent F_alpha work and related total-domination papers, without finding this marked quotient classification or two-unit twin-free bound. This is preliminary external priority evidence, not proof of novelty. A formal review should evaluate whether the explicit characterization meets the original request's intended strength, and independently check the normalization argument and the deficit-one case. No independent review is asserted.

Regression: [checker](../sims/marked-twin-quotient-agent26.py) uses independent bitmask coverage DP, independent-set enumeration, deterministic peeling, true-twin quotient and weighted DP. All 1,252 nonempty unlabeled graph-atlas graphs (95 equality graphs, 691 twin-free) and 1,000 seeded random clique blow-ups passed. This is diagnostic only; the proofs above are noncomputational.
