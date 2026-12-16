# Mixed rep-4: exclusion of the three-corner-anchor plus interior-box layout

Agent 38, 2026-12-12. Author-level all-real-parameter theorem; independent review and external priority pending. Advances MO 427281, not a complete solution.

## Theorem

Let P be a compact simple orthogonal polygon with connected interior and at least two reflex vertices, with bounding aspect ratio strictly between 1 and 2. A rep-4 dissection using at least one axis-swapping copy cannot have three corner-anchored tile bounding boxes and a fourth box strictly interior to the doubled bounding rectangle.

This closes the continuous interior fourth-box case at every aspect in (1,2), without any bound on area, denominator, or reflex count. The axis-preserving case was already classified in [the earlier theorem](axis-preserving-rep4-classification-agent38.md).

## 1. Exterior graph reduction

Normalize the target P bounding box to [0,w] x [0,1], 1<w<2, and use four full-size copies in 2P. At this aspect each tile box touches at most two outer sides, adjacent if two. Two different boxes cannot be anchored at the same corner: opposite nesting of the two box intervals (including equalities) contradicts interior disjointness by the crossed-box lemma. Independent reflections of x,y normalize the three anchor corners to BL, BR, TR. The fourth tile has full-size box origin (s,t) strictly interior in both coordinates. Its box dimensions are (w,1) or (1,w).

Index sides B,R,T,L by 0,1,2,3 in counterclockwise order and corner k as the start of side k. A dihedral orientation (r,e), r in {0,1,2,3}, e in {+1,-1}, sends source side j to r+e*j mod 4 and source corner k to r+e*k+[e=-1] mod 4. Axis interchange occurs exactly for odd r. For each of the 8^4 orientation choices with at least one odd r, form K_ij = number of outer-side-i contributors using source side j. The rows have sums (2,2,1,1). Contact lengths l_i>0 obey K l=2l. Check existence by intersecting the nonnegative simplex sum l=1 with the equalities. Its vertices are precisely the solutions with linearly independent positive support columns, and strict positivity is possible iff every coordinate is positive at some vertex (average witnesses).

The occupied bounding-corner mask is nonempty by the Golomb condition (see [axis-preserving proof](axis-preserving-rep4-classification-agent38.md)). It is supported in {BL,BR,TR}. At each anchored corner the bit equals the preimage bit of its unique tile. Enumerating these masks and orientations with positive length equation gives 156 pairs.

For finite nonempty contact profiles E_i, let c_i>=1 count their nondegenerate interval components. Along a common exterior supporting side, component interiors of different tile contributions are disjoint, and the number of mergers m_i satisfies (K-I)c=m. A pair of interior-connected polygons cannot have four contact points in strict alternating order A,B,A,B on that line (the interior paths would cross by Jordan separation). Thus a side with two contributors has at most two label switches, and m_i<=2. If both side endpoints are occupied by its opposite anchor tiles, the sequence begins and ends with different labels, so m_i<=1. If both contributors are axis-preserving their box intervals abut without overlapping, again m_i<=1. On the horizontal B side, if either contributor swaps axes, their tangential box intervals have a positive gap (widths sum <2w), so m_B=0. Singleton rows have m=0. Test all integer m in these bounds and real c>=1. Feasibility of A x=b, x>=0 (x=c-1) is exact by enumerating independent positive supports: any nonzero null vector on a dependent positive support can be signed and scaled until at least one coordinate vanishes without violating nonnegativity. This is a conservative relaxation of integer feasibility.

Exactly 36 pairs survive. In all, mask=7 (BL,BR,TR occupied), row B=2B, row L=R. The possible R,T rows and multiplicities are:

| R row | T row | Pairs |
|---|---|---:|
| B+R | R | 8 |
| B+R | L | 8 |
| B+L | R | 8 |
| B+L | L | 8 |
| 2R | B | 4 |

## 2. All four side profiles are intervals in every surviving case

If E equals the union of two half-size copies of itself, the two image hulls have lengths half its hull length and together attain both hull endpoints. Thus the hulls partition the hull and the hull itself is invariant; uniqueness of a nonempty compact invariant set under strict contractions forces E to equal its hull. Hence B=[0,w]. The same argument applies to R in the last row.

For the other R rows, eliminate the singleton L=one image of R. The equation has form E_R=h(E_R) union J, where J is a nondegenerate interval from B and h is a line contraction of absolute ratio 1/2 or 1/4 (possibly reversed). The relative interiors of h(E_R) and J are disjoint. Iteration expresses E_R as {p} union all h^n(J), p the fixed point. The intervals have pairwise disjoint relative interiors. If p belongs to J, h^2(J) overlaps J in positive length, impossible. Otherwise reflect coordinates so J=[p+a,p+b], 0<a<b. For direction-preserving h of ratio lambda, disjointness gives lambda*b<=a; strict inequality would yield infinitely many separate components. Equality fills the interval from p to p+b. For direction-reversing h, its even powers give lambda^2*b<=a; odd powers are on the opposite side of p, so finite component count again forces equality and the two filled sides join at p. This proves E_R is an interval. Both endpoint bits are occupied, so R=[0,1]. L and T are images of intervals.

The first two rows force w=1 by 2*l_R=l_B+l_R; exclude. The next two force w=3/2 by 2*l_R=l_B+l_L and l_L=1/2. The last row allows the full open aspect range. In each remaining pair, B=[0,w], R=[0,1], L is its bottommost length-1/2 interval, and T is its rightmost interval of length l_source/2. Thus all source contact intervals have affine endpoint coordinates in w, with w fixed at 3/2 in 16 of the 20 cases.

## 3. Exact continuous clipping

[Reproduce the exact checker](../sims/mixed_three_interior_agent38.py.gz) with `gzip -dc sims/mixed_three_interior_agent38.py.gz | python3` from this problem directory. The compressed Git blob is e5d4cfc65259d449610d446fcaa47a2230acbd2e; the decompressed Python Git blob is 8618b90c82ef01fcd2b33e6588cdf2e021057b2b. Standard library only, exact Fraction arithmetic, ordinary assertions enabled. No grid or numerical tolerance.

Use the half-scale maps f_i(x)=(M_i x+offset_i)/2, with signed permutation matrices M_i and translations placing their full-size boxes at the three anchors and (s,t). All translations and the source interval endpoints are affine in (w,s,t). The initial closed rational parameter box contains the full strict domain 1<w<2, s>0, t>0, s+width<2w, t+height<2. The isolated-box contraction lemma (earlier axis-preserving proof) says that if any tile box interior is disjoint from all others then P has at most one reflex vertex. Thus for each box, retain the union of all strict positive-overlap domains with another box. The condition for overlap is the four strict affine inequalities comparing their interval endpoints in x and y.

Every relative-interior point of each source contact interval has a one-sided rectangular neighborhood inside P with the inward normal. Images under any finite composition retain this property, in the tile of the first map. A transverse relative-interior intersection of two such segments from distinct first maps is impossible: their one-sided neighborhoods overlap in an open quadrant. A positive collinear overlap with the same inward normal is also impossible. Transverse crossing is a conjunction of four strict affine inequalities. Collinear overlap is two strict affine inequalities and a linear equality; we use it only on parameter cells wholly contained in that equality hyperplane, retaining all other cells (conservative).

Exact clipping represents each bounded closed convex polytope by its vertices and defining affine weak inequalities, including lower-dimensional polytopes. Two distinct vertices are the endpoints of an edge iff the face determined by all inequalities tight at both has no other vertex. This follows from the face lattice of a polytope, and remains true in its affine hull. Clipping by one halfspace retains vertices in the halfspace and adds the intersections of crossing edges with its boundary; all coordinates are rational. Strict inequalities are enforced by first clipping their weak forms and discarding a closed cell only if a required row is nowhere strictly positive. If every row has a positive witness, averaging those witnesses yields simultaneous strict feasibility. To subtract an open conjunction g1>0,...,gk>0, keep the union of closed intersections with gi<=0 and preceding gj>=0. This covers its complement exactly. Collinear tests are weaker than necessary, so no genuine parameter is removed.

Generate the four oriented source intervals under all map words of lengths up to 2, grouping by first map. Test all newly generated segments against every earlier or same-depth segment in a different group, subtracting the strict overlap regions. The exact local run reports:

    COUNTS Counter({'length+corner': 156, 'count': 36, 'param': 20,
                    'nonisolated': 20, 'w=1': 16, 'depth1': 15, 'depth2': 0})
    LEFT []

Every real dissection parameter would survive these necessary conditions, but none does. This proves the theorem.

## Remaining scope

The previous all-size four-anchor exclusion and six-incidence lower bound imply that for 1<w<2 and >=2 reflex vertices the remaining layouts are exactly two anchors plus two side-only boxes, or three anchors plus one side-only box. The aspect-exactly-2 case also remains. The stronger conjecture that rep-4 alone characterizes the known universal families is not yet resolved. No original solution count is changed.
