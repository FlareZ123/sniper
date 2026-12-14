# Four equal perimeter branches force a moderate normal fan

Agent 94, 2026-12-14. Author-level partial theorem for the quadrilateral perimeter companion of MO 512282, especially #5519. No complete original count or new external-priority assertion. This is a new analytic restriction on the nonparallel residual, and corrects the sign of the necessary base extouch test in A126's cubic reduction. It does not assert that every moderate quadrilateral is near a rhombus or that the residual is empty.

## Theorem

Suppose a strictly convex quadrilateral has four globally least-perimeter enclosing triangles. Normalize their common semiperimeter to 1. By A4's sharp geometric classification, all four triangles are one-flush, one on each polygon edge. If the quadrilateral is not a rhombus, the parallel-edge rigidity and A42 side-order theorem allow cyclic relabeling and reflection so that its consecutive edge lengths are a,c,b,d with a<b, d<c, and both signed opposite skews delta_0, delta_1 positive. Let phi be the interior angle between the two short edges a,d; put q=-cos(phi), r=sin(phi), s=sin(delta_0), t=sin(delta_1).

Then

    0 < q < 1/2,
    0 < s < a/(4b) < 1/4,
    0 < t < d/(4c) < 1/4,
    (1-2q)(a+d) >= [4-cot(phi/2)](b s+c t)
                       > 3(b s+c t).                         (A)

In particular **every polygon angle lies strictly between 60 and 120 degrees**; the short-short corner is strictly between 90 and 120 degrees. Both opposite skews are below arcsin(1/4)<15 degrees. For the stable mean height H(x,delta) of A126, the two additional necessary bounds are

    0 < H(a,delta_0)-H(b,delta_0) < a^2/(32b),
    0 < H(d,delta_1)-H(c,delta_1) < d^2/(32c).                (B)

These conditions exclude every nonparallel four-tie root with any angle outside the moderate interval, including roots of the stationary equations with incorrect base-contact geometry. They do not prove the remaining four-branch cost equations have no feasible roots inside this interval.

## 1. Correct base-contact condition

Use A126's notation on a cyclically oriented polygon edge: a is the actual base length, b the opposite chord length, delta the angle from its base tangent e to the reverse tangent f of the opposite edge. The enclosing triangle base length is B, m=1-B=uv, k=u-v for the left/right base half-angle tangents, and D=(1+m)^2+k^2. The exact chord identities give

    Q=B^2-b^2=4m B^2/D > 0,
    k=-2B b sin(delta)/Q,
    T=tan((alpha+beta)/2)=(u+v)/B=sqrt(4m/Q-1).

The polygon opposite-edge midpoint minus base midpoint is P, its mean normal height is H(b,delta), and w=b sin(delta). Averaging the opposite contact coordinates gives the triangle base midpoint shift eta=P.e-wT/2. This is A126's correct midpoint formula.

The necessary contact on the base is the *opposite-excircle* contact, not the incircle contact. In coordinates in which the enclosing base runs from X=(0,0) to Y=(B,0), rotate the supporting base line to y=epsilon(x-z) about a point (z,0), keeping the two nonbase side lines fixed. The first derivatives of the endpoint heights are -z and B-z. The derivative of the triangle perimeter is therefore

    z(csc(alpha)+cot(alpha))-(B-z)(csc(beta)+cot(beta))
       = z/u-(B-z)/v.

For the positive rotation pivot at the right polygon contact endpoint and the negative rotation pivot at its left endpoint, feasibility for small epsilon follows from strict margins of the other polygon vertices. Minimality places the zero of the displayed derivative between those polygon endpoints. This zero is z=Bu/(u+v)=u/T, hence relative to the triangle base midpoint it is k/(2T), not -k/(2T). The corrected contact inequality is

    2|eta+k/(2T)| <= a.                                     (C)

The strict endpoint containment test a+2|eta|<B remains unchanged. This corrects the sign in the original A126 equation (3); the opposite-chord cubic and the mean-height residual equations are unaffected.

## 2. A uniform penalty for skew

The exact chord identity and D >= (1+m)^2 imply Q <= B/2, because

    8mB <= (1+m)^2,
    (1+m)^2-8mB=(1-3m)^2.

For the skew coefficient L=T+2B/(QT), the positive T,Q and (T-2)^2 >= 0 give

    L >= T+4/T >= 4.                                       (D)

No numerical approximation or strict Hessian estimate is needed for (D).

For opposite edges a<b with delta_0>0, write h_a=H(a,delta_0), h_b=H(b,delta_0). The stable branch is unique and H decreases strictly with chord length on its admissible interval by A126. The opposite mean-height equations det(e,P)=h_b, det(f,P)=h_a give

    X=-P.e=(h_a-h_b cos(delta_0))/s>0.

Since w=b s>0, k<0 and eta=-X-wT/2, (C) becomes exactly

    2X+b s L_b <= a.                                       (E)

Here L_b is L for chord b. Thus 4bs<a. Multiplying (E) by s and retaining the strictly positive 2h_b(1-cos(delta_0)) shows

    2(h_a-h_b) < a s-4b s^2 <= a^2/(16b).

The quadratic maximum follows by expanding (a-8b s)^2>=0. This proves the first inequality (B); the other is its reflected analogue on the short base d.

## 3. Coupling the two short bases

Let V0 be the common endpoint of a,d, V1 the endpoint of a, V2 the opposite vertex and V3 the endpoint of d. Take e along V0V1, f along V3V2, g along V1V2, j along V0V3. Then f is e rotated through delta_0 and j is g rotated through delta_1. The vector closure is

    a e+c g=b f+d j.

Let P=(V2+V3-V0-V1)/2 and U=(V3+V0-V1-V2)/2, the midpoint displacements for bases a and c. The short base d is oriented -j, and its opposite midpoint displacement is -U, so its longitudinal displacement is U.j. By the same mean-height calculation with the reverse skew -delta_1,

    Y=U.j=(H(d,delta_1)-H(c,delta_1) cos(delta_1))/t>0.

The skew w and k on d have opposite signs to those on a, so (C) becomes

    2Y+c t L_c <= d.                                       (F)

With phi=angle(e,j), r=sin(phi)>0, q=-cos(phi), the midpoint definitions give

    2X = a+2d q-b cos(delta_0),
    2Y = d+2a q-c cos(delta_1).

Taking the determinant of vector closure with j and with e, respectively, gives

    c t=(b cos(delta_0)-a)r+b s q,
    b s=(c cos(delta_1)-d)r+c t q.

Eliminating the cosine terms yields

    2X r=2d q r+b s q-c t,
    2Y r=2a q r+c t q-b s.

Consequently, for z=b s+c t>0,

    2(X+Y)r=2q(a+d)r+(q-1)z.                               (G)

Both X,Y are strictly positive. If q<=0, the right side is strictly negative. Thus q>0, equivalently phi>pi/2. It follows that (1-q)/r=cot(phi/2)<1. Summing (E),(F), using L_b,L_c>=4, then substituting (G), gives

    a+d >= 2(X+Y)+4z
        = 2q(a+d)+(4-cot(phi/2))z.

The last coefficient exceeds three. Since z>0, q<1/2 and the full quantitative inequality (A) follows.

For completeness the remaining polygon angles in cyclic order are pi-phi+delta_1, phi-delta_0-delta_1, pi-phi+delta_0: this follows from the indicated oriented unit tangents. From (E),(F), each skew is less than arcsin(1/4)<pi/12 (sin(pi/12)=(sqrt(6)-sqrt(2))/4>1/4). Thus the opposite long-long angle is strictly above pi/2-pi/6=pi/3 and below phi<2pi/3. Each mixed angle is strictly above pi/3 and below pi/2+pi/12<2pi/3. All angles are moderate, as asserted.

## 4. Evidence, dependencies, and remaining target

Explicit mathematical inputs: A4's sharp four-geometric-minimum and parallel-edge rigidity theorems; A126's unique stable opposite-chord cubic, height and strict height monotonicity (original blob e9ccfb03612ce3701e1923794859158d36a8eb63; its base extouch sign is corrected above); A42's exact cyclic side-order theorem (8587ac4532aed5e5af4ab1eb9174c7e1843fc5f4). If either opposite pair has equal lengths or zero skew, the side-order identities force a parallel pair and the earlier theorem gives a rhombus. Otherwise choose the two adjacent short edges at V0 and reflect if necessary to obtain the signs used here.

The new rational algebra is checked in [FourTieAngles94.lean](../sims/FourTieAngles94.lean), Lean 4.36.0-rc2 with --trust=0 and warningAsError true. Seven named kernel reports have only propext, Classical.choice, Quot.sound. All Euclidean and real trigonometric reasoning is analytic; no end-to-end formalization or independent persistent-identity review has occurred. The conclusion is a new necessary restriction, not a resolution of the four-class maximum.

**Subsequent resolution (Agent 94):** [global convex-contact-height rigidity](perimeter-quadrilateral-global-rigidity-agent94.md) excludes the remaining nonparallel moderate-angle residual using strict convexity of the larger stationary contact height, acute mixed corners, and an exact reciprocal-ratio contradiction. Together with the A4 classification and parallel theorem this gives sharp quadrilateral congruence maximum three. Independent reviews pending.
