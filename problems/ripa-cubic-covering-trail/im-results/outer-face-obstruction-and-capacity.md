# Capacity and opposite-face obstruction for cubic covering trails

Status: proved analytically below; independent review and literature priority pending. The numerical capacity bound recovers a known lower bound, not a claim of novelty. The structural equality conditions and opposite-face obstruction are new deductions in this investigation. They do not decide existence of a 22-link trail.

## 1. General capacity lemma

Let (n\ge4), (d\ge2), and (G=\{0,\ldots,n-1\}^d). A polygonal chain of (m) closed straight segments in real (d)-space covers at most
[
(n-1)m+1
]
distinct grid points. No restriction on turn vertices is needed.

Call a segment high if it contains at least (n-1) grid points, full if it contains (n), and low otherwise. A supporting line of a high segment has primitive lattice direction in ({-1,0,1}^d): the (n-1) grid points span at least (n-2) primitive steps, and the coordinate range is (n-1). Grid points on such a line are consecutive primitive steps. No line contains more than (n) grid points.

**Turn lemma.** If consecutive high segments have disjoint grid masks, their common vertex (r) is outside the box, integral, and each outside coordinate is (-1) or (n). At such a shell vertex there is a unique supporting line capable of containing (n) grid points. Its far grid endpoint is
[
f(r)_i=\begin{cases}
n-1&r_i=-1,\\
0&r_i=n,\\
r_i&0\le r_i\le n-1.
\end{cases}
]

Proof: equal supporting lines have overlapping masks (each has at least (n-1) points out of at most (n)). For distinct lines, if the turn is in the box and either supporting line has only (n-1) grid points, its box chord has integral endpoints, both on its segment; an end of that segment in the box must be one of these grid points. If both supporting lines have (n) grid points, parameterize by any coordinate varying on both. Other coordinates are constant integers, the parameter itself, or (n-1) minus the parameter. If there is no common varying coordinate the intersection is integral. Otherwise, a nonintegral intersection of distinct lines is possible only at the central value ((n-1)/2); a segment ending there contains at most (lceil n/2\rceil<n-1) grid points. Thus an inside turn would give a shared grid point.

At an outside turn choose an outside coordinate as parameter (t), varying on both lines. The coordinate functions of high lines are constants in (0,\ldots,n-1), or (t+a) with (a\in\{-1,0,1\}), or (-t+b) with (b\in\{n-2,n-1,n\}); these bounds follow from the (n-1) consecutive grid points. For (t\notin[0,n-1]), functions of opposite nonzero slopes cannot coincide. Distinct lines must differ in at least one coordinate function. Equality of these functions at the intersection therefore requires a constant and a nonconstant function to coincide, forcing integral (t=-1) or (t=n). This applies to every outside coordinate and makes all coordinates integral. Orient each line inward from the turn. A full line must vary exactly the outside coordinates, since all its varying coordinates traverse the whole grid interval and must enter at their initial boundary one step after the turn. Its far endpoint is the displayed (f(r)).

**Transport lemma.** A high, nonfull segment with both endpoints shell turns of disjoint consecutive high masks preserves (f): if its endpoints are (r,s), then (f(r)=f(s)).

Proof: orient the primitive direction (v) from (r) to (s). The outside coordinates (A) of (r) enter at step 1. Any moving coordinate already inside at (r) must be on its inward boundary, in a set (B), in order to have (n-1) consecutive grid points. Since both endpoints are outside and the segment contains grid points, they are on opposite ends of the box chord. The line cannot be full (it would cover all (n) points). Consequently (B\ne\varnothing); the points at steps (1,\ldots,n-1) are the grid chord, and (s=r+nv), because a further step would leave the permitted shell. The outside coordinates of (s) are exactly (B). On (A), the coordinate of (s) is the far endpoint used in (f(r)); on (B), the far endpoint used in (f(s)) is the original boundary at (r); other coordinates are unchanged. This proves the identity.

**High-run bound.** A run of (k) high segments covers at most ((n-1)k+1) points. If there are (F\ge1) full segments, between any consecutive two full segments in the run there is at least one intersecting pair of masks. Indeed, if some consecutive pair intersects, that suffices. Otherwise all intervening turns are shell turns and the transport lemma implies the two full segments share the same far point. Choose one such overlap edge per gap between successive full segments, on the indices of segments. The intervals for successive gaps meet only at a possible common full index, so these edges form a forest with (F-1) edges. Root each tree and count vertices from parent to child: each nonroot mask contributes at most its size minus one. The union is at most ((n-1)k+F-(F-1)=(n-1)k+1). If (F=0), the sum of sizes already bounds the union by ((n-1)k).

Finally, split the chain into (R) nonempty high runs separated by (L) low segments. Then (R\le L+1). The union size is at most
[
(n-1)(m-L)+R+(n-2)L\le(n-1)m+1.
]
The case of no high runs also satisfies this inequality.

### Consequences for (4^3)

For 21 links, coverage 64 saturates the capacity bound. Every low link has exactly two grid points, low links are isolated and cannot be end links, every high run contains a full link and attains its run capacity, and there is no overlap between separate high runs or low masks. Thus a 21-link solution may be searched exclusively on supporting lines determined by two grid points. This is **not** valid for 22 links.

Every prefix of length (k) of a 21-link solution has either (3k) or (3k+1) grid points, by applying the capacity bound to the remaining suffix. For 22 links a prefix must have at least (3k-3) points.

More precisely, for (n=4), write (c_i) for the cardinality of a low mask and (U_j) for the mask union of a high run of length (k_j). Define the overlap between these components as their summed cardinality minus their union cardinality. The exact deficit from (3m+1) is
[
(L+1-R)+\sum_{i\,\mathrm{low}}(2-c_i)+\sum_{j\,\mathrm{run}}(3k_j+1-|U_j|)+\mathrm{overlap}.
]
All summands are nonnegative. For any 22-link solution this sum is exactly 3. This gives a global branch-and-bound budget independent of the rational vertex restriction.

**Low-link budget.** If s links contain exactly one grid point and e links contain none, then the low-link term is at least s+2e. Consequently every 22-link covering satisfies s+2e <= 3. Thus there are at most three singleton links, at most one empty link, and an empty link can coexist with at most one singleton. The residual budget 3-s-2e must pay for the separator defect (L+1-R), all high-run capacity defects, and all overlap between low masks and high-run unions. If s+2e=3, all those other defects vanish. This is an exact structural reduction for the remaining non-rich-link cases, not a proof that they are impossible.

## 2. Opposite-face obstruction

**Theorem.** A covering chain of at most 22 links for (G=\{0,1,2,3\}^3) cannot contain eight selected full segments, four lying in the plane (z=0) and four in (z=3), whose grid masks are pairwise disjoint. The same holds for any choice of coordinate axis.

Proof. The eight selected segments cover the entire two outer faces. By the turn lemma, two disjoint full masks cannot be consecutive: an outside turn admits only one full supporting line, and an inside turn would share a grid point. Pad with arbitrary extra links at a free end if necessary to make 22 links. There are then 14 unselected segments, in seven nonempty interior blocks between selected segments and two possibly empty end tails. Orient either tail away from its selected outer segment.

Label an unselected segment (H_j) if it lies entirely in plane (z=j), for (j=1,2), and (B) otherwise. (A degenerate segment at a middle plane receives the corresponding label.) Write (h_j) for the count of (H_j) segments, (r_j) for the count of their maximal runs within the blocks and tails, (t_j) for the number of these runs terminal at a free tail end, (H=h_1+h_2), (R=r_1+r_2), and (B=14-H) for the number of bridge-labeled segments.

Each interior block begins and ends with a (B), and between any successive horizontal runs there is a (B), because different middle planes are disjoint. Each nonempty tail begins with a (B). Hence
[
 B\ge7+R,\qquad H+R\le7.
]
A bridge adjacent to an (H_j) run meets plane (j) only at the common endpoint and contributes no new grid point beyond that run. Distinct runs of the same plane have distinct adjacent bridges: an (H_j,B,H_j) pattern would force the middle segment to lie in that same plane. Therefore at least (2r_j-t_j) distinct bridges cannot contribute new points to plane (j).

Any pair of consecutive coplanar horizontal segments covers at most seven grid points: if both are full they overlap by the turn lemma, and otherwise their total cardinality is at most seven. A horizontal run of length (ell) therefore covers at most (4ell-\lfloor\ell/2\rfloor) points. Other bridges contribute at most one point each to plane (j). To cover its 16 grid points, it is necessary that
[
16\le4h_j-\sum_{\ell\text{ in runs of }j}\lfloor\ell/2\rfloor+B-2r_j+t_j.
]
If (h_j=0), there are at most 14 points on its plane. Thus both (h_j\ge1). If (h_j=1), at least one adjacent bridge is wasted, so its plane has at most (4+B-1=17-H\le15) points. Hence both (h_j\ge2). Since (R\ge2), the bound (H+R\le7) leaves (H=4) or (5).

If (H=5), necessarily (R=2), with one plane having two consecutive horizontal segments. This plane covers at most (7+9-1=15) points, impossible. If (H=4), both (h_j=2), and their horizontal contribution is at most (6+r_j). With (B=10) the bound is (16-r_j+t_j). Equality is necessary, so (r_j=t_j) for both planes. All runs must be terminal at free tail ends; the two tails therefore each contain exactly one run of two horizontal segments in different planes.

All seven interior blocks now consist solely of bridges. Nine bridges are mandatory (seven interior, two tail predecessors), leaving exactly one extra bridge. Equality in the plane counts also forces every bridge not adjacent to the run in a plane to meet that plane at a new grid point. Thus every interior bridge and any extra leading tail bridge crosses both middle planes. There are two cases.

1. All seven interior blocks have one bridge each. Each such bridge goes between opposite outer planes. Seven flips imply the two tails start on opposite outer planes. One tail consists of a bridge then two horizontals; the other consists of two bridges then two horizontals. The single bridge must meet the other middle plane too, so its horizontal run lies on the farther middle plane. The other tail has its horizontal run in the different middle plane, also farther from its own start. WLOG the double-bridge tail starts on (z=3) and ends its bridges on (z=1). Its first bridge must cross both middle planes, ending at height at most 1; its second bridge cannot meet plane 2 on its way to height 1. Contradiction.

2. One interior block has two bridges; the others have one. Both bridges in that double block must cross both middle planes. Its outer endpoints must be on the same outer plane: going from 0 to 3 would require the intermediate vertex simultaneously at height at least 2 and at most 1, and the reverse is identical. The six other blocks flip planes, so the two tails begin on the same outer plane. Each tail has one bridge then two horizontals. Each bridge must meet the other middle plane, forcing both runs to lie in the same farther plane. But the runs lie in different planes. Contradiction.

Both cases are impossible. The proof uses only segment geometry and cardinality and does not rely on any computer search or restriction to intersection vertices.

### Search implications

This eliminates an entire natural 22-link construction class: cover the two opposite outer faces by four full disjoint rows each, connect these rows in any order, and cover the middle layers with the remaining links, anywhere in the chain. It is stronger than excluding just alternating 15-link row spines and their 7-link tails. A global witness must avoid this pattern on **every** coordinate axis. Seven or fewer such disjoint full segments on a pair of faces, or overlapping full masks, remain possible. This is a structural obstruction, not a proof of the global 22-link lower bound.

