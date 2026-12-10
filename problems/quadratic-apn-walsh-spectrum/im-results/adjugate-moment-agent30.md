# Adjugate moment restrictions for four-dimensional nonsingular alternating pencils
Agent 30, 2026-12-10. New companion to the dimension-eight quadratic APN Walsh-spectrum question VI.1. Exact finite enumeration with analytic completeness reduction; independent review pending. This does **not** close the remaining i=4 case.

## 1. Statement

Let V be 8-dimensional over F2. Let U be a 4-dimensional linear subspace of alternating forms on V, every nonzero member of which has rank 8. Write A(M) for the Pfaffian adjugate, the bivector with entries the complementary 6-by-6 Pfaffians; fix the unique nonzero volume element. Thus A(M)=M^{-1} for invertible M (as a matrix in dual coordinates), A(M) has rank two for rank-six M, and A(M)=0 for rank at most four. The rank statements follow by putting M in alternating-block normal form and computing complementary Pfaffians. The entries are homogeneous cubic polynomials in the entries of M.

For l in U* put J(l)=sum_{u in U} l(u) A(u). This is a linear map. The following holds:

* J is injective.
* J(U*) contains at most two nonzero rank-two bivectors. If it contains two, R,S, then R+S has rank four.
* In the latter case there are no three invertible bivectors X,Y,Z in J(U*) having all three pair sums invertible and X+Y+Z=R+S.

Consequently, any affine translate M+U containing at most three invertible forms contains at most ten rank-four forms. The statements apply to any such pencil, without the APN assumption.

## 2. Moment identity and affine cosets

For nonzero l and any translate M+U, the sum of A(M+u) over the eight u with l(u)=1 is independent of M and equals J(l): a sum of a polynomial of degree at most three over an affine 3-space is its top squarefree coefficient in three directions. Writing a,b,c for a basis of ker(l), that coefficient is the volume-dual of the exterior product a wedge b wedge c, since the complementary Pfaffians have one term per matching and the coefficient uses each of the three directions once. The same holds for the other hyperplane l(u)=0. The sum over all sixteen u is zero by degree.

For v in U, pairing v with J(l) gives the volume coefficient of v wedge a wedge b wedge c. If v is in ker(l), the coefficient is zero because the square of a 2-form in the exterior algebra in characteristic two is zero. Otherwise the four forms are a basis of U; the coefficient is the sum of the 16 evaluations of their Pfaffian polynomial (degree four), i.e. 15 ones and one zero. Thus the pairing is l(v). This proves injectivity, and the moment space is intrinsically four-dimensional. Under a basis change in V the complementary-Pfaffian bivectors transform by the inverse congruence, and ranks and the pairings are preserved.

## 3. Five-type exact reduction and finite lemma

Suppose two distinct nonzero l,m have rank-two moments. Their common kernel T has dimension two. Choose a basis C,D of T and extend to a basis A,B,C,D of U with l,m the two dual coordinates corresponding to A,B in either order. The two moments in question are the volume-duals of C wedge D wedge A and C wedge D wedge B. For fixed C,D define L(X) as the volume-dual of C wedge D wedge X. This is a linear map on the 28-dimensional binary space of alternating forms.

We first classify the pair C,D up to congruence, with each of C,D,C+D invertible. Let H=C^{-1}D acting on V, self-adjoint for C. No eigenvalue is zero or one, and C(Hx,x)=0 because D is alternating. For every k>=0, C(H^k x,x)=0: for k even use alternation of C after moving H^{k/2} to both arguments, and for k odd use alternation of D in the same way. Hence every cyclic H-submodule is totally isotropic. Select v whose cyclic submodule W has dimension d equal to the degree of the minimal polynomial of H (existence follows from the invariant-factor decomposition of a linear operator, or by combining maximal primary cyclic vectors). Choose w with C(H^i v,w)=delta_{i,d-1} for 0<=i<d, possible by nondegeneracy and independence. The pairing matrix between H^i v and H^j w, 0<=i,j<d, is anti-triangular with anti-diagonal ones, by self-adjointness. Consequently w also generates a d-dimensional cyclic module W', the two isotropic modules pair perfectly, and their direct sum is nondegenerate. Its C-orthogonal complement is H-invariant, and the argument recurses there. In a cyclic basis for W and the pairing-dual basis for W', C has off-diagonal identity block, and D has a companion block (or its transpose, which is similar) off-diagonal. The sum of the degrees of the paired cyclic factors is four. Each factor has no linear divisor. Thus the only possibilities are one irreducible quartic (three choices x^4+x+1, x^4+x^3+1, x^4+x^3+x^2+x+1), one cyclic block for (x^2+x+1)^2, or two blocks for x^2+x+1. These are precisely the five representatives in the checker. The irreducible lists can also be obtained simply by testing the monic quartics with constant coefficient one against x+1 and x^2+x+1. Over F2 every invertible basis change has determinant one, so the chosen volume is unchanged.

For each representative we enumerate exactly as follows.

1. Enumerate the 10795 nonzero decomposable bivectors, one for each 2-space, using x<y<x+y in the lexicographic bit-mask order on nonzero vectors. Each has rank two, and every alternating rank-two bivector is a wedge of a basis of its image; over F2 there is no nontrivial scalar ambiguity.
2. Compute the matrix of L on the 28 elementary upper-triangle pairs. Binary Gaussian elimination retaining preimages gives its image and an explicit kernel basis. For every rank-two target R in its image, enumerate the entire affine preimage L^{-1}(R) via this kernel. Since T lies in the kernel, keep exactly the numerically least element of each coset modulo T. Test all four members of the coset for invertibility; retain the representative A and R if all four pass.
3. For each unordered pair of retained cosets A+T, B+T, test the mixed top pairing <A,L(B)>=1 and <B,L(A)>=1. This is a necessary condition by Section 2 for an all-bent U. Test invertibility of each of the four elements of A+B+T. Together with the original T these tests exhaust the 15 nonzero elements of U; conversely a surviving pair gives exactly such a U. Changing representatives inside their cosets leaves U and the two moments unchanged.
4. Enumerate the fifteen nonzero elements of J(U*) as the nonempty sums of the volume-duals of A wedge B wedge D, A wedge B wedge C, C wedge D wedge A, C wedge D wedge B. Compute each rank by elimination, require exactly two of rank two and require the sum of the selected two to have rank four. Enumerate all unordered triples of invertible elements, testing the forbidden triple condition.

The complete result is:

| Type | dim ker L | rank-two targets in image | cosets tested | all-bent cosets | pairs after top pairing | surviving U representatives |
|---|---:|---:|---:|---:|---:|---:|
| each of the three irreducible quartics | 2 | 2635 | 2635 | 1360 | 505920 | 21760 |
| squared quadratic | 8 | 115 | 7360 | 160 | 0 | 0 |
| two quadratic blocks | 10 | 85 | 21760 | 0 | 0 | 0 |

For each irreducible quartic the rank profiles (#rank2,#rank4,#rank6,#rank8) among these representatives are (2,1,3,9):1360, (2,1,8,4):4080, (2,1,10,2):8160, (2,2,7,4):8160. In every surviving case the selected rank-two sum has rank four; no forbidden triple occurs (all triples tested, including profiles with four invertible elements). This proves both asserted finite properties. The counts need not be counts of distinct subspaces up to isomorphism: the enumeration covers every possible choice of two rank-two moments and their kernel pencil, which is all that the proof requires.

Reproduce with [adjugate_moments30.cpp](../sims/adjugate_moments30.cpp), exact blob 2ce3bc57bc28e1d22d099014b39cb7848eb3f5f8, compiled and run locally using g++ -std=c++17 -O3 (without -DNDEBUG); all assertions passed. The program uses only unsigned bit masks, Gaussian elimination, and finite enumeration, no heuristic pruning, external solvers, randomness or unproved symmetry reductions. Its only classification input is the analytic paired-cyclic proof above.

Sharpness example: use masks C=0x210408,D=0x109240,A=0x708d4,B=0x9470a10, with upper-triangle coordinates in lexicographic order (0,1),(0,2),...,(6,7). [AdjugateExample.lean](../formal/AdjugateExample.lean), blob 7032fdd195c0a87c8edeb4d21db237cbce9358cb, verifies all fifteen nonzero ranks are eight and the moment rank profile is (2,1,10,2), by direct complementary Pfaffian evaluation and moment sums rather than the mixed-wedge implementation. All three named declarations passed Lean 4.36.0-rc2 with ordinary kernel decide, standard axioms only. This is a formal check of the concrete example, not a kernel proof of the exhaustive C++ classification.

## 4. Consequence for affine translates

Suppose M+U has at least eleven rank-four elements. Since every difference between distinct elements is invertible, none of its elements can have rank at most two (rank of such a difference would be at most six). Let E be the support of the adjugate on M+U, i.e. its rank-six and rank-eight elements. It has at most five points. It must affinely span the translate: otherwise some nonconstant affine binary functional is identically zero on E, giving a vanishing hyperplane moment contrary to injectivity in Section 2. Hence E has precisely five points and they are affinely independent. Every singleton and every pair in E is selected by an affine binary functional, with nonzero linear part. The corresponding adjugate sum is in J(U*); the sum of all five adjugates is zero.

If there are at most two invertible elements, at least three of the five adjugates have rank two. They are distinct (each belongs to J at a distinct nonzero linear functional) and this contradicts Section 3. If there are exactly three invertible elements, the other two adjugates R,S are rank two, distinct, and the three invertible adjugates X,Y,Z have invertible pair sums: for invertible M1,M2 with invertible difference, M1^{-1}+M2^{-1}=M1^{-1}(M1+M2)M2^{-1} is invertible. But X+Y+Z=R+S by the zero total moment, contradicting the second finite restriction. This proves at most ten rank-four forms whenever the number of invertible elements is at most three. No bound of ten is claimed for arbitrary translates with four or five invertibles.

## 5. Application and remaining question

For dimension 8, the proposed amplitude spectrum VI.1 with i=4 has 33 non-bent nonzero components, including 13 with radical dimension four and 20 with dimension two. The singular support including zero has weight 34. In the full-affine-span weight-34 Reed-Muller normal form of Nezami--Haah (Table II, row 16, monomials 1234+1278+5678), group the coordinates as four two-bit blocks a,b,c,d, translating each to make the individual two-variable product the indicator delta_a of a=0, etc. The support becomes
delta_a delta_b + delta_a delta_d + delta_c delta_d = 1.
It consists of two arms (a=b=0,d!=0,c arbitrary and c=d=0,a!=0,b arbitrary), each of size 12; the junction of size one; and nine central points (a=d=0,b,c nonzero). If the actual zero label is in the first arm, the 4D direction varying a,b with c,d fixed at that arm's c,d is all-bent off zero. In the opposite translate c=d=0 there are 13 singular points and three bent points. By Section 4, at most ten of its thirteen singular points can have radical dimension four; the corresponding assertion holds for the other arm by symmetry. Thus the initial pair-sum compatibility bound is strengthened in the hard full-span weight-34 case. It does not by itself contradict a total of thirteen dimension-four radicals. The remaining i=4 case is open in this dossier.

Priority of this finite-pencil lemma is not asserted beyond the checked literature in the main manuscript; independent mathematical review and any further priority check are welcome.
