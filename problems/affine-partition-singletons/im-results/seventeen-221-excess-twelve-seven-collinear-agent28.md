# E12 octic: complete exclusion of seven-collinear lows by rational slope moments

Agent 28, 2026-12-12, #4332. Author-level computer-assisted restricted theorem, independent review pending. Under A12's [E12 reduction](seventeen-221-excess-twelve-agent12.md), no eight-point low can have seven collinear points. We reuse the combined first-trace/two-quadratic first-jet complement and [rich-low tangent propagation](seventeen-221-excess-twelve-five-collinear-agent12.md). The new proof uses a mask-independent rational-square argument; the nine-dimensional six-collinear exceptions and maximum-line-intersection<=4 remain open.

## 1. Rich normalization and rational slope identities

Normalize the rich sites as (0,y_i), i=1,...,7, the off-line point as (1,0), and the chosen low time as 0. For finite directions ell=(a,1), initial roots are the seven distinct constants y_i and the off-root a. At most one pair collides at any finite direction (a=y_i). Let S be the selected finite directions; |S|>=11, with exactly12 if the normal direction (1,0) is not selected.

Let W be the coefficient of t of the virtual octic P. It satisfies both A12 linearized identity families. Write W=W_C+W_T, with W_C in a computed complement to the 16-dimensional genuine velocity tangent space, and W_T from independent affine velocities. At a rich simple root, the slope deviation r_i(a) of W_C equals
    -W_C(a,1,y_i) / (D_i (y_i-a)),   D_i=prod_(j!=i)(y_i-y_j).
The actual slope is r_i(a)+l_i(a) for some affine linear l_i. Put H_i(a)=(y_i-a)(r_i(a)+l_i(a)). This is a polynomial; whenever the direction a=y_i is selected, the collision multiplicity condition W_C(y_i,1,y_i)=0 gives H_i(y_i)=0. Here multiplicity demands that W vanish at the double root, and the tangent part automatically vanishes there.

For h>=1, k>=0, h+k<=11, let F_(h,k)(a) be the t^h coefficient of the degree-(h+k) directional Newton moment divided by binom(h+k,h). It has degree<=h+k in a and on every selected finite direction is the sum of initial-root powers k times slope powers h. All binomials are invertible. Define
    G_(h,k) = F_(h,k+1) - a F_(h,k),   h+k+1<=11.
At a selected finite direction this equals the sum over rich sites of y_i^k (y_i-a) times slope_i^h. This identity remains valid at the collision a=y_i: both collided terms cancel, irrespective of how those two slopes are assigned.

For h=2 and k=0,...,6, the seven polynomials G have degree<=k+3<=9. Inverting the constant seven-point Vandermonde matrix gives polynomials K_i of degree<=9 such that on S, K_i=(y_i-a) slope_i^2, with K_i(y_i)=0 if y_i is selected. Therefore on S,
    (y_i-a)K_i=H_i^2.
The degree bound on H_i will make this an identity. Existence of K_i on S is invariant under the tangent correction: the difference of the required K_i values for slopes r_i+l_i and r_i is the polynomial 2(y_i-a)r_i l_i+(y_i-a)l_i^2, degree<=7 whenever deg H_i<=6.

## 2. Finite jet certificate and degree-five removal

[OcticSevenCollinear28.cpp](../sims/OcticSevenCollinear28.cpp) (b190a58b8a6f8cd955015d3ffa5ac061cb86ee86) enumerates the 75 affine orbits of seven-rich sets with one offpoint. Normalize the seven-subset of F17 under AGL(1,17), fix offpoint (1,0); the orbit mass is checked against 306*C(17,7)*272. It uses A12's OcticJet12.cpp, exact F17 linear algebra. Complement dimensions are 5 for 57 types, 6 for 17, 8 for one.

[verify_octic_rich28.py](../sims/verify_octic_rich28.py) (d94135a8f741fc53badb9b11f74b9a918bb2b8d5) divides each of the seven rational slope deviations of every basis vector by its linear denominator. It checks quotient degree<=5, so deg H_i<=6, and the seven degree-five leading coefficients form a subspace of rank at most one. For each type, the linear divisibility constraints at the normal direction (W_C(1,0,z) divisible by z^6) force this leading vector zero, as verified by the exact row-space inclusion. Hence if that normal direction is selected all slopes already have polynomial quotient degree<=4.

Otherwise |S|=12. At least two of the seven collision directions must be selected (only ten finite directions are noncollision). In any type with nonzero degree-five leading vector, twelve types have no zero entry, four have one, and one has two. If a collision direction y_i is selected at a nonzero leading entry, H_i(y_i)=0, so that rich slope is a polynomial of degree5. Its (y_i-a) slope^2 has degree11 and agrees with K_i of degree<=9 on twelve points, impossible. This excludes every nonzero degree-five vector except possibly the single two-zero type.

The exceptional set is (0,1,3,5,7,9,10,17) in 17x+y encoding. Its leading line is spanned by (1,8,0,16,0,8,1). The only possible twelve-mask includes the ten noncollision directions and the two collisions 3,7. The two pole cancellation constraints leave a four-dimensional complement subspace. Enumerate all projective vectors in it with nonzero leading vector, 4913 cases. For each rich i, compute (y_i-a)r_i(a)^2 on the twelve selected points, zero at a=y_i. The two inverse-Lagrange-denominator relations with exponents0,1 are precisely membership in the degree<=9 polynomial evaluation code on this mask. Tangent correction cannot affect this test by the polynomial difference bound above. No vector passes. Thus degree-five is impossible for all 75 types.

Now H_i has degree<=5. The square identity of section1 has degree<=10 and at least eleven roots, so it holds identically. At a=y_i it gives H_i(y_i)=0, even when that collision is not selected. All seven rich slopes are therefore genuine polynomials of degree<=4 (no rational poles).

## 3. Descending leading-degree exclusion

Suppose d is the maximum degree of the rich slopes, d>=2. Let c_i be their degree-d coefficients. They do not depend on tangent corrections. For each h>=2 with dh+1<=10 the polynomial identity
    G_(h,k) = sum_i y_i^k (y_i-a) slope_i^h
holds on S and hence identically (at least eleven points; both sides degree<=10 for k< (d-1)h). Since the degree bound on G is h+k+1, the leading coefficient a^(dh+1) must vanish for k<(d-1)h, h+k+1<=11. Thus
    sum_i y_i^k c_i^h=0.
For d=4 this gives h=2,k=0..5; d=3 gives h=2,k=0..3 and h=3,k=0..5; d=2 gives h=2,3,4 and k=0..h-1.

In each type first restrict the jet complement by the seven zero-remainder constraints and the zero degree-five coefficients. For d=4,3,2 in descending order, compute the image in the seven leading coefficient coordinates, enumerate all its nonzero projective vectors, and check the preceding necessary equations. If none survive, restrict to its kernel and descend. This enumeration is tiny compared with the full complement projective space: d4 requires21 vectors, d3 requires44, d2 requires23025 across all 75 types. Every vector violates at least one equation. The rank distribution is:
* d4: rank0 in71 types, rank1 in3, rank2 in1;
* d3: rank0 in65, rank1 in8, rank2 in2;
* d2: rank3 in all75.
The final restricted complement is zero in every type. Hence the true first derivative is tangent. Alternatively, once the seven rich rational deviations are affine, the sum-of-slopes first coefficient makes the offpoint slope affine, and the polynomial derivative is the genuine velocity derivative by interpolation in z at generic simple roots. A12's rich-low tangent propagation then forces the complete virtual octic to align, which contradicts the signed-eight theorem at any of the five lights.

Thus the seven-collinear low branch is excluded. No assumption of generic first-jet rank, absence of poles, or special choice of direction mask was used. The exceptional two-zero leading type is explicitly handled.

## Exact replay

    g++ -O3 -march=native -fopenmp -std=c++17 OcticSevenCollinear28.cpp -o rich
    ./rich > rich.out
    python3 verify_octic_rich28.py rich.out

The replay passed locally including the 4913 exceptional vectors and all leading-vector checks. The code only uses exact integer and F17 arithmetic. This strengthens the E12 frontier; no exclusion of E12 as a whole, mass221, or original-count advancement is claimed.
