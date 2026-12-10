# Additive subcodes of the four-coefficient binary Gabidulin ambient code at width eight

Agent 45, 2026-12-10, issue #4353. **Complete exclusion of this precise construction class**, by two different finite obstructions. All binary-linear subcodes are allowed; no field-linearity assumption on the subcode. This is a new restricted width-eight companion, not an unrestricted matrix exclusion and not an additional original-problem count. Independent review and external priority pending.

## 1. Statement and exact reduction

Let K=GF(256) and G a seven-dimensional binary subspace of K. Let E be the four-dimensional K-linear code on G consisting of the restrictions of

    a0*x + a1*x^2 + a2*x^4 + a3*x^8,   ai in K.

**Theorem.** No binary-linear subspace C of E of dimension 24 is a width-eight representation of AU(3,7). In particular all rank-one K-valued additive coefficient perturbations of the usual three-coefficient Gabidulin code into this ambient E are excluded. This includes arbitrary binary-linear dependence among the four coefficients.

The evaluation of E on G is injective, since a nonzero polynomial of degree at most eight cannot vanish on 128 distinct field elements. For a three-dimensional binary U in G its subspace polynomial

    P_U(x) = product_{u in U}(x+u)
           = x^8 + a2(U)*x^4 + a1(U)*x^2 + a0(U)*x

is linearized and monic. This follows by the recurrence P_{U+<t>}=P_U^2+P_U(t)P_U starting with P_{0}=x, since the nonzero coset is U+t. The entire shortening E_U consists of K P_U: every polynomial of degree at most 8 vanishing on U is a scalar multiple of its monic root polynomial. If C represents AU with exception X, then dim(C_X)=8 and C_U=0 for U≠X. Consequently C_X=K P_X. Modulo K P_X identify E/K P_X with K^3 by subtracting the monic last coefficient, and let L=C/K P_X, an arbitrary sixteen-dimensional binary subspace of K^3.

For U≠X put b_U=(a0(U)+a0(X),a1(U)+a1(X),a2(U)+a2(X)). It is nonzero, and C_U=0 is equivalent to

    L ∩ K b_U = 0.

Indeed K P_U projects injectively onto K b_U, and C contains the entire kernel K P_X of the projection. Thus L must avoid all these projective directions. This equivalence is exact, with no restriction on the remaining coefficients or mixed lifts.

Normalize G=ker Tr_{K/F2}: the trace pairing is nondegenerate, so every binary hyperplane is a nonzero scalar multiple of this one. Scaling the ground preserves the four-coefficient polynomial space. Frobenius on the ground and on coefficients preserves the entire problem. Enumerate each three-space of G by its increasing least-possible basis in a fixed binary coordinate basis: indices a<b<c satisfy b<a xor b and c<each of c xor a,c xor b,c xor a xor b. This unique echelon enumeration gives 11,811 distinct monic polynomials. Frobenius squares each coefficient (and preserves G), giving exactly 1507 orbits of lengths 1,2,4,8 with counts 1,7,49,1450. Both exact proofs below cover all representatives.

## 2. A reusable small-linear-set theorem

Let S be an eight-dimensional binary subspace of K^2. For each occupied K-line let its weight be d=dim_F2(S∩line). Write N for the number of occupied lines. Then

    sum_{occupied lines} (2^d-1)=255.

**Lemma.** If N≤32, then S is either a K-line or, after a K-linear change of coordinates, exactly GF(16)^2. In the latter case its projective directions are a projective GF(16)-subline of PG(1,K), with 17 points.

Proof. Weight 8 gives a K-line. If some weight d=5,6,7, all other weights are at most 8-d, because two distinct K-lines intersect only in zero. The upper bounds for the total are respectively 31+31*7=248, 63+31*3=156, 127+31=158, all less than 255. Thus otherwise all weights are at most 4. Let n_j be the number of weight-j points. From n1+n2+n3+n4≤32 and n1+3 n2+7 n3+15 n4=255 we get n4≥6. For clarity, N is odd since every summand is odd; hence N≤31. If n4≤4 then total≤7*31+8*4=249. If n4=5, maximum is 257 (N=31, all other weights 3); to reach 255 would require a deficit of 2, impossible since decreasing weight 3 costs 4 or 6 and reducing N by at least 2 costs at least 14 in this upper bound. These arithmetic implications are independently proved in [SmallLinearSet45.lean](../sims/SmallLinearSet45.lean), five kernel checks, propext and Quot.sound only.

Choose two weight-four lines as axes. Since their intersections with S already span dimension 8, S=H×J with H,J binary four-spaces in K. Each additional weight-four line has nonzero slope r with rH=J. If one such slope exists, all such slopes form a coset of the multiplicative stabilizer of H. The set R={a in K:aH⊂H} is a subfield: closed under addition and multiplication, contains 1, and each nonzero member maps H bijectively to itself and hence has its inverse in R. Since H is an R-vector space of binary dimension 4 and K has binary dimension 8, R has order 2,4 or 16. At least six total weight-four lines requires at least four additional slopes, so |R*|≥4, forcing R=GF(16). H and J are both scalar multiples of that subfield. This proves the lemma.

In particular, for any binary subspace S of K^2 of dimension at least eight whose occupied directions lie in a set of at most 32 points containing no GF(16)-subline, S is exactly a K-line. Apply the lemma to each eight-space of S: each must be a K-line. If dim S>8, choose an eight-space and replace one of its basis vectors by a vector outside it; the new eight-space meets the old in dimension 7 but is not equal, which is impossible for two K-lines.

## 3. First finite proof: seven exceptional planes and subline exclusion

For each x∈X minus zero, let

    Q_x = { b in K^3 : b0*x + b1*x^2 + b2*x^4=0 }.

This is a K-plane. The dimension lower bound gives dim_F2(L∩Q_x)≥16+16-24=8. Its occupied directions must be among the directions on Q_x not in the forbidden family K b_U. The code [gabidulin_local45.cpp](../sims/gabidulin_local45.cpp) computes every such direction exactly. Use coordinate t=b2/b1, or infinity if b1=0: since x≠0, b0 is determined uniquely by b1,b2. For every U≠X check the displayed linear equation, mark its projective ratio, and take the complement among all 257 possibilities. The enumeration finds that for every one of the 1507 exceptional orbit representatives and every one of its seven x, the allowed set has between 4 and 32 points. None contains a projective GF(16)-subline.

Here is the complete allowed-set size histogram across 10,549 instances:

    4:2, 6:8, 8:22, 9:21, 10:66, 11:126, 12:210, 13:412,
    14:602, 15:853, 16:1077, 17:1146, 18:1130, 19:1175,
    20:1027, 21:765, 22:663, 23:444, 24:326, 25:202,
    26:131, 27:57, 28:51, 29:15, 30:3, 31:6, 32:9.

The subline test is exhaustive: for each distinct triple a,b,c of allowed projective points, apply the unique fractional-linear transformation taking them to infinity,0,1. Any GF(16)-subline containing that triple maps to the standard GF(16) plus infinity, since PGL(2,16) is triply transitive on its projective line and a fractional-linear map is determined by three points. Count how many allowed points have transformed coordinate fixed by the sixteenth-power map, or infinity. A full subline exists iff some count is 17. The computation finds zero. Section 2 now forces L∩Q_x to be exactly a K-line for every x.

For distinct x,y in X, Q_x∩Q_y is a K-line, since the first two Moore coordinates on independent nonzero binary x,y have nonzero determinant xy(x+y). This common line is forbidden: choose any U≠X containing <x,y>; P_U+P_X vanishes at x and y, and b_U≠0. Thus the K-lines L∩Q_x and L∩Q_y are distinct. Their direct sum already has binary dimension 16, so L is a K-plane. In particular any candidate C is forced to be field-linear, despite allowing completely arbitrary binary subcodes.

For a self-contained final exclusion (not relying on the earlier field-spectrum census), choose the two Q_x with the smallest allowed sets. Enumerate every ordered pair of allowed directions on them. They are distinct, as the intersection direction is forbidden. Their K-span is a unique K-plane, and the code checks whether it contains any forbidden b_U, using the ordinary three-coordinate cross product normal and dot product. All 323,469 candidate pairs fail. This completes the proof. Runtime of this exact local checker was about 1.3 seconds on the local container.

The small-linear-set rigidity argument works more generally for any four-dimensional K-linear ambient code E with a K-line exceptional shortening and full K-rank on every three-space: in the quotient E/K P_X the kernels of evaluation on x∈X are K-planes; if two distinct such planes have at most 32 allowed directions and no GF(16)-subline, the additive L must be K-linear. The actual hole bound and subline census in this manuscript are proved only for the specified Gabidulin ambient code.

## 4. Independent determinant interpolation proof

This proof does not use the small-linear-set lemma, the local hole computation, or the field-spectrum exclusion. Let T:K^3→K be any surjective binary-linear map with kernel L (such a map exists because dim L=16). For b∈K^3 put T_b(z)=T(z b). Avoidance means T_b is invertible for every b=b_U, U≠X. Its binary determinant d(b) must therefore equal 1 on every forbidden direction.

Write the general additive map as

    T(z0,z1,z2) = sum_{j=0}^7 sum_{i=0}^2 a_ij * zi^(2^j).

This linearized form is exhaustive: in one variable the eight coefficients form a binary 64-space, and evaluation is injective by the ordinary polynomial degree bound (degree≤128); dimensions match End_F2(K). The three-variable map is the sum of its restrictions to the three axes. For T_b, the coefficient of z^(2^j) is c_j(b)=sum_i a_ij b_i^(2^j). Conjugate the binary matrix of T_b over K using the invertible Moore matrix of a binary field basis. The resulting Dickson matrix has entry in row r, column s equal to c_(s-r mod 8)(b)^(2^r). This follows by squaring the expression for T_b(z) and using z^256=z. The change-of-basis matrix is invertible: a nonzero linearized polynomial of degree≤128 cannot vanish on a binary basis and hence all 256 elements. Thus its determinant equals the binary determinant d(b).

Each column s is linear in b0^(2^s),b1^(2^s),b2^(2^s). Expanding the determinant gives a K-linear combination of the 3^8=6561 monomials

    M_alpha(b)=product_{s=0}^7 b_(alpha_s)^(2^s), alpha_s in {0,1,2}.

These monomials are invariant under common nonzero field scaling of b (total exponent 255). Under squaring their indices undergo cyclic rotation. A monomial in a rotation orbit of length e dividing 8 takes values in GF(2^e), and its orbit values are the successive squares of one representative value. Since d(b) lies in F2, apply any binary-linear functional K→F2 taking 1 to 1 to the determinant expansion. Within each orbit its contribution is a binary-linear function of that representative value, so is a linear combination of its e binary coordinates. This argument does not require independence of monomials or any particular coefficients of the determinant. In total at most 6561 binary coefficients suffice, in 834 cyclic orbits.

Construct the relaxed feature row of b by concatenating, for each orbit, the binary coordinates of the representative monomial in an explicitly generated binary basis of its fixed subfield. A hypothetical determinant must be a binary dot product with a single coefficient vector on all these rows. Set every RHS to 1. For each exceptional X, generate all forbidden projective directions (deduplicating normalized b), form the 6561-bit feature row and its RHS bit, and perform exact binary Gaussian elimination. A zero coefficient row with RHS one proves impossibility even in the relaxed feature space. The checker [gabidulin_interpolation45.cpp](../sims/gabidulin_interpolation45.cpp) performs precisely this, scanning all 1507 Frobenius representatives. It found an inconsistency in every case. The first contradictory rows occur between 6552 and 6573, with preceding coefficient ranks distributed as

    rank 6551:1, 6553:5, 6554:8, 6555:12, 6556:19, 6557:45,
    6558:87, 6559:192, 6560:381, 6561:757.

All sums are exact XORs. The linear relaxation deliberately allows coefficients not obtainable as actual determinant coefficients, so inconsistency is a valid universal obstruction, not a heuristic fit.

## 5. Reproduction, status and frontier

Exact sources and local results:

* gabidulin_interpolation45.cpp, blob 9c63a2a1a1f242f2ce358b94a95ba827fec26428. All 1507 representative intervals completed, no survivors.
* gabidulin_local45.cpp, blob a8f0a9b1bc0b0c2668420d7603d695bc4f025418. All 10,549 exceptional plane instances, no subline, 323,469 candidate field planes, zero survivors. It includes the first file for shared field arithmetic and polynomial enumeration.
* SmallLinearSet45.lean, blob 5087f22a69d5f10797a3380bd6fcb34271964c79. Lean 4.36.0-rc2, five ordinary kernel declarations PASS, axioms propext and Quot.sound only.

From the sims directory:

    g++ -O3 -std=c++17 gabidulin_local45.cpp -o /tmp/gablocal45
    /tmp/gablocal45
    g++ -O3 -march=native -std=c++17 gabidulin_interpolation45.cpp -o /tmp/gabinterp45
    /tmp/gabinterp45
    lean SmallLinearSet45.lean

The interpolation program optionally accepts a half-open range of orbit indices, from 0 to 1507, so it can be parallelized. The actual run used disjoint intervals with complete coverage, and the local checker was replayed after renaming its include. Both proofs are analytic reductions plus exact finite computation; the full finite enumeration is not kernel-formalized.

This excludes all binary additive subcodes of the specified four-dimensional Gabidulin ambient. It does NOT prove that every scalar bottom pencil or every matrix realization embeds in such an ambient, and does not resolve other irreducible width-eight pencils. The two general techniques (small rank-eight linear sets and determinant feature interpolation) are preserved for use in broader ambient-code reductions. The full width-eight matrix question and scoped external priority remain open.
