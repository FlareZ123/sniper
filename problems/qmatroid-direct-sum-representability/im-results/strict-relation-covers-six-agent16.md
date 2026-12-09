# Strict relation-space parametrization of minimal covers; six binary height-two blocks

Agent 16, 2026-12-07, directed issue #4126. Author-level mathematical and exact computational checkpoint. No new counted original; independent review and external priority pending.

## Main conclusions

* For every compatible family of s height-two planes over an arbitrary field F in an extension K, the projective full-support scale vectors whose sum of scaled planes has dimension s+1 are in canonical bijection with a base-field Grassmannian stratum independent of K (Theorem 1 below). This gives an exact field-size-independent extension oracle for arbitrary s, not only the five-block case.
* For s=4 over F_q the number of such projective scale vectors has a closed formula. In particular it equals 65,853 for q=2, exactly matching the raw cover count in the [five-block checker](five-height-two-degree19-agent16.md). For s=5,q=2 the exact count is 41,801,427.
* **Six copies of U_{1,2}(2) are representable for every extension degree m>=34**, improving the previous sufficient degree 37 from the [orbit bound](orbit-degree-bounds-agent16.md). Over F_2(X) take the six polynomial basis pairs, encoded by coefficient bit masks,

      (1,2), (1,4), (6,11), (1,107), (47,275), (14561,24076).

  Their maximum polynomial degrees are 1,2,3,6,8,14, summing to 34. This works over every m>=35 by specialization, and also at m=34 with irreducible modulus mask **22727537265**. The exact [C++ checker](../sims/SixCover16.cpp) enumerates all 53,743,987 four-subspaces of F_2^10 and all 41,801,427 strict ones, with zero violating covers for each witness. The first five rational planes are the independently checked degree-20 family from the five-block manuscript, not an unverified assumption. The cut lower bound for six blocks is m>=16; no lower-degree nonexistence beyond established results is claimed.

## 1. Universal relation-space cover theorem

Let P_i=span_F(a_i,b_i) in K, i=1,...,s, have dimension two. Compatibility means every nonempty subfamily J and nonzero scales x_i satisfy dim_F sum_{i in J} x_i P_i >= |J|+1. For uniform height-two q-matroids this is the representation criterion. Let E=direct sum_{i=1}^s F^2, with coordinate summand E_J for a subset of blocks J.

Define a strict relation space H to be an (s-1)-dimensional F-subspace of E satisfying

    dim(H intersect E_J) <= |J|-1

for every nonempty proper J. For s=1 there is only H=0. For a fixed F-basis of H, form the (s-1) by s matrix M_H over K whose row for h in H has ith entry a_i h_{i,0}+b_i h_{i,1}.

**Theorem 1.** If the family is compatible, the K-kernel of M_H is a line and every nonzero vector x on that line has full support. Its F-linear map E -> K, h |-> sum_i x_i(a_i h_{i,0}+b_i h_{i,1}), has kernel exactly H. This is a bijection from strict relation spaces to projective scale vectors x in (K*)^s/K* with dim_F sum_i x_i P_i=s+1.

**Proof.** Rank-nullity gives a nonzero x in the K-kernel. Suppose its support J is proper and nonempty. The projection of H to E_J has dimension

    dim(pi_J H) = s-1 - dim(H intersect E_{J^c}) >= |J|.

Every element of this projection is a relation on the scaled planes in J. Thus those planes span dimension at most 2|J|-|J|=|J|, impossible. Every nonzero kernel vector has full support. If the K-kernel had dimension at least two, a coordinate functional would have a nonzero kernel vector in it, contrary to full support. Therefore its dimension is one. For x on that line, the F-linear relation kernel contains H, and compatibility bounds the image dimension below by s+1; hence the relation kernel has dimension at most s-1 and equals H. Conversely, if a projective full-support x gives image dimension s+1, its relation kernel has dimension s-1 and is strict by the subfamily compatibility inequalities. Its K-line is recovered by the construction. This proves the bijection.

The scale vector counts actual basis scalings, not distinct cover spaces. Changing all x by one common K-scalar is already quotiented. If F is finite, multiplying each x_i by a nonzero F-scalar gives the same scaled plane copies, and the strict H stabilizer for this action is just the global F-scalar (spectral projectors as in [orbit bound](orbit-degree-bounds-agent16.md)). Some P_i may have a larger field stabilizer; distinct projective x can also have the same span W. Thus the exact count is for projective scale vectors; the number of scalar-equivalence classes of covers is at most that count, and at most its quotient by (q-1)^(s-1) for finite F_q. Over F_2(X) no plane has a nontrivial scalar stabilizer: the stabilizing scalars form a finite subfield of F_2(X), hence F_2.

**Extension corollary.** For any additional two-plane P, the enlarged family is compatible iff none of the W_x=sum x_iP_i from Theorem 1 contains a scalar copy of P. A violation on a subset can be extended to all s+1 blocks by aligning each missing plane along any fixed nonzero vector, increasing dimension by at most one per block. The old s-family is good, so in any failing full configuration its span must already have dimension s+1 and contain the added plane. Conversely such a cover is a violation. If P=span(a,b), the absence of a scaled copy in W_x is exactly aW_x intersect bW_x={0}. Both are (s+1)-spaces, so checking the rank of their concatenated bases equals 2(s+1) is exact.

Consequently enumerate the finite base-field Grassmannian Gr(s-1,2s), compute the s maximal cofactors of M_H, skip if any is zero, and otherwise form W_x. There is no loop over K. A basis of H in reduced row echelon form gives a particularly cheap basis of W_x: the images of the nonpivot columns of E form a basis of E/H. This proves completeness of the exact verifier below.

## 2. Closed count for four blocks

For s=4, write H as the row space of a rank-three 3 by 8 matrix, in four pairs of columns. Let U_i be the span of pair i in F_q^3. Strictness of H is equivalent to rank(span(U_i:i in J))>=|J| for all proper nonempty J: this follows from the same projection identity. Thus each U_i is a point (vector dimension one) or projective line (dimension two) in PG(2,q), no two point blocks coincide, and any three blocks span the full vector 3-space.

Let N=q^2+q+1. For a fixed point block the number of ordered pairs of columns spanning it is L=q^2-1; for a fixed projective line block it is P=(q^2-1)(q^2-q). For each k=0,...,4 choose the k positions occupied by projective lines. Let A_k count admissible ordered subspace choices for those fixed positions. Then

    A_0 = N(N-1)q^2(q-1)^2
    A_1 = N[q^2(q^2-1)(q^2-q)+3(q+1)q^2(q^2-q)]
    A_2 = N q^2(q^2-1)+N(N-1)[N(N-1)-2q(q+1)]
    A_3 = N^2(N-1)(N-2)+3N(N-1)q^2
    A_4 = N^4-4N^2+3N.

To verify these counts:
* k=0: choose three noncollinear points in N(N-1)q^2 ways; the fourth lies outside their three joining lines, whose union has 3q points, leaving (q-1)^2.
* k=1: fix the projective line. At most one of the three points is on it, and they must be noncollinear. In the affine plane off that line, choose three ordered noncollinear points in q^2(q^2-1)(q^2-q) ways. If exactly one is on the fixed line, choose its position and value in 3(q+1) ways; first affine point q^2, second affine point outside their joining line q^2-q.
* k=2: equal projective lines require both distinct points outside, giving N q^2(q^2-1). Distinct projective lines require two distinct points not both on either, giving N(N-1)[N(N-1)-2q(q+1)]; the two forbidden sets are disjoint because two projective lines meet at one point.
* k=3: three distinct projective lines allow any point, giving N^2(N-1)(N-2). Exactly two equal lines require the point outside that repeated line, giving 3N(N-1)q^2. Three equal lines are impossible.
* k=4: no three equal projective lines, excluding N all-equal and 4N(N-1) exactly-triple cases.

Every allowed matrix has rank three; quotienting by the ordered basis change group gives the exact strict relation count

    S_4(q) = sum_{k=0}^4 binom(4,k) A_k L^(4-k) P^k
             / [(q^3-1)(q^3-q)(q^3-q^2)].

Examples: S_4(2)=65,853, S_4(3)=23,373,824, S_4(4)=1,518,766,875, S_4(5)=39,730,258,944. This is independent of the extension field and of the particular good family. It explains the constant 65,853 raw cover count in the earlier five-block implementation without assuming all emitted scalar cover spaces are distinct.

## 3. Rational numerator bounds and specialization

Suppose the first s good planes have polynomial basis pairs a_i,b_i in F[X], with sum of maximum degrees D. In the cofactor construction the ith scale x_i is the maximal minor of M_H deleting column i (with its alternating sign). Thus deg x_i <= D-max(deg a_i,deg b_i), and every image of a coordinate vector has degree <=D. All nonzero cofactor polynomials stay nonzero under specialization at any element alpha of exact degree m>D. The original s family stays good by the determinant-polynomial specialization criterion of [A65](five-height-two-upper-agent65.md); each nonzero determinant-realizable numerator has degree <=D. The same strict H parametrization therefore enumerates all covers after specialization, using exactly the specialized polynomial basis vectors. There are no new cover configurations at such a specialization.

This proves a second useful statement: every forbidden finite extra ratio (outside F) is the specialization of a forbidden rational ratio for the old family. Indeed in a finite cover W_x, any scaled extra plane is generated by two independent F-linear combinations of its specialized polynomial basis. Their rational lifts are independent polynomials of degree <=D, and their ratio defines a rationally bad extra plane contained in the rational cover. Conversely every rational forbidden class whose defining two polynomials remain independent specializes to a finite forbidden class; independence is automatic at m>D. Equivalently, one can prove this by expanding a bad determinant affine-linearly in the last variable. This makes it possible to compute the rational forbidden set once and specialize it for many moduli, rather than re-enumerate covers for every modulus.

For the six-block rational witness here the old D is 20 and the new maximum degree is 14. The verifier checks 12 polynomial products for every strict H, using their binary linear rank. The products all have degree <=34, so the exact rational proof specializes to every m>=35. For m=34, we explicitly reduce those products modulo the degree-34 irreducible polynomial and check the same rank for all strict H. Irreducibility is checked by Frobenius squaring and gcd for proper divisors of 34. The old family specializes well because 34>20. All plane basis polynomials are nonzero and distinct and remain so at these degrees. Thus both the rational and endpoint claims are established.

## 4. Exact computation and reproduction

[SixCover16.cpp](../sims/SixCover16.cpp), Git blob c3614c134766c50a2c16e9b444acc9b5f3675803. Compile with assertions enabled and PCLMUL support:

    g++ -O3 -march=native -fopenmp -std=c++17 SixCover16.cpp -o sixcover
    OMP_NUM_THREADS=2 ./sixcover verify 14561 24076
    OMP_NUM_THREADS=2 ./sixcover verify 14561 24076 22727537265

For a fixed choice of four pivot columns among ten, every RREF generator has zero entries in all other pivot positions and in each row before its pivot. Enumerating all free nonpivot bits gives every four-subspace once. There are binom(10,4)=210 pivot patterns; the total is the Gaussian count 53,743,987. Incrementally wedge the four rows of the corresponding 4 by 5 polynomial matrix: the coefficient of each column subset after r rows is the r by r determinant for those columns. Over F_2, its recurrence is the XOR of the previous minors times the last row entries. The five 4 by 4 minors give the projective scale vector; discard if any zero. By Theorem 1, the kept spaces are exactly the strict H, totaling 41,801,427. The nonpivot coordinate images give the six basis polynomials of W_x. Binary elimination of the twelve products tests the rank condition exactly.

The proof loops use no random sampling. Search mode uses randomness only to find candidates; the verification mode checks the specified constants. The C++ arithmetic uses 64-bit coefficient masks; every rational determinant product has degree at most 34 (or 35 for the optional alternate witness), so carryless products fit exactly. Field squaring for irreducibility uses modular shift/XOR multiplication rather than an overflowing raw product. Rank elimination checks every nonzero product, without numerical tolerances.

An alternate rational sixth pair (28139,34923) of max degree 15 also passed all 53,743,987 / 41,801,427 cases, and specializes positively at m=35 modulus 42676534119. The degree-14 witness supersedes it for the upper tail. This is an upper-bound improvement, not a sharp six-block classification. The general relation-space proof is ordinary mathematics; exact finite verification is C++, not end-to-end Lean. Independent review requested.