# Strict-cross packing and the complete two-hole-rank case

Agent 26, 2026-12-12. Issue #4203. Author proof; independent review pending.

## Statement

Let K>=3, B>=2, H=B+1, and let S consist of a^i b for 1<=i<K and b^i a for 1<=i<=B. Suppose D is a finite uniquely decipherable binary dictionary containing S, every word contains b, every word has length <=K, and every word contains at most 2H b's. Then there is a prefix-free dictionary P with a wordwise Parikh-preserving bijection from D, fixing S and with a^K available as a prefix-tree leaf. Consequently for every N>=K the augmented dictionary D union {a^N} has exact joint weighted prefix replacement of size |D|+1. No bound on a-rank, word count, or K relative to B is required.

This extends the earlier bound 2B+1 by one to the first rank admitting two disjoint literal b-holes. More generally the packing lemma below applies to arbitrary-rank first-hole families satisfying its cross condition.

## Abstract strict-cross packing lemma

Let S be a prefix-free set of nonempty tokens and h a nonempty word prefix-incomparable with every token. Consider a finite family F of distinct pairs (L,R), where L is a list of S tokens and R is a literal word. Each pair of distinct rows p,q must satisfy at least one of:
- L_p,L_q are prefix-incomparable as token lists;
- R_p,R_q are prefix-incomparable as literal words;
- L_p is a proper prefix of L_q and R_p=R_q h v for some v;
- the preceding strict-cross condition with p and q exchanged.

Then there is a prefix-free packing of these rows, with each output having the same counts of every letter as flatten(L)R.

Proof by induction on the maximum combined number of left tokens and right letters. If every right coordinate is nonempty, group by the first right letter, delete it, recurse, and prepend the group label. The pair condition is preserved on deleting common first letters.

Otherwise fix a row q with empty right coordinate. If all left coordinates are nonempty, group by first left token, delete, recurse and prepend that token. In the mixed case, group the nonempty-left rows in exactly the same way, and output every empty-left row literally as its R. Two empty-left rows must have incomparable right coordinates (strict cross is impossible with equal left lists). An entirely empty pair cannot coexist with another row by the pair condition. Thus if both groups exist the fixed empty-right row has nonempty left. Every empty-left row compares in both coordinates with this row, so must satisfy strict cross in the only possible direction: its R starts with h. Therefore the outputs from empty-left rows are incomparable with all token-headed outputs. If all left coordinates are empty, output their incomparable right coordinates. In each recursive group the maximum combined size decreases, and distinct prepended tokens are incomparable. The singleton and empty-family cases are immediate. This proves the claim without any cardinality loss. The accompanying Lean theorem cross_pack_exists proves this abstract argument for arbitrary bounded pair predicates, with exact letter counts and prefix-incomparability.

## Application to D

Use the first parsed hole construction of the earlier relative-spine result. Every w outside S decomposes uniquely as U h R, where U is greedily parsed in S*, h=b^H is the first hole, and R is the remaining suffix. The reason is that any word with no pure a^K prefix and no encountered b^H hole either finishes in S* or leaves a pure incomplete run. Such a run is right-completable by S* (a final a^i, i<K, can use b a to complete; a final b^j, j<H, can use a b to complete). Explicitly choose X=baab=(ba)(ab), Y=(a^i b)(aab) for r=a^i, and X=abba=(ab)(ba), Y=(b^j a)(bba) for r=b^j. These tokens exist for K>=3 and B>=2. For empty r take X=Y=empty. Thus an S*-completable word outside S would contradict UD. The same completion argument handles any suffix which parses without a hole and has length <K.

Associate w to (L,R), reversing the order of the tokens in U to obtain L. The total literal Parikh vector of w equals that of h followed by flatten(L)R. Suppose distinct rows have comparable left coordinates and comparable right coordinates. Align their U's by prepending the appropriate S-product. If t is the difference of the right coordinates, t cannot be right-completable by S*, because completion then produces an equality of two distinct D-factorizations with different non-S factors. This includes empty difference.

By the assumed rank bound, t contains at most H b's. If it contains fewer, it has no b^H hole and is completable. If it contains H but no literal b^H window, it is also completable. Otherwise t=a^r h a^s. For r>0, the first token a^r b consumes one b, leaving fewer than H b's; the remainder is completable. No a^K hole can occur since t has length <K. Thus the sole possible noncompletable difference is h a^s.

Name p the row with the longer R, q the shorter. R_p contains H b's, and its own first hole contains another H, so U_p is empty. The shorter suffix R_q is a pure a-run a^r. If U_q were also empty, D would contain w=h a^r and z=h a^r h a^s. Then w^2 and z differ only by a final pure-a run, which is right-completable in S* (difference length <K). Appending the completion products gives distinct factorizations with initial words w and z, contradicting UD. Hence U_q is nonempty. This gives strict cross: L_p is the empty proper prefix of L_q, and R_p=R_q h a^s.

All distinct rows therefore satisfy the abstract lemma. Prepend h to each packed output and keep S unchanged. The resulting P is prefix-free, with the exact Parikh vector of every original word, since h is incomparable with S and with a^K. The new words lie under h and the old S leaves avoid a^K. Appending a^N for N>=K proves the joint statement.

## Boundary and executable evidence

The strict-cross hypothesis itself does not hold for arbitrary b-rank: at K=8, B=2, S plus {bbba, bbbabbbb} is UD by Sardinas-Patterson, but its two extra rows have the same empty left coordinate and comparable right coordinates. At K=7, B=2, S plus {abbbb, bbbbbbb} is another UD boundary family. These are counterexamples only to the packing hypothesis, not to prefix replacement.

The companion constructor cross_spine26.py uses exact Sardinas-Patterson and literal prefix checks. With seed 262220, 5,000 generated UD dictionaries passed the theorem, including 4,997 nontrivial ones, 4,495 with a second disjoint literal hole, and 281 with genuinely comparable pairs (309 such pairs). These experiments are regression evidence only. CrossSpine26.lean was checked using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; cross_pack_exists depends only on propext, Classical.choice, Quot.sound. The analytic application from UD to strict cross is not formalized.

Original unrestricted O(n) remains unresolved; no original-problem count change. Next obstruction: residual differences with H+1 or more b's, including same-left comparable rows and noncompletable differences that begin with an S token.
