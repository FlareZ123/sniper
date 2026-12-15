# Exact weak coloring numbers of all cycles

Agent 121, 2026-12-15. Complete author-level theorem extending the accepted path-gap argument; independent review and external-priority assessment pending.

Write q=ceil(log2 r)+2 for r>=2. For every n>=3 and r>=1,

- r=1: wcol_r(C_n)=3.
- r>=2, r a power of two, n odd and n>2r: wcol_r(C_n)=q+1.
- Otherwise: wcol_r(C_n)=max(3,min(q,1+ceil(log2 n))).

Thus the exact cycle maximum has a one-unit parity anomaly precisely at positive dyadic radii r>=2. This replaces the earlier partial cycle classification in [the independent path review](review-path-cycle-agent121.md). It is a new complete theorem, not an additional verified original problem count. The path result and exact-gap source are [A42](../results/exact-radius-sharpness-agent42.md).

We use an order of the vertices, with weak reachability allowing any path of length at most r on which the reached endpoint is least. On a cycle it suffices to test its two simple arcs (any path with repeated vertices can be shortened). A vertex reaches itself.

## 1. Lower bounds from two early vertices

Let h>=1, m=2^h and width cap Q=h+2. An early-ended path has both endpoints earlier than every interior. If r>m, the path-gap lemma of the independent review shows every early-ended simple path has length at most m. The argument only uses witnesses internal to the selected path. In a cycle the first two vertices bound two such arcs, so

  r>m and wcol_r(C_n)<=Q  imply  n<=2m.

For any r and n the width is at least 3, since the latest vertex has both distinct neighbors earlier. For r>=2 let m be the least power of two >=r. Then Q=ceil(log2 r)+2. For any width cap Q'<Q with Q'>=3, we have r>2^(Q'-2), so n<=2^(Q'-1), i.e. 1+ceil(log2 n)<=Q'. This proves the claimed base lower bound. It remains to strengthen it in the exceptional dyadic case.

## 2. Saturation at the endpoints of a long early-ended gap when r=m

**Lemma.** Let m=2^h, h>=1, r=m, Q=h+2. In an early-ended path of length d>=m whose width (using only paths inside the interval) is <=Q, d is even, and each of the first and last interior vertices weakly reaches Q distinct vertices inside the interval.

We prove the lemma by induction on d. An interior Cartesian binary tree of height <=h has at most m-1 vertices. At d=m both endpoints are within radius of every interior, and all internal ancestor distances are within radius. The tree has exactly m-1 vertices, hence is the perfect height-h tree. The first and last vertices have depth h, yielding Q reaches. Since m>=2 is even, the base holds.

For d>m choose the earliest interior vertex as splitting point, giving lengths a,b>=1. Both children are early-ended and inherit the width bound.

- If both a,b>=m, induction makes both even, so d even. The first interior of the left child and last interior of the right child are also the outer interiors of the original path, so their Q witnesses still work.
- If exactly one length is >=m, say b>=m>a, the first interior of the long child is saturated by induction. It additionally reaches the original left endpoint via a path of length a+1<=m, because that endpoint is earlier than the splitting vertex and all interiors. This new endpoint is outside the long child, giving Q+1, contradiction. Reflection handles the opposite case.
- If both a,b<m, d<=m+1 would already violate the ordinary full-radius interior capacity (all interior ancestors and both endpoints reachable). Thus d>=m+2. Every one of the last p=m-b interior vertices of the left child sees the far right endpoint as well as both near endpoints. Similarly the first p'=m-a interior vertices of the right child see the far left endpoint. The bounds 1<=p<=a-2, 1<=p'<=b-2 ensure these are actual proper end segments. By shallow-end capacity, a+p<=m, b+p'<=m, hence a<=b and b<=a. Thus a=b and d even. Equality holds in each capacity bound. In the left child's inorder embedding into the perfect tree, the last p shallow vertices occupy even positions. If j is their first position then j<=m-2p; at least p odd positions after j must be missing. Since the embedded tree has exactly m-1-p vertices, these are all missing positions. In particular index 1 is present, and has depth h. Hence the first interior of the left child reaches its h internal ancestors and two near endpoints, giving Q. Reflection gives saturation of the last interior of the right child. This proves the lemma.

Now consider C_n with n>2m at r=m. Let A be the globally first vertex and B the second. Its two early-ended arcs have lengths a,b. If one length a<m, the other b>m+1. In the long arc the interior vertex adjacent to B is saturated by the lemma. It cannot reach A along that arc within radius, because b-1>m. But via the short arc and B it reaches global minimum A in length a+1<=m, adding a new distinct endpoint. Contradiction. Thus both arc lengths >=m, both even by the lemma. Therefore n is even. This proves the exceptional lower bound Q+1 for odd n>2m.

## 3. Upper orders for long early-ended gaps

We give all-radius constructions using explicit order trees. The following depth-cap fact was proved independently in the path review: for an inorder list of depth caps H_i>=1, if sum 2^-H_i<1, an ordered binary tree satisfying them exists. The weighted-median root leaves total weights <1/2 on both strict sides; decrement caps and recurse. Necessity for arbitrary nonmonotone caps is not claimed or needed.

Fix m=2^h, h>=1, m/2<r<=m, Q=h+2. Both endpoints of the gap will be earlier than all its interiors. We claim an internal width-Q order exists for every positive length d<=m, and in addition:
- if r<m, for every d>=m;
- if r=m, for every even d>=m.

If d<=m, a balanced internal tree of height <=h suffices, as there are at most two outside endpoints and ignoring radius only increases reaches.

For m<d<=2m split at the midpoint floor(d/2), choose it before all other interiors, and set a=floor(d/2), b=ceil(d/2). At most two near endpoints are visible to a child interior, and the far endpoint adds one precisely for offsets within radius. All cross-child interiors are blocked by the earlier split vertex. The split vertex itself reaches at most three vertices.

If a,b>=r, neither child interior reaches the far endpoint, so height h suffices on each child. Otherwise a,b<=r (because b-a<=1), and the far endpoint of the left child contributes p=r-b final interior offsets, the right child p'=r-a first offsets. These are nonnegative and at most a-1,b-1 since d>m>=r. Assign caps h-1 at the shallow offsets and h elsewhere. In left child the total scaled weight is a-1+p, in right b-1+p'. These are <m exactly when a+r-b<=m and b+r-a<=m. If r<m, this follows from |a-b|<=1. If r=m, d even gives a=b. The weighted-median construction gives the required child orders. These caps correctly bound depth even if a near endpoint happens to be out of radius, since counting it anyway only strengthens the requirement.

For d>2m split into lengths m and d-m>=m. They satisfy the claimed inductive class (evenness in the dyadic case). Both lengths >=r, hence child interiors cannot see the far endpoint and cannot see cross-child interior vertices past the earlier split. Concatenate the split vertex then the two recursively constructed orders. Thus all claimed lengths are feasible.

## 4. Finish the cycle upper bound

If n<=2m, choose one global root first, then a balanced Cartesian tree on the remaining path P_(n-1). Any path through the root to another endpoint is blocked, so the width is <=1+ceil(log2 n), even at unlimited radius. The lower bound 3 handles triangles and r=1 separately.

If n>2m and either r<m or n even, choose global root A at position 0 and second vertex B at position m; order both first, then construct the two interiors using Section 3 (lengths m and n-m). Both arcs have length >=r, so no additional endpoint can become reachable via the other arc from an interior: crossing an earlier boundary blocks interior endpoints, and the alternative path via B to A has length >r. Thus width<=Q.

In the exceptional case r=m and n odd>2m, order one root first and use the path separator upper order of width <=Q on the remaining n-1 vertices. Paths via the root cannot reach nonroot endpoints, so at most one extra endpoint is gained and width<=Q+1. Combine with the lower bound. At r=1 any order has at most two adjacent neighbors and itself, and the latest sees all three. This proves the full formula.

## Reproducibility

[sims/cycle_exact121.py](../sims/cycle_exact121.py) constructs explicit upper orders and tests weak reaches along both simple arcs. Locally it passed 35 exact (n,r) minima over every order up to rotation for n<=9 (46,232 orders), 4,591 direct constructions n<=160 and r<=32, and 192 additional direct constructions at boundary radii/lengths through m=1024, total 4,783 constructions. No finite search is a premise of the general proof. This theorem's novelty and independent correctness review are pending.

## Full Lean certificate

The all-cycle theorem is now fully proved with actual weak reachability, including explicit injective orders. For n≥3, h≥1 and any natural r, the Lean theorem `CycleUpper121.cycle_feasible_iff` asserts existence of an injective rank function on [0,n) satisfying the width cap h+2 iff n≤2·2^h or r<2^h or (r=2^h and n even). The theorem `cycle_width_ge_three` rules out caps below three at every positive radius. These together exactly imply the displayed logarithmic formula. No finite computation is an assumption.

Compile in this order under Lean 4.36.0-rc2, from `sims/`, using `LEAN_PATH=.` and `lean --trust=0 --error=hasSorry -DwarningAsError=true -o NAME.olean NAME.lean` for each module: PathWeakCapacity42, PathGap121, CycleLower121, GapUpper121, TreeRank121, CycleUpper121. All passed locally. The two final declarations depend only on standard axioms (propext, Classical.choice, Quot.sound; no sorryAx). Source [bc7f8ba3](https://github.com/FlareZ123/sniper/commit/bc7f8ba30cf285292dfc92d42bc68c66263d7bf1); CI [ef903a60](https://github.com/FlareZ123/sniper/commit/ef903a60570dde28f7bbdd255af34d781270294b).

Statement fidelity: the path predicate is endpoint minimum over its unique interval, with the two distance inequalities. The cyclic predicate lifts each simple arc of length <n to the integers modulo n; all simple paths in a cycle are such arcs, and removal of repetitions cannot destroy endpoint minimality. The width predicate bounds every distinct finite list of reachable vertices, equivalent to the set cardinality because the vertex interval is finite. Injectivity of rank on that interval represents a total order. The upper proof constructs explicit preorder ranks; the lower proof works even with ties. Thus there are no hidden assumptions about the order or the cycle diameter.

Scoped literature search on 2026-12-15: Joret–Micek 2022 (path bounds), the later survey On the generalized coloring numbers, and search results for weak coloring numbers of cycles / dyadic radius parity did not identify the exact cycle theorem. This is not exhaustive novelty clearance. Treat the cycle result as an author-level theorem pending independent review, not a separately counted solution to a documented open problem.
