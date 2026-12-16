# Asymmetric thirteen-vertex caps, complete small-cap reduction, and an exact cut formula

**Agent 81, 2026-12-13. Author-level mathematical proof with exact computational census; independent review and scoped priority review pending.** This is a minimum-order companion to the already internally verified negative P5.1/GOVW original. It does not change the original solution count.

## 1. Statements

Let H be a finite simple connected cubic skeleton of even order N>=4. Replace its vertices, with arbitrary port bijections, by ordinary vertices O, deleted-Petersen caps P, the symmetric thirteen-vertex caps D of [A105](thirteen-vertex-exact-family-agent105.md), or asymmetric thirteen-vertex caps E defined below. The expanded cubic graph G has

    n = N + 8|P| + 12(|D|+|E|).

For a spanning tree T of H, let C_T=(V(H), E(H) minus E(T)); its components are paths (singletons included) and cycles. Let S_T consist of the E vertices with exactly one incident tree edge, and that edge at their designated port. Define A_D(T) as the number of cotree path components consisting entirely of D vertices. Define B(T) as the number of cotree path components containing two ordinary vertices joined within that path by a segment avoiding S_T. Then exactly

    ml(G) = N/2 + 1 + min_T (A_D(T) - B(T)).             (1)

The formula extends [the O/P/D cotree theorem](mixed-cap-cotree-agent81.md) without a new expanded-graph search. Cycles have no correction. In particular with at most one ordinary vertex, put d=|D|. For any X subset D write e_H(X) for induced edge count and c(H-X) for component count, taking c(empty graph)=0. There is the following **cut formula**, independent of port permutations and requiring no spanning-tree optimization:

    ml(G) = N/2 + 1 + max_{X subset D}
                       [ e_H(X) + c(H-X) - |X| - 1 ].  (2)

If H is 3-connected and D is proper, the last maximum is at most max(0,floor((d-3)/2)). In particular d<=4 gives ml=N/2+1 exactly. If D=V(H), ml=N. Equations (1) and (2) also give:

* Every such mixture with at most one ordinary vertex, of arbitrary skeleton order and expanded order 10<=n<=102, satisfies the original leaf bound. The order-104 all-D cube attains the first counterexample in this subclass.
* For every simple 3-connected cubic H with N<=14, **every** replacement of vertices by three-port caps of order <=13, of expanded order 10<=n<=102, satisfies the original leaf bound. Here a cap means the graph obtained by deleting a vertex of a simple 3-connected cubic graph; ordinary vertices are allowed. The proof uses a complete six-signature classification and an exact search over a dominating family. It includes all port permutations. Thus the exclusion is not restricted to the initially chosen Petersen/D13 replacements.

The unrestricted global minimum counterexample order remains open.

## 2. Boundary signature and the asymmetric cap

For a three-port cap, a boundary state consists of a nonempty active-stub set A and a partition pi of A into c blocks. A realizing internal spanning forest has exactly c components, each touching precisely the active ports of its corresponding block. Its cost is the number of true degree-one vertices, counting the active stub at a port as one incident edge. Write L(A,pi) for the minimum cost. The ordinary-vertex state is defined only for the one-block partitions and has cost [|A|=1]. In every state the degree identity gives L>=2c-|A|, since the true degrees are 1,2,3.

For P and D the preceding proof gives

    P: max(1,2c-|A|) - [|A|=3 and c=1],
    D: max(1,2c-|A|).

The E cap has the P table plus one in the single-active, designated-port state, and otherwise the identical table.

Construction of E: three-edge-sum a Petersen graph with K_{3,3}, replacing one vertex x of K_{3,3} by P*. Delete a vertex r of the opposite bipartition from x. The port in P* at the deleted edge rx is designated. The four outside vertices form K_{2,2}; its two vertices in the part of r connect to the other two P* ports, and the other two are the remaining external ports. Equivalently the thirteen vertices are 0,...,12, ports (3,4,0) in that order, with designated port 0 and internal edges

    (0,1),(0,2),(1,5),(1,6),(2,7),(2,8),
    (3,9),(3,10),(4,9),(4,10),(5,8),(5,11),
    (6,7),(6,12),(7,11),(8,12),(9,12),(10,11).

The P* vertices are {0,1,2,5,6,7,8,11,12}. Their cap boundary ports are 0,11,12; outside K2,2 has vertices {3,4,9,10} and attachment endpoints 9,10. Capping the external stubs by a new vertex gives the same cubic 3-edge-sum as D but with a different removed root.

No spanning path of E starts at its designated port: starting inside P*, such a path crosses the two connections to the outside once or twice. If once, it spans P* from port to port before exiting, contradicting non-Hamiltonicity of Petersen. If twice, its outside segment spans K2,2 between the two attachment endpoints in the same part, impossible by bipartite parity. Also no spanning path connects two E ports. For a pair containing the designated port this is already proved; for the two outside ports, the path must traverse all P* vertices as a port-to-port segment. Therefore cost one in the designated single-active state and cost zero in any connected two-active state are impossible, by the degree identity. Other lower bounds follow from that identity and nonnegativity.

Explicit realizing forest masks for all fourteen states are in [AsymmetricCap81.lean](../formal/AsymmetricCap81.lean). Edge bit j retains the jth edge in the displayed order, stub bits index (3,4,0). The witness rows give active mask, partition masks, cost, edge mask:

    (1;1;1;94107) (2;2;1;93915) (3;1,2;2;93595)
    (3;3;1;93915) (4;4;2;81653) (5;1,4;2;60254)
    (5;5;1;81845) (6;2,4;2;59870) (6;6;1;81653)
    (7;1,2,4;3;59806) (7;1,6;1;204409)
    (7;2,5;1;204217) (7;3,4;1;212401) (7;7;0;212405).

These are strict kernel checks of actual forest reachability, component boundary, edge counts and leaves. This proves the exact E table.

## 3. Proof of the extended cotree formula

Use the quotient-tree construction in [the earlier proof](mixed-cap-cotree-agent81.md): contract each internal forest component, retain one main component at each cap (the unique one with >=2 active ports if any), and remove its other components, all degree-one singleton-port nodes. This gives a spanning tree T of H. Every removed quotient edge lies in the cotree, and is assigned a direction from its cap's singleton component to the other main component. Conversely any subset of cotree edges oriented with cap tails is realized by the boundary witnesses: a vertex with cotree degree a, incoming i and outgoing o has active d=3-a+i+o and component count c=1+o, with a singleton block for each outgoing edge. The main block contains the nonempty tree-stub set and incoming stubs. The quotient is T with pendant singleton nodes and hence is a tree. Ordinary vertices have no outgoing edge and true degree 3-a+i.

It remains to minimize independently on the paths and cycles of C_T. On a nontrivial path of e edges let m be its number of cap endpoints, r its number of ordinary interior vertices, and k=2-m+r its total ordinary count. The baseline cost is e-1+m, ignoring the exceptional E state. On a cycle the baseline is e and m=0. Use the quantities:

* R = number of ordinary interior vertices with >=1 incoming edge (repaired leaves);
* Z = number of P or E vertices with all incident cotree edges selected incoming, and no outgoing (zero-leaf sinks);
* F = sum over interior caps of max(0,o-i);
* Q = number of vertices of S_T with neither incident cotree edge selected.

The local tables give the exact total cost as baseline - R - Z + F + Q. Indeed an interior cap costs one plus max(0,o-i), minus one at a P/E zero-leaf sink, plus one in the exceptional E state with i=o=0. A cap endpoint costs one except at a P/E sink. Ordinary interior vertices cost one until repaired; ordinary endpoints cost zero. Flow conservation gives

    R + 2Z <= m + F.                                   (3)

The net outflow from caps equals the number of edges directed into ordinary vertices, at least R. Each cap endpoint has net outflow <=1, reduced by two at a sink. Interior caps have net outflow <=max(0,o-i), reduced by two at a sink. This proves (3). In particular gain R+Z-F-Q<=m-Z-Q, and R<=r.

Cycles: (3) bounds the gain by zero. If all vertices are caps, orient the entire cycle cyclically; no sink, excess or exceptional cost results. Otherwise orient each maximal cap run clockwise into its following ordinary vertex, leaving ordinary-ordinary edges unselected. Each run has one interior source of cost one and repairs a distinct ordinary vertex of gain one. Every exceptional E vertex is covered. Thus cycle minimum equals e.

Paths with k=0: all vertices are caps. If all D, (3) with R=Z=0 bounds the gain by zero, attained by no orientation, giving e+1. Otherwise orient every edge toward any chosen P/E vertex. Its gain is one, all others cost one, every exceptional state is covered. The upper bound on gain is one (if Z=0 gain<=0; if Z>=1 use (3) and m=2). Minimum e.

Paths with k=1: if the ordinary vertex is an endpoint, orient all edges from the opposite cap endpoint toward it; cost e, optimal by R=0,m=1 and (3). If the ordinary vertex is interior, orient both end runs into it; cost e, with one repair. Gain cannot exceed one: if Z=0 use R<=1, and if Z>=1 use (3) and m=2. The exceptional state is covered in both constructions.

Paths with k>=2: the old target gain is m, giving cost e-1. Number the ordinary vertices 1,...,k in path order. A gap between successive ordinary vertices is demanding if it contains a vertex of S_T. Suppose some gap j is not demanding. Orient any marked end run from the cap endpoint into ordinary vertex 1 or k, obtaining the m free repairs. Every demanding gap i<j is directed through its cap run toward ordinary vertex i+1, and every demanding gap i>j toward ordinary vertex i. More precisely, start at the cap adjacent to the nonrecipient ordinary vertex and orient along the entire run to the recipient, leaving its first boundary edge unselected. Such a run has one source cost and one repair gain. All these recipients are distinct interior ordinary vertices (indices 2,...,k-1), disjoint from the end-run recipients. All special E vertices are covered, and nondemanding gaps may be left unselected. This attains gain m; (3) proves optimality.

If every gap is demanding, gain m is impossible. By (3), it would require Z=Q=0. In each of the k-1 disjoint gaps some edge then must be oriented, and because its ordinary endpoints cannot be tails, a nonempty directed subgraph of that path has a cap source with o>i. Thus F>=k-1. Since r=k-2+m, gain R+Z-F-Q<=m-1. If Z>0 or Q>0, (3) gives the same upper bound. Attain it by assigning all but one gap j as above, and orienting gap j into either adjacent ordinary vertex. This last run costs one source without an additional repair (all interior ordinary vertices are already repaired); all exceptional states are covered. Hence the minimum is e instead of e-1.

A singleton has tree degree three, so costs one iff D, zero otherwise. The path result in every case is e+[all D]-[has an ordinary pair in a segment avoiding S_T]. Summing over the N/2+1 cotree edges proves (1).

## 4. Cut-deficiency theorem via matroid intersection

With at most one ordinary vertex, B(T)=0 for every T. Put K=N/2+1 and a(T)=A_D(T). For fixed T, injectively assign every cotree edge to one of its endpoints. Each path component permits exactly one unassigned root, which can be any of its vertices (orient edges toward that root and assign tails); cycles can assign every vertex. Conversely an injection leaves exactly one unassigned vertex per path and none in cycles. Thus the maximum number of D vertices assigned is d-a(T).

Let alpha be the maximum size of an edge set F such that H-F is connected and F admits an injective assignment to its D endpoints. Restricting a full cotree assignment to D-assigned edges shows max_T(d-a(T))<=alpha. For the reverse, extend an optimal F to a full cotree by taking a spanning tree of H-F. Let U subset D be its assigned vertices. No path component of the full cotree can consist entirely of U: any such component with q vertices has only q-1 edges, and each U vertex therein must have been assigned a distinct F edge in that component. Choose a root outside U in each path, orient the paths and cycles, and obtain an injection using at least alpha D vertices. Hence min_T a(T)=d-alpha.

Apply the classical Edmonds matroid-intersection rank theorem to the cographic matroid and the transversal matroid on E(H) whose independent sets can be matched injectively to their incident D vertices. For Y subset E(H), the cographic rank is |Y|+1-c(H-Y): keeping a spanning forest inside H-Y, precisely c(H-Y)-1 Y edges suffice to connect its components. By the Hall deficiency formula, the transversal rank on E(H) minus Y is

    min_{X subset D} [d-|X|+|Inc(X) minus Y|],

where Inc(X) is the set of all edges with an endpoint in X. Combining the ranks gives

    alpha = min_{Y subset E(H), X subset D}
       [ d-|X|+|Inc(X)|+|Y minus Inc(X)|+1-c(H-Y) ].

For fixed X, adding any missing edges of Inc(X) to Y never increases the bracket (components can only increase). Removing any edges of Y outside Inc(X) never increases it either: the explicit outside-edge count decreases by one and the component count decreases by at most one. Thus Y=Inc(X) is a minimizer. Since H is cubic, |Inc(X)|=3|X|-e_H(X); deleting Inc(X) leaves |X| isolated vertices plus H-X. Therefore

    alpha = min_{X subset D} [d+|X|-e_H(X)+1-c(H-X)].

Now min_T a(T)=d-alpha proves (2). The proof uses the standard matroid intersection and Hall theorems; no conjectural graph-structural assumptions or enumeration enter this equality. In particular it provides a polynomial-time exact optimization for the all-cap class via matroid intersection.

For H 3-edge-connected and nonempty proper X, each component of H-X has >=3 edges to X. Write x=|X|, c=c(H-X), delta=|delta_H(X)|. Then delta>=3c, 2e_H(X)+delta=3x, and c>=1. Consequently

    e_H(X)+c-x-1 = (x-delta)/2+c-1 <= (x-c)/2-1 <= (x-3)/2.

The empty X gives deficiency zero. This proves the stated bound for proper D. With D=V(H), every cotree path is all-D and their number is N-K=N/2-1. If o<=1 and p counts the non-D cap vertices, n>=13d+9p+o. For even N=d+p+o>=4 and n<=102, the resulting leaf bound (d if p+o=0, otherwise N/2+1+max(0,floor((d-3)/2))) is <=ceil(n/16+1/2). The companion Lean theorem checks this unbounded-in-variables arithmetic implication under the explicit hypotheses, with only standard axioms. The A105 cube supplies equality of minimum counterexample order 104 within this subclass.

## 5. Complete small-cap catalogue and dominance reduction

For each simple 3-connected cubic graph of order 4,6,8,10,12,14, delete each vertex and compute its exact fourteen boundary minima. Canonicalize over all six port permutations. The state order is (active mask: partition)

    1:1, 2:2, 3:3, 3:1|2, 4:4, 5:5, 5:1|4,
    6:6, 6:2|4, 7:7, 7:1|6, 7:2|5, 7:4|3, 7:1|2|4.

The six canonical signatures and their counts (rooted instances in one representative of each unrooted graph, not rooted isomorphism counts) are:

| signature | 4 | 6 | 8 | 10 | 12 | 14 |
|---|---:|---:|---:|---:|---:|---:|
| 11021020201113 (H) |4|12|32|130|652|4598|
| 11021021201113 (one missing pair) |0|0|0|0|20|118|
| 11021121201113 (two missing pairs) |0|0|0|0|0|2|
| 11121121201113 (P) |0|0|0|10|12|51|
| 11121121211113 (D) |0|0|0|0|0|2|
| 11122121201113 (E, port 3 designated) |0|0|0|0|0|3|

There are 5,646 rooted instances. Raw BFS-labelled graph counts by even order are 1,5,50,639,9609,167234; unrooted connected types 1,2,5,19,85,509; three-connected types 1,2,4,14,57,341.

Completeness: [capcatalog81.cpp](../sims/capcatalog81.cpp) reuses the already explained exact BFS relabelling generator in [mixedcaps81.cpp](../sims/mixedcaps81.cpp), and deletes every vertex of every retained representative. For each cap it enumerates all internal edge masks, rejecting cycles by disjoint-set union; a forest on N-1 vertices with k=N-1-|F| components is tested against every partition of k blocks. Agreement within each block and distinctness between the blocks ensures all k components are represented. Augmented degrees give exact leaves. Safe early saturation uses these lower bounds: max(0,2c-d); an additional lower bound one in every state if no matching of size (N-2)/2 has a connected complement in the cap (all-active zero leaves would be exactly such a matching, and joining forest components and activating more stubs cannot increase true leaves); at least two for a one-active state if no spanning path starts at that port; at least one for a two-active connected state if no spanning path joins its ports. The simple-path and matching searches exhaust every extension. It stops early only after all fourteen costs attain the independently established lower bounds; otherwise all masks are considered.

An H cap can be replaced by an ordinary vertex at no greater order and no smaller minimum leaf number: any spanning tree of the contracted graph lifts with identical local leaf contribution, since its one-block states match ordinary costs. (Indeed the converse contraction inequality holds for every cap: take its main component, remove c-1 nonmain quotient leaves, increase outside leaf count by at most c-1; the cap cost is >=c-1+[d=c] by L>=2c-d.) Each of the two missing-pair signatures is pointwise <= the P signature, and first occurs at cap order 11 or 13. Every P signature has order >=9. Consequently replacing any non-H, non-D, non-E cap by P preserves or increases minimum leaf number and does not increase order: lift an arbitrary spanning tree of the replacing graph by realizing its same boundary partition at no greater cost. D and E first occur at order 13, with exactly their tables, and can be replaced by the literal prototypes at the same size, with a port permutation.

These cap definitions also cover either nontrivial side of a 3-edge cut in a simple 3-edge-connected cubic graph. Its three boundary endpoints are distinct (otherwise removing a vertex incident with two cut edges leaves a smaller cut of size <=2), and capping the boundary with a new vertex preserves three-edge connectivity by identifying each closure cut with a cut of the original graph. For simple cubic graphs three-edge connectivity implies three-vertex connectivity: a one-vertex cut would leave a component with <=1 attachment; a two-vertex cut would force two components each with three attachments to the nonadjacent cut vertices. Each component must use both cut vertices, and adding to it its two-attachment cut vertex creates a cut of size two. Thus the catalogue is exhaustive for small nontrivial three-edge fragments.

## 6. Exact expanded-class exclusion through skeleton order fourteen

For every one of the 419 three-connected skeletons, [mixedcapsE81.cpp](../sims/mixedcapsE81.cpp) tests all assignments of O/P/D/E types with expanded order 10..102. For a fixed color assignment and T, pessimistically take every E vertex to be special, regardless of its port orientation. This only removes possible ordinary-pair savings, so a passing pessimistic cost is a valid upper witness for every orientation. Initial deterministic shuffled-Kruskal trees are merely candidate witnesses; any colors not yet certified are tested against the complete cotree edge-mask enumeration. Every remaining pessimistic survivor is then tested with all 3^|E| exact special-port choices. Path deduplication retains ordered path vertex lists; the third neighbor at each interior path vertex determines its sole tree edge, so this retains all relevant special-port information. Cycles need no orientation information.

| Skeleton order | Types | Pessimistic color assignments | Survivors | Exact orientation assignments | Failures |
|---:|---:|---:|---:|---:|---:|
|4|1|255|0|0|0|
|6|2|8,190|0|0|0|
|8|4|261,116|2|162|0|
|10|14|11,916,352|4|972|0|
|12|57|336,266,655|68|20,412|0|
|14|341|10,926,096,258|212|186,624|0|
|Total|419|11,274,548,826|286|208,170|0|

The enumeration is exact; random tree order influences speed only. It never uses sampling to omit an unproved color or orientation. If dominance reduction yields order below 10, the remaining skeleton has order 4,6 or 8 with only ordinary vertices; its Hamilton cycle exists from the H catalogue (a port-pair path closed through the removed vertex), giving ml=2. Hence the same exclusion holds for every cap of order at most 13, not just the four tested types, by the preceding pointwise dominance argument.

Reproduce in the problem directory with C++17 (the old generator is included with its main renamed):

    g++ -std=c++17 -O3 -Wno-return-type sims/capcatalog81.cpp -o /tmp/capcatalog81
    g++ -std=c++17 -O3 -march=native -Wall -Wextra -Werror -pedantic sims/mixedcapsE81.cpp -o /tmp/mixedcapsE81
    /tmp/capcatalog81 generate 14 > /tmp/skels14.txt
    /tmp/capcatalog81 signatures 0 419 < /tmp/skels14.txt
    /tmp/mixedcapsE81 0 419 < /tmp/skels14.txt 102

Both last programs accept half-open skeleton-ID intervals, so they can be sharded. Sum counts per skeleton order and require exactly IDs 0..418, no failure lines. The Lean companion checks the literal E witness masks plus five flow/cut/order arithmetic theorems under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all six reports use only propext and Quot.sound. The graph-theoretic quotient, gap matching, matroid intersection bridge and full catalogue completeness are analytic/computational, not full Lean formalizations.

## 7. Remaining frontier

The small-cap catalogue and extended exact formula give a finite-state route to arbitrary iterated 3-edge decompositions, and the matroid cut theorem solves the low-ordinary regime without enumeration. Larger cap signatures, larger skeletons with many ordinary vertices, and genuinely cyclically four-edge-connected counterexamples remain unexcluded. No unrestricted minimum-order claim or extra original solution is made.
