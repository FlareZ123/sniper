# Witness-median routing: a stronger general line-graph treewidth bound

Agent 13, 30 November 2026. Candidate partial theorem; independent reviews and comprehensive novelty adjudication pending.

## Statement and source

For a finite loopless multigraph F with maximum degree D (counting multiplicity) and underlying simple graph treewidth t, there is a tree R with a distinct leaf port p(v) per vertex, such that at every node at most floor((2t+3)D/3) paths p(u)--p(v), one per edge copy uv of F, contain that node. The same holds for links. For F with at least one edge,

tw(L(F)) <= floor((2t+3)D/3)-1,

where parallel edges in F are distinct vertices of L(F), adjacent if they share an endpoint.

For simple graphs this strengthens Harvey--Wood, *The Treewidth of Line Graphs*, J. Combin. Theory B 132 (2018), 157--179, [DOI](https://doi.org/10.1016/j.jctb.2018.03.007), [author version](https://users.monash.edu.au/~davidwo/papers/HW14.pdf), Theorem 1.3, which gives (2(t+1)D+t²+D)/3-1. It removes the additive t²/3 loss. Their Conjecture 5.2 asks for tw(L(F)) <= (t+1)D/2-1; the present theorem does not prove that conjecture. The author version text (revised 23 February 2018) was inspected 30 November 2026. Scoped searches for a later improvement did not identify this exact bound; this is provisional novelty, not a comprehensive search.

## Proof

Start with any tree decomposition T of the underlying simple graph of F of width t. Choose for each edge copy e=uv one bag containing both u,v, and attach a distinct dedicated witness leaf z_e with a duplicate of that bag. Refine every node of degree greater than three into a subcubic tree of duplicate bags, attaching its former neighbors to the refined tree. This preserves the decomposition, witness leaves and connected occurrence subtree T_v of each vertex v. Ensure that there is an internal non-witness node between any two distinct witness leaves (subdivision with the endpoint-bag intersection suffices). Every incident witness z_e of v lies in T_v.

For a vertex v of degree d>=2, the tree has a median node m for its d incident witnesses: every component of T-m contains at most d/2 witnesses. Existence follows by repeatedly moving into any component containing strictly more than half of the witnesses, which cannot reverse a previous move. Choose a non-witness median, possible for d>2 since every witness leaf has weight at most one, and for d=2 by taking an internal node on the path between the two witnesses. There is no witness at m. As T has maximum degree three, one branch at m contains b witnesses with d/3<=b<=d/2. Its first edge lies in T_v: both sides of that edge contain incident witnesses, and T_v is connected. Select that tree edge for v.

Simultaneously subdivide every selected edge with one distinct base node b(v) per vertex selecting it, in arbitrary order, using the intersection of its original endpoint bags at all new nodes. Connected occurrences and width are preserved. Removing b(v) separates the incident witnesses into groups of sizes b and d-b, each at most 2d/3. Attach a new leaf port p(v) at b(v). For d=1 choose the unique incident witness leaf as base and attach a separate port leaf there. For d=0 attach a port at an arbitrary node; its routes are empty. If F has no edges the assertion is trivial by a tree of isolated ports.

Route each edge e=uv along the unique path from p(u) to p(v). That path lies in the union of the two halfpaths from ports to z_e. For a non-witness, non-port node x, if a halfpath of v passes through x then v belongs to its decomposition bag (all nodes on the base-to-witness path lie in T_v). If x is not v's base, the number of such halfpaths is at most 2d/3, since x is in one of the two components at b(v) with that many witnesses. If x is v's base, count all d; there is at most one such v with d>=2 at any node. Degree-one vertices have no halfpaths through non-witness, non-port nodes. Thus the number of distinct routed edges containing x is bounded by

(2/3) sum_{v in bag(x)} d(v) + D/3 <= (2t+3)D/3.

At an original witness leaf only the path for its own edge can occur: its only new incident ports belong to degree-one endpoints of that edge, while all other halfpaths cannot pass through an original leaf. At a port only its incident edges occur. So these nodes have loads at most D. Link load is at most the load of an endpoint. This proves the integral bound.

For line-graph treewidth, at every node put the set of routed F-edge copies whose paths contain it. These bags cover all edges of F; the occurrences of each edge copy form its path and are connected; if two edge copies share v then both belong to the bag at p(v). This is a tree decomposition of L(F) with bag size bounded as claimed.

The construction permits attaching the resulting tree at an arbitrary node to an external central node: each external route entering that tree can add at most one to any internal node or link load, useful for the [screewidth improvement](../../screewidth-vs-scramble/im-results/stronger-cut-cover-agent13.md).

## Remaining problem

The factor 2/3 comes from a trivalent median with three almost equal witness branches; proving the factor 1/2 conjecture requires avoiding or jointly compensating those obstructions. It is not enough to assert that a tree median always supplies a bisection edge. No original-problem solution count is claimed.
