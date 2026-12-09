# Exact partial-terminal-run packing by block transposition

**Status (2026-12-07):** complete author-level theorem in the stated subclass; Lean literal packing theorem and exact constructive diagnostics pass. Independent nonauthor review and external priority are pending. This extends the mixed periodic-core/parsed-hole work in #4127, not the general linear-discrepancy question and not a new original-problem count.

## 1. Statement

Let r >= 1, and write f_i = a^i b and F = {f_0,...,f_(r-1)}. Suppose C is a finite uniquely decipherable binary code containing F. Assume that every word outside F has exactly one maximal a-run of length >= r.

1. If C has no pure a word, there exists a prefix code P and a bijection C -> P preserving the number of each letter in each word and fixing F.
2. If C contains a pure marker a^m, and the long run of every other nonfree word has length < m, the same conclusion holds with the marker also fixed.

Thus the exact weighted profile at every length for the weight 2^(#a), and indeed every multiplicative letter weight, is preserved with zero cardinality discrepancy. No bound on r, m, the other run lengths in total, the number of free tokens, or the number of words is required. All short terminal a-suffixes and arbitrarily mixed long terminal/nonterminal runs are allowed. A pure marker, if present, is unique by commutation, and m >= r (otherwise a^m b is both a free codeword and a two-codeword product).

A nonfree word with *no* run of length >= r is already impossible: it is U a^s with U in F* and s<r. Appending b gives a word in F*, contradicting UD using the factorization with that nonfree word followed by b. This makes the one-long-run assumption equivalent to saying there are no nonfree words with two or more long runs.

## 2. Literal active rectangles

The dictionary F is prefix-free, and F* is suffix-closed: every suffix of a free token is another free token or empty. The maximal a-run decomposition of a nonfree word not equal to the pure marker has exactly one of two forms:

- A (nonterminal): U a^H b R, where U in F*, H>=r, and R in F* a^s for 0<=s<r (i.e. a freely extendible suffix, not necessarily a complete macro word).
- B (terminal): U a^S, where U in F* is nonempty and S>=r.

For either row define its left context L by reversing the order of the free tokens of U, keeping each token's internal letters in their original order. Its right context is R for A and the empty word for B.

Say A is active at h=H, and B is active at every integer h in [S,S+r-1]. In the latter case the source word followed by the free token f_(h-S) equals U a^h b. In the former case the source word itself is U a^h b R.

**Active-separation lemma.** For any fixed h the distinct active rows have disjoint prefix rectangles (L,R): it is impossible that their left coordinates are prefix comparable and their right coordinates are prefix comparable.

Proof. Left comparability of the reversed free-token strings, since F is prefix-free, means that the shorter left context can be padded on the left by whole free tokens until the original U strings agree. For right comparability write the longer right context as the shorter followed by t. Both are freely extendible; append b to the longer to obtain a member of F*. Its suffix t b also belongs to F* by suffix closure. Thus the two right sides can be completed using free factors to an identical string. The active-row identities (including the single free completion of a B row) now give equal literal concatenations of C words. The factor lists differ: each contains its own distinct nonfree source word and otherwise only free words. This contradicts UD. In particular every A row at an h covered by a B interval has nonempty L, since the B rectangle has empty right coordinate and would intersect an A rectangle with empty left coordinate.

## 3. Disjoint blocks and transposition

Let D be the union of all B intervals. Starting at h=r, scan the finite range through max D (empty D means no blocks). If all r integers h,...,h+r-1 belong to D, select that block and advance r; otherwise advance one. Blocks are disjoint, fully covered, and every B start is in a selected block: if the scan skips its start it already lies in the preceding selected block, while if visited its own full interval is covered. Every row whose original long length is in a selected block has nonempty L, by the active-separation lemma.

For a block beginning at t and a row of original long length t+j (0<=j<r), write L=f_i L' with 0<=i<r. Move the row to root length t+i and replace its rectangle by

- A: (L', f_j R);
- B: (L', a^j).

This exchanges the original exponent offset j with the first free-token index i, while a B row's removed free token supplies the b following the new long run.

**Transposed-separation lemma.** At each new root the rectangles are disjoint.

Proof. Consider two rows moved to root t+i from the same block (distinct blocks have disjoint root ranges). Their original left strings have the same initial f_i, so comparability of the new left strings implies comparability of their original left strings. A/A with distinct j have incomparable first right tokens f_j. With equal j, any comparison of the new right strings implies original right comparability at the same active h, impossible. B/B starts differ by at most r-1, so their active intervals intersect and their original left strings cannot be comparable (both original right coordinates are empty). For A/B, write their original offsets j_A,j_B. If j_A<j_B, f_(j_A)R and a^(j_B) are incomparable (b versus a). If j_A>=j_B, the A root is inside the B active interval, so their original left coordinates cannot be comparable. This proves all cases.

Rows outside selected blocks are A only, and keep their original root and rectangle. No transposed row can land outside its own block, hence the active-separation lemma also proves disjointness of all unchanged groups.

## 4. Prefix packing and exact profile

For any finite family of disjoint prefix rectangles, there is a prefix-incomparable collection of packed words T, each with the multiset of letters in its two coordinates. For completeness: if there is more than one rectangle, either all first coordinates are nonempty or all second coordinates are nonempty; otherwise a row with empty first and a row with empty second intersect. Choose a uniformly nonempty coordinate, partition on its first letter, remove that letter and recursively pack each subfamily, then prepend its chosen letter. The maximum sum of coordinate lengths strictly decreases. A singleton rectangle is packed by concatenating its coordinates. This is the rectangle-packing lemma already kernel-proved in PeriodicCore4.lean.

Apply this within each group of new root length h'. Output a^(h') b T. The counts for an unchanged A are immediate. For a moved A, the sum of a contributions t+j+i becomes t+i+j, with both b contributions retained. For a moved B, the same equality holds but the b of f_i moves to the root and a^j is left in the rectangle. All other letters are untouched. Thus there is a per-word Parikh-preserving bijection. Distinct root lengths give incomparable words, same root lengths are separated by their packed tails, and each h'>=r avoids every f_i. Retain all free codewords.

In the pure-marker variant, each original long length is <m. No B active interval can contain m: if S<m<=S+r-1, its completion by f_(m-S) gives U a^m b, which has an alternative factorization using U's free tokens, the marker, and b. UD forbids this. Hence all B intervals are below m, all selected block roots are below m, and unchanged A roots are below m. The resulting words a^(h')bT are incomparable with a^m. Retain that marker too.

## 5. Formalization and evidence

- [Lean source](../sims/PartialRunPacking4.lean), blob 71fb8d32820e8a75b0dd24b788192fe5f3ce5fdf. It imports the rectangle theorem from [PeriodicCore4.lean](../sims/PeriodicCore4.lean), frozen dependency blob c7000f34a9c4c1492f7b2cd4b6584668df6f09b8. Local Lean 4.36.0-rc2 (b35cb10) passed the exact new file with the locally compiled relevant rectangle theorem/declarations of that dependency. Replay against the full repository dependency is still requested. Commands from sims: lean -o PeriodicCore4.olean PeriodicCore4.lean; LEAN_PATH=. lean PartialRunPacking4.lean.
- Eight named audits: active_sep, make_blocks, transposed_sep, conserve_count, conserve_len, literal_packing, marker_interval_bound, literal_marker_packing. All use only standard Lean axioms (propext, Classical.choice, Quot.sound or subsets); no sorry. The source is literally List Bool and the UD predicate quantifies over arbitrary finite lists of source factors with equal flattenings. The formal theorem indexes distinct, bounded-length valid rows with actual source membership, and returns new root exponents and tails, equality of both letter counts, lengths, all pairwise prefix separations, and separation from free words and optionally a marker. Passing from a finite source set with one long maximal run to its indexed valid rows is the elementary decomposition in §2; assembling the fixed words and weighted-profile equality are the direct consequences in §4. Do not characterize the prose decomposition or the external original question as kernel-checked.
- [Executable constructor](../sims/partial_run_packing_agent4.py), blob 05934beaf1dd769b29955f2d780a28463bf0aa3e. Seed 4127202612071201, r=1..6, 27,000 literal Sardinas-Patterson-verified UD codes: 18,000 with a retained pure marker, 11,740 with both terminal and nonterminal high words, 25,948 with some changed high word. All literal prefix and per-word Counter checks PASS. The random sample is diagnostic, not used in the proof.

## 6. Scope and remaining question

The earlier periodic-core theorem requires wholly tokenized exteriors and allows arbitrary macro dictionaries and pure powers; the earlier suffix-closed-hole theorem requires incomparable parsed hole cores and allows partial terminal tokens. This proof instead exploits the literal chain F={b,ab,...,a^(r-1)b}, accepts comparable long-run cores and allows final partial tokens. The methods are complementary. The marker case where other long runs reach or exceed m, multiple maximal long runs, and the original unrestricted weighted O(#C) alternative remain open here. The exact Parikh property is known false for general mixed-core UD codes in this dossier, so extensions need genuine structural assumptions. External priority has not been established; please independently check the theorem, including any overlap with known commutative-equivalence results.
