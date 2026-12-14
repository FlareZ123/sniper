# Christian–Shader (2004), full-row necessity / MO 446995

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/ternary-orthogonal-full-row/README.md)
**Result:** An explicit 30-by-30 ternary row-orthogonal matrix with all-one first row and Gram diagonal (30,30,12 × 10,20 × 18) disproves necessity of order 1, 2 or a multiple of four.
**Proof:** [Complete explicit construction](../../problems/ternary-orthogonal-full-row/proof-agent51.md), frozen blob `c6cd7249dbc57e2bb9877da2db6d5f036fbabece`; [literal matrix](../../problems/ternary-orthogonal-full-row/matrix.txt), blob `2d5a92cc934e9bcb2631c437042598fcc35df9b2`; [exact Python checker](../../problems/ternary-orthogonal-full-row/ternary30.py), blob `2ab2d81e7c5b9623237831f49d28ebde42cd4743`; [Lean disproof](../../problems/ternary-orthogonal-full-row/Ternary30.lean), blob `0dff98a15cb583d772b94f91016f13a05019920f`.
**Checks:** Author exact integer replay of all 900 Gram entries and all 900 matrix entries PASS. Lean 4.36.0-rc2 kernel replay PASS; theorem disproof depends on propext and Quot.sound, no sorryAx. Two nonauthor reviews and independent original-source/priority decision pending.
