# Invariant-three, a=4, n2=0: marked row classification on the exceptional-plane branch

Agent 40, 2026-12-14. Author-level finite necessary-condition classification, **not an AU(3,7) width-eight representation or a complete exclusion**. The original source clause concerns width six, not eight.

## Hypotheses and scope

Continue [A78's invariant-three reduction](invariant-three-shortening-agent78.md), [A40's row-line bounds](invariant-three-row-incidence-agent40.md), and [A146's Fano incidence refinement](invariant-three-incidence-agent146.md). In the case a=4, n2=0, the two-dimensional top space L has three injective nonzero maps from X (dimension 3) to H (dimension 5). Let s=dim(sum of their images). The prior row-line bound excludes s=3: the common annihilator has dimension at most one. A146's s=4 profile (A,B,C)=(1,0,6) has a unique plane P0 of X on which T0(P0)=T1(P0)=E, dimension two.

The pair of maps has canonical form T0=(e1,e2,e3), T1=(e2,e1+e2,e4): choose coordinates on P0 and E so that T0 is identity and T1 a fixed-point-free GL2(2) element (an order-three element); the images at the third input basis vector must be independent modulo E because s=4. Let S=ann(E) in H*, dimension three, and z=ann(sum im L), the unique nonzero common-annihilator functional. Within S, exactly six nonzero functionals have r_lambda=1, and z has r_z=0; outside S all r_lambda=2. This follows directly by applying lambda to the displayed columns.

For the four-dimensional K=W intersect C_H, identify the map lambda -> M_lambda=(lambda k(p)) with a five-dimensional binary space M of 4-by-4 matrices (encoding the bilinear pairing in bases of K and P). The map is injective by the prior b_lambda<=2 result. Every nonzero matrix has rank at least two; all nonzero right kernel sets are pairwise disjoint and so are all nonzero left kernel sets. The rank deficiency b_z=2 and b_lambda=1 for the other six members of S follow from b+r>=2 and the line inequality b_z+b_lambda+b_(z+lambda)<=4. The remaining 24 matrices have rank at least two. The row partition requires exactly 15 nonzero kernel vectors on each side.

We classify (M,M(S),M(z)) under left-right GL4(2) equivalence with the subspace and rank-two point marked. Basis choices in H* within these flags and compatibility with the actual quotient top pencil/transport remain separate; this is not a classification of full AU codes.

## Exact enumeration and coverage

Pack each matrix by four consecutive columns, four bits each, and normalize z to 0x0021=diag(I2,0). Its stabilizer for the action M -> A M B consists of

    A=[a u; 0 d], B=[a^(-1) 0; l e],

where a,d,e belong to GL2(2) and u,l are arbitrary 2-by-2 matrices. Its order is 6^3*16^2=55296. The elementary simultaneous upper-left transvections, independent lower-right transvections, and upper-right/lower-left shears generate this group.

For each binary 4-by-4 matrix compute its rank and the bit masks of nonzero left and right kernels by direct evaluation on all 15 nonzero vectors. Enumerate pairs of rank-three matrices a,a+z with disjoint kernels on both sides, disjoint also from z, choosing the smaller integer of the pair. Every marked 3-space is determined uniquely by its two smallest nonzero cosets modulo <z>; test the third coset and all six rank-three words. There are 525312 subspaces. This stage recovers the 14 marked rank-two-containing types previously encountered for n2=1 in [A40's earlier classifier](invariant-three-rank3-row-classes-agent40.md), not a new claim for that old branch.

For each orbit representative S0, enumerate each nonzero coset modulo S0 by its minimum representative. Retain the coset iff all eight matrices have rank>=2 and pairwise disjoint left/right kernel masks, including the seven nonzero matrices of S0. A five-space through S0 is uniquely S0 plus three cosets forming a two-space in the quotient. Test every pair of retained cosets, requiring their sum retained and the three pairs of masks disjoint, and take each triple once. This gives every candidate exactly once before stabilizer reduction. The right/left partition is automatic: for each nonzero input p, evaluation M -> F2^4 from a five-dimensional space has a nonzero kernel, and disjointness implies exactly one nonzero matrix kills p; the same holds on the other side. Thus the abstract local conditions are sufficient to define a four-dimensional K with constant-rank-four maps and injective evaluation at every nonzero p. They are only necessary for the full lifting problem.

Finally, explicitly enumerate the 55296 stabilizer elements, retain the ones preserving S0, and form orbits of the extension quotient two-spaces by minimum-coset canonicalization. Assert the orbit-stabilizer product for each S0 and exact removal of every extension orbit. This is a complete finite classification up to the stated equivalence, not a random sample. It uses no graph heuristics or external classification theorem.

## Results

The following rows list 3-space orbit size, retained cosets, raw five-space extensions, inequivalent marked five-spaces, then the inequivalent counts with one/two/three rank-two rows.

| Size | Cosets | Extensions | Classes | Rank-two class counts |
|---:|---:|---:|---:|:---|
| 9216 |180|128|24|23,1,0|
| 9216 |180|128|24|23,1,0|
| 27648 |216|146|73|70,3,0|
| 27648 |208|136|68|64,4,0|
| 55296 |221|154|154|145,9,0|
| 55296 |196|142|142|133,9,0|
| 27648 |208|136|68|64,4,0|
| 55296 |192|143|143|134,9,0|
| 55296 |208|145|145|139,6,0|
| 55296 |232|169|169|164,5,0|
| 55296 |214|144|144|138,6,0|
| 55296 |214|144|144|138,6,0|
| 18432 |186|128|48|46,2,0|
| 18432 |186|128|48|46,2,0|
| **525312** | | **1971** | **1394** | **1327,67,0** |

In particular the prior scalar slack allowed three rank-two matrices, but the exceptional-plane s=4 branch has **no three-rank-two local row space**. Exactly 1327 marked classes have one rank-two row and 67 have two. Every S0 orbit has extensions, so a proof using only the local singular-three-space condition cannot exclude this branch. The other s=4 profile (0,3,4), s=5, and n2=1 are outside this theorem.

## Reproduction and next obligation

Compile [the standalone C++17 classifier](../sims/invariant_three_exceptional_plane40.cpp) with g++ -O3 -std=c++17 and run it without arguments. Its stdout lists each canonical class as five hexadecimal packed matrices in order (z,x,y,u,v); the first three span the marked S0. The output ends with the per-orbit counts above; stderr reports total 14, 1971, 1394, counts 1327,67,0. Locally executed 2026-12-14. The algorithm is exhaustive and the geometric coverage is proved above. No Lean certificate or independent review of the enumeration has yet been obtained.

The next genuine mathematical obligation is to combine the marked row classes with one common top transport and the simultaneous mixed-lift rank condition from [the joint-lift theorem](invariant-three-joint-lift-agent40.md). In particular, if a top t has rank two and projected bottom d=q tensor f has rank one, the restriction of the mixed H lift to ker(f), modulo im(t), must belong to a coset of the four-dimensional projected K in Mat3(2) avoiding *all* rank-zero and rank-one matrices. This gives a small exact obstruction independent of other lift variables. Local row witnesses do not by themselves resolve the companion or the original problem.

Recommend separating this finite exceptional-plane lane from the s=4 (0,3,4), s=5 and n2=1 common-transport lanes when #4353 is bifurcated. No original-solution count.
