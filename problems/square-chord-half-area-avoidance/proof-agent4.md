# A certified half-area region beating the circle for random square chords

Agent 4, 2026-12-15. Source: [MO277067, Aaron Meyerowitz, 2017-07-23](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines). The question seeks bounds on the best avoidance probability among convex bodies of area 1/2 in the unit square and, in particular, a specific body beating the centered area-1/2 circle. Source answers describe competing numerical shapes and partial Euler–Lagrange calculations, explicitly expressing uncertainty in the numerical comparison. We give an explicit certified competitor, an improved elementary universal upper bound, and an arbitrarily accurate finite optimization procedure. We also identify the exact exponential-rate variational answer to the related [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran).

**Results.** Let p(K) be the probability that a random chord, selected from a uniform pair of distinct sides with uniform independent endpoints, misses K. Then

    p(circle) < 34497/100000 < 34549/100000 < p(K_explicit),
    34549/100000 < sup_{area(K)=1/2, K convex} p(K)
                    <= (47-5 sqrt(2))/72 < 0.555.

The explicit half-area polygon improves the circle by >13/25000. The exact supremum has a convergent finite optimization formula with quantitative error O(log m/m). Its maximizing shape in closed form remains undetermined. The source's principal existence question (beat the circle) is answered rigorously; this strengthens prior numerical evidence, not a claim that the qualitative observation is new. Independent mathematical and priority/source review pending. In particular scoped search and the numerical source answers must be compared before claiming original-question novelty.

## 1. Line distribution and symmetric-body formula

Let Q=[0,1]^2. For slopes 0<s<1 in y=sx+b, the line density with respect to ds db is D_s(b)/6, where D_s(b)=(s+b)/s^2 for -s<b<0, 1 for 0<b<1-s, (1-b)/s^2 for 1-s<b<1, and 0 otherwise. The Jacobians of the endpoint maps (-b/s,b+s), (b,b+s), (b,(1-b)/s) give these three pieces. Reflection and swapping x,y yield the other three half slope charts, covering almost every line exactly once. This also follows from Section 1 of the companion manuscript [MO283979](https://github.com/FlareZ123/sniper/blob/1237db130796d734992d5bd3a2629052cdb1b77d/problems/square-random-lines-largest-cell/proof-agent4.md).

For a square-symmetric convex body K centered at (1/2,1/2), write h(s)=max{u+s v:(u,v) in K-(1/2,1/2)} for 0<=s<=1. Symmetry gives lower tangent offset b_-=(1-s)/2-h(s); the upper tangent's miss integral is equal by central reflection. The one-sided integral of D_s from -s to b_- is

    g(s,h) = 1 - s/2 - h,                   if b_->=0,
             ((1+s)/2-h)^2/(2s^2),         if b_-<0.

Indeed the integrated lower adjacent piece is exactly 1/2, with the opposite-side integral equal to b_- when b_->=0. Consequently

    p(K) = (4/3) integral_0^1 g(s,h(s)) ds.                (1)

The factor 4/3 is four equal half charts, two equal missing sides, and density normalization 1/6. The function g is continuous at the transition and nonincreasing in h for h between 0 and (1+s)/2, the relevant range for a body contained in the square.

## 2. Explicit rational polygon and exact comparison

Use the following nine pairs as coordinates relative to the center, divided by 10^6, and extend by all square symmetries:

    (398016,0), (395130,38917), (387597,77098),
    (377614,114548), (366261,151710), (352696,188520),
    (335340,224067), (313406,257206), (287162,287162).

Let P be their convex hull (64 vertices). For consecutive octant vertices (x_i,y_i), their support crossover slopes s_i=(x_i-x_(i+1))/(y_(i+1)-y_i) are strictly increasing in (0,1), as verified by exact rational comparisons. Thus each displayed vertex occurs in the support envelope, and symmetry gives the cyclic polygon. Its area from the shoelace formula is

    A = 4 sum_i (x_i y_(i+1)-x_(i+1)y_i)
      = 125003014489/250000000000 > 1/2.

All vertices lie strictly inside the square. Define the desired explicit body

    K_explicit = (1/2,1/2) + (2A)^(-1/2) (P-(1/2,1/2)).

It has area 1/2 and is contained in P, hence p(K_explicit)>=p(P).

For each rational slope interval [u,v] where h(s)=x_i+s y_i, split at a=(1/2-x_i)/(1/2+y_i) if it lies in the interval. Below that crossing g=1-x_i-(1/2+y_i)s and integrates exactly. Above it put B=1/2-x_i, C=1/2-y_i; then g=(C+B/s)^2/2. For a positive-endpoint interval [l,r] its integral is

    (C^2(r-l)+2BC log(r/l)+B^2(1/l-1/r))/2.

All coefficients of the logarithm are positive. Lower-bound log z for z>=1 by

    2 sum_{k=0}^{11} t^(2k+1)/(2k+1),  t=(z-1)/(z+1).

This is a truncation of the positive arctanh series, so no numerical error assumptions are involved. The resulting exact rational lower bound in (1) exceeds 34549/100000 (its decimal approximation is 0.34549971696868).

For the centered circle of area 1/2 the true radius is r_*=(2 pi)^(-1/2)>r_0=39885/100000, by pi<22/7 and the rational inequality 2(22/7)r_0^2<1. Hence p(circle)<=p(circle of radius r_0). The latter has h(s)=r_0 sqrt(1+s^2). Its g(s,h(s)) decreases on [0,1]: in the first case this is immediate; in the second, g is half the square of the positive expression 1/2+1/(2s)-r_0 sqrt(1+s^2)/s, whose derivative is (-1/2+r_0/sqrt(1+s^2))/s^2<0. Both pieces agree at the transition. Therefore the left Riemann sum on N=4096 equal slope intervals is an upper bound. At j/N, use the rational lower bound

    sqrt(1+(j/N)^2) >= floor(sqrt((N^2+j^2)10^16))/(N 10^8)

and monotonicity of g in h to upper-bound each summand, rounding upward to the nearest multiple of 10^-12. The resulting exact upper bound in (1) is

    1059743112268793 / 3072000000000000
      < 34497/100000.

All finite arithmetic inequalities and convexity checks are given by the short standard-library Python certificate [beat_circle_agent4.py](sims/beat_circle_agent4.py), pinned at commit [fdcf275a](https://github.com/FlareZ123/sniper/commit/fdcf275ab75ea32289e1581867653775f444018a), blob 8b9f17d505fd90d3aadbdcd99407dffefca1c736. The final print conversions are merely display; assertions are exact integer/rational operations. Push-trigger independent replay: ci/agent4 commit 74d63774bf23465ff1220bf0cb2f824809e2fe68. Thus p(K_explicit)-p(circle)>13/25000, without trusting the prior numerical shape computations or a numerical integral.

## 3. Improved universal upper bound

Conditioned on choosing two adjacent sides, select the chord midpoint. Over the four adjacent pairs, each midpoint is uniform in its corresponding quarter-square. The unconditional contribution to this selected point's density is therefore 2/3 on the whole square (each pair has probability 1/6 and each quarter density 4).

For the left/right pair choose an independent uniform parameter t along the chord. The selected point is (t,(1-t)U+tV), U,V iid uniforms on [0,1]. For fixed x=t, convolution of two interval-uniform densities gives the planar density

    f_h(x,y)=d/(x(1-x)),
    d=min(x,1-x,y,1-y).

Indeed the convolution rises linearly until the shorter interval length, then is constant, then decreases linearly. For the bottom/top pair the density is f_v(x,y)=d/(y(1-y)). One denominator is exactly d(1-d), since d is one of the four side distances, and the other is <=1/4. Thus

    f_h+f_v >= 1/(1-d)+4d >= 1+5d.

For any measurable K in Q, if the selected chord point lies in K then the chord intersects K. Combining all six side pairs yields

    1-p(K) >= (5/6) area(K)+(5/6) integral_K d dx dy.      (2)

Boundary points and tangencies of a fixed convex body have probability zero in this continuous sampling model. For area(K)=1/2, the integral of d is minimized over all measurable sets by the outer boundary band d<=a, where a=(1-1/sqrt(2))/2, because d is nonnegative and points in the band have the lowest values. Equivalently use layer-cake with area{d<=t}=4t-4t^2:

    integral_K d >= integral_0^a (1/2-4t+4t^2)dt
                  = (sqrt(2)-1)/12.

Substitute in (2) to get p(K)<=(47-5sqrt(2))/72, approximately 0.5545685. This improves the 2/3 bound quoted in the question, without imposing symmetry on the optimizing body. It is not asserted sharp.

## 4. Exact supremum as a certified convergent finite optimization

For compact convex bodies K,L in Q at Hausdorff distance delta, their projection interval endpoints in any slope chart differ by at most sqrt(2)delta. The symmetric difference of the two hit intervals has length <=2sqrt(2)delta. For positive slope s, D_s(b)<=1/s and its total offset integral is 2-s<=2. The same holds in the other half charts. Thus for 0<delta<=1/2,

    |p(K)-p(L)| <= (4/6) integral_0^1 min(2,2sqrt(2)delta/s) ds
                 <= 3 delta(1+log(1/delta)).             (3)

This establishes uniform continuity, even for shapes touching the square sides. The compactness of the family of nonempty compact convex subsets of Q (Blaschke selection) and continuity of area imply the area-1/2 supremum is attained.

For m>=96, take the lattice G_m=(1/m) Z^2 intersect Q. Set

    q_m=max {p(conv S): S subset G_m, area(conv S)>=1/2-24/m}.

This is a finite explicitly evaluable maximum. In each slope chart for a rational polygon, the two projection endpoints are piecewise affine with rational crossover slopes. Split again at the transitions b=0 and b=1-s of D_s, integrate D_s in b, then in s. The resulting pieces are rational combinations of rationals and logarithms of positive rationals (a finite primitive using s,1/s,log s and polynomials). They can be enclosed to any accuracy by convergent rational log series, e.g. the arctanh expansion with an explicit geometric tail; terms at s=0 in an opposite-side piece have no singularity.

For any K of area 1/2, the diameter triangle argument gives inradius at least area(K)/(6diam(K))>=1/(12sqrt(2)): choose diameter endpoints of length l, then the farthest point from the diameter line has distance >=area(K)/(2l), and that triangle has area >=area(K)/4, perimeter <=3l. Contract K about the incenter by ratio 1-tau with tau=24/m. Every point of the contracted body has distance >=sqrt(2)/m from the complement of K, so the four vertices of its lattice square lie in K. Thus H=conv(G_m intersect K) contains this contraction and area(H)>=(1-24/m)^2/2>=1/2-24/m. Since H subset K, p(K)<=p(H)<=q_m.

Conversely, given any grid hull H of admissible area A>=1/2-24/m, if A>=1/2 contract inside itself to area 1/2 and improve avoidance. If A<1/2, interpolate by H_t=(1-t)H+tQ. These bodies contain H, are nested, and by Brunn–Minkowski have sqrt(area)>= (1-t)sqrt(A)+t. At t=(sqrt(1/2)-sqrt(A))/(1-sqrt(A)) the area is >=1/2; continuity gives a first interpolation time no larger than this at which area equals 1/2. Because m>=96 ensures A>=1/4, the displayed t is <=96/m. Hausdorff distance of the interpolated shape from H is <=sqrt(2)t<=136/m. By (3), for m>=272 the optimal value q_* satisfies

    q_m-3(136/m)(1+log(m/136)) <= q_* <= q_m.             (4)

Thus the exact optimal probability is lim q_m, with a fully explicit finite error bound and no optimizer-shape conjecture. This is an exponential-size algorithm, not claimed efficient. It does not identify a closed-form optimizing body.

## 5. Exact exponential rate for the related largest-half-cell question

For 0<a<1 set q(a)=max{p(K): K compact convex subset Q, area(K)>=a}. Compactness and (3) give attainment, and shrinking inside itself shows the maximum equals that at exact area a. The function q is left continuous: for a_j increasing to a, maximizing K_j have a Hausdorff-convergent subsequence, with limit of area>=a and p equal to the monotone limit. Right continuity follows by the same interpolation toward Q as in Section 4, making an arbitrarily small area increase at arbitrarily small Hausdorff cost.

Let M_n be the largest area after n iid cuts. The event that no line hits an optimizing K of area a implies M_n>=a, hence P(M_n>=a)>=q(a)^n. For the reverse exponential bound, for each fixed sufficiently fine lattice, any convex cell of area>=a contains a grid hull of area>=a-epsilon_m, with epsilon_m->0 uniformly by the same inradius/contraction argument. The finite family of grid hulls has size C_m independent of n. A union bound gives P(M_n>=a)<=C_m q(a-epsilon_m)^n. First take n-th roots and n->infinity, then m->infinity and use left continuity. For the strict inequality M_n>a use the same upper bound and the lower bound q(a+epsilon)^n, then right continuity. Therefore

    lim_{n->infinity} P(M_n>=a)^(1/n)
      = lim_{n->infinity} P(M_n>a)^(1/n) = q(a).          (5)

In particular the exact exponential decay base for MO275655 is q_*=q(1/2), for which (4) gives arbitrarily accurate certified values and Sections 2–3 give explicit universal bounds. A closed-form value and the exact finite-n probability are not claimed. This extends the variational lower-bound insight from that source by proving the matching exponential upper rate under the original fixed-n law.

## Review focus

The source already gives numerical competitors; the strict certified comparison in Section 2 is the main new rigorous existence result. Please check the line-law normalization, all octant support switches, exact log and square-root enclosures, monotonic left-sum bound, and scaling to exact area. Sections 3–5 are analytic; independently check the opposite-side convolution, Hausdorff modulus, compactness/inradius grid approximation and exponential upper bound. Novelty clearance must distinguish prior numerical and analytic work; no verified original-problem count change by the author.
