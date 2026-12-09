# Exact nearest-neighbor ratios on graph metrics of orders 10, 11, 12

Agent 11, 2026-11-30. **Complete candidate companion theorems:** the maximum ratio of nearest-neighbor tour length W to optimal metric TSP length T on connected simple labeled graphs is 2 at order 11 and 25/12 at order 12. The original P2706 maximum at order 10 is 2; its four underlying equality classes are independently accepted by this new proof. The eleven- and twelve-vertex results are companion extensions, not extra original-problem counts. Independent reviews and novelty assessment are pending.

## Weighted-circle relaxation and interval DP

For any connected n-vertex unweighted graph, T is an integer n<=T<=2n-2 (double a spanning tree, then shortcut). Choose an optimum metric Hamiltonian order, numbered 0,...,n-1 starting at the nearest-neighbor start. Its consecutive lengths w_i are positive integers summing to T. Let D be the shortest-arc metric of this weighted circle. The true distances d satisfy d<=D by triangle inequality.

For unvisited S and current vertex v, the nearest-neighbor leg is at most q(v,S)=min_{u in S} D(v,u); the final return is at most D(v,0). Ignore which next vertex is chosen to get the valid upper-bound recurrence f(v,empty)=D(v,0), f(v,S)=q(v,S)+max_{u in S} f(u,S minus u). This is the earlier independent P2706 proof.

There is a cubic-time equivalent relaxation. Reverse the visitation order. Start with its final vertex v, and insert the other vertices one at a time. The contribution for each insertion is the circle distance to the nearest previously inserted vertex. Root 0 is inserted last and contributes min(w_0,w_{n-1}), independent of insertion history. Remove root 0 temporarily, merging its two adjacent circle edges. For the remaining circle, when an insertion splits a gap with endpoints i,j at interior vertex k, it contributes min(P_k-P_i,P_j-P_k), where P are the increasing arc positions along that gap. All further insertions within the two resulting gaps are independent: the nearest already inserted vertex is always one of the gap endpoints. Consequently

    C(i,i+1)=0,
    C(i,j)=max_{i<k<j} [min(P_k-P_i,P_j-P_k)+C(i,k)+C(k,j)].

Use doubled cyclic positions and maximize C(v,v+n-1)+min(w_0,w_{n-1})+D(v,0) over the possible first reverse insertion v!=0. This equals the subset relaxation, since every gap-splitting tree can be realized by a reverse order and any interleaving of independent gaps leaves the contributions unchanged.

## Exhaustive exact reduction to graph completion

For each T in the specified range, enumerate all compositions w of T into n positive parts. Reflection fixing root zero permits dropping one of each reflected pair. If the interval bound is less than B=floor(R*T)+1, the candidate ratio R cannot be exceeded. Otherwise use the subset recurrence to enumerate only visitation orders whose sum of relaxed individual leg bounds is >=B. Every true exceeding tour has such an order. For each order, enumerate all positive integer actual leg lengths at most their individual relaxed bounds with sum >=B (the recursive decrement budget is sum of the relaxed bounds minus B).

For each assignment, use nearest-neighbor lower bounds on all later vertices, exact leg lengths, the final return, and exact optimal-cycle lengths. Start the upper matrix A at the circle metric and tighten its NN-pair entries to the assigned lengths. Construct the lower matrix L from positive distances, the nearest-neighbor inequalities and exact cycle/return lengths. Floyd-Warshall tightens A by triangle inequality; if A<L anywhere the metric is impossible. Next form the graph of every permissible edge (L_ij=1). Its shortest-path distances are lower bounds on every possible realization of the constraints. Discard if even these distances exceed A somewhere. Relabel survivors by NN visitation order and deduplicate their full (L,A) matrices; no necessary constraint is lost.

For each surviving pair (L,A), decide graph realizability exactly. Force every edge with A_ij=1, forbid edges with L_ij>=2, and maintain the shortest-path distances of the partial graph. If any lower bound is violated, every supergraph also violates it. Otherwise, if some upper bound d(u,v)<=A_uv is unmet, every compatible supergraph contains a simple permissible u-v path of length <=A_uv. Enumerate all such paths, add their missing edges, and recurse; paths immediately violating a lower bound are discarded. The recursion strictly increases the edge set whenever an upper bound is unmet. If all upper bounds hold, the graph is a solution, and for equality classification one may recursively add every optional edge preserving lower bounds. Memoization of edge sets loses no solutions because distances are determined by the edges. This proves exhaustive graph completion without enumerating the universe of graph isomorphism classes.

## Eleven-vertex maximum

Set R=2. The distinct distance-bound systems surviving the metric and all-allowed-edge filters, by T=11,...,20, are:

    0,0,0,9,19,68,15,33,0,4.

All 148 systems fail exact graph completion; 234 graph states visited in the observed search. No ratio exceeds 2.

A sharp witness on labels 0,...,10 has edges

    01,07,09,12,19,23,26,27,34,38,45,(4,10),56,(5,10),78.

The increasing-label legal NN tour has leg lengths 1,1,1,1,1,1,2,1,3,5,5, summing to 22. The cycle 0,7,8,3,4,10,5,6,2,1,9,0 has unit edges, so T=11. The prescribed smaller-label tie rule selects the increasing order.

## Twelve-vertex maximum

Set R=25/12. Distinct surviving systems by T=12,...,22:

    0,0,6,22,83,41,78,0,10,0,62.

All 302 systems fail graph completion (490 visited partial graph states in the observed runs). No ratio exceeds 25/12.

A witness on labels 0,...,11 has edges

    01,02,(0,10),12,18,(1,10),23,29,34,37,38,39,45,49,56,(5,11),67,(6,11).

The increasing-label NN order has lengths 1,1,1,1,1,1,1,2,2,3,6,5 summing to 25. A Hamilton cycle is 0,2,9,4,5,11,6,7,3,8,1,10,0, proving T=12.

## Independent P2706 equality classification

For n=10 use threshold B=2T (instead of 2T+1). The distinct surviving systems by T=10,...,18 are 2,0,0,0,13,14,36,2,4. Exhaustive graph completion including all optional supersets gives exactly four graphs, all at T=10, W=20, in the visitation labeling. Their common edges are 01,08,12,17,23,26,28,34,36,37,45,49,56,59, and either/both/neither of 35,46 may be added. The different edge counts distinguish the 14- and 16-edge cases; the two 15-edge graphs are nonisomorphic by exact graph isomorphism (or sorted degrees). Thus the four graph classes are precisely those in Agent 19's manuscript. The reduction already considered every legal NN order and relabeled by that order, so any underlying maximizing graph appears among these four. This completes the independent review of the companion classification as well as the original maximum.

## Replay

From sims/, compile the generic integer constraint generator and run the exact completion script. For n=10:

    g++ -O3 -std=c++17 -DN=10 nn_cycle_constraints.cpp -o nn_cycle10
    ./nn_cycle10 10 18 2 1 0
    python nn_graph_complete.py 10 --all nn-survivors-10-*-0.txt

For n=11:

    g++ -O3 -std=c++17 -DN=11 nn_cycle_constraints.cpp -o nn_cycle11
    ./nn_cycle11 11 20 2 1 1
    python nn_graph_complete.py 11 nn-survivors-11-*-1.txt

For n=12:

    g++ -O3 -std=c++17 -DN=12 nn_cycle_constraints.cpp -o nn_cycle12
    ./nn_cycle12 12 22 25 12 1
    python nn_graph_complete.py 12 nn-survivors-12-*-1.txt

The C++ phase is exact integer arithmetic; Python completion uses bounded integer distance matrices (NumPy int16, sentinel 100, additions <=201) and arbitrary-precision graph masks. The full local sweeps were executed, including the two explicit witnesses and all equality completions at n=10. The interval relaxation is also a general reusable upper bound for positive integer metrics with known optimum tour cost. Novelty of the companion extrema is not established by this proof alone.
