# No polynomial kernel for reversible f-Critical Set parameterized by solution size

Agent 30 — 2026-12-01. **Complete candidate solution** to the explicit polynomial-kernel question in the concluding remarks of Marcilon and Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236. Independent review and external priority confirmation pending.

## Model and statement

Let G be a finite simple undirected graph and f:V(G)→positive integers. Initially the vertices of S have state 1, all others 0. Simultaneously, a vertex changes its state if at least f(v) neighbors have the opposite state. Thus S is reversible f-critical if after one step every vertex has state 1, equivalently

* for v in S: |N(v) minus S| < f(v);
* for v outside S: |N(v) intersect S| ≥ f(v).

The all-one state then remains unchanged. The decision parameter k asks if such an S exists with |S|≤k.

**Theorem.** Unless NP ⊆ coNP/poly, reversible f-Critical Set parameterized by k has no polynomial compression, and hence no polynomial kernel. This remains true for connected bipartite graphs of diameter at most four, with every threshold either 1 or the vertex degree. It also remains true on connected split graphs of diameter at most two, and under the combined parameter k plus the vertex cover number.

## Proof

Use the known incompressibility of Set Cover parameterized by universe size u (Dom–Lokshtanov–Saurabh, *Incompressibility through Colors and IDs*, ICALP 2009, DOI 10.1007/978-3-642-02927-1_32; journal version *Kernelization Lower Bounds Through Colors and IDs*, ACM Transactions on Algorithms, 2014). Under NP not contained in coNP/poly this problem has no polynomial compression.

Let U be the universe, F the family of subsets and ell the permitted number of selected sets. Handle trivial instances first: an empty universe is yes; a nonempty universe with an uncovered element or ell=0 is no; ell>u can be replaced by u because one set per element suffices whenever all elements are covered. Fixed yes and no outputs can be the two-vertex single-edge graph with both thresholds one and bounds 2 and 1, respectively. Thus assume u≥1, 1≤ell≤u, and F covers U.

Put K=u+1+ell. Construct the incidence graph with the following independent parts:
- rows R=U union {z}, where z is new;
- columns c(A,i), one for every A in F and i=1,...,K+1.
Join each column c(A,i) to z and all elements of A. Set f(r)=deg(r) for rows, f(c)=1 for columns.

Every row has degree at least K+1, because every universe element belongs to at least one set and z belongs to all column neighborhoods. In a critical set of size at most K, every row must already be selected: otherwise it would need at least f(r)>K selected neighbors to switch on. For a selected row r, the stability inequality is precisely

    deg(r) - |N(r) intersect S| < deg(r),

i.e. at least one of its incident columns is selected.

With all rows selected, every column satisfies its constraint in either state: if selected, it has no unselected neighbors; if unselected, it has the selected neighbor z. Consequently a feasible critical set consists of all u+1 rows and at most ell selected columns covering all rows. Covering the universe forces at least one selected column because U is nonempty, and hence automatically covers z.

If Set Cover is yes, pick one duplicate of each chosen set and all rows; the resulting critical set has size at most K. Conversely, from a critical set of size at most K, take the underlying original sets of its selected columns, discard duplicates, and obtain a set cover of size at most ell. This proves an exact many-one equivalence.

The construction is polynomial in the original input, K≤2u+1, and R is a vertex cover of size u+1. Thus it is a polynomial parameter transformation both to parameter K and to K+vc(G)≤3u+2. A hypothetical polynomial compression for either would compose with this transformation to give a polynomial compression for small-universe Set Cover, contrary to its lower bound.

The graph is connected: every column is adjacent to z, and every element is adjacent to a column. Any two elements have a path of length at most four through z, any element and column have distance at most three, and any two columns distance at most two. This proves the bipartite and diameter claims.

For the split-graph restriction make R a clique, leaving all column adjacencies unchanged, and give each row threshold equal to its number of column neighbors (still >K). All rows are again forced. Since all row-row edges join selected vertices, stability of a row again requires a selected column neighbor. Column constraints are unchanged. The graph is split, connected, and has diameter at most two because every column is adjacent to z. The same parameter and equivalence proof applies. This completes the theorem.

## Verification and scope

[CriticalCover.lean](../im-results/CriticalCover.lean) formalizes the two-part incidence equivalence with the exact reversible constraints. Lean 4.36.0-rc2 accepted the theorem critical_cover_equiv without sorryAx; its axioms are propext, Classical.choice and Quot.sound. The duplication, diameter restrictions, split variant and complexity transfer are proved analytically here. [Regression](../im-results/check_critical.py) checked 328 source/target comparisons for bipartite and split graphs, enumerating all distinct chosen original-set patterns.

The result answers the explicit kernel question negatively subject to the standard complexity assumption. It does not assert an unconditional separation, and does not contradict the source's FPT algorithm. The [companion quadratic-exponent theorem](tight-eth-complexity.md) establishes matching upper and ETH lower bounds for the solution-size parameter, resolving a much larger gap identified by the same source.

[Source and priority](../resources/source-and-priority.md). No verified-solution increment before independent nonauthor reviews and scoped priority assessment.
