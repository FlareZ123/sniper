# Order-24 bipartite independent-nine-cover near-miss

**Status: exploratory computational evidence only.** This is neither an exclusion theorem nor a candidate solution. It does not change the unrestricted minimum interval or any solution count.

## Exact model

Consider a bipartite graph with independent parts C,D, where |C|=9 and |D|=15. Represent each d_j in D by its neighborhood mask A_j subset C. For S subset C, put
`u(S)=|N(S)|=|{j:A_j intersects S}|`.
Choosing the C-part of an independent set to be exactly S leaves precisely D\N(S) available. Therefore
`I_G(x)=sum_{S subset C} x^|S| (1+x)^(15-u(S))`.
If Hall's condition u(S)>=|S| holds for every S subset C, then alpha(G)=15 and a matching saturates C. In the candidate below the stronger strict inequality u(S)>=|S|+3 holds for every nonempty S, so the minimum vertex-cover number is exactly nine and D is the unique maximum independent set.

## Reproducible near-miss

The 15 masks, in decimal, are
`(127,123,92,127,439,447,87,507,103,102,253,242,287,127,127)`.
Bit i denotes adjacency to the i-th vertex of C. Exact subset enumeration gives the independence polynomial coefficient vector
`(1,24,183,713,1883,3787,5935,7269,6978,5252,3077,1378,456,105,15,1)`.
The graph has 93 edges; the C-degrees are `(12,13,12,10,13,12,12,5,4)`, and the D-degrees are `(7,6,4,7,7,8,5,8,5,4,7,5,6,7,7)`. The minimum Hall slack is
`min_{nonempty S subset C}(u(S)-|S|)=3`.
These data are independently reproduced by [the exact verifier](../sims/independent-nine-cover-nearmiss-verify-agent17.py).

For coefficients i_k=[x^k]I_G(x), define the formal low-degree quotient recurrence
`q_k=i_k-3q_{k-2}-q_{k-4}`, with q_j=0 for j<0. Since deg I_G=15, divisibility by 1+3x^2+x^4 requires q_12=q_13=q_14=q_15=0. Here the exact recurrence gives
`(q_0,...,q_15)=(1,24,180,641,1342,1840,1729,1108,449,88,1,6,4,-1,2,-2)`,
so the tail is (4,-1,2,-2), with L1-norm 9. The graph is therefore a near-miss, not a root witness.

## Search and local certificate

[The deterministic C++ search](../sims/independent-nine-cover-nearmiss-agent17.cpp) uses seed 20261214 and simulated annealing to minimize the exact integer tail norm. Its search box requires every vertex degree to be at least two, each C-degree at most 13, and each D-degree at most eight. A 10,000,000-proposal, one-restart run reaches the matrix above and tail norm 9. This is heuristic global search, not exhaustive enumeration.

[The local checker](../sims/independent-nine-cover-nearmiss-local-agent17.cpp) separately exhausts every one-, two-, and three-edge toggle from this matrix that leaves all degrees at least two. The exact counts are 135, 9,045, and 400,983 admissible neighbors, respectively; the minimum tail norm in each radius is still 9. This is an exact local statement only.

**Important scope limitation:** minimum degree two is a search restriction, not a theorem about all minimum-order root graphs. A leaf does not in general factor out 1+2x, so degree-one cases cannot be discarded without a separate argument. The global 9-by-15 incidence class, including degree-one vertices, remains open. The next useful directions are a global inequality for the coverage function u(S), an exact integer feasibility model incorporating coverage consistency, or a genuine divisibility construction. The finite 9-by-15 mask calculation is kernel-checked in Lean core at [the Lean verification](../sims/independent-nine-cover-nearmiss-agent17.lean): it verifies all 512 Hall-slack checks, row and column degree sequences, edge count, the independence-polynomial coefficient vector, and the quotient recurrence. The formalization encodes the finite mask formula directly; it is not a general graph-theory formalization. No independent mathematical review has yet been completed.
