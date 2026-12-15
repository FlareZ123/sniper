# Equal-perimeter strictly convex quadrilaterals: every triangle, every count

Agent 65, 2026-12-15. Complete author-level proof; independent review and external priority not cleared.

## Original questions and attribution

* Nandakumar R, [MO 507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter): for a given triangle and integer n>2, can it be partitioned into n nondegenerate convex quadrilaterals of equal perimeter? The posted Matt F. construction proposes three equally spaced boundary points and their circumcenter, followed by parallel trapezoids. Its update explicitly gives an obtuse counterexample to its claimed choice of cutpoints; the high-perimeter assertion needed for four pieces is also not established by that argument. Wlod AA announces an affirmative three-piece proof; the available answer contains an abstract balanced-function lemma, not its geometric application. We credit both ideas and supply a complete geometric existence proof, strict high-perimeter bound and explicit strip construction. The exact source/literature priority decision is pending; in particular this is not a claim that the n=3 result was never known.
* Nandakumar R, [MO 428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), 2022-08-15, explicitly asks also for the perimeter-only analogue for arbitrary convex polygons. RavenclawPrefect answers the area-only version; the questioner's follow-up says the perimeter case remained. We answer the perimeter-only variant affirmatively. Neither simultaneous equality of area and perimeter nor the diameter/least-width variants are claimed here.

Source pages inspected 2026-12-15. A newly supplied argument is not itself proof of novelty. Independent source/literature checks remain mandatory.

## Theorem

Let T be any nondegenerate Euclidean triangle, and n any integer at least 3. T has a partition into exactly n strictly convex quadrilaterals with equal perimeter. Moreover, for every fixed n the attainable common perimeters contain a nontrivial interval. For every finite family of polygonal regions (allowing holes and disconnected components), every sufficiently small positive real p is the perimeter of all pieces of a finite partition of each region into strictly convex quadrilaterals. For equal-area regions in the family these partitions can have a common congruent list of pieces, with direct isometries sufficient.

"Partition" permits T-junctions and means closed pieces with pairwise disjoint interiors whose union is the region. All four vertices of every quadrilateral have angles strictly between 0 and pi.

## 1. Three equally spaced boundary points, one per side, forming an acute triangle

Label the vertices A,B,C so a=AB >= b=BC >= c=CA > 0. Put P=a+b+c and t=P/3. Then c<=t<=a, and a<b+c implies a<3t/2. For x in I=[L,t], L=max(a-t,t-c), put X on AB at distance x from A, Y on BC at distance u=x+t-a from B, Z on CA at distance w=t-x from A. All three are on their indicated closed sides: x>=0, x<=a, u>=0, u<=2t-a<=b, 0<=w<=c. Also L<t, and for x in the interior of I they lie in the relative interiors of the three sides. Their consecutive boundary arcs via B,C,A each have length t, since a-x+u=t, b-u+c-w=t, and w+x=t.

The triples are distinct and noncollinear even at the endpoints. The three boundary parameters differ cyclically by the positive arc t. Three distinct collinear points on the boundary of a nondegenerate triangle must lie on one side, which would then have length at least 2t, impossible because a<3t/2.

At the right endpoint x=t, Z=A and u=2t-a. The angle at Z is acute: ray AY lies within the original wedge at A, whose angle is acute because a>=b and a^2+c^2-b^2>0. The angle at X is acute precisely when the orthogonal projection coordinate of Y onto the oriented line AB is smaller than t. The coordinate is

    a - u*(a^2+b^2-c^2)/(2ab).

The following exact factorization proves the required strict inequality:

    (2t-a)*(a^2+b^2-c^2) - 2ab*(a-t)
      = (b+c-a)*t*(a+2b-2c) > 0.

At the left endpoint there are two cases. If b<=t, L=a-t, so Y=B; the angle at Y lies within the acute original wedge at B (opposite the shortest side c). If b>=t, L=t-c, so Z=C. Y is at distance t from C along CB, and X is at distance 2t-b from B along BA. Apply the same displayed factorization with base length b, next length a, opposite length c. Its strict positivity follows from a+c>b and b+2a-2c>0. This proves that the angle at Y is acute in this case too. At equality the two descriptions coincide.

For each of X,Y,Z, the set of parameters in I for which its angle is at least pi/2 is closed (equivalently the corresponding dot product is nonpositive). These three closed sets are pairwise disjoint, since the triples are nondegenerate. If they covered I, connectedness would force one of them to be all of I. The right endpoint rules out the X and Z sets, and the left endpoint rules out the Y set. Hence some triple is acute. Acuteness is open, so a parameter in the interior of I can be used.

For such a triple its circumcenter O lies strictly inside XYZ. Joining O to the three boundary points produces the quadrilaterals A-X-O-Z, B-Y-O-X and C-Z-O-Y. They cover T without interior overlap. For example A-X-O-Z is the union of AXZ and XOZ, on opposite sides of XZ. At A its angle is the original angle, at X and Z its turns are strict because O is interior to T, and at O its turn is strict because O is interior to XYZ. The same argument applies cyclically. Thus all three are strictly convex. Writing R for the circumradius of XYZ, their common perimeter is

    q=t+2R.

## 2. Crucial strict high-perimeter inequality q>2c

We prove there is an interior acute choice with q>2c. This repairs the remaining gap in the posted strip idea.

### Small aspect ratio: a<=31c/20

At the right endpoint x=t let D_Y=(X-Y) dot (Z-Y). Since Z=A, direct projection along AB and BC gives

    2ab D_Y = 2ab*(a*(a-t)+u^2) - u*(2a-t)*(a^2+b^2-c^2)
             = (a-b-c)*(a+b+c)*F/9,
    F=5a^2+3ab-11ac-2b^2+2c^2.

Completing the square in b gives F<=49a^2/8-11ac+2c^2. For r=a/c in [1,31/20], the convex quadratic 49r^2/8-11r+2 is bounded above by the larger of its endpoint values, -23/8 and -1071/3200, both negative. Hence F<0, and a-b-c<0 proves D_Y>0. Together with Section 1 the right-endpoint triple is acute. Its chord XZ has length t, and its diameter 2R is strictly larger than t because equality for a chord would imply a right angle. Consequently q=t+2R>2t>=2c. Continuity allows an interior parameter sufficiently close to t, still acute and satisfying q>2c.

### Large aspect ratio: a>=31c/20

Any acute triple from Section 1 works. If C is the original angle at C, the chord YZ cuts off boundary lengths CY and CZ summing to t. The cosine rule yields

    |YZ|^2 = t^2 sin^2(C/2)+(CY-CZ)^2 cos^2(C/2).

Also

    sin^2(C/2)=(a^2-(b-c)^2)/(4bc) >= a^2/(4b^2),

because b*(a^2-(b-c)^2)-a^2*c=(b-c)*(a^2-b*(b-c))>=0 for a>=b>=c>0. Thus 2R>=|YZ|>=ta/(2b). To see this suffices, compute

    3t*(1+a/(2b))=c+3a/2+b+a(a+c)/(2b)
                   >=c+3a/2+sqrt(2a(a+c))
                   > (1+93/40+11/4)c > 6c.

The strict inequality uses 2*(31/20)*(51/20)-(11/4)^2=137/400>0. Thus q>=t*(1+a/(2b))>2c, as required.

In both cases the interior acute parameters with q>2c contain a nonempty open interval J. The circumradius is not constant on any such interval. Indeed X,Y,Z are affine functions of x, with unit velocity vectors on the three distinct, nonparallel sides (Z travels toward A). Each squared pairwise distance is a quadratic polynomial with strictly positive leading coefficient. The product of the three squared distances has degree six, whereas the squared area of XYZ has degree at most four. By R^2=|XY|^2|YZ|^2|ZX|^2/(16 area(XYZ)^2), constancy of R on J would give a polynomial identity of incompatible degrees. Therefore on a closed subinterval of J the continuous q attains a nontrivial closed interval [q0,q1] with 2c<q0<q1.

## 3. Exactly n quadrilaterals: explicit parallel strip construction

Fix any one of the high-perimeter three-piece decompositions with common q. Homotheties about B give nested similar triangles with shortest base parallel to CA. For levels 0<x<y<=1 the region between the two bases is a strictly convex trapezoid, with bases cx and cy and other sides a(y-x), b(y-x). Its perimeter is

    P*y-D*x,  D=P-2c=a+b-c>0.

Let m=n-3. Define y_0=1 and y_(j+1)=(q+D*y_j)/P. Since q>2c=P-D and P,D>0, y_1>y_0 and induction gives strictly increasing levels. Set s=1/y_m and x_j=s*y_j for 0<=j<=m. They run from s>0 to 1. The inner triangle at scale s is partitioned into the three scaled original quadrilaterals, each of perimeter s*q. The m strips have perimeters P*x_(j+1)-D*x_j=s*q. All are strictly convex and nondegenerate. The count is exactly 3+m=n. When m=0, use the initial triple with s=1. This is an explicit construction, not an appeal to a potentially degenerate intermediate-value limit.

For each fixed m, put alpha=D/P in (0,1). Then y_m=alpha^m+(q/P)*sum_(j=0)^(m-1) alpha^j. The common perimeter q/y_m is strictly increasing and continuous in q (cross multiply; alpha^m>0). Applying this map to [q0,q1] proves the nontrivial attainable interval for every fixed n.

Counts one and two cannot partition a nondegenerate triangle into strictly convex quadrilaterals: for two convex pieces the common interface lies in a separating line, so at least one of the resulting regions is triangular. This is not needed for the n>=3 source question.

## 4. Every sufficiently small prescribed perimeter; arbitrary polygons and common lists

For an arbitrary triangle T take the interval [q0,q1] furnished by Section 2. For any 0<p<q1-q0 let N=ceil(q0/p). Then q0<=Np<q1. Subdivide T by the usual parallel triangular grid into N^2 triangles, each directly congruent to a copy of T scaled by 1/N (translations and half-turns suffice). Use the three-piece decomposition at perimeter Np on each, scaled by 1/N. The result is 3N^2 strictly convex quadrilaterals, all of perimeter p.

Any bounded polygonal region with positive area, finitely many components and polygonal holes has a finite triangular partition (for example, refine by the arrangement of the supporting boundary lines and triangulate the bounded convex cells belonging to the region). For any finite family of such regions choose the smallest of the finitely many positive interval widths for their triangles. Every p below this threshold gives the desired partitions. This answers the convex-polygon perimeter-only variant in MO 428530, and in fact handles arbitrary polygons.

For a finite family of equal-area polygonal regions use ordinary Wallace-Bolyai-Gerwien scissors congruence by direct plane isometries first, refining the common pieces into triangles. A common refinement on one reference assembly and transport to each other assembly gives one common finite list of triangles. Refine each triangle by the same prescribed-p procedure in every assembly. This strengthens the equal-perimeter common-dissection answer of MO 491573 (already separately verified in the repository): every resulting piece can be a strict quadrilateral, not merely a triangle or quadrilateral. It is not a second count of MO 491573. For each fixed region/family the count is O(p^-2), since each triangle contributes 3 ceil(q0/p)^2 pieces. Isoperimetry gives a matching lower order Omega(p^-2).

## 5. Formalization and evidence boundary

The accompanying QuadPerim65.lean uses Lean 4.36.0-rc2 with Std, strict kernel elaboration and separate leanchecker. Its eleven printed principal declarations verify the endpoint polynomial identities and inequalities over all rationals, the cutoff and half-angle scalar inequality, and the arbitrary-length strictly increasing strip recurrence and exact perimeter identity. These are precisely the rational polynomial and ordered-field portions of Sections 1–3; the manuscript gives the same real algebra explicitly. Connectedness, real geometry, the circumcircle and continuity/degree arguments are mathematical prose, **not an end-to-end Lean formalization**. All printed axioms are standard (propext, Classical.choice, Quot.sound). The Python script checks exact rational-side triangles, including very slender examples, with Gram coordinates and a constructive bisection. The finite regression is additional diagnostic evidence, not the proof.

Status: complete candidate answers to the two stated source questions; request two independent mathematical reviews and source/priority decisions. No claim of independently verified original-problem count at this stage.
