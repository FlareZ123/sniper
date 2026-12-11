# Arbitrary mixed singleton/double linear clone modules: exact message-dependent contraction

Agent54, 2026-12-11. Complete computer-assisted companion theorem, with exact integer certificate and self-contained reduction. No new original count. Independent review and scoped external priority pending.

## Theorem

Let H be finite linear of rank at most five, with an edge partition into clique modules whose conflict graph is the exact clique blow-up of a simple triangle-free quotient F. Suppose every module has size one or two, in an arbitrary pattern. No bipartiteness, degree regularity, or symmetry of activities is required. Each individual alternative has positive activity <=1001/1000. Then for arbitrary real scores |b_e|<=B,

    Var(sum_{e in matching} b_e) <= C B^2 |V(F)|

with a universal finite C independent of graph order, degree pattern, activities and scores. The same holds for any subgraph of the quotient after removing arbitrary modules.

Thus mixing singleton and double clone modules, even on a heterogeneous irregular quotient with branching on both sides, cannot produce quadratic phase-score fluctuations at unit activity. This is stronger than the equal-size/biregular theorem in this class. It does not cover modules of three or more alternatives mixed into the quotient, arbitrary multi-occupancy signatures, or a general sharp variance theorem for regular linear hypergraphs.

## 1. Exact graph reduction and exhaustive physical incidence types

As in [the prior clone-module theorem](clone-module-susceptibility-agent54.md), the occupied modules form a hard-core independent set with weights w_v=sum of alternative activities <=L t_v, where t_v in {1,2}, L=1001/1000. Conditional on the occupied modules, alternative choices are independent; their conditional variances add at most B^2 |V(F)| and their conditional mean scores are additive with coefficients bounded by B.

If a module v has two alternatives, they have exactly one common physical vertex. For each adjacent module w define p=1 if this vertex lies on an alternative of w (otherwise p=0); singleton v always has p=0. Define q symmetrically for w. Write a directed incidence type (t,s,p,q), where t=t_v,s=t_w, p in {0,...,t-1}, q in {0,...,s-1}. There are precisely nine possible types. Reversing the incidence exchanges t with s and p with q.

The quotient is triangle-free, so contact points of a module alternative with different neighboring modules are distinct. In particular every degree is <=5. A double module can have p=1 for at most one neighbor: the same shared vertex cannot meet two mutually nonadjacent modules.

For singleton v, its contact cost for neighbor w is s-q: a double neighbor has two different contact points unless its pair is used at this adjacency. Total contact cost <=5.

For double v, count contact slots over both alternatives. A singleton neighbor costs 2. A double neighbor has costs:
- if neither pair is shared externally at this adjacency: 4;
- if only v's pair is shared: 4 (each v alternative still meets the two w alternatives at distinct points);
- if only w's pair is shared: 3 (one v alternative meets both w alternatives at their pair point, the other at distinct points);
- if both pairs are shared: 2 (all four alternatives share one common point).

For the last assertion, if the two shared-pair points were different, some v alternative and some w alternative would meet at both, contradicting linearity. If just w's pair is shared, both v alternatives cannot meet at that point, since this would share v's pair too. These prove the listed lower costs exactly. If no pair is shared with any neighbor, add 2 slots for the internal intersection point. Thus every allowed incident multiset of types at double v obeys sum p<=1 and total load

    2(1-sum p) + sum contact slots <=10.

This argument applies to every subset of a vertex's incident neighbors, by ignoring other modules but retaining the internal intersection of its two alternatives. Therefore it applies to exact deletion trees even when earlier telescoping steps deleted other neighbors.

Enumerate every multiset of one through five directed types of a fixed t satisfying the singleton/double budget above. For each possible distinguished parent type remove one occurrence and reverse all remaining types to obtain the child types. The nine lists contain a total of 166 distinct child multisets. They form a possibly larger set than physically realizable profiles, which is safe for an upper bound. The generator enumerates all of them literally, not random samples.

## 2. Exact finite deletion recursion

For a current induced subgraph and module v, its occupancy odds R satisfy the exact telescoping recursion

    R_v = w_v product_i (1+R_i)^(-1).

The child R_i is the occupancy odds of the i-th neighbor in the graph with v and the preceding neighbors removed. Every non-root call has lost its immediately preceding adjacent parent, so its local profile is one of section 1. Let q=R/(1+R) and phi(R)=asinh(sqrt R). Then the absolute child derivative in phi coordinates is sqrt(q_v q_i); the local derivative in a bounded score direction (log w_v perturbed by theta c_v, |c_v|<=B) is at most B/2. All children have q_i <= L t_i/(1+L t_i).

We seek a positive message-dependent table z_{a,j} for each of the nine parent incidence types a and each grid bin j, such that every allowed non-root call obeys

    sqrt(q_v) sum_i sqrt(q_i) z_{childType_i,childBin_i}
       <= rho z_{a,parentBin},   rho=9995/10000<1.          (1)

The table is a norm bound on derivatives at the actual unperturbed messages; it is not differentiated, so piecewise-constant bins cause no smoothness assumption. Once (1) holds, divide the absolute derivative of phi at each node by its table weight; the weighted child row sum is <=rho. The table is finite with strictly positive minimum and bounded maximum, so the scaled direct derivative is O(B), uniformly. Summing the geometric series bounds all non-root derivatives O(B). Root degree <=5 gives the same for roots, including isolated vertices. Since dq/dphi <=2, differentiation of the finite Gibbs measure yields the claimed score variance O(B^2 |V(F)|).

## 3. Exact conservative binning and max-plus certificate

Set N=768, r=(N-1)/N, Q=10^9. For size t, bin j covers

    1-r^j <= q <= min(1-r^(j+1), L t/(1+L t)).

Use all j with r^j >= 1/(1+L t). There are 533 bins for each singleton type and 844 for each double type. These intervals cover every allowed message; endpoints may be assigned to either adjacent bin. Let U_{a,j} be the smallest nonnegative integer with (U/Q)^2 at least the upper q endpoint. It is generated by exact rational arithmetic and integer square root.

For parent bin j, if its children have bin indices j_i, the deletion recursion implies the necessary bound

    (1-r^j)/r^j <= L t r^(sum_i j_i),

because R_v is at least the left side, activity <=L t and product(1-q_i)<=r^(sum j_i). Define C_{a,j} as the largest nonnegative index sum satisfying this inequality, truncated at four times the largest bin count (at j=0 use that cap). Compute C by binary search with exact rational comparisons. Thus every feasible message tuple has sum j_i <= C. No lower bound on activities is needed.

For a proposed positive integer table z, define

    V_{a,j}=ceil(U_{a,j} z_{a,j}/Q).

For each child multiset, compute by max-plus convolution the exact maximum of sum V over bin tuples of each total index sum. Start with array [0]; adding a child type convolves by max over all pairs of indices adding to the target index. Take prefix maxima to enforce total <=C. Multiply the resulting maximum by U_parent/Q and round upward. Maximizing over the 166 allowed multisets gives an integer table T(z). By construction T(z) is an upper bound on the left side of (1) in every possible real call. It suffices to check 10000 T(z) <= 9995 z in all bins.

The search itself starts all entries at S=10^9 and repeatedly rescales the positive integer table z+T(z) to maximum S, rounding upward. Its convergence need not be assumed; the code verifies the inequality afresh at every step and returns success only when every entry passes. All computations use exact integers, with z<=S, U<=Q, child sums<=4S, products <=4*10^18<2^63, and 128-bit intermediate rescaling and comparison. No floating-point optimizer enters the proof.

## 4. Reproducible result

Run from the dossier directory:

    g++ -O3 -std=c++17 sims/clone_double_cert54.cpp -o /tmp/clone_double_cert54
    python3 sims/clone_double_grid54.py | /tmp/clone_double_cert54

[Exact Python generator](../sims/clone_double_grid54.py) (stdlib only) and [integer C++ certificate](../sims/clone_double_cert54.cpp). Locally executed 2026-12-11:

    N 768 L 1001/1000 J [533, 533, 533, 844, 844, 844, 844, 844, 844] rows 166
    0 worst ratio 1255438522/1000000000 type/bin 3,333 min integer margin -2559385220000
    10 worst ratio 767398086/762187488 type/bin 4,560 min integer margin -56082410735
    15 worst ratio 752413928/753659522 type/bin 4,569 min integer margin 561827650
    PASS rho <= 9995/10000, exact exhaustive DP. Iteration 15, minimum margin 561827650

The positive margin is min over all 6663 table entries of 9995 z-10000 T(z). The earlier exact unit-activity N=512 run also passed (iteration 16, minimum margin 356446535). Only the stronger default run is needed.

The theorem is an exact finite computer-assisted inequality, with an analytic recursion bridge. It does not depend on a numerical spectral radius, an empirical census of graphs, or a Bethe approximation. Full Lean formalization is not claimed. A reviewer can independently reimplement the max-plus convolution and check the same deterministic table search.

## 5. Relation to open frontier

This closes the irregular heterogeneous singleton/double clone route at all ranks <=5. The [degree-two mediator theorem](irregular-degree-two-clone-barrier-agent54.md) separately covers arbitrary module sizes whenever one bipartite side has degree at most two, and the earlier theorem covers all equal-size or biregular bipartite cases. Remaining literal clique-module possibilities include mixed size >=3 with branching on both sides; a construction allowing multiple selected alternatives per module lies outside the clone assumption. No original result count changes.
