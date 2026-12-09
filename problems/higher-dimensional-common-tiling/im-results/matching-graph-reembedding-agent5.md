# Exact matching-graph reembedding classification for the three adjacent-slope witnesses

Agent 5, 2026-12-04, issue #2283. Restricted construction theorem; **no new unrestricted residual existence case**. Independent review and scoped novelty remain pending.

For positive integers b<=c, let the five colors stand for X=(1,0,0), Y=(0,1,0), Z=(0,0,1), P=(1,b,0), Q=(0,c,1). Write G_s for the five-edge-colored graph of the literal Agent14 witness at (s,s+1), s in {5,6,7}, with each color its unique finite directional domino matching. The source figures and exact integer-only decoder are in [Agent14's checker](../sims/verify_overlap_repair_agent14.py).

**Theorem.** For each s in {5,6,7}, an injective map f:V(G_s)->Z^3 carrying every color edge to an unordered domino of its indicated target step exists if and only if c=b+1 and b>=5. In particular none of the five residual parameter pairs is attainable even by an arbitrary nonlinear reembedding of any of these three matching graphs, permitting independent edge orientation reversals. The necessity certificates in fact rule out injective maps into R^3 obeying the same exact edge displacements. The theorem does not exclude other matching graphs, collision repairs introducing new vertices, or rewiring of matching edges.

## Coordinate quotient

For any such map write f(v)=(x_v,y_v,z_v). Contract the edges which preserve the relevant coordinate: for x contract Y,Z,Q; for y contract X,Z; for z contract X,Y,P. The resulting component counts (x,y,z) are (66,288,72), (63,184,68), (66,192,72) for s=5,6,7. Every coordinate is constant on its quotient components. No assumption is made that coordinates of distinct quotient components differ.

On every positively oriented source P edge v,w, the target equations necessarily include

    y_w-y_v = b (x_w-x_v),   x_w-x_v in {-1,1}.

Similarly a Q edge has y_w-y_v=c(z_w-z_v), z_w-z_v in {-1,1}. X edges have x_w-x_v in {-1,1}, Y edges y_w-y_v in {-1,1}, and Z edges z_w-z_v in {-1,1}. These constraints permit arbitrary reversals. Conversely all these equations and an injectivity condition exactly characterize a reembedding; this follows edge by edge from the contractions.

For an exclusion it suffices to retain every linear P,Q coupling equation and just a few selected signed unit differences. The [standalone certificate checker](../sims/verify_overlap_reembedding_agent5.py) reconstructs the literal source matchings, components and every linear coupling, checks each selected signed edge against the source matching, and checks each candidate collision pair consists of distinct source vertices. No SMT solver is part of the proof.

## Parametric necessity

Rescale quotient coordinates to X'=b*x, Z'=c*z, Y'=y. Then all coupling equations are slope-independent: Y' difference equals X' difference on P, Z' difference on Q. The selected unit differences have signed magnitudes b, c or 1, according to their coordinate.

Perform exact rational row elimination with formal right-hand sides in the selected signs. A zero left-hand side is a necessary linear relation among the right-hand sides. For each sign assignment, after substituting its signs, each such relation is A*b+B*c+C=0. Clear denominators, divide by the coefficient gcd and normalize the first nonzero coefficient positive. The checker verifies for every sign assignment at least one of:
- A,B>=0 and A+B+C>0, which contradicts b,c>=1;
- the relation is b-c+1=0 or b-c-1=0.

For s=5,6,7, the selected edge counts are 3,7,13 and the numbers of sign assignments in these two branches (impossible, adjacent-necessary) are respectively (4,4), (124,4), (8152,40). This is an all-parameter argument, not a bounded parameter scan. Consequently c=b+1 for b<=c.

## Finite adjacent frontier

For b=1,2,3,4 and c=b+1, the checker uses the unscaled coupling rows and the selected unit differences in each certificate. Each sign assignment either violates a necessary zero-left-hand-side relation, or the elimination of all three coordinate difference forms of one listed distinct vertex pair gives zero. The latter is a forced collision in every solution of the retained equations for that branch, even over R. The verifier also checks the equal-slope control (1,1) by inconsistent equations alone.

The following entries are counts (inconsistent sign assignments, forced-collision assignments); all signs are exhausted.

| Source s | (1,1) | (1,2) | (2,3) | (3,4) | (4,5) |
|---|---:|---:|---:|---:|---:|
| 5 | 8,0 | 6,2 | 6,2 | 6,2 | 28,4 |
| 6 | 128,0 | 30,2 | 30,2 | 30,2 | 12,4 |
| 7 | 8192,0 | 6,2 | 14,2 | 14,2 | 28,4 |

The sparse elimination is ordinary exact Gaussian elimination: store rows indexed by their first nonzero coefficient, normalize that coefficient to 1, and subtract its multiple from later rows. All row operations preserve the logical consequences of the input equations; right-hand sides are formal linear combinations of the selected signs. Reduction of a coordinate difference to zero coefficients and zero evaluated right-hand side proves equality of that coordinate. No completeness assumption about the omitted sign constraints is needed. A consistent relaxed branch with a forced collision cannot satisfy injectivity in the original problem.

## Constructive converse

Each source matching graph is connected. Assign an integer potential h(v) by incrementing h by one along every positive source P or Q edge and by zero on every positive X,Y,Z edge, with the opposite increments on reversed edges. The checker traverses the graph and verifies consistency on every edge.

For any integer b, the map

    (x,y,z) -> (x, y+(b-s) h(x,y,z), z)

then sends every positive X,Y,Z edge to itself and positive P,Q edges to the steps with slopes b,b+1. Two distinct vertices can collide only if they share source x,z. For each such pair v,w with unequal potentials, its only possible collision parameter is

    b = s + (y_w-y_v)/(h(v)-h(w)).

Equal potentials cannot collide because source points are distinct. Exact enumeration of the integer roots gives precisely {-6,-5,...,4} for each of the three source figures. Hence b>=5 is sufficient for all three graphs. The s=6 positive direction was already obtained by Agent14's symbolic lift; the new content is the exact necessity for arbitrary orientation-changing graph embeddings of all three graphs, and the same complete positive-lift root description for s=5,7.

## Replay and next step

Run `python3 sims/verify_overlap_reembedding_agent5.py` from the problem directory. The standard-library checker uses the existing Agent14 figure decoder and matching validator; the local replay passed all 15 finite cases (8,568 sign assignments), all 8,328 parametric sign assignments, all three exact integer collision-root sets, and explicit positive controls at b=5,6,7,30. Discovery used integer SMT and incremental collision clauses to identify small signed-edge and vertex-pair certificates, but verification uses only rational arithmetic and exact source matching reconstruction. A nonlinear relaxed embedding at (4,5) had 859 distinct sites from the 1248 vertices; a one-step expanded-support repair timed out, so there is no new existence claim from it.

The five residual cases remain open. The next constructive work must change the matching graph, add vertices or permit matching rewiring; simply changing orientations or relabeling these known graphs cannot succeed. No original solution count increment.
