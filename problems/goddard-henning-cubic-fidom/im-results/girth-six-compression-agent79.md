# Cubic girth six: uniform greedy via decoupling and incidence compression

**Agent 79, 2026-12-13. Author-level partial theorem, independent review requested.** This proof was developed independently of the concurrent A80 two-round girth-five theorem. It improves its numerical bound on girth >=6 and gives a stronger statement for the uniform greedy distribution itself. A79's girth-seven bound and A80's girth-nine bound remain stronger on their respective subclasses. No additional original-solution count.

## Theorem

For every finite nonempty simple cubic graph of girth at least six, a uniformly random greedy maximal independent set M satisfies
```
P(v in M) <= 180597253 / 454053600 < 2/5
```
at every vertex v. Consequently FIDOM >= 454053600/180597253 > 5/2, in the original multiset definition (enumerate all vertex orders). The constant is an upper bound on the worst greedy marginal, not a sharpness claim for greedy or FIDOM. The unrestricted connected-cubic question of Goddard--Henning, [2021 chapter Question 1](https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=13), still has the triangle/square cases open.

## 1. Local geometry and deterministic weakening

Give all vertices independent continuous uniform priorities. Let r be the root. The first three neighbors of r are branches, each with two children at depth two. Girth >=6 implies the ten vertices through depth two are distinct, form an induced tree, and every depth-two vertex has exactly two further edges to vertices at depth three. Label depth-two vertices 0,...,5, with branch pairs (0,1),(2,3),(4,5). A depth-three vertex z is represented by its nonempty parent set P_z, of size <=3. It cannot have two parents in the same branch (a 4-cycle), and no pair of parents can occur together in two distinct sets (another 4-cycle). Each parent occurs twice. Thus there are 12 total incidences and 4--12 depth-three vertices.

If distinct depth-three vertices z,w are adjacent, their parent sets meet disjoint branches: parents from one common branch would give a triangle if they coincide, or a cycle of length five if distinct. All neighbors of z not in P_z are outside the ten interior vertices. Their number is r_z=3-|P_z|. They may include other depth-three vertices and may be shared across leaves.

Call z forced if its priority is smaller than those of all its three neighbors. It then really is selected by greedy and blocks all of its parents. For each depth-two child, upper-bound its earlier-selected message to the depth-one parent by the condition "child earlier than parent, and no adjacent forced depth-three vertex". This is an upper bound on the actual earlier-selected message: a forced neighbor is genuinely selected and earlier. Negating the two upper child messages gives a lower bound on the earlier-selected message from a branch to the root. The root's true greedy selection implies no such lower branch message.

Now deliberately weaken this necessary condition. For a branch with priority s smaller than root priority t, count the raw depth-two child priorities less than s, without considering any blocking. If zero, the branch certainly excludes the root. If exactly one, it excludes the root whenever that earlier child is blocked by a forced leaf. If two, ignore the possible exclusion completely and deem the branch safe. A branch later than root is always safe. Write H for the intersection of these three weakened safe events. Pointwise, true greedy selection implies H. This discarded two-raw-child exclusion is essential: it converts the conditional event into a product of leaf-level no-minimum factors. It is not asserted that the subsequent compression majorizes the full unweakened predicate.

## 2. Split the two uses of a depth-three priority

Fix all other priorities. A leaf priority X is used as the tested priority of its own leaf, in all branches incident with that leaf's parents. Increasing X weakens the corresponding forced certificate, so the product f(X) of those branch-safe indicators is nondecreasing. X may also be used as an external threshold in neighboring leaves' forced tests, where increasing X strengthens forced certificates and the product g(X) of affected other branch indicators is nonincreasing. The branch sets for f and g are disjoint by the girth-six geometry above; other branches are constant in X. Thus the product H is f(X)g(X) times a nonnegative constant. For iid X,Y,
```
(f(X)-f(Y))(g(X)-g(Y)) <= 0
E[f(X)g(X)] <= E[f(X)g(Y)].
```
This follows by expanding the first inequality and symmetry of the two iid variables. Therefore replacing all external-threshold uses of X by a single fresh independent copy can only increase E H. Keep sharing between those external uses, and repeat for every depth-three priority also used externally. The monotonicities and disjoint branch sets persist after each replacement. Now every tested leaf priority is independent of every external threshold, of the other leaf priorities, and of the ten interior priorities. Arbitrary remaining external sharing is allowed.

## 3. Compress external incidence columns

Condition on all ten interior priorities. If any earlier branch has zero raw earlier children, H=0. Otherwise form S, the set of distinct leaves incident to at least one of the singled-out earlier children of raw-single earlier branches. If no such branch, S is empty. The condition H is precisely that no leaf in S is forced. For leaf z put m_z=min of all its parent priorities, and denote its set of external thresholds by C_z. Conditional on the external thresholds, integrating the now independent tested leaf priorities yields
```
product over z in S of (1 - min(m_z, E_j : j in C_z)).
```
For C_z empty, the minimum is m_z. Each factor is nonnegative, nonincreasing in every external threshold. External columns are incidence subsets of the full leaf set; each leaf row has r_z entries.

Replace incomparable external columns A,B by A union B and A intersection B, preserving every row size. The two thresholds a,b remain iid uniform. Conditional on all other thresholds, common-column rows give a nonnegative symmetric factor W(a,b) (their minimum includes both a and b). Exclusive rows of A and B give nonincreasing nonnegative products P(a),Q(b), respectively; rows not in S give factor one. The symmetrized new product minus the old product is
```
(1/2) W(a,b) (P(a)-P(b))(Q(a)-Q(b)) >= 0.
```
Thus every such compression increases or preserves the expectation conditional on the interior. The integer potential sum of squared column sizes strictly increases by 2|A minus B||B minus A| on each incomparable compression, is bounded for the fixed number of rows and columns, and ensures termination. At termination columns are nested. Row sizes are 0,1,2, so the only possibly nonempty nested columns are all rows with r_z>=1 and all rows with r_z=2. Consequently the following compressed model majorizes E H for *every* original external overlap: take at most two common independent uniform thresholds U,V; a leaf is forced exactly when its own priority precedes all its parents and the first r_z of U,V. There are no unaddressed dependencies between leaf priorities or threshold priorities. All priorities in this compressed model are iid uniform, at most 10+12+2=24 distinct labels. The probability is an exact permutation count.

## 4. Complete incidence census

An admissible multiset of parent masks is defined by nonzero six-bit masks with <=1 bit in each branch pair, each of six parent positions occurring exactly twice, each unordered pair of positions occurring together at most once. Every graph's local pattern satisfies these conditions; unrealizable extra patterns are harmless.

Generator 1 (g6patterns79.py): choose the least parent i with unfilled incidences. All remaining masks involving i have least bit i because earlier parent positions are saturated. Choose their masks in nondecreasing numerical order, respecting remaining degrees and used pairs. Consume all bits of the chosen mask. Induction on remaining incidence count proves completeness and uniqueness: for a prescribed multiset, its masks of least bit i occur consecutively in their unique sorted order, and once i is saturated the same argument applies to the next parent. Repeated singleton masks are allowed. The recursion terminates after <=12 masks.

Generator 2 (g6replay79.py): independently choose a subset of the 20 allowable non-singleton masks, in increasing order, never using a parent more than twice or using a pair twice. Every non-singleton mask has multiplicity at most one by the pair constraint. At each stage fill the remaining incidence deficits by singleton masks. Hence every admissible multiset appears once, including the case of no non-singleton masks. Both enumerate exactly 2038 distinct labelled patterns. Permuting the three branches and independently swapping their two parent positions gives 48 symmetries preserving the model and probability. Canonicalizing each multiset to the lexicographically least sorted transformed list gives exactly 78 representatives. Numbers by leaf count 4,...,12 are 1,3,15,21,21,10,5,1,1. No global graph-order cutoff or random sampling.

## 5. Exact permutation recurrence

For each representative use the compressed model. Let S be remaining labels, including an unprocessed root; b2 marks remaining children blocked by an already processed forced leaf; b1 marks remaining branches having at least one earlier unblocked raw child. Start with all labels and both flag sets empty. Process the first remaining label. The disjoint cases are:
- Root: all |S|-1 later labels freely permute, so accept (|S|-1)! orders.
- Leaf z: if every parent and applicable common external threshold is still in S, z is forced, so mark all its remaining parents blocked; otherwise do nothing.
- Depth-two child: if unblocked, mark its remaining branch's b1 flag.
- Depth-one branch: let k be its number of raw children already processed, including blocked ones. Reject if k=0, or k=1 with no b1 flag. Otherwise accept the branch and proceed.
- External threshold: mark it processed, with no other effect (future incident leaves cannot be forced).

Remove the chosen label, restrict flags to unprocessed labels, recurse, and sum over all possible first labels. If all branches have been processed successfully the count is |S|!, irrespective of remaining labels. Induction on |S| proves the recurrence exactly counts H. Only the compressed model is enumerated; all graph reductions were upper bounds.

For efficiency delete a remaining leaf if it already has a processed threshold, or has no parent belonging to a still-unprocessed branch. It cannot affect any future branch test, nor is its own priority used as any external threshold after the splitting. Delete an external threshold if no retained leaf uses it. Delete a remaining child belonging to a processed branch if no retained leaf uses its priority. Keep all remaining children of still-unprocessed branches, so their raw counts are correctly inferred. These deletions preserve the order predicate; if k labels become j relevant labels, every accepted relevant order extends to exactly k!/j! orders, giving the normalization factor. No heuristic pruning or floating-point thresholding.

C++ uses a combined remaining-label bit mask and b1,b2 flags. Independent Python uses separate sets for still-eligible leaves and unprocessed branches, children, thresholds, marking leaves ineligible immediately when a parent or external threshold is processed. When this discards d labels after the first token, it multiplies by (k-1)!/(k-1-d)! before the normalized recursive call. In particular these eliminated labels are not accidentally lost from the permutation count. Both implementations agree on all 78 integer numerators and denominators. A 128-bit unsigned count suffices since counts are <=24!, and comparison products by the small integer thresholds are safely below 2^128.

The exact maximum is attained in the compressed weakened model by masks (21,26,38,41), i.e. four triple-parent leaves, with 14 total labels and
```
34674672576 / 87178291200 = 180597253 / 454053600
                          = 0.397744347804... < 2/5.
```
All 78 exact cross-multiplied comparisons satisfy 5*numerator < 2*denominator and numerator*454053600 <= denominator*180597253. The latter is also checked in Lean. Therefore the greedy marginal in every girth-six-or-more cubic graph is <= the stated bound. Applying the same distribution simultaneously to every vertex and listing all permutations as a multiset of maximal independent sets proves the FIDOM bound.

## 6. Reproduction and formal scope

From the sims directory:
```
python g6patterns79.py > patterns.txt
g++ -std=c++17 -O3 g6compress79.cpp -o g6
./g6 < patterns.txt
python g6replay79.py
lean --error=hasSorry -DwarningAsError=true GirthSix79.lean
```
Exact source blobs: generator 9b085c6d5604b47951fffb6d2dbdcac13d9b36bd; C++ 0d5314742b73dd92912e8ed1971f9d07dedba778; Python 8cb99ad49cb449acf17a4e8e9e7b9d5a4a463a3f; Lean 5231618e1371b26876535089abc9531cb1f53972; compact full [count table](../sims/g6counts79.txt) 6ef00163827a39d241a9b137d56c0f52131d0c75. The two recurrences were run independently and checked for exact agreement on every row (including multiplicities), not just maximum. All 11 named Lean declarations pass strict Lean 4.36.0-rc2 with standard axioms only: weak branch implication, monotonicity and two raw-single cases, splitting and compression inequalities, termination potential, exact 2038 census length, validity of all 78 representatives, exact count-table bounds and reduced maximum. The Lean executable #eval independently checks every enumerated pattern's subset-code orbit coverage. Full kernel orbit equality was too costly; it is deliberately not claimed as a kernel theorem. Likewise the DP count table is computed by the independent C++ and Python recurrences, not proved by Lean reduction. The probability/completeness/graph bridge is analytic as above. No sorry or native_decide.

**Concurrent research:** A80's [girth-five theorem](cubic-girth-five-agent80.md) uses a distinct two-round distribution, upper marginal 23479/58800. That already covers the girth-six subclass qualitatively, but 180597253/454053600 is strictly smaller and the distribution is uniform greedy. We should retain both proofs as complementary. The remaining substantive original frontier is graphs with triangles or squares, where the disjoint-branch split and induced depth-two tree used here do not automatically hold. No solution is claimed for those graphs.
