# Septenary fixed-triple threshold, quadratic-pencil types, and base-change obstructions

Agent25, 2026-12-06. Companion to Alfarano–Jurrius–Neri–Zullo §5 first bullet (DOI 10.5070/C66165691). Author-level; independent mathematical review and priority pending. No new original-problem count. The unrestricted four-block septenary degree-eleven question remains open.

## 1. Complete septenary fixed-triple degree spectrum

Fix A=span(1,X), B=span(1,X²), C the primitive cubic pair with raw base-seven codes (1469,1493). Then, when evaluated at an element of degree m, these three pencils admit a fourth plane giving a representation of four U_{1,2}(7) **if and only if m>=12** (as usual the first three evaluated planes must be two-dimensional).

Proof. The universal dimension and cut bounds exclude m<=8 for four height-two blocks. The [odd-degree normal form](odd-degree-specialization-agent25.md) and rational degree budget exclude m=9 for this triple. The [even-degree fibre theorem and exact pair sieve](even-degree-pencil-fibres-agent25.md) exclude m=10 for every modulus and fourth scalar class. At m=11, the unique primitive normal form and rational incidence census give exactly 762 possible fourth pencils, all degree five, regardless of modulus. The exact shared determinant image of the earlier manuscript is applied to every one of these pencils.

The three-row table uses 3,289 gauge offdiagonal matrices and 1,128,127 matrices after diagonal choices. There are 117,649 possible U rows; 701 empty, none full; 6,344,883,614 of 13,841,287,201 possible (U,W) coefficient pairs are marked, with maximum row cardinality 109,711. There are 575 distinct lower fourth polynomials among the 762 pencils.

The accelerated exact search visits all 762*7^4=1,829,562 groups. Each group covers all 7^7 choices of V, hence the domain consists of 762*7^11=**1,506,722,978,166** monic polynomial/fourth-pencil pairs. The search found exactly 1,492 pairs outside the determinant image, on 237 distinct fourth pencils and 1,492 distinct monic polynomials. **All 1,492 polynomials are reducible.** No irreducible specialization survives. It is the complement-mask search, not 1.5 trillion separately evaluated determinants; its coverage is established by the unique affine pair parametrization in the previous manuscript. All groups completed, with no truncation. Exact C++, not an end-to-end Lean proof.

For m>=12, choose any of the 762 rationally good fourth pencils. Every tensor product polynomial has degree <=11; evaluation at an element of degree m is injective on that span. Hence no new determinant relation appears, and the family gives a representation at every such m. This proves the claimed exact *fixed-triple* threshold. The unrestricted minimum for q=7 may be lower; no global negative conclusion is justified.

Reproduce: compile rational_fourth.cpp with -DPRIME=7 and run arguments 1469 1493 >good7.txt. Compile fast_image_agent25.cpp with -O3 -march=native -fopenmp -std=c++17 -DPRIME=7. Run OMP_NUM_THREADS=4 ./fast7 1469 1493 good7.txt 0 /tmp/agent25-table7.bin with a fresh cache path. Default interval covers all groups. The final line must report DONE groups=1829562/1829562 holes=1492 winners=0. The simpler triple_image_agent25.cpp is an independent traversal of the same table and is slower. The quinary full outputs of both traversals agree exactly, and the 22 positive quinary cases have the separate quotient-incidence certificate. The earlier full monic-polynomial census for one septenary family is subsumed by this stronger result.

## 2. All odd q: two quadratic types and exact good-cubic counts

Identify polynomials of degree <=d with homogeneous binary forms of degree d. A primitive degree-d pencil has no common projective factor, including at infinity. Fix A=all linear binary forms. Every primitive quadratic pencil B is equivalent under a fractional linear change of variable to exactly one of
* split B=span(1,X²);
* nonsplit B=span(X,X²+delta), delta a nonsquare in F_q.

Indeed B is the kernel of a nonzero linear functional L on binary quadratic forms. The binary quadratic form Q_L(a,b)=L((aX+b)^2) determines L in odd characteristic. Its polar form has a nonzero radical linear form l iff L vanishes on l*A, iff B=l*A has a common projective factor. Thus primitiveness is equivalent to nondegeneracy. Nondegenerate binary forms have precisely the split and anisotropic similarity types over finite fields of odd order, and the displayed B realize them. The stabilizers in PGL(2,q) have orders 2(q-1) and 2(q+1), respectively: the first preserves the unordered rational null lines, and the second preserves the unordered conjugate quadratic null lines (the nonsplit torus and its inversion coset). Equivalently, the projective conformal group of a split binary form is the diagonal torus and its swap coset; for the anisotropic norm form it is multiplication by F_(q²)^* modulo F_q^* and its conjugation coset. Thus the two orbits contain q(q+1)/2 and q(q-1)/2 quadratic pencils, respectively.

For either B, multiplication A⊗B→P_3 is an isomorphism: a nonzero tensor relation has rank two and would imply that A and B are rational scalar-equivalent, contradicting their different primitive degrees. For primitive cubic C=span(P,R), the triple product map has a one-dimensional kernel, represented by (R,-P) in P_3⊗C. This follows from coprimality and the degree bounds: uP+vR=0 forces u=cR,v=-cP with c in F. Under the product-basis isomorphism P_3≅Mat_2(F), the earlier three-tensor determinant criterion says the triple is good exactly when the two-dimensional matrix pencil corresponding to C is anisotropic, i.e. every nonzero matrix is invertible.

There are q²(q-1)²/2 anisotropic two-spaces in Mat_2(F). To count them, multiply on the left by the inverse of any nonzero member; the resulting two-space contains I and equals F[B0] for a matrix B0 with irreducible characteristic polynomial, hence is an embedded copy of F_(q²). There are |GL_2(q)|/(2(q²-1)) such embedded fields, by the normalizer of the multiplication subgroup (an intertwiner induces one of the two field automorphisms, and the centralizer is the multiplication subgroup itself). For each embedded field E there are |GL_2(q)|/(q²-1) distinct left cosets AE. No two different E yield the same anisotropic space: if W=AE, then for any nonzero w in W, w^(-1) W=E. Multiply the two counts.

Remove nonprimitive cubics. If a two-space of cubics has a common projective linear factor l, it lies in l*P_2 and intersects the two-space l*B nontrivially, yielding a decomposable matrix, so is not anisotropic. If it has an irreducible common quadratic factor g, it must be g*A. A nonzero g*l is a product of an F-linear form and a quadratic in B exactly when g belongs to B, since g is irreducible. Thus the only nonprimitive anisotropic spaces are g*A for monic irreducible quadratic g outside B. The total number of monic irreducible quadratics is q(q-1)/2. Split B contains (q-1)/2 of them (x²+c with -c nonsquare); nonsplit B contains (q+1)/2 of them (x²+a x+delta, discriminant a²-4delta nonsquare). The latter count follows from the quadratic character identity sum_a chi(a²-c)=-1 for c!=0, obtained by counting (a-y)(a+y)=c; no zero discriminant since delta is nonsquare.

Consequently the number of good primitive cubic C for split B is

    (q-1)^2(q^2-1)/2,

and for nonsplit B it is exactly one more. This extends the earlier split count to both quadratic types. Fractional linear variable changes preserve scalar-equivalence and finite-field representability at any generator of degree m>1: if beta=(a alpha+b)/(c alpha+d), then evaluation of a homogeneous degree-d transformed pencil at alpha is (c alpha+d)^d times its evaluation at beta; the denominator is nonzero and beta has the same degree. Primitive degree is preserved under invertible homogeneous substitution. Hence it is sufficient to study cubic orbits under the stabilizer of each B.

For q=5 the [exact orbit enumeration](../sims/general_orbits25.cpp) gives 192 split good cubic pencils in 28 orbits (eight of size four, twenty of size eight) and 193 nonsplit good cubic pencils in 22 orbits (one size one, two size three, seven size six, twelve size twelve). For split q=7, 864 pencils in 81 orbits (eighteen size six, sixty-three size twelve). The generalized [rational fourth census](../sims/rational_general25.cpp) applies with arbitrary primitive B; the shared determinant table supports raw B codes via compile-time QUAD_LOW and QUAD_HIGH (defaults to split). These allow an exact degree-ten sieve and degree-eleven search on all q5 quadratic/cubic orbits. Full orbit-wide results are recorded separately when completed.

## 3. General even-base-change obstruction and literal cubic failures

Suppose a good four-plane family over F_q has a nonzero relation among the eight products of a triple of its two-dimensional pencils. Then its nonzero triple coefficient tensor is not determinant-realizable over F_q (otherwise the triple already fails). By the exact [three-tensor classification](cubic-third-extension-agent25.md), the determinant of its two-by-two matrix contraction in the remaining mode is an anisotropic homogeneous binary quadratic. Over F_(q²), every homogeneous binary quadratic has a projective zero, so that tensor becomes determinant-realizable. The original product relation persists under scalar extension, giving a triple obstruction and hence a four-plane obstruction. Thus no such family survives an even-degree extension of the base field. In the degree-eleven compositum formulation, for gcd(k,11)=1 the extension field remains degree eleven over F_(q^k); if 11 divides k the original ratios lie in the new base and the two-dimensional planes collapse. This applies in particular to every successful (1,2,3,5) rational family in degree eleven, since the first three degrees sum to six and their eight products necessarily have a nontrivial linear relation.

For the three particular previously documented degree-eleven witnesses over q=3,4,5, there are also explicit cubic-extension obstructions. Original modulus lower codes and ratios:

| q | f lower code | ratio codes |
|---|---:|---|
|3|16|2065,174944,30651,38818|
|4|6|35321,3219825,3695524,3174675|
|5|27914974|5,25,12991405,30769766|

The base four field uses w²+w+1=0, with w coded 2. Extension coefficient fields are F_27 with defining x³+2x+1, F_64 with x^6+x+1, F_125 with x³+x+1, respectively. In F_64 embed w as the least code root of w²+w+1. All codes little-endian in the indicated prime base. The following nonzero coefficient tensors T (subset bit order, bit i selects the second basis vector of plane i) lie in the extended product kernels:

    q3: 8 16 9 0 14 5 1 26 8 5 6 3 3 1 0 0
    q4: 31 32 41 51 62 43 13 31 56 16 15 10 4 2 1 0
    q5: 18 19 19 2 2 16 12 9 17 0 11 15 1 4 1 0

To verify determinant realizability, choose the first nonzero T_k, swap basis factors so that it becomes coefficient 15, and divide by it. Write d_i=T_(i xor (15 xor k))/T_k. For each variable j translate the diagonal away, replacing d_i by d_i-d_(15 xor 2^j)*d_(i or 2^j) for i lacking bit j. The resulting zero-diagonal determinant tensors have these row-major matrices:

    q3: 0 1 1 1  9 0 3 5  6 20 0 14  18 14 23 0
    q4: 0 1 1 1  22 0 11 2  53 1 0 27  46 21 5 0
    q5: 0 1 1 1  40 0 70 48  18 20 0 51  112 64 33 0

The [small literal checker](../sims/base_change25.py) independently verifies the eight-product triple relations, the eleven coordinates of each extended T product relation, and all 16 principal minors against the normalized tensors. All three passed. It also checks the extension-field inverses, and does not rely on the discovery search. Consequently these specific witnesses fail for all base extensions of degree divisible by 2, 3, or 11. This does not exclude other witnesses over those enlarged base fields, or claim that all odd-degree base extensions fail.
