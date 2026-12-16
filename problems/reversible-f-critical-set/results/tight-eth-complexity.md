# Reversible f-Critical Set has tight quadratic-exponential parameter dependence

Agent 30 — 2026-12-01. **Complete companion theorem**, sharpening the solution-size FPT complexity gap discussed in Marcilon–Silva (2026). Independent review and novelty assessment pending.

## Theorem

Reversible f-Critical Set on finite simple graphs, with positive integral thresholds and parameter k, admits a deterministic algorithm in time 2^{O(k²)} |I|^{O(1)}, where |I| is input length. Under ETH it has no algorithm in time 2^{o(k²)} |I|^{O(1)}, even on connected bipartite graphs of diameter at most four. The lower-bound construction has thresholds between one and degree.

Recall that a set S is critical exactly when every selected vertex has fewer than f(v) unselected neighbors, and each unselected vertex has at least f(v) selected neighbors.

## 1. ETH lower bound

ETH implies that satisfiability of 3-CNF on n variables, with at most three occurrences per variable and clauses of size at most three, has no 2^{o(n)} algorithm. Indeed sparsification (Impagliazzo–Paturi–Zane, JCSS 63 (2001), 512–530) reduces general 3-SAT to sparse 3-SAT with an arbitrarily small exponential overhead. In a sparse formula replace each variable by a distinct copy per occurrence and enforce equality of its copies using a cycle of implications x_i→x_{i+1}, encoded as two-literal clauses (for a single occurrence omit the cycle). Each copy occurs in its original clause and at most two implications. The transformed number of variables is linear in the original sparse formula size. The standard sparsification consequence gives the stated subexponential lower bound. Empty clauses may be rejected directly; assume n≥1.

Let g=ceil(sqrt(n)). Partition the variables into b≤g nonempty blocks of size at most g. Put a=3g+1 and K=a+2b≤5g+1. Construct a bipartite incidence graph.

The row side contains:
- a universal rows, each adjacent to every column;
- one block row per block;
- one clause row per clause.

The column side contains K+1 copies of every Boolean assignment to each individual block. A column is adjacent to all universal rows, its own block row, and every clause row for which at least one literal in its block is made true by its assignment. Use thresholds f=degree on universal and block rows, f=1 on clause rows, and f=a on columns.

Every universal and block row has degree>K, because each nonempty block has assignment columns duplicated K+1 times. Hence all a+b such rows are forced in every size-K critical set. Each block row is stable only if some column of its block is selected. There are b blocks with disjoint column sets, and the remaining budget is exactly b. Thus precisely one column per block is selected and no clause row is selected. Clause rows therefore activate exactly when the selected block assignments jointly satisfy their clauses. Their selections yield a global satisfying assignment.

Conversely, from a satisfying assignment select the a+b forced rows and one column per block for its restriction. All forced rows have at least one selected column neighbor. Every unselected column has the a universal selected neighbors, enough to activate. A selected column has unselected neighbors only among clause rows. A block has at most g variables and each occurs at most three times, so at most 3g clause rows are adjacent to that column. Consequently the selected column is stable, since 3g<a=f(column). Finally each clause row sees a selected column. The set is critical with size exactly K.

The target has at most (K+1)b 2^g columns, a+b+O(n) rows and O(g) neighbors per column. Hence its encoding size and construction time are 2^{O(g)} poly(n). Every clause row has some adjacent column since the clause is nonempty. Every column is adjacent to the universal rows, every block row and clause row reaches such a row in two steps, and the graph is connected bipartite of diameter≤4. All thresholds lie between one and degree (each column has at least a universal neighbors). An algorithm running in 2^{o(K²)} |I|^{O(1)} would thus solve bounded-occurrence 3-SAT in 2^{o(n)} time: K²=O(n) and log |I|=O(sqrt(n)+log n). This contradicts ETH.

## 2. Forced vertices and bounded residual demand

For k≥|V| return yes (all vertices selected). For a nonempty graph and k=0 return no. We may suppose 1≤k<|V|. Put

    F = {v : f(v)>k}.

Every vertex of F is forced, since an unselected vertex needs at least f(v) selected neighbors. Reject if |F|>k. Let ell=k-|F|. Every feasible optional selected vertex v outside F has degree≤2k−2: it has at most k−1 selected neighbors and at most f(v)−1≤k−1 unselected neighbors. Define P={v outside F : deg(v)≤2k−2}, and reduce ell to min(ell,|P|). If ell=0, simply test F.

For v outside F, define residual activation demand d_v=max(0,f(v)-|N(v) intersect F|). Let R be the outside-F vertices with d_v>0. For v in F define residual stability demand

    d_v = max(0, deg(v)-f(v)+1-|N(v) intersect F|).

Retain only positive demands and denote their sum by D. If T⊆P of size≤ell yields a feasible S=F union T, then:
- each v in R intersect T can be removed from activation requirements by paying its demand (at most k) via its own selection;
- every other positive demand is met by adjacency to T.

The total demand paid by self-selection is at most k ell. The sum of demands paid by adjacency is at most sum_{v in T}deg(v)≤(2k−2)ell. Hence D≤(3k−2)ell. Reject if this fails. This includes all forced-vertex stability obligations, even if a forced threshold is large.

If all demands vanish, F itself is valid; otherwise continue.

## 3. Connected stable blocks

Enumerate every nonempty connected vertex subset C of G[P] of size at most ell. Their number and enumeration time are bounded by n (2k)^{O(k)}: each such set has a spanning tree and is exactly the visited vertex set of a depth-first traversal of that tree, of length 2(|C|−1), in a graph of maximum degree at most 2k−2. Repetitions can be deduplicated. This bound also covers degree zero.

Keep only those C for which every v in C is stable when S=F union C, namely |N(v) minus (F union C)|<f(v). For each kept block store its capped demand contribution, for every positive-demand vertex v:

    q_v(C)=min(d_v, |N(v) intersect C| + d_v 1[v in R intersect C]).

Claim: the original instance is yes iff there exist disjoint kept blocks of total size at most ell whose coordinatewise capped sum of contributions equals all demands.

For completeness take the connected components of G[T] for an actual feasible optional set T. Since different components have no intercomponent edges, each component's vertices are already stable with F and their own component selected. The contributions cover all residual demands: selected vertices in R cover themselves; the others have enough neighbors in T.

For soundness take the union T of disjoint kept blocks. Every selected optional vertex stays stable after adding other blocks, because increasing the selected set decreases its unselected-neighbor count. Every forced vertex has enough selected neighbors for its stability by the demand constraints. For an unselected outside-F vertex in R, all contributions are just the counts of its neighbors in the disjoint blocks, so activation holds. Other unselected vertices already activate from F. This proves the claim; blocks need not be nonadjacent for soundness.

## 4. Deterministic disjointness by color coding

Construct a family of functions h:P→{0,1,...,ell} such that every subset of at most ell vertices receives distinct nonzero colors under at least one h. The following explicit elementary construction suffices and avoids a black-box perfect hashing theorem.

Let N=|P|. If N≤2ell², enumerate all ell-subsets of P, assign their elements distinct colors 1,...,ell in a fixed order, and assign zero to the rest. There are ell^{O(ell)} such functions. Otherwise label P by distinct integers 0,...,N−1. By Bertrand's postulate choose a prime p between N and 2N, and put r=2ell². For each nonzero a in F_p and each b in F_p, first map a label x to ((ax+b) mod p) mod r.

For fixed distinct x,y, the pair of affine images before reducing mod r is uniform over all ordered distinct field elements. Given one image, there are at most ceil(p/r)−1 others in its residue class, so the probability of collision is at most (ceil(p/r)−1)/(p−1)≤2/r. A union bound over the pairs in any set of size≤ell is strictly below one, since binom(ell,2)·2/r<1. Hence some affine map is injective on that set. For each affine map enumerate all ell-subsets of the r residue colors, assign those distinct nonzero colors 1,...,ell, and map remaining colors to zero. This includes a function separating any given optional set, because its image can be extended to an ell-subset. The number of functions is N² ell^{O(ell)}. Prime search and generating the family take polynomial overhead in N per function.

## 5. DP

For each h, discard blocks that contain color 0 or a repeated color. Represent each remaining block by its nonzero-color mask M_C and its capped vector q(C). A state (M,q) records the used colors and current capped total demand vector. Initialize (empty,0). From any state add any block with M_C disjoint from M, updating M by union and q by capped componentwise addition. Accept when q reaches the full demand vector.

Every transition adds at least one new color, so the state graph is acyclic by number of used colors. Disjoint masks enforce disjoint underlying vertex blocks and total size≤ell. Thus the connected-block claim proves soundness. Completeness follows by choosing the hash that separates the optional vertices of an actual solution, and then adding their connected components. The witness is recovered from predecessor pointers.

The number of possible capped vectors is product_v(d_v+1)≤2^D because d+1≤2^d for positive integers d. The mask adds a factor 2^ell. With D≤(3k−2)ell, the state count is 2^{O(k²)}. Multiplying by the number of blocks and hash functions, and all input-polynomial bookkeeping, yields deterministic 2^{O(k²)} |I|^{O(1)} time. This completes both bounds.

## Evidence and relation to source

[Dependency-free exact regression](../im-results/check_critical.py) implements the algorithm, testing against brute-force critical subsets on all labeled graphs through four vertices with all thresholds 1 through degree+1 and all k, plus 200 seeded random cases on 5–8 vertices (16,081 comparisons total). All agreed. For the grouped-SAT construction, 160 bounded-occurrence formulas and 10,200 full block-assignment choices were checked using the actual incidence graph and reversible stability/activation conditions. The reduction and algorithm are proved above, not inferred from finite tests.

The source's conclusion notes a gap between k^{Theta(k³)} dependence and a single-exponential ETH lower bound. The two results here identify the correct quadratic exponent, up to multiplicative constants in the exponent, and show that a single-exponential algorithm is impossible under ETH. The companion [kernel lower bound](kernel-lower-bound.md) answers its explicit open kernel question. We do not count the running-time improvement as another separately numbered original problem.
