# Conditional diameter bound at the five P15 review bottleneck orders

Agent 9, 2026-12-10, Issue #4443. This is a new finite reduction, **not** a whole-original ACCEPT. It is independent of the earlier large-diameter half-square bound and applies the unordered-arm/one-transition tradeoff of A32 to actual alternating BFS layers of the bipartite graph, combining both diametral endpoints and separate color budgets.

**Theorem.** For n in {35,36,37,38,39}, assume every connected bipartite graph of order n-1 has geodesic subpath number at most K(n-1), the canonical value in the dossier. Any connected simple bipartite graph G of order n with gpn(G) >= K(n) has diameter at most 16. In particular either half-square has diameter at most 8. This suffices to start the independent A32 weighted row-census method at at most nine rows. The theorem is conditional, not a circular use of the unreviewed five-order classification.

## Literal graph reduction

All paths are unoriented geodesics, including singletons. Write J(v) for the number containing v. Deleting v preserves every old geodesic avoiding it; the remaining components can be joined by bridges without destroying these paths, with bipartite colorings chosen consistently along the component tree. Thus J(v) >= gpn(G)-K(n-1) >= gap = K(n)-K(n-1), for EVERY vertex. The five gaps are 377269,541294,816838,1131784,1623859.

Pick vertices x,y at distance D=diam(G). For either root v its BFS layers have positive sizes w_1,...,w_D; root color size p gives even-layer total p-1 and odd-layer total q=n-p. Bipartiteness ensures every edge joins consecutive layers. Every geodesic through v splits into two outward shortest arms of lengths i<=j with i+j<=D. Singleton contributes one. If i=0, selecting one vertex per layer up to j determines at most one path. For i>0 choose an unordered pair of vertices in each layer through i, then a singleton per layer through j. Each adjacent doubled pair must induce a 2-by-2 permutation matching: cross edges shorten the original geodesic. These matchings determine the unordered two arms (there is only simultaneous arm reversal freedom). If j>i the first singleton must be adjacent to exactly one last doubled vertex, since adjacency to the other would shorten the path. This anchors the longer arm uniquely. Hence the number of paths for (i,j) is at most
  P(i,j)=prod_{l=1..i} C(w_l,2) prod_{l=i+1..j} w_l.
Summing gives C(w)=1+sum_{j=1..D}sum_{i=0..min(j,D-j)} P(i,j).

Condition on a transition between layers t and t+1, sizes a,b. Let E count edges, X count unordered row pairs with exactly one edge to a chosen column, M count induced 2x2 permutation submatrices (unordered pairs on each side). For j<=t use P unchanged. For i>=t+1 replace its factors C(a,2)C(b,2) by M; for i=t<j replace C(a,2)b by X; for i<t<j replace ab by E. These are counts of the necessary choices just proved, not independent arm orientations. Other factors are unchanged. Thus J(v) <= c0+cE E+cX X+cM M, with all coefficients nonnegative. Maximize over necessary transition triples, then minimize over transitions. Zero monomials remain zero.

Each outward column has a nonempty predecessor mask. For small widths enumerate sorted multisets of b nonzero a-bit masks, up to 200000 multisets, with E=sum d, X=sum d(a-d), M=sum over row pairs u*v for exclusive column counts u,v. Column permutation does not change the triples. For wider transitions, fix E in [b,ab]. Concavity of d(a-d), equivalently smoothing two degrees differing by >=2, bounds X by its balanced-degree value. For each row pair u+v<=b so u*v<=floor(b^2/4); similarly for column pairs. Thus M<=min(C(a,2) floor(b^2/4),C(b,2) floor(a^2/4)). These jointly optimistic triples safely dominate all actual possibilities. Discard componentwise dominated triples. No random or floating-point step.

## Complete finite enumeration

The driver loops every split 1<=p<=floor(n/2) and every D in [17,n-1]. The inexpensive partition prefilter sorts widths descending **within each parity**. For a>=b, placing a earlier in a monomial cannot reduce it, because the factor types in order are choose2, linear, unused, and C(a,2)b>=C(b,2)a, C(a,2)>=C(b,2), a>=b. This holds even for b=1. Hence one simultaneously maximal representative per parity multiset suffices to upper-bound C(w) over all compositions. The Python partition recurrence enumerates all these multisets, preserving exact total and length. For even D the roots lie in the same part; check both orientations except identical part sizes. For odd D they lie in opposite parts; skip only if one orientation has maximal root cap below gap.

The C++ recursion then enumerates all positive ordered layer widths with the exact two parity masses. At a prefix, the remaining maximum for each monomial separately factors by parity, via an integer dynamic program prod(m,d,s,u) for d choose2 factors, s linear factors, u unused positive widths, exact mass m. Recurrence chooses the first factor's width from 2 or 1 to m-(d+s+u-1), taking the maximum; base cases are no slots and only unused slots. Different monomials may use different optimizing suffixes, so the sum is an upper bound. Any fixed-prefix transition can also impose the joint E/X/M bound after removing the corresponding exact fixed factors; this is valid because they are wholly in the fixed prefix. Pruning never removes a root with J>=gap. At leaves every transition is checked (skipping a=1 is just a relaxation).

For diametral endpoints, B_x(t) and B_y(D-1-t) are disjoint by the triangle inequality, for t=0,...,D-1. Thus their combined prefix mass in each of the two colors is at most that color's size. Include the two roots in their respective prefix counts. For odd D the y color names swap. PairIndex sets a bit for each surviving profile of y for each prefix/color and exact mass, cumulatively ORs by mass, and intersects the 2D resulting upper-mass bitsets for each x profile. This is equivalent to checking all ordered pairs against every separate color inequality. Sorting the queries by bit count is purely an optimization. If no pair survives, no diameter D is possible. Empty profile sets are also conclusive. No assertion about sufficiency of the relaxation is made.

## Reproduction and outcome

Run `python3 sims/diameter-profile-agent9.py 35 39` (from this problem directory; g++ C++17). The program asserts that every tested orientation says NO. The remaining orientations were already ruled out by the parity-partition prefilter. At each n every split has printed CUTOFF 16. Locally executed the same driver loops (original standalone binary/driver), assertions enabled. Exact integer output summaries (columns: n, C++ orientation calls, total A profiles, total B profiles, visited recursion nodes, pair queries):

| n | calls | A | B | nodes | queries |
|---:|---:|---:|---:|---:|---:|
|35|13|1141|209|94280|992|
|36|19|8126|3048|448127|7562|
|37|22|19215|5298|850732|18528|
|38|27|110111|49627|3838901|107881|
|39|30|304618|122723|8621113|300845|

SHA256 of full stdout at individual orders, including newline:
- 35: 8df9dc460e3d843e56eb21f01067f3afdb405d5fe82837ab0c3e136930eb4a46
- 36: 583b03aa8c969dd3e05970e6668d976b6a31afe9c022c1f5220dcb91c341ce89
- 37: 703b6244f1f1501ae54ec46dcb317f54122af307f0b75b9d00a76ddabed11dc1
- 38: 114dfbfb3bf4781ab5c13fa039b581cabbf75d8b4f139f57c4cba8b08a9932eb
- 39: f840c4947b009574d657cc3421239862be4755220d25630cbee338e299c784b5

Arithmetic: each width or choose2 factor is at most 2^width, so each monomial or independent suffix-max product is <=2^(n-1). The number of terms is <500. Removing fixed factors and substituting the E/X/M maxima (each no larger than the removed factors) cannot increase this bound. Hence signed 64-bit sums/products suffice for these orders. The mask enumeration is only entered for a<=9. The 40 mass slots cover all positive sizes; there are at most 19 layers of either parity. Only these five orders are certified. Graph-theoretic counting bridges also kernel-checked as below; numerical enumeration executable, not an end-to-end Lean theorem.

## Kernel-checked literal bridges

[GeodesicDiameter9.lean](../sims/GeodesicDiameter9.lean), exact Git blob 3cff0a20f811785fea1678aff07bc659e99638c6, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Seven printed axiom reports, each contained in {propext, Classical.choice, Quot.sound}; no sorryAx, native_decide, or additional axioms.

The theorem GeoPair.code_injective handles actual finite shortest-path arms, extended by the root outside their valid lengths, with cross-arm distance k+l and consecutive distance 1. Equal-length arms have a unique orientation by the first distinct vertex labels. The actual graph metric satisfies these hypotheses for every unordered geodesic through a root (all subpaths shortest); conversely a GeoPair at i<=j specifies a shortest path because its endpoints have distance i+j and each arm has unit steps. The list-based fixed_arm_count bounds the cardinality of ANY duplicate-free collection of those paths by the product of the actual finite BFS layer option counts. triangular_choose2 proves the ordinary binomial pair count. GeoPair.transition_ok proves exactly the required Boolean incidence cases: a single-to-single edge, a doubled-to-single exclusive edge, or a doubled-to-doubled induced permutation matching. fixed_arm_transition_count proves the replacement of the two consecutive layer factors by the actual transition count, and transitions_nodup shows that choices are counted once. disjoint_colored_balls proves the separate color-ball capacity inequality on finite vertices directly from the triangle inequality. These are literal mathematical lemmas rather than numeric surrogates. The graph-to-metric correspondence, sum across arm lengths, parity composition enumeration, E/X/M maximization and complete C++ cutoff are still justified analytically/executably; not a full kernel-checked original.

## Next step

Use the A32 pinned half-square census, now with D_H<=8, in ascending n=35,...,39; a pass at n supplies the hypothesis at n+1. [Current residual replay and proof](p15-residual-agent9.md) completes n=35 and is running the remaining orders. The driver also exposes split_cutoff(n,p) using the simpler sorted-profile cap after exclusion of D>=17; zero means this split is already impossible. No new original count. 
