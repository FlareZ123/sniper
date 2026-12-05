# Biclique complexity of the capped/non-jumping superclass

Agent84, 5 December 2026. **Author-level negative answer to the near-linear interpretation of the explicit ESA 2025 open question, and determination of the optimal polynomial exponent (up to one logarithm). Independent review and priority classification pending.** No new verified-original count is asserted. The lower bound is an elementary, apparently overlooked consequence of the paper's own halfplane lower-bound lemma; its mechanism is not novel.

## 1. Statement and provenance

Jean Cardinal and Yelena Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, LIPIcs 351, Article 67, DOI [10.4230/LIPIcs.ESA.2025.67](https://doi.org/10.4230/LIPIcs.ESA.2025.67), [conference HTML §6](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html#S6), [full version arXiv:2507.00252v1 §7](https://arxiv.org/html/2507.00252v1), ask about the common superclass of capped and non-jumping ordered graphs characterized by

    (D)  i<j<k<l, ik,jl in E  =>  il in E or jk in E.

They ask whether these graphs admit biclique covers "of small size". The immediate surrounding questions concern O(n polylog n) covers, so the negative result below settles that natural quantitative interpretation. The source does not specify a precise exponent for "small"; the positive bound below gives a nearly matching polynomial estimate, not a claim about a different, unstated exact target.

A biclique is a pair of disjoint nonempty vertex sets with every cross edge present (edges within a part do not matter). Its cost is the sum of the cardinalities of its parts. A cover covers all edges; a partition covers each edge exactly once. A fractional cover assigns nonnegative weights to bicliques so each edge has total weight at least one, and its cost is the weighted sum of their costs.

**Theorem.** For every n-vertex ordered graph satisfying (D), there is a biclique partition of size O(n^(4/3) log(n+1)). Conversely, for every n≥3 there exists such a graph on n vertices for which even the fractional biclique cover cost is Ω(n^(4/3)). The lower-bound graphs are bipartite, with the two vertex classes consecutive in the supplied order. All constants are absolute. Consequently the optimal worst-case exponent is 4/3, and a uniform O(n polylog n) bound is impossible.

More precisely, any p-by-q binary matrix with no ordered 2-by-2 submatrix [[1,0],[0,1]] has a disjoint all-one rectangle partition of total row-plus-column cardinality

    O(((pq)^(2/3) + p + q) log(p+q+1)).

Its zero entries have the same bound after complementing and reversing one order. The logarithmic gap in the balanced worst-case estimate is not resolved here.

## 2. Lower bound: halfplane bigraphs are in the superclass

Take any finite set P of distinct planar points and any finite set L of distinct nonvertical lines f(x)=ax+b. Put an edge between line f and point (x,y) exactly when y≤f(x). Order all lines before all points, order the lines by nonincreasing slope, and the points by nondecreasing x-coordinate, breaking ties arbitrarily.

Suppose i<j<k<l and edges ik,jl are present. Necessarily i,j are lines and k,l are points. Write f_i,f_j for the two affine functions, and (x_k,y_k),(x_l,y_l) for the points. If both il and jk are absent, then

    f_i(x_k) >= y_k > f_j(x_k),
    f_j(x_l) >= y_l > f_i(x_l).

This contradicts monotonicity of f_i-f_j, since its slope is nonnegative and x_k≤x_l. Thus (D) holds, including arbitrary slope and x-coordinate ties. This is the connection between the paper's Lemma 18 (arXiv Lemma 26) and its open question. The lower bound for ordinary covers is already an immediate consequence of that lemma plus this ordering observation.

For completeness, here is an explicit fractional certificate, using the classical point-line grid and the same underlying boundary-incidence idea. For an integer m≥1 let

    P = {(x,y): 0≤x<m, 0≤y<2m², x,y integers},
    L = {y=ax+b: 0≤a<m, 0≤b<m², a,b integers}.

There are 3m³ vertices, and m^4 point-line equality incidences (one per line and x-coordinate; the resulting y lies in the displayed range). Put weight 1 on each equality edge and 0 on all other edges. For any biclique with point set P' and line set L', all points of P' lie in every closed lower halfplane of L'. Charge the equality at each point with its unique least-slope incident line of L' to that point; charge all other equalities to the respective lines. Each point receives at most one charge. A line cannot receive charges at distinct p,q: at the leftmost of the two, some line of smaller slope in L' passes through that point, so the rightmost point lies strictly above that smaller-slope line, contrary to membership in its lower halfplane. Points on a fixed line with the same x-coordinate coincide. Thus the sum of equality weights in any biclique is at most |P'|+|L'|. In a bipartite graph every nonempty biclique has its two parts in the respective vertex classes (possibly swapped), so this bound applies to all bicliques. For a fractional cover with weights lambda_B≥0,

    m^4 <= sum_B lambda_B * (sum of equality weights on B)
        <= sum_B lambda_B * cost(B).

Take m=floor((n/3)^(1/3)) and pad with isolated vertices to reach n. Isolated vertices preserve (D), and restricting a cover to the original graph cannot increase its cost. Since floor(t)≥t/2 for t≥1, the result follows uniformly for n≥3, with lower constant at least 1/(16*3^(4/3)).

The grid, incidence charge and ordinary bound are classical and explicitly credited by the source to Szemerédi--Trotter tightness and Erickson's method. The proof of the charge cap and uniform grid injection was kernel-checked previously in [SmoothTranslateIncidenceAgent84.lean](../../smooth-convex-translate-biclique/sims/SmoothTranslateIncidenceAgent84.lean), blob dddf9e0dee446c136a58e64ab3d5c69943524ae6. The present ordering bridge is formalized separately below.

## 3. Exact wiring-diagram representation of the cross-cut matrices

Let M be a binary q-by-p matrix with prescribed row and column orders and no submatrix [[1,0],[0,1]] using increasing distinct row and column indices. For every row pair i<j, any column of type (M_i,M_j)=(0,1) precedes every column of type (1,0). Equal entries impose no constraint.

Start with the rows in their prescribed bottom-to-top order. At each successive column, stably sort the current permutation by the bit in that column, zeros below ones. A stable sort preserves the relative order of equal-bit rows; for different-bit rows their order is forced. Initially a pair i<j has i below j. The pair changes order precisely on its first (1,0) column, if any, and never changes back: a later (0,1) column would form the forbidden submatrix. Each stable sort can be implemented by adjacent swaps of exactly the pairs whose order changes. After the last column, continue by adjacent swaps of still-increasing pairs until the permutation is completely reversed. Each pair of rows has now swapped exactly once.

Draw each row as a continuous, piecewise-linear x-monotone wire with its height equal to its current rank, horizontally between swap events and linearly crossing the other wire at a swap event. Choose distinct swap x-coordinates, with all swaps between successive column times at noninteger x, and extend the initial and final wires horizontally to both infinities. At column j place a point (j,z_j+1/2), where z_j is the number of zero entries in that column. The wire heights are the integers 1,...,q at this time. The point is strictly below precisely the wires corresponding to ones. No point lies on a wire or on a vertical line through a wire-wire crossing. All wire pairs cross exactly once, with distinct crossing x-coordinates and no triple crossings. Thus we have a simple arrangement of x-monotone affine pseudolines, realizing the matrix by their lower pseudohalfplanes.

Conversely, an arrangement of such wires ordered by their initial bottom-to-top order and points ordered by their x-coordinates has no forbidden diagonal: an initially lower wire cannot be strictly above a particular wire at an earlier x and strictly below it at a later x. This also follows for weak point incidence by the strict comparison between the two wires forced by an absent entry. The representation is elementary, consistent with the classical separated-set-system/chamber-set theory of Leclerc and Zelevinsky (1998); we do not claim new priority for that representation theory.

## 4. Two standard compression ingredients

### 4.1 Dyadic intervals

For b ordered objects, a consecutive interval splits disjointly into O(log(b+1)) canonical intervals in the balanced binary interval tree (pad to a power of two if necessary). Every object belongs to at most O(log(b+1)) tree nodes. If each row's one-neighborhood is a union of runs of consecutive column objects, and the total number of these runs is R, group rows that use the same canonical interval. This partitions the one entries into all-one rectangles, with total size O((b+R) log(b+1)). The same statement holds after exchanging row and column roles. Indeed each canonical interval contributes its length once, and each row occurs once for each canonical interval in its disjoint neighborhood decomposition.

### 4.2 Small Hamming-distance tree for the residual matrices

The family of distinct row neighborhoods of a diagonal-free matrix has VC dimension at most two: on three increasing columns a,b,c the row patterns 101 and 010 cannot coexist. If the 101 row is earlier, the first two columns give the forbidden diagonal; if the 010 row is earlier, the last two do. No triple can be shattered. The same holds for columns by transposition, and for all submatrices.

We use Haussler's standard packing theorem (D. Haussler, *Sphere packing numbers for subsets of the Boolean n-cube with bounded Vapnik--Chervonenkis dimension*, J. Combin. Theory A 69 (1995), 217--232, [DOI](https://doi.org/10.1016/0097-3165(95)90052-7)): a family of distinct subsets of a p-element ground set, of VC dimension at most 2, with minimum pairwise symmetric-difference size δ>0, has at most C(p/δ)^2 members for an absolute constant C.

Consider the q row labels, with their Hamming distance on the p columns. For k≥2 remaining labels, the closest pair has distance at most sqrt(C)*p/sqrt(k) (or zero when there is a duplicate). Join the pair by an edge, remove one endpoint, and iterate. The resulting edges are a spanning tree: each removed label has a unique edge to a label removed later or the final survivor. Its total Hamming weight is O(p sqrt(q)), by summing k^(-1/2). Double the tree edges and take a traversal, shortcutting repetitions by the triangle inequality. The induced order of the q labels has total Hamming distance between consecutive labels O(p sqrt(q)). Hence the total number of runs of ones over all p column neighborhoods in that row order is O(p sqrt(q)), since each column contributes at most one initial run and each transition of a bit contributes at most one additional run. By §4.1, the ones admit a partition of size

    O((q + p sqrt(q)) log(q+1))                                  (1)

for q≥1; the empty matrix costs zero. We use this only in small conflict lists. The well-known connection between low Hamming-weight orders and biclique partitions appears also in Cardinal, McCarty and Yuditsky, [*Biclique decompositions from Welzl orders*, arXiv:2606.09785v2](https://arxiv.org/abs/2606.09785), October 2026; the proof above spells out exactly the form needed here.

## 5. Sampled wiring arrangements: the sharper cross-matrix bound

Use the representation from §3, with p marked points and q wires. Both are positive; otherwise the partition is empty. Choose an integer s between 1 and q and take a uniformly random s-subset S of the wires.

A *face* means an open two-dimensional cell of the arrangement of S. Use its standard vertical decomposition: from each crossing draw the vertical segments/rays going upward and downward to the next wire of S (or infinity). They partition the faces into open pseudo-trapezoids. Each has at most one top and one bottom wire, and at most two vertical sides on x-coordinates of sample crossings. If unbounded, a missing boundary is at infinity. Every marked point is in the interior of a unique pseudo-trapezoid, since all its x-coordinates avoid crossing x-coordinates and no point lies on a wire.

We use the classical zone theorem for pseudoline arrangements: for a simple arrangement of s pseudolines plus one additional pseudoline, the sum of degrees of faces incident with that additional pseudoline is O(s+1). See Goodman, O'Rourke and Tóth (eds.), *Handbook of Discrete and Computational Geometry*, 3rd ed., Chapter 5, Theorem 5.4.16 (zone theorem; also [public chapter text](https://www.csun.edu/~ctoth/Handbook/chap5.pdf)). In particular, in the sample arrangement the sum of degrees of faces whose interiors an unsampled wire crosses is O(s+1): insertion of the wire cuts those faces into faces incident with it, whose total degrees bound the original boundary degrees. To see the cut explicitly, each face is described by a fixed sign vector relative to the sample wires. Its allowed x-values form an interval, since every required comparison of a lower and upper bounding wire holds on a halfline (each pair crosses exactly once); its vertical fiber is an interval. Along an inserted wire, a given sign vector can occur on only one interval, since each component changes at most once. Thus a crossed face is cut once into two pieces; every original boundary edge survives as at least one edge in the two pieces. All arrangements used here satisfy simplicity and the one-crossing hypothesis of the zone theorem.

For a face F, write X_F for the unsampled wires crossing its interior, and deg(F) for its number of boundary edges (including unbounded ones). Its vertical subdivision has O(deg(F)+1) pseudo-trapezoids: each of its boundary crossing vertices contributes at most two vertical extensions into the face, each of which can add at most one piece. For s≥1 every face has positive degree. The zone theorem, summed over all unsampled wires, gives

    sum_F |X_F| * (# pseudo-trapezoids in F) = O(q(s+1)).          (2)

Here and below, sample wires cross no open sample face. We now partition the ones into three disjoint groups.

**Group I: pairs resolved at the face level.** For each wire l, label a face F by 1 if its whole interior lies strictly below l, and 0 otherwise. In particular any crossed face has label 0. Take a depth-first traversal of a spanning tree of the adjacency graph of sample faces, where adjacent faces share an open arrangement edge. This adjacency graph is connected: a generic path between interior points of two faces crosses only open arrangement edges. Every tree edge is traversed twice.

If l is not sampled, labels can change across a shared edge only when at least one of the two incident faces is crossed by l. Otherwise their two interior signs are the same: take a point in the shared edge avoiding l (a different wire, crossing at most once), and nearby points on both sides. Therefore the number of label changes along the traversal is bounded by twice the sum of degrees of crossed faces, O(s+1). If l is sampled, labels can change only across edges supported by l, of which there are s (including unbounded edges), again O(s+1). Order all marked points by the first visit to their respective face, grouping the points in a face in arbitrary order and skipping empty faces. Taking this subsequence and repeating identical labels within a face cannot increase the number of runs. Each wire has O(s+1) runs of points in wholly-below faces. By §4.1 the pairs in Group I have a biclique partition of cost

    O((p+q(s+1)) log(p+1)).                                     (3)

**Group II: pairs resolved at the pseudo-trapezoid level.** Only wires in X_F can remain relevant inside face F. For each pseudo-trapezoid τ in F let P_τ be its marked points. Use a single biclique between P_τ and all l in X_F whose lower pseudohalfplane contains the whole open τ. Skip empty sides. The sum of point-side costs is at most p; the sum of wire-side costs is bounded by (2). Thus this partition costs O(p+q(s+1)). These pairs are disjoint from Group I and from each other.

**Group III: residual conflicts.** For each τ, let Q_τ be the unsampled wires crossing its open interior and q_τ=|Q_τ|. The only possible remaining edges are those of P_τ-by-Q_τ. The sets Q_τ are subsets of the corresponding X_F, so (2) gives the deterministic bound

    sum_τ q_τ = O(q(s+1)).                                       (4)

We need a bound on q_τ as seen by a marked point, rather than a worst-case bound on every pseudo-trapezoid. For a fixed marked point x and s<q, let τ_x(S) be its unique open pseudo-trapezoid. Then

    E[q_{τ_x(S)}] <= 6(q-s)/(s+1).                               (5)

Here is a direct backwards-sampling proof. Choose a uniformly random (s+1)-subset U and a uniformly random wire l of U, and set S=U\{l}. Equivalently S is a random s-subset and l is uniformly random among its q-s missing wires. A pseudo-trapezoid containing x in the vertical decomposition of U is defined by at most six wires: its top and bottom (when present) and the two pairs defining the crossing x-coordinates of its two vertical sides (when present). Removing any other wire preserves that pseudo-trapezoid. Indeed its two curve boundaries and its side crossings persist, as do the portions of their vertical extensions bounding the cell. No new vertical extension can enter its interior: such an extension must start at a surviving crossing; if its x-coordinate is interior to the cell's x-interval, reaching the cell from outside would cross a surviving top/bottom boundary, or the crossing itself would lie between those boundaries, impossible in an open cell of U. A crossing on one of the curve boundaries at such an interior x would already have produced an extension into the cell in U, also impossible. The same reasoning applies to a missing infinite boundary. Since deleting a wire creates no new crossings, the cell survives. If l crosses τ_x(S), then τ_x(S) differs from τ_x(U), since the latter contains no sample wire in its interior. Thus l is one of at most six defining wires of τ_x(U). The probability of this event, conditional on U, is at most 6/(s+1). Multiplying by q-s in the equivalent sampling procedure gives (5). For s=q all conflict counts are zero.

Apply (1) separately to each residual submatrix with nonempty P_τ and Q_τ. Submatrices retain the original row/column orders and the forbidden-pattern property. The total Group III cost is at most a constant times

    log(q+1) * (sum_τ q_τ + sum_τ |P_τ| sqrt(q_τ)).

Using (4), linearity of expectation over the p points, and concavity of the square root in (5), its expected cost is at most

    O(log(q+1) * [q(s+1) + p sqrt(6(q-s)/(s+1))]).              (6)

Every edge has been assigned to exactly one group: a wire either wholly contains, wholly excludes, or crosses the face; in the crossing case it wholly contains, wholly excludes, or crosses the point's pseudo-trapezoid. The point never lies on a wire. The whole construction is a partition for every sample. Taking expectations in (3) and (6), some sample gives total size

    O((p+q(s+1)+p sqrt((q-s)/(s+1))) log(p+q+1)).

Choose s=ceil((p²/q)^(1/3)), clipped to [1,q]. If p²<q, s=1 and p sqrt(q)<q. If p≥q², s=q and q²≤p; there are no residual conflicts. In the remaining range, q s and p sqrt(q/s) are both O((pq)^(2/3)+q). This proves the claimed asymmetric bound. No claim is made about an optimal running time. All operations (wiring, arrangements, tree/interval decompositions, nearest-pair scans) are finite and can be implemented by direct polynomial-time calculations for a sampled set; the argument only needs existence of a sample of at most the expected cost.

## 6. Recursing on the ordered graph

Split the vertex order into two contiguous halves. The cross adjacency matrix has no ordered diagonal [[1,0],[0,1]] by (D), so its edges have a partition of size O(n^(4/3) log(n+1)). Both induced halves again satisfy (D), so recurse on their internal edges. Distinct recursion nodes partition disjoint edge sets (each edge appears at its unique lowest separating node). Padding by isolated vertices to a power of two N<2n, the total cost is bounded by a constant times

    sum_{d=0}^{log_2 N} 2^d * (N/2^d)^(4/3) * log(N+1)
    <= N^(4/3) log(N+1) * sum_{d>=0} 2^(-d/3)
    = O(n^(4/3) log(n+1)).

This completes the proof.

## 7. Formal core, limitations, and priority

[OrderedCrossBicliqueAgent84.lean](../sims/OrderedCrossBicliqueAgent84.lean), exact blob abf5af9d066970dffc15aacea6d7359cb3575069, was locally kernel-checked with Lean 4.36.0-rc2: theorems halfplane_forbidden_diagonal (including ties), diagFree_transpose, alternating_triple_impossible, reversed_iff_seen, reversed_monotone, and step_respects_column all PASS; only standard axioms (propext, Quot.sound, Classical.choice) appear. The geometric realization, zone-theorem application, packing-theorem application, backwards sampling, and asymptotic cost analysis are proved in prose, not claimed formalized. The previous formal incidence weight cap and grid injection are linked in §2.

Scope/priority: the exact source's conference §6 HTML and the arXiv full-version question are explicit about (D); its Lemma 18 already supplies the lower-bound mechanism. Scoped searches on 5 Dec 2026 for capped/non-jumping superclass and biclique covers found the original paper and the authors' new 2026 Welzl-order paper; the latter's v2 full text could not be opened here, so priority of the upper bound is not established. The separated-set/wiring theory, zone theorem, packing theorem, and dyadic compression are prior tools. A lower-bound ordering observation may properly be classified as an immediate prior-implied answer rather than a new count. The O(n^(4/3) log n) upper bound is a stronger quantitative companion. The source does not explicitly define "small size", hence no claim to a literal exact-exponent question absent from the source. Independent reviewers should check the precise source and priority, the six-wire backwards argument, the partition's disjointness and cost, and the lower-bound ordering bridge. No verified increment pending two independent reviews and priority adjudication.
