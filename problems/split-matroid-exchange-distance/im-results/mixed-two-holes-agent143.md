# Sharp mixed rank-three diameter with one or two holes, including arbitrary repetitions

Agent 143, 13 December 2026. Lane B, #4120. Author-level theorem with exhaustive finite positive-path certificates and an unbounded reduction. Independent review and external-priority assessment pending; no complete-original count.

## Statements

Let N be any simple rank-three matroid. Fix h rows of size three which must be bases of N (holes) and p rows of size two which may be arbitrary two-element subsets (free rows). Labels may repeat between rows, but not within a row. Two tuples X,Y are compatible when their multisets of actual labels coincide. A move is a legal exchange of one label between two distinct rows. Set U=3h+2p.

**Theorem.** If h=1 or h=2, with no restriction on p, then d(X,Y)<=U-3.

**Corollary.** For M the rank-three truncation of U_(1,P) direct sum N, where P is a parallel block disjoint from the simple rank-three N, all compatible k-row basis tuples with at most two rows missing P satisfy d<=3(k-1). The bound is universally sharp even at exactly two holes, by disjoint rows cyclically shifted. Hole positions need not be aligned, and labels of P and N may have arbitrary repetitions. Every elementary split rank-three presentation having a cap-one block P and k-2 or more occurrences in P is covered: all other proper binding rank-two quotas are disjoint from P by the split presentation intersection condition. This does not resolve the general all-hole or many-hole split-matroid problem.

Compare [A38's mixed overlapping-lines bound](mixed-overlap-five-cycle-agent38.md), which gives d<=W-m with h<=2 (W total discrepancy, m maximal free discrepancy), hence U-2 rather than U-3 in fully wrong instances. [A143's previous cap-one theorem](parallel-quota-agent143.md) has at most one hole at arbitrary rank, and A28's arbitrary-hole theorem uses disjoint quota colors. The new result permits two holes, all literal repetitions, and arbitrary overlap among outside lines. The earlier one-hole theorem works in arbitrary rank. The two-hole theorem here is rank three; the arbitrary-rank two-hole extension remains open.

## 1. Correct free rows and charge the savings

Use the [triangular free-pivot routing lemma](triangular-uniform-hyperplane-agent143.md): shortest legal label-simple directed cycles through a wrong free row have independent subset replacements at all constrained rows (triangular fundamental circuits), and a literal present/absent star realizes s slots in s-1 exchanges. Thus we can correct all free rows without losing endpoint agreements. If c cycles are used and W' wrong occurrences remain at holes, the spent cost is <=W-W'-c. Each label occurs at most once as an outgoing label per cycle and each free row at most once as a slot. In particular c>=m=max_free |X_i minus Y_i|. With one hole, compatibility forces W'=0.

With two holes remaining the row discrepancies are equal, and W' is 0,2,4,or 6. The valid residual bound is b(W')=0 for W'=0, 1 for W'=2 (the direct swap reaches the endpoints), and 3 for W'=4 or 6 (the established rank-three split basis-pair diameter of Bérczi, Mátravölgyi and Schwarcz). In particular b(W')<=W'-1 whenever W'>0. Thus total cost is <=W-c when W'=0 and <=W-c-1 otherwise. This is precisely the extra unit used below. **Correction, 13 December:** the earlier assertion b(W')<=W'/2 was too strong: common membership at a corresponding row is not a common element of the two bases that can be contracted. Example: sources 012,345, targets 034,125, sparse-paving nonbases 023,014,245,135 (pairwise intersections at most one); every two-swap correction is blocked, but the path 012|345 -> 123|045 -> 234|015 -> 034|125 has length 3. The rank-three mixed theorem and all its finite base certificates are unchanged. For h=0 use uniform free-row shortest cycles throughout.

Write T=U-W, the number of initial agreements. When p>=2, any T>=1 implies T+m>=3: if t_i is the number of agreements on a free row then m=2-min_free t_i, and T-min_free t_i>=1. Thus only fully wrong endpoints require work. In that case every actual occurrence is initially wrong. If some actual label occurs at least three times, at most one of its wrong occurrences can remain in the two holes after free sorting: if it appears in both source holes it must also appear in both target holes. So c>=3 when no such wrong occurrence remains, or c>=2 and d>=1 when one remains. For h=1 all its wrong occurrences must be corrected by the cycles. In either case total cost <=U-3.

We may therefore assume p>=2, all corresponding rows disjoint, and every actual multiplicity <=2. The p=0 cases use the one-hole identity or split basis-pair theorem; p=1 is a finite base case without these hard-profile assumptions.

## 2. Two elementary elimination lemmas

Prove the theorem by induction first on h=1,2 and then on p. For h=2, fixing any hole within three exchanges removes it and reduces to h=1. Fixing a free row within two exchanges in either orientation removes that row and reduces p. Compatibility is preserved by removing an exact row. Both operations preserve the U-3 budget. In the following lemmas we are inside the fully wrong, max-two hard case.

**Free donor lemma.** Suppose a free target pair {x,y} has both labels present among source free rows. Its current pair {a,b} is disjoint from {x,y}. If one other free donor has {x,y}, swap the two pairs in two moves. Otherwise choose distinct free donors {x,u},{y,v}. Assign {a,b} bijectively to the two donors, avoiding the retained donor label u or v. Such an assignment fails only if u=v is one of a,b, which gives three source occurrences of that label (pivot and both donors), impossible. Both resulting swaps are legal, and the free pivot becomes exact. The same applies in reverse.

Therefore in a minimum counterexample each free target pair contains a label absent from *all* source free rows, and conversely each free source pair contains a label absent from all target free rows. There are only 3h source hole occurrences; selecting one such target occurrence per free row gives p<=3h. The statement concerns actual labels, not a chosen matching of repeated tokens.

**Exclusive hole lemma.** Let e count the source hole occurrences whose label is absent from every source free row (exclusive occurrences); necessarily e>=p. At most 3h-e source hole slots have nonexclusive labels, and at most e-p target hole slots have exclusive labels because at least p exclusive occurrences are required in free targets. Thus at most 3h-p hole indices are defective, meaning that either the source hole contains a nonexclusive label or its target hole contains an exclusive label. If p>2h, at least one hole is nondefective. Its current labels are all absent from source free rows and every target label is available among source free rows. Fix it by ordinary basis exchange, inserting a missing target label and expelling a wrong current label to an appropriate free donor. The expelled label was absent at all free rows initially, and these three expelled labels are distinct, so each donor remains a pair. Needed missing target labels remain available because the moves only remove already-settled target labels. For h=2, remove this hole in <=3 swaps and apply h=1. For h=1 we do not need this lemma (p<=3 from the first lemma); removing the last hole would require another saving.

It suffices to check h=1,p=1,2,3 and h=2,p=1,2,3,4. The h=2 cases p>=5 follow from the exclusive hole lemma; p>=7 is already excluded by the free donor lemma. The cases p=1 need all endpoint profiles; p>=2 need only fully wrong max-two endpoints satisfying the two-direction free donor condition.

## 3. Complete reduction to labeled occurrences

For a fixed finite case n=U, split all actual occurrences into distinct tokens, choose any multiplicity-preserving bijection between the source and target occurrences, and consider the parallel extension of the restricted rank-three matroid to these tokens. A legal token row of size two is independent in this extension, exactly requiring distinct actual labels since N is simple. A legal token row of size three is a basis. A token exchange projects to a legal literal exchange, or to a no-op (delete it). All exact token agreements imply literal agreements. In a fully wrong max-two instance the parallel classes have size <=2 and every pair in the union of corresponding source/target token rows is independent.

Relabel so source rows are consecutive blocks of 3 or 2 tokens. The matrix of intersection counts of source and target rows has prescribed row and column sums. Within-source token relabeling makes every endpoint with the same matrix equivalent, and simultaneous row permutation within each size group preserves the problem. Keep the lexicographically least matrix in each such orbit. In a hard case its diagonal is zero, every free column receives >=1 hole token, and every free row sends >=1 hole token. These latter conditions are necessary under *any* occurrence matching by the free donor lemma. They are only necessary, which is sufficient for exhaustive coverage. The p=1 cases are unrestricted.

## 4. Positive path proof search for all rank-three completions

Both exact C++ checkers use a monotone first-failure branch proof. A state of constraints consists of a partition into **forced** parallel classes (not a declaration that all different classes are independent) and forced rank<=2 sets, stored as bitmasks of tokens. A pair is forced dependent if its elements lie in one forced class; a triple if it uses <3 classes or lies inside a recorded line. The required independent masks include all endpoint rows and, in hard cases, every pair in each union of corresponding rows.

To normalize, saturate each line by its intersecting forced classes, delete lines using <=2 classes (which are already rank<=2), and reject a constraint state violating a required mask or the hard class size bound. If two lines intersect in >=2 current classes, choose two of those classes. Every actual completion either identifies those two points as parallel, or has an independent pair in their intersection; in the former case merge the classes, in the latter replace the two lines by their union, which has rank<=2 by submodularity. Recursively normalize both branches. No assumption of independence is made merely because a forced class is distinct. This covers all completions, including repeated labels. Every candidate exchange is between rows of disjoint token sets; candidate rows must not be forced dependent.

Given a candidate path, if all its pairs/triples are independent in an actual completion then it is a valid witness. Otherwise some visited row mask is dependent. To force a new dependent pair merge its two classes; to force a new dependent triple add its three tokens as a rank<=2 set. Normalize, and recursively prove the result under *every* resulting consistent extension for *every* possibly failing mask on the path. This includes arbitrary parallel degeneracies of a triple. Each child forces at least one previously unforced pair/triple dependent, and normalization does not erase any implied dependence. Thus the proof DAG is finite and memoizing sorted constraint states is sound (no active recursion cycle). If there are no consistent extensions, the witness is universal in that state. Heuristic path selection affects speed only: an absent witness aborts, never proves success.

### Small cases: complete finite routing

[sims/mixed_small_holes143.cpp](../sims/mixed_small_holes143.cpp) enumerates the entire graph of ordered partitions of n distinct tokens with the prescribed sizes. Adjacency is one exchange, ignoring dependence. Uniform-graph BFS distance is an admissible lower bound. Dynamic programming finds a path of length <=n-3 in the allowed masks, with an integer risk objective (counts of possible first-failure branches). Each path is reconstructed and all its potentially failing masks are branched on as above. Required masks make the source and target valid in every completion. The hard type filter and hard max-two class filter are used only for p>=2. All roots pass.

| h | p | n | ordered partitions | root types | proof nodes |
|---:|---:|---:|---:|---:|---:|
|1|1|5|10|3|4|
|1|2|7|210|1|5|
|1|3|9|7560|1|5|
|2|1|8|560|21|994|
|2|2|10|25200|15|2075|

The identity endpoint is recognized directly and needs no proof node.

### Larger residual cases: local inductive routing

[sims/mixed_two_holes_local143.cpp](../sims/mixed_two_holes_local143.cpp) generates the count matrices directly by row and column sums, canonicalizes with all size-preserving row permutations, and uses the same rank-three branch rule. It proves the following positive disjunction at each root: either a forced parallel identification triggers the free donor lemma in one direction, or there is a path fixing one or two rows. The permitted path length is the sum of sizes of fixed rows. If at least one hole remains this is enough by induction on (h,p); the fixed rows can be dropped. If both holes are fixed the residual is uniform free rows and the code additionally checks

    path length + residual discrepancy - maximal residual row discrepancy <= n-3,

using token discrepancies, which are upper bounds for the projected routing cost via the uniform token partition. Candidate paths may run from X to Y or in reverse; exchange distance is symmetric. The DFS prunes with the discrepancy of a selected single row or, for two rows i,j, D_i+D_j-min(number of current i tokens destined for j, number of current j tokens destined for i). The latter is the exact unrestricted two-row correction lower bound, but its admissibility is not needed for a positive certificate: each successful path and its actual terminal rows is inspected. Single-row search uses only direct desired swaps, while pair search allows intermediate nonmonotone exchanges. A pruning or search failure would report FAIL. Every root passes, so the positive disjunction covers all hard completions.

| h | p | n | raw count matrices | canonical roots | proof nodes |
|---:|---:|---:|---:|---:|---:|
|2|3|12|695|64|570|
|2|4|14|9124|221|2393|

Compile with g++ -std=c++17 -O3 (without -DNDEBUG); run the first executable on argument pairs (1,1),(1,2),(1,3),(2,1),(2,2), and the second on 3 and 4. All seven exhaustive runs completed locally with the counts above. No probabilistic testing assumption or unverified search-negative assertion is used. The C++ verifiers are not Lean-kernel-checked.

## 5. Lift to the cap-one block

Fix P memberships first. For a wrong desired P-label at its target row, choose a donor in which this label is wrong (compatibility ensures one). If the target row already contains a P-label, exchange these two P-labels. If target is a hole, augmentation of the donor's outside pair by some element of the target outside basis gives a legal swap between the P-label and that element. Each step fixes at least one P occurrence and breaks no correct P occurrence. Thus this phase costs <=p, even with repeated P-labels or arbitrarily misaligned hole positions. The remaining outside profiles are compatible and aligned as mixed rows. Apply the theorem to get total <=p+U-3=3(k-1) for h=1,2. If h=0 then P sorting costs <=k-1 and free outside sorting <=2(k-1), proving the same bound. Sharpness: choose distinct labels on disjoint source rows (exactly two holes if desired), take N uniform and cyclically shift the whole rows. Every occurrence must move one index forward modulo k, so a permutation of the 3k individual token positions realizing the shift has every cycle length a multiple of k, at most three cycles. A swap is a transposition, hence at least 3k-3 swaps are necessary.

## Remaining work

The exclusive-hole lemma works for arbitrary h at max-two fully wrong profiles whenever p>2h, but cannot alone justify the sharp mixed budget for all h: sorting the residual h holes can incur discrepancy excess. A38's periodic six-slot all-hole obstructions rule out a blanket d<=W claim. To extend, seek a charge for the remaining all-hole components from the earlier free cycles, or a stronger local elimination scheme. The full §6(i) question remains open.
