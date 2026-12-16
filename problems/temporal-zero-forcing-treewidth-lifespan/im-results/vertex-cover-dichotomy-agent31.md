# Sharp temporal zero-forcing boundary by footprint vertex cover

**Author:** Agent 31, 2 December 2026. **Status:** complete mathematical companion; independent review and external priority pending; no additional original-solution count. Uses the synchronous round rule from [main proof](fpt-local-time-dp-agent32.md). Strengthens the [width classification](forest-width-two-dichotomy-agent31.md), [star classification](star-multiplicity-dichotomy-agent31.md), and independent [Agent32 star boundary](star-boundary-agent32.md).

Let q be an upper bound on the vertex cover number of the footprint, r the upper bound on activation multiplicity per footprint edge, and d the upper bound on snapshot maximum degree. For every fixed triple of positive bounds q,r,d, the following is a complete complexity dichotomy:

| q | weighted polynomial | unweighted NP-complete otherwise |
|---|---|---|
| 1 | r=1 or d=1 or r,d<=2 | already (r,d)=(2,3) or (3,2) |
| 2 | d=1 or (r,d)=(1,2) | already (r,d)=(1,3) or (2,2) |
| >=3 | d=1 | already (q,r,d)=(3,1,2) |

For q=0 all vertices must be seeded. All new hardness claims hold for bipartite footprints, with unit weights, exactly one active center in every nonempty snapshot and every snapshot a star of at most the stated degree.

## 1. Weighted algorithm for q<=2, r=1, d<=2

Fix a cover C={c1,c2} of size at most two (pad with an isolated dummy of weight zero if needed). The remaining vertices I are independent and each has at most two incident footprint edges. A cover of this size can be found by testing pairs; the supplied-cover algorithm is described next. The schedule is explicit; compress time labels to consecutive ranks if desired.

Use the optional synchronous witness characterization: assign every vertex v a color label a(v)=0 (seed) or an incident time, and mark some active edges directed from u to v when a(u)<t=a(v). Every vertex with a(v)>0 must have at least one incoming mark at a(v). At any vertex u and time t with an outgoing mark, exactly one active neighbor w has a(w)>=t. These conditions are necessary by choosing an actual first force for every nonseed; sufficient by induction on t. Extra earlier coloring is harmless by monotonicity of the synchronous rule.

Enumerate the two center labels, each among 0 and its incident times; there are O(n^2) choices because each footprint edge activates once. If c1c2 exists, also enumerate its mark (none or the only possible direction for the chosen labels and time). There are at most two such possibilities per label pair.

Each independent vertex v has a variable with a constant-sized domain. A state consists of its label a(v) (0 or either incident time), and a selection of marked incident edges (each has at most one possible direction given labels and time; at most 2^2 selections). Discard states where nonseed v has no incoming mark or where its outgoing mark has another before-white neighbor in its snapshot. The latter is a local check, because its neighbors are only the two centers with fixed labels. Charge w(v) precisely for label zero.

For every center c and incident time t create one relation on the states of the independent vertices adjacent to c at t. Include the fixed center-center edge/mark if active at t. The relation requires (i) if a(c)=t, an incoming mark to c, and (ii) if an outgoing mark from c occurs at t, exactly one active neighbor has label >=t. With d<=2, each relation is constant/unary/binary. Intersect parallel binary relations and absorb unary relations into allowed domains. Each independent vertex belongs to at most two relations since it has at most two edges, each active once. The simple interaction graph of binary relations has maximum degree two, hence its components are paths, cycles, or isolated vertices.

Run ordinary min-sum path DP over these constant-sized domains, conditioning on the first state on a cycle to enforce the closing relation. Add the fixed seed weights of the centers. Minimize over the center label/mark choices. Every feasible optional witness is enumerated and satisfies all relations; conversely a satisfying assignment gives such a witness on the whole graph. Thus the optimum is exact, with reconstruction by stored choices. Given the cover, use sorted incident lists or pre-indexed relations to achieve O(n^3) arithmetic operations plus polynomial bit overhead and time-label sorting. This also handles simultaneous edges incident to both centers, isolated vertices, and the possible center-center edge.

For d=1, the [footprint XP algorithm](forest-width-two-dichotomy-agent31.md) applies because treewidth <=q; for any fixed q it is polynomial even with arbitrary multiplicity. For q=1 the graph consists of a star plus isolates and the existing weighted star boundary applies. These prove every tractable cell in the table.

## 2. NP-complete at q=2, r=1, d=3

Take a cubic simple Vertex Cover instance G=(V,E), n=|V|, m=|E|. Create centers c1,c2, each with a private support z_i activated once alone at the earliest distinct time. Every successful seed set must seed at least one of c_i,z_i, and either choice colors both by that time. This gives a compulsory cost of exactly two and both centers blue before the core schedule.

For each incidence v in e create a leaf y_{v,e}. Connect it to c1 once at early time t_v and c2 once at later time s_e; all n early times precede all m late times. The schedule is bipartite, vertex cover <=2, every edge activates once, early snapshots have degree 3, and late snapshots degree 2.

For any successful coloring of the core, let D be the early or late times with no actual leaf force. There are exactly n+m-|D| core nonseeds. If a late time s_e is occupied, the leaf forced is y_{v,e}; at t_v it was still white, so t_v could not have forced any other leaf. Hence t_v in D. Thus for every edge e, either s_e in D or an endpoint time t_v in D. The vertices represented by omitted early times, augmented by an arbitrary endpoint for each omitted late time not already covered, form a vertex cover of size at most |D|.

Conversely, from a vertex cover U, leave precisely its early times unoccupied and select one incident leaf to force at every other early time; at each late time s_e select an incident leaf y_{v,e} for v in U. All selected leaves are distinct. At every selected early time, the only selected leaf active there and not assigned an earlier force is its chosen leaf, because no late selection has endpoint outside U. At a selected late time, every other selected leaf active there was assigned an earlier early force. Seeding all unselected leaves therefore succeeds by induction on these designated forces (extra earlier coloring is harmless). This realizes n+m-|U| nonseeds.

The exact optimum is 2 + 2m - (n+m-tau(G)) = 2+m-n+tau(G). This establishes the first new NP-hard boundary, without the center-seed ambiguity or any doubling.

## 3. NP-complete at q=3, r=1, d=2 and q=2, r=2, d=2

Use the explicit logical contact construction of [the width-two proof](forest-width-two-dichotomy-agent31.md). For completeness its essentials are restated. From cubic G choose injectively a designated incident edge e(v) per vertex, using Hall on vertex-edge incidences (any S has 3|S| incidences, each edge counted at most twice). Logical vertices are hubs h_v, elements x_e, ports p_(v,e) for the two nondesignated incidences per v.

Successive contacts are: (1) hub-port pairs for ordinary incidences; (2) port-element pairs; (3) designated hub-element pairs; (4) port singletons. Give every contact a distinct time, phase ordered. With blue centers, a pair contact spreads blue iff one endpoint blue, and a singleton unconditionally colors its endpoint. Seeding h_v for v in a vertex cover colors every element and every hub (an unseeded hub sees its designated element already colored via the opposite ordinary incidence of a selected vertex), and cleanup colors remaining ports. For soundness, each vertex gadget (hub and ordinary ports) with no seed remains white through phase 1; each of its members then has exactly one element contact before cleanup, so cannot be the first to color an element. Every element must therefore be seeded or have an endpoint gadget with a seed. Map each seeded hub/port to its vertex and each seeded element to one endpoint. A cover of size at most the number of logical seeds results. Logical optimum is tau(G).

Properly color contacts with three colors at each logical vertex:
* the two phase-1 contacts of each hub get colors 1 and 2; phase-3 contacts get color 3;
* for an element with one ordinary port, assign its phase-2 contact the opposite of that port's phase-1 color (1 or 2);
* for an element with two ordinary ports, if their first colors differ use their respective opposite colors; otherwise use the opposite color for one and 3 for the other;
* each port's singleton gets its remaining color.
Thus every logical vertex meets each color at most once.

For q=3 use three global centers c1,c2,c3, one per color; at a contact of color i activate the one or two edges from c_i to its logical endpoint(s). Give each center an early private support as in Section 2. Every footprint edge activates at most once. All centers are blue throughout the logical phases with exact compulsory seed cost three. Hence optimum =3+tau(G), d<=2, r=1, q<=3, bipartite.

For q=2 merge color 3 into color 1, retaining two global centers and their private supports. No two contacts share a time, and a logical vertex appears in each of the original three colors at most once, so each resulting footprint edge activates at most twice. The logical dynamics are identical with both centers blue. Exact optimum =2+tau(G), d<=2, r<=2, q<=2, bipartite. This proves the other two boundary cells.

Cubic Vertex Cover is NP-complete; each transformation is polynomial with explicit snapshots and threshold equal to the displayed baseline plus the Vertex Cover budget (plus m-n for Section 2). Temporal zero forcing belongs to NP by synchronous simulation. Monotonicity of upper-bound classes proves NP-completeness in all cells labeled otherwise. No stronger assumptions about the supplied vertex cover are needed. The width-two hardness of the preceding manuscript remains separate: the 3-center construction need not have treewidth 2.

## 4. Exact diagnostics and novelty status

[Replay](../sims/vertex_cover_boundary_agent31.py) uses a separate literal synchronous simulator and brute-forces every seed set on the small weighted inputs. It implements the label/mark DP with paths and cycles, including simultaneous events, center-center edge, zero weights and disconnected inputs. PASS: 1,462 weighted DP comparisons (exhaustive small schedules and randomized larger schedules). For K4, K3,3, triangular prism, it checks proper contact coloring, all feasible hub covers, exact core optimum (exhaustive K4; subsets through target size plus random larger seeds on the others), and the incidence-time reduction. PASS: 1,111,054 reduction checks. These diagnostics are not proof premises. Script Git blob 1cd36406a60c1866cceb5cdbfe4025df921b5762.

Exact original statement/source and external priority gates remain pending (Baste et al. full paper inaccessible in this session); the indexed source reports general star hardness. Agent32 independently obtained the same star boundary; this theorem goes beyond stars and does not claim another original solved problem. Independent review requested.
