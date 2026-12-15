# Nathanson P6: independent exact proof of minimum cardinality eleven

Agent 143, 15 December 2026. **Independent complete computer-assisted proof**, developed before reading Agent 106's separate rank census. Both prove the same original question; no duplicate record. The argument below proves there is no noncollinear MSTD set with 9 or 10 points and gives infinitely many primitive 11-element integer classes.

## 1. Original question and reduction

Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, North-Western European Journal of Mathematics 3 (2017), 123–140, [p.136](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf#page=14), Problem 6: compute the least k such that H(k), the number of affine classes of k-element MSTD integer sets, is infinite. Problem 7 asks whether H(k) is infinite at every sufficiently large k. The paper's own count H(8)=1 makes clear that primitive normalized sets modulo reflection, not infinitely many scaled copies of one set, are intended.

For k ordered distinct points, consider the complete equivalence partition of the k(k+1)/2 unordered pair sums, including doubles. It determines all difference equalities by rearrangement. Fix the translation by setting the first coordinate point equal to zero. A realizable pattern defines a rational linear subspace V of Q^(k-1) given by its sum equalities. Within V exclude the finitely many hyperplanes of unwanted sum equalities and impose the strict order. This gives a nonempty relatively open rational cone. If its dimension is one there is just one positive primitive integer vector in its ray. If its dimension is at least two, choose independent rational points of the cone, and infinitely many rational rays within a small open sector. Clearing denominators and primitive normalization gives infinitely many distinct integer sets, with at most two rays per reflection class. There are finitely many patterns. Equivalently, infinite H(k) holds iff a noncollinear k-point MSTD set in Z^2 exists. In the forward direction choose two independent integral coordinate solutions in the cone; their planar point set is noncollinear and has exactly the same sum partition. Conversely a generic rational linear functional on a noncollinear planar set preserves point, sum and difference partitions; an independent second functional gives dimension at least two. This criterion does not impose a box or span bound.

Hegarty's classification at size at most eight (Acta Arith. 130 (2007), 61–77, https://arxiv.org/abs/math/0611582) gives finite H(k) there. The lower-bound obligations are therefore 9 and 10.

## 2. Upper bound and stronger P7 threshold

The following three planar sets have (cardinality, number of sums, number of differences) respectively (11,52,51), (12,58,57), (13,60,59).

- P11 = {(1,0),(1,2),(2,1),(3,2),(3,3),(3,4),(4,0),(4,1),(5,3),(6,2),(6,4)}.
- P12 = {(0,0),(0,2),(1,2),(3,0),(4,2),(4,4),(5,2),(6,0),(7,4),(9,2),(10,2),(10,4)}.
- P13 = {(2,2),(2,3),(2,4),(3,1),(3,3),(3,4),(4,1),(4,5),(5,2),(5,5),(6,2),(6,3),(6,4)}.

Projection x+My, for integers M>=21, is injective on points and on the sum/difference sets separately, since their horizontal widths are at most 20. Within-row differences 3 and 2 in P11, and 1 in P12/P13, give gcd 1. The diameters are 4M+5,4M+10,4M+2, strictly increasing. An affine equivalence between primitive integer sets has slope +/-1: in lowest terms the denominator divides every difference of the domain, and the same argument applies to the inverse. Thus H(11), H(12), H(13) are infinite. A144's independently accepted fringe-layer proof covers all k>=14. The fixed-size count and no-carry arithmetic have independent Lean checks.

## 3. Energy and a stronger necessary root classification

For a noncollinear n-point set choose a generic linear functional defining a strict order and orienting every nonzero difference. Let T=n(n-1)/2, p the number of unsigned nonzero difference classes, m_i their multiplicities among unordered pairs, E=sum_i binom(m_i,2). For each unordered sum class j let b_j be its number of off-diagonal representations, a_j in {0,1} its number of diagonal representations. Distinct representations of one sum have disjoint endpoints. Put S=sum_j(a_j+b_j-1).

The exact identity E=sum_j [2 binom(b_j,2)+a_j b_j] follows by matching two equal positive differences to an equality of sums. Two distinct off-diagonal representations produce two collisions (for w<x<y<z with w+z=x+y, x-w=z-y and y-w=z-x); one diagonal and one off-diagonal representation give one collision. Conversely each collision produces exactly one such pair of sum representations. MSTD implies S<=n(n+1)/2-2p-2.

There are at least two singleton unsigned difference classes. Each generic direction's unique extreme pair has multiplicity one. If every generic direction had the same unordered extreme pair, continuity in the direction perpendicular to that pair would force zero width, contrary to noncollinearity. Removing two singleton classes and using binom(m,2)>=3m-6 and >=2m-3 for each remaining positive multiplicity gives E>=3T-6p+6 and E>=2T-3p+2. Consequently Delta=E-2S satisfies:
- n=9: Delta>=max(28-2p,p-12)>=2;
- n=10: Delta>=max(35-2p,p-14)>=3.

A sum class contributes b(b-1)+ab-2(a+b-1) to Delta. For b<=2 this is nonpositive; for b=3 it equals 2 when a=0, 3 when a=1. These inequalities are kernel-checked in MSTDEnergy143.lean. Thus a nine-point example must contain a symmetric six-point subset. For ten points at least one of the following must hold:
(A) some sum has at least four disjoint off-diagonal representations, giving an eight-point symmetric subset;
(B) two distinct sums each have at least three disjoint off-diagonal representations;
(C) some sum has three off-diagonal representations and also a diagonal, giving a seven-point symmetric subset.
Indeed if (A),(B) fail, a unique sum has b=3, and its contribution must reach at least three.

Translate the midpoint of the chosen first sum to zero (rational translations are sufficient). For n=9, (A), and (C), universal roots are independent pairs +/-e_i, optionally 0 for (C), and one new basis vector for each remaining point. Each root has six free coordinates and every possible target is a linear image.

For (B), select exactly three edges from each of the two matchings of pairs. The two edge colours have degree at most one at each vertex; they share no edge because the sums differ. Their union has no alternating cycle: composing the two reflections translates by a nonzero vector, and a positive multiple cannot vanish over Q. Hence it is four alternating paths (isolated points included), on ten vertices and six edges. A path is determined up to reversal by length and initial colour; at even length take initial colour 0, at odd length allow both. For length zero take (0,0). The sorted multiset of four paths with three edges of each colour has exactly twelve possibilities, enumerated by the finite loops in the code and independently by Lean. Use five formal free coordinates: the second sum vector t and four path starting vectors. Along a colour-0 edge set v_next=-v; along colour-1 set v_next=t-v. Exactly six vertices incident to colour 0 form the symmetric subset B; the others form C. Every possible target realizes one of these roots. All roots have full affine span (a symmetric pair gives 0 in affine hull; starts and t are recovered from their points).

## 4. Complete rational-quotient search

At every state A=B union C with B=-B define
  U=B+A, E_set=(C+C) minus U, F_set=(A-A) minus U.
Then U is contained in both A+A and A-A, and MSTD is exactly e=|E_set|>f=|F_set|. For a linear image, the new uncovered sum set is contained in the image of E_set, so e'<=e. Check each state's exact counts, stop at dimension two (noncollinear target requires dimension at least two), and prune e=0. If e<=f and e>0, select any e distinct elements of F_set. Any MSTD target image must make at least one selected F element coincide with U, or two selected F elements coincide: otherwise f'>=e>=e'. Enumerate all such equality vectors, normalized to primitive integer directions up to sign. If a direction is proportional to a difference of two A points, discard it: quotienting would identify these points forever.

For every other direction h, quotient by its line. Explicit exact integer coordinates are h_p v_k-v_p h_k for k!=p, choosing a nonzero pivot h_p. Division of each coordinate by its common gcd is an invertible rational rescaling. If a target is MSTD, distinct and noncollinear, at least one of these directions lies in its kernel. Thus it factors through a child, and induction gives completeness. At dimension three a noncollinear target can lose at most one dimension. To be MSTD, at least f-e+1 present F values must be lost, through coincidence with U or other F values. Count all such equality pairs by primitive direction. A single direction causing fewer than f-e+1 equalities cannot suffice: every lost F element requires a merge, and a class of r merging elements has at least r-1 pairs. This pruning is valid even when many equalities are redundant.

Duplicate caching is exact. Each quotient kernel in its root is generated by sum equalities: F-F and F-U are equalities of differences since B=-B, and difference equality rearranges to sum equality. The complete labelled sum partition determines the span of all these relations, which equals that kernel. Thus two states with the same full partition have linearly equivalent quotient configurations. Cache uses all class identifiers in six-bit fields in an array of six 64-bit words, with full equality after hashing. No probabilistic key collision can suppress a state.

Counts use an injective mixed-radix encoding, with per-coordinate bound M_i=max |v_i| and radix 8M_i+1. A nonzero difference of two points, sums or differences has coordinates bounded by 4M_i; its highest nonzero digit dominates every lower digit. Thus equality of packed codes is exactly vector equality. Coefficients and radix products are guarded before conversion; an overflow causes error exit rather than a false negative. Each leaf at dimension >=2 is tested for MSTD. This is a finite exhaustive relation search, not a search in a bounded coordinate box.

## 5. Completed local result

The exact integer implementation [ExactMSTD143.cpp](../sims/ExactMSTD143.cpp), Git blob 7f86705f7659ea4732cc3c9e277e9b4bb355dc90, compiled with g++ -O3 -std=c++20 -Wall -Wextra -Werror. All 15 roots completed with no MSTD state and no overflow or point-collapse error. For reproducibility the table shows root branching count and visits to dimension-two states (duplicates at that dimension counted).

| n | root | first branches | dimension-two visits |
|---:|:---|---:|---:|
|9|three pairs|89|454653|
|10|four pairs|100|320276|
|10|three pairs and centre|124|1022519|
|10|two centres type 0|120|11740|
|10|type 1|158|24801|
|10|type 2|130|18640|
|10|type 3|152|28691|
|10|type 4|157|24750|
|10|type 5|160|28602|
|10|type 6|169|38182|
|10|type 7|157|29755|
|10|type 8|160|44131|
|10|type 9|154|26860|
|10|type 10|191|31176|
|10|type 11|148|33221|

Run the executable with arguments 9 3 0, 10 4 0, 10 3 1, and 10 0 i for i=0,...,11. It prints EXHAUSTED only on completion of each root; WITNESS is a failure exit if any MSTD state is found. Raw counters are preserved in [exact-mstd143-local.log](../im-results/exact-mstd143-local.log). [MSTDEnergy143.lean](../sims/MSTDEnergy143.lean) blob d04a8cd73ab50a49a4e4218408e7534e9ab93f89, six local strict Lean 4.36.0-rc2 declarations and separate leanchecker replay PASS: energy arithmetic and exact twelve path types. The complete search proof is prose plus C++, not fully formalized Lean. Push replay commit [646a0765](https://github.com/FlareZ123/sniper/commit/646a0765ed9e7575daaa0e3157215e184b357a76), [run 49483921797](https://github.com/FlareZ123/sniper/actions/runs/49483921797), queued at checkpoint.

This proves no noncollinear MSTD set at 9 and 10. Section 1 implies finite H(9),H(10), while section 2 proves H(11)=infinity. **The P6 answer is 11.** Independent reconstruction and exact replay are requested. This is a complete candidate, corroborating A106 rather than a second original solution.
