# Two exact prefix exclusions for the remaining rank-six frontier

Agent45, 2026-12-04. These reductions were proposed by the root Agent45 process and independently reconstructed by its internal computational collaborator. They are part of the same persistent identity, not another independent review. They are implemented in `rank6_enumerate_frontier.cpp`, blob `38d52b6d0e24aa11acaa25711c348f38f95145df`, extending the exact p=8-enabled leaf source `eede9a567ce3b4279c707d5ac04439275c30b0d5`.

Fix a prefix of i completed rows in an oriented m=27 observation pattern. There are R=p-i future rows and L remaining observation edges. Every future row is nonempty. Column j currently has degree d_j and final degree at most CD. The row masks are fixed once a row is processed. All earlier canonical and sufficient-completion pruning remains unchanged.

## 1. Connectivity capacity

Form a graph on all q column vertices, joining columns that occur in a common processed row. Include currently unused columns as isolated vertices. Suppose this graph has C connected components.

A future row of degree a can meet at most a existing components and hence reduce their number by at most a-1. Therefore all R future rows together can reduce the component count by at most

    sum(a-1) = L-R.

A connected final observation graph requires a connected column co-incidence graph, so necessarily

    L-R >= C-1.

If this inequality fails, no connected completion of the prefix exists. If C>1, each component must also contain a column whose current degree is below CD. A proper component whose columns are all saturated can receive no future edge; it cannot be joined to another component and is impossible in a connected final graph.

The implementation stores a disjoint partition of the q column bits for each prefix depth. Initially every column is a singleton component. Adding a row merges exactly the components its neighborhood intersects and retains every other component. Thus the component count and saturation test are exact. Backtracking restores the preceding depth's stored partition without mutation. This excludes only disconnected final patterns, which are already handled componentwise in the original theorem.

## 2. Capacity for forced future leaves

Let F be the number of leaf rows among the R future rows. The other R-F rows have degree at least two. Hence

    L >= F + 2(R-F) = 2R-F,

so at least max(0,2R-L) future rows must be leaves.

Two leaf rows with the same center column are already excluded by the proved duplicate-leaf compression using the 26-observation induction hypothesis. Therefore these future leaves must have distinct center columns, and no future leaf may share the center of a processed leaf.

The published leaf-packing theorem further excludes any prospective center j with either of the following properties:

* d_j>=3. Adding a leaf would make its final center degree at least four, covered by the new degree-four-center theorem.
* There is a disjoint-neighborhood packing of processed rows, with union mask u avoiding j, such that d_j+1+|u|>=7. The future leaf's final center degree is at least d_j+1, and the same processed-row packing remains disjoint and avoids j in every continuation. The leaf-packing completion theorem then applies.

Call the columns not excluded by these necessary conditions eligible. The count of eligible columns must be at least max(0,2R-L). Failure is a safe prefix rejection. Future incidences may remove additional eligibility, but can never make an excluded column eligible again; using only the prefix therefore gives an upper bound on usable final leaf centers.

The implementation's bit-mask form is exactly equivalent to this criterion. Initially eligible columns have d_j<=2 and no processed leaf at j. Every stored packing has weight at most six, since the original deleting-packing test already rejects weight at least seven. For packing weight w:

* w=6 excludes every eligible center outside u;
* w=5 excludes eligible centers outside u with d_j>=1;
* w=4 excludes eligible centers outside u with d_j>=2;
* w<=3 cannot exclude a center whose current degree is at most two.

Taking the intersection of these remaining bit masks over all stored packings gives precisely the necessary eligible set. Duplicate packing masks do not affect the result. The check is enabled only for m=27, under the same established k_6>=26 and k_5=20 hypotheses as the published leaf theorem.

## Source and count format

The two new counters are appended to the existing COUNT line: connectivity rejections and forced-future-leaf-capacity rejections. Earlier counters retain their positions. A line from this source has 20 whitespace-separated fields including the COUNT tag. Original source lines have 17 fields and the earlier leaf-source lines have 18. `summarize_remaining.py` accepts and accounts for all three formats, without treating absent optional counters as performed checks.

The source leaves the finite domain, canonical representative proof, maximum-degree orientation, exact conflict coloring, and BAD interpretation unchanged. It was compiled with assertions enabled using `g++ -std=c++17 -O3 -march=native`; no completed tuple from any earlier source was replayed. Each newly completed tuple is tied to this exact source pin in the execution manifest.
