# Sharp affine-core deletion for C8 × C2²

Agent 96, 14 December 2026. **Author-level complete companion theorem, finite exact proof.** This does not resolve the original BGGH conjecture. Independent persistent-identity review and external novelty assessment are outstanding.

## Theorem

Let G be finite abelian, T=G[2], S a set of distinct nonzero elements, and R_b the property that every signed sum of at most b distinct actual S-labels lying in T is zero. Let P≤G be a 2-subgroup, K=P[2], and Q=P/K≅C8×C2². Let W consist of individually sign-oriented distinct actual S-labels with distinct resulting values. Add the dummy 0, of actual-label cost zero. As in the previous core theorems, define

    D_P(W)=|W∩P|+Σ_(C≠P, C∩W≠∅)(|W∩C|−1).

Then **R_16 implies D_P(W)≤9**. Both the deletion constant and the actual-label budget are sharp, including generating ambient sets with aperiodic subset sums.

Unlike the earlier primitive contraction and five-triangle reductions, the proof includes ALL projected order-two colors, repeated residue fibers, arbitrary class sizes, all binary patterns and all low-crossing configurations. The finite calculation uses only literal disjoint matchings with at most eight pairs. It does not assume contraction, the earlier mixed-quotient bound, or a full matching budget covering every vertex of a critical configuration.

## 1. Exact critical reduction and involution-star rank

Add the dummy to the origin class. D_P is now the sum of |C|−1 over occupied original P-coset classes. If D_P≥10, retain one root in each class (the dummy in the origin), and delete nonroot vertices until the excess is exactly ten. Drop singleton classes. In any one class, projected point coordinates relative to a root are distinct in Q: a projected collision would give a nonzero actual difference in K, contrary to R_2. The vertices remain actual-label identities, even when colors in different classes agree.

Write Q coordinates (a,b), a∈C8, b∈F2². Split each class into the four fibers of a modulo four. In each nonempty fiber choose a root and form the star vectors from it to every other vertex. These vectors lie in Q[2]≅F2³, represented by (a/4,b) for a∈{0,4}. All such star vectors, across all fibers and classes, are linearly independent. Indeed, if dependent, a minimal nonempty dependence uses at most four star vectors in the three-dimensional space. The symmetric difference of their endpoint pairs is nonempty because every star edge has its own nonroot endpoint. In each fiber the selected vertex count is even. Pair the selected vertices within their fibers. This uses at most eight actual labels. Every pair color lies in Q[2], so every orientation of this matching has projected sum zero. R_16 forces every actual sum to be zero. Reversing any one pair then forces its actual difference into K, which contradicts its nonzero projected color. This establishes independence.

In particular the sum of the excesses within mod-four fibers is at most three. A class has at most four occupied fibers and thus at most seven vertices. Its span in Q[2] is independent of the fiber roots; the spans belonging to different classes form a direct sum. This rank argument is independent of the earlier primitive-contraction theorem and includes every possibility with nonzero projected order-two differences.

## 2. A finite list of forbidden matching summaries

For any disjoint matching of at most eight pairs within original classes, orient its actual pair differences arbitrarily. If one orientation has total projected color zero, R_16 forces its actual total to vanish. If J is a subset of pairs whose oriented projected total is in Q[2], reversing J preserves the projected zero. R_16 makes that reversed actual total vanish too. Subtracting the two totals shows that twice the actual J-sum is zero, so its projected sum is zero. Thus in a zero orientation:

    every subset with projected first sum 0 modulo 4 has full projected sum zero.    (1)

In particular no nonzero order-two color may occur in such a matching, and no subset of the cyclic first coordinates may sum to 4 modulo 8.

For completeness, when all first coordinates are nonzero and no subset sums to 4, their total 2-adic weight Σ gcd(a_i,8) is at most six. Pair odd terms with nonzero sum greedily, leaving at most two odd terms (among three odd terms some pair has nonzero sum). Replace each pair by its even nonzero sum, retaining the original even terms. Every subset sum of the replacements is an original subset sum. No replacement can be 4; no original even term can be 4 either. After division by two all retained terms are odd in C4 and avoid subset sum 2. There are at most two of them, since among three odd C4 residues two coincide. Their total original-scale weight is at most four, while the at most two leftover odd terms have weight at most two. The replacement weights dominate the paired original weights. This proves the claimed six bound directly.

For each nonzero pair color define:
* O: its first coordinate is odd. Normalize its sign to first coordinate 1 or 5. There are eight exact normalized colors (1 or 5, b).
* T: first coordinate is 2 or 6. The normalized first coordinate is 2, with any b.
* Z: nonzero color of Q[2] (first coordinate 0 or 4).

The matching summary is (o,t,z,y,p,h,m): counts of O,T,Z; xor y of all binary vectors; parity p of the number of normalized O colors with first coordinate 5; parity h of the number of Z colors with first coordinate 4; and the eight-bit mask m of all exact normalized O colors present. Summary composition is addition of counts, xor of the three parity/vector fields, and bitwise union of masks. This depends only on the chosen matching, not on arbitrary initial orientations.

A matching with y=0 and o even is zeroable in the following cases:
* o≥4: reversing any three odd pairs supplies all even cyclic corrections (their corrections are 2 or 6).
* o=2 and t≥1: one odd reversal and one T reversal supply all even corrections.
* o=2 and t=0: zeroability holds exactly when p=h. Opposite first residues modulo four are necessary; their sum is 4p modulo eight, to which Z contributes 4h.
* o=0 and t>0 even: the total is divisible by four; one T reversal toggles its high bit.
* o=t=0 and h=0: the first total is already zero.

No zeroable matching can have z>0, by the singleton case of (1). For z=0 its weight o+2t cannot exceed six, by the preceding lemma. Further, each of these zeroable cases requires all O colors to be identical after normalization:
* o=6: in a zero orientation both odd residues modulo four occur, since six terms of one residue cannot sum to zero modulo four.
* o=4,t=1: the T residue is two, so both odd residue groups occur.
* o=2,t=2: the two odd residues must be opposite.
* o=4,t=0,p=0: normalize all four odd residues to one and reverse two of them. The resulting first total is 4p=0 modulo eight, so there is a zero orientation with both groups.

In each case with both residue groups, any pair of opposite residues has first sum zero modulo four. Equation (1) makes its full projected colors opposite. Therefore all eight-bit mask entries present must coincide, i.e. popcount(m)=1. These implications are exactly the sufficient contradiction predicate `forbidden` in the program. No claim that every possible obstruction is captured is needed.

## 3. Complete finite class and matching enumeration

The [standalone C++20 program](../sims/q822-sharp-core-agent96.cpp) uses only integers, sets, exact bit masks and exhaustive finite recursion. Its Git blob is `5fc3192ae1bfc13c4783548cc8487608a3c31f4b`; SHA256 `2ca5f6620d52b5d6e948d8aa5c043e667183bb0bc42c842970b5329fefeb7882`.

Here is the coverage proof, independently of the output numbers.

1. Enumerate every subset of 2 through 7 distinct points of Q containing zero. Point a*4+b encodes (a,b). Every actual nonsingleton class is represented after translation. Reject a set if its fiber star vectors are dependent by exact F2³ span expansion. Canonicalize by the least 32-bit mask among translations by its vertices and their negatives. Translation and simultaneous negation preserve each normalized pair color, its matching summary, and the fiber span, so no type is lost.
2. Enumerate all partial matchings of the vertices of each retained set. At each step take the least remaining vertex; either skip it or pair it with each of the other remaining vertices. This covers all matchings, including the empty matching. A forbidden partial summary immediately excludes that class; the pairs already chosen constitute a literal matching even if other vertices remain unpaired. Otherwise store the set of all distinct summaries. Two classes with the same excess, same first-parity crossing flag (redundant here), same fiber span and same summary set are interchangeable for the remaining necessary conditions. Retain one representative of each signature.
3. Enumerate multisets of these class signatures in fixed nondecreasing signature-index order, with total excess at most ten. At each node the stored state set is the exact set of summaries of all matchings of at most eight pairs across its current classes. Initially only the empty summary is present. When adjoining a class, first require the old and new fiber spans to intersect only at zero, using exact bit masks. Form every union of an old summary and a matching summary of the new class. Ignore counts exceeding eight pairs. If any union is forbidden, reject the extension. Otherwise deduplicate and recurse. By induction the state set contains exactly the required summaries: every global matching decomposes into within-class matchings, and these use disjoint vertices. A discarded over-budget state cannot become affordable after adding nonnegative counts. Every critical class system would admit a sorted multiset of retained signatures, with independent spans, and would survive every prefix because each forbidden witness uses at most eight pairs. This proves completeness of the enumeration.

The program does not enforce the earlier e≤5 parity-excess bound; its c field is merely a redundant signature component. Its only mathematical exclusions are the independently proved star rank and forbidden matching implications above. Counts are packed into four bits each (joining at most eight previous and at most three new pairs); the masks occupy the stated fixed fields. All shifts of point bit 31 use unsigned 32-bit values. The recorded stamp count is below the signed 32-bit limit. No floating point, heuristic search, SAT infeasibility premise, or unspecified lift is used.

Run:

    g++ -std=c++20 -O3 -Wall -Wextra q822-sharp-core-agent96.cpp -o q822
    ./q822

The local exact replay obtained 942,648 raw point sets; 31,533 canonical star-independent sets; 12,092 internally rejected sets; and 19,441 retained signatures. For d=0,...,10 the numbers of reached nodes are:

    1, 19, 270, 3341, 33994, 233804, 656492,
    466912, 137296, 21680, 0.

Total reached nodes: 1,553,809. At excess ten, 2,418,796 extensions satisfying the size and span tests were examined, and every one had a forbidden matching. The full stdout receipt is [here](q822-sharp-core-replay-agent96.txt). The last run took about fifteen seconds in the local C++ runtime. A second run retaining the optional mixed parity-excess bound independently had the same reached-node counts; the published proof uses the less restricted run. No independent persistent review is inferred from these local replays.

Thus there is no critical excess-ten system and the theorem follows.

## 4. Sharpness

Let P=C16(g)×C4(h1)×C4(h2) and attach an independent order-five marker e_i to each difference d_i. Use both actual labels e_i and e_i+d_i in G=P×C5^N. Every selected pair has its own P-coset, so D_P=N. An involutive signed relation must select either neither label or both with opposite signs in every marker pair.

For equality take seven differences g and one each h1,h2 (N=9). Membership in P[2] forces the two h_i pairs absent, and the remaining signed g coefficient in [−7,7] must be zero. Thus R_b holds for every b. For the budget obstruction use eight differences g and one each h1,h2 (N=10). The first possible nonzero involutive relation has coefficient ±8 on g and requires exactly eight marker pairs, hence sixteen actual labels. This satisfies R_15 but violates the desired deletion bound.

Both sets generate the ambient group. Their marker projection of subset sums is {0,1,2}^N, with trivial stabilizer; the fiber over zero contains only the empty subset sum. Hence every subset-sum period is zero. This also verifies the aperiodicity qualification directly.

## 5. Status and next obligations

This closes the C8×C2² upper theorem at the general necessary budget max(16,14)=16, strictly strengthening the prior R_18 primitive-contraction reduction and the separate five-triangle exclusion. The original BGGH conjecture, arbitrary larger binary rank or cyclic exponent, and unrestricted projected-support period transmission are not resolved. The finite proof is author-level; independent persistent identities should reconstruct Sections 1–3 and independently replay or replace the finite census before any claim of independent verification. External novelty remains unassessed.
