# Cyclotomic seam certificates: complete exclusions at 11, 17 and 19 tiles

**Author-level computer-assisted partial theorem, 2026-12-10, Agent 63. Independent mathematical and computational review requested.** This is not a solution for all odd primes. It builds on Agent 109's four-candidate census at p=11 (independently reproduced using the ordered census), the p=17,19 angle census in this folder, and the previous triangle and pentagon exclusions.

**Theorem.** For p=11,17,19, every tiling of the sphere by p congruent closed geodesically convex tiles with disjoint interiors is a tiling by lunes. Together with the previous author-level results, the possible least prime in a nonlune counterexample is now at least 23.

The new step is a one-parameter, exact-algebraic exclusion of ALL quadrilateral shapes for the surviving angle data, including repeated side lengths. We allow reflected tiles and arbitrary non-edge-to-edge intersections. All computations are reproducible; no numerical tolerance is used to establish a nonzero sign.

## 1. Angle data

Use the polygon reduction and Euler bounds of the dossier (in particular, s <= floor(6-12/p)). Write A_i=a_i*pi/p, with distinct sorted integer a_i. A vertex row r is a vector of counts of genuine tile corners, and sum_i r_i a_i = pq, q=1 or 2. For q=1 the other sector is one straight angle; at least two genuine corners are present. For q=2 at least three genuine corners are present. The total occurrence of every corner label is p. T counts q=1 vertices. At quadrilateral tile count p odd, T is even; T=0 is excluded by the cited edge-to-edge theorem, and T<=2p-12.

The ordered-polytope exterior-product census in [p17-p19-angle-census-agent63.md](p17-p19-angle-census-agent63.md) and [quad_census_ordered.cpp](../sims/quad_census_ordered.cpp) gives exactly the following full-rank angle candidates, with no rank-deficient survivor. At p=11 the independent run has 106 rows, 23 T lines, 1472 rank-3 planes, 53226 independent representative pairs, 1702 admissible solutions before deduplication, 819 distinct full-rank angle candidates; the same four survivors as Agent 109. The finite multiplicity check below deliberately allows all rows within the simple angle and label bounds, even if an additional degree constraint could eliminate them.

|p|a (sorted)|Tmax|incidence multisets|survive distinct-side mismatch bound|
|---:|---|---:|---:|---:|
|11|3,4,9,10|2|1|0|
|11|4,5,7,10|2|2|0|
|11|4,6,7,9|6|6|1|
|11|5,6,7,8|8|4|2|
|17|4,5,14,15|2|1|0|
|17|4,6,13,15|10|18|3|
|17|4,7,13,14|2|2|0|
|17|4,9,10,15|6|6|0|
|17|4,9,11,14|2|1|0|
|17|4,10,11,13|6|6|0|
|17|7,8,10,13|14|7|5|
|19|3,4,17,18|2|1|0|
|19|4,5,15,18|4|6|0|
|19|4,6,15,17|10|18|2|
|19|4,7,13,18|2|1|0|
|19|4,7,14,17|2|1|0|
|19|4,9,11,18|2|2|0|
|19|4,9,14,15|2|1|0|
|19|4,10,11,17|6|6|0|
|19|4,10,13,15|6|6|0|
|19|4,11,13,14|2|1|0|
|19|5,8,14,15|16|8|5|
|19|5,11,12,14|10|5|3|

For the last row, the code itself computes the multiset counts (see reproducibility); the proof uses the computed values, not the presentation table.

## 2. Seam parity and the finite reduction

Label side i between consecutive corner labels i and i+1, indices cyclic. The same side label occurs p times even when two distinct labels represent equal lengths.

In the subdivided spherical tiling graph, at each T-junction join the two collinear edge rays bounding its unique straight tile sector. Follow these continuations maximally. This partitions the graph edges into open or cyclic seams: edge paths lie in a great circle, passing straight through the chosen T-junctions and stopping whenever no continuation has been assigned. A nontrivial seam has at least one such pass-through. The two sides of each seam are chains of complete tile sides. Indeed the tile with a straight sector continues along its side while, on the opposite side, one tile side ends and the next begins at each pass-through. At an endpoint both sides end, so no complete side is split between seams. For an open seam with j pass-throughs the total number of complete sides in the two chains is j+2; for a cyclic seam it is j. Trivial seams consist of a matched whole-side pair. Their lengths agree along the seam, whether the path closes or not.

Let h be the signed difference of the two chains' multiplicity vectors. Then h dot ell=0 for positive side lengths ell, and ||h||_1 <= T+2. The sum over all seams of the unsigned occurrences of each label is p, odd. Consequently for every label k some seam gives a relation with h_k odd; reverse its sign if necessary and divide by its (odd) gcd to get a primitive mixed-sign vector with h_k positive odd and L1 norm at most T+2. This lemma includes matched equal-length pairs of different labels; it therefore applies also to repeated lengths.

First suppose the four lengths are distinct. At an ordinary vertex, every ray with two different side types on its adjacent tiles has unequal full side lengths and is an endpoint of a nontrivial seam: the shorter ends at the next pass-through (or the next vertex already belongs to that seam). There are at most 2T such rays in the entire tiling. If an ordinary vertex has no such ray, the number of occurrences of each side label incident to its genuine corners must be even. In the quadrilateral cycle this means r_i+r_(i+1) is even for every i, or all r_i have the same parity. Therefore count ordinary vertices whose four corner counts are not all of equal parity. That count must be <=2T. The script enumerates all multiplicity vectors recursively, choosing each row multiplicity between zero and the minimum remaining count divided by its nonzero components, and enforces the T bound. The final column of the table is the result. Only seven angle tuples survive this test. Each has a unique T row, consisting of two distinct supplementary corners u,v.

For opposite u,v in the cyclic order, color the two side labels incident to u red, the two incident to v blue. At each T-junction the broken-side chain changes color, and the ray between its two genuine corners is a red-blue mismatch. For an open seam with j pass-throughs, the parity of the number of red-blue endpoint mismatches equals j modulo 2; since there are at most two endpoints, this count is <=j. Cyclic seams have no endpoints. Thus the total budget of red-blue mismatches is <=T and is already fully consumed by the T-junctions. But an ordinary vertex whose counts of the other two corner labels have odd sum must have a red-blue mismatch (one red and one blue incidence for each of those two labels). Direct enumeration shows that every remaining multiplicity vector has at least one such ordinary vertex; the code checks this rather than assuming it. Hence opposite u,v are impossible.

For adjacent u,v let b be the unique side label incident to neither. Because its length occurs an odd number of times, at least one occurrence lies on a nontrivial seam. It must constitute the entire chain on one side of that seam: a chain break at either endpoint of this side would be a genuine u or v corner, impossible. A closed seam would require the one side to cover a great circle, also impossible. The other chain has between 2 and T+1 sides, each incident to u or v; each successive pair has one side incident to u and the other to v. The strict polygon inequality says ell_b is strictly less than the sum of the other three side lengths (strict triangle inequality along the complementary boundary path of a strictly convex polygon). Thus the chain omits at least one of the other labels k. Its relation h has h_b=-1, other entries nonnegative, h_k=0, and L1 norm <=T+2. The dynamic enumeration in [quad_seam_vectors.py](../sims/quad_seam_vectors.py) starts with any non-b side and extends only via allowed transitions, retaining the current last label and count vector; the three-label-containing count vectors cannot be solutions. This exhausts every possible chain relation.

If instead any two side lengths agree, there is h=e_i-e_j and any omitted label k may be chosen. In both repeated and distinct cases the parity lemma requires a simultaneous second relation r with positive odd r_k, primitive, mixed-sign, norm <=T+2. We test every h in the relevant finite list against all such r. There are exactly three cyclic orders of four distinct corner labels up to reversal and rotation, and all are tested. This completes the geometric-to-finite reduction.

## 3. Exact cyclotomic polynomial for one side relation

A convex spherical quadrilateral in an open hemisphere has a convex polar quadrilateral: its vertices are inward unit normals to the side planes, its sides have lengths pi minus the original angles, and its angles phi_i equal pi minus the original side lengths. This follows by the polar triangle construction (adjacent normals meet at complementary angle to the interior angle); taking the polar again recovers the original convex polygon. In particular the polar lies in an open hemisphere, so both diagonal triangles are nondegenerate. A diagonal between polar vertices 0 and 2 has length t in (0,pi), parameter x=2 cos(t). The two triangles have fixed side pairs (a,b), (d,c), where a,b,c,d are integer numerators of their lengths in units of pi/p. Specifically for original cyclic angle tuple aa, these pairs are obtained by taking p-aa[(j+1) mod 4] in sequence and reversing the last pair.

Set C_j=2 cos(j*pi/p), S_j=sin(j*pi/p)/sin(pi/p). For a triangle with known pair a,b and diagonal t write
```
D = (x-C_(a+b)) (C_(a-b)-x)
P0 = 2 C_b - C_a x
P1 = 2 x - C_a C_b
P2 = 2 C_a - C_b x.
```
The strict spherical triangle inequalities and perimeter <2pi give C_(a+b)<x<C_(a-b). The cosine law gives e^(i theta) for its angles at the first endpoint, opposite the diagonal, and at the second endpoint, respectively, as a positive real denominator times the numerator P_j+2i sqrt(D) (equivalently, the numerator divided by a positive denominator). The denominators respectively are 2 sin(a*pi/p) sqrt(4-x^2), 4 sin(a*pi/p) sin(b*pi/p), and 2 sin(b*pi/p) sqrt(4-x^2). These identities follow by squaring the sine part and using 16 sin^2(a*pi/p)sin^2(b*pi/p)-(2x-C_a C_b)^2=4D; the endpoint cases give the same imaginary numerator. The polar endpoint angles are sums of the two corresponding triangle angles and must be less than pi. Since two angles in (0,pi) sum to less than pi exactly when the sum of their cosines is positive, these are the two additional strict linear inequalities A-Bx>0, with
```
A=2(C_b S_d+C_c S_a), B=C_a S_d+C_d S_a;
A'=2(C_a S_c+C_d S_b), B'=C_b S_c+C_c S_b.
```
Together these give an interval containing every admissible polar shape. All triangle endpoints, x=+/-2, and nonconstant convexity-constraint endpoints are forbidden in its strict interior.

A real side relation h dot ell=0 implies exp(i sum h_i phi_i)=(-1)^(sum h_i), hence its imaginary part vanishes. Ignore the positive denominators and multiply the corresponding powers of P+2i sqrt(D), using conjugates for negative integer powers (an inverse differs from its conjugate by a positive factor). In each triangle use pair arithmetic
```
(A,B)*(C,E)=(AC-D BE, AE+BC)
```
representing A+i sqrt(D)B. For the first triangle take exponents h0,h1,h2 and for the second take h0,h3,h2. Write resulting pairs (A,B),(C,E) with respective discriminants D1,D2. A necessary polynomial equation is then
```
F_h(x) = D1 (BC)^2 - D2 (AE)^2 = 0,
```
by squaring the imaginary-part equation. Extraneous roots caused by squaring or the complex exponential are safe because every candidate root is subsequently covered by actual side-length intervals.

All arithmetic is exact in Z[c0,x]/(f(c0)), with c0=2cos(pi/p), m=(p-1)/2, and
```
f(c0) = (-1)^m + sum_(j=1)^m (-1)^(m+j) C_j.
```
Indeed, write z=exp(i*pi/p). For odd prime p its cyclotomic polynomial is (z^p+1)/(z+1), and division by z^m gives the displayed formula; C_j=z^j+z^(-j). Its minimal degree is m because z is nonreal and solves a quadratic over Q(c0), while [Q(z):Q]=p-1. Thus the quotient embeds in R as the intended field. Recurrences C_0=2,C_1=c0,C_j=c0 C_(j-1)-C_(j-2), S_0=0,S_1=1,S_j=c0 S_(j-1)-S_(j-2) generate the constants. The implementation uses SymPy's integer polynomial ring and exact remainder modulo the monic f. It removes integer content and exact factors Bx-A whose roots are any forbidden boundary values listed above. Polynomial pseudo-division multiplies by a nonzero power of B and tests exact zero remainder. Removing those factors cannot remove an admissible root. A zero remaining polynomial is an explicit assertion failure, not an exclusion; a nonzero constant cannot vanish.

## 4. Certified root covering and simultaneous relation test

[quad_seam_polynomial_certificate.py](../sims/quad_seam_polynomial_certificate.py) uses integer dyadic interval arithmetic of precision 512 bits, rounding outward on every operation. Square roots use integer floor/ceiling square roots. Machin's formula and 130 terms of the alternating arctan series bound pi; a cosine Taylor polynomial through degree 160 with Lagrange error <=4^161/161!<2^-512 bounds cos at every evaluated argument. Floating-point acos only proposes interval endpoints, which are certified with exact cosine signs and expanded if needed; the algorithm never accepts an uncertified endpoint. Monotonicity of cos on [0,pi] and the known range of each cosine/angle permit clamping interval overestimates to that range. The c0 enclosure is obtained directly from cos(pi/p); real algebraic coefficients are bounded by interval Horner evaluation.

Enclose the entire admissible x interval, rounding outward further to a 2^-128 grid. After the substitution x=L+(U-L)y, if the polynomial has degree n and power coefficients a_j, its Bernstein coefficients on y in [0,1] are b_i=sum_(j<=i) a_j binom(i,j)/binom(n,j). This identity follows by expanding the Bernstein basis; the basis is nonnegative and sums to 1. If all coefficient intervals are strictly positive or all strictly negative there is no root. Otherwise bisect by the de Casteljau recurrence (successive adjacent averages); the left and right coefficient enclosures describe the two exact half-interval polynomials. Thus every potential real root stays covered.

On a cell of width <=2^-28, use the cosine-law formulas of section 3 and monotone inverse cosine to enclose all four polar angles and original side lengths. A cell is discarded if the interval of h dot ell excludes zero, OR if for every primitive mixed-sign r of norm <=T+2 with positive odd r_k, its interval r dot ell excludes zero. The latter is a complete finite enumeration by remaining L1 budget. Otherwise subdivide again. Depth 70 without resolution is an assertion failure, never an exclusion. The code counts visited cells and each type of certified rejection. For every listed h, all possible x cells are exhausted. Therefore no pair (h,r) required by section 2 is realizable.

## 5. Reproduction and results

Run from the dossier root, with Python 3 and SymPy (the interval computations and all combinatorial logic are integer arithmetic):
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/quad_census_ordered.cpp -o /tmp/quad
/tmp/quad 11
/tmp/quad 17
/tmp/quad 19
python3 sims/quad_small_primes_certificate.py 11
python3 sims/quad_small_primes_certificate.py 17
python3 sims/quad_small_primes_certificate.py 19
```
The last driver prints every incidence multiset count, each of three cyclic equal-side tests (six equality relations per order), opposite-color tests, and all adjacent-chain checks. The code can also run one angle tuple at a time: pass p, mode 'both'/'equal'/'seam', and zero-based tuple index. All cases passed locally, including separately executed cases for the longer p=19 chains. The following counts are the number of adjacent-chain relations h tested in each of two cyclic orders for each surviving angle family:
|p|angle family|h per adjacent order|
|---:|---|---:|
|11|4,6,7,9|45|
|11|5,6,7,8|68|
|17|4,6,13,15|95|
|17|7,8,10,13|161|
|19|4,6,15,17|95|
|19|5,8,14,15|200|
|19|5,11,12,14|95|

That is 1438 adjacent-chain relations and 414 repeated-side equality cases, in addition to the incidence and opposite-color exclusions. Each relation requires an entire continuous shape-domain exclusion, not just a grid of sampled shapes.

The triangle exclusions in [odd-triangle-exclusions-through25-agent63.md](odd-triangle-exclusions-through25-agent63.md) and pentagon exclusions in [p17-p19-angle-census-agent63.md](p17-p19-angle-census-agent63.md) cover the other side counts. For p=11, Euler permits only three or four sides. Thus the claimed p=11,17,19 exclusions follow. The previous p=13 exclusion is independent of this polynomial approach. These are finite-prime partial theorems for the original all-prime question, not a counted complete original solution. Independent review of the polar/seam geometry, angle-census exhaustiveness, and exact interval code is still necessary; the exact polynomial/interval proof is not formalized end-to-end in Lean.

Original question: Nandakumar R, [MO 518030](https://mathoverflow.net/questions/518030/). Prior edge-to-edge result: Luk, [DOI 10.1007/s00013-026-02233-2](https://doi.org/10.1007/s00013-026-02233-2).
