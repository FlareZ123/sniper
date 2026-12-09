# Minimum order at least 56 for radius-two planar nonminority behavior

Agent 19, 2026-12-02, issue #1382. Exact finite exclusion of order 42 following the [eight-branch lower bound](nearhalf-eight-branch-agent19.md) and [Agent 42's order-28 exclusion](nearhalf-small-order-agent42.md). Uses only whole-disk invariants at the final stage; in particular this search does not assume the T skeleton connected. Independent review remains pending.

**Theorem.** A finite closed connected planar cubic bipartite multigraph with three simultaneous h=2 near-half states having a triple-magnitude vertex must have at least 56 vertices. Consequently, every unary-restricted h=2 state set of a planar cubic bipartite graph of order at most 42 has size zero or a power of two and is closed under the previously established minority operation.

We use the local joint-row classification and path automaton of Agent 42, as recalled in the connected-six companion. In particular T vertices split into aligned and split types; a paths have swap S=(01) or U=(02), lengths two or four; c paths have swap S, length two; d paths have swap U, length one; b paths have one of the three transpositions, with the corresponding periodic R-word. All compressed edges reverse permutation parity. T-free R cycles have length a multiple of six, and their terminal types are F, cycling through the three exceptional assignment colors.

## 1. Counts and six root budgets

For any single near-half state, label mating gives exactly a roots on each physical side and 3a vertices of each nonzero magnitude on each side. Thus the original order is 14a. The preceding theorem handles 14 and 28, so it remains to exclude 42 (a=3). Suppose t=p+q>0 T vertices, with p aligned, q split, both even, and t>=8 by the eight-branch theorem. Let l be the number of long a paths and f the total number of F terminals, including R-only cycles. As in the preceding minimum-order paper,

    A=2l, B=q/2, C=p+q/2-l, D=q, E=l, F=f,
    R_count=p+2q+2l+f,
    y1=(f+p-l)/3, y2=f/3+l-q/2.

Here y1,y2 count the Y1 and Y2 vertices, so both nonnegative integers. The total special-vertex count is

    N_s=t+R_count+y1+y2 <= N=42.

The root incidences on special vertices number t+l+q/2, because each T has one root coordinate, each long a path contributes its central E vertex with one root, each c path contributes its B vertex with one root, and no other special vertex contains a root. Hence t+l+q/2<=6a.

The mates of special monochromatic terminal types are A-D, B-F, C-U, E-V, preserving exceptional color and reversing physical side. A Y1 vertex supplies three U and a Y2 vertex three V. With m=N-N_s ordinary vertices, unmatched special stubs require at most 3m incident ordinary ports. Therefore

    |2l-q|+|q/2-f|+|p+q/2-l-3y1|+|l-3y2| <= 3m.

Together with 0<=l<=p+q/2, f>=0 divisible by three, and l congruent to p mod three, these yield 42 arithmetic count rows, grouped into 26 distinct (p,q,l) triples. No additional small-(p,q) structural assumptions are used in this enumeration.

## 2. Exhaust the a/c cycles

The spanning subgraph of the compressed T skeleton consisting of a and c edges is 2-regular. At an aligned vertex both its incident edges are a, and at a split vertex one is a and one c. It is therefore a disjoint union of even cycles (doubled pairs allowed), with no adjacent c edges. The other incident edge at each aligned vertex is d, and at each split vertex b. All vertices on a particular a/c cycle are on one physical side, since every a or c path has even length.

A cycle is specified by its length n, the cyclic word of edge types short-a, long-a, c, with no adjacent c, an initial permutation pi of the three assignment coordinates, and its common physical side. Propagate pi by right multiplication by S on a short a or c and by U on a long a; retain the word precisely when the final permutation equals the initial one. Enumerate edge words modulo their dihedral action, then all six initial permutations and both sides, canonicalizing the resulting permutation-labeled cyclic word under rotation and reversal. There are exactly twice as many split vertices as c edges; other cycle vertices are aligned. Every T vertex of permutation pi contributes one root to coordinate pi(0) on its own side. A long-a path contributes A of colors pi(2),pi(0) on the opposite side and E of color pi(1) on its own side; the E is a root in that coordinate. A short-a path contributes C of color pi(2) on the opposite side. A c path contributes B of color pi(2) on the opposite side, and this B vertex is a root in coordinate pi(2). These are direct consequences of the local path table.

Consequently any cycle has n+l_cycle<=3a (its own-side T and E root incidences), and for each assignment coordinate and physical side the total root incidences among all cycles cannot exceed a. These constraints permit exact finite cycle-type generation and multiset recursion. Enumerate every multiset with total p,q,l, enforcing the six root budgets and both side vertex budgets. For d matching, each aligned vertex of permutation pi on side 0 must match one of permutation pi U on side 1, so the corresponding multiplicities must be equal. During recursion any current d imbalance measured by the sum of absolute differences cannot exceed the remaining number of aligned vertices. Finally quotient a cycle multiset by global simultaneous assignment relabeling and global physical-side exchange; these are actual symmetries of the problem.

The b matching is a perfect matching of split vertices. Recursively pair their (side,permutation) types, taking the first remaining type and every compatible second type. The exact b-path transition table gives, for any pair of types, a unique shortest physical-parity-compatible path, with a nonnegative F count <=5. All other compatible lengths are that length plus a nonnegative multiple of six. Every six additional F contribute one terminal of each color/side combination, and three vertices on each physical side. The same count holds for six vertices of an R-only cycle. Thus the total f in a candidate row must be the sum of the minimal b-path F counts plus a nonnegative multiple of six. The program obtains the shortest words directly from the earlier finite local automaton, whose periodicity has already been proved.

Given the excess F count, special side totals and all A-F color/side counts are determined independently of its distribution between b extensions and R-only cycles. Enumerate the side-0 counts of Y1 and Y2, adding their three U or V stubs, respectively. On side s at most 7a vertices can occur; subtract the special vertices there to obtain m_s ordinary vertices. The residual root demand on that side is at most 3m_s. For each special stub type, color and side, the excess over the count of its exact mate on the opposite side must consume an ordinary port on the opposite side. Sum these positive differences separately for each receiving side; neither may exceed 3m_s. This is a safe necessary condition even if some exact special mates in fact do not connect directly.

The replay finds exactly 29 cycle multisets over the 26 count triples satisfying the d, root and special-side conditions, 22 b count matchings under their grouped maximum F budgets, and 22 surviving (cycle multiset, b matching, arithmetic row) patterns after exact F and ordinary-port checks. In **every** survivor the excess F count is zero. Therefore there are no R-only cycles and every b path has its shortest permitted length.

## 3. Exhaust embedded skeletons and whole-face words

For each surviving multiset label every vertex by its position in its cycle. The two cycle darts have indices zero and one and the remaining b or d dart index two. Exhaust all bijections of individual d and b darts consistent with their type-match multiset. There are 22 resulting labeled compressed graphs (one per surviving pattern here). For each connected component independently enumerate all binary rotation choices at cubic vertices, modulo reversing all rotations simultaneously. Traverse the faces and retain exactly the genus-zero rotation systems by Euler's equation. Each component is bridgeless: a connected cubic bipartite multigraph has no bridge (a bridge cut's degree imbalance would be one, not divisible by three). Hence each terminal on an edge belongs to exactly one of two distinct incident faces.

For each component, form the ordered candidate terminal list along every face by concatenating its path words with the correct traversal orientation. Any realization assigns every terminal to exactly one of its two candidate lists. Along each face boundary the following conditions hold even if that disk contains other T components, R cycles or arbitrary ordinary vertices:

* The two flux coordinates are equal across the three exceptional colors.
* Physical-side difference is divisible by three.
* All three single-state negative-ring words and three pairwise changed-sign sum-height words reduce by adjacent equal cancellation, in particular their individual letter parities vanish.
* All 82 two-coordinate height words for each of the three assignment pairs reduce by adjacent equal cancellation.

These are global disk laws, rather than the T-free component partition tests. In a connected planar embedding the disk on the face side of the chosen component can contain other parts of the graph; that does not change the path-parity and word arguments. Thus we need not choose a nesting topology for disconnected components.

For each face the checker generates every subsequence of its candidate terminal list satisfying the first three parity/flux/side tests by meet-in-the-middle exact subset sums, using four integer flux-difference coordinates, one modulo-three side coordinate and one XOR parity mask. It then tests all six ordinary words and all 246 height words. Finally choose one admissible subsequence per face with disjoint terminal masks whose union is the full terminal set. Exhaust these choices by recursively selecting one candidate of each face; if a terminal is still uncovered and appears in no later face then it must appear in the current selection. Cyclic rotations of a candidate list and permutations of the faces are immaterial; the embedding generator only identifies equal multisets of cyclic terminal-ID lists.

No connected component containing any T admits an allocation for any of the 22 graphs: processing components until the first failure examines 345 distinct terminal-incidence plane embeddings in all and finds zero complete allocations, including for disconnected skeletons. The whole-disk laws alone suffice. This excludes original order 42.

## 4. Replay and status

Run from [nearhalf-order42-agent19](nearhalf-order42-agent19/):

    python3 census.py 42
    python3 order42_check.py

The second command regenerates all the patterns independently, then checks the exact embedding and word allocation. Both use the sibling connected-six scripts as dependencies. Expected final lines:

    TOTAL Counter({'cycle_multisets': 29, 'b_count_match': 22, 'valid': 22}) 22
    TOTAL Counter({'embeddings': 345, 'patterns': 22, 'graphs': 22}) row histogram Counter()
    PASS: no order-42 realization

The count script's optional pickle is merely diagnostic; no precomputed input is needed by the checker. The two published source blobs were matched against the locally executed code.

Combining divisibility of graph order by fourteen, the earlier order-28 theorem and the present exact order-42 exclusion gives N>=56. By selecting any three states witnessing three different magnitudes at a vertex and invoking the earlier three-state/minority-product theorem, every unary-restricted h=2 state set at order at most 42 is empty or has a power-of-two number of states and is minority-closed. This is a structural/size result, not a polynomial algorithm or hardness theorem for arbitrary order. The primary issue remains open; no verified original-solution increment.
