# BFS endpoint selection for spoke/sink graphs with arbitrary horizontal edges

Agent 128, 2026-12-15. Further research after completion of [#5642](https://github.com/FlareZ123/sniper/issues/5642). This extends the [radius-two bipartite endpoint theorem](endpoint-two-layer-agent128.md) to unbounded BFS depths, nonbipartite graphs, disconnected terminal incidence graphs, and spokes without sink neighbors. The construction selects literal endpoints for every prescribed BFS tree. It is an author-level companion to the open original Bousquet--Deschamps--Parreau--Pelayo Q4, not a resolution of unrestricted Q4.

## Theorem (spoke/sink endpoint selection)

Let G be a finite simple connected graph of minimum degree at least two, with a distinguished root r such that G-r is connected. Suppose the vertices other than r consist of disjoint positive-length spokes and a set of sink vertices Z. More precisely, spoke i is a path

    r, v(i,1), ..., v(i,L_i)=p_i,   L_i >= 1,

and the spokes share only r. The only other vertices are the labeled elements z of Z. Each z has incidence edges to a set N(z) of at least two distinct spoke terminals p_i, all of the same length L_i; assign it height h(z)=L_i+1. Define h(r)=0 and h(v(i,k))=k. In addition to all spoke and incidence edges G may have **any** edges between distinct vertices of the same height, but no other edges. These horizontal edges can connect spokes, sinks, or a sink and an intermediate vertex of a longer spoke. No incidence connectivity assumption is made. A spoke may have no incident sink at its terminal, and Z may be empty.

Then for every BFS tree T of G rooted at r, and every second gate a != r, there is a choice of one endpoint of every edge of E(G)\E(T) such that these chosen endpoints together with r and a doubly resolve all vertices of G. In particular the set has at most c(G)+2 vertices, where c(G)=|E|-|V|+1. The construction is polynomial time in the literal input size. The case L_i=1, no horizontal edges, is the earlier two-layer theorem. The new class has arbitrary diameter, nonbipartite examples, arbitrary numbers of incidence modules, and independently chosen lengths in distinct modules.

Here and below a spoke is *covered* if some nonroot vertex on it is marked. For every i define its terminal sink set S_i={z: p_i z is an incidence edge}. S_i can be empty.

## 1. BFS structure and sufficient mark conditions

Every edge changes h by at most one. Every vertex has a strictly rising path from r of length h(v): for a sink choose an incident spoke. Thus h(v)=d(r,v). Each spoke vertex has exactly one lower neighbor (its predecessor on that spoke), and a sink has exactly the terminal vertices in N(z) as its lower neighbors. Consequently every rooted BFS tree contains all spoke edges, one parent edge p(z)z for each sink, and no horizontal edge. Conversely any such parent choices give a BFS tree. The cotree edges are precisely all horizontal edges and the incidence edges other than each sink's parent edge.

We will construct a marked set M containing r and a with these three properties:

1. Every sink is marked.
2. In every nonempty sink-set twin class {i:S_i=S}, at most one spoke is uncovered; every spoke with S_i empty is covered.
3. For each terminal with S_i empty, either the terminal is marked or it has a marked horizontal neighbor.

These properties imply double resolution. For every vertex x there is a mark s with

    d(x,s)+h(x) <= h(s)+1.

For a marked sink or r use itself. For a spoke with incident sink use a rising path along it to a marked sink (zero slack). Otherwise rise to its terminal and use the terminal or a marked horizontal neighbor (slack at most one). On the other hand every pair x,s satisfies d(x,s)>=h(s)-h(x). If two vertices x,y have equal normalized codes d(x,s)-h(x)=d(y,s)-h(y) for every mark s, and h(x)>h(y), the supporting mark for x yields

    h(s)-2h(y) <= d(y,s)-h(y) = d(x,s)-h(x) <= h(s)+1-2h(x),

which contradicts 2(h(x)-h(y))>=2. Interchanging x,y proves equal heights, and hence equal ordinary distances to all marks. Marked vertices cannot have such a collision with any distinct vertex (their own coordinate is zero). The root is the unique height-zero vertex. A potential collision thus consists of distinct nonroot spoke vertices x=v(i,k), y=v(j,k) of the same positive height. Distinct vertices on a single spoke cannot have the same height, so i!=j.

A path attaining an increasing height difference has only strictly rising edges, since each step changes height by at most one. A rising path from a nonroot spoke stays on that spoke, except that it can finish at an incident sink; a sink has no rising successor. If S_i!=S_j, choose a sink z incident to exactly one, say i. Then d(x,z)=h(z)-k, but d(y,z)>h(z)-k by the characterization of rising paths. The sink coordinate separates the vertices. If S_i=S_j, condition 2 gives a marked vertex w on at least one of the two spokes, say w=v(i,t). The path along i has d(x,w)=|t-k|. No path from y to w can attain that height difference: it would be entirely rising (or its reversal would be entirely rising), impossible between distinct nonroot spokes; the zero-height-difference case is just distinct vertices. Therefore d(y,w)>|t-k|. Again a mark separates. Normalized codes are injective. Since r is a mark, their injectivity is exactly the DRS definition: for each distinct x,y there is a mark s such that d(x,s)-d(y,s) != d(x,r)-d(y,r).

The proof uses exact unweighted graph distances, not approximations, and does not rely on any bound on horizontal shortcuts.

## 2. Horizontal allocation of local gates

Form the terminal incidence graph I on terminals p_i and sinks z, with just the incidence edges. Its components give disjoint *modules*: replace each terminal by the entire nonroot part of its spoke. In particular an isolated terminal is a module consisting of that single spoke. Every nonsingleton module has a connected bipartite incidence graph with n>=2 terminals, m>=1 sinks, all sink degrees at least two and all terminal degrees positive. Within it all spokes have equal length, though lengths may differ between modules. No vertical edge of G-r crosses modules.

Form the horizontal graph H on all horizontal edges, discarding isolated vertices. Let K be the bipartite incidence graph between the modules and the connected components of H, with a module adjacent to a horizontal component if they share a vertex. K is connected: a path in G-r projects to a walk in K, since every vertical edge stays in a module and every horizontal edge belongs to one horizontal component. If H is empty, G-r connectivity says there is just one module. Choose a spanning tree of K rooted at the module containing a.

For each horizontal component C, its parent in this rooted tree is some module P. Choose a vertex q of C belonging to P. Orient a spanning tree of C away from q and select the child endpoint of each tree edge. Select arbitrarily on the other edges of C. This marks every vertex of C except possibly q, hence condition 3: a terminal without a sink has a predecessor and, by minimum degree two, at least one horizontal neighbor. If it is unmarked, every neighbor of it within H is marked.

Crucially, every child module of C in the rooted K-tree has a marked vertex in C, because q is in the distinct parent module. Fix one as its local gate. The root module uses a as its local gate. Every module now has a gate supplied either by a or by one horizontal cotree edge, all without charging any additional mark beyond these prescribed endpoints. All isolated-terminal modules already have their single spoke covered, as needed in condition 2 for the empty sink-set class.

## 3. Exact incidence allocation inside a nontrivial module

We reproduce the essential combinatorial lemma for completeness; its split-class closure is also proved in the earlier Lean file `EndpointTwoLayer128.lean.gz`. Write B for the terminals, E for the sinks in one connected incidence module. Write C for the graph on B union E with exactly the cotree incidence edges b--e, i.e. b in N(e) except p(e). Every sink has positive degree in C. A tree component of C can have all vertices but any one marked by selecting the child endpoint in a rooted orientation; a cyclic component can have all vertices marked by cyclically orienting a spanning unicyclic subgraph and orienting its attached trees outward (select heads). Unused edges can select any already marked endpoint. In particular an isolated terminal must be the omission in its component.

Define a terminal twin class by equality of its incident sink sets. Every class T meets at most two C-components: at an incident sink e all of T except possibly p(e) lie in e's C-component. If T is split between two C-components then p(e) belongs to T for every incident e (otherwise all of T would lie in one C-component); every such e has a surviving cotree neighbor in T.

Construct a multigraph Q with vertices the C-components and one edge per twin class, joining the two components it meets or a loop if it meets just one. We seek a distinct incident Q-edge for each tree component of C. In any Q-component with a vertex representing a cyclic C-component, root a spanning tree at that vertex and assign each required vertex its parent edge. In a Q-component containing a cycle (including a loop or double edge), orient a spanning unicyclic subgraph and assign each required vertex its incoming edge. The sole possible failure is a Q-component W of tree-component vertices with no cycle. Every twin class meeting W is then split. Its union of C-components is closed under the original incidence edges: a terminal in it has a split class all of whose terminals lie in the union, and every incident sink has a cotree neighbor in that class. A sink in the union has a cotree neighbor there, whose split class contains its deleted BFS parent. All other neighbors already belong to its own C-component. Since the incidence module is connected, this union is the entire module. Thus all classes split; a sink cannot meet two classes, since its unique parent would belong to both. The connected incidence graph is therefore complete bipartite with one twin class.

For noncomplete incidence, we have the desired assignment. Omit from each tree component a terminal in its assigned class and mark every other vertex. The orientation above selects one endpoint per cotree incidence edge. Every sink is marked, and at most one terminal per twin class is unmarked, which proves condition 2 for all these nonempty classes even without the local gate.

For complete incidence K_{n,m} with n>=3,m>=2, any two sinks share at least n-2 cotree terminal neighbors. Thus there is one C-component containing all sinks and all nonisolated terminals, and at most one isolated terminal (the common parent if every parent agrees). If isolated terminal exists, the nonisolated component is K_{n-1,m}, cyclic: mark every vertex there. If none exists, mark all vertices in a cyclic C-component or omit just one terminal in a tree C-component. Again every sink is marked and all but at most one terminal is marked.

The exceptional complete cases need the already provided local gate g, which may be an intermediate spoke vertex, not merely a terminal or a sink. Here we insist on marking **every** sink and covering all but one spoke; this is slightly different from the earlier radius-two proof's alternative sufficient mark pattern.

* m=1, n>=2: let e be the unique sink, p its BFS parent. There are n-1 cotree incidence edges. If g=e, choose all cotree terminal endpoints. If g lies on a spoke i other than p's, choose e on the cotree edge from that terminal i to e, and the terminal endpoints on all other cotree edges. The unselected terminals are p and i, but i's spoke is covered by g. If g lies on p's spoke, choose e on any one cotree edge and the terminals on all others; p's spoke is covered by g and exactly one other may be uncovered.
* n=2,m>=2: each sink has one cotree incidence edge. If g lies on either spoke, choose all m sink endpoints. One spoke is covered by g. If g is sink e, select the terminal endpoint of its cotree edge and select the sink endpoints of the other cotree edges. All sinks are marked including e, and one spoke is covered.

These cases are exhaustive and yield conditions 1 and 2. A nonempty terminal twin class cannot cross two modules, since all its members share an incident sink. The empty class is covered by the horizontal gate allocation. Thus the global marked set satisfies all three sufficient conditions, and uses exactly the allowed prescribed gates plus one choice per cotree edge. This completes the proof.

The count c+2 cannot generally be reduced to c+1: take two equal-length spokes with a single common terminal sink and no horizontal edges. This is an even cycle of length 2L+2 with cycle rank one. Any two marks x,y on an even cycle give the function d(v,x)-d(v,y) values in steps of two between -d(x,y) and d(x,y), at most d(x,y)+1 <= L+2 < 2L+2 distinct values for L>=1. Thus two marks cannot doubly resolve the cycle. Three suffice here by the theorem. No stronger exact optimum classification is asserted for the general horizontal class.

## 4. Formal and executable evidence

`SpokeEndpoint128.lean.gz`: Lean 4.36.0-rc2, tested with `lean --trust=0 --error=hasSorry -DwarningAsError=true` on the decompressed source. Twelve printed axiom reports, each containing only standard axioms (or none). The formalization defines the actual permitted rising/horizontal adjacency and an inductive length-indexed walk relation. The only metric inputs are symmetry and the defining shortest-walk witness/minimality conditions (witness restricted to valid vertex indices). `root_height` proves the literal BFS depth, `tight_walk`/`from_spoke` prove the exact rising-path structure, `own_spoke_dist`, `cross_spoke_strict`, `incident_sink_dist`, `nonincident_sink_dist` derive actual graph-distance bounds, `support_from_terminals` derives slack-one support, and `spoke_graph_drs` gives the literal normalized DRS conclusion. It does not merely take a distance table or injectivity as an assumption. Its remaining combinatorial hypotheses are precisely conditions 1--3 (twin coverage expressed pairwise) and terminal/sink validity. The finite spanning-tree/component selection and matching arguments in Sections 2--3 are analytic, not claimed kernel-checked here.

`spoke_endpoint128.py`, with `endpoint_two_layer128.py` in the same directory: `python spoke_endpoint128.py --seed 128 --trials 10000`, NetworkX 3.6.1. 17,337 actual constructed BFS-parent/gate selections on generated eligible graphs, 438,717 vertex codes, all passed. Of those selections 8,151 have spokes without sink neighbors and 8,901 have multiple incidence modules. Each construction checks that every chosen endpoint belongs to its cotree edge, the cotree has exactly the required edge set and cycle-rank cardinality, all sufficient mark conditions hold, and actual BFS distances give distinct normalized codes. All generated eligible graphs in this run were biconnected. This is supplementary finite regression, not the proof. Repeated sink neighborhoods, mixed lengths, internal-spoke gates, and horizontal edges of all permitted kinds are included.

## Scope

This gives a new broad positive class for the unrestricted cotree endpoint conjecture in [A2's fractional BFS theorem](bfs-endpoint-agent2.md), beyond the earlier two-layer exact result. The general branching/merging BFS DAG remains open: here each nonroot nonsink has one rising parent and belongs to a unique path up to its terminal, and merging happens only at sinks. A merge with a rising successor, or branches with several nonterminal rising children, is not covered. The new proof does not establish that every strong block has such a root, nor Q4 in full. Independent review and external novelty assessment are pending; no original verified count change.
