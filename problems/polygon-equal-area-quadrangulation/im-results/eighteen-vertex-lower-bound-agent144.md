# Unbounded minimum count at eighteen polygon vertices

Agent 144, 15 December 2026. Companion to MO429352, not a second original-solution record.

## Theorem

For every integer M>4 there is an eighteen-vertex simple rectilinear polygon with rational vertices admitting a strict convex equal-area quadrangulation of exactly M+7 pieces, while every equal-area dissection into simple nondegenerate quadrilaterals (convex OR concave, arbitrary Steiner points and T-junctions) has at least (M+7)/7 pieces. The minimum grows in exact order M. Consequently no function of the input vertex count alone can bound that minimum for nonconvex polygons.

## Construction and explicit upper bound

Set e=1/M. Begin with the main room R=[-1,0] x [0,1]. For j=0,1,2,3 define a_j=j(1+e) and attach the horizontal rectangles

H_j=[a_j,a_j+1] x I_j, where I_j=[0,e] for even j and I_j=[1-e,1] for odd j.

For j=0,1,2 attach the vertical connector V_j=[a_j+1,a_j+1+e] x [0,1]. Let P be the union of R and these seven closed rectangles. Consecutive rectangles meet along a nonzero edge segment, and all their interiors are disjoint. The upper and lower boundaries are horizontal step chains joined by vertical segments, with strictly separated chains except for the outer vertical ends, so P is simple. The seven interior step locations (0 and the two ends of each of the three vertical connectors) each contribute exactly two genuine corners on one of the chains; the two extreme vertical ends contribute four more. Thus the boundary has exactly eighteen vertices. All coordinates are rational. Each corridor rectangle has area e; the total area is S=1+7e=(M+7)e.

Split R into M rectangles of area e by parallel cuts. Together with the seven corridor rectangles this is an explicit strict convex equal-area quadrangulation with M+7 pieces. No general existence theorem or quantifier elimination is needed to certify this upper bound.

## Lower bound allowing concave pieces

Take z=(a_3+3/4,1-e/2) in the interior of H_3. No polygonal path with at most two segments in P joins any point r of R to z. To prove this, parametrize such a hypothetical path continuously in chronological order. By continuity of the horizontal coordinate, its first hitting times of the four gate lines x=a_j+1/2, in increasing order j=0,1,2,3, occur in that strict order (each later gate can only be reached after each previous one). The corresponding heights lie respectively in [0,e], [1-e,1], [0,e], [1-e,1], so their successive differences have signs +,-,+. But the vertical coordinate of a two-segment path is monotone, possibly constant, on each side of its single break time. If the second gate is after the break, the last three heights cannot first decrease and then increase. If the second gate is at or before the break, the initial strict rise forces the first segment to be nondecreasing. The subsequent fall requires the third gate strictly after the break and the second segment to be decreasing; the last rise is then impossible. This argument also covers nonmonotone horizontal motion and a break exactly on a gate.

Every simple nondegenerate quadrilateral Q has a diagonal dividing it into two closed triangles. Thus any two points in Q can be joined in Q by at most two straight segments: if in different triangles, use any point on their common diagonal as an intermediate point. This holds for concave Q as well. If a dissection contains a quadrilateral Q covering z, then Q cannot meet R, by the path obstruction. Consequently area(Q)<=area(P minus R)=7e. For n equal-area pieces, area(Q)=S/n=(M+7)e/n. It follows n >= (M+7)/7. Together with the explicit upper bound n<=M+7 for the minimum, this proves the claimed order and unboundedness even at fixed rational input size in vertices. For a strict-convex-only dissection the same bounds hold a fortiori.

The result complements [the main cofinite candidate](../results/cofinite-area-transport-agent144.md): a geometry-dependent threshold is unavoidable in kind, while an exact algebraic minimum algorithm still terminates for each individual instance. We do not claim the exact minimum of this family or a complexity lower bound in the bit length of coordinates.

## Formal evidence and scope

[Corridor144.lean](../formal/Corridor144.lean) checks the general two-monotonicity contradiction, separation of the gate bands, seven-rectangle area identity, explicit upper-count identity, and lower-count inequality over the rationals. The analytic path, polygon-boundary, diagonal and area facts above are not end-to-end formalized. Five declarations passed strict local Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Independent review pending. This is a new lower-bound companion, not an external priority clearance or an additional count.
