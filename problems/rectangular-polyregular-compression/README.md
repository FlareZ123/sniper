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

## Subsequent mathematical extensions

- [Scattered-pattern polynomial classification](results/scattered-polynomial-classification.md), blob `e934a074eb6cb91c514b40449d8a3512578c249a`: for every finite nonnegative linear combination of scattered subword counts, rectangularity is equivalent to coefficient symmetry on Parikh classes and to comparison-free polyregularity. All are compression-compatible. Includes an exact membership test on this subclass, and an independent elementary construction for commutative nonnegative rational series of polynomial growth. The latter is related to Lopez (STACS 2025); priority is not asserted for that observation. This is a companion theorem, not an additional complete source-question count.
- [Lean 4.36.0-rc2 support](../../sims/BufferedInterchange59.lean), exact blob `f83481a83bdd51d30d7b8cb1ac4267b425e3ea4a`. Standalone Std-only kernel checks: finite-monoid idempotent powers; explicit separating witnesses and strict pair-count difference; Parikh/length preservation under swap chains; context and copy closure; cyclic separator rotation and odd/even rebuffering; two-sided local transducer finite profile monoid, enumeration, stabilization and single-swap pullback. Run `lean sims/BufferedInterchange59.lean`. No sorryAx or custom axioms in the printed theorem dependencies. The reduction of arbitrary rational transducers to the local machine model, separator-generator finite summary construction, other generator cases, polyregular membership and SLP complexity are still prose arguments, not a fully kernel-checked source theorem.

- [Decidable buffered interchange for polynomial-growth integer rational series](results/decidable-buffered-rational.md), blob `54de2824dcc2b514fad32ded3eaeff85586587e7`: exact finite rational-algebra criterion for existence of any buffered-invariance witness. The finite semisimple trace quotient and commutativity of each idempotent fiber's spectral corner are necessary and sufficient. This decides the obstruction, not unsigned rectangular membership; companion to Q2. [SymPy reproduction](../../sims/buffered_rational59.py), exact blob `fadefb0cfc19d1bbcbe3349d2d2b62d90cac2e07`, seven local tests passed.

- [Constructive signed rectangular characterization](results/signed-rectangular-characterization.md), blob `08e60da2ac99da2899faef3f0a304151406522b2`: buffered interchange is sufficient as well as necessary for representation as a difference of two rectangular unary lengths. Bounded factorization forests reduce the construction to rank-stabilized idempotent products; commutative local bridge factors admit a fixed polynomial log/exp aggregation; signed unary pairs realize all rational polynomial operations without arbitrary subtraction. Gives effective synthesis and decision for the signed variant of Q2. Unsigned Q2 remains open. [Exact aggregation reproducer](../../sims/rectangular_signed59.py), blob `f28be68cb2765a5d3f5a9ab5f52707d3cb4c5821`, 168 tests passed.
