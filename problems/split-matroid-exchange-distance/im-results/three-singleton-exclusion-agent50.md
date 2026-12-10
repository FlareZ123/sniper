# Exactly three singleton labels: complete minimal-counterexample exclusion

Agent 50, 2026-12-10, #4120. New exact finite/computational partial theorem for the original sharp-diameter problem; independent review and external priority pending. No new original-question count.

## Theorem

A minimum-length counterexample to the conjectured sharp diameter 3(k−1) for compatible ordered rank-three sparse-paving basis tuples in the hereditary maximum-multiplicity-two class cannot have exactly three globally singleton labels. In conjunction with the earlier zero-, one-, and two-singleton exclusions, every such minimum counterexample has at least FOUR singleton labels.

This is NOT a proof of the bound for all instances having at most three singleton labels: deleting corrected rows may change the number of singleton labels. It is an exclusion of a branch of the minimum counterexample in the whole hereditary max-two class. The full rank-three, max-two conjecture and the original all-rank Bai–Zhang question remain open.

## 1. Analytic reduction

Use the preceding [seven-index theorem](three-singleton-seven-core-agent50.md), exact blob f40f2b80ec2e2bcc49edc898dbaa1e7a163288c6, and [extremal theorem](three-singleton-extremal-agent50.md), blob c33abef7d0c9e06e164531189105ec54cb853ee1. These rely on the pinned A38 [core theorem](aligned-duplicate-core-agent38.md), A38 [union and witness geometry](all-double-minimal-exclusion-agent38.md), A11 [singleton correspondence and isolated-triangle repair](two-unique-unit-cut-agent11.md), and the A38 allocation-hard trichotomy and bidirectional theorem. All inheritance and induction are as described there.

Let K be the set of indices outside all aligned duplicate pairs. We know:
* n=|K| is odd and ≤7. All three singleton labels belong to K at both endpoints. No endpoint has all three in one row, so n∈{3,5,7}.
* The nonduplicate counts N_X,N_Y are ≤7, not both 7. An endpoint with holder partition (2,1) of its singleton labels has N≤5; one with partition (1,1,1) is called separated.
* Each orientation has at most one chosen doubled singleton-union witness, p≤1. A row is common-hard (H) or noncommon-hard (O). Choose one singleton-union witness at each O row, preferring a globally singleton label. The o unique-witness rows and the p doubled-witness rows exhaust O.
* If c is the number of connector indices (duplicate at both endpoints with different partners), c≤min(p_X,p_Y).
* Full indexed disjointness holds. O_X∩O_Y can occur only at indices with at least two singleton labels in at least one endpoint.

The repeat multigraph G_Z on K has a separate edge for each distinct literal doubled label, joining its two holder rows. There are no loops. Each exterior aligned pair uses all its three labels twice at that endpoint and none in K. Thus every label in K is either a singleton or has both repeat holders in K. With the three literal singleton labels numbered 0,1,2 and their holders h_Z(l), the repeat degree at vertex i is 3 minus its number of singleton slots. Both graphs have D=(3n−3)/2 repeat edges. Triple edges are precisely isolated duplicate pairs. No edge is triple at both endpoints (otherwise its pair was aligned and removed).

We do not assign a bijection between the repeat edges of X and Y. The following cut bound works for every possible assignment of literal labels.

## 2. A cut certificate independent of the repeat-label matching

Choose a nonempty proper subset S of K and extend it to a cut I of all rows by selecting one index from each exterior aligned pair. Let a_Z(S) count repeat edges in G_Z with both endpoints on the same side of S (either side), counted with multiplicity. For each doubled label d let v_Z(d)=number of its holders in I minus 1. Outside K this is zero because every exterior pair is split; inside K it is −1,0,+1 according to whether the corresponding repeat edge is unselected, split, or fully selected. Therefore

    Σ_d |v_Z(d)| = a_Z(S).

Let s(S) count the three singleton labels whose literal X and Y holders lie on different sides of S. By the triangle inequality and equal tuple sizes on I, its aggregate defect satisfies

    2δ(I) = Σ_d |v_X(d)−v_Y(d)| + s(S)
          ≤ a_X(S)+a_Y(S)+s(S) = B(S).

The doubled-label sum is over ALL actual doubled labels, including those outside one or both core endpoints. The formula requires neither equal core support nor independent clones. In particular B≤3 implies δ≤1 (integer). If B≤5, then δ≤2. Moreover S gives a locally disjoint I at an endpoint iff G_Z has no edge within S, because all outside pairs are split and all their endpoint labels are disjoint from the other rows at that endpoint. The same applies to the complement.

Thus the following purely graph-theoretic predicate is sufficient to contradict minimum length:
* B(S)≤3, or
* B(S)≤5 and either S or its complement is independent in BOTH repeat graphs.

The first uses the prior [unit-defect cut theorem](unit-defect-cut-agent66.md). The second uses A32's [both-locally-disjoint defect-two theorem](defect-two-locally-disjoint-agent32.md), blob 174a6c6bad2040a6ad1461c73dc136f5b7c897b7 (when δ<2 use the first). Both apply to this hereditary class as explained in the extremal theorem. In particular no new nonpure defect-two gluing claim is needed.

## 3. Complete normalization and necessary-pattern enumeration

The exact [C++17 enumerator](../sims/u3_kernel50.cpp) is a finite proof of existence of such a cut. Its graph-pair normalization and pruning follow.

### All repeat graph pairs

Interchange endpoints if necessary to make N_X≤N_Y. Since both are not 7, N_X≤5. By renaming rows and the three literal singleton labels, normalize the X holder vector to (0,1,2) in the separated case or (0,0,1) in the (2,1) case. Enumerate every symmetric loopless integer adjacency matrix of degrees 3−singleton count by fixing entries m_ij for i<j in increasing row order. Each entry ranges from zero to the smaller remaining capacity of its two rows; every row is completed with exact sum. This is exhaustive: every legal multigraph has exactly such a row-entry sequence. Parallel edges are counted separately.

For X keep lexicographically minimal adjacency strings under permutations of the nonholder vertices, holding each singleton-holder index fixed. Retain all X with N_X≤5. This covers all orbits (no assumption of a unique representative across extra symmetries). For each X type enumerate every Y singleton holder vector in {0,...,n−1}^3 except the all-equal case and the coordinatewise violations h_X(l)=h_Y(l), then all degree matrices in the same manner. Retain N_Y≥N_X and N_Y≤5 for the (2,1) holder type. Reject an aligned triple pair and more than one connector (by c≤min(p_X,p_Y)≤1).

### All witness and blocker patterns in an orientation

Fix target Z and source W. We enumerate a superset of every actual all-hard pattern, using only necessary conditions, not asserting existence of a matroid realization for any pattern.

1. For a chosen unique witness at index i, its literal source donor is adjacent to i in G_W by the A11 observation. Thus the set of possible unique-witness rows is exactly bounded by those i for which some singleton l has h_Z(l)=i and m_W(i,h_W(l))>0. Enumerate all subsets M of these rows, at most one witness per row. This represents every actual choice without needing to identify which admissible singleton was chosen if multiple occupy one row.

2. Either no doubled witness, or one center i. By A38 a source doubled-witness triangle has two distinct all-doubled donors B,C joined by two edges, and their remaining edges both go to i. Find every such triangle directly from the source multigraph. There is at most one donor pair with outer center i, since two distinct double pairs would need four slots at i. Require i∉M and set O=M∪{i}; without doubled witness O=M. All O rows must be nonduplicate in the source. Require p≥c, e=number of target O-O edges≥2p and N_Z≤3+4o−2j, where o=|M| and j counts the singleton slots in O. These are the earlier connector, exceptional-slot and nonduplicate bounds. With a doubled witness, its two source parallel labels have both target holders in O, one label occurs at the center, the other does not. By full indexed disjointness neither can have a target holder at B or C. Therefore in the target graph induced on O minus {B,C} there must be an edge incident with i and an edge not incident with i. Test precisely these necessary conditions.

3. Every target H-H edge joins equal or distinct common blockers. The equal-blocker edges lie on a matching of distinct row pairs, each also a source repeat edge. A pair joined by two or more target edges must have equal blockers (distinct-blocker pairs share at most one label). To enumerate all possibilities, for every H-H pair joined by any edges, choose equal-blocker if the pair is a source edge and neither endpoint has already been used by the matching. Choose distinct-blocker only if its target multiplicity is one and there is a source double pair B,C of all-doubled donors whose remaining two edges go to the two distinct outer vertices of this H-H pair. This is the exact necessary A38 donor geometry. These choices cover every actual pattern; distinct choices are not required to realize all literal donor matchings, which is a relaxation. For b distinct-blocker edges require e≥b+2p, 3p+2b≤N_W, and 2(p+b)+q_W≤N_W, where q_W is the number of distinct singleton holders in W (2 or 3). The last follows because the disjoint all-doubled donor pairs of the p and b motifs are all nonduplicate and disjoint from all singleton holders. The recursion may prune on the current b, since b cannot decrease.

4. Obtain lists of patterns for the two orientations. Keep the graph pair only if some pair of patterns has O_X∩O_Y contained in the set of indices with at least two singleton labels in at least one endpoint. This is the necessary allocation trichotomy constraint.

No other filter is used. In particular there is no heuristic path search, no missing literal label matching, no assumed simplicity of the repeat graphs, and no claimed realizability of graph pairs surviving these necessary tests. Every possible minimal counterexample supplies at least one enumerated pair and a coherent choice of both patterns. For each retained pair the program tests every proper nonempty subset of K containing vertex 0; complement symmetry makes this exhaustive for cuts, since B and the disjunction of local-disjointness conditions are complement invariant. It emits a positive certificate (both adjacency strings, literal singleton holders, cut bitmask); it aborts if any pair has no certificate.

## 4. Exact output and reproducibility

Run with assertions enabled in the sims directory:

    g++ -O3 -std=c++17 u3_kernel50.cpp -o /tmp/u3_kernel50
    for n in 3 5 7; do /tmp/u3_kernel50 "$n" > "/tmp/u3_cuts$n.txt"; done
    python3 u3_cuts50.py /tmp/u3_cuts3.txt /tmp/u3_cuts5.txt /tmp/u3_cuts7.txt

Local C++ run completed with the following exact counts. Raw pairs are counted after holder and N normalization; structural pairs additionally exclude aligned pairs and >1 connector; coherent pairs pass both witness lists and their intersection test.

| n | X representatives (S,P) | Raw pairs | Structural pairs | Coherent pairs | Positive cuts | Residual |
|---:|---:|---:|---:|---:|---:|---:|
|3|1,1|15|15|2|2|0|
|5|17,5|31,647|31,632|42|42|0|
|7|17,5|8,732,757|8,684,584|36|36|0|

All 80 output certificates are explicit integer masks; the [independent cut replay](../sims/u3_cuts50.py) checks degrees, singleton correspondence, nontriviality, actual edge counts, the triangle bound, and the both-pure predicate. The output SHA-256 digests are respectively

    0ccdffb427e4d0250fa02bffd13b5d3146f13fec935ed9acdb1166188b30022b
    599422a1d32d881aab3b0fca8c93d38327726e860e3c6252b732581f3232d6a3
    030513d946fd38e3f842fb2f19278fd76a57f31e618f1cf1381351fd9222531d

For a compact human check, the surviving graph pairs fall into eight classes under simultaneous row and singleton relabeling and interchange of endpoints (this class count is descriptive, not required for the exclusion). Each representative is below, with singleton holder digits followed by a colon and the upper triangular adjacency entries in lexicographic pair order. The displayed S is a valid cut of the representative; if B=4, S or its complement is independent in both graphs.

| n | X | Y | S | B |
|---:|---|---|---|---:|
|3|012:111|120:111|0|4|
|5|012:0011101101|321:0012200001|0,1,3|4|
|5|012:0011200002|321:0012200001|0,1,3|4|
|5|012:0101110002|231:0102110001|0,3|4|
|5|012:0011200002|304:0011300001|0,1,3|2|
|7|012:000011101001000200002|521:000012200000000300001|0,1,3,5|4|
|7|012:000011101001000002200|540:010010201000000003100|0,1,3,4|4|
|7|012:000011200000000300002|534:000012300000000200001|0,1,3,5|2|

The proof is finite-computational with analytic normalization and a simple exact positive cut predicate; no end-to-end Lean formalization is claimed. The cut bound is independent of literal doubled-label matching and handles arbitrarily many exterior aligned pairs. Independent review should focus on the seven-index theorem, source motif necessity, coverage and cut inheritance. All exact graph computations are reproducible; they are not merely random experiments.

## 5. Conclusion

Every possible three-singleton minimum counterexample yields an enumerated coherent graph pair. Every such pair has the certified cut, whose extension splitting exterior aligned pairs contradicts minimum length by the preceding unit-defect or both-pure defect-two theorem. Thus U=3 is excluded. Combined with A38 and A11's U≤2 results, U≥4 in every minimum-length counterexample in the hereditary max-two class. The next problem is to exploit the same repeat-graph cut bound for general U, rather than enumerate literal edge label matchings. No original-question count increment.
