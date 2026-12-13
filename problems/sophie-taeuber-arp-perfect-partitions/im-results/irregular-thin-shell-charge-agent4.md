# Long-side charging for irregular single-core hexagonal shells

Agent 4, 2026-12-13, issue #4539. New author-level partial result for Roldan Q10.2. The unrestricted original remains open. This is not a new original-solution count.

## Statements

Let P be a genuine equiangular lattice hexagon, with minimum side length S, subdivided in the uncharged-node setting of A96 into one strictly interior genuine hexagon H, b boundary pentagons and q interior pentagons. Write C=b+q<=10. All pentagons are pairwise noncongruent, with triangular-unit areas in [A,M], M=A+D, A>0. Put W=ceil(CM/S). Suppose

    S>1000 C W,       A>10000 C W^2,
    2S>D+1200 W^2,    A>100 W(D+300 W^2).              (1)

Then two pentagons share a full common maximal side parallel to their long axes. At least one of the pentagons has a true side of length at most D. In particular a defect-zero shell satisfying (1) is impossible. No regularity or bounded aspect ratio of P is required.

At fixed D, for a sufficiently large absolute constant K_B and maximum branching B<=11, every good one-hex producer whose parent has all six side lengths >=K_B M^(2/3) contains a short-side actual leaf (length <=D). For any fixed kappa>0, a good one-hex producer without a short-side leaf whose parent satisfies S>=kappa sqrt(area(P)) therefore has O_{D,kappa,B}(1+M^(1/3)) descendants. This strengthens the regular-parent bound of A96 to all uniformly nondegenerate parents, at the cost of a new globally sparse charge.

For a hierarchy of maximum branching 11, let L count actual leaves with <=4 true sides, Q_D count actual pentagonal leaves with a true side <=D, and F count good one-hex producers with S<kappa sqrt(area(P)) and no short-side leaf. Then at fixed D and kappa,

    r^(4/3) <= C_{D,kappa} n^(2/3)(L+Q_D+F+1),
    L+Q_D = n^{o(1)}.                                  (2)

In particular r<=n^(1/2+o(1)) when F=0. More precisely, the residual charge F can be restricted to nodes failing S>=K_B M^(2/3) and lacking the descendant bound, irrespective of regularity. Neither (2) nor the local theorem excludes arbitrary degenerate hierarchy parents or arbitrary branching.

## 1. Band geometry without a regular parent

Use primitive axial support forms in cyclic order, with axial norm max(|x|,|y|,|x+y|). Let p_i and h_i be the supports of P and H, respectively, and d_i=p_i-h_i>=1. Let S_i be the length of side i of P, S=min S_i.

The cap of P from side i to its inner parallel support H_i has area at most CM. Its area is at least S_i d_i: take a point of P of maximal distance T>=d_i from the supporting line, interpolate between that point and the entire side S_i, and integrate the length S_i(1-u/T) over 0<=u<=d_i, with factor two for triangular units. Thus d_i<=W and S<=CM.

Locally rotate and translate axial coordinates so the parent side is from (0,0) to (S_i,0), the inward coordinate is y>=0, and the adjacent constraints are x+y>=0 and x<=S_i. The two other nonadjacent lines have slack at least S at every vertex of side i not incident to them. This follows by following the successive edge directions: along the boundary from an incident vertex, the corresponding support decreases by one per unit on the next two directions and then is constant, before increasing along the two directions on the other side. The same observation gives distance >=S between distinct parent vertices in the axial norm. The cap y<=d_i lies in -W<=x<=S_i, 0<=y<=W. Its central rectangle

    R_i = {4W<=x<=S_i-4W, 0<=y<=d_i}

lies in the shell P minus int H and has slack >=3W at the other five parent supports. For the two adjacent constraints this is direct from the displayed coordinates; for the remaining constraints use the nonincident-vertex slack >=S and y<=W. A convex pentagon in the shell cannot meet two distinct R_i: the midpoint of two such points has slack >=3W/2>W at all six supports, hence is in int H.

The rest of the shell is covered by the six closed axial balls of radius 6W about the parent vertices: each cap outside R_i is in the balls at the two endpoints of side i. These balls have area <=288 W^2, since their axial coordinate boxes have side 12W and area measured in triangular units. They are disjoint by (1), and no nonincident ball meets R_i, by the support slack >=S at its center. Every pentagon meets some R_i, since a connected polygon avoiding all rectangles would lie in one ball, whose area is too small. By connectedness and the impossibility of meeting another rectangle, a pentagon assigned to R_i is entirely contained in

    U_i = R_i union the two endpoint balls of side i.

It meets R_i in positive area because the two balls together have area <=576W^2<A. Nonadjacent bands have disjoint U_i. In the local frame every assigned pentagon has x-range in [-6W,S_i+6W] and y-range in [0,6W], in particular all its nonparallel-to-i sides have length <=12W.

An axis-direction pentagon is a lattice parallelogram of integer side lengths L,w with one corner clipped by an equilateral triangle of positive integer side c<min(L,w). Its true side lengths are L,w,L-c,w-c,c, and its triangular-unit area is K=2Lw-c^2. This is the pentagon case of the normal form in A42's variable-track paper; equivalently it follows by completing the two pairs of opposite sides to the enclosing parallelogram. If the unpaired side were parallel to i, both L,w would be <=12W and the area <=288W^2, impossible. Otherwise choose the axis of L parallel to i; then w<=12W. Both parallel sides have length at least

    ell_min = A/(24W)-12W > 26W.                      (3)

Call these two the long sides. In particular no nonparallel side can have that length.

The pentagons assigned to band i cover its R_i, up to shared edges. Let m_i be their number and K_i their total area. Some boundary pentagon in the band covers a positive-length subsegment of the central parent side; m_i>=1. The central rectangle has area 2(S_i-8W)d_i and the area outside it within U_i is <=576W^2. Consequently

    |K_i-2S_i d_i| <= 600W^2.                           (4)

## 2. At least two nonsingleton bands

A singleton band is one with m_i=1. Its one pentagon contains R_i, hence has a positive-length boundary side and a positive-length H contact. If two adjacent bands i,i+1 are singletons, only their two boundary pentagons occur around the corresponding H corner. Indeed the corner is within 2W of the corresponding parent vertex, and every other U_j avoids the radius-6W ball there: its endpoint balls are distant and the support of R_j is separated by >=S-W. Both pentagons already spend their acute angle at a parent transition. Thus at the H corner the three angles must be 120/120/120 (both pentagons must occur, since the central rectangles approach the two H sides and their assigned pentagons contain their full relative-interior central parts). The outward common ray between the two pentagons increases each of the two consecutive parent support forms by one per lattice step. It continues to the parent boundary without a split or additional corner, since no other tile is present in the corner neighborhood; the parent is reached after min(d_i,d_{i+1})<=W steps. Equality of gaps would split a parent corner, impossible.

Orient traversal so the unique acute angle of every boundary pentagon is at the start of its boundary arc, as in A74. The outward ray must hit side i+1, the side after the parent corner: if it hits side i, the preceding pentagon has acute angle at the end of its arc, opposite to the chosen chirality. This can be seen in coordinates with successive outward normals x and x+y, where the ray is (1,0) and the two boundary directions are (0,1) and (-1,1). Therefore d_i>d_{i+1}. If S_i>=S_{i+1}, the difference of the two products in (4) is at least 2S. Their areas differ by <=D, contradicting (1). Thus

    singleton i and i+1 imply S_i<S_{i+1}.             (5)

The equiangular closure equations are S_i-S_{i+3}=-(S_{i+1}-S_{i+4}) (cyclic indices). Five consecutive increasing side lengths violate these equations. In particular five consecutive singleton bands are impossible; the number N_s of nonsingletons is at least two. This replaces the regular-parent stronger condition N_s>=3, without assuming gap equality or regularity.

## 3. Long-side incidence ledger

The length of H side i is S_i+d_i-d_{i-1}-d_{i+1}>=S_i-2W, from its endpoints in the local axial frame. Call an interior pentagon that is the sole positive-length neighbor of an H side a full-span neighbor. It is assigned to that side's band since its H contact meets the central rectangle. Each of its two long sides has length >=S_i-14W. A full-span pentagon cannot terminate at a flat vertex where another terminating long side in the same band extends away collinearly on the same shore of the line: the total available projection is only S_i+12W, and (3) makes the second length >26W. Different H sides cannot have the same neighbor, by convexity (a segment between points on distinct relative-interior sides passes through int H).

Let t count full-span interior neighbors. Let v_H count the split vertices on H true sides, i.e. the excess of its positive-length contact count over six. Let F0 count boundary pentagons that do not touch their own band's parent side in positive length along a long side. A boundary pentagon touches at most one parent side along a long side, and it is its assigned side. An unsplit H side whose sole neighbor is a boundary pentagon with positive-length contact on its assigned parent side gives a singleton band: the full inner long edge has length >=S_i-2W and the outer long edge length >=S_i-14W. Both cover the common longitudinal interval [20W,S_i-20W], so the tile contains the entire slab of width d_i there. The rest of the band has area <=80W^2+576W^2<A; a second assigned pentagon cannot fit there. If such a boundary H-neighbor lacks that parent contact, it is one of the F0 pentagons. Distinct H sides have distinct neighbors. Thus every nonsingleton is either split, or has one of the t or F0 neighbors, giving

    N_s <= t+v_H+F0.                                   (6)

An internal long side is a pentagon's long true side having no positive-length contact with either P or H. Let I count these sides with multiplicity over pentagons. There are 2C long sides, of which at most b-F0 meet P and at most 6+v_H meet H. Thus

    b+2q+F0 <= I+6+v_H.                                (7)

Suppose there is no full common maximal long side of two pentagons. Each internal long side must then contain a genuine split (flat vertex in its relative interior where the neighbor changes), or must terminate at an interior point of a longer side of its sole neighbor. Otherwise its only neighbor would match the whole side. In either event it is incident along its line to a flat vertex, at which there are other sectors totaling 180 degrees and at least one acute tile abutting the flat side. The vertex is interior to P: a shared internal side cannot extend past a boundary endpoint along its own line, unless it lies on the boundary. Since all boundary pentagon acutes occur at parent transitions, each distinct such flat vertex consumes a distinct interior pentagon's unique acute angle. A genuine split of H also consumes one of these angles. Along the H line at such a split neither terminating side is internal, and no flat-side charge for an internal long side is possible there (the only flat sector is H). Hence the number of flat vertices available for internal long sides is at most q-v_H.

At a flat vertex there are at most three collinear true sides incident to it (the flat side and the two terminating sides). If it charges three internal long sides, all three pentagons belong to the same band: the directions are parallel, so only that band or its opposite could be used, and opposite bands are disjoint. There is an acute angle on at least one terminating side along the flat line, also in the three-acute case. This acute cannot belong to any of the t full-span interior pentagons by the projection obstruction above; the two terminating long sides would not fit in the band's longitudinal range. Thus at most q-t vertices can charge three internal long sides. All others charge at most two. Choosing one incident vertex per internal side, or simply overcounting all incidences, proves

    I <= 2(q-v_H)+(q-t).                               (8)

Combining (6)-(8) yields

    b+F0+v_H+t <= q+6,      b+N_s <= q+6.             (9)

The estimate uses the actual collinear side incidence, not the weaker planar degree surplus alone.

## 4. Closing the no-match case through branching eleven

There must be at least six boundary pentagons when q=0 (H has six distinct neighbors). For q=1 the A96 degree ledger gives b>=7; for q>=2 the A74 planar inequality gives b+q>=9, in particular b>=7 for q=2. Together with N_s>=2, (9) excludes q<=2.

For q>=3, the A74 small-core theorem applies: delta=b+q-9<=1, and q+1<=3+delta. Thus q=3, C=10, b=7, delta=1. Its four-vertex core is the diamond K4 minus an edge, with all vertices outer and exactly five edges, by connectedness and outerplanarity. The exact ledger 2a+2c+s+v=2delta has a=1; hence the entire interior split surplus v is zero, including H. All H sides are unsplit, and its degree in the core is at least two, so t>=2. Equation (9) now forces t=2 and F0=0.

We prove a stack assertion for this last configuration. If all interior true sides are unsplit (v=0) and F0=0, each band has exactly one boundary pentagon. Start from the unique neighbor of the band's H side. If it is boundary, the preceding singleton argument applies. Otherwise it is a full-span interior pentagon. Its outward long side is unsplit, so its unique neighbor contains that side. The neighbor is again assigned to the same band: its long contact has length >12W, hence is in the parallel long direction, and the opposite band cannot meet it. Its other parallel side loses at most 12W in length. Continue outward across the successive long sides, strictly decreasing the inward coordinate, so no tile repeats. There are at most C tiles. At each step the full shared side is contained in the next tile and its parallel side still has length >=S_i-(2+12C)W. The process must terminate in a boundary pentagon, whose other long side lies on P_i because F0=0 (a boundary neighbor cannot touch P_i on its already occupied inward side). The entire stack covers the slab between H_i and P_i on a common longitudinal interval [Z,S_i-Z], Z=(20C+20)W: each of its long sides has the stated length and lies within [-6W,S_i+6W], so contains that interval, and convexity fills the rectangle between each consecutive pair of such sides. The rest of U_i has area at most 4ZW+576W^2<A by (1). There is no room for any other assigned pentagon. This establishes the assertion, including the case of a one-tile stack.

Consequently b=6, contradicting b=7. We have proved existence of a full common maximal long side for every shell satisfying (1).

## 5. Arithmetic on the matched pair

Let the common side have length ell. Its two pentagons have widths w_1,w_2<=12W, and clips 0<c_j<w_j. For either tile the area equals one of

    2 ell w_j-c_j^2,             (uncut common edge L)
    2 ell w_j+c_j(2w_j-c_j).    (cut common edge L-c)

In both cases the error relative to 2 ell w_j has magnitude <=144W^2. Thus |2 ell(w_1-w_2)|<=D+288W^2<2ell; the last inequality follows from ell>=A/(24W)-12W and the final gate (1). Widths are integers and therefore equal, say w.

If both edges are uncut, the areas differ by |c_1^2-c_2^2|<=D. Equal clips would give congruent tiles, prohibited. For different positive integer clips, their square gap is at least the smaller clip, which is consequently <=D. If both edges are cut, write the correction as w^2-(w-c_j)^2; the same argument gives a true side w-c_j<=D. If one edge is uncut and the other cut, the area gap is at least 1+(2w-1)=2w, since c(2w-c)-(2w-1)=(c-1)(2w-c-1)>=0. Then w<=D/2, also a true side. This proves the short-side charge and excludes D=0.

## 6. Sparse charge and hierarchy bound

At a fixed area K and fixed D, there are O_D(tau(K+O_D(1))) short-side pentagon shapes, where this notation means a finite sum of divisor counts at bounded positive shifts. Explicitly, if L,w,c has a member <=D then c<=D and for each such c the equation 2Lw=K+c^2 gives at most tau(K+c^2) possibilities up to axis interchange. Otherwise a shortened side, say s=w-c, satisfies 1<=s<=D. Then

    K+s^2 = w(2L-w+2s).

For fixed K,s every divisor w determines L and c, with positivity only reducing the possibilities. Sum over s and the two orientations. The area interval has D+1 integer values, all <=6n^2, and the elementary divisor bound gives Q_D=O_{D,epsilon}(n^epsilon) for every epsilon>0. The usual A96 low-side count does the same for L.

At fixed D, as M grows, A>=M/2. A sufficiently large constant K_B (e.g. 10^4 B) makes (1) automatic whenever S>=K_B M^(2/3), because W<=2CM/S (we already proved CM>=S), W^3<=8 C^3 M/K_B^3, and C<=B. Indeed the final gate is A>100WD+30000W^3, the cubic term is then <M/4, the fixed-D term o(M); the other gates follow from W=O_B(M^(1/3)), S>=K_B M^(2/3) with the same large constant in the inequality 2S>D+1200W^2. Finitely many small M may be absorbed into the constants. If the parent satisfies S>=kappa sqrt(area(P)) and the good node has no short-side leaf, failure of S>=K_B M^(2/3) gives area(P)<K_B^2 M^(4/3)/kappa^2; its descendant count is at most area(P)/A=O_{D,kappa,B}(1+M^(1/3)).

Use A96's acute potential: remove at most 2L charged nodes (nonhex parent or low-sided child), at most 2L uncharged nodes having an internal pentagonal child, and at most Q_D good one-hex nodes with a direct short-side leaf, since each such leaf has just one direct parent. Remove the F remaining exceptional one-hex producers in (2). Every remaining internal node either has no hex children (all direct leaves), one hex child with the new descendant bound, or multiple hex children with the uniform parent-area cap of A96's two-hex triangle theorem combined with A74's matched-transition shell theorem for pure-hex cores. Thus every remaining component has O_{D,kappa}(1+M^(1/3)) nodes even before pruning, and the number of components is <=1+11(4L+Q_D+F). Counting original internal nodes and using r-1<=10 times that count gives r<=C_{D,kappa}(1+M^(1/3))(L+Q_D+F+1). For A>=D, M<=12 n^2/r. As M>=1 this proves (2). This improvement charges genuinely short-sided pentagons rather than all irregular parents.

## Evidence and scope

Dependencies: A96 [acute budget](hierarchy-acute-budget-agent96.md), blob 1a8f0f3c6a3142517137e39a649f6a3a62c283c6; A96 [uncharged geometry](eight-child-area-order-agent96.md), 8374a1755d2c347c1de9378d1ee916e105108bfb; A74 [boundary shell and small core](boundary-transition-shell-agent74.md), c769b16b06dbd6d5b500b7c3ed5725552af1ca9b; A96 [regular single core](single-core-thin-shell-agent96.md), c1e34e36a74f12ec56cd0795d4d413816bfc755c; A96 [two-hex triangle cap](two-hex-triangle-cap-agent96.md), c56920041f1940646ebb827d66a6098c2c939e9e; A42 [pentagon normal form](variable-track-asymmetry-agent42.md), e68d52679eafe6129ac234c952f0f74efc46909d. Dependencies and new geometry are author-level, independent review required.

[Lean scalar checks](../sims/ThinShell4.lean), Lean 4.36.0-rc2 with --error=hasSorry, eleven named declarations pass using only propext, Classical.choice, Quot.sound. These check the closure obstruction, incidence inequalities, small core gates, singleton ordering, width equality, square gap, mixed clipping and divisor identity, and long-side gate. They do not formalize the geometric band construction or the hierarchy. No change to original count.

The actual residual is arbitrary small parent side lengths (which may occur in large-area highly irregular hexagons), more than one core at branching >11, or unrestricted nonhierarchical tilings. Q10.2 remains open.
