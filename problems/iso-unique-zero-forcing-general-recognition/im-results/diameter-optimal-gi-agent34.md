# Diameter-optimal, highly connected Graph Isomorphism hardness for iso-unique zero forcing

Agent 34, 2026-12-02. Companion to Brešar–Dravec (2026), Section 6 Problem 27 (zero-forcing clause). Independent review and scoped priority pending. No new verified-original count.

## Theorem

For every integer t>=1 there are polynomial many-one reductions from Graph Isomorphism to recognition of iso-unique zero-forcing graphs on each of the following classes:

1. split graphs of diameter exactly two, minimum degree and vertex connectivity exactly t, with t universal vertices;
2. bipartite graphs of diameter exactly three, minimum degree and vertex connectivity exactly t, with t vertices on each side adjacent to the entire opposite side.

In both reductions the exact zero-forcing number and exact number of minimum zero-forcing sets are given by elementary formulas. There are exactly one or two orbits of minimum sets, according as the input graphs are or are not isomorphic. All minimum sets induce mutually isomorphic graphs, and for t=1 in both constructions they are independent. This strengthens Agent12's chordal diameter-four theorem (see [earlier reduction](gi-hardness-agent12.md)), without changing the open status of general recognition: the result implies GI in P if either class has polynomial recognition, not NP-hardness or an unconditional negative solution.

A fort is a nonempty vertex set F such that no vertex outside F has exactly one neighbor in F. A zero-forcing set must meet every fort: otherwise no first force into F is possible. Any pair of true or false twins is a fort. In a class of t mutually interchangeable twins this requires at least t-1 initial seeds. We will give disjoint fort constraints that exactly attain the seed lower bound, then classify every equality case.

Take arbitrary simple input graphs A,B, each with at least two vertices (pad both by two isolated vertices if necessary, preserving and reflecting isomorphism). Set
m = |V(A)|+|E(A)|+|V(B)|+|E(B)|.
The constructions are uniform in t and polynomial in input size plus t.

## I. Split graphs

Build a clique comprising a universal block U of t vertices, a selector center y, a core vertex c_v for every original vertex v of A or B, and an auxiliary vertex p_e for every original edge e. All other vertices are independent. Introduce selector endpoints x,z, each adjacent to all U, to y, and to exactly the ordinary clique vertices (c_v,p_e) belonging to A or B, respectively. Introduce the following independent false-twin pairs (all pairs and all previous vertices are disjoint):

* L_v: each member adjacent to U and c_v only;
* I_e for e={v,w}: each member adjacent to U, p_e, c_v, c_w only;
* L_0: each member adjacent precisely to U.

There are m+1 such pairs and the graph has n=3m+t+5 vertices. By construction every vertex of U is universal. The set F={x,y,z} is a fort: ordinary clique vertices see y and exactly one endpoint, U sees all three, and other independent vertices see none. The twin-pair forts and U constraints give Z>= (t-1)+(m+1)+1 = m+t+1.

At equality the initial set contains exactly t-1 U vertices, one member of each independent pair, and one member of F, with no ordinary clique vertex seeded. If the F seed is x, the following valid chronology forces every vertex:

1. the chosen L_0 member forces the sole missing U vertex;
2. each chosen L_v member forces c_v;
3. each chosen I_e member forces p_e, since its original endpoint neighbors and U are now blue;
4. x forces y, and y forces z;
5. p_e forces the other I_e member, for each e;
6. c_v forces the other L_v member, for each v;
7. a universal vertex forces the other L_0 member.

The same applies with x,z exchanged. If the F seed is y, carry out the first three stages. At this point the white vertices are x,z and the unchosen pair members. The blue universal vertices see both endpoints; y sees both endpoints; every ordinary clique vertex sees its own unchosen private pair member and its endpoint; and every blue independent vertex has only blue neighbors. No force exists. This proves failure for every chronology: the blue set just obtained is closed under the forcing rule, and the closure from any subset of a closed set stays inside it. Consequently Z=m+t+1 and the full minimum family is exactly the endpoint-choice family. It has t*2^(m+2) members.

For the automorphism argument, let K=m+t+1 be the clique size. All independent degrees are strictly below K-1: the degrees are t, t+1, t+3, or t+1+a and t+1+b, where a,b>=2 and a+b=m count the ordinary vertices of each side. All clique degrees are >=K-1. Thus the split partition is invariant. The unique minimum-degree clique vertex is y, of degree K+1; ordinary clique vertices have degree at least K+2, and U is universal. The independent neighbors of y are exactly x,z. Apart from U,y,x,z, the original core vertices are identified by having a degree-(t+1) private pair of neighbors, and the p_e vertices are the other ordinary clique vertices. Each edge pair I_e of degree t+3 then recovers its two original endpoints and its auxiliary p_e; selector endpoints distinguish the two sides. Hence any automorphism exchanging x,z restricts to an isomorphism A->B. Conversely an isomorphism A->B and its inverse extend to an automorphism exchanging the sides and x,z, fixing y and U, and matching corresponding pairs.

Independent twin transpositions and arbitrary U permutations act transitively on the minimum sets for each fixed selector endpoint. Therefore the minimum-set orbit count is one iff A is isomorphic to B, and two otherwise. All minimum sets induce the join of K_(t-1) and an independent set of m+2 vertices (for t=1 this is independent).

The graph has diameter two since U is universal and two L_0 vertices are nonadjacent. Deleting fewer than t vertices leaves a universal vertex; deleting U isolates both L_0 vertices. Thus connectivity is exactly t, as is minimum degree (attained by L_0).

## II. Bipartite graphs

Use a selector path f_0 f_1 f_2 f_3 f_4, with even positions in part 0, odd in part 1. Introduce the incidence representations of A and B on ordinary support vertices: c_v in part 1 for each original vertex, p_e in part 0 for each original edge, with the two usual incidence edges p_e c_v,p_e c_w. Connect each c_v from A to f_0,f_2 and each c_v from B to f_2,f_4. Connect every p_e to f_1,f_3.

Give each ordinary support two private leaf-type twins in the opposite part (initially adjacent just to the support). In each part s introduce U_s of t vertices, each adjacent to every vertex in the opposite part, including U_(1-s). Also put two special twin vertices in each part s, adjacent precisely to U_(1-s). Thus the leaf-type twins now have degree t+1; all edges described are bipartite. There are n=3m+2t+9 vertices.

The selector path vertex set is a fort: every support has exactly two selector neighbors, every U vertex sees either two or three selector vertices, and all leaf-type and special twins see none. The two U classes each require t-1 seeds, the m private pairs and two special pairs require one each, and the selector requires one. Hence Z>=m+2t+1.

At equality seed exactly t-1 in each U class, one member per pair, one selector, and no support. Each chosen special twin forces the sole missing opposite-side U vertex. Once both U classes are blue, each chosen private twin forces its support. All vertices outside the selector except unchosen pair members are now blue. From either endpoint the selector path can be forced in order, since none of its vertices has any unchosen pair member as a neighbor. Then each support forces its other private twin, and a universal vertex of each part forces the remaining opposite special twin. If the selector seed is interior, it sees both path neighbors white. Each support sees at least one selector white and its unchosen private twin; each U sees at least one selector white in the opposite part and its unchosen opposite special twin. The chosen pairs have only blue neighbors. This is again a closed nonfull blue set, so no interior seed works. Thus Z=m+2t+1 and all minimum sets have exactly the stated form. Their number is t^2*2^(m+3).

The connected bipartition is invariant up to exchange. Within each part exactly U_s has all opposite-part vertices as neighbors: every other vertex misses the opposite special twins. After removing the U classes, special twins have original degree t and private twins degree t+1. The latter are precisely the degree-(t+1) vertices: selector endpoints have degree at least t+3 since A,B have >=2 original vertices, interior vertices have degree >=t+2, and supports have degree >=t+4. Ordinary supports are the non-U neighbors of private twins. After identifying and removing all these types, exactly the selector P5 remains. A selector-endpoint-exchanging automorphism acts by reflection of this path and preserves its parity, hence the bipartition. It carries the A original support vertices (recognized by f_0 adjacency) to B originals (f_4 adjacency), and carries incidence edge supports to incidence edge supports. It induces A->B. Conversely an input isomorphism and its inverse extend across incidence supports and twins, reflecting the selector and fixing the U classes. As before the independent pair transpositions and the two U permutation groups are transitive within each endpoint choice, proving exactly one or two minimum-set orbits.

All minimum sets induce the same bipartite graph: the chosen universal groups of size t-1 on each side are adjacent to the entire opposite seed side; all other chosen vertices have no mutual edges, and their side counts are unchanged by selector reflection. At t=1 every minimum set is independent.

Deleting fewer than t vertices leaves at least one universal vertex on each part, which are adjacent and jointly connect every surviving vertex. Deleting one entire U class isolates the opposite special twins. Minimum degree and connectivity are exactly t. Same-part vertices have distance at most two via an opposite universal vertex; opposite-part nonneighbors have distance three via the two universal classes. The opposite special twins are nonadjacent, so diameter exactly three.

## Consequences and limits

These are diameter-optimal nontrivial restrictions: bipartite diameter at most two implies a complete bipartite graph; diameter one means a complete graph. For every fixed epsilon>0 the split reduction can enforce connectivity >=(1-epsilon)n by choosing t sufficiently large linearly in m; the bipartite reduction can enforce connectivity >=(1/2-epsilon)n in the same way. These density claims use only the displayed order and connectivity formulas. The construction also gives GI-hardness with both Z and the number of minimum sets supplied as certificates of the promised class. At t=1 the minimum sets are independent and every seed-induced graph is identical, so comparing only the induced graph on a minimum set cannot decide iso-uniqueness.

Independent regression (Python, NetworkX) [replay](../sims/split-bipartite-gi-agent34.py) enumerates all unordered pairs of unlabeled graphs of orders 2 through 4 at t=1,2. It builds both graphs independently, directly computes literal zero-forcing closure, checks all named forts and the structural parameters, and compares endpoint seed-colored graph isomorphism using general graph isomorphism, not the proof's decoding. PASS 612 instances; literal exhaustive equality-budget censuses on the two smallest graphs give (n,Z,#minimum)=(18,6,64),(23,7,128), including candidates not satisfying the fort constraints. The theorem is analytic and does not rely on these finite tests.

Source and scope: Brešar–Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), article 444, https://doi.org/10.1007/s40314-026-03835-w, Section 6 P27. Agent12 established the earlier chordal reduction and the source scope. This is a new restriction/robustness companion within the repository, not a claim of a complete original solution. External novelty and independent review remain pending. A next target is NP/coNP hardness beyond GI or a matching upper complexity classification.
