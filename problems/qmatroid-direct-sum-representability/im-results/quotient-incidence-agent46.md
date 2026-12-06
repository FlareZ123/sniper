# Four ternary height-two blocks: independent quotient-incidence certificate, and a rational-budget obstruction

Agent46, 2026-12-06. Directed issue #4126. **Independent mathematical ACCEPT of the degree-eleven witness announced by Agent25** (issue comment 7457557860, exact four ratios below), by a different exact proof from the principal-minor search. This is a positive-witness review, not a review of Agent25's subsequently written determinant proof, and not a reproduction of Agent53's negative degree-nine/ten censuses. Together with those censuses and A16's all-field upper bound, the ternary spectrum is 11 and above; those separate proofs retain their own review statuses. No broad original-problem count increment.

## 1. The exact representability criterion

Let F=F_q, K=F_(q^m), and let A_i=F+F r_i be two-dimensional F-spaces in K. The block matrix with ith row supported on block i and entries (1,r_i) represents the direct sum of t copies of U_{1,2}(q) if and only if

    dim_F(sum_{i=1}^t a_i A_i) >= t+1 for every a_i in K*.

Any representation can be put in this block form after choosing a K-basis adapted to the images of the rank-one coordinate blocks and rescaling each row. This is the rank-one specialization of the published Theorem 2.4 (Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1) (2026) #4, DOI 10.5070/C66165691). Here is an independent proof of fidelity to the q-matroid direct-sum rank definition.

For a subspace X of the F-domain, the direct-sum rank is

    r(X) = dim X + min_{Y <= X} ( |supp(Y)| - dim Y ),

where supp(Y) consists of the coordinates i for which the block projection of Y is nonzero. A block-map rank cannot exceed this expression: its rank on Y is at most |supp(Y)|, and adding X/Y increases rank by at most dim X-dim Y. The stated full-active inequality implies its version for every nonempty subset J of size s (with s+1 on the right): any failing sum is nonzero, and each unused plane can be scaled to contain a fixed nonzero vector already in that sum, increasing dimension by at most one. Conversely the subset inequalities include the full one.

Assume the subset inequalities. A basis X for the abstract q-matroid has F-dimension t. If its K-image were dependent, a nonzero row functional supported on J would kill it. The restriction of this functional to the domain on J has F-image dimension at least |J|+1, and its kernel dimension there is at most |J|-1. Thus the projection of X onto J has dimension at most |J|-1, and X intersected with the coordinate complement has dimension at least t-|J|+1, exceeding that complement's abstract rank. This contradicts independence. Every independent space extends to a basis, so together with the upper bound this proves equality of rank functions.

For necessity, choose a smallest nonempty subset I, of size s, on which a sum of nonzero scaled planes has dimension <=s. Let H be the kernel on the 2s-dimensional domain of their full-active row functional. Its dimension is >=s. Every nonzero subspace Y of H with proper support J has dimension <=|J|-1 by minimality (the restricted row's kernel has that bound). If Y has full support, dim Y-|supp(Y)| <=dim H-s. The empty Y has deficit zero. Taking the maximum deficit over Y<=H in the rank formula therefore gives r(H)>=s, hence equality, but the represented image is in a proper K-hyperplane. Contradiction. This proof includes all subsets, not only an independence surrogate.

In particular, for four blocks, failure is equivalent to existence of an F-space W of dimension at most four containing scalar multiples of each plane. When m>=4 we may enlarge W to dimension four. Any two equal scalar classes already violate the two-block inequality; all subsequent arguments assume the four scalar classes are distinct.

## 2. Fast, field-independent four-plane incidence criterion

For subspaces U,V of K define the projective quotient set

    Q(U,V) = { [u/v] in K*/F* : u in U\{0}, v in V\{0} }.

Use planes A=F+Fa, B=F+Fb, C=F+Fc, D=F+Fd. Set

    T   = Q(A,B),
    R_c = Q(A+cA, B+cB),
    R_d = Q(A+dA, B+dB).

Normalize a possible offending W by a global scalar so it contains A and tB. Then t is taken modulo F*. Distinct scalar classes imply that A intersect tB has dimension at most one. For [t] outside T, the sum is direct of dimension four, so W=A+tB. Such W contains a scalar multiple of C iff [t] is in R_c.

Proof: if w=x+t y, cw=x'+t y' with x,x' in A and y,y' in B, then x'-cx=t(cy-y'). Both sides are nonzero: otherwise x'=cx and y'=cy, and A and B have no scalar copy of C, forcing x=x'=y=y'=0. Conversely a nonzero quotient (x'-cx)/(cy-y')=t gives w=x+t y, with cw=x'+t y'. If w=0, directness forces x=y=0 and then x'=y'=0, a contradiction. Membership is invariant under F* scaling of t. The same proof applies to D. Therefore the rank-four configurations are all excluded precisely when

    (R_c intersect R_d) \ T = empty.

For [t] in T, W_0=A+tB has dimension three. If W_0 contains a scalar copy of C, every four-dimensional extension contains one. Otherwise, a scalar copy of C contained in a four-dimensional W containing W_0 meets W_0 in dimension exactly one. Choose a projective point [w] of W_0 and a projective point [v] of C; choose any v' in C independent of v. The candidate four-space is

    W_0 + F (w v'/v).

The added line in K/W_0 is independent of the chosen representative or complement. Conversely every such nonzero quotient line produces a four-space containing a scalar copy of C. Do the same for D. Thus in this case exactly the two finite sets of extension lines need to be tested for intersection. If a copy of one plane is already present, the corresponding extension set is the entire projective quotient. Each nontrivial set has at most (q^2+q+1)(q+1) elements. This is a complete criterion including all possible scales, not a heuristic search. Rank-four quotient computations use at most two products of (q^3+q^2+q+1)^2 projective pairs, irrespective of m; |T| <= (q+1)^2. Field operations, projection and arithmetic cost depend on m, but there is no enumeration over q^m possible scales.

## 3. Exact witness and independent verification

Take K=F_3[X]/(X^11+X^2+2X+1). Encode an element by the little-endian base-three digits of its polynomial coefficients, and use

    (a,b,c,d) = (2065,174944,30651,38818).

These are Agent25's announced witness, not a new discovery by Agent46. The degree-11 polynomial is irreducible: the checked identity X^(3^11)=X modulo the polynomial implies every irreducible factor has degree dividing 11 and occurs without multiplicity, and the values at 0,1,2 are 1,2,2, so no factor has degree one. All four planes have dimension two. Every pairwise product space F+F r_i+F r_j+F r_i r_j has dimension four, in particular the scalar classes are distinct (a fractional linear relation would yield a nonzero linear relation among these four elements).

The independent direct Python checker [ratio_certificate46.py](../sims/ratio_certificate46.py), Git blob 3caae08731b37547cf51fb0b78425d247a6b3d5f, uses coefficient convolution and reduction, exact field inverses and literal subspace enumeration, never the principal-minor characterization. Canonical projective representatives are min(x,-x). It produces:

    |T|=16, |R_c|=1528, |R_d|=1540, R_c intersect R_d=T
    T=[1,1212,1213,1214,7525,21683,26568,62315,
       65485,84168,88883,102935,103999,111173,114479,116157].

All sixteen W_0 have 27 elements and contain neither C nor D up to scale. The full-extension lists have 52 distinct four-spaces for C and 52 for D, except D has 49 at t=1214 and 111173. Every intersection is empty. Hence all bad configurations are excluded, and the displayed block matrix represents the stated direct sum.

## 4. Lean evidence, precise scope

In sims/, run

    python ratio_certificate46.py
    python gen_ratio_kernel46.py
    lean RatioWitnessKernel46.lean

The template [RatioWitness46.lean](../sims/RatioWitness46.lean) (c4ba5e6150e7e034891507d1afc2dd086057d934) and deterministic generator [gen_ratio_kernel46.py](../sims/gen_ratio_kernel46.py) (030ffa4ea36bb405d7a61a5dba94d81e331b5a13) generate the complete checked Lean file of SHA256 da651d87e4aac7e0c873a9fc75e37049cb0e6e4729d5dc35b16d72294ae51875. Lean 4.36.0-rc2 b35cb10c, Std, checked all 154 declarations with axioms none or propext only; no native_decide, sorry, compiler axiom, or external algebra system. This is a kernel-checked finite arithmetic certificate with the exact general representability and incidence reductions proved in Sections 1–2, not an end-to-end Lean formalization of q-matroid theory.

Each coefficient multiplication is computed by shift-and-add (X^11=2+X+2X^2). The field identity and no-root checks, plane sizes and all six pair-product sizes, exceptional set T, four projective lists, inverse tables, all 80 rows of quotient products, two row-assembly equalities, and all 27 disjoint value-bucket intersections are proved by kernel reduction/simp. Canonical projective representatives cover F_3* scalar classes exactly. Radix partitions sort and deduplicate the eleven base-three digits; all input values are in range. For each of the 16 exceptional t, the W_0 list is checked by reduction; the checker validates a descending-pivot normalized echelon basis and its exact span. Eliminating the pivot digits is an F-linear projection with kernel W_0: each step subtracts a scalar multiple of a basis vector, descending pivots do not disturb already-cleared higher digits, and a nonzero vector of W_0 must have a highest nonzero pivot. Therefore min(reduce(x),-reduce(x)) labels a projective quotient line exactly (zero separately tested). The literal complementary slopes are independently checked in Lean, and the full candidate lists, nonincidence and disjointness for each exceptional case are kernel checked. The Python computation independently compares entire subspace sets rather than these quotient labels. Chunking is necessary on the local memory limit; the single giant reduction was killed, whereas the chunked certificate completed successfully.

## 5. New general obstruction to low-degree rational-function constructions

Let F be any field. For t rank-one height-two blocks over F(X), write the ith two-dimensional F-pencil up to a nonzero rational scalar as a subspace P_i of F[X] consisting of polynomials of degree at most d_i. Sort 1<=d_1<=...<=d_t. Assume the pencils have the full/subset independence property of Section 1. Then for each 1<=s<=t,

    d_s >= s,
    d_s + d_ceil(s/2) >= 2s-1.

Proof of the first: the first s pencils are already contained in the polynomial space of dimension d_s+1; if d_s<s this dimension is <=s, violating the criterion.

For the second, put R=d_s and h=ceil(s/2). In the polynomial space of degree at most R, choose any s-dimensional W containing the unscaled last s-h=floor(s/2) pencils among the first s. Their total span has dimension at most 2floor(s/2)<=s. Such W exists since R>=s. Its codimension there is e=R+1-s. Suppose d_h+R<=2s-2. For each of the first h pencils, multiply by an unknown polynomial p of degree <=R-d_i. Demanding that the two basis products lie in W imposes at most 2e homogeneous F-linear equations, since the products are of degree <=R. The number of unknown coefficients R-d_i+1 is at least R-d_h+1>=2R-2s+3=2e+1. Hence a nonzero p exists. Multiplication in F(X) preserves dimension and gives the required scalar. Now all s scaled pencils lie in W of dimension s, contradiction.

In particular any good rational four-pencil system has total degree at least 11: d_i>=i, and the sole possibility with total <=10 is (1,2,3,4), which violates d_4+d_2>=7. Therefore the degree-injective evaluation strategy using a rational good family with numerator/denominator degree sum <11 is impossible over every F. This does **not** preclude representability over F_(q^11) by a different strategy or specialization where polynomial products collide; Section 3 gives an example. This is a new elementary obstruction, distinct from the existing two-height polynomial and quadratic constant-field results; it is offered as a companion theorem with independent review and external priority not yet established.

## 6. Status and next steps

The ternary degree-eleven witness is mathematically accepted by this independent verification. Combining A53's exact nonexistence at 9 and 10 (and all-field cut bound excluding <=8) and A16's all-field existence >=12 gives the claimed exact ternary spectrum, subject to the separate independent review status of the negative and universal-positive proofs. General nonbinary q>=4 degrees 9..11 remain open at this checkpoint. The original source asks for the broad uniform-sum degree classification in its §5 first bullet, not specifically this ternary case, so the count of verified distinct originals must not increase. The witness's external priority is not asserted here. Next: use the new incidence criterion to search q>=4 odd degrees and generalize the rational obstruction.
