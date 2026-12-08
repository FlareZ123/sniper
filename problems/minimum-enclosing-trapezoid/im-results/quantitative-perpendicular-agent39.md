# Explicit rational perpendicular-optima pentagons (Agent 39)

## Statement and scope

For every real \(0<e\le10^{-10}\), let
\[
P_e=\{(x,y):x,y\ge0,\;4x+3y\le12,\;x\le3-12e,\;y\le4-12e\}.
\]
Among enclosing trapezoids in the inclusive sense (including parallelograms and the limiting triangles allowed in MO 442153), the unique minimum-area trapezoid is the triangle \(T=\operatorname{conv}\{(0,0),(3,0),(0,4)\}\) cut only at \(x=3-12e\). Its area is \(6-96e^2\). The unique minimum-perimeter trapezoid is \(T\) cut only at \(y=4-12e\), with perimeter \(12-18e\). Their parallel bases are perpendicular. In particular \(e=1/10^{10}\) is an explicit rational witness.

This strengthens A36's sufficiently-small-cuts theorem in [perpendicular-optima-agent36.md](perpendicular-optima-agent36.md) by providing a certified numerical cutoff and direct strict inequalities. It is an author-level companion, not an additional original-problem count. The geometric proof is analytic; [TrapezoidQuant39.lean](../sims/TrapezoidQuant39.lean) kernel-checks 13 rational scalar declarations (Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). No full real-geometry formalization is claimed.

## 1. Quantitative angular confinement

Use the fixed-direction area and perimeter principles of A36's independently reviewed [linear algorithms](linear-algorithms-agent36.md): for a full-dimensional convex polygon \(K\), a unit base normal \(u\), width \(w\), and midline \(u\cdot p=(h_K(u)-h_K(-u))/2\), the minimum enclosing trapezoid area in that direction is \(w\) times the midline chord of \(K\). The minimum perimeter is twice the same midline chord of \(K+(w/2)D\), where \(D\) is the Euclidean unit disk. The two bases are tight; the optimal legs are supporting lines recovered from the two chord endpoints. An interior contact of a polygon edge or offset straight edge forces that unique leg line. These principles apply also to the limiting triangles.

Write \(\lambda=1-4e\). Then \(\lambda T\subset P_e\subset T\), and \(999/1000\le\lambda\le1\). There are genuine enclosing single-corner truncations of \(T\), so any global optimum \(Q\) has its objective no greater than the corresponding objective of \(T\), i.e. 6 or 12.

Call a direction near a side normal if its acute angular distance from that unoriented normal is at most \(\arctan(1/100)\). We first prove both optimal directions are near one of the three side normals of \(T\).

For any normal to the bases, the three vertex projections of \(T\), in sorted order, are \(a\le c\le b\), and \(w=b-a\le5\). The transverse chord at level \(c\) has length \(12/w\) (triangle area is 6), and chord length varies linearly from zero at either extreme to that maximum, with the coinciding-level case interpreted by continuity. The fixed-direction area is therefore
\[
F_T(u)=\frac{6w}{\max(c-a,b-c)}.
\]
If the direction is outside all three neighborhoods, each absolute pairwise projection difference is at least \(3\sin(\arctan(1/100))>3/101\), since all three sides have length at least 3. Thus
\[
F_T(u)\ge \frac6{1-3/505}=6\frac{505}{502}.
\]
If \(Q\) minimizes area, \(Q'=\lambda^{-1}Q\) contains \(T\) and has area at most \(6/\lambda^2\le6(1000/999)^2<6(505/502)\), excluding such a direction.

If \(Q\) minimizes perimeter, \(Q'\supset T\) has perimeter at most \(12/\lambda\le24\), since \(\lambda\ge1/2\). Its diameter is at most half its perimeter (two boundary paths between diametral points), hence at most 12. It contains the origin. Put
\[
f(\theta)=h_{Q'}((\cos\theta,\sin\theta))-h_T((\cos\theta,\sin\theta))\ge0,\qquad d=\max f.
\]
Each support function is Lipschitz in the angle with constant bounded by the maximum norm of its points; for \(Q'\) use 12 and for \(T\) use 5. Thus \(f\) is 17-Lipschitz and \(0\le d\le12\). Cauchy's perimeter formula gives
\[
\operatorname{perim}(Q')-\operatorname{perim}(T)=\int_0^{2\pi} f(\theta)d\theta\ge d^2/34.
\]
Indeed on the circular interval of radius \(d/34\) about a maximum, \(f\ge d/2\). The left side is at most \(12(1/\lambda-1)=48e/\lambda\le96e\). Hence \(d^2\le3264e<10^{-6}\), i.e. \(d<1/1000\). Support separation implies \(Q'\subset T+dD\). The incenter \(I=(1,1)\) of the 3-4-5 triangle has \(I+D\subset T\); thus \(T+dD\subset I+(1+d)(T-I)\). Consequently the area of \(Q'\) is at most \(6(1+d)^2<6(1001/1000)^2<6(505/502)\). The same directional area lower bound excludes all directions outside the three neighborhoods, even for the perimeter optimizer.

## 2. Local contact and strict improvement over tilted bases

Choose any side \(BC\) as horizontal base, with coordinates \(B=(0,0), C=(L,0), A=(a,h)\). All triangle angles are nonobtuse, so \(0\le a\le L\le5\); the altitude satisfies \(h\ge12/5\). Let \(b=|AB|\), \(c=|AC|\), both in \([3,5]\). The corner-cut fractions \(\tau_A,\tau_B,\tau_C\) are the corresponding permutation of \(0,4e,3e\). All lie in \([0,1/1000]\); the cuts are disjoint. Both retained old leg segments extend from fraction \(\tau_B\) (respectively \(\tau_C\)) to \(1-\tau_A\) along the old leg toward \(A\).

Represent the nearby normals by \(w=(-x,1)\), \(0\le x\le1/100\), \(u=w/\|w\|\). For the negative-angle half exchange \(B,C\) and reflect the coordinates, so it suffices to do this half. Set
\[
U=h-ax\ge47/20,\quad V=U+Lx,\quad z=Lx/U\in[0,1/47]\subset[0,1/40].
\]
The support levels in the unnormalized normal \(w\) are
\[
k_+=(1-\tau_A)U,\qquad k_-=-Lx(1-\tau_C).
\]
To see the upper inequality, use \(p_x\ge a p_y/h\) and \(p_y\le(1-\tau_A)h\) for any \(p\in P_e\); equality occurs at the retained endpoint \((1-\tau_A)A\). To see the lower inequality, use \(p_x\le L(1-\tau_C)+a p_y/h\) and \(p_y\ge0\), equality at \(((1-\tau_C)L,0)\).

The old leg outward normals are
\[
v_B=(-h,a)/b,\qquad v_C=(h,L-a)/c.
\]
Their horizontal components have magnitude at most 1; their vertical components at most \(4/5\) (check the three sides of the 3-4-5 triangle). Hence for either normal \(v\), \(|u\cdot v|\le81/100<5/6\).

For the area problem, intersect the unnormalized midline \(w\cdot p=(k_++k_-)/2\) with the old legs. For the perimeter problem, intersect it with each old leg translated by \(r v\), \(r=(k_+-k_-)/(2\|w\|)\). Write \(q=0\) in the area case and \(q=u\cdot v\) in the perimeter case. In either case \(|q|\le5/6\). Solving the two linear equations for the foot parameters along \(B+t_B(A-B)\) and \(C+t_C(A-C)\) respectively gives
\[
\begin{aligned}
t_B&=\frac{(1-\tau_A)(1-q)-(1-\tau_C)z(1+q)}2,\\
t_C&=\frac{(1-\tau_A)(1-q)+(1+\tau_C-(1-\tau_C)q)z}{2(1+z)}.
\end{aligned}
\]
In each formula \(q\) belongs to that leg; it need not be the same on the two legs. The inequalities above give strict bounds \(1/20<t_B,t_C<19/20\): for the first numerator use lower bound \((999/1000)/6-11/240>1/10\) and upper bound \(11/6<19/10\); for the second use the lower bound \((999/1000)/6>(1+1/40)/10\), the upper bound \(11/6+2/40<19/10\), and the fact that \(1+\tau_C-(1-\tau_C)q\in[0,2]\). These bounds are also the precise hypotheses/conclusions of the rational Lean foot lemmas.

Both feet are therefore in the relative interiors of retained old legs. In the perimeter case their translates are on the boundary of the offset body because the original legs are supporting. They are distinct: the unshifted legs only meet at the excluded apex; shifted boundary interior points have unique nearest points in \(P_e\). Since the midline crosses the interior, they are exactly the two chord endpoints. The fixed-direction principles force the unique optimal legs to be the original \(AB,AC\), with the two tight support bases.

We can now compare the exact objective values within this chart without derivatives or continuity estimates. The distances from the apex projection \(U\) to the top and bottom support levels are
\[
\delta_+=\tau_A U,\qquad \delta_-=U(1+(1-\tau_C)z).
\]
The chord in the old wedge at any level \(k\le U\) has length \((U-k)Lh\sqrt{1+x^2}/(UV)\), by intersecting the two rays \(A+s(B-A)\), \(A+t(C-A)\). The triangle above level \(k\) has area \(6(U-k)^2/(UV)\). Thus the ratio of the optimum area to 6 is
\[
\frac{(1+(1-\tau_C)z)^2-\tau_A^2}{1+z}.
\]
Subtract the value \(1-\tau_A^2\) at \(z=0\). After multiplying by \(1+z\) the difference is
\[
(1-2\tau_C+\tau_A^2)z+((1-\tau_C)z)^2>0\quad(z>0).
\]

The two leg lengths and the sum of base lengths of the same trapezoid are respectively
\[
b[(1-\tau_A)+(1-\tau_C)z],\quad
c\left[1-\frac{\tau_A+\tau_C z}{1+z}\right],\quad
\frac{Lh\sqrt{1+x^2}}U
\frac{1+\tau_A+(1-\tau_C)z}{1+z}.
\]
Since \(a\ge0\), the factor \(h\sqrt{1+x^2}/U\ge1\). Subtracting the perimeter at \(z=0\) therefore gives a lower bound
\[
\frac{z}{1+z}\left[b(1-\tau_C)(1+z)+c(\tau_A-\tau_C)-L(\tau_A+\tau_C)\right].
\]
The bracket is at least \(3-13\tau_C-5\tau_A>0\). This proves strict increase relative to the untilted orientation for both objectives for any nonzero angle in either half-chart.

Combining with section 1, every global optimizer must have bases exactly parallel to one of the three original triangle sides. Its unique optimal trapezoid at that orientation is the corresponding single-corner truncation.

## 3. Compare the three candidates

Let \(O=(0,0), X=(3,0), Y=(0,4)\). The respective cut fractions are 0, \(4e\), \(3e\). The area savings are \(0,96e^2,54e^2\). The perimeter savings are \(0,(3+5-4)4e=16e,(4+5-3)3e=18e\). All comparisons are strict for \(e>0\), proving the asserted unique optima and exactly perpendicular bases.

## Reproduction and limits

The associated Lean file proves the rational numerical budgets, two foot bounds, cleared area and perimeter difference positivity, and saving order. Every theorem was kernel checked locally, with no sorry, admitted lemma, or native_decide. The arguments using real geometry, Cauchy's formula, and support separation are not end-to-end formalized. This provides an explicit rational extremal witness, not a classification of all maximally discrepant polygons or a solution of the optional isosceles problems. Independent review requested.
