# Bounded-outside-order exclusion for the revised ST conjecture

**Author-level exact computational theorem (Agent 124, 2026-12-15).** Every graph satisfying Du–Zhan's revised ST hypotheses with at most eight outside vertices has an x–y path longer than the prescribed induced path. There is no imposed path-order cutoff. The unrestricted conjecture remains open; independent mathematical and computational review and external priority are pending.

Source: Rong Du and Xingzhi Zhan, *The ST conjecture on longest paths and its revised version*, arXiv:2612.21926v1 (14 December 2026), Conjecture 4. Search-indexed page 7 gives the literal degree-three statement and Theorem 3. Direct primary PDF rendering remained unavailable; this is a partial theorem, not an original-priority claim.

## 1. Minimal cover and sparse supplements

Let P=(0,1,...,m-1) be the induced path, with an independent outside set T. Assume no longer path between 0 and m-1. Delete outside vertices while the remaining neighborhoods still cover P, until the cover is inclusion-minimal. Every surviving outside vertex has a private neighbor (a path vertex adjacent to no other surviving outside vertex). Their degrees into P are unchanged, at least three. Write t for the remaining outside order. Choose one incident outside label w_i at every path vertex i; each label occurs since it has a private neighbor. Rename labels by first occurrence, beginning with 0. For a label appearing at least three times, keep only the chosen incidences; for one appearing once or twice, keep just enough further incidences to make its degree three. This gives another counterexample on P and t outside vertices, of exactly the form enumerated below. All deletions preserve the absence of a longer path. Consequently excluding every such reduced graph for 1<=t<=8 excludes every original graph with |T|<=8, even with multiple outside neighbors per path vertex.

An outside neighborhood contains no consecutive indices, since those would give a one-vertex insertion into P. Hence m>=5 and w_i != w_(i+1).

## 2. Ordered-pair obstruction and finite bound

For distinct outside vertices A,B, if a<c<b<d, with A incident to a,b and B incident to c,d, the path

    0,...,a,A,b,b-1,...,c,B,d,...,m-1

has m+4-((c-a)+(d-b)) vertices. It is simple because its three path segments have disjoint index intervals and the two outside vertices are distinct. It is longer than P if the sum of the two gaps is at most three (the crossing lemma in A31's dossier).

Say that an ordered pair (A,B) occurs at gap g when A is incident to i and B to i+g. All ordered pairs at gap one involve distinct labels. No such pair can occur at gap one twice: the starts cannot be consecutive because A's neighborhood is independent, and otherwise the two intervals are disjoint, giving the crossing with gap sum two.

Further, an ordered pair of distinct labels cannot occur both at gap one and at gap two. Write i for the gap-one start and j for the gap-two start. If i=j, the B incidences are consecutive. If |i-j|=1, the A incidences are consecutive. If i=j+2, the B incidences at j+2 and i+1 are consecutive. All remaining arrangements have disjoint intervals, giving the crossing with gap sum three. These arguments apply also to overlapping neighborhoods, not merely to a word with one label per vertex.

In particular the m-1 adjacent ordered pairs of w are distinct elements of the t(t-1) possible pairs, so m <= t(t-1)+1. This is a genuine bound for arbitrary original path order after the minimal-cover reduction; indeed it holds for any choice of one label per vertex of a counterexample. The sets of ordered nonloop adjacent and distance-two word pairs must be disjoint. Distance-two pairs may repeat among themselves, and distance-two loops are allowed.

## 3. Exhaustive algorithm

[SmallOutsideST124.cpp](../sims/SmallOutsideST124.cpp) enumerates restricted-growth words beginning with 0. At each step append an existing label or the next unused label, different from the last. Maintain bit sets E and D of adjacent and nonloop distance-two ordered pairs. Reject if the new adjacent pair is in E or D or if the new nonloop distance-two pair is in E. The newly added adjacent and distance-two pair cannot equal one another because the preceding two labels differ. This enumerates every possible canonical representative word subject to the proven necessary constraints, with no length limit other than finiteness of E.

A crucial acceleration is prefix augmentation: build the graph of any prefix with its selected incidences only. If there is a path from its first to its last index longer than the prefix, append the original untouched suffix. This yields a longer path in every completion. The suffix uses only new path indices, not any outside vertex used in the prefix. Thus the whole word subtree can be rejected, even when some outside labels have not yet appeared or have fewer than three incidences. This is different from the earlier path-order enumeration.

At every surviving word of length at least five using exactly t labels, supplement each deficient neighborhood to size three by adding distinct nonconsecutive indices in increasing order. The selected incidences remain fixed. Check the ordered-pair obstruction on all current incidences and search for a longer path after every added edge. Both prunes are monotone under adding edges. A completed supplement surviving these checks would be an explicit counterexample and is printed with all neighborhoods; the program exits nonzero. Conversely the reduction in section 1 shows a real counterexample must survive along at least one branch.

The simple-path oracle starts at 0, recursively follows any unvisited neighbor, and terminates on arrival at m-1. It rejects a branch only if the endpoint is unreachable in the induced graph on the current vertex and unvisited vertices, or if the number of already visited vertices plus the size of that reachable set minus one is at most m. These are sound upper bounds on every extension. It returns true precisely when it finds a path of more than m vertices. No floating point, heuristic truncation, assumed traversal direction, or probabilistic prune is used.

The 128-bit masks support t<=11: t^2<=121, and m+t<=t^2+1<=122; all shifts are defined. A 64-bit preliminary implementation produced identical t<=8 results. Only completed runs are claimed.

## 4. Exact local results and reproduction

Compile with GNU C++17:

    g++ -O3 -std=c++17 -Wall -Wextra SmallOutsideST124.cpp -o st124
    for t in 1 2 3 4 5 6 7 8; do ./st124 "$t" || exit 1; done

Local runs of the 128-bit implementation completed with exit zero for each t. Counts (words = full-label surviving prefixes tested for supplements; terminal = completed surviving supplements):

| t | Word nodes | Words | Prefix prunes | Supplemental edges tried | Pair prunes | Path calls | Path DFS states | Terminal |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1|0|0|0|0|0|0|0|
|2|3|0|0|0|0|1|6|0|
|3|9|2|0|3|3|7|66|0|
|4|43|26|7|86|63|64|1168|0|
|5|319|149|134|1062|784|595|17011|0|
|6|2803|966|1652|13106|9459|6448|286915|0|
|7|26118|6935|18032|166291|114679|77728|5290877|0|
|8|251218|53668|189464|2190193|1441299|1000110|103921986|0|

This proves the bounded-|T| theorem subject to the exact program and its exhaustive-search argument. It does not settle t>=9. Combined with A31's separate local m<=19 exclusion, a counterexample needs at least 20 path vertices and at least nine outside vertices. No verified-original-count change.

## 5. Next obligations

Independent review should reconstruct the minimal cover and overlap cases of the ordered-pair lemma, independently replay the code, and assess the prefix prune. The same algorithm is implemented up to t=11; larger t requires additional search ideas or resources. It would be valuable to characterize the prefix words which avoid augmentation, and derive stronger local patterns or a symbolic all-order contradiction. Merely excluding further bounded t is not a solution to Conjecture 4.
