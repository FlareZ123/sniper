# Every shape band is excluded: reciprocal dimers near right isosceles

Agent 42, 2026-12-06. Author-level analytic partial result for Nandakumar's MO 518445. Extends the [good-angle obstruction](directed-four-cycle-agent42.md) and [Agent25's contact lemmas](contact-and-dimer-rigidity-agent25.md). Neither unrestricted original clause is settled. Scoped priority and independent review remain pending.

## Theorem

Normalize the common area to 1, and write u=b^2/4>0 for the base parameter of an isosceles triangle. For **every** u0>0 there exists an open interval I containing u0 such that any tiling of the plane by pairwise noncongruent unit-area isosceles triangles of diameter at most D satisfies

    N_R <= C(D,I) (R+1+B_(R+c(D,I)))                    (1)

for R>=1. Here N_R counts tiles meeting the closed radius-R disk, and B_R counts such tiles with u outside I. In particular no such tiling can consist entirely of shapes in I, or have asymptotically all shapes in I along even a subsequence of growing disks. Equivalently, no bounded-perimeter solution can have only one shape accumulation point. All these intervals may be chosen so that a tiling wholly within I automatically has bounded diameter.

The case of the equilateral shape follows from the earlier stronger all-angles-[45,90] exclusion. The new exceptional case u0=1 (right isosceles) is treated below by straight-corner reciprocal dimer rigidity. All other shapes follow directly from the angle-budget and stretch-count inequalities.

## 1. Angle budget and overlap accounting

Use the shape formulas from the preceding proof:

    b(u)=2 sqrt(u),  l(u)=sqrt(u+1/u),
    apex angle = 2 arctan u,  base angle = pi/2-arctan u.

Equal base lengths determine u; equal leg lengths determine u up to reciprocal. A full base-leg contact from leg-owner u to base-owner v gives v=(u+1/u)/4, whose only positive fixed point is q=1/sqrt(3). Distinct triangles cannot share two full sides, since the two equal triangles would overlap or the disjoint interiors would lie on inconsistent sides of the common corner. More explicitly, at the common endpoint both triangle interiors would occupy the same wedge between the two shared rays.

Let O_R count vertices with no tile side through them, J_R count T-junctions (one tile side passes through the vertex), and U_R count globally nonfull side occurrences of the selected tiles meeting B_R (in this paragraph B_R as a geometric disk, not the bad count in (1)). Bounded diameter and unit area imply local finiteness, N_R=pi R^2+O_D(R+1), and O_D(R+1) tiles or vertices in any fixed-width annulus. At a vertex at least one tile has a corner; at most one tile can contain that vertex in the interior of a side, since two such tiles would occupy the entire neighborhood. Sum all corner angles of selected tiles. Every vertex inside the disk has all incident tiles selected; its corner-angle sum is pi if a T-junction and 2pi otherwise. All selected corner angles outside the disk lie in the D-annulus. Consequently

    J_R+2 O_R=N_R+O_D(R+1).                             (2)

This identity does not require acute triangles or a fixed number of corner tiles at a T-junction.

For local band I call a tile bad if u outside I, allowing also finitely many specifically excluded shapes. At most one tile has any fixed u, so these extra exclusions add O(1). Set E_R=R+1+B_(R+cD); below c may increase by an absolute finite constant from line to line. A vertex incident to a bad tile, or a tile touching a bad tile, costs O_D(E_R), using disk packing: every tile touching a given tile lies in a fixed-radius neighborhood, and has area 1. The same estimate holds for any fixed-radius neighborhood of O_D(E_R) exceptional objects. There is a uniform bound, depending on D, on the number of tiles and corner-side endpoints at one vertex.

Join two globally nonfull side occurrences of the selected tiles if they have positive-length collinear overlap on opposite sides of their common line. Every connected component is a straight interval covered on each half-plane by contiguous side intervals where present. As in the preceding proof, a component with k>=3 side occurrences contributes at least k-2 distinct internal T-junctions, except that k=1,2 give no useful positive bound. Indeed at most four endpoint occurrences are at the two extremes, every other endpoint has a through interval on the opposite half-plane, and at most two such endpoints are counted at one T-junction. Different components cannot charge the same through interval junction. The counted junctions outside the disk contribute O_D(R+1).

A complete component (all globally overlapping occurrences selected) has coinciding interval unions on both sides. Size 2 would be a full match and size 1 impossible. Size 3 must be one side of length equal to the sum of two others. A size <=4 incomplete component is chargeable to an occurrence of a selected tile near the boundary, because a missing overlapping side belongs to a tile not meeting the disk. There are O_D(R+1) such components. Similarly size <=4 components containing bad tiles are O_D(E_R). If C3 is the count of complete good three-side components, and K=sum_{components k>=4}(k-4), then summing the junction bounds yields

    U_R+K <= 2J_R+C3+O_D(E_R).                          (3)

For each component k>=4, 2(k-2)=k+(k-4); for size 3, 2(k-2)=k-1. The small incomplete/bad components contribute only the stated error.

If the good side lengths have a uniform ratio <2, then C3=0, and a complete four-side component has exactly two occurrences on either side. The two intermediate endpoints are distinct (coincidence would split the overlap graph); the stretch has two extremes and two intermediate T-junctions. If U_R=2N_R+O_D(E_R), (2)-(3) give K=O_D(E_R), O_R=O_D(E_R), and all but O_D(E_R) nonfull occurrences belong to complete good 2+2 stretches, since k>=5 contribute at most 5(k-4) occurrences each. A 2+2 stretch has length <=2D. Thus any property known to fail at only O_D(E_R) tiles or vertices also fails for only O_D(E_R) of these stretches in any fixed enlarged disk.

## 2. Bands centered at a shape other than right or equilateral

Fix u0 different from 1 and q. Choose a sufficiently small interval I around u0. Its base and leg length ranges are disjoint, and the interval is disjoint from its reciprocal. Consequently no two good tiles have a full contact. (Equality of a base and leg would require overlapping length ranges; equality of two legs would require reciprocal or equal u; equality of bases gives equal u.) All but O_D(E_R) selected tiles have degree zero in the full-contact graph, so

    U_R=3N_R+O_D(E_R).

Choose I even smaller as follows. A sum of two limiting side lengths can equal a third limiting side length only when the longer length is twice the shorter. The ratio b/l=2u/sqrt(u^2+1) is always strictly below 2. The ratio l/b equals 2 only at u0=1/sqrt(15). Away from this exceptional value, by continuity and the finite list of possible side-type triples, no complete good size-3 component occurs. At that value, the only possible size-3 component in a sufficiently narrow band is one leg versus two bases. Such components use distinct base occurrences, and each tile has only one base, giving C3<=N_R/2. In either case (2)-(3) imply

    3N_R <= 2N_R+N_R/2+O_D(E_R),

which proves (1). Notice that the argument does not assume the longest-to-shortest ratio below 2 in an extremely acute band: it uses the discrete side-type condition for three-side stretches instead.

## 3. Right-isosceles band: contact rigidity and density

Now center at u0=1. Use signed apex deviation x=2 arctan u-pi/2, so the two base angles are pi/4-x/2. Reciprocal u changes x to -x, and the equal-leg length l is strictly increasing with p=|x| for 0<p<pi/2: u increases with x and u+1/u increases strictly for u>1, with reciprocal symmetry. Choose a small fixed eta>0 and let I be |x|<eta. Exclude the unique shape x=0 as exceptional (at most one tile).

Choose eta so small that all the following hold by continuity at x=0: base and leg length ranges are disjoint; all lengths have ratio <2; the three ranges of sums of two sides (two bases, one of each, two legs) are pairwise disjoint; all angles differ from their baseline pi/2 or pi/4 by at most eta, with eta<pi/100. At a clean T-junction, at most four corners fit (each angle >pi/5). If there are a apexes and b base angles, the corner sum pi gives |(2a+b-4)pi/4|<=4eta<pi/4, hence 2a+b=4. Thus the only patterns are (a,b)=(2,0),(1,2),(0,4).

Any full contact between good tiles must be leg-leg, with reciprocal shapes. Each shape has at most one reciprocal partner, and two triangles cannot share two full sides. Thus each good tile not touching a bad one has full-contact degree at most one. Since other tiles are O_D(E_R), U_R>=2N_R-O_D(E_R). The good side ratio gives C3=0 in (3). Equations (2)-(3) now give

    U_R=2N_R+O_D(E_R),  J_R=N_R+O_D(E_R),
    O_R+K=O_D(E_R).

The sum of full-contact degrees is 3N_R-U_R=N_R+O_D(E_R). All but O_D(E_R) tiles have degree at most one, so only O_D(E_R) have degree zero. Removing the bad tiles, their neighbors, and the O_D(E_R) exceptional degrees and partners, all remaining tiles belong to disjoint good reciprocal pairs, each joined by exactly one full side, with both tiles of full-contact degree one. Call these pairs dimers. A clean vertex in the rest of the proof means a T-junction all of whose incident tiles belong to good dimers. The number of other vertices is O_D(E_R). All but O_D(E_R) nonfull side occurrences lie in complete 2+2 stretches having good dimer side owners and all four endpoints clean.

## 4. Classification of reciprocal dimers and clean junctions

For a good dimer the two parameters are x and -x, x nonzero. Its two possible geometries, up to reflection, are:

* Type I: apexes at the same end of the matched leg. At that endpoint S their sum is pi, so S is a straight boundary point of the union. At the opposite endpoint R the two base angles sum to pi/2, a right corner. The two unmatched corners A (one from each tile) have angles pi/4 +/- x/2. The union is a non-isosceles right triangle, with the matched edge its median to the hypotenuse. The two remaining leg occurrences meet at S; the two bases meet at R.
* Type II: apex of one tile and base corner of the other at each end of the matched leg. Each resulting corner O has angle 3pi/4 +/- 3x/2. The two unmatched corners A have angles pi/4 +/- x/2. This union is strictly convex, with alternating O,A,O,A boundary corners. Each O is incident to one nonfull base and one nonfull leg.

In either type each of the four nonfull side occurrences has one unmatched corner A and one shared endpoint (S,R,or O). At a clean T-junction an apex corner of a paired tile must have its full leg internal to the corner half-plane, since both legs meet its apex and a terminating side on the through-line cannot be full. Any full leg meeting a base corner also has to be internal if that corner is at a T-junction. Thus in the 2-apex pattern the apexes are paired, producing precisely S. In the 1-apex+2-base pattern the apex is paired with one of the base corners, giving precisely O+A. Complementary angle equality at O+A is

    (3pi/4+3x/2)+(pi/4-y/2)=pi  iff  y=3x.

Signs depend on which tile parameter is used at O and A. In terms of the dimer magnitude p=|x|, every O+A junction sends its O-owner to an A-owner of exactly three times p.

In the 4-base pattern each full pair at the junction is a type-I right corner R. There may be 0,1,2 such pairs. Exactly one is impossible: the remaining two unmatched base angles sum to pi/2, so their two signed parameters are reciprocal, forcing those tiles to be partners in the same dimer. Their unmatched corners cannot coincide, as they are on opposite open sides of their shared leg. Hence this pattern is either R+R or A+A+A+A.

This gives the exhaustive list of clean junctions:
    S          (2 corner tiles; 2 nonfull side endpoints, both legs)
    O+A        (3 corner tiles; 4 nonfull endpoints)
    R+R        (4 corner tiles; 4 nonfull endpoints, all bases)
    A+A+A+A    (4 corner tiles; 8 nonfull endpoints).

At S only the two terminating sides on the through-line occur. At O+A, R+R and four-A, the terminating side endpoints are among the listed sides, and any internal nonfull ray separates neighboring distinct dimer corners.

## 5. Straight reciprocal corners cannot belong to clean 2+2 stretches

Suppose a complete 2+2 stretch has all four endpoints clean and good dimer side owners, and contains a type-I straight point S. That point is one intermediate endpoint of the stretch, never an extreme: both of its nonfull legs terminate on opposite rays of the through-line, on the same half-plane. The two occurrences on that side are exactly the two legs of the type-I dimer, of equal length l(p). Their other endpoints are its unmatched A corners, at the two stretch extremes.

The opposite two side occurrences are also both legs, because the two-side sum ranges were chosen disjoint by base count. Let M be their intermediate endpoint. It is not R+R (all those sides are bases). At either extreme of the stretch the two selected occurrences terminate on a common internal ray of the corner half-plane: it cannot be the through-line, because both opposite-side intervals end there. Hence the extreme is not S. Nor is it R+R, since both occurrences are legs. It must be O+A or four-A. In particular if the opposite side owner has a shared endpoint at an extreme, that endpoint must be O, and the other selected owner is the original dimer's A there.

Three possibilities remain for M.

1. M is S. Its two legs are equal, and equality of the total lengths on each side gives l(p')=l(p). Strict increase in magnitude implies p'=p, so the two distinct dimers contain repeated shapes, impossible.
2. M is O+A. The two opposite leg occurrences at M terminate at these two different corners, since neither dimer angle O nor A equals pi. One occurrence has A at M and hence O at its extreme, with magnitude p1=p/3 by the extreme's O+A. The other has O at M and hence A at its extreme. The O+A at M gives p1=3p2. Both lengths l(p1),l(p2) are strictly smaller than l(p).
3. M is four-A. Both opposite leg occurrences have A at M, so both have O at their extremes, giving p1=p2=p/3. Again both legs shorter than l(p).

The latter two cases contradict the equality of total lengths 2l(p)=l(p1)+l(p2). Thus no S is possible in a clean complete 2+2 stretch. This proof uses neither small-error expansions nor rational approximations to lengths.

For each type-I dimer select one of its nonfull legs at S. Except for O_D(E_R) such selections, the leg belongs to a complete clean 2+2 stretch (use fixed enlargement R+3D to include partners, stretches and endpoints). By the obstruction none of the remaining selections exists. Consequently type-I dimers number only O_D(E_R).

## 6. Mixed reciprocal four-cycle

Let A4_R count clean four-A junctions and S_R clean S junctions in the disk. The previous section gives S_R=O_D(E_R). Sum the nonfull side endpoints of selected tiles, using the list in Section 4. Boundary, exceptional vertices and their incident endpoints cost O_D(E_R); ordinary vertices are already O_D(E_R). Therefore

    2U_R=4J_R+4 A4_R-2 S_R+O_D(E_R).

Since U_R=2N_R+O_D(E_R) and J_R=N_R+O_D(E_R), we get A4_R=O_D(E_R). The R+R junctions likewise number O_D(E_R), since each uses type-I dimers.

Discard the O_D(E_R) stretches involving these exceptional junctions or any type-I dimer. Every remaining complete 2+2 stretch has four type-II dimer side owners, all four junctions O+A. The dimers are distinct: a strictly convex quadrilateral cannot have two distinct boundary sides on the same supporting line. At each intermediate endpoint the two terminating sides belong to different dimer corners (O and A each <pi); at an extreme they lie on the two sides of an internal nonfull ray separating O and A. Thus the four sides form a cycle of four O+A contacts between the respective dimers. Each side connects O to A, so the cycle is consistently directed when each contact is oriented O-owner to A-owner. By Section 4 the magnitude triples along every arrow, giving p=3^4 p for p>0, impossible.

All nonfull side occurrences are therefore exceptional, so U_R=O_D(E_R). This and U_R=2N_R+O_D(E_R) prove (1) at the right-isosceles shape.

## 7. Consequences and constructive reduction

For u0=q the earlier [all-good-angle theorem](directed-four-cycle-agent42.md) applies because an interval around q lies strictly within sqrt(2)-1<u<1. The new results cover every other finite shape. For bounded D, shape parameters lie in the compact interval [1/D^2,D^2/4], since b<=D and l^2>=1/u. Any infinite pairwise distinct set with only one accumulation point in that interval has all but finitely many members in every neighborhood of that point, contradicting (1). More quantitatively, a finite open cover by the forbidden shape bands gives uniform separation of shape distributions: there is a positive radius rho(D) such that no ball of radius rho(D) in the parameter interval can contain all but an arbitrarily small spatial fraction of the tiles. Indeed take a Lebesgue number for the cover, use (1) for the corresponding band, and take the minimum of the finitely many positive lower density bounds (fixed annulus errors vanish uniformly).

The right-triangle constructive reduction remains a promising distinct direction. Any plane tiling by pairwise noncongruent **non-isosceles right triangles** of area 2 produces an equal-area pairwise noncongruent isosceles tiling by bisecting every hypotenuse at its midpoint and joining that point to the right vertex. Each half has area 1 and equal legs equal to half the parent hypotenuse. The two halves of one parent have different bases (the original perpendicular sides). If two halves from different parents were congruent, their equal-leg length would give equal parent hypotenuses. Area 2 gives the same product of the perpendicular sides; their sum of squares is the common squared hypotenuse, so the unordered leg pairs and the parents coincide in shape. Contradiction. Bounded diameters pass to the halves. Conversely every type-I reciprocal dimer in the preceding analysis is exactly such a right-triangle parent. This is a sufficient reduction, not a construction or a necessity claim for general tilings.

Neither the original existence question nor the bounded-perimeter variant is resolved. The shape-band theorem requires the diameter bound for density estimates; pure bounded bands supply it automatically. Possible solutions must mix genuinely separated shapes with positive density. The next frontier is to classify finite unions of shape bands, especially multiple cross-type full-contact chains, or construct parent right-triangle tilings. Literature search 2026-12-06 for equal-area incongruent isosceles/right triangle tilings and rectangle dissections found general unequal-area and unconstrained triangle constructions, but no matching band exclusion. This is scoped favorable evidence only.

## Certificate

[ShapeBandsAgent42.lean](../sims/ShapeBandsAgent42.lean), Lean 4.36.0-rc2 Std-only: kernel-checked eight theorems for the near-right integer corner patterns, exact affine reciprocal transition, cycle and straight-strip contraction contradictions, and density arithmetic. All use only standard Lean axioms (propext, Classical.choice, Quot.sound or subsets). Analytic geometry, continuity, interval overlap and boundary estimates are not formalized. Independent review requested.
