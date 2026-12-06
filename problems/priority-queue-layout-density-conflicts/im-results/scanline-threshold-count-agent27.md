# Threshold scanline algorithm for coloring mixed grounded Ls

Agent27, 2026-12-06. Companion to issue #4042. Author-level proof and executable tests; independent review and external-priority assessment pending.

## Result

Let G be the actual intersection graph of a represented family of n grounded L-shapes, each with a positive-width horizontal segment at the top of its vertical stem, the stem rooted on a common ground line, and its horizontal segment extending either left or right. Coordinates may tie. For closed intersection semantics, the deterministic endpoint perturbation below preserves G. Let O be the **proper overlap graph** of the resulting intervals of horizontal projection: two vertices are adjacent exactly when their endpoints alternate. O is a circle graph, not in general a subgraph or supergraph of G.

For k labeled colors, arbitrary per-vertex lists, and t=tw(O), the number of proper list colorings of G, including zero, can be computed in

    O(n^3 + n k^(t+1) (n+1)^k poly(k,t,log n))

arithmetic operations, plus polynomial-time coordinate preprocessing. The table integers have O(n log(k+1)) bits. In particular for each fixed k the problem is FPT in t, and for k=3 and t=O(log n) it is polynomial; t=O(log^2 n) gives n^O(log n). These are bounds in terms of **projection overlap treewidth**, not the ordinary treewidth of G. The proof in fact uses the computable scanline-triangulation width w defined below and works unconditionally with k^w, regardless of the cited treewidth identity.

The same counting algorithm handles arbitrary additional local predicates on the vector of minimum heights of intervals of each color covering a prescribed endpoint gap. At most one Boolean table per gap is needed (conjoin multiple predicates), with at most (n+1)^k entries each. A count is weighted or constrained only if the corresponding predicate or vertex-color weight is specified.

The one-sided grounded-L model of #4042 is a special case, so this gives an exact restricted algorithm for fixed-order PQ recognition for any k. It does NOT settle general #4042: O can have arbitrary treewidth even on a colorable input, and the bound is not claimed to improve the general algorithm of A11 when t is large.

## 1. Geometry and ties

For a shape v write [l_v,r_v] for its projection, h_v for its height, and a_v in {l_v,r_v} for its stem anchor. In the actual closed intersection model, distinct u,v meet if and only if one of the following holds:

* a_u=a_v (coincident vertical stems);
* l_u <= a_v <= r_u and h_u <= h_v, or the symmetric condition;
* h_u=h_v and the horizontal intervals intersect.

The proof permits h=0 and assumes l<r. It does not purport to represent multi-tooth shapes or vertical-only shapes by this formula.

Replace endpoint coordinates by distinct ranks 1,...,2n, preserving their order at different coordinates. At each tied coordinate order all left endpoints before all right endpoints. Order left endpoints as free left endpoints first, then anchored left endpoints in **nondecreasing** height. Order right endpoints as anchored right endpoints in **nonincreasing** height, then free right endpoints. Remaining ties are broken by vertex index. Heights are unchanged, then order-compressed into {0,...,n-1}, retaining equality.

This preserves closed interval intersection (left endpoints precede right endpoints at a touch). For an anchor a_v tied to a free endpoint of u, the order ensures that a_v is strictly inside the perturbed interval of u whenever it was in the closed interval. An anchor tied to an opposite-side anchor of u is also strictly inside u's perturbed interval. If two coincident anchors are both left endpoints, the earlier one has no greater height and its horizontal segment hits the later stem. If both right endpoints, the later one has no greater height and its horizontal segment hits the earlier stem. In either case their former coincident-stem edge is retained. No nonedge is created: every new membership or overlap entails the old closed membership or overlap, and only the stated formerly adjacent coincident-anchor pairs can lose a membership. Equal-height horizontal contacts remain by preserved interval intersection. Hence the rank representation is equivalent to G.

In the rest, endpoints are distinct and intervals have positive width. A gap p in {0,...,2n} is after endpoint p and before p+1, with exterior gaps 0 and 2n.

**Nested threshold lemma.** If l_u < l_v < r_v < r_u, then u and v intersect if and only if h_u <= h_v. Indeed the anchor of u lies outside v, the anchor of v lies strictly inside u, and the equal-height case is included. This is independent of the two orientations.

Thus for an endpoint arc (a,b] and any interval entirely outside its endpoints (neither endpoint inside), the interval is either disjoint from all intervals internal to (a,b] or contains the entire arc. For a containing interval, the nested threshold lemma gives all its conflicts with internal vertices by one scalar threshold. Intervals internal to disjoint arcs are nonadjacent. These facts are what the circle-graph treewidth alone would not give for arbitrary extra edges.

## 2. Scanline triangulation

View the intervals as chords of a circle, with endpoints in their rank order. Put a scanpoint between consecutive endpoints. For convenience split the exterior gap into two scanpoints numbered 0 and 2n; no chord endpoint lies between them in the exterior arc. A binary triangulation of the polygon is represented by recursively splitting each arc (a,b] of at least two endpoints at some c with a<c<b.

Let B(a,b) be the intervals with exactly one endpoint in (a,b]. For a split define

    T(a,c,b) = B(a,b) union B(a,c) union B(c,b),
    D(a,c,b) = T(a,c,b) minus B(a,b).

The triangle bag T contains precisely the chords with endpoints in two different sectors (a,c], (c,b], and the exterior of (a,b]. The set D is the chords internal to the parent but split across its children. The weight of a triangle is |T|; a one-endpoint arc leaf has boundary size 1. Every internal vertex is introduced into exactly one D, at the split separating its endpoints. At the root (0,2n], boundary is empty.

Let w be the minimum over such triangulations of the maximum triangle weight or leaf boundary size. This width is computed in O(n^3) time. Precompute J(a,b), the number of intervals wholly internal to (a,b], in O(n^2) time by increasing b for each a: each newly included right endpoint adds one iff its left endpoint exceeds a. The number of parent boundary chords is b-a-2J(a,b). The number of split internal chords is J(a,b)-J(a,c)-J(c,b). Their sum gives

    q(a,c,b)=b-a-J(a,b)-J(a,c)-J(c,b)=|T(a,c,b)|.

Set W(a,a+1)=1 and compute

    W(a,b)=min_{a<c<b} max{W(a,c),W(c,b),q(a,c,b)}.

Store a minimizing split. The root value is w; its recursion has 2n leaves and 2n-1 internal triangles (empty n is trivial).

**Treewidth connection (prior result).** The scanpoint-triangulation characterization for chord diagrams of circle graphs is due to Ton Kloks: the minimum maximum number of chords crossing a triangle in a scanpoint triangulation is tw(O)+1. See Kloks, *Treewidth of Circle Graphs*, technical report (1993), Theorem 2.1 / triangulation characterization, [PDF](https://pure.tue.nl/ws/files/4250836/398379.pdf); journal version, *International Journal of Foundations of Computer Science* 7 (1996), DOI [10.1142/S0129054196000099](https://doi.org/10.1142/S0129054196000099). The standard diagram has one scanpoint per gap; the extra scanpoint in the exterior gap can be inserted by subdividing a boundary side and adding an ear on a one-endpoint arc. At most one chord crosses that ear, so w<=tw(O)+1. For n=1 take w=1 directly. Only this upper bound is needed. The algorithm and proof with directly calculated w do not require the prior result.

## 3. Boundary/threshold invariant

For an arc (a,b], let I be its internal vertices, B its boundary vertices, and let f_B be an assignment of colors 1,...,k to B. The colors may be incompatible with the lists or G[B]; in that case the table is zero. For alpha in {0,...,n}^k, define

    F(a,b; f_B, alpha)

to count colorings f_I of I such that:

1. f_I combined with f_B is a proper list coloring of G[I union B];
2. for every internal vertex v, h_v < alpha_(f_I(v)).

The entry does not impose condition 2 on B. Conceptually alpha_j is the minimum height of already assigned color-j intervals containing the whole arc, or n if none. This is an upper bound on same-color internal heights, not a bound on all boundary heights. The table is defined even for hypothetical alpha unrelated to an actual outside assignment.

An arc leaf has no internal interval, so F=1 for every alpha if its B assignment is allowed; otherwise 0.

For split c let X=(a,c], Y=(c,b], T and D as in section 2. Enumerate all assignments f_T of the k colors to T, skipping assignments not extending f_B, not respecting lists, or having a monochromatic actual edge of G[T]. Require h_d<alpha_(f_T(d)) for d in D. For each child Z with endpoints (s,e], define

    mu_Z,j = min({h_v : v in T, f_T(v)=j, l_v<=s, e<r_v} union {n}),
    alpha_Z,j = min(alpha_j, mu_Z,j).

Child boundary assignments f_BZ are restrictions of f_T. Set

    F(a,b; f_B, alpha)
      = sum_{eligible f_T}
          F(a,c; f_BX, alpha_X) * F(c,b; f_BY, alpha_Y).

This recurrence counts exactly. Any valid parent coloring restricts uniquely to the colors of D and the two sets of child internal vertices. Its restrictions satisfy the child conditions: inherited bounds stay valid; for any additional T chord that contains an entire child, the nested threshold lemma gives precisely its new bound. Conversely, combine a permitted f_T with counted child colorings. Two child-internal vertices from different children have disjoint projections and are nonadjacent. For any child-internal vertex and any T vertex, the latter is either a child-boundary vertex (child checks its adjacency), is disjoint from the child, or contains the child (child checks its new bound). Edges inside T are checked directly. The original boundary and internal color lists are all checked. Inherited alpha applies to all parent-internal vertices, either by the check on D or through the child bounds. There are no other vertices or edges in the parent state. Different assignments of D or child internals produce different parent colorings, and fixed boundary colors are not counted anew. This proves both directions and the multiplication/summation without overcounting.

The desired count is F(0,2n; empty, (n,...,n)). Its nonzeroness decides feasibility. A witness coloring is recovered by retaining a nonzero summand at each state and descending the triangulation.

Implementation can enumerate f_T only once at each triangle, update the matching f_B table for all alpha, and use direct mixed-radix indexing of threshold vectors. Precompute adjacency of G and the relevant endpoint classifications; at most O(n^3) total construction operations with the triangulation. For each of O(n) nodes there are at most k^w triangle assignments and (n+1)^k alpha values; list/pair checks and coordinatewise minimum operations take poly(k,w,log n) overhead (w<=t+1). Counts are nonnegative integers at most k^n for each entry. This proves the claimed bit-polynomial overhead; no reliance on a unit-cost model for arbitrary coordinates or unbounded integers.

## 4. Gap probes, weights, optimization

At a split gap c, every chord spanning c either belongs to T or contains the entire parent arc. A spanning chord of the second kind is represented by inherited alpha; no child-internal chord spans c. The minimum-height vector at this gap is consequently

    rho_j = min(alpha_j, min({h_v : v in T, f_T(v)=j, l_v<=c<r_v} union {n})).

For any supplied Boolean predicate P_c on this vector, restrict the summand to P_c(rho)=1. Every interior gap is split exactly once, so every predicate is evaluated once. The extreme gaps are tested directly at the root. The same induction proves correctness for these added local constraints and for hypothetical outside alpha vectors. Probe indices refer to the normalized representation, not necessarily an original tied geometric gap. An original open gap corresponds to a normalized gap between whole coordinate groups.

Nonnegative integer multiplicative weights per (vertex,color) can be included once on D; the recurrence yields the weighted count, with bit cost polynomial in total weight bit-length and n log(k+1). To optimize a maximum-weight induced k-colorable subset instead, give each vertex an additional skip symbol, exempt skipped vertices from edge and threshold checks, use addition of selected vertex weights on D, maximum over assignments, and addition of the two child optima. The threshold vector needs only the k genuine colors, so the resulting time uses (k+1)^w instead of k^w; infeasible states use minus infinity. These two extensions follow directly from the recurrence and are analytic, not claimed as separate implemented experiments.

## 5. Scope and examples

The dependence on O rather than G is substantive. Take n=3m fully nested intervals, all right-facing, and heights decreasing within each consecutive block of m intervals from outer to inner, increasing between blocks. The threshold lemma gives G=K_(m,m,m) and O edgeless: tw(G)=2m while tw(O)=0. Thus the algorithm handles families of unbounded ordinary treewidth, including dense three-colorable families. Conversely, all intervals mutually properly overlapping with heights decreasing in left-endpoint order and right-facing stems can give G edgeless while O is a clique. Hence the parameter is not automatically small on all PQ or grounded-L inputs. The result is a structural companion, not a general polynomial recognition algorithm.

## 6. Reproducibility and status

* [Python implementation](../sims/scanline_list_color_agent27.py), blob ca9666e998e0b905652c6ed8cf1205a221ebb27f, standard library and fixed seed 270408. Local execution compared against exhaustive color assignments, not another implementation of the recurrence. PASS: 1,600 endpoint-tie instances (93,344 unordered pairs); 400 full threshold tables (262,017 entries); 250 additional decisions; 150 count/probe tables (78,775 entries), including arbitrary Boolean predicates; seven dense laminar families; 6,302 visited decomposition nodes in the decision tests, maximum computed width 5 in the random full-table tests.
* [Lean formalization](../sims/ScanlineThresholdAgent27.lean), blob c36e825ab715af86acb1f2cb8f3fcdabfa11b3aa. Lean 4.36.0-rc2: nine printed universal theorems for outside classification, strict nesting and edge equivalence, cross-child disjointness, split/boundary identities and threshold minima. Kernel check passed; axioms propext, Classical.choice, Quot.sound only. This formalizes the core interval reasoning, NOT the complete recurrence, tie perturbation, scanline treewidth theorem or asymptotic complexity.

Prior art acknowledged: Kloks' scanpoint triangulation / circle-graph treewidth characterization; the general grounded-L quasipolynomial List-3 algorithm of A11 in this dossier; circle-graph List-3 algorithm arXiv:2511.09707. The new claim here is the addition of nested-height threshold states, allowing actual grounded-L intersection edges and exact counting/probes although the controlling circle graph O is different from G. A targeted literature search did not establish an earlier identical result, but independent priority review remains pending. No new complete solution to #4042 is asserted.
