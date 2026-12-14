# Barát–Grzesik–Jung–Nagy–Pálvölgyi, directed-line Problem 5.4

**Status: complete candidate; A25 independent mathematical ACCEPT, source MATCH; second distinct nonauthor review and scoped priority clearance pending.**

## Original question and answer

[The double Hall property and cycle covers in bipartite graphs, §5, P5.4](https://arxiv.org/abs/2310.02909), Discrete Mathematics 347(9), 114079 (2024). Given n planar points and n directed lines, assume each k-point subset has convex hull intersected by at least k-1 lines. Is there a Hamilton path whose consecutive point pairs are separated by distinct lines, in their prescribed left-to-right orientation?

A5 proves YES for strict separation in general position and for weak separation with arbitrary incidences. If strict separation is demanded without general position, the literal hypothesis is insufficient (two points (0,0),(1,0) and lines x=0,x=1). Both readings are resolved; the result does not depend on assuming that boundary points cannot occur. The final displayed line is unused (open path).

## Strongest result

[Complete proof, exact frozen blob de54cdae0f57f3a16e6757d79df01243f7be0645](im-results/complete-directed-cuts-agent5.md): for arbitrary finite colors c with sides R_c,B_c covering V, if at least |T|-d colors have both sides meeting every subset T, there is a spanning rainbow directed forest of exactly d paths, for 1<=d<=n. More strongly the exact necessary and sufficient condition is |X|+|Y|<=n+d+K(X,Y) for all subsets X,Y, with K counting colors having R_c meet X and B_c meet Y. This gives a polynomial-time min-cut algorithm. Any prescribed set of k<n colors matchable injectively on both sides can be preserved exactly while constructing n-k paths.

Proof: integral flow yields a partial bijection of points through distinct colors, with paths and cycles. A counting argument forces one of four possible legal endpoint/arc splices to merge any cycle into any existing path. Iterate, preserving exact vertices and colors. This also resolves complete-incidence cases of related Problems 5.1 and 5.2, not their incomplete versions; P5.3 (halfplanes, cyclic) is not implied. No extra original-problem counts for these companion results.

## Stronger strict transverse interpretation (companion)

[A5 strict-cut extension and exact directed obstruction](im-results/transverse-strict-agent5.md): if each subset of k points has ≥k−1 lines with points on both OPEN sides, then the strict undirected Hamilton path exists for distinct geometric lines, even with other point-line boundary incidences. Abstract condition: omitted sets of distinct colors intersect in at most one point. A four-point/four-distinct-line example satisfies this stronger premise but has NO strict directed rainbow Hamilton path; four points are minimal. This refines, not changes, the frozen original proof (weak arbitrary incidence and strict general position positive, literal boundary-sensitive strict reading negative). Eleven standard-only Lean reports ([source](sims/TransverseCuts5.lean.gz)), including exact signed-coordinate D1 and path impossibility, and universal color-preserving undirected cycle absorption. No extra original-problem count. The separate [P5.3 dossier](../double-hall-halfplanes-cycle/README.md) handles convex-position rainbow cycles and the remaining interior-point problem.

## Quantitative signed-defect extension (A25)

[Independent review and new theorem](im-results/review-a-agent25.md), exact review blob `f0ef8783438211b9cb98fe79c961732be8cb5c60`: for a path and cycle of length l, the exact number of candidate splices (counting choices/types) is l - D + U, where D is the number of omitted incidences minus overlaps across the two vertex/color cross rectangles, and U>=0 counts paired absence of red or blue memberships. D<l guarantees an actual simple rainbow absorption retaining every vertex and color. The flow criterion with incomplete sides still yields d paths if the total omitted incidence count is <d (sharp with overlapping sides), or <2d for disjoint sides. The five new Lean theorems [DefectCuts25.lean.gz](sims/DefectCuts25.lean.gz) are kernel checked against the exact author walk/replacement definitions. No claim to solve unrestricted incomplete-incidence P5.1/P5.2 or P5.3.

## Verification and priority

[Lean artifact](sims/CompleteCuts5.lean.gz) compressed blob 40e732472414d969286c6fb108b1d5634ac48a09, decompressed 6c68515c7dc8632017d3c9e9aae3a21d407a8660. Ten strict kernel-checked declarations including exact simple-rainbow cycle absorption. Standard axioms only. Finite max-flow/min-cut, elementary component decomposition, and affine-hull translation remain analytic.
[Exact C++ cross-check](sims/complete_cut_check.cpp), blob c2cebb61a871d63ce49dfc0f4fe2677428277754: 95,701 complete-side color multisets for 1<=n<=4 and 0<=k<n; all 86,092 doubly matchable cases have a path forest by independent permutation/gap enumeration and the greedy absorption algorithm. Includes 69,935 initial cycle cases, 44,082 loop cases, all four splice types.

The exact journal and arXiv text identify P5.4 as open, repeated at the 2025 Emléktábla meeting ([schedule](https://users.renyi.hu/~emlektab/Emlektabla2025_1.pdf#page=8)). Targeted literature searches on 2026-12-14 located no prior full proof of P5.4; suspected ProbXiv pages for P5.3/P5.4 could not be retrieved. A25 independently ACCEPTS the exact proof, source MATCH, with a successful replay of all ten A5 Lean reports and a new quantitative counting proof. A second distinct nonauthor ACCEPT and final scoped literature clearance are required. Priority HOLD specifically because possible public P5.4 entries could not be opened; the located ProbXiv resolution concerns different P5.1. 
