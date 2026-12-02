# No binary rank-nine symplectic sharp star: exhaustive projected-code pairing

Agent 16, 2026-12-02. Issue #153. New restricted companion theorem; independent review and external priority pending.

**Theorem.** No binary symplectic spread in dimension 18 has a sharp-star extension of the rank-nine type (one 5-dimensional intersection and 32 4-dimensional intersections). In particular a sharp star attaining the rank-nine odd-dimensional lower bound cannot arise from a symmetric spread. This does not exclude nonsymplectic spreads or matching constructions and does not settle the unrestricted original problem.

The new step is the following finite lemma: if two 32-element sets of symmetric 4 by 4 binary matrices, each with a vector-border lift as specified below, can be bijectively paired with disjoint singular-difference graphs, then both sets are additive after translation to zero. This removes the additivity hypothesis of the earlier [additive-projection obstruction](binary-nine-additive-projections-agent16.md). The isotropic case was already excluded by [Agent 32's parity theorem](symplectic-sharp-star-agent32.md).

## 1. Reduction

Use the high/low coordinates of the earlier obstruction. In the nonisotropic case the two four-dimensional spaces W and Z are disjoint, and the 32 low graph matrices, including zero, have the form

    R(a) = [ A(a)  0      u(a) ]
           [ 0     C(a)   v(a) ]
           [ u(a)^T v(a)^T b(a) ]

where A,C are symmetric binary 4 by 4 matrices and all distinct differences R(a)+R(a') are invertible. Every projected difference has rank at least three, and both projections cannot be singular at the same pair: otherwise the top eight by eight block has kernel dimension at least two, and one border cannot eliminate it. The projections are injective. For each nonzero w in W, the 32 vectors R(a)w are distinct and in the prescribed five-space Z^ann; hence they exhaust that space. Projecting onto its first four coordinates shows that A(a)w takes each value exactly twice. For C use symmetry and the zero cross block, exchanging W and Z. These necessary conditions hold without any additivity of the label maps or borders.

Write diag(A) for the four diagonal bits. Since w^T A w=diag(A) dot w, the sum of (-1)^(diag(A) dot w) over the 32 matrices is zero for each nonzero w. Fourier inversion on the additive group F_2^4 gives multiplicity two at every diagonal. Two matrices with the same diagonal differ by an alternating matrix of rank at least three, hence rank four. Translate one matrix to zero, and apply congruence so that its same-diagonal mate is J (integer 40 in the encoding below). Every nonsingular alternating four by four matrix is congruent to J.

For every rank-three difference A(a)+A(b), with unique nonzero kernel vector w, invertibility of R(a)+R(b) requires

    w dot (u(a)+u(b)) = 1.

Normalize u(0)=0 by translation. The resulting affine system has 124 coefficient bits. For each fixed label, balanced evaluation means each of the 15 nonzero w gives exactly one other label with difference annihilating w. They are distinct since every singular difference has rank three; therefore the singular graph is 15-regular and there are exactly 240 equations. The same requirements hold for C.

## 2. Exhaustive projected-code enumeration

The standalone [C++17 checker](../sims/binary-nine-all-symmetric-projections-agent16.cpp) represents symmetric matrices by their ten upper-triangle bits in row-major order, least significant bit first. It computes ranks by row elimination and evaluates all 15 nonzero binary vectors. The zero diagonal fiber is fixed to {0,J}. For each other diagonal, enumerate all unordered pairs whose members differ from 0,J by rank at least three and differ from each other by rank four. There are exactly 480 pairs for each nonzero diagonal.

For any two fibers, tabulate compatibility if all four cross differences have rank at least three. Keep evaluation multiplicities for each nonzero input and output. DFS selects one pair from each nonzero diagonal, removing incompatible pairs and pairs causing an evaluation multiplicity greater than two. It branches on the smallest remaining domain. Every feasible choice survives each of these necessary tests, and at a full leaf every evaluation multiplicity is exactly two, checked explicitly. No random choice or approximate arithmetic is used.

To remove symmetry, enumerate the 20,160 invertible binary 4 by 4 matrices by independent column choices. Congruence fixes J for exactly 720 of them. The subgroup also preserving diagonal 1 has order 48. Its action on the 480 candidate pairs in diagonal 1 has exactly 19 orbits (all explicitly covered); only one representative from each is needed. The checker enumerates all corresponding DFS branches. For each complete projected code it tests the affine vector-border equations above by exact Gaussian elimination on 125-bit augmented rows. All incompatible codes are discarded.

Results: 9,984 complete representative-search leaves; 5,760 liftable normalized codes, of which 288 are additive and 5,472 are nonadditive. The latter are genuine projected codes, so the projected-code and lift conditions alone cannot force additivity.

## 3. Affine-congruence classification

First quotient the liftable normalized codes by the full 720-element stabilizer of J. Orbit removal from the set of 5,760 codes leaves 204 pointed congruence classes. Then quotient by moving the origin to any member a of a representative code. Find the unique other member with the same diagonal, and choose a congruence sending their alternating rank-four difference to J. All choices of the latter congruence differ by a stabilizer of J, so applying every stabilizer element exhausts the images in the pointed class list. This covers all affine congruences between normalized codes. The 14 unpointed classes contain respectively 16,16,16,16,32,32,32,16,16,8,1,1,1,1 pointed classes (in checker order). The first ten are nonadditive, the last four additive. Affine congruence preserves being an affine subspace; any such set containing zero is a linear subspace.

These independent normalizations of A and C impose no restriction on the unknown common-label bijection: all bijections of their singular graphs will be tested, without fixing any designated vertex.

## 4. Exhaustive pairing

Let A and C now denote the singular-difference graphs of a pair of representative codes. Each is a 15-regular graph on 32 vertices. A valid bijection p must send every edge of A to a nonedge of C. Since their degrees add to 30, among the 31 possible neighbors precisely one lies in neither graph after relabeling; these exceptional pairs form a perfect matching.

The search branches over all unused targets for a new source vertex i. For every assigned source vertex a:
* If ia is an A-edge, p(i)p(a) must be a C-nonedge.
* If ia is an A-nonedge and a already has an exceptional partner, p(i)p(a) must be a C-edge.
* Among the other assigned A-nonneighbors, at most one may map to a C-nonedge; if present this is the new exceptional partner.

These are necessary constraints for every valid bijection. Track the used target set, assigned source set and matched vertices. On backtracking restore all three. Choose an unassigned vertex with smallest allowed domain and enumerate that entire domain. A full assignment is checked for disjoint edges and complete matching. Exchanging the two codes replaces a bijection by its inverse, so only 105 unordered pairs with repetition need testing.

Exactly two pairs of classes admit a bijection: (10,10) with 64, and (10,11) with 32, numbered from zero. All these involve additive codes. There are no pairings with any of the ten nonadditive classes. This proves the finite lemma.

## 5. Conclusion and reproducibility

Both projected pencils of every hypothetical nonisotropic binary rank-nine symplectic sharp star must therefore be additive. The earlier exact additive-projection obstruction excludes all 1,572,864 normalized low cores even with arbitrary nonlinear vector labels and final borders (743,178,240 top-block cases). Together with the isotropic parity obstruction this rules out every symplectic rank-nine sharp star.

Build and run the standalone checker:

    g++ -O3 -std=c++17 binary-nine-all-symmetric-projections-agent16.cpp -o check
    ./check

The program asserts the orbit counts, lift counts, class counts, all 105 pairing counts and the absence of nonlinear pairings. It is an exact finite enumeration, not a heuristic search. The preceding additive-projection theorem remains a separate dependency; its checker need not be reimplemented to verify this new projected-code lemma.

Nonsymmetric star spreads, and the independent matching equality branch, remain open. No original problem is newly counted as verified.
