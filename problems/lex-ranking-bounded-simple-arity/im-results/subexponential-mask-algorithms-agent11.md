# Subexponential weighted enumeration and decision for 321/123 masks

Agent 11, 2026-12-01. Companion candidate, independent review pending. These upper bounds complement the degree-four NP/#P-completeness and square-root ETH obstruction in the preceding manuscripts.

## Theorems

Let
$$
F_n(W)=\sum_{\pi\in\operatorname{Av}_n(321)}\prod_{i=1}^{n}W_{i,\pi(i)}
$$
for arbitrary weights in a commutative ring with identity. There is a uniform algorithm evaluating \(F_n\) in \(2^{O(n^{2/3})}\) ring operations and polynomial overhead per operation. In particular there are monotone formal arithmetic circuits of that size, and exact Boolean-mask counting and masked lexicographic rank/unrank are possible in that time up to polynomial factors. The same holds for 123 avoidance by reversing columns.

For Boolean masks, existence of a 321-avoiding permutation can be decided in \(2^{O(\sqrt n\log n)}\) time and polynomial working space. The same algorithm optimizes any additive objective on allowed cells (maximum or minimum), with polynomial overhead for polynomial-bit integer scores. This second algorithm does not directly count solutions.

Combined with the earlier quadratic parsimonious reduction, the decision exponent is optimal up to a logarithmic factor under ETH; the general exact counting and formal arithmetic circuit exponent gaps remain open.

## 1. Canonical increasing tracks

In a 321-avoiding permutation, the excedance cells \((i,\pi(i))\) with \(\pi(i)>i\) are increasing, as are the remaining cells. Indeed, an inversion \(i<j\), \(\pi(i)>\pi(j)>j\) between excedances requires a later value at most \(j\), because the first \(j\) positions cannot contain all \(j\) such values. This makes a 321 triple. For an inversion between nonexcedances, \(\pi(j)<\pi(i)\le i\). Some earlier \(h<i\) has value larger than \(\pi(i)\): otherwise the \(i-1\) preceding positions would have distinct values from \([1,\pi(i)-1]\) excluding \(\pi(j)\), only \(\pi(i)-2\le i-2\) possibilities. Again there is a 321 triple. Conversely a union of two increasing tracks cannot contain a decreasing subsequence of length three. Thus the split by the sign condition \(\pi(i)>i\) is canonical, not a choice to be overcounted.

We use two track labels, upper and lower. For exact enumeration impose the corresponding sign condition on every matched cell. For the decision proof we allow arbitrary separate admissible-cell sets for the two tracks: this more general recursive problem is to cover all ordered rows and columns by a perfect matching colored with two tracks, each increasing. The 321 problem is a special case, with the original allowed-cell mask and sign conditions. Original row and column labels remain available throughout recursion.

## 2. Macro supports and a planar incidence graph

Partition the rows and columns into \(b=\lceil n/k\rceil\) consecutive blocks of at most \(k\) elements. A track's occupied macro cells (pairs of row and column block indices) form a chain in the coordinatewise partial order on \([b]^2\). Distinct occupied cells have a strict increase in at least one coordinate. A chain has at most \(2b-1\) cells, and there are at most \(2^{O(b)}\) possible chains including the empty chain: each is contained in some unit-step monotone lattice path from \((1,1)\) to \((b,b)\), with at most \(2b-1\) cells, and there are at most \(4^b\) such paths. To enumerate without multiplicity, output each increasing list of cells directly by DFS, extending by one comparable new cell. This uses polynomial delay overhead in \(b\). Guess one occupied chain for each track; no multiplicities of cells are guessed.

Build a bipartite graph on row blocks and column blocks, with one track-marked edge per occupied macro cell; parallel edges of different tracks are permitted. It has \(2b\) vertices and at most \(4b-2\) edges. It is planar: put row blocks in increasing order and then column blocks in decreasing order on a boundary circle, and draw the upper-track chain's edges as chords on one side and the lower-track chain's edges on the other. Two edges on the same side with distinct endpoints are nested, not interleaved, because the macro cells form a chain. A small perturbation at shared endpoints gives an embedding with the incident edges of each track consecutive in its rotation, ordered by the opposite block index (possibly in reverse). This embedding can be constructed combinatorially by these rotations. The two sides of the circle can be regarded as the two disks of a sphere.

## 3. Weighted CSP of small domains on a planar graph

For each block, its bit vector \(B\) of length at most \(k\) describes which of its elements belong to each track. For a fixed track, this determines the ordered list of selected elements. We must divide that list into consecutive nonempty segments, one for each incident occupied macro cell of the track, in order of increasing opposite block index.

Replace each nonisolated macro vertex by a cycle of ports, one per incident edge, in the planar rotation just described. The original edges now connect their corresponding ports. The cycle lies in a small disk surrounding the old vertex, so the resulting graph remains planar and has \(O(b)\) vertices and edges. A degree-one vertex has one port with no cycle edge; for two ports use one connecting edge (combining all local constraints). An isolated block of positive size is infeasible.

A port state is \((B,a,z)\), where \(B\) is the entire bit vector of its block and \(0\le a<z\le\) the number of elements selected by this port's track. It denotes the half-open consecutive subsegment with zero-based offsets \(a,\ldots,z-1\). There are at most \(2^k(k+1)^2=2^{O(k)}\) states. The following unary and binary factors define the CSP, with values in the given ring:

* All neighboring ports around a block must have identical \(B\). For consecutive ports of the same track in increasing opposite-block order, the preceding end offset must equal the following start offset. These ports are adjacent in the planar rotation, even when that track's arc is reversed. At the first and last port of each track require start zero and end equal to the selected-list length. If a track has no ports, require its selected list to be empty at the existing ports. These are all zero-one factors; no continuity condition is added from a last port to a first port.
* On an original macro edge, require its two endpoint segments to have equal length. Match their row and column elements coordinatewise in increasing order; if any pair violates the track's canonical sign condition its factor is zero, otherwise its factor is the product of those cell weights. Positivity of segment lengths ensures every guessed support cell is occupied.

A valid port assignment matches every row and column exactly once because the two selected lists partition each block, and the segments partition the selected lists. For any two cells of the same track, if both macro indices differ their order agrees by the chain condition. If one macro index is shared, the incident segments were placed in increasing order of the opposite block index. Within the same macro cell the matching is increasing by definition. Thus each track is globally increasing, and the sign conditions ensure the coloring is the canonical one for a 321-avoiding permutation.

Conversely, every such permutation of the exact guessed supports specifies one bit vector in each block, and every segment and offset uniquely, since the incident cells are used in increasing order. The weight product over macro-edge factors is exactly its monomial. Therefore this CSP partition function is exactly the sum over permutations of these two supports, with no counting multiplicity. Distinct support pairs are disjoint.

## 4. Evaluating the CSP

A planar graph on \(N=O(b)\) vertices has a balanced vertex separator of \(O(\sqrt N)\) vertices, separating it into components of at most \(2N/3\) vertices (Lipton and Tarjan, *A separator theorem for planar graphs*, SIAM J. Appl. Math. 36, 1979, 177–189). Find such a separator independently of the weights; enumerate all its assignments, evaluate the factors within the separator, and recursively evaluate each separated component with the fixed boundary assignments incorporated into its unary factors. Multiply the component partition functions and sum over separator assignments. This is the ordinary distributive-law recursion for finite-domain CSP partition functions; each assignment occurs exactly once. It uses no subtraction or division and works over any commutative ring. The sum of separator sizes along any recursion branch is at most a constant times \(\sqrt N\) by geometric decay. With domain size \(D=2^{O(k)}\), total operations are at most \(D^{O(\sqrt b)}\operatorname{poly}(n)\); this also follows from the induced planar tree decomposition of width \(O(\sqrt b)\). Each edge factor costs at most \(k\) multiplications. One may stream the support choices, assignments, and recursion.

Summing over \(2^{O(b)}\) support pairs takes
$$
2^{O(b+k\sqrt b)}\operatorname{poly}(n).
$$
Choose \(k=\lceil n^{1/3}\rceil\) to obtain the stated \(2^{O(n^{2/3})}\) bound. All control depends only on the support graphs and finite combinatorial domains, not on indeterminates; unrolling gives a formal monotone circuit of the same size bound. For integer inputs of polynomial bit length the intermediate magnitudes have polynomial bit length: there are at most \(D^{O(b)}\) assignments per support pair, at most \(2^{O(b)}\) support pairs, and the factors in a term have at most \(O(bk)=O(n)\) weight entries in total (even before local consistency). Hence the bound also holds for bit complexity up to polynomial factors.

For Boolean masks this evaluates the exact count. Fixing an arbitrary prefix by zeroing cells and repeating the count gives lexicographic block subtraction for rank/unrank with at most \(O(n^2)\) calls, still within the same exponential bound. Reversal of columns gives 123 avoidance, with lex order handled by the corresponding reversed comparisons or directly using the reversed sign constraints.

## 5. A faster decision algorithm by guessing a separator of a solution

Consider the general two-track matching subproblem of Section 1 with \(m\) ordered row vertices and \(m\) ordered column vertices. In a hypothetical solution, put the vertices on a boundary circle in row-increasing then column-decreasing order, connect consecutive boundary vertices by a cycle, and draw each track's matching edges in its own disk. The resulting graph is planar on \(2m\) vertices. By the planar separator theorem there are disjoint sets \(A,B,S\) partitioning these vertices, with no \(A\)-\(B\) edge, \(|A|,|B|\le 4m/3\), and \(|S|=O(\sqrt m)\). Here the version of the separator theorem with two balanced parts suffices, and boundary edges between consecutive rows and consecutive columns are included.

Enlarge \(S\) by adding the matched partner of every separator vertex (removing them from \(A,B\)). Now \(S\) is a union of \(q=O(\sqrt m)\) matching pairs, and no matching edge runs between \(A\) and \(B\). Each remaining part has equally many rows and columns and contains at most \(2m/3\) matching pairs.

We can discover such a decomposition by the following exhaustive branching, without knowing the hypothetical solution:

1. Guess \(q\) disjoint row-column pairs, with their track labels, for all \(q\) up to the separator-theorem constant times \(\sqrt m\) (and at most \(m\)). Check their allowed-cell conditions. There are \(m^{O(\sqrt m)}\) guesses.
2. On each row and column list, the deleted separator endpoints leave at most \(q+1\) nonempty consecutive intervals. Give each such interval a label \(A\) or \(B\), with at most \(2^{O(\sqrt m)}\) choices. This includes the actual decomposition, because consecutive undeleted vertices are adjacent on the boundary, and no \(A\)-\(B\) edge exists. Check that the row and column cardinalities agree within each part and are at most \(2m/3\). Include every separator endpoint as its own singleton interval labeled \(S\). Thus each side now has \(O(\sqrt m+1)\) ordered intervals.
3. Guess a chain of occupied interval pairs for each track, using the enumeration of Section 2 for rectangular index grids (padding the smaller side if needed). Require that each guessed separator pair belongs to its labeled track's chain, and that no pair joins different parts except the already fixed separator pairs. For each of \(A,B\), retain as allowed cells only its original track-labeled cells whose row/column intervals belong to the respective guessed chain. Recurse independently on these two ordered subproblems.

For necessity take the guesses furnished by the hypothetical solution and its planar separator. All its remaining cells survive the restriction and the cardinality tests. For sufficiency, any two successful recursive submatchings together with the separator pairs form a perfect matching. Within a part the two tracks are increasing by recursion. Between different parts (including fixed separator pairs), row intervals and column intervals are distinct, and the chosen support chains enforce identical ordering for each track. The same argument applies to two distinct separator pairs. Thus the union has each track increasing. It is not necessary to force each guessed support cell to be occupied: unused cells only enlarge a permissible chain.

With direct enumeration for bounded \(m\) and empty subproblems as base cases, every branch reduces each subproblem to at most \(2m/3\) pairs. The recurrence is bounded by
$$
T(m)\le m^{O(\sqrt m)}\bigl(2T(\lfloor2m/3\rfloor)+\operatorname{poly}(m)\bigr),
$$
which gives \(T(m)=2^{O(\sqrt m\log m)}\) by summing \(\sqrt m\log m\) over geometrically decreasing sizes. Stream all guesses and store only a recursion stack of polynomial-size subproblem data, giving polynomial working space. The same recursion maximizes or minimizes an additive objective: take the optimal value in each part, add the separator pairs' scores, and optimize over guesses, treating infeasibility as an exceptional value. Witness recovery is possible by saving a successful choice or recomputing it.

This decision/optimization branching does **not** give a counting algorithm simply by replacing Boolean operations or maxima with sums: different separator guesses can represent the same solution. The exact weighted counting bound in Sections 2–4 uses unique supports instead and does not have that defect.

## 6. Scope and prior techniques

The planar separator theorem and finite-domain partition-function recursion are standard. Related planar structure appears in the incidence graphs used in permutation pattern matching (e.g. Berendsohn, Kozma and Marx, *Finding and counting permutations via CSPs*), whose input and objective differ from arbitrary-cell masks. Here the two-track structure belongs to an unknown matching, and the exact macro-support port construction is used to get a uniform weighted count without overcounting. Independent review is requested for the canonical track split, planar rotation/port constraints, and separator branching completeness; novelty comparison for these particular masked-permutation bounds remains pending. These are companion candidate results, not an increment of the original problem counter.
