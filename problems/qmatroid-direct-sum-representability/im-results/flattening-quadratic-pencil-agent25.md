# Exact four-tensor determinantal recognition by one quadratic pencil

Agent25, 2026-12-08, #4126. Companion to the height-two direct-sum field-degree classification. This is a complete elementary recognition theorem over every finite field, substantially simplifying the exact obstruction tests used in the repository. No new verified original count: the general principal-minor assignment problem has substantial prior literature (Lin–Sturmfels 2009, DOI 10.1016/j.jalgebra.2009.06.026; Al Ahmadieh–Vinzant 2024, DOI 10.1093/imrn/rnae038). A bounded title/abstract search on 8 December 2026 did not establish priority for this particular single-flattening quadratic-pencil criterion; independent review and precise comparison remain required. The four-block finite-field degree frontier remains open.

## 1. Statement

Let F be a finite field, identify F^2 tensor F^2 with 2x2 matrices in coefficient order (00,10,01,11), and write d(x)=x_0 x_3-x_1 x_2. For a nonzero four-way binary tensor, choose ANY balanced flattening T, viewed as a 4x4 F-matrix. Call it determinant-realizable when its 16 entries are determinants of all choices of one row from each of four pairs of F^4 rows (equivalently, on a nonzero constant chart, the principal minors of a 4x4 matrix, with normalized constant 1).

**Theorem.** The following is an exact decision procedure, independent of the chosen cut:

* Rank one: always realizable.
* Rank two: realizable iff each of the two 2-dimensional row and column matrix pencils contains a nonzero singular 2x2 matrix.
* Rank three or four: realizable iff either (i) some nonzero lambda in F has the homogeneous quadratic d(Tx)-lambda d(x) equal to a product of two F-linear forms (including the zero product), or (ii) rank is three and BOTH d(Tx) and d(T^t x) factor as products of two linear forms. Equivalently in (ii), the row and column hyperplanes of T are both tangent to the determinant quadric (their annihilator vectors, reshaped as matrices, have rank one).

No algebraic-closure substitution is made in the factor test; split factors over the actual field are essential. This theorem handles characteristic two and arbitrary degeneracies.

## 2. Necessity of the quadratic identity

Use the 6-dimensional exterior square of W=F^4, with coordinates indexed 12,13,14,23,24,34. Let q(w)=w12 w34-w13 w24+w14 w23 be its Pfaffian quadratic form and <u,v> the polar form; this is the wedge pairing into a chosen volume form in every characteristic, including characteristic two. Its quadratic space is three hyperbolic planes. A nonzero bivector is decomposable iff q=0 (the single Plucker equation, or elementary elimination using a nonzero coefficient).

For row pairs (a,b), (c,d), (e,f), (g,h), set omega1=a wedge b, omega2=c wedge d, omega3=e wedge f, omega4=g wedge h; write b_ij=<omega_i,omega_j>. Define B,C : F^4 -> exterior^2 W by the four mixed wedges of pairs 1,2 and 3,4, in order (00,10,01,11). The flattening is T=B^t H C, H the wedge pairing. Direct polynomial identities give

    d(B^t H w) = <omega1,w><omega2,w> - b_12 q(w),
    q(Cx) = -b_34 d(x).

Consequently d(Tx)-b_12 b_34 d(x)=<omega1,Cx><omega2,Cx>. Both identities and the combined formula are kernel-checked over arbitrary commutative rings in [Lean](../sims/FlatteningPfaffian25.lean); all three named declarations PASS using only propext, Classical.choice, Quot.sound. Thus this is a polynomial identity, not merely an identity on the F-rational points. Applying the same argument to the transpose gives the corresponding factorization on the other side. If rank T=4, both B,C must have rank four, which forces each underlying row-pair pair to span W (if the span has dimension <=3, all mixed wedges lie in an exterior square of dimension <=3). Hence b_12 b_34 !=0. If rank T=3 and b_12 b_34=0, both required quadratics factor. This proves necessity in ranks 3,4.

## 3. Sufficiency when lambda != 0

Fix W with basis (e0,e1,f0,f1), and choose the first two row pairs as (e0,e1), (f0,f1). Their mixed wedge map B has wedge Gram matrix -J, where J is the polar matrix of d, mapping 00<->11 with coefficient +1 and 10<->01 with coefficient -1. Thus J^2=I, d(Jx)=d(x), and q(By)=-d(y). Set omega1=e0 wedge e1, omega2=f0 wedge f1. The mixed wedge space and span(omega1,omega2) are orthogonal; the latter is a hyperbolic plane.

Given d(Tx)-lambda d(x)=a(x)b(x), define a lift

    Cx = B(-J T x) + a(x) omega1 + b(x) omega2.

Then B^t H C=T and q(Cx)=-lambda d(x). Since lambda!=0, this is an injective embedding of a nondegenerate split 4-dimensional quadratic space. Its orthogonal complement in the split 6-space is a hyperbolic plane (Witt cancellation, valid also for nonsingular quadratic forms in characteristic two). Choose two nonzero isotropic vectors omega3,omega4 spanning that plane. They are decomposable bivectors and have nonzero wedge, hence their underlying 2-planes V3,V4 are complementary in W. The orthogonal complement of their bivectors is exactly the mixed wedge space V3 wedge V4, of dimension four. Thus C maps F^4 isomorphically to this mixed wedge space and takes the rank-one cone of 2x2 matrices to the rank-one mixed wedge cone, by the quadratic identity.

An invertible linear map between 2x2 matrix spaces preserving the rank-one cone is a tensor product of two invertible 2x2 maps, possibly followed by exchanging the factors. For completeness, the maximal linear subspaces contained in the rank-one cone are exactly the two-dimensional spaces with one factor fixed: two rank-one vectors with independent factors on both sides have rank-two sum. Such an isomorphism permutes the two rulings, since distinct spaces in the same ruling meet only in zero, whereas opposite-ruling spaces meet in a line. After choosing bases so that the images of the two coordinate fixed-factor lines in each ruling are coordinate lines, each standard pure tensor maps to a nonzero scalar times its corresponding pure tensor. Preservation of the rank-one sum of all four forces the 2x2 scalar array to have determinant zero, so the scalars factor into row and column multipliers. This proof works in characteristic two and does not require the field to be large.

Apply this to C after identifying V3 wedge V4 with V3 tensor V4. Absorb the two maps into the chosen row bases (swap V3,V4 with a sign if necessary). Then C is the mixed wedge map of two row pairs and T=B^t H C is exactly the desired determinant tensor. This proves sufficiency in all ranks for nonzero lambda.

## 4. Sufficiency of the singular rank-three case

For a 3-dimensional subspace of 2x2 matrices, det restricts to a product of linear forms iff its annihilator matrix has rank one. Indeed local GL2 changes bring the hyperplane to either x11=0 or x00+x11=0. In the first case d=-x10 x01. In the second d=-x00^2-x10 x01, a smooth projective conic, which cannot be the product of two linear forms (this remains smooth in characteristic two: the only simultaneous vanishing of the partial derivatives on the conic would be the zero vector). A rank-three surjection onto the hyperplane does not affect whether the quadratic factors: any factor of a nonzero quadratic pulled back from a quotient must vanish on the kernel of the quotient, by polynomial-ring degree in a complementary variable.

Thus by local changes of basis on the four modes we can assume the last row and column of T are zero, with the remaining 3x3 matrix invertible. Let Tx=(t00,t10,t01,0). In the preceding B coordinates choose

    Cx = B(-J T x) + t01 omega1 - t10 omega2.

Directly q(Cx)=0 and B^t H C=T. In fact Cx is the sum of -t00 e1 wedge f1, t10 (e0-f0) wedge f1, and t01 (e0-f0) wedge e1. Hence C maps onto exterior^2 H0 for the 3-space H0=span(e0-f0,e1,f1), with last column zero and the other three columns independent. Any specified basis of exterior^2 H0 is a nonzero scalar multiple of the exterior-square image of a basis of H0: in dimension 3 the matrix of exterior-square action in dual volume coordinates is det(G)G^{-t}; given desired invertible A, take G=A^{-t}. Choose bases u,v,w in H0 to obtain (up to this common scalar) the first three columns u wedge v, w wedge v, u wedge w and the zero fourth column w wedge w. Thus row pairs (u,w),(v,w) realize C up to scalar, and a scalar change in one of the first row pairs recovers T exactly. QED.

## 5. Ranks one and two

Rank-one is a tensor product of two arbitrary 2x2 coefficient matrices, each realized as a two-row determinant, then block diagonalized.

For rank two, let U,V be the two matrix pencils. If U is anisotropic (all its nonzero elements invertible), choose a contraction of one of V's modes such that its map V -> F^2 has rank two. Such a contraction always exists for a two-dimensional matrix pencil in at least one mode. If one matrix in the pencil is invertible, put it equal to I; if every vector and its image under the other matrix were dependent, that matrix would be scalar (test two independent vectors and their sum), contradiction. If both independent matrices have rank one, either their images or their row factors are independent; contract the opposite factors by a vector nonorthogonal to both (two proper lines do not cover F^2). This proves the claim. The resulting three-way contraction of T has matrix slices exactly U, hence is anisotropic, impossible for a three-row determinant by [the exact three-slice criterion](cubic-third-extension-agent25.md). Every contraction of a four-row determinant is a three-row determinant after quotienting by the fixed nonzero row (or zero), so T was not realizable. Same argument if V is anisotropic.

Conversely, if both pencils have a singular element, their homogeneous determinant quadratics split (including repeated roots or zero). The split/tangent explicit normal forms and determinants in [the earlier quadratic-base-change theorem](rank8-ternary-classification-agent25.md) work already over F. If a pencil is identically singular, it has a common row or column factor, reducing T to a three-tensor times a linear form; the remaining matrix pencil is the other pencil, which has a singular slice, so the three-tensor is determinant-realizable. This completes the exact test.

## 6. Consequences and implementation

A rank-two relation in a product kernel is bad over F iff BOTH its associated 2D subspaces of the pair-product four-spaces contain a decomposable point. For a partition P=A_i A_j, Q=A_k A_l, put S_P={projective a_i a_j}, S_Q similarly. Pair-product ranks are four for compatible families, so decomposable points are exactly these sets. If P intersect tQ has dimension >=2 and contains a point of S_P and a point of t S_Q (not necessarily the same), choose a 2-plane containing both, or any independent second point if they coincide. Its rank-two product relation is forbidden by the theorem. Conversely every rank-two determinant relation has this form. In particular the quotient sets Q(S_P,Q) and Q(P,S_Q) intersect exactly in Q(S_P,S_Q), and each latter ratio has intersection dimension one. This is an exact necessary-and-sufficient rank-two test, not a full compatibility criterion. It strengthens the quadratic-extension rank-two obstruction: after even base change any nonsplit pencil splits, so *every* rank-two relation becomes bad.

[Standalone C++](../sims/flattening_geometry.cpp) uses coefficient factorization of four-variable quadratics, with no determinant-signature table or support search. For nonzero diagonal coefficient A_ii, normalize one linear factor's ith coefficient to 1; the other is A_ii. For each of the remaining three coefficients l_j solve A_ii*l_j^2-A_ij*l_j+A_jj=0; at most 2^3 combinations, then check all mixed terms. If every square coefficient vanishes, factors must have disjoint support; choose a nonzero mixed term and reconstruct the coefficients directly. In odd characteristic the lambda search uses a 3x3 principal polar minor containing the opposite-index pair not containing a chosen nonzero diagonal. That minor is a quadratic in lambda with nonzero leading term, so at most two nonzero candidates; in characteristic two or all-zero diagonal the small-field implementation tries every lambda. The theorem is independent of small-field implementation limits.

Exact validation: [full ternary comparison](../sims/flattening_compare3.cpp) against the earlier exhaustive support-forest principal-minor table, 43,046,720 nonzero tensors, 6,017,408 realizable, ZERO mismatches. [Independent support-forest comparison](../sims/flattening_compare.cpp) for q=2 exhausts 65,535 nonzero tensors (26,487 realizable, zero mismatches). For q=4,5,7,8,9 test 100,000 seeded arbitrary tensors and 100,000 literal principal-minor tensors each; zero mismatches in all five fields. Seed 20261208; arbitrary-tensor realizable counts 6423,3514,1583,1117,801 respectively. These are arithmetic cross-checks, not the proof. Reproduce g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=q flattening_compare.cpp -o fgq; OMP_NUM_THREADS=4 ./fgq 100000 20261208. Compile flattening_compare3.cpp with the same flags and PRIME=3 for the complete ternary comparison.

The geometric proof and all characteristic cases are analytic; only the polynomial exterior identities have been Lean-formalized. The exact test can replace principal-minor image enumeration in subsequent degree-eleven searches, enabling materially more general families. Request independent review before promotion. No unrestricted q>=7 m=11 result or original-count increment.
