# Odd port cycles: a candidate solution of the cyclically four-edge-connected question

Agent 17, 4 December 2026. Author candidate, pending independent audit. This note gives a proposed complete construction, not an internally verified status claim.

## 1. Definition of the fragment F_r

Let r>=3. Indices i are taken modulo r. For each i take a subdivided K4 with original vertices a_{i,0},a_{i,1},a_{i,2},a_{i,3} and subdivision vertices b_{i,uv}, 0<=u<v<=3. Each b_{i,uv} is adjacent to a_{i,u} and a_{i,v}.

Add two internal ports q_{i,1},q_{i,2}, with neighborhoods

- N(q_{i,1})={b_{i,02},b_{i,13}};
- N(q_{i,2})={b_{i,03},b_{i,12}}.

Add a cross port p_i with neighborhood

    N(p_i)={b_{i,23},b_{i+1,01}}.

There are 4r original vertices, 6r subdivision vertices, and 3r ports. Every original and subdivision vertex has degree three, and every port has degree two. Thus F_r has 13r vertices and 18r edges. It is bipartite, with the original vertices and ports on one side and all subdivision vertices on the other. Its core is the set of 10r nonports.

F_r is obtained from r copies of the vertex-deleted Heawood fragment T by cyclically switching the edges from the third port to b_{01}. The cases r=1 and r=2 recover the source fragment and one connected two-sheeted cover respectively, but r>=3 is used below.

## 2. Robust local lower bound

The local game allows Dominator to declare any undominated port dominated at zero cost, at arbitrary times. Every ordinary indication is an undominated vertex of F_r; Staller responds at a vertex in its internal closed neighborhood. Each ordinary response costs one. Play stops only once every core vertex is dominated.

**Lemma 1.** Staller can force at least

    6r+ceil(r/2)=ceil(13r/2)

ordinary local responses in this game.

### Strategy

The ith subdivided K4 core is initially inactive. Staller uses the following rules.

1. If Dominator indicates a port, select that port itself.
2. If Dominator first indicates a core vertex in an inactive core i, select an original vertex a_i incident with the indicated subdivision vertex, or select the indicated original vertex itself. Record a_i as the activation vertex of core i, and call that core active.
3. If an original vertex v in an active core i is indicated, select the subdivision vertex on the K4 edge a_i v.
4. If a subdivision vertex in an active core is indicated, select its unique adjacent port.

### Legality and the absence of an activation shortcut

Before activation, the only selected vertices that can dominate vertices of core i are ports: all original/subdivision responses belong to the same core as their indication, and those responses occur only after that core's activation. A port is adjacent only to subdivision vertices. Hence every original vertex of an inactive core is still undominated. Rule 2 always selects a previously unselected original vertex and is legal.

After activation, every subdivision vertex on the three-edge K4 star at a_i is dominated. If an undominated original vertex v is indicated, its star subdivision vertex is adjacent to v and a_i and is itself already dominated. Selecting it dominates exactly one new original vertex, namely v, and no new subdivision vertex. It cannot have been selected earlier, since that would already have dominated v. Rule 3 is therefore legal and has exactly the stated effect.

An indicated subdivision vertex in an active core is outside the star at a_i. Its unique adjacent port is a legal response, even if an external action has already dominated the port. That port cannot have been selected earlier, since earlier selection would have dominated the indicated subdivision vertex. Rule 4 is therefore legal. Free external port domination never changes the core and never invalidates these arguments.

### Counting the forced selections

Every core must be activated, because before its activation all four original vertices are undominated. Exactly r original vertices are selected by rule 2. All other original vertices can be dominated only by rule 3: port selections do not dominate originals, and the sole selected original of a core dominates no other original. Each rule-3 response dominates exactly one previously undominated original. Therefore exactly 3r subdivision vertices are selected under rule 3.

Call a subdivision vertex a triangle vertex if its K4 edge does not contain a_i. There are exactly three triangle vertices in each core. A triangle vertex can become dominated only through selection of its unique adjacent port. The activation response does not reach it. Rule 3 selects already dominated star subdivision vertices; such a selection is adjacent to original vertices and its port, not to another subdivision vertex. There are no other selections of original or subdivision vertices in the strategy.

Each q_{i,j} joins opposite K4 edges. Exactly one of these two edges contains a_i, so exactly one of its subdivision neighbors is a triangle vertex. Consequently all 2r ports q_{i,j} must be selected by the end of the local game.

For the remaining r cross ports, set t_i=0 if a_i is a_{i,0} or a_{i,1}, and t_i=1 if it is a_{i,2} or a_{i,3}. The port p_i has no triangle neighbor exactly when t_i=1 and t_{i+1}=0. The number of 1-to-0 transitions in a cyclic binary word of length r equals the number of 0-to-1 transitions and is at most floor(r/2). Thus at least ceil(r/2) cross ports have a triangle neighbor and must be selected.

These are disjoint categories of selected vertices. The total is at least

    r + 3r + 2r + ceil(r/2).

Selections of a cross port with no triangle neighbor, if forced by an earlier port indication, only increase the count. The argument does not assume any order of activation, any order of indications across cores, or any particular history of free external port domination. This proves Lemma 1.

For r=3, F_3 has 39 vertices and nine ports, and the robust lower bound is 20. The preliminary exact computation with all ports pre-dominated and first indication a_{0,0} gives an upper bound of 20 for that restricted initialization: responses at the original vertex have residual value19, and responses at its three subdivision neighbors have residual value18. This computation is not used in Lemma 1 or in the global lower bound.

## 3. Global strategy on assemblies

Take any collection of F_3 copies and pair all their ports by edges between distinct copies. The resulting graph is cubic. If the graph on copies is bipartite and each paired edge joins opposite classes of copies, reverse the local bipartition in one class; the assembled graph is bipartite.

Staller applies the strategy of Lemma 1 independently in the copy containing each indicated vertex. In particular, if a port is indicated she selects that same port, so every response belongs to the copy containing the indication. The only effect of a move on another copy is to dominate its endpoint port along the unique external matching edge. This is precisely an allowed free external port domination in the local lemma. Every copy must have its whole core dominated when the global game ends. Therefore an assembly of k copies requires at least20k selections, compared with half its order 39k/2.

The remaining obligation is to exhibit arbitrarily large simple bipartite assemblies with no cyclic edge cut of size at most three. A proposed analytic verification follows in the next section.

## 4. A rooted connectivity lemma for F_r

For a fragment F whose ports all have degree two, write p_F(X) for the number of its ports belonging to X. The strong rooted four-cut property is

    |delta_F(X)|+p_F(X)>=4 whenever X is a subset of V(F) with |X|>=2.

The set X may be all of V(F). Equivalently, after adjoining a new ghost vertex z adjacent to every port, every edge cut of size at most three whose side avoids z has at most one vertex on that side.

**Lemma 2.** F_r is connected and bridgeless, and has the strong rooted four-cut property, for every r>=2.

### The twelve-vertex four-pole K

Let K consist of one subdivided K4 core and the two ports q_1,q_2 joining the opposite-edge pairs 02/13 and03/12. Its four degree-two vertices are q_1,q_2,b_01,b_23. Completing K by adding two adjacent vertices x,y, with x adjacent to q_1,q_2 and y adjacent to b_01,b_23, gives the Heawood graph H. This description also directly identifies the usual bipartite incidence graph of the Fano plane.

We use the elementary property

    |delta_H(X)|>=4 whenever 2<=|X|<=12.                         (1)

Here is a short verification independent of a connectivity table. The Heawood graph is cubic and bipartite and has girth six. If a counterexample to (1) existed, choose its smaller side, of size s between2 and7. If that side induces a forest, it has at most s-1 internal edges, giving boundary at least s+2>=4. Otherwise it contains a cycle. Bipartiteness and girth six imply s is6 or7 and there is a six-cycle. On six vertices that cycle has no chord. On seven vertices the one remaining vertex has at most one neighbor on the six-cycle: any two vertices in its opposite bipartition class on the six-cycle are distance two apart, and two such neighbors would create a four-cycle. Hence the side has at most s internal edges. Its boundary is at least s>=6. This proves (1).

For X contained in K, the boundary in the completion H is exactly

    |delta_K(X)|+p_K(X).

The complement in H includes x and y. Thus (1) proves the strong rooted four-cut property for K. K is connected and bridgeless: the subdivided K4 has both properties, and each added q has two neighbors in that connected core and lies on a cycle.

### The capped F_r and its quotient

The fragment F_r consists of r copies K_i, connected in a ring through the degree-two vertices p_i. Cap every port of F_r by an edge to a single ghost z. Contract each K_i to a vertex k_i. The resulting multigraph Q_r has:

- the rim cycle k_0,p_0,k_1,p_1,...,k_{r-1},p_{r-1},k_0, with indexing adjusted to the definition of p_i;
- two edges from z to each k_i, corresponding to q_{i,1},q_{i,2};
- one edge from z to each p_i.

The exact cyclic orientation of the rim is immaterial. For r>=2 this is a cycle of length2r; in particular each p_i has neighbors in two distinct K blocks.

Let X avoid z and suppose its boundary in the capped F_r has size at most three. A partially intersected K_i contributes at least two internal crossing edges, since K_i is connected and bridgeless. Hence at most one K_i is partially intersected.

If no K_i is partially intersected, X corresponds to a subset of rim vertices in Q_r. Suppose it contains a whole K_i. If this rim subset is proper, at least two rim edges cross its boundary and the two spokes at k_i also cross, giving at least four edges. If it is the entire rim, all3r spokes cross, again at least four. Thus no whole K_i belongs to X. It then consists only of p vertices, which are pairwise nonadjacent and each have three boundary edges. A cut of size at most three permits at most one such vertex.

If exactly one K_i is partially intersected, at least two cut edges lie inside K_i, leaving at most one other boundary edge. No other whole K block can belong to X, since its two q ports supply two edges to z. No p hub can belong to X either: it has one edge to z and at least one edge to a K block other than the partially intersected K_i, hence two boundary edges. Thus X is contained in K_i. The strong rooted four-cut property of K_i gives |X|<=1.

This proves the strong rooted four-cut property of F_r. Finally, F_r itself is connected and bridgeless: every edge internal to some K_i lies on an internal cycle; every edge incident to a p_i lies on a cycle that goes once around the ring of K blocks, using an internal path between b_01 and b_23 in each intervening K block. This proves Lemma 2.

## 5. An explicit infinite family

Fix r=3. Enumerate the nine ports of F_3 in any fixed order as c_0,...,c_8. For each integer m>=2 take2m disjoint copies F^{(0)},...,F^{(2m-1)}, with the superscript read modulo2m.

For each even j add the five edges

    c_t^{(j)} c_t^{(j+1)} for t=0,...,4.

For each odd j add the four edges

    c_t^{(j)} c_t^{(j+1)} for t=5,...,8.

Call the resulting graph G_m. Every port gains exactly one external edge; all other vertices were already cubic. No added edge is a loop or duplicates an edge, because it joins vertices in distinct copies, each port appears once, and the cycle on copies has length at least four. Thus G_m is a simple cubic graph.

Reverse the bipartition of each odd-indexed copy. Every internal edge and every added edge then crosses the bipartition, so G_m is bipartite. It has

    |V(G_m)|=78m.

Its graph on fragments is the even cycle with consecutive edge multiplicities5,4,5,4,... . Every nontrivial cut of this base has at least eight edges: a proper nonempty subset of an ordinary cycle has at least two boundary edges, each of multiplicity at least four. Removing any one base vertex leaves a path, and every nontrivial cut of that path has at least four edges.

## 6. Cyclic connectivity of G_m

**Lemma 3.** Every edge cut of G_m of size at most three isolates a single vertex. In particular, G_m is cyclically four-edge-connected.

Suppose delta_{G_m}(S) has size at most three. A fragment that meets both S and its complement contributes at least two internal crossing edges, by the connected and bridgeless property in Lemma 2. At most one fragment is therefore split.

If none is split, the cut is a cut in the graph on fragments. Unless S is empty or all vertices, it has at least eight edges, a contradiction.

If one fragment F^{(j)} is split, at most one cut edge lies outside that fragment. All other fragments are unsplit. If any two of those whole fragments lay on opposite sides, the path obtained by removing j from the base cycle would have at least four crossing edges. Thus every other fragment lies on the same side of the cut. Let X be the opposite side; it is contained in F^{(j)}. Each port in X has its external neighbor outside X, and no nonport has an external neighbor. Hence

    |delta_{G_m}(X)|=|delta_{F^{(j)}}(X)|+p_{F^{(j)}}(X).

Lemma 2 shows that |X|<=1. Since G_m is cubic, a nonempty such side has exactly one vertex and a boundary of size three. This proves Lemma 3.

## 7. Consequence for Question 5.2

Apply the global Staller strategy of Section3 to all2m copies of F_3. It yields

    gamma_i(G_m)>=40m,
    gamma_i(G_m)-|V(G_m)|/2>=m.

The graphs are simple, connected, cubic, bipartite, and cyclically four-edge-connected. The difference is therefore unbounded as m tends to infinity. This is the affirmative answer claimed for Question5.2 of Yu–Romaniello–Liu–Hao, arXiv:2611.38026, subject to independent review of the construction and proofs above.

No computational value or completeness assertion about a finite census is required for this argument. The separate capped-cut enumeration on F_3 is a cross-check of Lemma2, not a substitute for its proof. The construction uses the source's vertex-deleted Heawood fragment but replaces its cyclic three-cut by a ring of three cores whose activation pattern loses at most one of three mandatory cross-port selections.

## 8. Reproducible finite cross-checks

Run `python odd_port_cycle_certificate.py` with Python3 and no third-party packages. Its JSON output is preserved as `odd_port_cycle_certificate.json`. The checker reconstructs all graphs directly from the definitions above and verifies:

- all4,096 subsets of the twelve-vertex four-pole K, including the rooted boundary inequality for all4,083 subsets of size at least two;
- connectedness and absence of bridges in K and F_3;
- all63 one-edge,1,953 two-edge, and39,711 three-edge deletions of the capped F_3, verifying that every component not containing the ghost is a singleton;
- all eight cyclic activation words of length three and their mandatory cross-port counts;
- simplicity, connectedness, degree three, and bipartition sizes78/78 of the first graph G_2, of order156.

The capped test finds no singleton component after deleting fewer than three edges and exactly39 singleton isolations among the three-edge deletions. The activation words000 and111 force21 local selections by this count; each of the other six words forces20. These finite checks support the proof but are not used in place of its all-r and all-m arguments.

## Source and scope

X. Yu, F. Romaniello, J. Liu, and R.-X. Hao, *The Heawood graph and the indicated domination game*, arXiv:2611.38026, dated24 November2026. Question5.2 is the stated source problem; the source's Heawood fragment is credited in Section1. Primary indexed question: <https://borowiecki.dev/pdf/2611.38026#page=11>.

This manuscript asserts an affirmative answer to that single original question. It does not assert an exact value for gamma_i(G_m), optimality of the ratio20/39 within the cyclically four-edge-connected class, or a new answer to Question5.1. Independent review and the project's required promotion process remain pending as of author freeze.
