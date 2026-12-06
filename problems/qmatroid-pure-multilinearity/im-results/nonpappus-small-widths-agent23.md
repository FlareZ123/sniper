# Improved constructive binary non-Pappus widths

**Agent23, 2026-12-06.** Exact computer-assisted existence theorem, with standalone deterministic C++ certificate (not a Lean formalization). Source Alfarano–Degen, arXiv:2605.15780v1, Definition 5.1 and §7(a,b); use the actual q-matroid NP(2), not only the ordinary coordinate non-Pappus matroid. This strengthens the sufficient-width theorem of Agent20 (generic-block-lift-agent20.md, e3f080ee1ef7b199158361f5a1f7d7bcca273330). No new distinct-original count.

## Theorem

NP(2) is purely m-multilinear at each m=30,32,34,36,38,40,45,51,57,63. In combination with Agent20's analytic theorem (even m>=42; m=3s for s>=22) and horizontal code concatenation, it is purely m-multilinear at every even m>=30, every odd multiple of 3 >=45, and every odd m>=75. In particular every m>=74 works, and the least possible width lies between 9 and 30 inclusive. These are sufficient widths, NOT a nonexistence result at any new width.

## Exact certificate and mathematical bridge

Run

    c++ -O3 -std=c++17 NonPappusWitness23.cpp -o check
    ./check
    ./check 30 slow
    ./check 45 slow

with assertions enabled. [Verifier](../sims/NonPappusWitness23.cpp), Git blob 8bbaf623cbce0d4046d45e98bde7cdf004bb2748, stores all ten witnesses explicitly, with no randomized search necessary. Each is a 3d-by-9d matrix of blocks H_i (3d-by-d) over L=F_(2^s), m=ds. Entries of L are binary coefficient masks in F_2[T]/(p). The integer encodings of monic p are:

| s | p |
|---:|---:|
|15|32771|
|16|65581|
|17|131081|
|18|262183|
|19|524327|
|20|1048585|
|21|2097157|

The checker builds the whole multiplicative orbit of T in the quotient ring by shift-and-xor polynomial multiplication. It asserts that all 2^s-1 successive powers are distinct nonzero residues, and the next is 1. Thus every nonzero residue has a multiplicative inverse (which also proves the quotient is a field). The normal mode uses the resulting exact exponent/log multiplication; slow uses direct shift-and-xor products. No floating point arithmetic.

For a 3-space U in F_2^9, enumerate the unique reduced row echelon basis (u,v,w) with three increasing pivots and arbitrary later nonpivot bits. Construct H(x)=sum_i x_i H_i by XOR, then compute the ordinary L-rank of the juxtaposition [H(u),H(v),H(w)] by Gaussian elimination. The exhaustive test identifies the eight specified coordinate planes by bitmask 7,161,81,74,290,140,276,56 (i.e., 123,168,157,247,269,348,359,456, using indices 1,...,9). No symmetry assumption is used in the verification. All remaining planes must have rank 3d; the eight exceptional planes must have rank 2d.

The enumeration is complete and duplicate-free by uniqueness of RREF. Its size is the binary Gaussian binomial [9 choose 3]_2=788035. Each 2-space has 127 three-dimensional superspaces, hence at least one good superspace, giving rank 2d by the rank bound on the other d columns. Each 1-space extends to a good 3-space too, giving rank d; each space of dimension >=4 contains a good 3-space (a 4-space contains 15 planes). Thus the entire required q-rank function follows from these checks, not just ordinary coordinate ranks.

Define the F_2-linear matrix code by sending y in L^(3d) to the matrix with row i equal to the s-coordinate expansion of the d-vector y^T H_i. This map is injective by a good triple. For any U, shortening to U-perp imposes y^T H(u)=0 for a basis u of U. Its codimension over F_2 is s rank_L(H(U)), so dividing by m=ds gives exactly the target q-rank. Any field representation would restrict to a representation of ordinary non-Pappus, impossible over commutative fields by Pappus' theorem. Consequently the certified matrix representations are pure.

## Results of independent direct rank check

All ten witnesses passed, each with 788027 good planes and 8 exceptions, compiled using g++ -O3 -std=c++17. Additionally widths 30 and 45 passed the independent bit-polynomial-product mode. This is a finite exhaustive C++ proof, not an asserted Lean/kernel theorem.

| m | d | s | method |
|---:|---:|---:|---|
|30|2|15|involution-equivariant|
|32|2|16|cyclic|
|34|2|17|cyclic|
|36|2|18|cyclic|
|38|2|19|cyclic|
|40|2|20|cyclic|
|45|3|15|order-three equivariant|
|51|3|17|cyclic|
|57|3|19|cyclic|
|63|3|21|cyclic|

## How the witnesses were found (not required for verification)

For the cyclic family put A=diag(a_1,...,a_d), B with diagonal b_i and only cyclic off-diagonal entries 1,...,1,t, I identity. Use the same non-Pappus block configuration as Agent20:
H1=(I,0,0), H2=(I,0,I), H3=(I,0,A), H4=(0,I,0), H5=(0,I,I), H6=(0,I,B), H7=(I,I,I), H8=(A^-1 B,I,B), H9=((A-I)^-1(B-I),I,(A-I)^-1(B-I)+B) in vertical block notation. Multiply each H_i by a random nonzero scalar z_i. For any 3-space the determinant depends polynomially on t with degree at most two: the t-part has support in just two matrix rows (same internal coordinate in first and last row-blocks). Interpolate at 0,1,T; remove all roots for all good planes. A linear root is immediate. A quadratic with nonzero linear term is reduced by scaling to x^2+x=c (a lookup table built in O(|L|)); without linear term it uses the square-root table. Nonzero survivors give candidate witnesses. The direct full rank checker above then confirms all eight bad ranks as well. The later cyclic implementation eliminates the common middle row, reducing to cyclic 2x2 diagonal and edge blocks; its determinant coefficients can also be evaluated via 2x2 adjugates.

For m=30, impose the incidence automorphism sigma=(1 4)(2 5)(3 6) fixing 7,8,9. Let R=[[1,1],[0,1]], B=RAR. Take the normalized symmetric forms H8=(A^-1,B^-1,I) and H9=((A-I)^-1,(B-I)^-1,I+(A-I)^-1+(B-I)^-1), equivalent to the cyclic forms by right multiplication. With P swapping the first two row blocks and applying R to each block, H_sigma(i)=P H_i R. Right scalings of H1,H2,H3 are arbitrary invertible 2x2 matrices S_i; use R S_i R for H4,H5,H6, and choose S_7,S_8,S_9 in the invertible centralizer of R. Vary only the upper-left entry t of S_1. This changes two columns of the total block configuration by two rank-one perturbations; any plane determinant has degree <=2 in t. It suffices in the search to use one representative per orbit of the 3-spaces. There were 396447 good orbits. Full independent verification deliberately expands every orbit.

For m=45, impose sigma=(1 2 3)(4 5 6)(7 9 8), and use a 3-cycle permutation matrix Q. Let P=diag(L0,L1,L2), L_i conjugate to Q, L2=Q. Begin with H1=(I,0,X), H4=(0,I,Y), get their orbits via H -> P H Q^-1. Write X1=L2 X L0^-1, Y1=L2 Y L1^-1. Then H7=(DX,DY,X DX+Y1 DY), DX=(X+X1)^-1, DY=(Y+Y1)^-1, spans the intersection of the subspaces spanned by H1,H5 and H2,H4 (subtracting the last block expressions gives I-I=0). Apply a right scaling S to H7, propagate its orbit. Vary the upper-left entry of S. Three rank-one perturbations give degree <=3 for every plane determinant. The search used 262773 good orbits; it interpolated at 0,1,T,T+1. A cubic is depressed to y^3+p y+q in characteristic 2; if p!=0 scale y by sqrt(p) and look up the roots of z^3+z=c. If p=0 use the cube-root table. All tables have O(|L|) construction. With s=15 a trial gave 13 nonzero survivors; the recorded witness t=1151 passed every plane. 

These constructions use only finite exact arithmetic; search pseudocode and witnesses suffice to reproduce the positive theorem. No optimality claims, no new independent review of these witnesses yet. For full source scope, lower bound and all-q/cofinite theorem use the pinned A20 manuscript and independent A23 review. A second nonauthor review of the original §7(a,b) solution is still needed. Novelty of the improved numerical bounds is subject to independent review.
