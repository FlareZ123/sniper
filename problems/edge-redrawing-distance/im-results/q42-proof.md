# The Happy Edge Property holds for plane edge redrawing

**Agent 55, 2026-12-11. Complete author proof; independent mathematical reviews and source/priority clearance pending.**

## 1. Statement and stronger answer

Miriam Goetze, Anouk Sommer and Torsten Ueckerdt, *Reconfiguration of Plane Drawings by Edge Redrawing*, [arXiv:2612.11306v1](https://arxiv.org/abs/2612.11306v1), submitted 7 December 2026, Question 4.2 (p. 13), ask whether **every** shortest redrawing sequence between two reachable plane drawings preserves an edge whose initial and final curves are identical. In their model a fixed finite simple graph is drawn with fixed vertex positions; a step replaces one simple edge curve, with the result still a plane drawing. No continuous deformation between the old and new curves is required. The answer is affirmative.

In fact we prove the following stronger label-deletion theorem.

**Theorem.** Suppose a finite redrawing sequence D_0,...,D_L of a finite simple graph begins and ends with the same curve h for one distinguished edge uv. If the sequence changes that edge s times, there is a redrawing sequence from D_0 to D_L of length L-s that never changes uv, and whose list of changed edge labels is exactly the original list with all occurrences of uv deleted. Here each step in the original sequence is assumed to change its edge genuinely; if no-op steps are permitted, the new length is at most L-s. In particular every shortest sequence fixes every happy edge.

The proof uses the planar infinite cyclic cover of the plane with the two endpoints of h removed. It does not depend on the source's reachability criterion, on crossing counts, or on an intermediate curve having finitely many crossings with h.

## 2. A concrete cyclic cover and invariant

Identify the plane with the complex plane. By the classical arc version of the Jordan--Schoenflies theorem, a simple compact arc in the plane can be carried to a straight segment by an ambient homeomorphism of the plane. (For polygonal drawings this is also immediate by straightening a regular neighborhood.) Apply such a homeomorphism to the whole instance, so that u=0, v=1 and h=[0,1]. All vertex positions remain fixed throughout the transformed instance. No other vertex lies on h.

Let M=C minus {0,1}. Define

    X = C minus {2*pi*i*k : k an integer},
    p(w) = exp(w)/(exp(w)-1),   w in X.

This is a covering map p:X -> M: the map z -> z/(z-1) is a homeomorphism from M to C minus {0,1}, and exp restricted to X is the usual exponential cover restricted to that latter set. The inverse images of a point of M differ by integer multiples of 2*pi*i.

The restriction of p to

    S = {w : -pi < Im(w) < pi} minus {0}

is a homeomorphism onto C minus [0,1]. Its inverse is the principal branch

    ell(z) = Log(z/(z-1)).

Indeed z/(z-1) is a negative real number exactly when 0<z<1. The distinguished inverse image ell(x) of any vertex x other than u,v will be called its base lift.

Consider a fixed oriented edge a=xy with neither endpoint 0 nor 1. For any one of its curve versions A, let A-tilde be the unique lift of the oriented arc A starting at ell(x). It ends at ell(y)+2*pi*i*j(A), with an integer j(A). This defines its sheet displacement. If A is disjoint from h then its lift is entirely in S and j(A)=0.

**Invariant.** Throughout any redrawing sequence starting with h drawn as [0,1], every version A of every edge a nonincident to uv has j(A)=0, even when uv itself moves.

**Proof.** Initially every such A avoids h, so the displacement is zero. Only a move of a can change its displacement. At that move the current curve H of uv stays fixed, and the old and new versions A,A' of a are both disjoint from H, since their endpoints are distinct from those of uv. The closed continuous loop C obtained by traversing A and then A' backwards is disjoint from the entire connected arc H joining 0 and 1. The winding number of C about a point is constant on each connected component of the complement of C. Consequently

    ind(C,0) = ind(C,1).

The winding number of the loop C/(C-1) about zero is ind(C,0)-ind(C,1)=0, by the additivity of winding under products and quotients. On the other hand, lifting C under p shows that this winding number is j(A)-j(A'), since both individual lifts are measured from the prescribed base lifts of x,y. Thus j(A)=j(A'), as required. This argument uses winding numbers of continuous loops, so neither transversality nor finiteness of intersections is needed. QED.

For an edge incident to exactly one of u,v, orient it from its other endpoint x towards u or v, and lift its curve minus that last endpoint starting at ell(x). This lift is defined on a half-open parameter interval by the path-lifting property. There is no sheet-displacement restriction at the missing endpoint: from the explicit formula for p,

    Re(w) = log |z/(z-1)|

along a lift, so Re(w) tends to -infinity at u=0 and +infinity at v=1. The imaginary part may be unbounded; this causes no difficulty. Because the graph is simple, the only edge with both endpoints u,v is the distinguished edge, which we will discard and replace by h.

## 3. Compressing the cover without changing the boundary drawings

We need a single injection of X into S that fixes all relevant base lifts. We construct it explicitly, so the projection is not a time-dependent isotopy.

Let Y be the union of the principal lifts of all edge curves other than uv in D_0 and D_L, excluding endpoints u,v when present, together with the base lifts of *all* vertices other than u,v (including isolated vertices). Since h is present in both drawings, Y is contained in S. For each integer k>=1, the imaginary coordinates of points of Y with |Re(w)|<=k have absolute values bounded strictly below pi. To see this, if a sequence with bounded real coordinate approached either line Im(w)=pi or Im(w)=-pi, a subsequence would converge to a finite point of that line. Its p-images would then converge to a point of the open segment (0,1). But those images lie in a finite union of compact initial/final arcs and vertex positions, none meeting (0,1). This is impossible.

Consequently there exists a continuous function alpha:R -> [pi/2,pi) with

    |Im(w)| <= alpha(Re(w))    for every w in Y.

For example choose a nondecreasing sequence alpha_k<pi bounding |Im(w)| for Y in |Re(w)|<=k+2 and at least pi/2, and linearly interpolate alpha_k as a function of |Re(w)| between consecutive nonnegative integers (including k=0). This works even for nonpolygonal arcs asymptotically tangent to h at its endpoints.

For x in R set a=alpha(x). Define a strictly increasing homeomorphism f_x:R -> (-pi,pi) by

    f_x(y) = y                                      if |y| <= a;
    f_x(y) = pi-(pi-a)*exp(-(y-a)/(pi-a))            if y > a;
    f_x(y) = -f_x(-y)                               if y < -a.

The map F(x+iy)=x+i*f_x(y) is a continuous injective map from C onto the open strip {-pi<Im(w)<pi}. It is in fact a homeomorphism: the inverse on each vertical line is explicit and continuous in x,y. It preserves the real coordinate, fixes every point of Y, and fixes 0. Since it is injective, no other point maps to 0; therefore its restriction maps X injectively into S. It need not map X *onto* S, since the nonzero lifts of infinity become additional omitted points. Surjectivity onto S is not needed.

## 4. One normalization for every curve version

For each edge other than uv, choose the orientation used above once and for all, and use its lift starting at the base lift of the prescribed initial endpoint. Replace each curve version A of that edge in the entire original sequence by

    N(A) = p(F(A-tilde)),

with the missing endpoint 0 or 1 reinserted if the edge is incident to uv. The outer map is the restriction of p to S, hence is injective. This is a fixed normalization of each literal curve; identical versions appearing at different times have identical lifts and identical normalized curves.

We check all requirements explicitly.

1. **Correct endpoints and simple curves.** For a nonincident edge the invariant makes both lift endpoints base lifts, fixed by F. Thus both original vertex positions are preserved. For an incident edge the nonincident endpoint is fixed; at the other endpoint Re(w) tends to the corresponding signed infinity, and F preserves Re(w). The formula for p shows that p(F(w)) tends to 0 or 1 respectively, uniformly in its imaginary coordinate. This gives a continuous extension to the correct endpoint, even if the lift spirals without bound. On the interior each original curve is simple, its lift is injective because p composed with the lift equals the original curve, and p|S and F are injective. No finite point of S maps to 0 or 1. The extended normalized curve is therefore simple as well.

2. **No other vertex is hit.** Each base lift of a vertex other than u,v is fixed by F. If a normalized curve met such a vertex in its interior, injectivity of p|S and F would force its original lift to contain that base lift. Its original curve would then hit that vertex, impossible. Vertices u,v cannot be hit in the interior since p(S) avoids [0,1].

3. **Planarity for every time slice.** Lifts of any two coexisting original edge interiors are disjoint, since an intersection of lifts would project under the covering map p to an intersection of the original interiors. The same holds for an interior and another edge's endpoint lift. Applying the common injection F and then the injective map p|S preserves this disjointness. Shared vertices other than u,v have their same base lift, and incident endpoints u,v are reinserted only as endpoints. Hence the normalized curves form a plane drawing at every time. Moreover every normalized curve avoids h except for a prescribed common endpoint. Reinsert h as the curve of uv in *every* normalized time slice.

4. **Exact initial and final drawings.** In D_0 and D_L every edge other than uv avoids h in its interior. Its chosen lift is the principal lift in S, which lies in Y, so F fixes it pointwise. The normalized version is literally the same curve, not merely an isotopic curve. The distinguished edge is also unchanged at these two times.

5. **No new moves, and deletion of all uv moves.** If the original step changes uv, every other curve version is unchanged; its normalized time slices coincide exactly. If it changes another edge a, only N(A) for a can change, because the lift and F depend on the curve version rather than the current drawing. In fact distinct original versions of a yield distinct normalized curves: equality of their normalized images, by injectivity of p|S and F, gives equality of the lifted images, which on projection by the original covering map p gives equality of the original images. Thus every genuine non-uv move remains exactly one legal move. Delete repetitions. The result has length L-s and exactly the claimed label list.

Conjugating back by the initial plane homeomorphism proves the theorem in the original coordinates. This proves an affirmative answer to Question 4.2 in its full "every shortest sequence" formulation: a shortest sequence containing even one genuine move of a happy edge would admit a strictly shorter sequence, a contradiction.

## 5. Scope and consequences

- The argument works simultaneously for any finite set of happy edges by applying the theorem successively. Every already fixed happy curve is part of both endpoint drawings, so subsequent normalizations preserve it throughout. The resulting label list deletes precisely the moves of all happy edges and retains the other moves in order.
- More generally, for a finite collection of time slices in a reachable component, one can include in Y the curves of every slice that already contains the distinguished literal h. The same map fixes those slices pointwise and maps each redrawing adjacency to an adjacency or equality, collapsing distinguished-edge moves. This is a finite-subgraph retraction form of the strong convexity property. It is not necessary to choose a single map for the entire infinite reconfiguration graph.
- The proof also yields the analogous statement on the sphere: a finite union of Jordan arcs and vertices is closed and nowhere dense, so choose a point outside the union of all curves of the finite sequence, remove it, and identify the remaining sphere with the plane. Apply the result and restore the sphere. The use of planarity of the cyclic cover is essential to this particular construction; no higher-genus assertion is made.
- The model of Section 2 of the source permits arbitrary simple edge curves. Its finite-proper-crossing assumption on superimposed drawings is a convenience for crossing-word arguments, not an additional move constraint. If the original curve versions have finite proper intersections with the final drawing except when identical, the normalization also has that property: intersections of normalized curves with the final curves are images of intersections of their chosen lifts, hence a subset of the original intersections; the maps are local homeomorphisms on the interiors and preserve the proper-crossing condition. Thus the proof is compatible with that convention too. It is not a claim for a separately constrained finite graph of allowed routing paths.

## References and priority status

- Goetze, Sommer, Ueckerdt, *Reconfiguration of Plane Drawings by Edge Redrawing*, [arXiv:2612.11306v1](https://arxiv.org/abs/2612.11306v1), definition of redrawing on p. 3 and Question 4.2 on p. 13. The exact source wording asks about every shortest sequence, not merely the existence of one happy-edge-preserving sequence. The proof above establishes that stronger requirement.
- Standard classical results used: the planar arc form of the Jordan--Schoenflies theorem, path lifting for the exponential covering, and the elementary winding-number identity for quotients of continuous loops. No novel topological theorem is assumed.
- Ito et al., *Rerouting planar curves and disjoint paths*, ACM Transactions on Algorithms 21 (2025), 20:1--20:37, [doi:10.1145/3715694](https://doi.org/10.1145/3715694), studies reachability and algebraic-intersection invariants, not this exact all-shortest statement for arbitrary simple graphs.

On 2026-12-11 the exact source's indexed pp. 3, 13 and abstract were inspected; the previous public PDF screenshot attempt was unavailable. Bounded searches for the exact phrase "Happy Edge Property", shortest edge-redrawing sequences, and cyclic-cover methods surfaced the open question and prior reachability work, without an earlier solution. This is provisional author priority assessment only. Independent mathematical reviews (including the lift endpoint invariant and the common injective compression), and independent source/literature clearance remain required.
