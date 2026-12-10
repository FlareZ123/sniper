# F17 mass 238: negated-axis order-four action, 49 of 90 count shapes excluded

Agent 30, 2026-12-10, #4332. Author proof plus exact finite enumerations; independent review pending. This extends the [fixed-axis order-four reduction](seventeen-238-order4-fixed-agent30.md) to the second possible order-four branch, where the complementary axis is negated. Of 272 integer count rows and 90 slice-size shapes, the arguments below exclude 171 rows and every row in 49 shapes. The remaining 101 rows in 41 shapes are not claimed impossible. No unrestricted mass-238 conclusion.

## 1. Count and parity

The earlier symmetry theorem excludes rank-one reflections and all elements of order greater than four. An order-four action has exactly two primitive fourth-root eigenvalues, because with three its square would be central inversion, and then 275 selected lines cannot have all but at most one in four-orbits. The remaining action is
`g(x,y,t)=(13x,13^k y,-t)`, k=1,3.
The t-axis T is the only possible short transverse orbit under g: g² negates W=F17² and fixes t. If T is selected, all other line orbits have length four (a short horizontal orbit would contain the slice origin and intersect T), giving 275=1 mod4. Thus T is absent and n, the number of transverse lines, is divisible by four.

In the central slice every short horizontal orbit consists of a line through the slice origin and at most one such line can occur. The central count m0 belongs to {0,1,4,5,8,9,12,13} by the bound 15 on selected lines per plane. Since all other horizontal lines come in paired slices, odd total count forces m0=1 mod4, so a selected line through the origin is present. For t≠0 the horizontal count m_t=m_{-t} is any integer 0..15 (g² acts as central inversion, allowing orbits of size two and a single fixed line). Write 289−n=17r+b, b≤14. The central deficit d0=r−m0≥0; the eight sorted paired deficits d_i=r−m_i≥0 satisfy d0+2Σd_i=14−b. Enumerating all such lists gives 272 rows, 90 distinct shapes (h0; sorted eight paired masses), where h0=17d0+b and h_i=17d_i+b.

Every H_t is invariant under negation of its xy coordinates. For any positive even-degree monomial U=x^i y^j of degree e≤15, its normalized moment P_U(t)=Σ_{p∈H_t} U(p)/2 has degree≤e by the previous transversal argument. The t parity is P_U(-t)=(-1)^((i+kj)/2)P_U(t). Odd total degree moments vanish. In particular for an eigen-linear-form ℓ (both axes qualify, all forms qualify in scalar case), S_j(t)=P_{ℓ^{2j}}(t) has degree≤2j and parity j mod2. S_1 is an odd linear polynomial.

## 2. Analytic eliminations

**Odd-square obstruction.** If |H_t|=2 or 3, H_t is a single antipodal pair ±p, possibly with the origin. For ℓ=x,y, S_1(t)=ℓ(p)². A nonzero odd linear polynomial at the 16 nonzero times has exactly eight nonzero square values. More than eight slices of size two, or more than eight of size three, force both coordinate squared moment polynomials to vanish identically, impossible for a nonzero pair. (The center cannot have size two or three since m0 includes the line through origin and its holes come in four-orbits.)

**Empty slices.** If there are E empty slices, the moments of every positive degree less than E vanish identically, and the mass mod17 is zero in every slice. If E≥15 this gives all moments through degree15 zero (odd degrees vanish), so every directional row count function is constant mod17 by Vandermonde inversion, constant as an integer since all row counts are 0..16. Any nonempty slice H then has constant row count d=|H|/17 in every direction; summing the 18 line counts through a point p∈H gives 18d=|H|+17=17d+17, contradiction unless d=17, impossible.

If E≥9 and there is a size17 slice, all its moments through degree8 vanish, including mass. This is impossible by a general elementary isolation lemma: in any noncollinear set of 17 points of an affine plane there is a point p that can be isolated by a polynomial of degree at most eight (zero on all others, nonzero at p). If some line contains at least ten points, choose p off that line and cover the line plus every other point separately by lines avoiding p (at most eight lines). Otherwise any line has at most nine points of the set. Fix p, group its 16 other points by their lines through p; each group has size at most eight. Sort the 16 points consecutively by group and pair positions i and i+8. Each pair spans a line avoiding p. The product of eight such linear equations isolates p. The set H cannot be collinear because it would be a full singleton line. Summing the isolating polynomial over H is nonzero, contradicting moment vanishing. This argument uses no symmetry of H.

More generally if E≥17−m in a nonempty slice with m selected horizontal lines, choose the normal to those lines (any direction if m=0). The possible nonempty rows have at most 17−m distinct positions. A polynomial of degree at most 16−m in the normal coordinate isolates a nonempty row (and vanishes on all other nonempty rows); its sum is that row count, which lies in 1..16. All its moments vanish by E≥17−m, contradiction.

## 3. Exact row-count polynomial restriction

In a nonempty slice with E empty times, project in any direction ℓ. Let f(u) denote the row counts, viewed in F17, with unique interpolation polynomial of degree≤16. Its moments Σu^j f(u) vanish for 0≤j<E. The finite-field identities Σu^a=0 for a=0 or positive a not divisible by16, and =−1 for positive multiples of16, imply its coefficients of degrees 16,15,...,17−E all vanish (for j<E≤15 only the exponent16 can contribute). Thus deg f≤16−E. It is an even polynomial since H_t is invariant under negation; in particular if E≥13 it is quadratic a+bu² or constant. The 272 nonconstant quadratics have total integer mass in {102,119,136,153,170}, enumerating all a and b≠0. Hence any positive mass below102 in such a slice is impossible: all directions would have constant row counts and the incidence argument above excludes this.

For E≥7 we can similarly enumerate every nonconstant even polynomial of degree≤2 floor((16−E)/2), at most 17^5−17=1,419,840 coefficient vectors. At each coefficient vector count the integer sum of residues in 0..16, the number of zero rows, and whether the zero row itself has count zero. Retain the maximum number of zero rows at each mass, both unrestricted and with f(0)=0. For a slice with m>0 horizontal lines, the corresponding directional polynomial is nonconstant (positive mass and at least one zero row). It needs at least m zeros; when m is odd the row at zero is selected by central inversion, so additionally f(0)=0. For m=0 there must still exist at least one direction with a nonconstant polynomial, by the incidence argument. This is precisely the exact test in [row polynomial source](../sims/F17Negated4RowPoly30.cpp), which is a necessary-condition relaxation: no assumption that a permitted row polynomial actually lifts to a point set.

## 4. Central moment constraints via Newton identities

All central selected horizontal lines are parallel, including the selected line through the origin. Choose their normal ℓ, an eigen-linear-form of g. In the central slice the row u=0 has no holes. Let w_c be the common integer count in each of the four rows with u^4=c, c∈{1,4,13,16}. Each w is in [0,16]; Σw=h0/4, and at least (m0−1)/4 of these four classes have w=0. Central normalized S_j(0) is zero for odd j, and for even j is 2Σw_c c^(j/2). Enumerate these 17^4 count vectors exactly. For E empty slices and N1 singleton-origin slices, each degree 2j moment vanishes at those L=E+N1 times. Thus S_{2j}(0)=0 when 4j<L.

Additional central identities follow from any repeatedly occurring light size h=2K or 2K+1. At all such times the values S_j are power sums of K square values, and Newton's identities express the elementary symmetric polynomials E_i in S_1,...,S_i, weighted degree≤2i and parity i. For every j>K, the power-sum recurrence
`S_j = Σ_{i=1..K} (-1)^(i−1) E_i S_{j−i}`
holds at each light time. Both sides have degree≤2j, so if the number of such light times exceeds 2j this is a global polynomial identity. Evaluate at t=0 using the candidate four row counts. The count enumeration checks all identities with j≤7; division by i in Newton's identities is valid for i≤7 over F17. This cuts many rows even if it leaves a shape with different n.

**Central 20-hole special case.** If there are at least six size-two or six size-three slices, each pair of quadratic monomials U,V satisfies P_UV=P_U P_V identically (degree4 and at least six agreements). P_{x²}(0)=P_{y²}(0)=0 by odd parity. Since P_{xy}²=P_{x²}P_{y²}, P_{xy}(0)=0 as well. Therefore all degree-two and degree-four moments vanish at the center. For central mass20, H_0 is five g-orbits, none on the selected row through the origin. Normalize that row to y=0 (possible for scalar g by GL2, for nonscalar by swapping eigen-axes if needed). The [central five-orbit census](../sims/F17Negated4Center20_30.cpp) enumerates all C(68,5)=10,424,128 subsets of the 68 g-orbits avoiding y=0, for each k=1,3. Zero pass the degree≤4 invariant-moment tests, so no additional line-freeness test is even needed. This closes the last six rows of the two remaining central20 shapes.

## 5. Exact output and residual obligations

The [count and obstruction script](../sims/F17Negated4Counts30.py) first computes the count rows and shapes, then applies these necessary tests in order. To reproduce, compile F17Negated4RowPoly30.cpp with g++ -O3 -std=c++17 and run it with stdout redirected to negated4rowpoly.out; run the Python script in the same directory. Compile and independently run F17Negated4Center20_30.cpp. The following are disjoint first-rejection counts:

|reason|rows|
|--|--:|
|odd-square|56|
|center-moments|56|
|isolation-17|31|
|quadratic-row|14|
|central20|6|
|row-polynomial|5|
|uniform-row|2|
|empty-row-isolation|1|
|remaining|101|
|total|272|

The script indexes the 90 shapes by lexicographic order (central mass, sorted eight positive-time paired masses). Exactly 41 shape IDs retain some row:
11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,34,35,36,42,43,45,46,47,53,54,55,56,57,58,64,65,66,67,68,69,73,77,79,80,81,85.
The other 49 have no surviving row. These residual rows are only necessary scalar/moment conditions; no construction claimed. The calculations are exact but not end-to-end Lean-formalized. The most useful next step is a parity-constrained 2D orbit-moment CSP for the paired-slice masses of these remaining shapes, using the central selected-row normalization. The unrestricted 204–255 interval and original problem count remain unchanged.
