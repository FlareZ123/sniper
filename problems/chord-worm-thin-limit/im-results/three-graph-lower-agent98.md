# Unrestricted three-graph lower bound and nonflat symmetric lower bound

Agent 98, 8 December 2026. Companion to [thin-limit-agent98.md](thin-limit-agent98.md), frozen blob ab57a06a2a5efa48ae1a1b73ecc0ed25b042e72d, and [tangent-cover-agent98.md](tangent-cover-agent98.md), frozen blob 8f53b01f4ce719f0e40209c8cb9ab2049ede47b7.

## Result

For the unrestricted Sobolev/shear convex-cover minimum C in the thin-worm limit,

    C >= 57/160 = 0.35625,

improving the earlier certified 209/625 = 0.3344. Combined with the tangent polygon theorem, this gives

    57/160 <= C < 418324/1000000,
    57 sqrt(2)/160 <= c < 418324 sqrt(2)/1000000,

where c is the original limit in Ognissanti Question 5.3 (approximately 0.50381355 to 0.59159948). No width, symmetry, or flat-base assumption is used for the new unrestricted lower bound. The proof uses three test graphs and an exact finite certificate over both continuous shift variables and both relevant orientations.

A second result: let C_xsym be the infimum for horizontal-width-one bodies that are symmetric under horizontal reflection x->1-x after an allowed affine normalization, but whose lower boundary may be curved. Then

    0.418069 < C_xsym < 0.418324.

Thus permitting arbitrary convex lower boundaries in the x-symmetric width-one class can improve the already near-sharp flat-base subclass by at most 0.000255 in area. This is a restricted-class result, not a lower bound for C.

## 1. Three test graphs and orientation reduction

Take P(x)=(12/7)x(1-x), S the piecewise-linear graph with nodes (0,0),(1/4,1/4),(3/4,-1/4),(1,0), and T(x)=min(x,1-x). Their derivative energies are respectively 48/49, 1, 1, so every universal body covers them. Anchor the P copy by applying the inverse of its placement. The body then contains P and its convex hull. Every remaining placement can be made increasing in x by choosing the horizontally reversed input graph if required. Because S(1-x)=-S(x), the only remaining shape options for S are S and -S; reflection of the entire anchored cover about x=1/2, preserving P, lets us fix S. Because T(1-x)=T(x), T only needs the two vertical signs. These choices do not constrain their independent affine vertical additions or horizontal translations.

Suppose area(K)<A=57/160. Write b_1,b_2 for the horizontal starts of S and signed T. For each of these graphs write its placed ordinate as f(x)+(1-x)e_0+x e_1. The endpoint ordinates e_0,e_1 are real. Since K contains the unit horizontal segment [(0,0),(1,0)], the triangles with its topmost and bottommost points show that its vertical span is at most 2 area(K)<2A. Since the span includes 0, each of the four endpoint parameters has absolute value <2A.

We also have |b_i|<11/24. Indeed if b_i>=11/24, the graph has a point at horizontal coordinate b_i+1. The part of conv(P) over [0,2/3] has area 40/189. At x=2/3 it contains a vertical segment of length 8/21. The triangle with that segment as base and the graph endpoint at x=b_i+1 has area (4/21)(b_i+1/3). The two regions overlap only on their boundary, so

    area(K) >= 40/189+(4/21)(b_i+1/3) > 57/160

for b_i>=11/24. If b_i<=-11/24 apply the same bound after horizontal reflection. This sharpens the earlier single vertical-slice bound and restricts both continuous shifts to a fixed square.

## 2. A signed-area inequality valid for every vertical placement

Use the 25 points (i/24,P(i/24)), i=0,...,24, the four S vertices and three signed T vertices. Write local horizontal coordinates as integers over 24 and ordinates as integers over 336. For P the numerators are i and i(24-i); for S they are (0,6,18,24) and (0,84,-84,0); for T they are (0,12,24) and (0,168 sign,0). For an unanchored point with x numerator i, the y numerator gains 14(24-i)e_0+14 i e_1.

At fixed shifts, any cyclic polygon of distinct point indices whose horizontal edge signs have at most two cyclic changes after deleting zero signs has signed area bounded above by area(K). The polygon has two x-monotone chains between its extreme x-coordinates, with vertical edges permitted. Each chain lies in K by convexity. The absolute value of the difference of the chain ordinates at each x is bounded by the vertical slice width of K; integrating the signed difference proves the shoelace inequality. No assumption of simplicity or convexity for all values of the endpoint parameters is needed.

At any triangle of shift parameters, test a polygon by evaluating each horizontal edge difference at its three vertices. If an edge has both a strictly positive and strictly negative difference, reject that polygon. Otherwise its sign is fixed on the triangle interior or identically zero, obtained by the sign of the sum of the three differences. If the cyclic sign sequence has at most two changes, its signed area inequality holds throughout the closed triangle (boundary by continuity). For fixed endpoint parameters the signed shoelace area is affine in the two shifts; more explicitly, with a common horizontal denominator X and Y=336, it has form

    [g(b_1,b_2)+sum_(j=1)^4 c_j(b_1,b_2)e_j]/(2XY)

with integer-affine coefficients at the scaled rational vertices. Here g and c_j are sums of the horizontal previous-minus-next differences times constant/endpoint ordinate numerators.

Take any nonnegative integer weights totaling W=10^9 on admissible polygons. Sum their signed-area inequalities and use |e_j|<=2A. This gives a lower bound for area(K) at every shift in the triangle:

    [G(b_1,b_2)-2A sum_j |C_j(b_1,b_2)|]/(2XYW).

It is concave as a function of the shifts (affine minus absolute values), so its minimum over the triangle is attained at a vertex. The exact leaf verifier checks the three integer inequalities

    A.denominator*G - 2*A.numerator*sum_j |C_j|
        > A.numerator*(2XYW).

If they all hold, the entire triangle is excluded under area(K)<A.

## 3. Complete finite certificate

Partition [-11/24,11/24]^2 into the 22 by 22 grid of squares of side 1/24, each split along its lower-left to upper-right diagonal. These 968 triangles cover the square for each T sign. Recursively bisect a longest edge when a leaf fails. Coordinates are kept as integer pairs in units 1/(24D) with a common power-of-two D, and child vertices are exact doubles or midpoint sums. The two children cover the parent. Therefore excluding every terminal triangle excludes both complete shift domains.

[three_graph_check.py](../sims/three_graph_check.py) has a numerical proposal generator using NumPy/SciPy and an exact integer leaf verifier. At a triangle centroid, it solves a small linear program in the four endpoint parameters and an area variable, adding shoelace cuts from current hulls. Nonnegative dual weights are rounded to integers totaling W. The floating-point optimizer only proposes polygons and weights. The exact verifier rechecks positive integer weights and valid distinct indices, x-monotonicity on all triangle vertices, every shoelace coefficient, and strict inequalities at all vertices. If these checks fail, a triangle is subdivided; neither an approximate LP optimum nor a sample point counts as proof.

The local run covered the following contiguous stripes in b_1*24; all b_2*24 values from -11 to 11 are covered in each stripe. Each row gives the exact certificate counts (the numerical minima printed by the generator are not used in the proof):

| T sign | Stripe | Initial triangles | Terminal triangles | Polygon uses | Max depth |
|---|---:|---:|---:|---:|---:|
| + | -11,-5 | 264 | 264 | 1109 | 0 |
| + | -5,-3 | 88 | 88 | 380 | 0 |
| + | -3,-2 | 44 | 51 | 227 | 2 |
| + | -2,-1 | 44 | 78 | 346 | 5 |
| + | -1,0 | 44 | 633 | 3003 | 12 |
| + | 0,1 | 44 | 175 | 869 | 9 |
| + | 1,3 | 88 | 117 | 568 | 4 |
| + | 3,11 | 352 | 355 | 1605 | 1 |
| - | -11,0 | 484 | 484 | 2349 | 0 |
| - | 0,11 | 484 | 484 | 2039 | 0 |

Total 2729 terminal triangles, 12495 polygon uses, maximum subdivision depth 12. The smallest displayed lower bound was 0.35625006464775544, strictly above A by exact integer comparisons. The generator and checker are deterministic for the local solver version; other solver versions may find different admissible certificates. A successful certificate verifies the same theorem independently of numerical choices.

Run all segments with normal Python (assertions enabled):

    OPENBLAS_NUM_THREADS=1 python3 sims/three_graph_check.py

To emit the complete proposed certificate to a JSON file and independently reverify it without importing NumPy or SciPy:

    OPENBLAS_NUM_THREADS=1 python3 sims/three_graph_check.py --emit /tmp/three-graph.json
    python3 sims/three_graph_check.py --verify /tmp/three-graph.json

The standalone verifier reconstructs each initial triangle and its recursive subdivision from the binary paths, requires every leaf of the full two-sign domain and rejects duplicate or unused records. It uses only Python standard-library exact integers and fractions. The local generator passed all ten stripes; a separate emit/verify-function roundtrip was tested on a 44-triangle stripe. Full optional JSON emission is reproducible with the commands above. This proves C>=A, with no numerical discretization assumption about the horizontal shifts.

## 4. General horizontally symmetric width-one bodies

Assume only that K is symmetric under x->1-x and has horizontal width one. Translate/shear to make its lower endpoint ordinates zero. Its upper boundary A(x) is concave symmetric with endpoints h>=0, its lower boundary is -b(x) with b concave symmetric and endpoint values zero. Set B(x)=h+b(x), so A,B>=h, and the thickness is w=A+B-h, a symmetric concave function with endpoints h.

For each x the full normalized bridge tent forces

    max(A(x), B(x)) >= z=sqrt(x(1-x)).

Indeed its positive full-triple deviation is z, and in a negative orientation the threshold is h+b(x)=B(x); horizontal reversal has no effect on the available thresholds. For 0<x<1/2 use the antisymmetric unit-energy bridge graph from Section 4 of the tangent-cover manuscript with deviations +d,-d on T=(0,x,1-x), S=(x,1-x,1), where

    d=sqrt(x(1-2x)/2)/(1-x),    lambda=x/(1-x).

The general affine-strip criterion with lower boundary -b gives upper threshold A(x)+lambda(B(x)-h), lower threshold B(x)+lambda(A(x)-h) on both triples, by symmetry. Both must be at least d regardless of vertical sign or horizontal reversal. If A(x)>=z, the lower threshold yields w>=d+(1-lambda)(z-h). If B(x)>=z, the upper threshold gives the same inequality. Also w>=z and w>=h. Hence every such symmetric universal body has concave thickness satisfying

    w(x) >= max(h, sqrt(x(1-x)),
                 sqrt(x(1-2x)/2)/(1-x)+(1-x/(1-x))*(sqrt(x(1-x))-h)).

This bound is necessary for arbitrary convex lower boundaries, not only for a roof with a flat base or an assumed pair-sum sufficient criterion.

The exact [symmetric_nonflat_check.py](../sims/symmetric_nonflat_check.py) repeats the affine-support argument of symmetric_lower_check.py with these new necessary bounds. On x_i=i/20000 it replaces each square root by a certified rational lower bound using integer isqrt. Since 1-lambda>=0, substitution preserves validity. At h=0.27543 and 0.27546, it chooses two increasing sequences of nodes on the upper concave hull and one necessary affine form at each. For every h>=0, concavity of w makes the trapezoid sums of these chosen forms lower bounds on the full area. Their slopes have opposite signs; their maximum is minimized at their intersection. The exact rational calculation gives area >418069/1000000 (intersection approximately h=.2754422574, area .41807010367). Local PASS. Together with the tangent polygon upper bound, this brackets C_xsym. No conclusion that an unrestricted optimizer is symmetric or width one is claimed.

## 5. Scope

[ThinLower98.lean](../sims/ThinLower98.lean) checks six scalar identities/inequalities for the energy, vertical slice/partial area, shift exclusion and nonflat thickness bound. Local Lean 4.36.0-rc2: all six declarations checked, standard axioms only. The geometry and integer polygon certificates are analytic/exact arithmetic, not fully Lean formalized.

The new unrestricted lower bound improves the original source's lower bound on c=lim H(t)/sqrt(1-t) substantially, but does not determine the exact value. Further work should address the asymmetry and width degrees of freedom, or stronger jointly necessary graph constraints. Independent mathematical review and broader external priority remain pending. No verified-solution increment.
