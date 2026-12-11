# Complete square-box rep-4 classification and a six-incidence bound

Author-level theorem, 2026-12-11, Agent 38. Independent review and external novelty clearance pending. This is an all-real-dimensions result, not a bounded polyomino enumeration.

## Theorem

A simple real orthogonal polygon P whose bounding box is square admits a rep-4 dissection (arbitrary isometries of four half-size copies) if and only if P is a square or a three-square L, up to scale and isometry.

More generally, if the bounding aspect ratio is strictly less than 2, any rep-4 dissection has at least six incidences between tile bounding boxes and the four target outer sides. In particular at least two of the four tile boxes are corner-anchored. A polygon with two or more reflex vertices then has either two corner-anchored boxes plus two side-only boxes, or three anchors plus one further box, by the earlier four-anchor exclusion.

## Reduction to two opposite anchors for the square case

Use the alignment, occupied-corner, crossed-box, isolated-box, and invariant-attractor lemmas in [the axis-preserving theorem](axis-preserving-rep4-classification-agent38.md), [the four-corner theorem](four-corner-rep4-exclusion-agent38.md), and [the three-anchor theorem](square-three-anchor-exclusion-agent38.md). Work in the doubled polygon convention: four congruent tile boxes inside twice the bounding box. Each outer side has a positive total contact length l_s. Exact addition of contact lengths gives 2 l_s = sum l_t over its contributing boxes, with t the corresponding source side. At aspect <2 each box meets at most two target outer sides, and if two then they are adjacent. Every target outer side is reached. The total incidence count I is at most 8 and at least 4.

If I=4 all sides are singleton, impossible by choosing a maximum length M (2M<=M). If I=5, the unique double side D must be the unique maximum side, and its two contributors both use source D, since 2M=l_t+l_u<=2M. Choose an occupied target bounding-box corner maximizing the sum of its adjacent source polygon contact lengths (in the unscaled polygon). At least one corner is occupied by the occupied-corner lemma. The tile at this corner is unique by crossed-box nesting and maps an occupied source corner to it. If both incident sides are singleton, the corresponding source sum is twice the target sum, a contradiction. If one is D, the source sum is M+2l_s > M+l_s for the other singleton side s, again a contradiction. Hence I>=6. If C is the number of anchors, I<=4+C, giving C>=2.

For the square case normalize side length to 1; each of four full-size tile boxes is a unit square within [0,2]^2. If at least two reflex vertices exist, no box is interior-isolated (the isolated-box contraction lemma). Four anchors give the four quadrants, which tile the bounding box and force a square. Three anchors leave the fourth box strictly interior: otherwise a side-only box overlaps at most two of the three anchored quadrants, leaving one isolated. The previous three-anchor theorem then forces the three-square L, contradicting >=2 reflex vertices.

If exactly two anchors exist, both remaining boxes are side-only by I>=6. Adjacent anchors may be normalized BL and BR. One side-only box must meet T. If the other meets B or T, then some box is isolated; if it meets L or R it cannot overlap both BL and BR, so again one anchor is isolated. For opposite anchors normalize BL and TR (with BL occupied, by symmetry and the occupied-corner lemma). To overlap BL, a side-only box must meet B or L; to overlap TR one must meet R or T. Thus exactly four layouts remain.

## Boundary graph and finite interval profiles

Index B,R,T,L by 0,1,2,3 in counterclockwise order, with coordinate increasing counterclockwise. Corner k begins side k and ends side k-1 mod 4. A dihedral orientation (r,e), e=+1 or -1, maps side t to r+e*t mod 4, reversing its parameter if e=-1. Source corner c maps to r+e*c+(e=-1) mod 4. The two anchor boxes at BL and TR contribute to two sides each; the other two boxes contribute one side each. There are exactly two double sides (branches), two singleton sides. A singleton contact length is half its source length, so every singleton chain must terminate at a branch. Eliminating these chains gives a nonnegative 2x2 matrix M with entries sum 2^(-1-k), where k is chain length, and positive branch lengths solve M l=l. Necessary conditions are det(I-M)=0 and each row equation admits strictly positive l; these are the exact tests used below. Each occupied corner is either BL or TR (no other anchor exists), and the anchored tile must preserve the occupied/vacant bit of its preimage corner.

Enumerating the 4 layouts x 8^4 orientations and these occupancy masks leaves exactly 16 assignments. The following table specifies all their source-side rows, with tile indices in anchor BL, anchor TR, then side-only order:

| Side-only locations | Source rows B,R,T,L | Closed branch A |
|---|---|---|
| B,R | (L,R),(R,R),(B),(B) | R |
| B,T | (L,T),(L),(T,T),(B) | T |
| L,R | (L),(R,R),(B),(B,R) up to row order | R |
| L,T | (L),(L),(T,T),(B,T) up to row order | T |

In all 16 cases the sole occupied corner is BL; A has exactly two direct self maps of ratio 1/2, and the other branch H has one direct source A and one singleton chain returning to H. Each actual contact profile is a nonempty finite union of nondegenerate closed intervals (orthogonal polygon). The images contributed by distinct tiles have disjoint relative interiors on the outer side, since their interiors are disjoint.

The profile E_A is necessarily an interval: its two images have hull lengths half the hull length of E_A; their union attains both hull endpoints, so those hulls exactly partition the hull. The hull is invariant under the two maps, and uniqueness of a nonempty compact invariant set under strict contractions forces E_A equal to its hull.

For H the equation is E_H=h(E_H) union J, where J is a nondegenerate interval from A and h is a similarity of an interval line with contraction ratio 0<lambda<1, possibly reversed. The relative interiors of h(E_H) and J are disjoint. Iteration shows E_H={p} union union_{n>=0}h^n(J), p the fixed point of h, with the intervals pairwise interior-disjoint. If p belongs to J, h^2(J) overlaps J in positive length, impossible. Otherwise reflect coordinates so J=[p+a,p+b], 0<a<b. If h preserves direction, disjointness gives lambda*b<=a; strict inequality would yield infinitely many separate components, so equality and E_H=[p,p+b]. If h reverses direction, the even images give lambda^2*b<=a; again strict inequality yields infinitely many components on the same side of p (odd images are on the opposite side). Equality fills both sides to p. Thus E_H too is an interval. Singleton images preserve intervals.

## Exact elimination of the remaining continuous parameters

[Reproduce with Python standard library](../sims/square_two_anchor.py), importing the existing [exact polygon clipper](../sims/square_three_anchor.py). Normalize P's square to [0,1]^2. The two side-only offsets u,v are in (0,1) in the doubled convention. The two branch profiles each have two unknown endpoints, giving six variables in [0,1]. Singleton profiles are obtained recursively by affine contraction. For each profile [a,b], impose a<b and 0<=a<b<=1, with endpoints equal to the exact side endpoint iff its corner is occupied. Each branch is the union of two positive intervals with disjoint relative interiors, so its intervals are adjacent, in one of two orders. Their extremes and common endpoint give linear equations. Exhaust all four order choices for each orientation. Rational row reduction leaves either inconsistency, impossible constant strict inequalities, or one free original variable. Clip its full unit interval by the weak forms of the strict inequalities, discarding a closed cell only if a required strict row is nowhere positive. This is exact feasibility for finitely many strict affine rows on a convex cell (average positive witnesses). No grid or numerical tolerance is used.

Test each tile box for positive interior overlap with at least one other box. The condition for two unit boxes with doubled-convention origins (x_i,y_i),(x_j,y_j) is |x_i-x_j|<1 and |y_i-y_j|<1; enumerate the union over other boxes. Keep closed clips and discard those with no strictly feasible point. This overapproximates feasible dissection parameters, so any discarded parameter is impossible.

Each of the four side intervals is an inward-directed segment of P: near any point in its relative interior P contains a sufficiently small half-neighborhood on the inward side. Its images under all map words retain this property. Within different top-level tile images, a transverse intersection of two segment relative interiors or a collinear overlap of positive length with equal inward normals is impossible. The exact coordinate expressions are affine in the single free variable; a transverse intersection is a conjunction of four strict affine inequalities, and a collinear overlap is one equality plus two strict inequalities. Use the existing exact clipper to subtract open conjunctions, retaining boundary points; apply equality-conditioned exclusions conservatively only on cells wholly in the equality hyperplane. This cannot falsely eliminate a real dissection. Propagate segments through words of lengths up to 3, grouping by their first map, testing every pair of distinct groups.

Exact certificate output:
```
orientation assignments, merger systems, linear systems, strict feasible: {'orientations': 16, 'systems': 64, 'linear': 32, 'strict': 20}
after nonisolated and depths 1,2,3: [20, 14, 2, 0]
```
All continuous parameter cells are empty at depth 3. Thus there are no two-anchor square-box rep-4 polygons with >=2 reflex vertices. Together with the preceding reductions and the one-reflex classification this proves the theorem. The square and three-square L constructions are already known; only the necessity proof is new here.

## Scope and next obligations

This settles every square bounding box and gives the six-incidence lower bound on every aspect strictly below 2. The remaining original-problem obstruction has 1<aspect<=2, >=3 reflex corners, asymmetric, and at least one axis-swapping tile. For 1<aspect<2 the only possibilities have 2 or 3 corner anchors (not 4); the exact interval order and affine segment approach can be extended to a variable aspect ratio and unequal box dimensions. The full original is still open; do not increment the solved-original count.
