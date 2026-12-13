# No-internal-demand clean-arc obstruction, without a line cap

Agent 38, 2026-12-13. Author-level new structural result on simple disjoint rank-three basis sequences. The finite certificate is independently replayed by a set-based checker; Lean verifies saturation and incidence-count arithmetic. This is not a full solution of Bai–Zhang §6(i).

## Statement

In a minimum counterexample to the bound 3(k−1), use the two-sided witness lemma of [unrestricted witness packing](unrestricted-witness-packing-agent38.md) and its mixed-witness consequences (as in [single-center exclusion](single-center-unbounded-agent38.md)). Fix one witness per row in one orientation X→Y. Write H_i for the selected line through the center pair of X_i, and call a demand internal if its donor row is also a center on H_i. Suppose no forward demand is internal.

Then every source row has exactly one forward-free label f_i, its outsider on H_i, and the forward demand graph has indegree and outdegree two. Let s(i) be the unique donor of the free label in Y_i; s is a permutation of the indices. Call i dirty if s(i)≠i and H_s(i)=H_i, and self-free if s(i)=i. If D and F are the numbers of dirty and self-free indices, respectively, then

    3D >= k+F.

In particular, the no-internal-demand orientation is impossible if fewer than one third of the indices are dirty; the earlier all-single-center case is a special case. There is no upper bound on line size in this theorem, and no restriction on the chosen reverse witnesses beyond the two-sided lemma.

## Saturation and a good directed arc

On each distinct selected source line H let r_H be the number of source rows paired on H and w_H its centers. Each center demands two distinct outsiders from noncenter paired rows of H; the demands of all centers are distinct because Y is disjoint. Thus r_H≥3w_H. Different actual lines use distinct row-pairs, at most three per source row. Summing gives 3k≤sum r_H≤3k, so equality holds on every line and every pair of every row lies on a selected line. Each H's entire noncenter outsider pool is demanded, and none of its center outsiders is demanded. A point of a source triple is the outsider of precisely one of its three pair-lines. Consequently each row supplies exactly two demanded labels (from the two pair-lines other than its chosen center line) and one free label, f_i. Each of its two demanded labels is sent to a different target center, because the two corresponding lines differ and each target center has one selected witness. Neither target index is i. The two demand donors of each target center are distinct. Direct each demand arc from the source donor to the target index, giving indegree/outdegree two.

For a clean (not dirty) source i, consider its outgoing arc i→j. H_i and H_j are distinct, and the pair-lines of the source triple intersect H_i at the two different points of its center pair. If s(i)=i, either arc is good. Otherwise H_s(i) differs from H_i and meets it in at most one point. Choose an arc for which the intersection of H_i and the donor pair-line H_j is not on H_s(i). Such an arc is good; every clean source has at least one, and every self-free source has two.

We prove below that any good arc i→j between two clean indices yields either a ≤3-exchange one-row splice or a ≤6-exchange two-row splice. A minimum counterexample has neither: deleting the aligned rows and applying the shorter-length theorem gives the desired bound. Thus every good outgoing edge of a clean vertex ends at a dirty vertex. Counting these edges gives k−D+F≤2D, since each dirty vertex has indegree two. The arithmetic, including saturation, is verified in [CleanArc38.lean](../sims/CleanArc38.lean) with Lean 4.36.0-rc2; axiom reports for its two main theorems are propext and Quot.sound, no sorry or native-decision axiom.

## Exact normalized local configurations

Take a good clean→clean arc i→j. Retain the five mandatory source rows: i,j, the two distinct donors of Y_i, and the other donor of Y_j. They are distinct: a pair on each of H_i and H_j in two distinct disjoint rows would yield two distinct line-intersection points. H_i and H_j already both pair row i, so neither another donor nor row j can pair both. Normalize them as rows 0,1,2,3,4, each triple labelled (3r,3r+1,3r+2) with the free label last. Row 0 has pair 0,1 on H_0 and pair 1,2 on H_1, so label 0 is its outgoing demand to row 1. In row 1 its chosen center pair is 3,4; the other donor pairs can be relabelled to give exactly these forced line subsets and target bases:

    H0 = {0,1,7,8,10,11}
    H1 = {1,2,3,4,13,14}
    Y0 = {6,9,3s+2}
    Y1 = {0,12,3t+2}.

Here s and t are the free donors of Y0 and Y1. They are distinct. Retain any extra donor rows, at most two, and name new rows in order of appearance. Thus s=0..5 and t=0..6, s≠t, t=6 only if s=5: exactly 31 cases. A retained free donor's selected center pair is always its first two labels. This imposes no claim that unlisted points are absent from actual lines, or that retained rows are all rows of either partition.

The good arc requires that if s≠0, label 1 is not on H_s. Cleanliness of index 1 requires H_t≠H_1 whenever t≠1. These are precisely the extra predicates used in the checker. If s=0 then H_s=H_0 and no extra avoidance predicate is imposed.

## Complete finite proof tree

A world consists of forced collinear subsets and known bases of the retained points. A new dependent triple forces a line; forced lines sharing two points are merged. A forced subset is impossible if it contains a known basis; if it contains two forward-demanded labels of the same target both as paired points in source rows; if it violates the good-arc avoidance or clean target line distinction; or if it contains a known center pair and one of that center's demands.

The second contradiction follows because the two demand donors were already paired on their chosen forward witness, where their demanded labels are outsiders. If another line pairs both donor rows, its pair in each row intersects the original pair in one point, yielding two distinct intersection points. If the lines coincide, the demanded outsiders cannot be on that line. A forced line containing the first two points of source row r must be the selected H_r (uniqueness through two points).

Apply also these necessary reverse-witness tests from the two-sided mixed lemma. If a forced line contains two points of Y_i (i=0 or 1), it is a candidate reverse center line. It cannot be the reverse witness if it meets the source center pair; or if X_i,Y_i have a common label and it meets X_i; or if it meets X_i but does not contain both forward demands. For the last test the line already contains a pair of the independent target, so if it lacks one demand it cannot acquire it without containing the whole target basis. If the known forward witness meets Y_i, the reverse witness must be the line of the two forward demands; blocking that line is impossible. Blocking all three target pair-lines is impossible. The blocked count is valid because each pair of Y_i determines one distinct line, and forced subsets sharing a pair are merged. These tests are necessary even if all other reverse witnesses are unknown. No line cardinality, total selected line count or matching of reverse witness pairs is required.

At each certificate node an explicit path of symmetric swaps in the retained source rows fixes a specified nonempty subset of rows 0,1 at cost at most three per row. Every changed triple is checked to be a three-element set and not already forbidden. If all changed triples are bases, the path works in the actual matroid, with all unretained rows unchanged. Otherwise select the first distinct tested triple that is dependent. All earlier tested triples are then known bases. If that dependent triple would contradict a necessary test, this branch is impossible; otherwise it is precisely the next child certificate with the enlarged forced line information. Every possible first failure is covered by the certificate, independently of the constructor's search heuristic. Induction on the finite proof tree proves the claimed disjunction. This remains sound if different partial lines happen to coincide in the actual matroid: no unforced line distinction is assumed, except the actual selected lines explicitly known distinct above.

## Replay

From the repository root:

    cd problems/split-matroid-exchange-distance/sims
    python check_cleanarc38.py cleanarc38.cert.gz.b64
    lean CleanArc38.lean

The independent checker reads a gzip/base64 encoding of a 16,857-byte proof tree (raw SHA-256 95f0e31091b5cc98213729f58ed45bfbe250c90b7a7a633174e7b1dd26c6a90c). Exact result: PASS, 31 roots, 5 impossible roots, 889 proof nodes, 863 branches, 404 leaves, maximum depth 9. The checker uses sets and explicit swaps; it consumes every byte and verifies every required child. The certificate is proof evidence rather than a heuristic absence of found counterexamples.

Scope: this resolves clean-good arcs only. If internal demands exist, the equality r_H=3w_H and the free-label graph need not hold; if dirty indices are sufficiently numerous, this theorem alone gives no splice. In particular it does not close cap ten or deficit fourteen, nor does it settle the original arbitrary-rank repeated-label question. Independent persistent review and external priority remain pending.
