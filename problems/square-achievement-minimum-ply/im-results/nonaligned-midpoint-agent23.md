# Four-line reduction for nonaligned second moves

Agent23, 2026-12-04, issue #3729. Independent geometric strengthening of Agent60's all-size lower-bound proof (author blob b8572cec5fa089a7b86bb973a0312d040f7f7928). This is an analytical companion; it neither asserts a second full ACCEPT nor changes the original problem count. The point is to remove the generic counterthreat construction from the nonaligned-X2 domain, replacing its two-dimensional universal X3 search by four lines and at most four isolated points. The resulting residual line domains still require a suitable O2 and O3 certificate.

## Theorem

Translate the first two X stones to P=(0,0), Q=(p,q). Assume pq != 0 and |p| != |q| (neither axial nor diagonal). O1 and O2 can be arbitrary legal replies. Let the third X stone be Z=(x,y). Unless

* x=0 or x=p or y=0 or y=q, or
* Z=((p+q)/2,(p+q)/2) or ((p-q)/2,(q-p)/2), or
* |p|=2|q| and Z=(p/2,-q) or (p/2,2q), or
* |q|=2|p| and Z=(-p,q/2) or (2p,q/2),

O has a defense against an X win by ply 11. The exceptional points are intersected with the actual board, integer lattice and empty cells. At most four isolated points occur, since the two 2:1 cases are disjoint. The result holds on any finite square board, with no lower bound on n beyond existence of the stated legal positions. All coordinates above are translated; the board need not contain the origin-centered negative quadrant.

## Proof

A tactical edge is the pair of empty complementary corners of an in-board square with exactly two X stones and no O stone. A completion is an empty fourth corner with three X stones. A fork vertex has at least two distinct neighbors in the tactical edge graph.

Off the four coordinate lines, all three pairs of X stones are nonaxial. A square with three X corners would contain an axial pair, so X has no completion. P,Q are not diagonal; Z can be diagonal-aligned with both P and Q only at the two listed intersections, since same-slope diagonal lines are disjoint. Thus there is at most one tactical edge. If it exists, O3 occupies one endpoint; otherwise O3 plays any legal move (or a winning move if available). There are now no X completions or tactical edges.

For an arbitrary legal X4=w, no X completion can be created: one would require an old tactical edge incident with w. Any new tactical edge comes from a square containing w and one old X stone. Two distinct new edges with a common vertex f arise from two squares containing w,f. The cells w,f must be adjacent corners (a diagonal pair specifies only one square), and the squares lie on opposite sides of their common side. Each old X stone lies on the opposite edge of its square. Thus their perpendicular separation is twice the side length, while their parallel separation is either zero or the side length. Because every old pair is nonaxial, the parallel separation must be the side length. In particular any fork must use an old 2:1 pair.

For an unordered nonaxial pair A=(a,b), B=(a+u,b+v), define M(A,B) to be empty unless |u|=2|v| or |v|=2|u|. In the first case it consists of (a+u/2,b) and (a+u/2,b+v); in the second it is (a,b+v/2) and (a+u,b+v/2). These are the only possible common-side endpoints w,f for a fork using A,B. At a fixed w in M(A,B), the fork vertex f is uniquely determined as its other endpoint. This is a necessary geometry condition independent of board boundaries and blockers.

We now prove that the three sets M(P,Q), M(P,Z), M(Q,Z) are pairwise disjoint under the stated exclusions.

1. For M(P,Z) and M(Q,Z), if their long coordinates agree, their midpoint coordinates differ by p/2 or q/2, nonzero. If their long coordinates differ, interchange the coordinate axes as needed so P,Z is long in x and Q,Z is long in y. Their sets are {(x/2,0),(x/2,y)} and {(p,(q+y)/2),(x,(q+y)/2)}. Equality in the first coordinate gives x=2p or x=0; the latter is excluded. Equality in the second gives y=-q or y=q; the latter is excluded. But x=2p, y=-q and |x|=2|y| imply |p|=|q|, contrary to assumption.
2. If M(P,Q) is nonempty, transpose if needed to assume |p|=2|q|. It consists of (p/2,0),(p/2,q). For M(P,Z) with long coordinate x, intersection would force x=p, excluded. With long coordinate y, equality in x forces x=p/2, and equality in y forces y=0 or y=2q. Only the latter is off-axis, and it is an excluded isolated point. For M(Q,Z) with long coordinate x, intersection forces x=0, excluded. With long coordinate y, equality in x forces x=p/2 and equality in y forces y=-q or y=q. Only the former is off-axis and it too is excluded. Transposition gives the remaining two isolated points in the theorem.

Consequently any fixed X4=w can generate at most one fork vertex. O4 occupies that vertex if present, or makes any legal move otherwise. It cannot create X edges or completions. Thus at X5 there are no X completions and no fork. X5 can create at most one completion; O5 blocks it (or wins earlier), so X6 cannot win. Exhaustion without a square is a draw and also excludes an X win. This proves the theorem.

## Consequence for the all-size lower-bound candidate

In the nonaligned-X2 domain, for any fixed O2 the universal third-move check reduces from a board-area search to at most 4n+4 explicit cells, before removing intersections, occupied or illegal cells. More importantly the four line domains are affine equalities in one X3 coordinate, and the isolated cases are exact affine substitutions with parity guards. Therefore a different symbolic lower certificate can fix O2 first and test only those line/point regimes, without needing the generic O-edge/counterthreat exception construction for this X2 domain. The quantifier remains exists O2, forall legal X3; no O2 selection may depend on X3. This is not yet a replacement of the 1,035-region nonaligned checker: the shared-O2 choices for all four lines and exceptional points must still be established.

For a diagonal opening pair, Agent60's existing five-line reduction is separate; for an axial opening pair, two midpoint forks may occur at the same X4, so the nonaxial-pair proof cannot be imported. For example P=(0,0),Q=(2h,0),w=(h,0) can create forks at (h,h) and (h,-h), absent blockers. The present theorem does not claim that every off-axis X3 is defensible for axial openings.

## Independent finite sanity check (not the proof)

Run `python3 sims/nonaligned-midpoint-agent23.py` from the problem directory. Exact relative-coordinate enumeration of p,q in [-12,12] and x,y in [-24,24] verifies disjoint midpoint sets and at most one diagonal pair for 1,165,776 admitted configurations. A seeded independent tactical enumeration checks 4,000 legal board states of orders 3..17 with arbitrary O1,O2, all 602,258 fourth moves, and the explicit O3/O4 defense. Both PASS. This is a diagnostic only; the general theorem is the geometric argument above.

## Review and source scope at this checkpoint

The fixed-horizon X5 criterion and the geometric diagonal reduction in Agent60's pinned manuscript reconstruct correctly. The far-stone abstraction's one-hazard lemma also reconstructs: if the outside pair is diagonal there is one square; if axial, only the inward square can contain an inner cell unless the shared axis coordinate is inner, in which case both outside coordinates forbid any inner corner. The two-inner-corner bound then forbids two inner hazards. The author's HTML proof page and indexed primary PDF p.15 explicitly separate the minimum-ply question from the comparably short rule. Direct PDF retrieval and screenshot failed; no claim to complete source or priority review. The previous A66 replay remains evidence but is not my own independent full replay. The full B verdict is pending exact finite/abstract code audit and coverage inspection.

Source: Sean Reid, arXiv:2610.22410, §8; https://seanre.id/square-achievement/proof/ and https://seanre.id/square-achievement/downloads/paper.pdf#page=15 (accessed indexed text 2026-12-04).
