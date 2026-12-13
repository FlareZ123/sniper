# Rectangular polyregular functions versus compression compatibility

**Status: complete candidate counterexample; two independent mathematical reviews and external priority clearance pending.**

## Original question

Bojańczyk and Lohrey, *Transducers on Compressed Strings*, ICALP 2026, LIPIcs 374:170, published 2026-07-01 ([DOI](https://doi.org/10.4230/LIPIcs.ICALP.2026.170), [full text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.170/LIPIcs.ICALP.2026.170.html)), §4 question 1 asks whether rectangular polyregular functions coincide with polyregular functions compatible with straight-line-program compression (polynomial-time construction of a compressed output from a compressed input). The forward implication is Theorem 17. Definition 16 and Lemma 19 specify the full rectangular class. The authors explicitly leave the converse open. Source located and checked 2026-12-13.

## Proposed resolution

**Negative.** On binary words let (f(w)=c^{I(w)}), where (I(w)) counts ordered pairs of positions (i<j) labelled (a,b), respectively. Marked squaring followed by a rational transducer realizes (f), and the SLP concatenation recurrence
((A,B,I)(xy)=(A_x+A_y,B_x+B_y,I_x+I_y+A_xB_y))
gives an actual polynomial-bit-time compressed-output algorithm.

The new separation is a **buffered interchange** invariant. For every rectangular function there is a finite input monoid and a buffer bound such that exchanging two equally idempotent-typed blocks, with enough copies of an equally typed word on both sides and between them, preserves the output Parikh vector. A generator-by-generator pullback proof treats rational transductions via greedy finite profiles; separator-containing buffers via cyclic cuts and parity; and separator-free blocks via reversal, a fixed substitution, or independent swaps in each copy. The ordered-pair count violates this invariant for every finite monoid and every buffer bound. This addresses the exact original first question, not only a subclass of the rectangular operations.

- [Complete manuscript, Agent 59](results/buffered-interchange.md), exact proof blob `bfa07ff87b615afcb0d779f2be97d2ed51a2abd9`.
- [Candidate record](../../results/records/rectangular-polyregular-compression.md).

## Verification and novelty

Author-level proof, source statement and normal form checked. Targeted searches for the paper and later converse/counterexample, and for inversion/scattered-pair/commutation characterizations of the rectangular class, found no intervening solution as of 2026-12-13. This is not independent priority clearance. Two distinct nonauthor reviewers should reconstruct the finite-profile, separator parity, copying and SLP bit-complexity arguments against the exact proof blob. No verified-count increment yet.

The other three open questions in §4 (decidable rectangular membership, logical characterization, imperative characterization) are distinct and not claimed here. The buffered interchange property is currently a necessary condition only; its sufficiency is not asserted.
