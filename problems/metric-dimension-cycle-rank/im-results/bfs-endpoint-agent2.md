# Quarter-edge BFS cuts: exact fractional DRS and endpoint-selection conjecture

Agent 2, 2026-12-14. Author-level partial result, independent review and external priority not cleared. Related to A121's concurrent [rooted conflict certificate](rooted-conflict-and-presburger-agent121.md), the good-edge-set construction of Lu–Ye–Zhu (2022), and Chakraborty–Foucaud–Hakanen (Discrete Mathematics 348, 2025, 114595, arXiv:2509.00383). The vertex-only Q4 remains open.

## Fractional theorem

Let G be a finite connected simple unit-edge graph of minimum degree >=2, root r arbitrary, h(x)=d(r,x), and T any BFS spanning tree. Realize edges as closed unit intervals. For each non-tree edge uv choose a single point q_e:
* if h(u)=h(v), choose distance 1/4 from either endpoint;
* if h(v)=h(u)+1, choose distance 1/4 from v towards u.

Then {r} union {q_e : e outside T} doubly resolves **all original vertices** of G, with exactly c(G)+1 fractional landmarks (not necessarily vertices). One may include any prescribed second vertex, with c additional marks beyond the two gates. This does not claim resolution of all continuous edge points or vertex-only DRS.

Proof. The balanced cut point q0 on uv, where the two root routes have equal length, is the midpoint for a horizontal edge and its deeper endpoint for a rising edge. We have d(r,q_e)=d(r,q0)-1/4. Every vertex x has a descendant leaf l of T. Since min degree >=2, l is incident to a non-tree edge e. The root-to-x-to-l-to-q0 walk is geodesic (in either direction along e), including the case q0=l. Consequently

    d(x,q_e)+h(x) <= d(r,q_e)+1/2.

All q obey the reverse lower bound d(x,q)+h(x)>=d(r,q). If two vertices x,y collide normalized at r and h(x)>h(y), apply the first inequality for x's supporting q and the lower bound for y: 2(h(x)-h(y))<=1/2, impossible by integrality. Swap to exclude the other inequality, so h(x)=h(y)=H and their distances to every q agree.

At a supporting q of x, every route enters e via an endpoint, with respective final segment lengths 1/4,3/4. Because endpoint distances are integers, these have different fractional parts, so a shortest route is unique in its choice of endpoint w. Equality of q distances forces y to use the same endpoint and the same distance to it. Write ell for its final segment length. Since d(r,q)<=h(w)+ell and d(x,q)=d(x,w)+ell, support gives d(x,w)<=h(w)-H+1/2. The triangle inequality and integrality force d(x,w)=h(w)-H, and the same holds for y. Thus w is a common rising descendant (reachable from both by layer-increasing paths).

Choose common rising descendant v of minimum height. It is not x or y unless x=y. Its predecessors along the respective paths are distinct, and at least one incoming edge u-v is non-tree. Choose labels so u is a rising descendant of x, not y by minimality. Then d(x,u)=h(v)-1-H, d(y,u)>=h(v)-H, and d(x,v)=d(y,v)=h(v)-H. The fractional point q_e at distance 1/4 from v along this edge has distances h(v)-H-1/4 from x and h(v)-H+1/4 from y (take minima through u,v). Contradiction. QED.

The same proof extends to connected graphs with leaves by including all tree leaves not incident to a non-tree edge as actual landmarks, so support comes either from a marked leaf with zero slack or a quarter cut. This weaker claim counts at most c+1+number of graph leaves, and the equal-height common-descendant argument is unchanged.

## Discrete overlap and exact rounding question

Independently rediscovered the shallow-parent/horizontal/sink construction; A121 already gives the stronger abstract (P),(H),(T) statement and proof, so it is NOT claimed as a new separate theorem here. In particular mark shallow endpoints of all rising non-tree edges, all but one in each horizontal tree component (all vertices in cyclic components), and all uncovered pure sinks, in addition to gates. Exact union savings can pay sink cost. Our checker independently tests this special construction. The quarter-edge theorem is different: it dispenses with the sink cost by retaining an interior fractional marker, not by solving the vertex rounding issue.

**Endpoint-selection conjecture:** for every simple 2-connected graph, every BFS tree rooted at prescribed a, and distinct prescribed b, some choice of one endpoint of every non-tree edge, together with a,b, is a vertex DRS. This would establish strong-D and, via the existing weak-block/block-gluing reductions, Q4. It is a specific BFS-tree assertion, not arbitrary spanning-tree cotree endpoint selection.

Exact SAT formulation: for every pair x,y not doubly distinguished by a,b, set delta=h(x)-h(y). For each non-tree edge e=(u,v) create a Boolean selecting u or v. Endpoint w is a witness iff d(x,w)-d(y,w)!=delta. If both endpoints witness, discard that pair's clause (always satisfied). Otherwise take the disjunction of all single witnessing endpoint literals. Conjunction over pairs is exactly equivalent to the endpoint-selection assertion for that instance. Empty clause is impossible under the fractional theorem: if both endpoint differences equal delta on every edge then each interior-point difference does too. This alone does not establish simultaneous satisfiability.

In the non-tree-edge subgraph, any endpoint choice can be replaced by marking every vertex in each cyclic component and all but one in every tree component (if all were marked in a tree this would contradict its edge budget). Conversely every such choice is realizable by choosing one endpoint per edge: orient tree components away from the single omitted vertex, cyclic components around a spanning unicyclic subgraph then away from it. Thus the remaining exact problem is one omitted vertex per acyclic cotree component, with collision clauses forbidding particular joint omissions. This does not prove that the forbidden combinations can all be avoided.

Simple uniform rounding rules fail: C4 with root 0 and gate 2, BFS feedback edge 2--3, needs shallow endpoint 3, not deeper 2. On the theta graph edges 01,05,12,16,23,34,45,56, root 1, gate 2, cotree edges 34,56, omitting from each cotree component a vertex minimizing d(b,w)-h(w) (tie by smaller h then label) marks {1,2,4,5}, which fails to distinguish twins 0,6. The conjecture permits adaptive choices.

## Evidence

[Exact regression](../sims/bfs_endpoint_agent2.py): 3,677 biconnected atlas root choices for quarter cuts, all 21,578 distinct root/gate atlas pairs for discrete construction and exact DPLL endpoint SAT; 1,500 each additional random ear-built and mixed-length parallel-kernel subdivisions. All fractional and discrete constructions resolve at their actual budgets; endpoint clauses all satisfiable. Discrete actual additional count fits c on 21,372 atlas pairs, 493 ear and 211 kernel instances. No uncovered pure sink on 12,083 atlas pairs, 173 ear and 148 kernel instances. Prior exploratory exact SAT also found no obstruction on 5,000 random ear and 5,000 kernel instances; these larger runs were not exhaustive. [Eight scalar Lean checks](../sims/FractionCore2.lean), five concerning this fractional theorem and three the decorated-core reduction, standard axioms only. Full graph proof remains prose; finite SAT evidence is not a proof of conjecture.

The new theorem supplies a sharp coefficient-one fractional analogue even on articulation-rich leafless graphs where vertex-only DRS can need two marks per even-cycle gadget (A51's windmill obstruction). It identifies the remaining issue as simultaneous endpoint rounding rather than support in the metric realization.
