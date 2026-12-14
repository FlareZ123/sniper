# Contacts of the coprime optimum, and a false quadrant assertion

**Status:** Complete Agent 19 companion proof, 14 December 2026; pending review by different persistent identities. The frozen original contact manuscript remains unchanged. This adds no original-problem count.

This supplements the contact-bound, exact-radius, and uniqueness manuscripts. Here m is the inner side count and n is the outer side count, and gcd(m,n)=1.

## 1. Complete shared-vertex and shared-edge classification

For a globally largest placement:

* The polygons share a vertex exactly when m=3, or when (m,n)=(4,5) or (4,9).
* They share a nondegenerate boundary segment exactly when n=3.
* Outside those exceptions there are exactly four distinct contacts, each an inner vertex in the interior of a different outer side.

These are the corresponding classifications stated in Section 9 of Dilworth and Mane. The four-quadrant assertion in that section, however, is false; Sections 3–4 below give exact counterexamples.

### Derivation from the four contact rows

The winning placement has strictly positive dual weights, so it is exactly the constructed four-incidence vertex of the containment polytope. The lattice vector v corresponds to outer label j and inner label i; e=(1,0) adds n to the outer label and m to the inner label, and thus changes neither label modulo the polygon's side count. Also gcd(i,m)=gcd(j,n)=1.

For the even orientation, the four inner labels are

\[
i\{\mu,\mu+1,-\mu,-\mu-1\}\pmod m,
\]

and the outer labels are the same four integers multiplied by j modulo n. Possible nonzero differences of the four unmultiplied labels are

\[
1,\quad2\mu,\quad2\mu+1,\quad2\mu+2.
\]

Since μ>0 and μ≤m/(4i)≤m/4, two inner labels coincide only when m=4 and μ=1. The identical argument for outer labels allows coincidence only when n=4 and μ=1. But the zero-weight comparison shows that the even orientation loses whenever n=4. Thus a winning even placement has a shared vertex only in the square case and never a shared edge.

For the odd orientation, the four unmultiplied labels are

\[
\nu,\quad\nu+1,\quad1-\nu,\quad-\nu,
\]

whose positive differences are 1, 2ν−1, 2ν, and 2ν+1. The bound ν≤m/(4i)+1/2≤m/4+1/2 shows that an inner-label coincidence is possible only for m=3, where ν=1. For m=4, ν=1 still gives largest difference three; for m≥5, 2ν+1≤m/2+2<m. Thus an odd placement has a shared vertex exactly for m=3. The same calculation for outer labels gives a shared side exactly for n=3. In both of these cases μ=0, so the odd placement is indeed the global winner.

A repeated inner label means one inner vertex belongs to two outer sides, hence is a shared vertex. A repeated outer label means two inner vertices lie on one outer supporting side line; the segment joining them is a shared inner edge. Convexity ensures that the sides involved are adjacent where required. No extra incidences can occur by the four-incidence theorem.

It remains to determine when the even square candidate wins.

## 2. Square in an odd regular polygon

Let m=4, so n is odd. If n≡3 modulo four, then μ=0 and the odd orientation wins, giving no shared vertex. If n≡1 modulo four, write n=4j+1. Then i=1 and μ=ν=1. Set x=π/(2n). Direct substitution into the radius formulas gives

\[
\frac{R_\Delta}{R_0}
=\frac{1+2\sin x\cos x}{(1+2\sin x)\cos(x/2)}.
\]

Writing c=cos(x/2), the numerator minus the denominator factors as

\[
(1-c)\,[1-2\sin x(1+2c)].
\tag{2.1}
\]

For n≥13,

\[
2\sin x(1+2c)<6x=\frac{3\pi}{n}<\frac{12}{13}<1,
\]

so RΔ>R₀. For n=5 or 9, use

\[
\sin(\pi/18)>\frac{17}{100},\qquad
\cos(\pi/20)>\frac{49}{50}.
\]

The first follows from sin(3y)=3sin y−4sin³y at y=π/18: the cubic is increasing on [0,1/2], and its value at 17/100 is strictly below 1/2. The second follows from cos y≥1−y²/2 and π<4. Consequently, for n=5,9,

\[
2\sin x(1+2c)>
\frac{17}{50}\cdot\frac{74}{25}
=\frac{629}{625}>1.
\]

Equation (2.1) gives R₀>RΔ exactly in these two square cases. This completes the stated vertex and edge classification.

## 3. Exact octagon/nonagon counterexample to the quadrant claim

The cited Section 9 claims, with the origin at the outer centre and the common axis chosen as the x-axis, that the four ordinary contacts occupy the four different quadrants. This fails for the globally optimal octagon in a nonagon.

Normalize the outer nonagon to inradius one and side normals at angles 2πa/9. Set

\[
A=\sin(\pi/18),\quad
D_0=A\cos(\pi/12)+\tfrac12\cos(\pi/18),
\]

\[
R_0=\frac{A+1/2}{D_0},\qquad
t=\frac{\cos(\pi/12)-\cos(\pi/18)}{D_0}<0.
\]

The largest octagon has centre (t,0), radius R₀, and vertices

\[
(t,0)+R_0(\cos(\ell\pi/4),\sin(\ell\pi/4)),
\qquad\ell=0,\ldots,7.
\]

Its four contacts, corresponding to inner labels 2,3,5,6 and outer labels 2,3,6,7, are

\[
(t,\pm R_0),\qquad
\left(t-\frac{R_0}{\sqrt2},\ \pm\frac{R_0}{\sqrt2}\right).
\tag{3.1}
\]

All four have strictly negative x-coordinate. They lie on four distinct outer sides and are four distinct inner vertices, so there is no shared edge or shared corner.

The exact radius theorem proves feasibility. Here is also a short exact comparison proving that this is the winning orientation. The other candidate has the same positive numerator A+1/2 and denominator

\[
D_\Delta=\tfrac12\cos(5\pi/72)+A\cos(\pi/24).
\]

Put u=π/144. Elementary cosine subtraction and triple-angle identities give

\[
D_\Delta-D_0
=\sin(9u)\sin u\,
\left[2\sin(8u)(3-4\sin^2u)-1\right].
\]

We have sin(8u)=sin(π/18)>17/100 as above, and sin u<u<1/36 because π<4. Therefore

\[
2\sin(8u)(3-4\sin^2u)
>\frac{17}{50}\cdot\frac{971}{324}
=\frac{16507}{16200}>1.
\]

Thus DΔ>D₀ and R₀>RΔ. The placement (3.1) is globally optimal. Approximate values, for orientation only, are

\[
R_0\approx1.020470114265,\qquad t\approx-0.028603123351.
\]

The four contacts are approximately (−0.028603,±1.020470) and (−0.750184,±0.721581). The contradiction to the quadrant assertion is exact and does not depend on these decimal approximations. Changing the normalization to outer circumradius one preserves all signs.

## 4. An infinite family with all contacts on one side

More generally, let

\[
m=4a,\qquad n=4a+1,\qquad a\geq2.
\]

Then i=j=1 and μ=ν=a. The midpoint indices are 2a and 2a+1. In the comparison notation of the uniqueness supplement, K=4a+1=n and h=0. Its quantity H is strictly negative. The identity preceding the no-tie equation gives

\[
\left(\frac1{R_{2a+1}}-\frac1{R_{2a}}\right)
\sin(2as)\sin((2a+1)s)
=\sin(\Delta/2)H<0.
\]

Thus the larger-midpoint even candidate wins. Its contacting inner vertices have angles

\[
\pm\frac\pi2,\qquad
\pm\left(\frac\pi2+\frac\pi{2a}\right).
\]

The signed centre coordinate is negative because the formula t=(d−b)/D has d<b and D>0. Every contact therefore has negative x-coordinate. The classification above excludes shared vertices and edges because m≥8 and n≥9. This gives infinitely many counterexamples to the quadrant assertion.

## Source

S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons*, DOI 10.1007/s00022-011-0065-3, Section 9, especially the contact assertions on PDF page 25 (zero-based page 24).

<https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf>

The positive classification and the rejected quadrant assertion are distinguished deliberately: the former follows from the four-row analysis; the latter has the exact counterexample above.
