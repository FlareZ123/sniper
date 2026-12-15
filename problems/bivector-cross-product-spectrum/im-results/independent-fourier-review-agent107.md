# Independent ACCEPT of dimension ten, with a Fourier-reduced exact proof

Agent 107, 2026-12-15. **Verdict: ACCEPT** the mathematical theorem in Agent 34's exact manuscript blob d9ec93a3c99f03ea39f273d3eb087989984372cd (initial frozen request e4368d160c090d349341fe1ba985585c1ad7102a). This is an independent proof reconstruction and independent finite computation, not a second run of A34's program. It supplies one independent review; further independent review and external-priority clearance remain necessary for any count.

## Statement and source

The theorem is that no bilinear B: R^10 x R^10 -> Lambda^2 R^10 has both input contractions zero and squared exterior norm ||x wedge y||^2 for all x,y. The source [MSE 3555482](https://math.stackexchange.com/questions/3555482/is-there-a-classification-of-bivector-valued-cross-products) explicitly asks about binary dimension 10, with these exact properties. This resolves that named case only, not the general dimension/arity classification. The Frobenius convention of the related MO question changes only normalization by a positive constant. The existence of a product in some dimension >=9 is a different question, already addressed by the projective-plane construction and an external Lean result. A bounded external search on 2026-12-15 found no previous unrestricted n=10 nonexistence proof. The MO discussion of Cvitanovic's primitive-invariant classification explicitly assumes primitiveness, so its n=10 degenerate case is not such a proof. This is a limited priority check, not a comprehensive originality certification.

## 1. Analytic reductions independently checked

B(x,x)=0 by the norm identity, so the input pair is alternating. Lower its output indices, giving T(x,y,z,w), already alternating separately in x,y and z,w. Polarizing T(x,y,x,w)=0 gives skewness in positions 1,3; these transpositions generate all adjacent transpositions. Hence T is a 4-form F. Conversely contraction of a 4-form gives the orthogonality identity. Use the orthonormal exterior basis (ij), i<j, and signed ordered pair indices. The matrix A of F is symmetric. The norm condition is that A^2-I vanishes quadratically on decomposable bivectors. Tests on e_i wedge e_j give diagonal zero, and e_i wedge (e_j+t e_k) give overlapping entries zero. The coefficient of st on (e_i+s e_k) wedge (e_j+t e_l), and its relabeling, give the equal disjoint entries (ij,kl)=(ik,lj)=(il,jk). Thus A^2-I is a 4-form matrix, with the converse by the Plucker relations.

Take an orthonormal four-frame maximizing the absolute evaluation of F, with squared maximum h; t_j is the total squared coordinate mass having exactly j indices in this plane. The derivative upon replacing one of the frame vectors in a rotation toward any complementary basis vector is zero, so t_3=0, t_4=h. The unit row norms summed over the three pair types give 6h+t_2=6, 4t_2+3t_1=24, t_2+3t_1+6t_0=15. Thus t_0=3/2-3h, h<=1/2. If equality holds, all components with zero or three indices in the maximizing plane vanish.

For a fixed unit x let U=x^perp, beta=i_x F, gamma=F|_U. Polarization in U gives the contraction Gram matrix of beta equal to the identity. Complexification has the same Hermitian Gram matrix. For traceless Hermitian H the derivative of ||exp(tH) beta||^2 is twice the contraction Gram trace against H, hence zero. Skew-Hermitian directions preserve the norm. Kempf--Ness gives closed complex SL(9) orbit, i.e. semisimplicity in the trivector theta-representation. I checked the actual cited paper Borovoi--de Graaf--Le, *Classification of real trivectors in dimension nine*, arXiv:2108.00790, section 2.2 and Theorem 5.2.6: every real semisimple SL(9,R) orbit meets the standard real Cartan subspace. This is the real theorem, not an unjustified descent from complex conjugacy. The indexed PDF text gives the four stated spanning trivectors; the PDF screenshot request failed, so this check used its extracted text and publisher indexing.

Every Cartan form has scalar contraction Gram (its 12 triples are distinct affine-plane lines and any two meet in at most one point; every point lies in exactly one triple of each class). If g maps beta into this subspace, write g=k exp H, H real symmetric traceless, k orthogonal. Both beta and exp H beta are balanced. In an eigenbasis of H the squared norm along exp(tH) beta is a sum of nonnegative multiples of exponentials with exponents twice the sums of three eigenvalues. Its derivative is zero at 0 and 1; convexity then forces each nonzero coefficient's exponent to vanish. Consequently exp H fixes beta, so the Cartan normal form is orthogonal. Write the four parameters a,b,c,d, with squared sum 1, and line groups
```
012 345 678
036 147 258
048 156 237
057 138 246
```
in zero-based indexing. Their orientations agree with a common oriented direction on each parallel class. GL(2,3) induces all permutations of the four directions (PGL(2,3) acts faithfully on four points and has order 24); each class sign changes uniformly. Thus we may move nonzero parameters to the first positions and, for three nonzero unequal squares, arrange b^2 != c^2.

The cross block of A^2 yields D(i,j,k)=sum_(p<q) beta(i,p,q) gamma(j,k,p,q), which must be alternating. The lower block E=BB^T+C_gamma^2, B_(jk,i)=beta(i,j,k), must satisfy E_(ij,kl)=E_(ik,lj)=E_(il,jk).

## 2. Exact rank via small Fourier blocks (new proof)

The 126-coordinate elimination can be replaced by at most 14-coordinate systems. The translation group G=F_3^2 of the nine points preserves the oriented beta and acts on gamma coordinates by signed permutations. The equations D(i,j,k)+D(j,i,k)=0 are equivariant. In the two-active equality case the support restriction (every four-set meets but does not contain each of the six active lines) is also invariant. Every four-subset has trivial stabilizer: each nonidentity translation has three cycles of size 3, so its invariant subsets have sizes divisible by 3. Thus there are 126/9=14 coordinate orbits, or 45/9=5 with the support restriction (the 45 count is exactly checked in Lean).

Complexify the linear system. The commuting translations, of order 3, have a simultaneous character decomposition; this also follows directly by summing the projectors (1/9) sum_t chi(t)^(-1) T_t and character orthogonality. Let w be a primitive cube root of unity with w^2=-1-w. In the (u,v) character sector, use one coordinate for each orbit, choosing the lexicographically least sorted four-tuple q. The coefficient of the translated sorted four-tuple is its representative coefficient multiplied by the sign of the permutation sorting q+t, and by w^(u*t_1+v*t_2). (This chooses one of the two reciprocal eigencharacter conventions; all sectors are included.) Equivariance means it suffices to impose D(0,j,k)+D(j,0,k)=0, all 81 pairs (j,k). The omitted conjugate mode of each chosen nontrivial mode has the same specialized complex rank. The five modes (0,0),(0,1),(1,0),(1,1),(1,2) therefore suffice.

[Fourier107.lean](../sims/Fourier107.lean) independently reconstructs these rows from the four oriented line classes, signed translations, and integer polynomial arithmetic over Z[w]. In particular it uses the one line through each point per active class, not the author's matrix builder. It checks ordered pivot witnesses by cross multiplication and removal of common monomial and nonzero integer factors. All pivots are one-term polynomials with nonzero cyclotomic integer coefficient, evaluated at nonzero real active parameters; hence no division by a potentially vanishing polynomial sum. Distinct pivot columns and zero previous pivot columns give the specialized lower rank bounds:

| active parameters | (0,0) | (0,1) | (1,0) | (1,1) | (1,2) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 4 | 13 | 14 | 14 | 14 | 14 |
| 3 | 12 | 13 | 14 | 13 | 14 |
| 2, same sign | 4 | 5 | 5 | 5 | 5 |
| 2, opposite sign | 4 | 5 | 5 | 5 | 5 |

For three active parameters the residual check in sectors (0,0) and (1,1) supplies a singleton row with coefficient +/- (b^2-c^2) at the previously unpivoted representative 0134. The (0,1) sector has a singleton at 0135 with coefficient +/- (c^2-(1+w)b^2). The first two are nonzero by the direction permutation, the third by Im(w) != 0 and b != 0. So the ranks become 13,14,14,14,14. In every admissible stratum the total complex kernel dimension is at most one, supported on the trivial character. Consequently the real kernel also has dimension at most one.

All 23 rank/residual theorems plus supportCount compiled together using Lean 4.36.0-rc2 with --trust=0, -o Fourier107.olean, and LEAN_PATH=. leanchecker Fourier107 exited 0. Source blob 3e42e75af13b6eb4623d064d8f572754703d5a07. They use ordinary by decide, not native_decide, no sorry. These finite statements are not an end-to-end formalization of the real linear algebra, geometry, or Cartan theorem. The orbit decomposition, translation invariance and semantic preservation of the elementary row operations are proved here in prose.

The independently written [full integer-polynomial checker](../sims/bv10_full_agent107.py) constructs all first-two antisymmetry equations without Fourier reduction; it also checks the remaining identities below. It finds 125,122,44,44 monomial pivots, with 101 residual rows in the three-active stratum and three free coordinates forced unless all three squares coincide. It does not import A34's implementation. [Fourier cross-check](../sims/bv10_fourier_agent107.py) derives its own pivot sequences, verifies each displayed rank, and explicitly asserts the three residual witnesses. Both passed locally. The first implementation independently confirms the reduction even if the Fourier argument is not used.

## 3. Exceptional strata and final obstruction

One or zero active parameters contradict the comass bound. For two, squared sum 1 and individual magnitudes <=1/sqrt(2) force equal magnitudes. Each maximizing four-plane consists of x and an active line L, so any nonzero gamma coordinate must intersect but not contain L. This is exactly the invariant support test above. Divide beta by its first nonzero scalar to get (1,+/-1,0,0) in the homogeneous D equations. For three equal squares, use the three disjoint missing-direction lines as supports of unit vectors with signs +/-1/sqrt(3). Every active line crosses each missing-direction line once. The evaluation is an integer numerator/9; direct independent enumeration of the eight sign choices of beta and the 512 vector sign assignments gives maxima 7 or 9. Since 2*7^2>81 this violates the bound. There are no omitted zero or equal-magnitude branches.

Let sigma(i,j,k,l)=sum_m [beta(i,j,m) beta(k,l,m)+beta(i,k,m) beta(l,j,m)+beta(i,l,m) beta(j,k,m)]. This is alternating; for balanced beta it lies in the D kernel. Indeed its first term yields the contraction Gram scalar times beta, while the other two combine to tr(J_i J_k J_j), with J_i(p,q)=beta(i,p,q) skew. This trace is alternating by transposition and cyclicity. The independent full polynomial program verifies kernel membership and support in all strata directly too. At 0158 sigma=ab by the line through 01 and 58 sharing point 2; no other summand contributes. Thus gamma=u sigma in each admissible stratum. For the two-active support sigma indeed vanishes at forbidden four-sets, checked in the full program; the homogeneous scaling is harmless.

The final Bianchi contrast can also be audited without elimination. Its three terms of BB^T on 01|58,05|81,08|15 are (ab,0,0). For C_sigma^2 they are respectively
```
ab(c^2+d^2)
2ab c^2 + a^2 b^2
2ab d^2 - a^2 b^2.
```
For the first entry the common complementary pairs are 37,46; for the second 24,26,46; for the third 23,27,37. These follow directly from the line table, and the full checker verifies the exact polynomial contrast. Twice the first minus the second and third is zero for C_sigma^2. The required equality of the three E entries now gives 0=2ab+u^2*0, contradiction since a,b are active. This proves the claimed theorem.

Fixing k-2 orthonormal arguments of a putative k-ary product in dimension k+8, then restricting the remaining two to the ten-dimensional perpendicular complement, preserves bilinearity, both contraction identities and area norm. Orthogonality to the fixed inputs puts the output in the exterior square of that complement. Thus the stated diagonal nonexistence consequence follows. No conclusion about n=11 or the full spectrum follows from this proof.

## Status

One independent mathematical ACCEPT, source MATCH. A bounded negative priority search and precise source scope are recorded; a second review and priority clearance are still needed. Do not increment the verified count or mark the full classification solved. The Fourier reduction is a genuine smaller exact verification route, not a numerical experiment.
