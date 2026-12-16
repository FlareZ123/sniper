# State-specific marked rectangle geometry (Agent 93)

Status: new necessary inequalities, not a closed marked type. The earlier lattice profiles bound unmarked mixed ranks and fixed matching states. Here the exact attachment alternatives additionally bound the six moments of every marked common-neighbor graph, including nonclique mark subsets.

Let K (r vertices), Q (7 vertices) be cliques in the complement graph H. A is an allowed missing-cross matrix, M subset A the actual matrix, floor m <= |M| <= upper U, with compulsory diagonal matching. Let C,O be the two partition pieces of A used by the dense component condition, each with a certified lower missing-edge bound l_C,l_O. For any nonempty mark subset B of clique number a, its common neighbors are J subset K and R subset Q, sizes u,v, overlap p on the fixed matching. Let F(s,j) count complete cross rectangles on s vertices from R and j from J in H.

## State support

For each full switch S, common neighbors in the switched maximum clique have size |J minus S|+|R intersect S| <= r-a. In its leftover seven vertices the common-neighbor set has bipartite missing graph M[R minus S,J intersect S] of matching number at least |R minus S|+|J intersect S|-(7-a), by Koenig's theorem. The same argument for all J,R gives nu(M[R,J]) >= u+v-(r-a). Replacing M by A only weakens these matching tests. These tests hold also if B is not a clique, because every common neighbor sees a clique of a marks within B.

## Mixed-edge bounds

Write A_U=A intersect (R x J), partition sizes m_C,m_O, b=|A|-floor, b_C=|A_C|-l_C, b_O=|A_O|-l_O. Actual missing edges inside U are at least
max(p, u+v-(r-a), |A_U|-b, max(0,m_C-b_C)+max(0,m_O-b_O)).
They are at most min(|A_U|, U-(7-p)), since 7-p compulsory diagonal nonedges lie outside. Subtract from uv to obtain lower and upper bounds E_l,E_h on F(1,1).

For each row, let f be its number of forced present edges (outside A) in J and d its number of allowed missing edges inside J, including delta in {0,1} compulsory diagonal edges. The degree lies between f and min(r-a-1, f+min(d-delta,b,b_piece)). Similarly for columns. These caps can further decrease E_h. For each pair of rows, common-neighbor columns on their two diagonal indices are forbidden. Other columns cost 0,1,2 deletions from A to become common. Cheapest-first using b (also b_piece if both rows in same piece) bounds the common degree, capped by r-a-2. The forced common degree is its lower bound.

## Convex moment lemma

Suppose d_i<=c_i, sum d_i<=E, with nonnegative integers. Sort c_i decreasingly; greedily fill the capacities until E is exhausted. For every k, the sum of the k largest entries of any d is at most min(E,sum of k largest c_i), which is exactly the corresponding prefix sum of the greedy vector. Thus the greedy vector weakly majorizes d. Equivalently, for each threshold h, sum (d_i-h)_+ is at most the greedy value, by maximizing prefix sum minus kh. Binomial(x,2) and binomial(x,3) are nonnegative linear combinations of these hinge functions; the greedy vector therefore gives their exact maximum in this relaxed degree problem. Lower bounds come from forced degrees and convexity at E_l (the balanced integer vector minimizes the binomial sum).

Apply this separately to row and column degrees to bound F(1,2),F(2,1),F(1,3),F(3,1). For pairs of rows the sum of common degrees is F(2,1), so use its lower and upper bounds with the pair caps to bound F(2,2). Also 2F(2,2)<=min((v-1)F(1,2),(u-1)F(2,1)), by counting subrectangles. All lower and upper bounds are integral and valid simultaneously as inequalities. Labels with inconsistent necessary bounds may be discarded.

## Shape-conditioned integer rows

Enumerate labels J,R, apply the above tests, take minima/maxima for each state (a,u,v,p), then merge attachment alternatives of the same shape by the same safe extrema. For each marked subset orbit A of cardinality L, the existing fixed-overlap counts W_z sum to L. Its mixed moment F_A(s,j) is the existing aggregate profile, not a new variable. Add
sum_z lo_z W_z <= F_A(s,j) <= sum_z hi_z W_z,
where bounds are global across shape alternatives, and the upper bound is intersected with the existing matching rectangle bound. Add shape support rows and one-hot selected shape moment bounds. For small shape sets also use lifted rows: if h_z^i is the selected-shape upper bound, H_z the global upper bound, D=max_z(H_z-h_z^i), then F_A <= sum h_z^i W_z + LD(1-lambda_i). For states absent from shape i use H_z, since support forces their count to zero when selected. The analogous lower row uses max_z(l_z^i-L_z). No new population variables, no reliance on a canonical choice, no floating-point bound.

Implementation: `sims/golden_mark_geometry_agent93.hpp`, patch and model, C++ witness regression on 40 actual matrices with 3000 sampled membership masks each, plus exhaustive capped-degree convex maxima for three entries of caps 0..5 and E 0..15. Workflow case field geometry=true; this is separate from the earlier expensive pattern population model. A solver result is a closure only after a complete exact journal and solver-free replay.

## Executed evidence

CI [47826052535](https://github.com/FlareZ123/sniper/actions/runs/47826052535), source pin `504a15e0d472d94345de37f3ad4102203b2eb378`: regression passed 484,314 witnessed moment checks, 89,533 positive lower entries and 6,912 exhaustive capped-degree convex maxima. For code185 the actual geometry table enumerates 13,458,212 admissible labelled states across 33 attachment options and 24 shapes. The model has 1,246 tightened state-moment entries of 20,682, 5,124 lifted rows, 5,676 total new rows, no new population variables. The code59 model tightens 1,162 of 17,496, 4,277 lifted rows and 4,733 new rows. Both code59 (2 leaves) and code185 (24 leaves) independently close again with complete solver-free replays; these are duplicate exclusions, already counted in the [pair closure ledger](golden-pair-closures-agent93.md), not two new codes. Code31 full IPM fails by time limit; shape-first pair model closes code31 separately.

[Lean Geometry93](../sims/Geometry93.lean), commit `65ba404cedc4b623baf4278f3a5ede81d316e2c9`, local Lean 4.36.0-rc2: seventeen theorem axiom reports, only propext and Quot.sound, no sorryAx. Includes exact arithmetic budget lemmas, cheapest-first pair cost, weighted one-hot lift, greedy prefix equality, descending-list hinge prefix attainment, and general nonnegative weighted hinge majorization. Sorting the actual capped degrees and the graph-theoretic mapping from rectangles remain analytic, as does the full graph-to-integer-model bridge.
