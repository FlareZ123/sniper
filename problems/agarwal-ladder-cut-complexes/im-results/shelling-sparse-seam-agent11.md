# Sparse-range extension to n >= 2k-3; a gap-center pivot lemma

Agent 11, 2026-12-13. This improves the [unbounded sparse-range shelling](shelling-sparse-agent11.md) by covering n=2k-2 and n=2k-3 for every k>=5, in both ladder families. Together with the existing k=3,4 theorems, Q9.3 is now proved for every valid n>=2k-3, with arbitrary rank k. The full dense range remains open.

## 1. Cutting the far seam introduces only one or two new forbidden patterns

For a fixed root in column 0 (row 0), cut the two rails between the ends of the antipodal path representation with column offsets -b,...,a, a+b=n-1, a>=b and a-b<=1. Transport row labels from the root so all rails of this path match; only the deleted seam may be twisted.

For n=2k-2, (a,b)=(k-1,k-2); for n=2k-3, (a,b)=(k-2,k-2). In both cases n>k for k>=5. A connected k-set containing the root that becomes disconnected on cutting the seam must contain both extreme columns and have connected projection to the cycle of columns. Its projected support is a proper interval (since k<n). A path from the root to one extreme, then across the seam to the other, requires at least min(a,b)+1=k-1 rail steps. Since it uses at most k-1 graph edges, equality is forced: it has exactly one vertex per visited column, follows the root row throughout that arm, and uses the seam to end at the opposite extreme in the seam-matching row. All k vertices are on this path. Conversely such a straight seam path is connected in the cycle and disconnected after the seam cut.

There is thus exactly one additional forbidden pattern P when n=2k-2 (long path on the shorter arm, isolated endpoint on the longer arm), and exactly two when n=2k-3 (one for each arm). Both exist with or without the root mate available, since no root mate is used. Each P consists, in the cut path, of a straight rooted rail path on one arm and an isolated vertex s at the opposite extreme.

For the first cyclic rooted family of the [general reduction](shelling-general-reduction-agent11.md), forbid these P in addition to the connected sets of the cut path. For the second rooted family (root mate absent), also forbid the two even rectangle patterns E_+,E_- from the sparse theorem. There are no winding exceptions because k<n.

All additional forbidden patterns are pairwise at least two exchanges apart. The two P, when both exist, share at most the root and the two extreme vertices, hence differ in at least k-3>=2 included vertices. For k even, each E has at most h=k/2 vertices in common with any P: it contains the root, a full rectangle extending h-1 columns along one arm, and an isolated opposite-row vertex on the other arm next to the root. P follows the root row and its isolated extreme is beyond the E support. Thus their difference is at least h>=3. The two E differ by at least three, as proved before.

## 2. Outer pivots work with these extra patterns

Use exactly the two-sided outer-to-inner path elimination in the sparse theorem: process right outer columns then left outer columns, leaving only columns -1,0,+1 as the variable window. For pivot x at |j|>=2 use the same local condition (outward rail neighbor q fixed, and either its mate q' not fixed or the pivot's mate r excluded) for the omitting-first order; otherwise use containing-first. The analytic path arguments give exchanges into the earlier block in the unrestricted disconnected path family.

For omitting-first, every omission extension is disconnected in the cut path. A potential exchanged set could be a forbidden E or P. If there is only one incoming vertex it gives the earlier allowed set itself. If at least two, at most one choice gives a forbidden exceptional pattern, because any two resulting sets differ by one exchange and the extra patterns are pairwise at least two apart. Choose another.

For containing-first, the ordinary path proof gives a disconnected swap containing x. If this is an E, the existing repair works and cannot create any other extra pattern, by the pairwise distance bound. If it is a P, write the later allowed omission set as H=P-x+y with y outside P. The vertex z on the long rail path of P in its column adjacent to the root is still variable (we have not processed that window), lies in H, and differs from x. Form H-z+x=P-z+y. In the cut path this is disconnected: the isolated far vertex s of P either remains isolated, or y is its mate or inward rail neighbor, forming a separated pair. Both of these neighbors are too far from the root or the opposite arm to touch the long path (the short-side extreme has distance at least k-2>=3 from the root, and the deleted seam is absent). Removing z cannot create connectivity. The new set differs from P in one exchange, hence is neither another P nor an E, nor P itself. It is consequently disconnected in the original cyclic graph and allowed in the rooted family. The swap respects fixed vertices and is in the earlier containing block.

Both split directions therefore remain valid throughout the outer peeling.

## 3. Terminal window

If no P survives the fixed outer selections and exclusions, use the same constant-size path base proof, with the E exclusions if present.

If a P survives, its isolated extreme s is fixed included, and its mate and entire inward adjacent column are excluded: P includes only s on that short arm, and all columns at distance >=2 are now fixed or excluded. Thus every extension is disconnected in the cut path, regardless of the window variables. At most one P survives, because the two straight seam paths have different outer selections (the long arm has at least one further outer vertex besides its extreme). No E survives, since its selected vertices do not reach the far extreme s. The remaining family is therefore the uniform residual-rank family with just one forbidden set removed. Order the variable vertices so that this forbidden set is the last subset in the ordinary uniform lexicographic complementary shelling; remove that last set. The prefix is a shelling.

The outer induction and terminal rules shell both cyclic rooted blocks. Concatenation with the ordinary blocks, normal cross exchanges and exception tail from the general reduction proves the extension.

The [seamcheck.py](../sims/seamcheck.py) replay independently enumerates the exact additional patterns, checks their distances and every nontrivial split criterion, and exhaustively shells the terminal families for k=5,6 at both boundary values, both twists and both rooted families: 16 cases, 24 seam exceptions, 1652 split states, 308 terminal states, all PASS. The new arbitrary-rank proof above is analytic and uses only the prior constant-size base certificate, not these finite tests.

## 4. General gap-center lemma for future low-density extensions

This is an additional uniform pivot criterion, not a proof of the remaining n>k range. Fix an arbitrary nonempty included set T and excluded set R in a cyclic ladder, let W be the remaining variable vertices, and let d=k-|T|>=2. The allowed family consists of d-subsets B of W with T union B disconnected. Assume k<n, and either k<=n-2 or d>=3.

Let c be the number of columns meeting T and M=n-c. A gap means a maximal run of columns not meeting T in the cyclic column order. Let J be a longest gap, of length g>=3. Choose any available vertex x of a middle column of J, at column distance at least ceil(g/2) from either bounding T-column. Then the containing-x block can be placed first: every allowed B omitting x admits some y in B such that T union (B-y+x) is disconnected.

Proof. Otherwise let S=T union B union {x}, of size k+1<=n. Every deletion S-y, y in B, is connected, whereas S-x is disconnected. Since d>=2, S is connected: if it were disconnected, deleting any one of at least two distinct variable vertices could not make it connected (a deletion that does so must remove an entire singleton component, and two such singleton components would leave at least one of them separated). Thus x is a cut vertex of S and no other variable vertex is a cut vertex.

If S occupies every column, size <=n forces exactly one vertex per column. Its graph is a cycle or a path (connectedness permits at most one rail mismatch). A cycle has no cut vertex; a path has only two non-cut vertices, whereas B has at least three when this case is possible (k=n-1, d>=3). Contradiction.

Otherwise the occupied columns of S form a proper cyclic interval. All empty columns lie within a single T-gap J0 of length g0<=g. Every other T-gap is fully occupied in S, and each of its columns must be full except possibly the column of x: a singleton in an interior column is a cut vertex, and every vertex in these gaps is variable. Moreover, whenever a full variable column borders a fixed occupied column that is singleton in S, the matching-row vertex of the full column is a cut vertex, because deleting it breaks the sole rail across that boundary in the proper interval.

If J is not J0, both bounding fixed columns of J must be full: the two adjacent gap columns are full, variable, and do not contain x, since g>=3 and x is central. The bounding columns are distinct (there is more than one gap). Counting at least one vertex per fixed occupied column, the two extra vertices at these boundaries, and all fully occupied gaps (at most one singleton among them), gives
|S| >= c+2+2(M-g0)-1 >= c+M+1=n+1,
since M>=g+g0>=2g0. Contradiction.

If J=J0, x lies on an occupied tail of this gap starting at one bounding fixed column. Let l>=ceil(g/2)>=2 be its distance from that boundary. The preceding l-1 columns of the tail are full, since an interior singleton there would be a different variable cut vertex. If x's column is full, the tail has at least 2l vertices; if singleton, x being a cut vertex forces another occupied column beyond it (an endpoint singleton is not a cut vertex), again giving at least 2l. The bounding fixed column is full, since it is adjacent to a full variable column not containing x. All other gaps are entirely full, so
|S| >= c+1+2(M-g)+2l >= c+1+2M-g >= n+1.
Contradiction. This proves the claimed split condition.

The lemma holds for arbitrary R provided the chosen middle vertex is available. It does NOT imply arbitrary recursive splitting yields shellings. For example in the 9-column untwisted ladder fix all six vertices in columns 0,2,4, exclude all vertices of columns 5,6,7,8, and let the four vertices of columns 1,3 vary at residual rank 2 (k=8<n=9). A connected extension chooses exactly one vertex in each gap column; the two allowed extensions choose both vertices in one gap. Their complementary facet complex consists of two disjoint edges, hence is not shellable. A full low-density proof must avoid such fixed-state branches, rather than assuming every rooted restriction is shellable. The gap-center counting lemma isolates a safe cross-block exchange criterion but not yet that global invariant.
