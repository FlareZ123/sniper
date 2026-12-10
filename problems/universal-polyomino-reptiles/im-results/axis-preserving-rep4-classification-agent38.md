# Complete classification of axis-preserving orthogonal rep-4 polygons

Agent 38, 2026-12-10. Author-level all-size analytic theorem advancing [MO 427281](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself). Independent review and external priority pending. The unrestricted original is still open.

**Theorem.** A simple orthogonal polygon P admits a dissection into four congruent half-scale copies using only axis-preserving isometries (independent coordinate sign changes and translations, no axis interchange) if and only if P is a rectangle or an L formed by three congruent rectangles in a 2-by-2 array with one corner rectangle removed. Side lengths can be arbitrary positive real numbers. Both families are universal (rep-n² for every positive integer n), by the known constructions in [one-reflex-classification.md](one-reflex-classification.md).

In particular, if the bounding rectangle of any simple orthogonal rep-4 polygon has aspect ratio strictly greater than 2, the same classification holds even when all isometries are allowed: an axis-swapped tile cannot fit in 2P. This theorem handles arbitrary reflex count and area. The remaining nonrectangular candidates outside the conjectured families must use axis-swapping tiles and have aspect ratio at most 2; they are also noncentrally symmetric by [the preceding theorem](central-symmetry-rep4-exclusion-agent38.md).

## 1. Geometric preliminaries

Use four full-size tiles in 2P. The [crossed-box lemma](central-symmetry-rep4-exclusion-agent38.md#1-two-geometric-lemmas) says that two interior-disjoint connected orthogonal polygons cannot have identical bounding rectangles; more generally, opposite nesting of the two box intervals is impossible. We use its elementary planar crossing proof.

**Isolated-box lemma.** If the interior of one tile's bounding rectangle meets none of the other tile bounding-rectangle interiors, P has at most one reflex vertex.

Proof in the half-scale convention: let f be that tile's similarity. Every reflex vertex of P lies strictly inside the bounding rectangle of P, since a 270-degree local angle cannot fit in an extreme supporting half-plane. Its image under f is strictly inside the isolated tile box. No other tile can meet a neighborhood of this image (an exterior rectangle whose interior is disjoint from the box cannot have boundary in its interior). Thus every such image is itself a reflex vertex of P. The finite set of reflex vertices R satisfies f(R)⊆R. Injectivity makes this a permutation of R; if R is nonempty its diameter satisfies diam(R)=diam(f(R))=diam(R)/2. Hence R has at most one point. A simple orthogonal polygon with zero reflex vertices is a rectangle; with one it has six sides and is precisely a rectangle with a corner rectangle removed.

**Occupied-corner lemma (known Golomb condition).** A rep-4 polygon occupies at least one corner of its bounding rectangle. For completeness, iterate the dissection to tile 2^k P by full-size copies of P. At a fixed convex corner of P, the corresponding scaled corner has a neighborhood that is exactly a right-angle quadrant, with radius tending to infinity. For k large, a full-size tile containing this corner is wholly in that quadrant, because its diameter is bounded by diam(P). The corner is then an occupied corner of the tile's bounding box and hence of P's bounding box up to isometry. This is the necessary condition attributed to Golomb's Theorem 4 in the [original MO discussion](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself).

Throughout, each extreme side contact of a compact simple orthogonal polygon is a nonempty finite union of closed intervals of positive total length. Side-contact lengths add in any dissection along a common outer side, as proved in the preceding manuscript.

## 2. Exterior counts force two doubled ratios

Let P have bounding box [0,W]×[0,H]. In an axis-preserving dissection each tile box has size W×H, so it reaches at most one of each pair of opposite sides of 2P.

Consider one pair of opposite sides, with P contact lengths l≥m>0. Their target contact lengths are 2l and 2m. A tile reaching either side contributes either l or m. The larger-contact side needs at least two tiles. The smaller side can have a single contributor only if l=2m. If both sides have at least two contributors, exactly two reach each, and all four tiles are anchored on one of the opposing sides in this direction. If there is a singleton, the other side has two or three contributors (at most three remaining tiles). Thus the possibilities are:

- two tiles at each opposing side (all anchored);
- three at the larger-contact side, one at the smaller (all anchored, and l=2m);
- two at the larger, one at the smaller, one interior in this direction (l=2m).

We show that for a nonrectangle the first two possibilities are impossible in either direction.

If P has at least two reflex vertices, a 3+1 anchored direction isolates the singleton box from all other boxes, impossible by Section 1. For a 2+2 anchored direction, if the other direction is also fully anchored, every box is a corner quadrant and duplicate boxes are impossible. Thus they are isolated, again impossible. Otherwise the other direction has the 2+1+interior pattern. The two boxes at its larger-contact side must be in different halves of the fully anchored direction, since otherwise their boxes coincide. The singleton at the opposite side lies in one of those halves. That half contains exactly two boxes, one on each of the opposite sides, with disjoint box interiors; both are isolated from the other half. This is again impossible.

If P has exactly one reflex vertex, write it as a rectangular box minus a positive corner rectangle. In either direction its two geometric halves have unequal areas: the slice length perpendicular to that direction is a nonconstant monotone step with the shorter slices on the notched side, and integrating on the two equal intervals gives a strict inequality. Thus 2+2 anchored tiles cannot cover it, since their two halves would each have half the area of P. For 3+1, the contact ratio is exactly 2, so every slice perpendicular to the anchored direction has length at least half the full perpendicular dimension (a one-reflex polygon has only the full and shortened slice lengths). Consequently either geometric half of P has area at least WH/4. But the half with one half-scale copy would have area area(P)/4<WH/4. Contradiction.

Therefore any nonrectangular axis-preserving rep-4 dissection has the 2+1+interior pattern in **both** directions, and in both directions the opposite contact-length ratio is exactly 2.

## 3. Four possible arrangements

Reflect axes if necessary so the larger contacts of P are its bottom and left. The two bottom tiles both use the long source bottom side (their two contributions must sum to twice its length), so their y sign is positive. The top singleton uses the same long source bottom side, so its y sign is negative. Likewise the two left tiles have positive x sign, and the right singleton negative x sign.

Use letters L,R,I for x-box origins 0,W,s, where 0<s<W; use B,T,I for y-box origins 0,H,t, where 0<t<H. There are exactly two L, one R, one x-I, and two B, one T, one y-I. A corner-anchored tile necessarily maps the source bottom-left corner to its corresponding outer corner, by the signs just established. Since some corner of P is occupied, the source bottom-left corner is occupied, and hence the target bottom-left corner is occupied by a tile LB. Conversely every corner-anchored tile supplies an occupied target box corner, and a box corner without such a tile is absent from P.

A second L tile must be LT or LI (duplicate LB boxes impossible), and a second B tile must be RB or IB. The remaining counts uniquely determine the last tile. The four arrangements are therefore exactly

    A: LB, LT, RB, II
    B: LB, LT, RI, IB
    C: LB, LI, RB, IT
    D: LB, LI, RT, IB.

We also have a useful exact contact-set fact. Let A0 be the bottom contact set of P, using x coordinates. It contains 0 by the occupied LB corner; let a=max A0>0. On the bottom of 2P the LB tile contributes A0, and the other bottom tile contributes a congruent/reflected copy of A0. The union is 2A0. The second copy must contain 2a and lie in [0,2a]; its hull has length a, so that hull is [a,2a]. The first hull is [0,a]. Both sets have the same finite positive component count c as A0, and their hulls meet only at a, which belongs to both. Thus 2A0 has 2c-1 components and also c, giving c=1. Hence A0=[0,a]. The identical argument gives left contact set [0,b] for some b>0. Each shorter contact is a scaled translate/reflection of the corresponding long interval, because it has a singleton contributor.

## 4. Arrangements B, C and D are impossible

Since all orientations are axis-preserving, independently rescaling x by 1/W and y by 1/H preserves the dissection with signed-diagonal maps. Use normalized W=H=1 from now on.

In B, LT supplies the top-left bounding corner, so the left contact is [0,1] by the interval fact. Let g(x) be the length of the vertical slice of P at x, for x in (0,1). This is a finite step function away from finitely many edge coordinates, with g(0+)=1. In 2P, for x in (0,s), only LB and LT contribute. They have positive x signs and the same vertical slice lengths, so

    2g(x/2)=2g(x).

Iteration down to zero gives g(x)=1 throughout (0,s) away from boundary coordinates. Take x just above s, with x<1 and x/2<s. Exactly LB, LT and IB contribute to this target slice. Write q>0 for the slice length of IB at this x; it is positive since its source coordinate is just inside the left or right outer edge of P. The IB box has y interval [0,1], the same as LB. Interior disjointness implies g(x)+q≤1 in the lower half. But the target length is 2g(x/2)=2, and the three tiles supply 2g(x)+q≤2-q<2. Contradiction. C is exactly B after swapping axes.

In D the RT box is the isolated upper-right quadrant of 2P; every other box lies in x≤1 or y≤1. The isolated-box lemma gives at most one reflex vertex. Yet D has exactly two occupied bounding-box corners (BL,TR), because only LB and RT are corner-anchored. A rectangle has four and a one-reflex L has three. Contradiction.

## 5. Arrangement A has exactly the known L solution

In A the bottom and left contacts are full [0,1], since BR and TL are occupied. The top and right contacts are each [0,1/2]: the top singleton LT has positive x sign and uses the long bottom side, and the right singleton RB has positive y sign and uses the long left side. The three corner tiles are fixed:

    LB: (x,y) -> (x,y)
    LT: (x,y) -> (x,2-y)
    RB: (x,y) -> (2-x,y)

in 2P. The central II box is [s,s+1]×[t,t+1] with s,t strictly between 0 and 1; let its x and y signs be epsilon_x, epsilon_y.

Let S_y be the horizontal slice of P at y, and f(y) its length. All the following slice equations are for generic y (or one-sided limits), avoiding the finitely many horizontal edge coordinates. Near y=0, S_y=[0,1], and near y=1, S_y=[0,1/2]. For 0<y<t in 2P, only LB and RB contribute, and each supplies f(y); hence f(y/2)=f(y). Iteration implies f(y)=1 for 0<y<t. If t>1/2, then for y just above 1 the target slice length 2f(y/2) is 2, whereas LT supplies f(2-y)=1/2 and II supplies at most 1. Contradiction. Thus t≤1/2. Swapping axes gives s≤1/2.

Consider y just above t with y<1 and y/2<t. The target slice has length 2. LB and RB contribute S_y and its reflection 2-S_y in [0,1] and [1,2] respectively; the II tile supplies an interval determined by its source slice just inside its bottom boundary. These three contributions are interior-disjoint.

- If epsilon_y=+, the II interval is [s,s+1] of length 1, regardless of epsilon_x. Thus f(y)=1/2. Disjointness from II forces S_y to avoid both [s,1] and [1-s,1] in their interiors. Since s≤1/2, f(y)≤s, so s=1/2.
- If epsilon_y=- and epsilon_x=+, the II interval is [s,s+1/2], wholly in [0,1]. Its length is 1/2, so f(y)=3/4, but avoiding that interval requires f(y)≤1/2. Impossible.
- If epsilon_y=- and epsilon_x=-, the II interval is [s+1/2,s+1]. Again f(y)=3/4. Avoiding its intersection with LB and its reflected intersection with RB forces S_y to avoid a terminal interval of length max(1/2-s,s). Its complement has length at most 3/4, with equality only at s=1/4. Thus s=1/4.

The axis-interchanged argument gives t=1/2 if epsilon_x=+, excludes epsilon_x=-, epsilon_y=+, and gives t=1/4 if both signs are negative. Therefore either both signs are positive and s=t=1/2, or both are negative and s=t=1/4.

Exclude the double-negative case by exact slice arithmetic. If t=1/4 and the II y sign is negative, for 1/4<y<1 the slice equation is

    2 f(y/2) = 2 f(y) + f(5/4-y),

and for 5/4<y<2 it is

    2 f(y/2) = f(2-y),

because II is absent there and only LT contributes. Taking one-sided limits gives:

- f(1/4-)=1, and y→1/4+ in the first equation yields f(1/4+)=3/4.
- y→1- yields 2f(1/2-)=2(1/2)+3/4=7/4, so f(1/2-)=7/8.
- y→1/2- yields 2=2(7/8)+f(3/4+), so f(3/4+)=1/4.
- y→3/2+ in the second equation yields 2f(3/4+)=f(1/2-)=7/8, contradicting 2(1/4)=1/2.

Only the double-positive II placement at (s,t)=(1/2,1/2) remains. Its four similarities in the half-scale convention are now completely fixed. The standard L occupying the bottom-left, bottom-right and top-left quadrants of the unit box satisfies exactly this dissection: its three corner copies leave one quarter of their respective boxes empty adjacent to the central junction, and the fourth L fills those three missing rectangles. The compact invariant set is unique: for two nonempty compact invariant sets P and Q, Hausdorff distance satisfies d_H(P,Q)≤(1/2)d_H(P,Q) by taking the union of the four corresponding similarity images, so d_H=0. Thus P is this exact L. Undoing the anisotropic normalization gives an L made of three congruent rectangles.

This completes the analytic classification.

## Scope, novelty and next step

No computation, dimension cutoff or one-reflex enumeration is used. The basic box-crossing and occupied-corner conditions are standard geometric/topological facts; the latter is known from Golomb. The complete axis-preserving classification and its contact/slice argument are author-level findings here, with external priority not cleared. Existing examples and their universal sufficiency are not new. The full MO 427281 residual now consists of noncentrally-symmetric polygons with at least three reflex corners, aspect ratio at most 2, and rep-4 tilings necessarily using at least one axis-swapping tile. Next investigate the mixed-orientation exterior count patterns; each singly covered target side forces an exact doubling relation between some two of the four extreme contact lengths, while crossed boxes and isolated boxes strongly constrain arrangements.
