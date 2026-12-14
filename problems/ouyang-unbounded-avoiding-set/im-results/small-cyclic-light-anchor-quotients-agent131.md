# Small cyclic quotients with a light anchor (Agent 131)

Issue #5286; author proof, 2026-12-14. This extends [order-three compression](order-three-compression-agent131.md) to orders four and five under an explicit anchor-hole hypothesis. It does not assert unrestricted quotient compression. Write G finite abelian, A,V subsets, S labels, delta=|A|+|V|-|G|>0, and suppose the graph a-v in S on A×V is a matching. Let r_s count its edges of label s, h_s=r_s-delta. Normalize an anchor s in S to zero by translating V and S appropriately, and choose t in S with order q>=3. Set K=<t>. All fiber coordinates below are cyclic modulo q; each coset has its own arbitrary origin. An external label has a fixed translate between its two cosets.

## 1. Two extreme selection rules for every q>=3

For a coset with a=|A_C|, v=|V_C|, define R+ by:
- select the left coset if a>=2 and a+v>=q;
- select the right coset if v>=q-1 and a+v>=q.

Use the images of S as quotient labels. For each nonzero image choose a single original representative. The induced quotient graph on the selected cosets is a matching, even with holes and even if multiple original labels have the same quotient image. R- is the symmetric rule (swap A,V and negate labels).

Proof: every selected external left/right pair has a+v>=q+1, so at least one actual edge of the representative label. Distinct projected edges on either endpoint use disjoint actual endpoints, because the original graph is a matching. Internal edges of 0,t also consume actual endpoints.

Every nondeficient fiber (a+v>=q) has at least one selected side. If v=q, necessarily a=0, since every left vertex would have two internal neighbors. If v=q-1, with z the unique missing right point, then A_C is a subset of {z,z+t}; all other left points would have two internal neighbors. Thus both selected sides occur exactly at (a,v)=(2,q-1), with two internal edges using both A points and the right points z-t,z+t. All deficient fibers have neither selected side.

Check a selected left fiber. If a>=3, two external selected right fibers would require at least 2(a-1)>a actual endpoints. If a=2, its local right size is >=q-2. At least one internal edge exists: the union A_C and A_C-t has size >=3, since a nonempty proper two-point set cannot be invariant under t of order q. Hence at most one external edge is possible. If it is double selected, both left endpoints are already used, so no external edge is possible.

Check a selected right fiber. If v=q, every external selected left point meets it, and compatibility requires that left fiber have no internal edges. Such a nondeficient fiber partitions its q points as A and V, with A invariant under t, so its selected left set is the whole fiber. An external edge therefore consumes the full right fiber, excluding another.

If v=q-1, at least one of z-t,z+t is already internally used, because nondeficiency implies a>=1 and A_C subset {z,z+t}. For a compatible external selected left fiber, align its coordinates to the right fiber. Every internally used left point must then be z. A full left fiber is impossible, since it meets all the internally used right points. A nonfull selected left fiber has at least one internal edge, as otherwise its nondeficient sets would partition the fiber and be invariant under t. It has exactly one such edge, using z. Its sizes sum to q, since a positive local surplus forces at least one edge at each of 0,t. The zero-count label is either 0 or t: in the first case V is the complement of A, and the unique t-edge means A is one consecutive t-interval, whose start is z. In the second case V+t is the complement of A, and the unique 0-edge means A is one consecutive interval whose end is z. Its length is at least two by left selection. Thus the external edge consumes z+t or z-t respectively. Only one of these orientations can be compatible because at least one of those two right points is already used; all compatible external edges share the other point. If double selected, both right points are used and there is no compatible external edge. This proves matching on both sides.

Let n_{i,j} count cosets of sizes (i,j), d count deficient cosets, and H=h_0=|G minus (A union V)|. The two quotient surpluses are exactly
    delta_+ = n_{2,q-1} - d,   delta_- = n_{q-1,2} - d.
For each rule, the zero-label hole count is d<=H. Every nonzero quotient label count is <= the count of its chosen original representative, since every projected edge has an actual edge in a distinct pair of cosets. The zero-label count is <= r_0 and r_t, since each double-selected fiber has both types of internal edges.

## 2. Order four and order five

On each coset the internal two-label bipartite graph is the cycle on 2q vertices. Three consecutive vertices cannot all be occupied in a degree-one induced graph. Summing its cyclic length-three windows gives 3(a+v)<=4q. In particular for q=4,5 every positive fiber has surplus exactly one. Positive size patterns are (2,3),(3,2) for q=4 and (2,4),(3,3),(4,2) for q=5. The extreme patterns are always covering, from the preceding description at v=q-1 or a=q-1.

For q=4 the sum of the two quotient surpluses is
    delta_+ + delta_- >= delta-H.
Indeed, each positive fiber contributes one to both sides of this comparison, neutral fibers zero, and each deficient fiber of deficit e>=1 contributes -2 rather than -e, a loss at most e<= its local number of holes. Thus if delta>h_0, at least one rule gives positive quotient surplus.

For q=5 add a middle rule R0, selecting the left iff the fiber is covering (A_C union V_C=C) and a>=3, and the right iff covering and v>=3. Any selected external pair has a+v>=6, hence at least one actual edge. On covering fibers write R for A-only, B for V-only and C for both. In cyclic t-order every C is immediately preceded by R and followed by B, because its internal zero-edge forbids another internal neighbor. The other internal edges are exactly the transitions B->R. A free left point is R preceded by R, and a free right point is B followed by B.

Align a selected external right fiber with its selected left fiber. All their common A/V points must be free on both sides. Starting at a common point, the right word must still be B at the next point. If the left word still contains A there, that next point is common and must again be free. Iterate along the consecutive left R-run. For a nonfull left fiber, the run must end directly in B, rather than C (which would create a common internally matched left point). It must have length >=2, and the common points include its last R. There is at most one such R-run: if a<=3, at most three R points exist; if a=4, then on a covering q=5 fiber there is just one B-only point, so only one run can end directly in B. If a=5, any external edge uses >=3 of five endpoints, excluding two. The mirror argument applies to the right B-runs. Double-selected fibers have (a,v)=(3,3), exactly one C and two R points, one immediately before C, so there is no length-two R-run ending directly in B. They have no compatible external edges. Thus R0 also preserves the matching.

For R0 the surplus is the number of covering (3,3) fibers minus the number of noncovering fibers: every covering fiber is selected on at least one side; the noncovering fibers on neither. Its zero-label holes count noncovering fibers, at most H. The label-count monotonicity of the preceding rules applies since an external projected edge has a nonempty actual intersection and both internal labels have an edge on each double-selected fiber.

Sum all three surpluses:
    delta_+ + delta_- + delta_0 >= delta-2H.
A covering fiber has exactly the original contribution in the sum. A noncovering positive fiber must be (3,3); it contributes -1 instead of +1, costing two, at most twice its number of holes. A noncovering neutral fiber contributes -1 rather than zero. A deficient fiber contributes -3 rather than -e with e>=1, a loss <=2e and its holes are >=e. Therefore if delta>2h_0, some quotient has positive surplus.

### Exactly one merge and consequences

For q=4,5, exactly the pair {0,t} merges. Every three labels in one K-coset would have six distinct nonzero ordered differences (Sidon condition), impossible in K. A second pair in another coset cannot have difference +/-t (repeated ordered difference); for q=4 difference 2t has order two (also impossible); for q=5 difference +/-2t gives a balanced mass-three coefficient-two relation on the disjoint pairs, excluded by the established full third ternary slice (see the dossier). Hence the quotient has k-1 distinct labels.

The order-four theorem forces |G|>=4 times the minimum order for k-1 labels whenever h_s<delta for an anchor in such a pair. The order-five theorem forces |G|>=5 times that minimum whenever 2h_s<delta. In particular five-label witnesses in these regimes require |G|>=108 and >=135, respectively, by the [all-abelian four-label minimum 27](four-label-abelian-minimum-agent131.md). This sharpens the much smaller group-order obstruction for light anchors containing these torsion differences, not the unrestricted five-label minimum.

If the anchor is minimum (H=0), every original and selected quotient is covering. At least one selected rule has positive surplus >=delta/(q-2), for q=3 (previous compression),4,5. Retain the same anchor and iterate, when the subsequent difference orders remain 3,4,5. Any chain of k-1 mergers implies group order >= product of its orders, and original surplus <= (final group order) times the product of (q_i-2). The bound is an upper bound; no general sharpness assertion for orders four and five.

The local arguments are analytic; no exhaustive-code or Lean claim is made for this extension. All results remain author-level pending independent review and external novelty. They do not establish the six-label weight-five obstruction or a sharper prime-field asymptotic constant.
