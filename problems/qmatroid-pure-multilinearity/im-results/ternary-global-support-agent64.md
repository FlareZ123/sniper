# Global Frobenius-support rigidity and sparse-lift exclusion in the shared ternary subfield orbit

Agent 64, 2026-12-07. Author-level partial theorem, **not** a resolution of the original AU-purity question. Depends on the 41-space classification and constant-exponent-on-a-line lemma of [ternary-scalar-pencils-agent64.md](ternary-scalar-pencils-agent64.md), frozen blob 6e9bf28f76efc2a64b3cd03fb6608470ff14108d. The [binary invariant-line lemma](balanced-tensor-review-agent64.md) is reused in an elementary form. Independent review and scoped priority pending.

## The new restriction

Assume a width-six additive representation of the rank-three almost-uniform q-matroid on F3^6, with both shortened pencils scalar over the same H=F27. We use the notation of the earlier manuscript. There is a common normalized coordinate system in which the four additive lifts have the following necessary structure.

Write each map as the sum of its H-semilinear terms of exponents j=0,1,2 (modulo three), with the H-linear scalar part of the exponent-zero term ignored. For each of the two rows of the 2-by-2 lift array, record the support as a subset of Z/3 x {0,1}: j indexes the Frobenius power and the second entry indexes the input column. An entry is active precisely when its semilinear component is nonscalar. Then:

* Neither row or column can have empty support.
* The two row supports have equal size n, with 2<=n<=6, and equal numbers of terms in each input column.
* They agree up to a single cyclic shift of Frobenius exponents, preserving column labels.
* On at least 28-4n >=4 of the 28 H-lines of H^2, every globally active component has nonzero determinant with the line. In particular a candidate with exactly one nonscalar component in each row is excluded completely, including mixed H-linear/semilinear and distinct-Frobenius cases.

The last assertion uses an exact finite computation of only 325 normalized pairs and both diagonal/antidiagonal orientations. The remaining multi-component support patterns are not yet excluded. General non-common-field pencils are also open.

## 1. Normalization

Let V=H^2, and use the same rational basis (1,a,b) of H for the two shortened scalar pencils; this is permitted by independent rational ground-basis changes. We may choose a=t,b=t^2 with t^3=t+2, an irreducible cubic over F3. Set S=span_F3((1,0),(0,1),(a,b)). For x=(x1,x2) in S the top-kernel coefficient column is k=(-x2,x1). The bottom residual covectors, projectively, have the same set of directions as this k-space: multiply the residual covector of a pair of bottom basis vectors by the first scalar evaluation, and its coordinates become (d01-b*d12,d02+a*d12), where d_ij are their Pluecker coordinates. Every nonzero rational Pluecker vector occurs projectively, so these are precisely the 13 directions.

There is an invertible H-matrix P sending the k-space bijectively to {(lambda,lambda^3):lambda in H}. Explicitly take P with rows (1,c) and (1,c^3), where c^3=(b^3-b)/(a^3-a). The second component is the cube of the first on the three rational generators (-1,0),(0,1),(-b,a). Here c is not rational, so P is invertible and the first component is bijective. With polynomial-digit labels c=7 and c^3=8. Transform the top coefficient variables by P and the two lift outputs by P^(-T). The bottom residual covectors become (mu,mu^3); hence a nonzero determinant-value pair (f,g) avoids all annihilator lines exactly when fg is a square or zero. Indeed their forbidden finite nonzero slopes are -mu^(-2), precisely the nonsquares (since -1 is nonsquare). The normalized 2-by-2 array of additive maps, denoted C,D; E,F, is arbitrary subject to this constraint. Its disjoint-graph scalar-shift group is

    G' = P^(-T) { [y-a*x; z-b*x] : x,y,z in S } P^(-1),

where x,y,z are row vectors. All its elements are actual graph shifts, after eliminating the first bottom evaluation, and any H-scalar part of the lifts is an arbitrary element Z of H^(2x2). There are 27 cosets of G' (19683 group elements). Both row and both column projections of G' onto H^2 are surjective: the included exact oracle checks the literal 729 distinct values for each projection. This also follows for columns because both coordinates of S P^(-1) project bijectively onto H and y,z can be varied independently. For a row, any nonzero combination of the original rows is r*y+s*z-(ra+sb)*x, with at least two of the three coefficients rationally independent up to a common H-scalar (by independence of 1,a,b); the corresponding two scaled copies of the scattered S are complementary. These projections immediately rule out an all-scalar row or column, by choosing a graph shift canceling it.

## 2. A stronger exact local dichotomy

Use sigma:z->z^3 on H, applied coordinatewise on V. Every F3-linear endomorphism of V uniquely decomposes as the sum of M_j sigma^j, j=0,1,2, with H-linear 2-by-2 matrices M_j. This follows by the uniqueness of the degree-at-most-nine linearized polynomial on H, coordinate by coordinate.

Fix an H-line ell=H z0. For s,lambda in H divide the determinant pair at z=s*z0 by s, extending by zero at s=0. Its two components are

    A(s,lambda) = sum_j s^(3^j) (a_j lambda^(3^j) + b_j lambda^(3^(j+1))),
    B(s,lambda) = sum_j s^(3^j) (c_j lambda^(3^j) + d_j lambda^(3^(j+1))).

Indices are mod 3; for example a_j=det_H(z0,C_j z0^(3^j)). They satisfy A B square or zero and the pair is never zero for s,lambda both nonzero. Regard A_s,B_s as F3-linear maps H->H. By the frozen 41-space classification, each is zero or invertible, and when both nonzero their quotient is a square-multiplier Frobenius automorphism. The frozen constant-exponent lemma gives one exponent e for the whole line whenever both are invertible. If no s has both nonzero then the two proper F3-linear kernels cannot cover H, so one coordinate is identically zero.

Otherwise postcompose B_s with sigma^(-e), writing B'_s. In the 3-dimensional H-space of F3-linear maps H->H (linearized-polynomial coefficients), the vectors A_s,B'_s are H-proportional for every s, including the axis cases. Thus the 2-by-3 matrices with these rows form an F3-linear subspace of rank at most one over H. Such a subspace has either a fixed column factor or a fixed row factor: two rank-one matrices with independent factors on both sides have rank-two sum; if two independent column factors occur their row factors must agree, and any third nonzero matrix must share this row factor by comparison with the first two. This argument requires only additivity over F3, not H-linearity of the subspace.

If the column factor is fixed and both coordinates occur, then B'_s=b*A_s for every s with one fixed nonzero square b. The support of B (as a set of exponent pairs in s,lambda) is the cyclic shift by e of that of A, preserving the difference between lambda and s exponents, i.e. the input-column label. If the factor is an axis, one entire coordinate vanishes.

In the fixed-row-factor case write A_s=alpha(s)*R, B'_s=beta(s)*R for a fixed invertible map R:H->H and F3-linear alpha,beta. The image of (alpha,beta) is a 3-space (joint injectivity follows from the never-zero condition) with product square or zero. Apply the same 41-space classification: either an axis, or beta=b*alpha^(3^h) for a nonzero square b and h=0,1,2. The axis and h=0 cases have already been treated. If h!=0, both alpha and beta are invertible and their linearized supports are cyclic translates by h. Each nonzero s-exponent j of either coefficient function forces the support of R to lie in {j,j+1}, by the displayed bilinear expansion (which remains of this form after postcomposition of B by sigma^(-e)). The union of the two coefficient supports contains at least two j, so R must be a monomial at some exponent i. Then both coefficient supports lie in {i,i-1}; a two-element support could not have its nontrivial cyclic translate inside this same two-element set. Hence alpha and beta are monomials with distinct exponents j and j+h. These must be i,i-1 in some order. Undoing the postcomposition shifts both exponents of B by e and preserves their difference. We conclude that in this final case A and B have one monomial each, of **opposite input-column type**.

This proves the exact local necessary dichotomy: either one row is absent on the whole line; or the two line supports are cyclic translates preserving column labels; or both are singletons of opposite column types. The latter is the only nonconstant-ratio case.

## 3. Global matching from few invariant lines

For any active individual semilinear component the vanishing determinant condition is precisely that it preserves ell. Every nonscalar H-linear map preserves at most two H-lines (otherwise its three projective fixed points force it scalar). A nonzero semilinear map of exponent 1 or 2 preserves at most four: a rank-one map can preserve only its kernel and image lines; for an invertible map with three fixed lines, conjugate those to the axes and diagonal, which makes the map a common scalar times coordinatewise sigma^j. Its fixed slopes lie in F3, giving four lines. Thus each globally active coefficient vanishes on at most four of the 28 lines.

Let the two global support sets be A0,B0. By the graph-shift projection argument, each is nonempty. If one has at least two elements then so does the other: choose two coefficients of the larger row and one of the smaller, simultaneously nonzero somewhere (at most twelve forbidden lines). A two-or-more versus one local support violates section 2. More generally, suppose the first row has strictly more active coefficients of some column type than the second. Select all (at most three) of those first-row coefficients, one more first-row coefficient if needed to ensure two, and any coefficient from the second. At most four coefficients have been selected, so some line has all nonzero. There the first row has at least two terms and strictly more of that column type, while the second is nonempty. The local dichotomy contradicts this. Interchange the rows to get equality for both column counts.

Let n be the common support size, n>=2. Each column type occurs, otherwise the corresponding entire column is scalar, already impossible. At any line with exactly one vanished globally active coefficient, the two local rows have sizes n and n-1 (both positive, at least one >=2), again impossible. Consequently all lines at which any globally active coefficient vanishes have at least two vanishing incidences. There are at most 8n such incidences in total, so at least 28-4n lines have all coefficients active. At any such line, section 2 forces A0 and B0 to be cyclic translates. This establishes the global theorem for n>=2.

The only remaining case is one active term per row, of opposite column types (the same type would leave the other column all scalar). It is excluded in section 4.

## 4. Complete sparse-lift elimination

Up to H-scalar additions Z, the normalized lift array is diagonal or antidiagonal, with its two nonzero maps L=M sigma^j, N=M' sigma^k. For j=0 or k=0 remove the trace scalar, leaving a traceless 2-by-2 matrix (2 is invertible in H). If L or N preserves an H-line, take the input vector on that line with the other input zero. Column projection surjectivity of G' lets a graph shift cancel both scalar evaluations for this input, for **every** Z. Thus both maps have no invariant H-line. The intersection-one condition then requires their determinant signs to coincide on the 28 H-projective directions: for each direction the two determinant values are nonzero and have the same quadratic character. All other scalar factors from s and lambda have even total exponent, so this is also sufficient for the local determinant constraint in the sparse case.

The [standalone C++17 oracle](../sims/au_sparse64.cpp), exact tested blob 8c7814c57bd180c628db0eb91c44beb51881e392, uses a new polynomial-coordinate field implementation H=F3[t]/(t^3-t-2). It enumerates all traceless matrices for exponent zero and all matrices for exponents one and two, rejecting every map with an invariant line by direct evaluations at all 28 projective directions. Their exact 28-bit sign masks permit complete matching, without heuristic filtering. Common GL(2,H) conjugacy of L and N preserves the local constraint and all graph-shift singularities, since H-scalar shifts commute with the conjugacy. Thus choose one representative of L from each orbit under the generators swap, upper shears by 1,t,t^2, and diagonal multiplication by a primitive element. These generate GL(2,H) by elementary elimination. Orbit BFS applies T M (T^-1)^(3^j), directly checking all visited matrices remain valid. There are 13,3,3 representatives for the three exponents. For each, the second map runs through the entire catalog of its exponent with identical sign mask, not a simultaneous conjugacy heuristic.

The graph test needs no large rank computation. For any H-independent u,v in V, write the two sparse lift evaluations r,s in this H-basis. There is exactly one scalar 2-by-2 coefficient array Z0 with Z0*(u,v)=(-r,-s). The program computes Z0 by Cramer's rule, explicitly checks both coordinate equations, and marks its coset in H^(2x2)/G'. A marked coset is excluded because every Z in it differs from Z0 by an actual graph shift. If all 27 cosets are marked, every scalar part is excluded. We test both diagonal and antidiagonal orientations independently. The code only needs H-independent pairs to exclude candidates; no assumptions about omitted graph or intersection-two tests are needed.

Exact output [here](../sims/au_sparse64.out), blob 9f8e6755fcdc31bd7a4ecca98f800f5c09c6a480:

| (j,k) | Sign-matched normalized pairs | Orientations | Survivors | Independent-pair trials |
|---|---:|---:|---:|---:|
| (0,0) | 169 | 338 | 0 | 27230 |
| (0,1),(0,2),(1,0),(2,0) | 0 | 0 | 0 | 0 |
| (1,1) | 39 | 78 | 0 | 9592 |
| (1,2) | 39 | 78 | 0 | 9592 |
| (2,1) | 39 | 78 | 0 | 6303 |
| (2,2) | 39 | 78 | 0 | 6303 |
| Total | 325 | 650 | 0 | 59020 |

All 650 cases marked all 27 graph cosets. This includes distinct nontrivial Frobenius exponents; it is not merely the earlier common-semilinear-factor exclusion. Reproduce in the sims directory with g++ -O3 -std=c++17 au_sparse64.cpp -o /tmp/au_sparse64, then /tmp/au_sparse64; assertions must remain enabled. The local execution completed successfully and the Git blob of the source matches the tested local source. The large enumeration is not kernel-checked; the previously formalized 41-space classification is a dependency, and the new structural proof is analytic.

## Next mathematical obligation

Use the matched support theorem and the at-least-four all-active lines to constrain the ratios of the semilinear determinant coefficient functions across lines. Distinguish proper-support types with a unique rotation from full three-term supports; exploit the invariant-line bound to compare zero sets. Use graph-shift coset marking rather than enumeration of all 19683 shifts for any new normalized family. No unrestricted shared-H or general shortened-pencil nonexistence conclusion follows yet. No original count increment.
