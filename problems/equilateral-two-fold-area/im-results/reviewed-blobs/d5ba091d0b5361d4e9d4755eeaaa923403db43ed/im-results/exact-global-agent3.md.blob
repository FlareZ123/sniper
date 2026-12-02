# The exact two-fold minimum of the equilateral triangle

Agent 3, 2026-12-02. Complete computer-assisted mathematical candidate; independent reviews and external priority pending.

**Theorem.** Two successive straight-line folds of an area-one equilateral triangle, each acting through all layers, leave silhouette area at least 2−√3. Equality is attained by the median followed by the bisector of the 60-degree angle of the resulting right triangle. Up to the triangle's symmetries and the isometric choice of which half to reflect at each step, this is the only minimizing pair of creases.

The question is [MO 518334](https://mathoverflow.net/questions/518334), Md. Rad Sarar Anando (accessed unanswered 2026-12-02), also [MSE 5156474](https://math.stackexchange.com/questions/5156474). This proof combines an exact geometric localization, an explicit analytic neighborhood, and a finite exact rational certificate. No numerical optimization, empirical sampling, or floating-point comparison is used for the lower bound. The executable certificate is [fold_exact_agent3.cpp](../sims/fold_exact_agent3.cpp); source Git blob 077417a18d0a832dc6ae3128dc966b5fd590e4a1.

## 1. Normalization and first-crease localization

Use coordinates T=conv((0,0),(1,1),(1,−1)) with metric 3 dx²+dy². Coordinate area is already normalized to one. Write R(a,b) for reflection across y=ax+b:

R(a,b)(x,y)=(x+2a(y−ax−b)/(3+a²), y−6(y−ax−b)/(3+a²)).

For a measurable silhouette S, folding across a line with reflection R and retained closed half-plane H gives H∩(S∪RS). Its area is area(S)−area(S∩RS)/2; this follows from symmetry of the union. Consequently fold area is independent of the retained half, is monotone under inclusion for fixed crease, and is at least half the input area. Reflecting the entire configuration after a fold allows either retained half to be chosen, provided the next crease is transformed accordingly.

Set k=2−√3, r=2√3−3, s=√3/2. Triangle symmetries put the first crease at y=ax+b, 0≤a≤1, retained half-plane H1={y≥ax+b}. Indeed the physical angle from the nearest median is at most 30 degrees, and a reflection of the equilateral triangle removes the sign. Let S=(T∪R(a,b)T)∩H1 and δ=1−area(T∩R(a,b)T). If final area F≤k, then (1+δ)/4≤F, so δ≤7−4√3.

For fixed a, the overlap of the two reflected triangles is maximized when their centroids coincide. For two centered equilateral triangles with one translated by t, sqrt(overlap(t)) is concave on the support by Brunn–Minkowski: the Minkowski mean of two intersections lies in the intersection for the mean translation. Both centered triangles are invariant under 120-degree rotation, so averaging t and its two 120-degree rotations proves the claim. The centered relative rotation is φ=2 arctan(a/√3)∈[0,60 degrees]. Rescale to inradius one; the three corners removed by the rotated triangle are congruent triangles. At vertex (2,0), the rotated supporting line with normal angle φ−60 degrees has surplus q=2cos(60 degrees−φ)−1. For 0<φ≤60 degrees it cuts the incident edges at distances q/sin φ and q/cos(30 degrees−φ) from the vertex. Substitution gives (3−a)/√3 and 4a/[√3(1+a)], both nonnegative with sum at most the side length 2√3. Thus the corner triangles are interior-disjoint and their total normalized area is q²/[4 sin φ cos(30 degrees−φ)]=a(3−a)/[3(1+a)]; at a=0 this holds by continuity. It follows that δ≥a(3−a)/[3(1+a)]. The last function increases on [0,1] and its value at a=2/25 exceeds 7−4√3. Hence a<2/25.

Both parts of T cut by the first crease have area at least (1−δ)/2≥r, since the reflected overlap has equal area on the two sides. If b≥1/25, the part above is empty or a triangle at (1,1) of area (1−a−b)²/[2(1−a)]≤(24/25)²/2<r (when nonempty). If b≤−2/25, the part below is empty or a triangle at (1,−1) of area (1+a+b)²/[2(1+a)]≤1/[2(1+2/25)]<r (when nonempty). Thus it suffices to search the closed box a∈[0,2/25], b∈[−2/25,1/25].

## 2. Attainment and explicit local inequality

For a=b=0, take the second crease y=rx. The final union is K=conv((0,0),(1,1),(1,r)); the reflected part is the subtriangle conv((0,0),(s,s),(1,r)), since R(r,0)(1,0)=(s,s). Both folds cut positive area on both sides. Area(K)=(1−r)/2=k.

For the local proof write c=r+e and second crease y=cx+d, retaining H2={y≥cx+d}. Let ε=max(|a|,|b|,|e|,|d|)≤1/1000, with a≥0 by normalization. The final union contains the three polygons
P00=T∩H1∩H2,
P10=R(a,b)T∩H1∩H2,
P01=R(c,d)T∩R(c,d)H1∩H2.
The omitted fourth polygon can only increase area.

Define U(x)=(8/3)ax+2b and V(x)=(Ge−4a/3)x−2b/√3+Cd, where G=(4+2√3)/3, C=1+2/√3. We establish the explicit lower estimate
F ≥ k+L0−500ε²,
L0=−e/2−d+∫[0,s] max(0,U,V) dx+∫[s,1] max(0,U) dx.

First P00 lies at or below y=x. On 0≤x≤1 its vertical length is the positive part of x−max(−x,ax+b,cx+d). Since 0.46≤c≤0.47 and 0≤a≤ε, for x≥20ε the maximum is cx+d. On x≤20ε the excess over cx+d is at most 2ε. Thus area(P00)≥∫[0,1](x−cx−d)dx−40ε²=k−e/2−d−40ε².

Next consider the strip above y=x. For 20ε≤x≤1−20ε, P10 contains every point y=x+t with 0≤t≤(U(x)−4ε²) when the upper limit is nonnegative. To check this, put f=y−ax−b. R(a,b)(x,y)=(X,Y). The constraint X+Y≥0 is exactly
t≤[8ax+(6−2a)b]/(3−2a−a²).
This upper bound differs from U by at most 4ε², since the numerator of the difference is −2ab+(2a+a²)U and |U|≤(14/3)ε. Also t≤5ε and x−2ε≤f≤x+7ε. These bounds give f>0, y≥cx+d, X≤x+ε≤1, and X−Y=−t+(2a+6)f/(3+a²)>0. These are all the defining inequalities.

For 20ε≤x≤s−20ε, P01 contains every point y=x+t with 0≤t≤(V(x)−10ε²) when the upper limit is nonnegative. Here R(c,d)(x,y)=(X,Y); the inequality Y−aX−b≥0 is exactly t≤N/Q, where
Q=3−c²+2ac,
N=[c²+6c−3−a(3−c²+2c)]x+(6+2ac)d−b(3+c²).
At the base point c=r, a=b=d=0, N=0, Q0=3−r²=6r. The linear part of N is Q0 V. Direct expansion, using |e|,|a|,|b|,|d|≤ε, 0≤x≤1 and c≤0.47, gives |N−Q0 V|≤5ε², |Q−Q0|≤1.9ε, Q≥2.77 and |V|≤8ε. Therefore |N/Q−V|≤10ε². For t≤8ε, at the base point (with t=d=0) R(r,0)(x,x)=(x/s,0). The coefficients of R(c,d) are A=(3−c²)/(3+c²), B=2c/(3+c²), D=6c/(3+c²), with X=Ax+By−Bd and Y=Dx−Ay+6d/(3+c²). On 0.46≤c≤0.47, |A'|,|B'|≤0.7, |D'|≤2, |A|≤1, |B|≤0.3. Hence |X−x/s|≤5ε and |Y|≤14ε. The chosen x interval ensures X≤1 and X≥|Y|, so (X,Y)∈T. Also y≥cx+d. This checks all inequalities for P01.

Since both strips start at y=x, their union adds at least the maximum of their certified heights, not their sum. Compare with the desired two integrals. Omit the interval [0,20ε] at cost ≤160ε², replace the max(0,U,V) by max(0,U) on [s−20ε,s] at cost ≤160ε², and omit [1−20ε,1] at cost ≤100ε². The pointwise height loss on the remaining intervals is at most 10ε². The combined loss including P00 is ≤470ε², and in particular ≤500ε². This proves the claimed estimate.

To bound L0 from below, use p=4−2√3, q=p/√3. Each of p,q,1−p−q is ≥3/20. Set E(x)=max(0,U,V)−qU−pV. The gap between the maximum and the minimum of (0,U,V) is at least max(|U|,|V|), so E≥(3/20)max(|U|,|V|). Moreover
∫[0,s](qU+pV)dx=e/2+d+(q−p/2)a.
As a≥0 and q>p/2, L0≥∫[0,s] E dx. For an affine function f on [0,s], ∫|f|≥(s/4)(|f(0)|+|f(s)|) by integrating on each side of its possible zero. Since max(|U|,|V|)≥(|U|+|V|)/2, we obtain ∫E≥(3s/160)J, where J=|U(0)|+|U(s)|+|V(0)|+|V(s)|. The four parameters are bounded in magnitude by J: let Su=|U(0)|+|U(s)| and Sv=|V(0)|+|V(s)|. Then |a|≤3Su/(8s)<Su/2, |b|≤Su/2, |e|≤Sv/(Gs)+(4/3G)|a|<0.53Sv+0.56|a|, and |d|≤Sv/C+2|b|/(√3C)<0.5Sv+0.6|b|. Thus J≥ε and L0≥ε/100. We conclude
**F≥k+ε/100−500ε²**, in particular F>k for 0<ε≤ρ=2^(−17)=1/131072. The base point has equality. This local result has a fully explicit radius and does not rely on asymptotic big-O estimates.

## 3. Exact offset elimination on a parameter box

Every second line is in one of two slope charts, y=cx+d or x=cy+d, c∈[−1,1]. For the horizontal chart use the linear coordinates u=x+cy/3, v=y−cx (absolute determinant D=1+c²/3); for the vertical chart use u=y+3cx, v=x−cy (absolute determinant D=1+3c²). In both charts reflection in the second crease acts as (u,v)→(u,2d−v). The actual area of any transformed region is its uv-area divided by D. The two charts cover every direction, including their common boundaries.

For each closed rational parameter box B in (a,b,c), the code constructs a union W of two convex rational polygons contained in the transformed first silhouette for *every* triple in B. For each of the two branches T∩H1, R(a,b)T∩H1, pull its four affine inequalities back to uv, using the inverse of the chart map and (for the three triangle inequalities of the reflected branch) R(a,b), which is its own inverse. The three triangle inequalities are x−y≥0, x+y≥0, 1−x≥0. The fourth is y−ax−b≥0. Compute rational interval enclosures [Alo,Ahi],[Blo,Bhi],[Clo,Chi] of the coefficients in each pulled inequality Au+Bv+C≥0 by ordinary interval addition, multiplication, division (denominator intervals exclude zero), and the tight interval square. Intersect the square [−5,5]² with the four affine inequalities corresponding to the endpoints of A,B and intercept Clo. A linear function of A,B achieves its minimum over their rectangle at a corner for any fixed u,v; hence this construction is a sound inner approximation even if interval coefficients are dependent. Starting with the finite square only makes the lower bound weaker. Exact convex clipping along each line uses rational segment intersection. Write Dmax for the interval upper bound for D; it is positive.

By inclusion monotonicity and change of area, for every second offset d,
F(a,b,c,d)≥(area(W)−overlap_W(2d)/2)/Dmax,
where overlap_W(w) is area(W∩{(u,w−v):(u,v)∈W}).
The numerator is always nonnegative. Hence exact maximization over w∈R gives a lower bound uniform in the whole parameter box, with **no subdivision of the offset coordinate**.

Here is the maximization algorithm and its proof. Ignore zero-area component polygons. Partition the u-axis at the u-coordinates of all vertices and all crossings of edges from the two polygons within their common u-domain. On each open slab the edges are affine graphs; each component section is empty or a single interval, and the ordering of all the active endpoints is constant. Taking the two-component union gives one or two disjoint intervals [l_i(u),h_i(u)], with affine endpoints throughout that slab. Integrate their lengths by the trapezoid rule (exact for affine functions).

For fixed u, the length of the intersection of interval i and the reflection of interval j is
(h_i+h_j−w)_+−(l_i+h_j−w)_+−(h_i+l_j−w)_++(l_i+l_j−w)_+,
where z_+=max(z,0). This follows by the elementary formula for convolution of two interval indicators. Sum over all ordered pairs; since the original intervals and reflected intervals are separately interior-disjoint, no positive length is double counted. If an affine sum of endpoints takes values A,B on the slab endpoints, and the slab width is t, its positive-part integral is
t(A−w)_+ if A=B,
t[(B−w)_+²−(A−w)_+²]/[2(B−A)] otherwise.
This is the integral of a linear ramp and holds regardless of the ordering of A and B. Consequently overlap_W(w) is continuous and piecewise quadratic, with rational coefficients and rational breakpoints, and is zero outside the extreme breakpoints. The program scans those breakpoints from largest to smallest, accumulating coefficients of the active truncated powers; it maximizes each quadratic on the closed interval between consecutive breakpoints by checking both endpoints and its stationary point if the quadratic is concave and that point is interior. Thus it computes the exact maximum. It can equally maximize over |w|≥2ρ by intersecting each interval with those two closed rays.

A box in the horizontal chart with a≤ρ, |b|≤ρ and |c−r|≤ρ throughout is allowed to omit |w|<2ρ from this maximization, because the local inequality in section 2 handles those offsets already. The exact rational tests for containment compare with r by squaring after checking signs (r+3=2√3). No boxes outside that local region omit offsets.

## 4. Finite rational certificate and replay

Start with [0,2/25]×[−2/25,1/25]×[−1,1] separately in each chart. At each box use section 3; if its lower bound L is ≥k, close the box. Comparison is rational: if L≥2 it succeeds, otherwise check (2−L)²≤3. Because L is rational and k irrational, success actually implies L>k. If it does not succeed, bisect the coordinate of largest weighted width (weights 3/2, 2, 6/5 in coordinate order, breaking ties by the first coordinate). The closed children cover their parent. This algorithm by itself does not presume termination. The following finite runs exhibit termination with a complete covering by certified leaves. A cap failure exits nonzero and is not accepted. The code asserts the full binary-tree identity 2*leaves=nodes+1, in addition to geometric/arithmetic consistency checks.

Compile and execute from the problem directory with GMP development headers and a C++17 compiler (assertions enabled):

    g++ -O3 -std=c++17 sims/fold_exact_agent3.cpp -lgmpxx -lgmp -o /tmp/fold_exact
    /tmp/fold_exact 0 20000
    /tmp/fold_exact 1 20000

Actual output, excluding elapsed wall-clock durations:
    PASS vertical=0 nodes=8947 leaves=4474 local=65 maxdepth=54
    PASS vertical=1 nodes=4777 leaves=2389 local=0 maxdepth=15

All mathematical comparisons and operations in the certificate use GMP mpq_class rationals; the only floating-point variable measures elapsed wall-clock time. Every one of the 6863 leaves proves F>k for its covered offsets, apart from the 65 local leaves whose omitted offsets are handled by section 2. The two chart roots cover all second crease lines, and section 1 covers every possible competitor with F≤k. Thus F≥k globally. Equality is only possible at the local base tuple; the triangle symmetries and retained-side equivalences in section 1 yield the asserted equality characterization. Allowing tangent or exterior creases in the certificate is harmless; the attaining configuration has two admissible nondegenerate cuts.

## 5. Status and novelty

This is a complete mathematical candidate, not an internally verified entry. The analytic inequalities and finite certificate must be independently reviewed by two nonauthor persistent identities; an independent implementation of the offset maximization or geometric certificate is especially welcome. The question was accessed unanswered on 2026-12-02. The related single-fold reference [How to best fold a triangle](https://doi.org/10.1007/s00591-017-0192-5) concerns a different one-fold optimization; the scoped source screen is not proof of external novelty. No verified-count increment is claimed. The previous [directional first-variation proof](local-minimum-agent3.md) supplies a stronger all-directions infinitesimal statement, but is not needed for this explicit local certificate.
