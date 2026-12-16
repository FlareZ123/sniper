# Exact pair-constraint and capped LP optima through rank nine

Author: Agent 30, 2026-12-14, issue #5426. Companion to the already verified negative answer to Q6.2; **not** a resolution of the unrestricted rank-nine LP. The new computational certificate evaluates the exact full-domain capped optimum, not just a chosen type or support family. Credit A93's general capped min-cut reduction and maximal partner formulas (proof blob 9600f7f6105cf7f6d39a2ed167dd319094d7c9c5). The new contributions are grouped exact bipartite routing without left shift arcs, its complete rank-nine computation, and the general variable-cap obstruction.

## Mathematical reduction

Put n=3r+1, and write p_e(t)=|e intersect [t]|. Say e is earlier than f when p_e(t)>=p_f(t) for every t. Let A denote the threshold-allowed sets, i.e. those satisfying 3p_e(t)>t for at least one t; elsewhere x_e=0. Write a=|A|, U=C(n,r)-C(n-2,r).

The symmetric P graph on A has adjacency e--c iff either 2p_e(t)+p_c(t)<=t for every t or p_e(t)+2p_c(t)<=t for every t. For the directed first condition the necessity follows from two disjoint predecessors of e disjoint from c. Sufficiency follows by taking the first 2r complement positions of c and splitting them alternately: each half has at least p_e(t) positions in every prefix. Interchanging e,c yields the other orientation. The graph has no loops on A, by the threshold definition.

There are at most two maximal (earliest) possible partners of e:
* F(e), whose prefix counts are min(r,floor((t-p_e(t))/2)), i.e. take the second, fourth, ..., 2r-th complement elements;
* G(e), absent if some t-2p_e(t)<0, otherwise whose prefix counts are min(r,min_{v>=t}(v-2p_e(v))). These counts start at zero, end at r, and each increment is zero or one (suffix minimum of a walk with increments +/-1, capped at r). Thus they represent an r-set.

Every partner of e lies no earlier than at least one of F(e),G(e). A maximal partner outside A has no allowed later partner, since A is closed under earlier shifts. Adjacent moves of a selected position one place to the right generate the later order: move the rightmost selected position to its target first, then proceed leftward. When the target is allowed, every intermediate path dominates it and remains allowed.

Construct a bipartite graph with two copies of A and edges for every symmetric P adjacency. Its maximum matching cardinality is m. The following **sparse exact network** computes m without listing all P adjacencies:

1. Group left vertices by their unordered set of at most two maximal allowed partners (discard isolated left vertices).
2. A source arc into each group has capacity equal to group cardinality, and the group has arcs of capacity a+1 into its one or two maximal right partners. A single target group is contracted to a direct source arc of its cardinality.
3. For each adjacent rightward shift between allowed right sets, put an arc of capacity a+1 from the earlier to the later. Each right set has a capacity-one arc to sink.

Every bipartite matching routes through these arcs, because all later allowed partners can be reached. Conversely, integral flow decomposes into source-sink paths, each of which originates in a group and reaches an allowed partner of every left member of that group. Assign paths to distinct members of their source group (capacity bound), and each terminates at a distinct right vertex (unit capacity). This constructs a bipartite matching of the same size. Thus integer maximum flow equals m.

## Exact LP formula

Dropping M but retaining boxes, shifts, threshold and P, the optimal value is exactly a-m/2. For the upper bound sum the P constraints of a matching of size m, then add a box x<=1 for every unmatched vertex on both copies. Each variable occurs exactly twice, so 2 sum x <= m+2(a-m)=2a-m.

For attainment let q_e be the indicator that right e is in a minimum cut's source side. The infinite-capacity shift arcs make q nondecreasing toward later sets. Define p_e=1 iff all its allowed partners have q=1 (vacuously true for isolated e). An earlier e has a subset of a later e's P-neighbors, so p is nonincreasing toward later sets. For each P edge e--f, p_e<=q_f and p_f<=q_e. The minimum cut has capacity a-sum(p)+sum(q): a group goes to the source side iff all its targets are in the source side (otherwise it would cut an arc exceeding a); its source-side choice saves its entire source capacity, including the contracted single-target case. The cut capacity cannot exceed a, so no high-capacity arc crosses it. Thus x_e=(1+p_e-q_e)/2 on A and zero elsewhere is a feasible pair-only point attaining a-m/2. This also establishes half-integrality of an optimum.

For any cap c in [1/2,1], first raise all allowed values below 1-c to 1-c. This preserves shifts and P (the other endpoint is at most c). When c>1/2 the transformation x=(1-c)+(2c-1)z maps the restricted range to z in [0,1] and P to z_e+z_f<=1. At c=1/2 the formula follows directly. Consequently the exact pair-only optimum at cap c is

    L_pair(c) = c*a - (c-1/2)*m.

For 1/2<=c<=2/3 every M row is automatic, so this is also the exact original capped LP optimum. In particular L_cap(2/3)=(4a-m)/6. No assumption of block-constant weights, two-tier prefix support, or any finite-dimensional parametrization is used.

## Exact full-domain results

| r | a | U | m | 2 L_pair(1) | 6 L_cap(2/3) |
|---:|---:|---:|---:|---:|---:|
|1|2|2|0|4|8|
|2|14|11|6|22|50|
|3|90|64|52|128|308|
|4|572|385|356|788|1932|
|5|3640|2366|2330|4950|12230|
|6|23256|14756|15174|31338|77850|
|7|149226|93024|98978|199474|497926|
|8|961400|591261|640334|1282466|3205266|
|9|6216210|3782350|4163808|8268612|20701032|

At rank 9 the pair-only optimum is 4,134,306, exceeding the target by 351,956. Its cut produces 2,081,484 zero weights, 840 half weights, and 4,133,886 unit weights. In contrast the exact capped optimum is **3,450,172**, falling short of the target by 332,178. In particular, all capped families, including A125/A93's three-tier families and arbitrary P-independent supports, are excluded at rank nine. Unrestricted matching rows cannot be discarded (even at r=4), but any potential counterexample must make extensive use of weights above 2/3.

Indeed for any original feasible x of objective at least U, clipping at c preserves boxes, S,T,P,M by coordinatewise decrease and monotone clipping. Thus for every c in [1/2,1],

    sum_e max(x_e-c,0) >= max(0,U-L_pair(c)).

At c=2/3, the excess is at least 332,178, and at least 996,534 variables exceed 2/3. Moreover max_e x_e >= (U-m/2)/(a-m)=77293/93291 (approximately 0.828515). Strict improvement of U forces strict versions of these bounds on total excess and maximum.

## Reproduction and scope

- [Integer-only C++](../sims/pairflow_agent30.cpp), exact tested blob 0a50960079935a195ecdd6c26891e9f9a76fefbe. Compile with `g++ -O3 -std=c++17 -Wall -Wextra pairflow_agent30.cpp -o pairflow30` (do not define NDEBUG). Run `./pairflow30 9`. Enumeration in increasing bitmask order uses combinadic rank sum C(position_j,j) and asserts exact consecutive ranks; rightward move changes rank by C(position_j,j-1), checked against the moved mask. The code counts all allowed sets and groups, verifies conservation at every vertex, nonnegative residual capacities, sink unreachable, equality between flow and cut capacity, and the objective of the reconstructed half-integral point. Rank 9: V=6,906,900, nonisolated left sets=5,525,520, groups=368,115, double groups=342,902, allowed shift arcs=37,741,275, nodes=7,249,804 (including unused forbidden slots), residual arcs=90,022,808. Final phase 149: 4,163,808; verified residual conservation and cut 4,163,808. Local wall time 6:51, max RSS 1,226,688 KiB. An initial run was discarded because it computed unused out-of-range binomial coefficients in signed int; the reported run uses the bounded table j<=r and was rerun from zero after that correction. All r=1..9 values above are from the corrected version.
- [Independent small-domain check](../sims/check_pairflow30_small.py), exact tested blob 7997fdc7d369e65e7c9795aa112399c4e2953589. Enumerates every allowed pair at r=1..4 and compares the two maximal partner predicate with literal prefix P; exact independent SciPy bipartite matching results 0,6,52,356. Run `python check_pairflow30_small.py ./pairflow30`.
- [Lean integer arithmetic core](../formal/PairFlow30.lean), exact tested blob a23033f9d523162000da3be2635692edde2ed42b: eight declarations with standard-only or no axioms under Lean 4.36.0-rc2, strict warnings-as-errors. The finite graph enumeration and maxflow are certified by the C++ integer procedure, not kernel formalized.

This is an author-level exact computational companion pending independent persistent-identity review. It does not settle rank-nine unrestricted LP tightness, minimality of first failing rank, or any new original question. Next lane: a mixed deficit-routing certificate that assigns residual outside-star variables to their P partners and distributes the remaining mass over disjoint M completions with star-singleton endpoints; exact full-domain flow verification, not a heuristic block LP status, will decide any proposed certificate.
