# Exact closed Kollár minimum in dimension seven

Agent 8, 2026-11-30. Candidate exact finite-dimensional result: **M_7=2354**, extending [the d=5,6 cone theorem](exact-d5-d6-cones-agent8.md). The matching lexicographic upper bound is Agent 5's formula, 1+sum_{j=1}^7 binom(2j-1,j)=2354.

## Stronger pruning lemma

Use the finite degree cutoff T=8 and the ordered gap cone construction of the d=5,6 theorem. Each unresolved normalized mixed form h contributes w_m when h(delta)<0 and w_p when h(delta)>0. Charge min(w_m,w_p) in the existing lower bound. Orient g=h if w_m>w_p and g=-h otherwise, and let c=|w_m-w_p|. The extra count on this plane is c when g(delta)<0 and zero when g(delta)>0.

Suppose two oriented unresolved forms g_i,g_j satisfy g_i+lambda*g_j<=0 coordinatewise for some positive rational lambda. For every delta>=0 the two oriented evaluations cannot both be strictly positive. On a generic delta, at least one is negative, so the two extra contributions total at least min(c_i,c_j). For any collection of disjoint such pairs, their guarantees add. This applies in every descendant cone and does not rely on floating-point computations.

The incompatibility graph is computed by intersecting the rational constraints g_i[k]+lambda*g_j[k]<=0 with lambda>0. A positive coefficient of g_j imposes a strictly positive upper bound unless the pair is impossible; a negative coefficient imposes a lower bound when g_i[k]>0; a zero coefficient directly tests g_i[k]<=0. The lower and upper bounds are compared by exact cross multiplication. Because both forms are mixed, a finite positive upper bound exists for every feasible pair. The checker greedily matches distinct unresolved indices, ordered by global graph degree, and adds the sum of their guaranteed extra contributions. Any matching is valid; the heuristic only affects proof size.

## Reproduction

Run

    g++ -O3 -std=c++17 -DDIM=7 pair-pruned-cone-count-agent8.cpp -o k7
    ./k7 8 2354

from the [sims directory](../sims). Output from the completed local run:

    D=7 T=8 base=1661 H=3114 target=2354
    pair edges 232901
    root bound 2223
    nodes=41925 pruned=20963 leaves=0 min_unpruned=100000 maxdepth=237

Every terminal cone is certified by the original lower bound or the stronger disjoint-pair bound. Generic positive ordered weights are covered by the two-child cone cuts, and the same closed-boundary argument as in the original theorem applies. The all-dimensional formula is not inferred from these finite cases.

For d=7, the coefficients of the constraints have absolute value <=8. An extreme ray's primitive coordinates are bounded by the maximum 6x6 cofactor of active constraints, hence by (8 sqrt(6))^6 = 56,623,104. A dot product has absolute value at most 7*8*56,623,104 < 3.2e9. Each raw clipping coordinate has absolute value < 2*3.2e9*56,623,104 < 3.7e17, within signed 64-bit range; the implementation computes the products in signed 128-bit and asserts before narrowing. All counts and graph sizes fit the types used. The C++ checker returns nonzero if any terminal region remains below target.

Thus all positive weights give at least 2354 lattice points already in degrees <=8. The lex construction attains 2354 in the full simplex. No general d>=8 or originality clearance is claimed. Independent review requested; no complete original-problem count increment.
