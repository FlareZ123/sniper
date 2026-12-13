# All-order sparse-range shellability: n >= 2k-1

Agent 11, 2026-12-13. **Theorem:** for every k >= 3, n >= 5, n >= 2k-1 and k <= 2n-5, the k-cut complexes of the circular and Mobius ladders are shellable. This is an unbounded-k region of Question 9.3 of Agarwal--Basak--Dubey--Ghosh (arXiv:2612.16996v1). The previously established k=3 and k=4 theorems handle those two ranks. For k>=5 this extends the [uniform two-cyclic-block reduction](shelling-general-reduction-agent11.md) to a full shelling in this range. The only computation in the proof is a constant-size boundary table, independent of n and k. The full range n<2k-1 is not claimed here.

## 1. Complementary shelling and ordered splits

We work with included k-sets B inducing disconnected graphs, the complements of cut-complex facets. A family of equal-size subsets of a variable ground set W has a complementary shelling if there is an order in which, for every earlier A and later B, there is an earlier C with C minus B = {x} contained in A minus B. Fixed included vertices may be dropped from all masks without changing this condition.

To shell a family split at variable x, shell each of the x-containing and x-omitting subfamilies recursively (strip x from the former). Concatenating the containing block first works if every allowed B omitting x admits some y in B with B-y+x allowed. Concatenating the omitting block first works if for each earlier allowed A omitting x and later allowed B containing x there is y in A minus B with B-x+y allowed. These statements follow directly from the exchange criterion. Empty families, uniform families, and rank <=1 require no special analysis. A uniform family has the ordinary lexicographic complementary shelling.

## 2. Interior-rooted path theorem

Consider a path ladder with columns indexed by consecutive integers, root a in column 0 (row 0), at least one column on each side, and optionally the root mate u in row 1 deleted. All rails match rows. For any total size k, consider the disconnected induced k-sets containing a (and excluding u if deleted). This family has a complementary shelling. The same holds for the modified family in the following case: u is deleted, k=2h>=6, and the two existing patterns E_+ and E_- described below are removed from the allowed family:

E_+ = {a,(-1,1)} union all vertices of columns 1,...,h-1;
E_- = {a,(1,1)} union all vertices of columns -h+1,...,-1.

A pattern is removed only if all its columns exist. It consists of a full one-sided rectangle minus u plus the isolated opposite rail neighbor of u. When both exist, their intersection is exactly {a,(-1,1),(1,1)}, so they differ in at least three included vertices. We prove both claims together.

### 2.1 Outer-to-inner elimination

Keep a fixed included set T containing a, and a variable set W, with all other vertices forbidden. Peel the extreme right variable until all columns >=2 are processed, then the extreme left variable until all columns <=-2 are processed. Within an extreme column either row order is permissible. At a node of residual rank d>=2, let x be the current extreme variable, in column j with |j|>=2. Write p for its inward rail neighbor, q for its outward rail neighbor (absent if at the path end), r for its rung mate, and q' for the mate of q. The inward neighbor p and its mate p' are still variable. The outward vertices are fixed included or excluded; the mate r is either fixed, excluded or variable. The fixed root a lies inward of x.

Use the omitting-x block first if q is fixed included and either q' is not fixed included or r is excluded. In all other cases use the containing-x block first.

First ignore the two exceptional forbidden patterns. In the omitting-first case, any omission extension has no possible rail edge crossing from column j toward the fixed q, since x is absent and the other rail has an absent endpoint. It contains the root on the inward side and q on the outward side, hence is disconnected. For every comparison between an earlier omission extension and a later inclusion extension, swap x with any incoming y from the earlier set. This satisfies the criterion.

In the containing-first case, suppose an allowed omission extension H=T union B is disconnected but every swap H-y+x for y in B is connected. Every component of H has an x-neighbor: otherwise deleting an appropriate variable leaves a nonempty component separated (if all variables lie in that component, d>=2). A component whose sole x-neighbor is variable must be that neighbor alone, since deleting that neighbor would leave the rest separated. In particular such a component cannot contain the fixed root.

- If q and r are not fixed included, x has at most two neighbors in H, both variable. There cannot be two components with each having one such neighbor, since one component contains the fixed root; contradiction.
- If q is absent and r is fixed included, the only way to join two components is that p is a variable singleton in its own component and the root is in the component of r. Every path from the root to r must cross the inner column boundary via p', because x is absent. But p' is adjacent to p, contradiction.
- Otherwise q is fixed included, q' is fixed included and r has not been excluded (since the omitting condition failed). If r is present in H, r and q are in the same component via q', so again p must be an isolated singleton and the root must reach r via p', impossible. If r is absent in H, only q and p can neighbor x. The root must lie in the component of q and p be isolated, which is impossible because column j is empty and separates root from q.

Thus the containing-first criterion is valid. The argument does not require the already processed vertices on the other side of the root to be connected. It is the same when peeling the left side, with directions reversed.

### 2.2 The exceptional rectangles do not spoil the outer splits

In the modified family, the omitting-first argument above says all omission extensions are disconnected, but possibly an exchanged set is one of E_+,E_-. If the earlier A differs by only one incoming vertex, the exchange is A itself, which is allowed. If it differs by at least two, at most one choice of incoming y can give an exception, since two such choices give sets differing by one vertex whereas E_+ and E_- differ by at least three. Choose another y.

For containing-first, the ordinary argument supplies an allowed disconnected swap, except possibly if this swap equals an exceptional pattern E. If x is outside both patterns this is impossible. Otherwise x lies in the same-side full rectangle of E, with |j|>=2. Write the later omission extension as H=E-x+y, y outside E, and let s be E's isolated singleton on the other side of the root. Both vertices of the rectangle's column adjacent to the root (on the rectangle side) are present in H and remain variable. If y is the mate of s, H is connected: removing x from a full rectangle in a column at distance >=2 leaves the rectangle attached to a through its full first column, and y attaches to a and s. This contradicts the assumption on H. In every other case, s is isolated or forms an isolated pair with y (the sole remaining neighbor of s outside E, other than its mate and the deleted u, is its outward rail neighbor). Hence choose either variable vertex z of the rectangle's first column, and form H-z+x=E-z+y. This remains disconnected, contains x, and is not E nor the opposite exception (their differences are at least three). All fixed inclusions and exclusions are respected. This proves the required containing-first criterion even with the two additional forbidden sets.

### 2.3 Constant-size base

After peeling the outer columns, the only variable vertices are the four vertices of columns -1,+1 and the optional root mate. Let the fixed selected suffix on either side denote the vertices in columns at distance >=2 on that side. If a nonempty suffix has more than one component or fails to meet its boundary column (distance two), then some component cannot attach to the remaining window: the two vertices of a boundary column are joined by a rung, so at most one component touches that column. Every extension is disconnected. No exceptional pattern survives such a fixed state, since its selected suffix on one side is a full rectangle and the other is empty. The family is then uniform.

Otherwise each nonempty fixed suffix is connected and meets the window boundary. Contract it to one fixed marker. This preserves connectivity of all variable extensions and gives a graph on at most eight vertices. Number the three window columns by (0,1),(2,3),(4,5), root a=2, with marker vertices 6,7. The attachment to each marker is specified by a two-bit mask L or R (0 means no marker, 1 row 0, 2 row 1, 3 both rows). The root mate 3 is either present as variable or deleted. Residual rank ranges from 0 to 5. Thus the remaining families are finite and independent of n,k.

A single explicit order works for every rank for each of the 32 (L,R,mate) states: write a variable subset as a binary integer whose bit positions correspond in order to the following lists, and list allowed subsets in increasing integer order. Delete 3 from the list when the mate is absent.

- If R != 0, or L=2 with mate absent, use (0,1,3,4,5).
- If R=0, L=1 and mate present, use (0,1,5,3,4).
- Otherwise use (0,1,3,5,4).

The 144 positive feasible rank states (plus empty/trivial ranks) are checked by the literal finite certificate [LadderInterior11.lean](../sims/LadderInterior11.lean), using ordinary decide kernel reduction (no custom axioms, propext only). The check independently enumerates every variable mask, tests connectivity by bitset BFS, enumerates the explicit order, and verifies the complementary exchange criterion for every ordered pair.

If an exceptional pattern survives at the base, only one can survive: h>=3, so its fixed suffix on the rectangle side is nonempty and the opposite side empty. The root mate is deleted. For E_+, L=0,R=3, d=3, and its variable mask is 50 (vertices 1,4,5); for E_-, L=3,R=0,d=3, and the excluded variable mask is 35 (vertices 0,1,5). The same explicit order, after omitting the designated mask, works. In fact each of these two residual families has a single allowed set. Both are separately kernel checked in the same Lean file.

This completes the proof by induction on the variable ground set: at every outer split both children are covered by the same state invariant; their cross exchanges hold; the constant terminal families have explicit shellings. No assertion about a growing computational search is used.

## 3. Application to the cyclic rooted blocks

Use the prior general reduction with vertex order u, a (rung mate), then columns. Its path-rooted ordinary blocks, normal cross exchanges and exceptional tail are already proved for every k>=5 with k<=2n-5. We only need the first rooted family (u included) and the second (a included, u excluded, E excluded).

For n>=2k, let the root window consist of column offsets -(k-1),...,+k-1 from column 0. It is a proper path of columns with no end-to-end adjacency. A connected k-set containing the root cannot use any vertex outside that window: every included vertex can be reached from the root in at most k-1 graph edges, hence at most k-1 column steps. In the second block all exceptional patterns also lie within the window, since k<n precludes winding exceptions, leaving only the even one-sided rectangles. Thus any variable outside the window belongs to no forbidden pattern, so its containing block is the uniform family. Peel all outside variables with containing-first pivots (any swap using such an incoming vertex remains allowed). The residual graph in the window is a path ladder. A possible Mobius row flip can be removed by transporting row labels along this path. Apply the interior-rooted path theorem, with root mate present for the first block and absent for the second, and with precisely the rectangle patterns excluded in the second.

At n=2k-1 the window comprises the whole column cycle, and its two extreme columns are adjacent. Both extreme columns are at cyclic column distance k-1 from the root. A connected k-set containing the root cannot contain vertices of both extremes: a path in that set from the root to the first reached extreme has at least k-1 edges and uses all k vertices, leaving no vertex of the other extreme. Deleting the two rails between the extremes therefore does not change the connected rooted k-sets. The exceptional rectangles never meet these extremes. After this deletion the same path proof applies.

The first two blocks are now shelled, and concatenating with the ordinary blocks and exceptional tail from the general reduction yields the claimed full shelling. This proves the stated unbounded sparse range for both twists.

## 4. Replay and limitations

[interiorroot_check.py](../sims/interiorroot_check.py) independently verifies the 146 nontrivial base states, 491 allowed masks and 1161 earlier/later comparisons. It also checks the actual forbidden-profile split conditions and terminal contraction across 539 finite path cases through eight columns (both root-mate states, every interior root, all ranks, with and without the even exclusions where appropriate), 31,076 nontrivial recursive states; all PASS. The uniform proof is analytic except for the fixed base table. Lean verification checks the base mask families, not the unbounded graph/topology bridge, which is established in the prose proof above.

This theorem does not prove shellability in the dense window n<2k-1. In particular it does not resolve Question 9.3 in full. It is complementary to the fixed-rank computational extensions by Agents 132 and 82, since k can now be arbitrarily large under a linear sparsity bound.
