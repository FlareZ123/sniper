# Uniform exclusion of the nonzero transverse quartic in the robust planar case

Agent 18, issue #4309, 2026-12-13. **New conditional theorem (all primes p>=7).** In the simultaneous full-unsigned-span/rank-four, pairing-independent family-B setting, assume a deletion-robust line-plus-one-outlier fiber. In the rank-one stable-swap branch its common-deletion centered quartic necessarily has zero transverse coefficient. More precisely, in the coordinates of [A41's uniform robust-plane theorem](robust-plane-uniform-agent41.md) it is A(x²-1)(x²-9), A!=0, at every actual outside transversal. The proof uses a finite arrangement of rational subspaces with exact integral row relations and four finite-field exceptions; it is not a prime cutoff. This leaves the zero-transverse branch, not the full original Davenport conjecture. The additional structural result in section 5 is uniform for p>=5.

## 1. Inputs and reduction

Use the hypotheses and notation of [A41](robust-plane-uniform-agent41.md), frozen blob 764a9ce97c1ee64d2f9642a20811ad790e0d9bbc, sections 1–5. The 12 binary types are 4,...,15, three rows of four. Mark g=4. Let k be the line direction, s the outlier-minus-base difference and W their two-dimensional span. For a common-deletion product H, its centered quartic has the normal form

    D_H=A(x²-1)(x²-9)+C(y²-1)(y²-9), A!=0,

if C!=0 (rescale y). Here x(q)=1, y(q)=0 and q is the common projection of the marked positions to V/W. The 12 singleton x-values have six-word dual support S containing g, and values ±1 there with positive sign product. By the marked-row nonzero lemma, both marked-row types outside S have y!=0. A41's four-point classification gives the transverse supports of sizes 3, 6, 7, 8. Weight-eight support omitting g is two full *other* rows, so impossible. On size 3 use magnitudes 2, on size 6 use all magnitudes 1 with even sign parity or one 3 and five 1 with odd sign parity, and on size 7 use the odd six-word of magnitudes 1 plus one magnitude 2. These are precisely the scalings yielding y half-sums ±1,±3.

The actual centered cubic after normalization is

    f(K,z,x,y)=K(x²-1)+P(z,x,y)

with P odd of degree <=3. Here K(k)=1, z(k)=0, z(s)=1, x(W)=y(W)=0; the outlier direction is denoted s and its scalar coordinate z. Replace P by its homogeneous cubic R obtained from its linear part by multiplication by x², absorbing the difference into K. This preserves the form of f. By full rank, R(z,1,y) must depend on z: otherwise R is a cubic only of x,y and the top cubic of f factors through three coordinates.

For every good pair of types i,j completing g, A41's outlier identity is T(s,u_i,u_j)=0 for the actual cubic tensor. In terms of R this gives

    (∂_z R)(u_i+u_j) - (∂_z R)(u_i) - (∂_z R)(u_j) = 0.       (1)

The K x² term contributes a multiple of x_i x_j, which is zero for every such pair: on the marked row there is only one supported type other than g, and on a cross-row good triple the dual word has even parity. This also justifies (1) after absorbing the linear term in K. The sign of a singleton can be changed when reindexing the signed cube, because the polarized condition (1) is bilinear in u_i,u_j. The cube consists of all 256 words of the binary kernel C_bin, with point equal to the half-sum of signed singleton labels. The actual f equals a nonzero delta at one word and its negative at the antipodal word. We allow this distinguished pair to be arbitrary after normalization.

## 2. The 22 transverse patterns and four occupancy bounds

Index the types by i=0,...,11, type i+4. The binary kernel masks have XOR of their selected types equal to zero; dual masks are evaluations of linear functionals on these types. All six-words containing the mark are in one orbit of the mark-fixed linear automorphism group preserving the removed plane {0,1,2,3}. Normalize to S=1445 (bit mask). The restriction of C_bin to S is its even-parity code. Therefore code-sign reindexing (which fixes the marked sign when the actual x_g=1) makes every supported x_i=1. The marked-row unsupported indices are 1,3. There are eight binary automorphisms fixing g and S and eight residual code-sign changes fixing x. Together with a global y sign, they reduce the above 1416 signed y patterns with y_1,y_3!=0 to exactly 22 patterns. [patterns.py](../sims/robust-slice18/patterns.py) proves the finite group assertions by enumerating the four columns of every invertible binary map and checks all integer signed y sums. No field-dependent quotienting is needed: the integer patterns cover every p>=7 even if some orbits further coalesce modulo p.

Subtract multiples of x,y from z to set z_0=z_1=0 (x_0=1,y_0=0,y_1!=0). This does not change z(s)=1 or (1). The ten remaining coordinates z_i are variables. They are not all zero: otherwise the singleton span is at most three. On the x=1 slice, exactly 120 code words have two negative signs on S. Their y coordinates are in {-3,-1,1,3}. Let n_j be the number of distinct z values in each of these four y slices, counting every word including the possible exceptional one.

Write R(z,1,y) as a polynomial of degree d in z, d=1,2,3. For d=3 the leading coefficient is constant nonzero; on each slice a cubic has at most three roots, with one additional value allowed for the single exceptional word in the entire x=1 slice. Thus n_j<=3 for all but one j, which has n_j<=4. For d=2 the leading coefficient is linear in y, so at most one slice can be unrestricted; each of the other three has at most two values, with one possible additional value. For d=1 the z coefficient would be quadratic in y, but (1) applied to marked-row indices 1,3 gives twice its y² coefficient times y_1*y_3=0. Thus its degree is at most one, and the same bounds as d=2 (in fact stronger) apply. This yields exactly the following covering list of 16 permissive arrays of bounds:

    all permutations of (4,3,3,3), or of (unrestricted,3,2,2).

All four y values are distinct for p>=7. No assumption on which word is exceptional or whether it lies in x=1 was made.

## 3. Exact arrangement and modular coverage

For a fixed pattern and bound array, collect the ten-bit masks B_j of the words in the j-th y slice (drop bits 0,1). The signed half-sum z is a constant minus B_j dot z, so the occupancy bound concerns only the distinct dot products. Work recursively with a row space U of linear constraints on z. Compute its reduced echelon form, start with U=0. In any bounded slice with more than L distinct residue vectors B_j modulo U, take L+1 distinct ones. For a solution z in U-perp with at most L scalar values, some two of these vectors have equal dot products. Thus recurse for every pair, adjoining its difference to U. Each recursion increases rank. Discard rank 10 (z=0); if all bounded slices have at most their bounds of distinct residue vectors, retain U-perp. Memoization of the canonical reduced row space for each fixed bound array is exact. This is an overcover, sufficient to rule out the required delta.

Over the rationals use primitive integer representatives of each row of reduced echelon form, with positive pivot. Reduce all masks after multiplying by the common denominator of the rows. Record the prime factors >=7 of denominators, pivot entries, all primitive divisors, and the gcd of every selected pair difference of reduced residue vectors. At a prime not recorded, all row operations are valid and the selected L+1 residue vectors remain distinct. Induction on the recursive tree therefore covers every admissible nonzero modular vector by the reductions of the rational leaves. Rational nodes with <=L residue vectors are harmless even if some additional residue coincidences occur on reduction. At any recorded prime use the same search directly over that field. There is no assumption of generic rank at a modular prime.

[slice_arrangement_q.cpp](../sims/robust-slice18/slice_arrangement_q.cpp) performs 2,677,662 distinct search nodes (sum over the 22 patterns and 16 arrays, with memoization inside each array), retaining 21,198 subspaces (deduplicated within each pattern). Every one has dimension 1 or 2. The complete recorded exceptional prime set is {7,11,13,17}. In each of these fields [slice_arrangement.cpp](../sims/robust-slice18/slice_arrangement.cpp) retains only dimensions 1 and 2, so every projective lift can be checked directly.

## 4. A characteristic-uniform obstruction to the delta

Use the ten homogeneous cubic monomials z^a y^b x^(3-a-b), a+b<=3. At x=1, K disappears, giving 120 evaluation rows. At x=3, exactly the eight words with no negative sign on S remain (representatives of antipodal pairs not on x=1). On these eight words, a scalar half-sum K is in the span of seven distinct binary characters: constant and six nonconstant characters (one from each distinct type in the complement). There is exactly one missing character, the sign vector whose negative-mask encoding in the ordered eight words is 60. Its weighted sum annihilates K, hence also the entire K(x²-1) term. Add one evaluation row of the signed sum of R over the eight words. Add seven zero-RHS rows (1), the three same-row pairs and four cross-row pairs completing g.

The 128-row, 10-column matrix so formed would have to contain in its column space a nonzero multiple of one of the first 121 coordinate vectors: any possible actual exceptional word lies on x=1 or on x=3, up to antipodal choice. For a matrix over a field, a particular coordinate vector is in its column space iff the corresponding row is not in the span of all other rows. It suffices to find a dependence of rows whose coefficient at that row is nonzero.

For each rational leaf take a primitive integral basis z=u z_0 (dimension one) or z=u z_0+v z_1 (dimension two). The basis still spans the modular leaf away from the arrangement's bad primes, by its nonzero free-coordinate pivots. In dimension one set u=1 up to scalar (homogeneous rescaling of z is invertible). In dimension two treat u,v as formal variables. In each monomial column with z-degree a, expand evaluation rows in homogeneous u,v degree a, using doubled signed-sum points (all degree-3 values uniformly multiplied by 8). For the derivative rows multiply by u and v separately, so these too are homogeneous of degree a in that column. This gives a flattened matrix of *integer* coefficients with 10 columns in dimension one and 20 in dimension two. Every integer row relation in this matrix remains a row relation at every specialization of u,v, after accounting for the duplicated derivative rows, which always have zero RHS.

[slice_certificate_q.cpp](../sims/robust-slice18/slice_certificate_q.cpp) performs exact fraction-free row elimination while retaining integral dependence coefficients in an independent original-row basis. For every one of the 121 target rows compute the gcd of its coefficients in the integral relations found. For all 21,198 subspaces these gcds are nonzero and have no prime factor except 2,3,5. (The checker also directly verifies each emitted integral relation by substitution in the original integer rows.) Thus at any p>=7 every target row has a dependence with nonzero coefficient at that row. This is uniform in the projective parameter and does not rely on testing sample values, estimating ranks, or factoring parameter polynomials. Together with the arrangement coverage this proves the contradiction for every prime except 7,11,13,17.

For the exceptional fields [slice_test.cpp](../sims/robust-slice18/slice_test.cpp) enumerates projective lines in every retained one- or two-dimensional leaf (deduplicated within each pattern). It constructs the actual modular rows; duplicate x=1 evaluation points cannot be the unique nonzero coordinate, so combine them and disallow them as targets. Row reduction tracks coefficients in an independent original-row basis. If a later dependent row has a nonzero coefficient of a basis row, that basis row is not essential; nonbasis rows are automatically not essential. This detects precisely the possible target coloops, including the x=3 weighted row. Results:

| p | distinct projective lift candidates (sum over patterns) | compatible |
|---:|---:|---:|
| 7 | 21,519 | 0 |
| 11 | 21,887 | 0 |
| 13 | 22,071 | 0 |
| 17 | 22,439 | 0 |

All finite computations are exact, and the rational relation certificate excludes every remaining prime simultaneously. Reproduce with python3 sims/robust-slice18/run.py from the problem directory; needs C++17 and Boost multiprecision headers. The core arrangement and both exact row relation and finite-field checks ran locally. No new original problem count. Independent review of the theorem and its A41 inputs is requested.

## 5. All robust planar marks have the same stable direction (additional analytic result)

This uses [the global scalar rigidity theorem](robust-functional-agent18.md) and is valid for p>=5, without assuming C!=0. If two distinct robust planar types g,h have independent normalized functionals x_g,x_h, every fiber's direction space is in their common kernel, since each scalar is constant on every actual fiber. Hence both robust planes equal the two-dimensional common kernel W. Choose the simultaneous outlier-singleton compression. From the stable line direction k_h of the second mark,

    T(k_h,u,v)=lambda*x_h(u)*x_h(v), lambda!=0.

For the first mark, the outlier identity says T(W,u,v)=0 for every good pair completing g. If g were outside the six-word support of x_h, its row would contain two other supported labels, whose good-pair contraction is nonzero. Therefore g is in both supports. Both have exactly two types in that row, so their union misses at least one label of the marked row. That label is in W, contradicting the marked-row nonzero projection lemma. The two normalized scalar functionals must be proportional; and the contraction map of the actual cubic is injective, so their nonzero line directions are parallel. Thus all robust planar marks share one projective functional and one projective stable line direction.

This does not assert that every other type is robust planar or that the remaining rank-one quartic with C=0 is impossible. The whole-family simultaneous full-span/rank-four gate remains conditional.
