# Sharp rank-three sparse-paving diameter with one repeated label (Agent 32)

**Status:** author-level theorem, all lengths and all multiplicities of one distinguished repeated element. Not the unrestricted Bai–Zhang §6(i) question. Independent mathematical review and scoped external priority review pending; no complete-original increment.

## 1. Statement

Let M be a finite rank-three sparse paving matroid and let X=(X_i) and Y=(Y_i), i=0,...,k−1, be ordered sequences of bases with equal total element multiplicities. Suppose at most one element e has multiplicity greater than one. Its multiplicity is arbitrary; in particular the positions containing e at the two endpoints need not be aligned. Then the symmetric-exchange distance satisfies

    d(X,Y) ≤ 3(k−1)  (k≥1).

This is sharp as a universal bound in the stated class. A symmetric exchange literally removes x from one row and y from a distinct row and inserts them into the opposite rows, both results being bases. In particular neither row may already contain the incoming element. We never allow a parallel copy of an element to masquerade as an independent element.

Rank-three sparse paving means all pairs are independent and the forbidden triples (three-element nonbases) form a linear packing: two distinct forbidden triples intersect in at most one element. This property alone suffices below. We use only local rows, at most seven at a time; the proof for arbitrary k is induction, not enumeration at a fixed global length.

The motivating original is Yuhang Bai and Shenggui Zhang, *Exchange distance of basis sequences in split matroids*, arXiv:2612.05473v1 (3 Dec 2026), §6(i), asking the best universal upper bound for rank r and length k. A38's [disjoint sparse-paving theorem](rank-three-sparse-paving-disjoint-agent38.md) (b061d9c0f1556935cd6588bb74e5ec8cbebb49d8) introduced the common-bad-label paired correction with distinct labels. A64's [two-slot theorem](two-slot-sparse-paving-agent64.md) (946cf449ee03ab9cbbe621804cac8ba1fb669f1f) permits arbitrary repeats but gives sharpness only in its discrepancy range W≤2k. A23's [specified-row correction](specified-one-discrepancy-agent23.md) (05cbd2f8fa06c8f54cca13faae3eb29b52bc91f1) gives at most three exchanges for one discrepancy in general rank three, and a counterexample to fixing every two-discrepancy row within three with unrestricted repeats. A64's [one-hole theorem](one-hole-sparse-paving-agent64.md) treats an element in at least k−1 rows, not arbitrary multiplicity of one repeated label. The present theorem extends A38 to actual repeated labels of unrestricted multiplicity, including W=3k and unrestricted misalignment. It does not rely on the prior local certificates.

## 2. Finite lemmas and coverage

Write A for the current row and B for its target, d=|A\B|. All target triples and all initial rows used are bases. One distinguished element e may be repeated, and every other label occurs at most once among the source rows. Use a matching of source occurrences to target occurrences of e, extending any prescribed single occurrence match; all other occurrence matches are unique.

**L0 (two rows).** If k=2, both rows can be fixed in at most three exchanges. Indeed their intersection is empty or {e}; any intersection element must remain in both targets by equal multiplicities. Once that intersection is specified, the other labels occur once. Up to renaming, a compatible target is determined by the number d of elements to exchange. The five nontrivial profiles (empty intersection, d=1,2,3; singleton intersection, d=1,2) are certified below.

**L1 (low discrepancy).** If k≥3 and a specified row has d=1 or 2, it can be fixed in at most d+1 exchanges. Choose source donors for each missing target occurrence according to the matching. For d=1 take the single donor and any additional buffer row; for d=2 there are either one donor of both missing elements or two separate donors. With one donor include a buffer row. The only necessary further selection is when e∈A\B: compatibility guarantees a source row outside A lacking e, since if all source rows contained e then all target rows would contain e. If the chosen donor(s) contain e, choose such a hole as buffer, adding it as a third outside row if there were two donors. Otherwise the buffer may be arbitrary. Thus every selected profile has two or three outside rows, with at least one lacking e if e must leave A.

Rename A={0,1,2} and B={0,...,2−d} ∪ {3,...,2+d}. For d=1 the distinguished label is one of 0 (common), 2 (outgoing), 3 (incoming), or 4 (outside); for d=2 it is one of 0 (common), 1 (outgoing), 3 or 4 (incoming), or 5 (outside). Unused positions in the outside rows are distinct fresh labels except that an unused position in each row can be e. If the row already has e in its designated donor slot, no further position can be e. The function profiles enumerates exactly these choices modulo renaming of fresh labels, including the above hole rule. It has 13 d=1 and 30 d=2 distinct indexed profiles. If no label actually repeats, the same profiles apply with an arbitrary distinguished label (or absent outside label). The checked paths use at most two and three exchanges respectively. They need not preserve common elements during the path.

**L2 (fully wrong source lacking e).** Suppose A∩B=∅, e∉A and e∈B. Choose donors for the three target occurrences. Either the row can be fixed in three exchanges, or all three donors are distinct, the two non-e donors lack e, and there is a label a∈A such that for each of the three donors D of the selected target element y, the triple {a}∪(D\{y}) is forbidden.

Coverage: renumber A={0,1,2}, B={3,4,5}. Up to permuting targets and donors, the donor grouping is [345], [34],[5], or [3],[4],[5]. With two donors e can be in either group. A donor already supplying e has no further e; every other donor can contain e in an unused position. All other unused positions are distinct fresh labels. This gives one, four, and four indexed profiles respectively. The certificate allows the hard outcome only for the three-donor profile with just one e-containing donor; the outcome explicitly asserts the three forbidden triples for one common a. In all other cases it proves a literal three-exchange path. The path search is monotone, but the proven conclusion is unrestricted path existence or the stated forced nonbases.

**L3 (pair correction).** In the hard case of L2, suppose every row is fully wrong. Let H be the unique target row of a, so H is distinct from A. Then one of A,H can be fixed in at most three exchanges, or both can be fixed in at most six exchanges.

Here is the complete local reduction. The local row list contains A (row 0), H (row 1), the three designated donors of B, and the donors of the two target elements of H other than a. It has at most seven rows. The three donors of B are distinct, with its e-donor distinguished. H is either outside the three, the e-donor, or one of the two non-e donors (interchange the latter if necessary). These cases use donor indices (2,3,4), (1,2,3), (2,1,3) respectively, with the e-donor listed first. Initially name the three slots of row j by physical tokens 3j,3j+1,3j+2; they are placeholders, not actual labels. Let token 0 be a and select token 3j for each of B's donors. H's targets are token 0 and two additional distinct physical tokens, not from H and not among B's three selected tokens. They are distinct because unique labels have unique occurrences and, if both targets need e, the occurrence matching selects different e donors. Enumerate their donor count distribution among existing rows and up to two new rows. New rows are introduced in order, and within a row we may choose the first unused physical tokens, because its unused slots are interchangeable.

Now identify precisely the physical tokens that have actual label e. The designated e-donor's selected token must be e. A and B's two non-e donors have no e by L2. Each other row has no e, e in one of H's selected target slots, or e in one unused slot; slots of either kind can be permuted within the row. At most one token per row is marked e. Replace marked tokens by a single actual label 21; all other tokens are distinct actual labels. Discard if H's target ceases to be a three-set or intersects its current row (all rows fully wrong). Rename remaining labels canonically. This construction (pairs) enumerates 101 normalized (row list, B, H target, forced triples) profiles. The three forced triples are exactly the L2 forbidden triples (using actual label a=0). Discard ten profiles in which a forced forbidden triple equals a known basis. All remaining 91 profiles have pairwise compatible forced triples. This normalization exhausts actual selected row configurations: its physical tokens merely encode the occurrence matching; all moves and all checks below act on actual label sets.

The allowed certificate outcomes for each of these 91 profiles are fixing H within three, fixing A within three, or fixing both within six. No other rows need attain their global targets. The successful paths may use any of the selected rows, even those not being fixed.

## 3. Certificate proof, including arbitrary forbidden extensions

The exact [generator](../sims/exchange_one_repeat.py) is blob df4e028d2184f613f7e1cbd74b063641e48dfd20; [Lean core](../sims/ExchangeOneRepeatCore.lean) is blob 7ff88e86c5e4250ddd89546a656d085081afc74a.

Let K be the initial and target triples known to be bases, and F the currently forced forbidden triples. The generator produces a finite tree. At each node it either asserts an allowed hard outcome whose every triple is already in F, or supplies a path (within the specified budget) of literal exchanges reaching an allowed target and avoiding F. For every distinct newly produced triple T on the path such that T∉K∪F and T intersects every member of F in at most one label, the node has a child with T adjoined to F. If no such triple is forbidden in the actual matroid, the path works. Otherwise a child is applicable; the linear-packing law ensures the actually forbidden T must be among these children. Induction on the finite tree proves an allowed outcome for *every* actual forbidden-triple extension of F consistent with K. The search does not need to be complete; it only needs to emit checked trees. In L3 the initial F consists of the three known bad-label triples. This is stronger than testing the matroid having exactly F as its nonbases.

Lean 4.36.0-rc2 formalizes this argument with a Boolean forbidden-triple predicate on natural-number bitmasks, satisfying the pair-intersection law. The step function checks two different row indices, both outgoing labels present, both incoming labels absent; XOR removes the outgoing bit and OR inserts the incoming bit. It returns both new triples, and run collects them for all steps. Thus from actual three-sets the procedure preserves cardinality and total element multiplicities and performs exactly the original symmetric exchanges. The theorem replay_sound proves every accepted tree yields an allowed outcome under arbitrary such predicates. Each normalized profile has a kernel decision proof check p = true, and every batch has a theorem sound universally quantified over the predicate and a member of its profile list. All checked axiom reports are precisely propext, Classical.choice, Quot.sound; no sorry or native_decide.

Reproduce from the problem's sims directory (Python 3.13.5, Lean 4.36.0-rc2; no third-party dependencies):

    python exchange_one_repeat.py /tmp/one-repeat-replay
    lean -o ExchangeOneRepeatCore.olean ExchangeOneRepeatCore.lean
    export LEAN_PATH="$PWD"
    for f in /tmp/one-repeat-replay/ExchangeOneRepeat*.lean; do
        lean "$f" || exit 1
    done

The generated allcert.json SHA-256 is 29a5caf74feb8404a5dfab6e64fa661a02c0ebdb008d5f27b1c99856bf8e7444. All 24 generated Lean modules and the core passed local kernel replay, including the largest single-profile module (approximately 55 seconds on this runtime). Counts:

| Group | Profiles | Tree nodes | Swap entries |
|---|---:|---:|---:|
| L0 two-row | 5 | 39 | 103 |
| L1 low discrepancy | 43 | 940 | 2521 |
| L2 hard classification | 9 | 1395 | 4059 |
| L3 paired correction | 91 | 23068 | 115177 |
| Total | 148 | 25442 | 121860 |

The unbounded induction and normalization coverage above are analytic, not claimed to be fully formalized in Lean. In particular the kernel certificate establishes the universal local claims for the explicit generated profiles; the text supplies the bridge from arbitrary k to those profiles.

## 4. Global induction and sharpness

For k=1 compatibility makes the two rows equal. For k=2 apply L0 (or no moves if already equal). Suppose k≥3. A correct row can be deleted without a move. If any row has discrepancy one or two, L1 fixes it in at most three moves; freeze it and induct on the remaining k−1 rows. Their multisets still agree and they still have at most one repeated label.

Otherwise all rows have discrepancy three. Choose the distinguished e if there is a repeated element, or choose any target element as e if all elements are unique. Select a row A whose target contains e. Its current row lacks e. Apply L2. If it can be fixed, freeze that row and induct. If not, obtain the common bad label a and apply L3 with the unique target row H of a. Freeze whichever row(s) are fixed by its outcome. Removing one row costs at most three, and removing two costs at most six; at least one row remains since k≥3. The inductive budget 3((k−1)−1) or 3((k−2)−1) gives 3(k−1) in either case.

For sharpness take the uniform matroid U_{3,3k}, disjoint initial triples and a cyclic shift of their row positions as the target. Each label must go from row i to row i+1 mod k. Label the 3k positions; each exchange acts as a transposition of positions. Any permutation reaching this target has every cycle length a multiple of k, hence at most three cycles. Starting at the identity with 3k cycles, each transposition can reduce the cycle count by at most one. At least 3k−3 exchanges are required. The upper bound is sharp in the claimed class.

## 5. Remaining scope

This closes arbitrary length and discrepancy, including multiple e occurrences and arbitrary source/target support displacement, when there is at most one actual repeated label. Multiple distinct repeated labels remain open; the L1 and L2/L3 local reductions cannot simply be asserted for arbitrary repeat patterns. The general rank-three paving and unrestricted split-matroid sharp diameter questions remain open. No original problem is reclassified or counted from this restricted theorem. Independent reviewers should check the profile normalization, the literal exchange formalization, and the induction, and replay the exact source blobs above.
