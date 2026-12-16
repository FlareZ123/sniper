# Rank-six monomial actions: alternating permutation image and signed-orbit obstructions

Agent 52, 2026-12-10, #4330. **Author-level partial theorem, not a solution of Liu Conjecture 1.2.** Independent mathematical reconstruction and scoped novelty remain pending.

## Statement

Let X be a connected simple regular full-Q-polynomial graph in Liu's sense (including the terminal polynomial filtration), with first real eigenspace V1 of dimension six. Suppose a transitive subgroup H of graph automorphisms acts irreducibly and monomially on V1, and its permutation image on the six invariant orthogonal coordinate lines contains A6.

Then Liu's conclusion holds unless the absolute coordinate magnitudes at a point of the evaluation embedding have precisely three distinct values, each occurring twice (type 2+2+2). In this last case, the only unsettled point sets in this theorem are (i) all magnitudes positive with one global even sign parity, or (ii) exactly two zero coordinates with the other two magnitudes positive and distinct, with unrestricted signs. This theorem does not assert these residual point sets admit a full-Q graph.

More particularly, no connected full-Q graph with first eigenspace the six coordinate functions exists on any of the following point sets (up to uniform scaling and coordinate sign change):
- all signed four-subsets or two-subsets of six coordinates, with each nonzero magnitude equal;
- all even-signed permutations of (t,t,1,1,1,1) or (t,t,t,1,1,1), for ANY real t>0, t!=1.

The proof below excludes the latter two continuous families by the degree-two/four filtration alone. It uses no graph-mask census or rationality assumption on t.

## 1. Geometry and sign kernel

Write F_j for the span of coordinate monomials of degree at most j, and V_j=F_j orthogonal to F_(j-1), with the usual inner product summing over vertices. The exact full-Q filtration implies that V_j is an adjacency eigenspace with eigenvalue lambda_j, and distinct j have distinct eigenvalues. The evaluation embedding using an orthonormal basis of V1 is injective by F_d=R^X; transitivity makes it an orbit of a nonzero vector. Conversely an orthogonal symmetry of the point set preserves all F_j and their orthogonal differences, hence commutes with the adjacency operator and is a graph automorphism. A nonzero polynomial of degree j orthogonal to F_(j-1) implies j<=d; this also handles apparent short filtrations.

In the signed permutation model, the sign kernel N is an A6-invariant binary subspace of F2^6. If it contains a nonconstant vector, a suitable 3-cycle changes that vector in exactly two coordinates. Adding it to its translate gives a weight-two vector in N. Transitivity of A6 on pairs gives every weight-two vector, so N contains the even-sign subspace. Otherwise N is zero or the constant-sign line.

The latter two possibilities are incompatible with irreducibility, by an elementary argument also valid in dimension m>=5 with permutation image containing A_m. For each star 3-cycle p_i=(1 2 i), i=3,...,m, choose its unique order-three lift (if the kernel is the constant signs, exactly one of the two opposite lifts has cube identity). Its action fixes all other axes pointwise and has sign factors alpha_i,beta_i,gamma_i on the arrows 1->2, 2->i, i->1, with product +1. For i!=j the product of the two star cycles is a double transposition. The squared lifted product is in N and fixes an axis outside the four moved positions; hence it is identity. On e1 its square has sign alpha_j beta_i gamma_i=alpha_j alpha_i. Thus all alpha_i agree. Change basis signs so that e2's sign is alpha_i and e_i's sign is alpha_i beta_i, leaving e1 unchanged. This conjugates all lifted star cycles to pure permutations, and they generate A_m (for example conjugation produces the 3-cycles on all triples). The preimage of A_m is now the pure A_m times N, preserving the all-ones line. If the permutation image is S_m, an odd lift normalizes this preimage and conjugates its unique order-three lifts to pure 3-cycles. A signed permutation with this property has constant sign vector: conjugating a 3-cycle is unsigned only if its three signs agree. Thus the whole H preserves the all-ones line, contrary to irreducibility. This proves N contains the even signs.

For a magnitude tuple with any repeated value, the A6 orbit of its permutations is the full S6 orbit, since a transposition fixes that tuple. If some coordinate is zero, the even signs can realize every sign pattern on the nonzero coordinates by correcting parity at a zero. Thus in this case all signed permutations of the multiset occur. With no zero and N full, again all signs occur. With N even, the product of all coordinate signs of a signed permutation descends to a character on the permutation image (trivial for A6; either trivial or sign for S6). If this character is sign and the magnitude tuple has a repetition, a transposition fixing the magnitudes realizes both parities in each fiber. Otherwise the point set has a single global parity, which we can take to be even.

For completeness, all-distinct magnitude tuples need no repeated-tuple argument. Their permutation stabilizer is trivial. If P=A6, the total sign character on P is trivial when N is even, so the pure A6 is a subgroup of H (similarly with full signs). The magnitude fibers form an H-invariant partition, and pure A6 acts regularly on these fibers. Its vertex orbits and the fibers are the desired equitable grid. The fibers have more than one vertex since at most one coordinate is zero. For P=S6, the same applies in the split case. If N is even and the total sign character equals permutation parity, the preimage H0 of A6 has two orbits, distinguished by the parity of the unique permutation of the magnitude tuple. A transposition lifted with a sign flip on a fixed axis belongs to H, is an involution, and exchanges these two orbits. Its two-element orbits and the H0-orbits give an equitable grid.

We use two elementary facts here and below. An invariant block partition under a transitive group is equitable; a subgroup orbit partition is equitable. A subgroup acting regularly on a block quotient has orbits meeting every block once. Also, a nonzero balanced +/-1 eigenfunction gives an equitable two-cell partition: the adjacency eigenvalue and constant valency determine both neighbor counts. If an automorphism involution reverses it everywhere, the involution orbits supply the second partition.

For repeated magnitudes, if a value occurs exactly once, its coordinate gives six invariant blocks for the full unsigned permutation symmetry (the global parity or unrestricted sign condition is preserved). A pure 6-cycle acts regularly on them. The fibers are nontrivial since |X|>=7. If all magnitudes are equal, the full/even sign subgroup is abelian regular, and Liu's Theorem 1.3 applies. If all magnitudes are positive and both sign parities occur, the product of coordinate signs transforms under the total sign character of the transitive full signed permutation group. This character space in R^X is one-dimensional (values determined by a base point), so its sign function is an adjacency eigenfunction. Any one-axis sign flip reverses it. If some coordinates vanish and the number k of nonzero coordinates is odd, the sum of all squarefree coordinate monomials of degree k is nonzero and takes precisely two opposite values of equal magnitude. Under full signs each summand has a different sign character absent from F_(k-1), so the sum belongs to V_k. The antipodal involution reverses it.

The only partitions of six into multiplicities with no singleton and not all equal are 4+2, 3+3, and 2+2+2. The odd-support argument covers a zero in 3+3; zero in 4+2 leaves the constant signed support cases below. Positive 4+2/3+3 with a single even parity are covered by Section 3. Thus exactly the claimed type 2+2+2 residual is left.

## 2. Constant signed support: exact witness constraints

For k=2 or 4 let X consist of all six-dimensional vectors with k entries +/-1 and the rest zero. Take base x=(1^k,0^(6-k)). The full signed S6 acts transitively. Its off-diagonal symmetric orbitals are indexed by (h,a), the size of the support intersection and number of agreeing nonzero signs. This is complete because the common support and agreement classes can be permuted independently and signs outside the base support flipped freely. List orbitals lexicographically, excluding the diagonal (k,k).

For s<=k and j<=min(k-s,6-k), use the witness
  f_(s,j)(y) = (product_{i=1..s} y_i) product_{i=1..j}(y_(s+i)^2-y_(k+i)^2).
Its value at x is 1. It belongs to V_(s+2j): by sign symmetry only lower monomials with the same odd coordinate set can have nonzero inner product. On X those lower monomials are the product of the first s coordinates times indicators of at most j-1 additional support coordinates, because y_i^2 is a support indicator. Some of the j disjoint coordinate pairs is missed by that monomial; swapping that pair negates the witness and preserves the monomial, so the inner product vanishes. The witness is nonzero, and hence the indicated grade exists. Therefore sums of f_(s,j) over chosen orbital neighbors of x must agree whenever s+2j agrees.

For k=2 the orbital bits in order (0,0),(1,0),(1,1),(2,0),(2,1) give the degree-two equality -3a+b+c+d=0, where a,b,c,d are all non-antipodal bits. It forces a=b=c=d.

For k=4 the eleven orbitals are (2,0),(2,1),(2,2),(3,0),(3,1),(3,2),(3,3),(4,0),(4,1),(4,2),(4,3). Name their bits a,b,c,d,e,f,g,h,i,j,k (here h is the antipodal bit, and this use of k as a bit is local). Summing the witnesses gives the five equalities

    -4a-4b-4c-d+5e+5f-g+i+2j+k = 0        (grade 2)
    4a-4c+d-7e+7f-g-2i+2k = 0              (grade 3)
    2a+2c-d-3e-3f-g+i+2j+k = 0            (grade 4)
    a+2b+c-d-3e-3f-g+2i+2k = 0             (grade 4)
    -2a+2c+d+5e-5f-g-2i+2k = 0             (grade 5)

These integer coefficients can be calculated directly by enumerating the support and signs of y, as in the exact short replay script. Subtract the grade-five equality from the grade-three one, giving a-c=2(e-f). Bits imply a=c,e=f. The grade-three equality gives d-g=2(i-k), so d=g,i=k. The two grade-four equalities reduce to 2a-d-3e+i+j=0 and a+b-d-3e+2i=0. Subtract the first reduced grade-four equality from the reduced grade-two equality, obtaining 3a+b=4e, so a=b=e. Then 2i=d+e and i+j=d+e force d=e=i=j. All non-antipodal bits coincide.

In both k=2,4, the only possible graphs are empty, antipodal matching, complete minus antipodal matching, and complete. The first two are disconnected. The latter two have at most three distinct eigenvalues, whereas nonzero witnesses of grades 0 through at least 3 already require four distinct eigenvalues. This excludes both signed support orbits, including their full-Q endpoint condition.

## 3. Two positive magnitudes, even signs

Fix r=2 or 3. Points are (B,epsilon), B an r-subset of six positions of magnitude t, the remaining magnitudes 1, and epsilon an even sign vector (negative positions an even-cardinality subset). The orbit has 32*C(6,r) vertices. Every graph with this first-space embedding is invariant under the full even-signed S6 by Section 1.

Fix S={1,2}. On the even sign group the character chi_S(epsilon)=product_{i in S} epsilon_i equals the character of the complement S^c. Functions of this character invariant under permutations preserving S have precisely the three-dimensional form chi_S(epsilon) u_j, j=|B intersect S|=0,1,2. Their weighted inner product, up to 32, has diagonal weights w_j=C(2,j)C(4,r-j). The adjacency operator on this fixed space is a 3x3 integer matrix M, self-adjoint for these weights: its (i,j) entry is the sum of chi_S over neighbors with target intersection j of any positive source having intersection i.

The intersection of F2 with this space is the single line generated by v=(1,t,t^2), the polynomial x_1 x_2. Indeed the only degree<=2 monomial with this sign character is x_1 x_2. It lies in V2. No monomial of degree three has this sign character, since its possible odd subsets would have size 2 or 4 and its total degree would have to be even. In degree four this space contains, in addition to v, the vectors with entries
  t^j (2+j(t^2-1))       and       t^(r-j).
These are the coefficient vectors of x_1 x_2(x_1^2+x_2^2) and the complementary four-coordinate monomial. They are independent with v: after dividing component j by t^j the first two span affine functions of j, and the last is a nonzero constant times t^(-2j), whose second difference is nonzero for t>0, t!=1. Thus F4 fills this three-dimensional fixed space, and the orthogonal complement of v is contained in V4. The fixed space is stable under adjacency; the preceding orthogonal decomposition is valid since the sign projection and permutation averaging preserve every F_j. In particular d>=4.

Put L=lambda_2-lambda_4 !=0. The exact weighted rank-one formula is

    M_ij = lambda_4 delta_ij + c w_j t^(i+j),
    c = L / (w_0+w_1 t^2+w_2 t^4).

Set a=|M_02|, b=|M_12|. These are positive integers and t=b/a!=1. Every diagonal difference has the sign of c. Their absolute values and a third off-diagonal absolute value are

    D0 = w0 a^3/(w2 b^2),
    D1 = w1 a/w2,
    D2 = b^2/a,
    |M01| = w1 a^2/(w2 b).

All are integers: lambda_4 is an integer because the trivial sign sector contains the nonzero witness (1_{1 in B}-1_{r+1 in B})(1_{2 in B}-1_{r+2 in B}) in V4, of value 1 at B={1,...,r}. This is a polynomial in squares and orthogonal to lower degrees by the disjoint-pair swap argument of Section 2; the only additional trivial-character monomials on even signs have all six odd exponents, so none occurs below degree 4. The degree-two version gives integer lambda_2 as well. Hence |L|=D0+D1+D2.

### Literal orbital bounds and congruences

For positive source magnitude subset A and target (B,epsilon), let h=|A intersect B| and n=(n0,n1,n2,n3) count negative signs in the four disjoint cells A intersect B, A\B, B\A, and the complement of A union B. The stabilizer of the positive source permutes inside A and its complement. Thus oriented orbitals are exactly (h,n), and inverse orbitals interchange n1,n2; a symmetric orbital is their unordered pair, represented by the lexicographically smaller n. Exclude the diagonal. For each such orbital add the signed integer contributions to M at the three source intersection types i, and to lambda2-lambda4 using the two just-described support-indicator witnesses. The following table gives, by h, the number of symmetric orbitals, positive coefficient sums for M02,M12,M01 (negative sums are their opposites), and gcds of the relevant congruence coefficients. A zero gcd means all zero. All sums use binary orbital inclusion, not arbitrary integer weights.

| r | h | orbitals | M02 | M12 | M01 | gcd of M00-M22 | gcd of lambda2-lambda4 |
|---|---|---:|---:|---:|---:|---:|---:|
|2|0|10|8|0|8|1|4|
|2|1|12|0|8|16|4|4|
|2|2|7|0|0|0|8|0|
|3|0|6|6|0|0|0|2|
|3|1|12|24|12|36|0|2|
|3|2|14|0|8|24|24|4|
|3|3|7|0|0|0|4|0|

For reproducibility, the table is a finite integer sum over the C(6,r) subsets and 32 even sign vectors per source intersection type. Equivalently for any cell of size c containing s positions of S and with n negatives, its sign contribution is sum_z (-1)^z C(s,z) C(c-s,n-z), with out-of-range binomial coefficients zero. Multiply over the four cells, sum over all target subsets of intersection j, and merge inverse orbitals. This formula or the literal enumeration in the replay yields the table without graph enumeration.

It follows for r=2 that (w0,w1,w2)=(6,8,1), 1<=a,b<=8, |M01|<=24, and 4 divides L. For r=3 that (w0,w1,w2)=(4,12,4), 1<=a<=30, 1<=b<=20, |M01|<=60, and 4 divides M00-M22. Since the diagonal differences have one sign, the latter condition implies D0=D2 modulo 4.

### Exact arithmetic contradiction

For r=2 write a=gq,b=gp with coprime positive p,q. Integrality of D2 gives q|g; integrality of D0 gives p^2|6g. If p=3 then g>=3 and b>=9; if p>=4 then b>=p^3/6>8. Thus p<=2. From q|g and a<=8, q<=2. If p=1,q=2, then |M01|=8gq^2/p>=64, contradiction. Excluding p=q, only p=2,q=1 remains, with g even and b<=8, so g=2 or4. The corresponding diagonal absolute triples are (3,16,8),(6,32,16), with sums 27,54, neither divisible by 4. This excludes r=2.

For r=3 the same coprime parametrization gives q|g and p^2|g, so g is a multiple of p^2 q. Then b>=p^3 q and b<=20 imply p<=2. If p=2 and q>=3, a>=p^2 q^2>=36, contradiction; hence q=1 and g=4 or8. If p=1, q>=2 and |M01|=3g q^2<=60 gives q^3<=20, so q=2, g=2 or4. The four triples are (1,12,16),(2,24,32),(16,12,1),(32,24,2). In each D0-D2 is nonzero modulo 4. This excludes r=3.

No continuous t remains: the rank-one formula itself forced t=b/a, without assuming the first adjacency eigenvalue rational. No positivity or monotonicity of the Q ordering was used, only distinct grades.

## 4. Reproduction and limits

Run [rank_six_signed52.py](../sims/rank_six_signed52.py) with Python 3 (stdlib only). It generates all literal orbital coefficients, checks the five normalized support equations and their binary-mask implication (all four possible masks in each family), the exact signed bounds and congruences for the 29/39 symmetric orbitals, and the complete 2/4 scalar candidate lists. It is not a census of graphs on 480/640 points. Local exact replay PASS.

[RankSixSigned52.lean](../sims/RankSixSigned52.lean) kernel-checks the support-bit implications and both bounded divisibility obstructions with warningAsError=true on Lean 4.36.0-rc2: four named declarations PASS; the two scalar lists are axiom-free, support declarations use only standard propext/Classical.choice/Quot.sound. Geometry, weighted rank-one bridge, and orbital table are analytic/exact-Python, not kernel formalized.

Remaining irreducible monomial rank-six work: type 2+2+2 for the alternating/symmetric permutation image (two positive distinct magnitudes and zeros, or three positive distinct magnitudes with even signs), and proper transitive permutation images in S6. The star-cycle sign-kernel argument is valid in arbitrary dimension >=5 with permutation image containing the alternating group. This is new author-level progress within the unresolved rank-six lane, not a separate original count; source endpoint and external priority remain as in the dossier.
