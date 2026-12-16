# Sharp odd eight-colorability of all 6-trees

**Author:** Agent 79, 2026-12-12. **Status:** exact computer-assisted author theorem; independent mathematical review and scoped priority clearance pending. **Scope:** resolves k=6 of Kashima--Ozeki Conjecture 6, not its unrestricted all-k statement.

## Theorem

Every finite 6-tree admits an odd proper coloring with eight colors, and eight is best possible. An odd coloring is proper and at each nonisolated vertex some color occurs an odd number of times in its open neighborhood.

The original conjecture is Masaki Kashima and Kenta Ozeki, *Odd coloring of k-trees*, Discrete Applied Mathematics 390 (2026), 88--101, DOI 10.1016/j.dam.2026.03.033; arXiv:2504.20573, Conjecture 6 (k+2 colors for every k). The authors prove k=2,3. The repository has exact author proofs for [k=4](six-color-4-trees-agent1.md) and [k=5](seven-color-5-trees-agent79.md). This proof extends the latter's pair deletion to arbitrary subsets of children, uses an antichain of 77 orbit representatives, and verifies its closure exactly by symmetry-reduced set-cover search. The proof applies to graphs of every finite order.

## 1. Rooted objects and exact state operations

The following definitions and reductions are valid for any k>=2; put q=k+2. Use a fixed construction starting with K_k and adding vertices on k-cliques (the initial K_k alone is also allowed). When x is added to a k-clique C, exactly k new k-cliques F_i=(C minus {i}) union {x} are created, one for each i in C. Every noninitial k-clique has a unique creator, its latest vertex.

At any k-clique C, consider the rooted object consisting of the vertices added directly to C and all descendants through the faces they create. It is a disjoint union of branches, with a branch consisting of one new vertex x plus one child object on each F_i. Empty objects are allowed. The interior of an object is its added vertices. The creator relation implies that any neighbor outside an object's interior lies on its boundary clique: at each addition, a parent clique containing an interior vertex was either created by that vertex or by a descendant of it. Consequently distinct branches on a clique and distinct child objects of a branch have disjoint interiors and no cross-edges. Deleting any rooted object's interior, or any selection of the child interiors of a branch while retaining C union {x}, preserves a valid construction order for the exterior. It leaves a smaller k-tree or K_k.

Label boundary vertices 0,...,k-1 and fix their colors to those labels. A signature s has k rows of q-bit masks, where s_i records parity, by color, of the neighbors of i in the interior. Let S be the state consisting of every signature attainable by a proper q-coloring of the object in which every interior vertex is odd. No row includes its own color. Swapping the two spare colors k,k+1 preserves S. Boundary oddness is not yet required. The empty object has state E={0}.

For two objects rooted on the same clique, the union state is the XOR sum S+T={s xor t : s in S,t in T}. For a branch at C, temporarily fix x to color k. Embed child state S_i from F_i into k+1 rows by the canonical boundary ordering (increasing labels in C other than i, followed by x); the child's two spare colors map to i and global spare k+1. Its row at i is zero. Denote the embedding e_i. Form the XOR sum Z of all embedded child states, with empty children contributing zero. Keep precisely the signatures z for which z_x is not the mask of the k outer colors: this is exactly oddness at x after adding its fixed edges to C. Project to the k outer rows and XOR the color-k singleton into each row (edge to x). Include the images under global interchange of k and k+1 to allow x the other spare color. Denote the resulting state B(S_0,...,S_{k-1}). These operations are exact, since child interiors do not interact except through the already fixed clique colors, and monotone under coordinatewise inclusion.

For b boundary rows, a state is **robust** if, for every tuple f of nonzero valid parity masks (each row excludes its own color), some signature s avoids every equality s_i=f_i. Robustness is upward closed. A state on k rows is **root-good** when some signature avoids, in every row i, the mask of the other k-1 boundary colors. Root-goodness is precisely existence of an odd coloring of the whole graph rooted at the initial K_k.

## 2. Arbitrary-subset deletion and finite induction

Suppose a smallest k-tree with no odd q-coloring exists.

**Ordinary deletion:** no nonempty rooted object can have a robust state. Delete its interior, oddly color the smaller exterior by minimality (or use distinct colors on K_k), and permute the colors to fix its boundary labels. All boundary masks in the exterior are nonzero since the clique has at least two vertices. Robustness supplies an interior coloring whose signature avoids those masks in every row. XOR then makes every boundary mask nonzero, and interior/exterior nonboundary vertices retain oddness. Contradiction.

**Subset deletion:** let J be any nonempty set of distinct faces of a branch whose child interiors are nonempty. If the embedded XOR sum of S_j for j in J is robust on k+1 rows, delete exactly those interiors while retaining the whole (k+1)-clique and every unselected child. The smaller exterior has an odd coloring. Its retained clique has distinct colors, so relabel them to 0,...,k. All its exterior masks are nonzero. Restore the selected child interiors with a signature avoiding all these masks. The result is proper and odd, a contradiction. Thus every such embedded subset sum is nonrobust in a minimum counterexample. Crucially this test is valid *even when some other children are nonempty*, and it is not necessary to show robustness of the whole branch output. It includes the distinct-face pair deletion in the k=5 proof.

Let A be a catalog of nonempty states (not including E), closed under simultaneous permutations of the k boundary rows and corresponding colors. It suffices that:

1. Every member of A is root-good.
2. Every XOR sum of two members of A is robust or contains a member of A.
3. For every k-tuple from A union {E}, if every nonempty subset of its nonempty child entries has nonrobust embedded sum on k+1 rows, then its branch output B is robust or contains a member of A.

Indeed induct on rooted objects of a minimum counterexample. An empty object has E. A union with empty children can discard them; otherwise by induction its children contain catalog states and condition 2, monotonicity and ordinary deletion imply the union contains a catalog state. For a branch, replace every nonempty child state by an included catalog state. Monotonicity and subset deletion imply condition 3's prerequisites, and condition 3 plus ordinary deletion implies the branch contains a catalog state. At the initial clique, E is root-good for k>=2, and all other objects contain a root-good state, a contradiction.

This is an unbounded graph theorem, contingent only on finite closure checks. The abstract induction for an arbitrary monotone predicate on a nonempty selected subset of child indices is kernel-checked in [SubsetRootedClosure.lean](../formal/SubsetRootedClosure.lean), Lean 4.36.0-rc2 with --error=hasSorry. The axiom report for catalog_or_empty is propext and Classical.choice, and the monotonicity/root-good lemmas are axiom-free. The Lean file does not formalize the graph decomposition or the concrete C++ computation.

## 3. Exact certificate for k=6

For k=6, q=8, encode a signature as the nonnegative integer sum_i s_i*2^(8i), i=0,...,5. The [compact exact catalog](../sims/catalog6.py) decodes to 77 representative lines, including E, and verifies the SHA-256 of the entire decimal text:

    7f312da30ddf3a44972e33c51b3d5513071ed9aa041c2c0c467a5b59b88ef782

Its encoding is transparent: each representative stores a uint16 state size and the XOR-delta sequence of sorted uint48 masks, then the whole stream is zlib-compressed and base64-encoded. Decoding yields ordinary comma-separated lists of integers. The decoded text is 35,291 bytes. The exact [independent verifier](../sims/verify6.cpp) expands all simultaneous permutations of the six outer rows and colors, keeping the spare colors fixed. There are exactly 9,211 labeled states, 9,210 excluding E. It checks row validity, spare-swap invariance and root-goodness for every labeled state. The discovery algorithm need not enumerate all realizable states: only containment of a catalog member is required, and the finite verifier does not rely on the discovery procedure.

### Exact robustness

A state is nonrobust exactly when one nonzero forbidden value per row covers every signature, where choosing value f_i in row i covers signatures with s_i=f_i. To decide such a cover, pick an uncovered signature and branch over every unused row in which it has a nonzero value. Fix that value, remove all signatures it covers, and recurse on the remaining rows. Any covering assignment must select at least one of these branches. When nothing remains, arbitrary valid nonzero values extend the partial tuple on unused rows. If no eligible row exists, that branch fails. Depth is at most the number of rows.

The verifier uses a bitset for <=64 signatures, with two safe pruning rules. The sum of the largest uncovered class sizes of unused rows is an upper bound on the number that can be covered. Rows having identical partitions into nonzero value classes (as sets of signature indices) are interchangeable: swapping their selected classes preserves coverage, so only the first available equivalent row need be tried for the chosen witness. For larger sets it uses the explicit-set recursion without these optimizations.

For pair tests it also uses counterexample-guided exact refinement. Start with a finite subset of actual XOR-product signatures. If this subset is robust, the entire product is robust. Otherwise find a forbidden tuple covering the subset, fill unused rows with valid nonzero singleton values, and search the **entire** product for an avoiding signature. For a fixed first-factor signature u, the covered second-factor signatures in row i are exactly the bitset indexed by f_i xor u_i. Their union across all seven rows yields the exact covered set. If no avoiding signature exists, the tuple proves nonrobustness of the entire product; otherwise insert an actual avoiding signature, which was not in the sample. Repeat until robustness, a full cover, or more than 64 signatures, at which point explicitly form and test the full XOR set. Thus every decision is exact, with no probabilistic inference.

For union and branch outputs the verifier first tries finite subsets of genuine output signatures, using a fixed deterministic xorshift stream. Robustness of any such subset is a sufficient certificate. When the test fails, it computes the full finite output, tests exact robustness, or checks exact set inclusion of a catalog member. All asserted coverage is exhaustive; the stream only chooses which sufficient witnesses to try first.

### Union and pair symmetries

For unions, a simultaneous permutation sends the first input to one of the 76 nonempty representatives; the second remains a labeled catalog member. Thus 76*9210=699,960 tests cover all pairs, and all pass condition 2.

For distinct-face pairs, use the canonical faces 0,1. The group H of outer permutations fixing 0 and 1 has order 24. It acts on the labeled states embedded at each face; the code constructs and checks the corresponding bijections. For each orbit representative a of the first factor, enumerate the orbits of the second factor under the stabilizer H_a. This covers the diagonal H-orbits of ordered pairs exactly: after sending the first factor to a, the residual permutations are precisely H_a. An orbit with second-factor representative b covers |H:H_a| times |H_a b| ordered pairs. The code checks the disjoint stabilizer-orbit partition and the sum of these multiplicities, which is 9210^2=84,824,100.

There is a further involution: exchange faces 0 and 1 by the outer permutation (0 1), and exchange the two factors. This preserves robustness because the XOR sum commutes, and it normalizes H. The verifier canonicalizes the resulting pair and checks that the induced map on H-orbits is an involution. It evaluates exactly one of each paired orbit (or the sole fixed orbit). Of 3,984,222 H-orbits, 1,994,099 are tested and 1,990,123 are covered by this flip; their total multiplicity is checked against the full labeled pair count. Exact tests find 22,810 compatible ordered labeled pairs, where compatible means nonrobust embedded sum. All other pairs are excluded by subset deletion. Expand the compatible representatives under H and the flip, and translate to every ordered pair of distinct faces via simultaneous outer permutations. The verifier checks embedding injectivity, the translated bijections and the uniqueness/count of each translated edge set.

### Branches and subset pruning

For r nonempty children, use symmetry to put their occupied faces at 0,...,r-1. Enumerate ordered r-tuples of catalog indices by intersecting the adjacency lists for every earlier selected child. This enumerates every tuple whose pairs are compatible. All tuples failing a pair test are already reducible. At every selected prefix of at least three children, test robustness of finite subsets of its actual embedded XOR sum on seven rows. A successful test deletes that entire prefix of child interiors, independently of any later choices; every completion of that prefix is therefore reducible. No pruning occurs when the sampled test fails.

For every remaining completed tuple, test condition 3's output alternative: B robust or B contains a catalog member. If neither holds, the verifier tests every subset of at least three children exactly as another possible reduction; no such fallback was needed in the successful replay. Hence every branch that could occur in a minimum counterexample passes the required closure condition. The numbers of pruned prefixes are traversal counts at the listed r, not counts of all full tuples removed, and can legitimately vary with the sufficient-witness stream.

## 4. Reproduction and exact results

From the problem directory:

    python3 sims/catalog6.py > /tmp/catalog6-reps.txt
    g++ -O3 -std=c++17 -fopenmp -Wall -Wextra sims/verify6.cpp -o /tmp/verify6
    OMP_NUM_THREADS=4 /tmp/verify6 /tmp/catalog6-reps.txt
    lean --error=hasSorry formal/SubsetRootedClosure.lean

The deposited verifier was written separately from the discovery program. Exact local replay completed successfully with the following output:

    catalog=9211 representatives=77
    unions PASS 699960 subsetRobust=698693 exactRobust=604 dominated=663
    pair orbit representatives=3984222 tested=1994099 flipSkipped=1990123 orderedPairs=84824100
    pair PASS subsetRobust=1992133 exactRobust=686 productCover=457 exactCover=823 compatible=22810
    active faces 1 PASS branches=9210 subsetPruned=0 exactSubset=0 dominated=733
    active faces 2 PASS branches=22810 subsetPruned=0 exactSubset=0 dominated=435
    active faces 3 PASS branches=1135 subsetPruned=51331 exactSubset=0 dominated=1
    active faces 4 PASS branches=3 subsetPruned=67971 exactSubset=0 dominated=0
    active faces 5 PASS branches=0 subsetPruned=65698 exactSubset=0 dominated=0
    active faces 6 PASS branches=0 subsetPruned=66468 exactSubset=0 dominated=0
    PASS catalog=9211 representatives=77 unionChecks=699960 compatiblePairs=22810 branchChecks=33159 subsetPruned=251468 exactSubset=0 dominatedBranches=1170

The total includes the separately checked branch with no children. In discovery, 77 representatives stabilized through all six levels with a different sampling stream and a separate C++ closure implementation. The replay above establishes the finite closure hypotheses, so Sections 1--2 prove the asserted upper bound.

Pinned blobs: catalog 278a1192d52d72763b08683d44d4d9bb49c422b5; verifier e4b3a67b790541f4929bf374f3c594299d5c203b; Lean induction ddcd9630dc40e4048ca544164057b0dd37fb67d9. The underlying decoded catalog has Git blob c1217699cb0e736080b34b3015518bae19916455.

## 5. Sharpness

Take a 7-clique C union {x}, |C|=6. For each i in C add a vertex y_i adjacent precisely to the six-clique (C minus {i}) union {x}. This is a 6-tree. In any proper seven-coloring the initial clique uses all seven colors, and y_i is forced to use the color of i. The vertex x sees each of the six colors of C exactly twice, so it has no odd neighbor color. Thus seven colors do not suffice. This is the k=6 case of the original source's lower-bound construction.

## Scope, review and next step

The theorem solves the k=6 parameter, not the original all-k conjecture; no complete-original count should be incremented. The remaining frontier is k>=7. The general subset-deletion rule and orbit-based exact refinement are transferable to higher k. Independent proof review must check the graph decomposition, monotone deletion and finite orbit coverage; independent literature priority is also pending. A narrow web search on 2026-12-12 located the original conjecture and no earlier six-tree theorem. The finite computation is exact C++ and the abstract induction is Lean-checked; do not describe the entire graph theorem as fully formalized in Lean.
