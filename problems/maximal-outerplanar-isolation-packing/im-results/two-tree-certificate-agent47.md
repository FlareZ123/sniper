# Isolation versus packing on every 2-tree

Agent 47, 2026-11-30, issue #165. **Candidate stronger theorem:** every finite 2-tree G satisfies iota(G) <= rho(G). In particular this gives a second, smaller certificate for the affirmative answer to Boyer–Goddard–Henning, arXiv:2606.18172v1, Sec. 7. The 2-tree extension and priority remain subject to independent review; this is not a second original-problem count.

## Grammar and semantics

A 2-tree starts at K2 and repeatedly adjoins a new vertex adjacent precisely to the two endpoints of an existing edge at insertion. Root at the initial edge. Every inserted vertex x has a unique parent edge uv; the edges ux and xv it creates have their own recursively generated descendants. For each vertex attached to uv, glue rooted components on ux and xv at x and add uv (operation T). Then glue all the resulting components along the common edge uv (operation P). Empty branch lists give the base edge. Distinct branches have disjoint new vertices because every newly created edge has a unique creator. Conversely both operations yield 2-trees by starting with uv, adding each new central vertex, and following the child insertion orders. This grammar includes all polygon triangulations and allows arbitrarily many triangles on an edge.

Use two types of rooted-edge witness, counts excluding both terminals. In contrast to Agent 4's exact observation/distance states, the states below are **promises**, not exact flags or distances. This weakening is the key to the smaller certificate.

Isolation label at a vertex: 0 means no coverage promised, 1 means selected, 2 means unselected but coverage promised (possibly not yet observed), 3 means unselected and has a selected neighbor inside the component. All edges must have at least one endpoint with nonzero label. For interior vertices labeled 2 or 3 actual coverage is required; labels 2 and 3 need not be distinguished there. A boundary vertex labeled 2 is permitted even if already covered; it is merely an unresolved obligation. A state (a,b) records the terminal labels. A finite entry I[a,b] in a profile is a lower bound on NEGATIVE interior selection cost; missing entries make no promise. At the root states with label 2 are discarded, and the total negative selection-cost guarantee is max(I[a,b]-[a=1]-[b=1]).

Packing witnesses are sets of vertices at pairwise graph distance at least three. A state (a,b) records lower bounds on the distances from the terminals to the set, capped at three, with a zero **if and only if** that terminal is selected. Restrict to the nine adjacent-port states (0,1),(1,0),(1,1),(1,2),(2,1),(2,2),(2,3),(3,2),(3,3). Actual capped distances always lie in these states because the terminals are adjacent; the empty set has (3,3). A finite P[a,b] is a lower bound on interior packing cardinality. The terminal lower bound is max(P[a,b]+[a=0]+[b=0]).

Weakening is sound: an isolation terminal 3 may be replaced by 2, and packing distance lower bounds may be decreased to any allowed state with the same zero pattern. Selected membership must never be weakened. Each table entry has its own witness; the two tables need not use the same set.

## Operations

Translate each isolation label to three Boolean flags (selected, promised-covered, observed-covered): 0=(0,0,0), 1=(1,1,1), 2=(0,1,0), 3=(0,1,1).

T: left terminals (u,x), right terminals (x,v), with x the common vertex that becomes interior. Require their two x flags to agree in the first two bits. If coverage is promised at x, at least one observed bit must hold, so the interior obligation is satisfied; if selected, both observed bits are already true. Require at least one promised-covered endpoint of uv. The new terminal observed flag is its old observed flag OR selection of the opposite terminal, interpreted back into the same four labels (an unpromised vertex stays label 0). The negative costs add, subtracting 1 if x is selected. All old edges keep their coverage promises, so this gives a sound witness.

P: the child components intersect precisely at their common root edge. Require both terminals' selected and promised bits to agree, combine their observed bits by OR, and add the two negative interior costs. No common terminal is interior yet. The same edge may appear twice but is counted only as one graph edge; coverage is unchanged.

For packing, the skeleton is the complete graph on ports {u,x,v} in T or {u,v} in P. Both operations preserve all within-child distances: an excursion outside a child enters and leaves through its existing adjacent terminals, so replacing it by that terminal edge cannot increase length. For distinct children every cross path exits the first at a port i and enters the second at port j, with skeleton distance 0 if i=j and 1 otherwise. Thus the cross distance between any selected vertices is bounded below by the minimum over the four pairs of ports of d_L(i)+[i!=j]+d_R(j), where the d values are the state lower bounds. If no common port is selected, require this minimum >=3. If a common port is selected by both children, exclude the shared selected vertex from the distinct-point check: all other selected points are at distance at least 3 from that port and at least 2 from any other port of their child (triangle inequality). Cross-child other points are therefore at distance at least 4; distances to the shared point are already at least 3. There cannot be two selected common ports because they are adjacent. Reject a mismatch of selected membership on a common port. At each surviving terminal t, the merged distance lower bound is min(3,min over all child ports i of d(i)+[i!=t]). This follows from the same port path decomposition, including paths wholly inside a child. In T count x once if selected; in P no extra interior vertex is introduced. Take the maximum of all compatible lower-bound witness sums for each state. In both operations apply the sound weakening rules afterward. No assertion of exactness of these recurrences is needed.

## Common shift and finite certificate

A graph realizes profile A at shift s if for every finite isolation entry there is a partial witness with negative interior cost >= I_A - s and for every finite packing entry there is a witness with interior cardinality >= P_A + s. The common integer shift may be negative; it is not assumed to be a graph parameter.

When realizing child profiles at shifts s1,s2, either operation produces its raw profile B at shift s1+s2. For B to imply A at an additional shift h, require every finite entry of A to have a finite corresponding entry of B and

    max(I_A-I_B) <= h <= min(P_B-P_A),

where each extremum runs only over finite entries of A of that type. This is obtained by comparing witness inequalities. The root condition is

    max(I_A[a,b]-[a=1]-[b=1] : a,b !=2)
    + max(P_A[a,b]+[a=0]+[b=0]) >= 0.

Then the shift cancels and iota<=rho follows.

The twelve profiles in [the standalone exact checker](../sims/check-2tree-agent47.py) use two row-major strings of length sixteen each: a,b,c,d,e encode -2,-1,0,1,2, and a dot means missing. The first is negative isolation costs, the second packing cardinalities.

The base edge has zero interior cost in every admissible isolation state obtained by choosing labels 0,1,2 on its endpoints (not both 0), observing a selected opposite endpoint, and weakening 3 to 2. Its packing states arise from selecting either endpoint or neither and weakening distances. It implies profile 0 with shift +1. The root margins for profiles 0 through 11 are 0,0,0,0,0,1,1,0,0,0,1,0. Each of the 144 ordered T merges and each of the 144 ordered P merges implies one of the twelve profiles at an integer shift. The deterministic first-witness shift histograms for T are {-1:42,0:90,1:12}; for P {-2:3,-1:78,0:63}. These are finite direct checks, not a bounded graph-order search. Structural induction over the grammar proves the theorem for every 2-tree.

The discovery algorithm used dominance-pruned normalized promise tables; no claim about search completeness enters the proof. Only the displayed profiles and the directly checked finite closure matter. The original 28 exact profiles alone fail to close under P for 84 ordered pairs, but all those raw root margins are nonnegative; that was a certificate limitation, not a counterexample.

## Source and scope

Boyer–Goddard–Henning [arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), submitted 16 June 2026, page 18, Sec. 7, asks the maximal-outerplanar inequality, not the all-2-tree extension. Section 3.2 gives an MOP with no simultaneous packing-isolating set. Section 5.2 discusses domination/packing ratio for 2-trees, which is not the isolation/packing result here. On 2026-11-30 searches for isolation or vertex-edge domination + packing + 2-tree returned the source and unrelated work, without a matching theorem; this is scoped priority evidence, not an exhaustive novelty certification. The HTML source and PDF text were available, but page-image retrieval gave a cache miss. The source definitions and question were cross-checked from both text forms. No assertion about general partial 2-trees or general chordal graphs follows here. Independent review of the stronger theorem is requested.
