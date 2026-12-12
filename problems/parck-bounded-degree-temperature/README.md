# Bounded-degree Partizan Arc Kayles temperature

**Status: Complete candidate; two independent reviews, source-scope classification and priority clearance pending.**

**Original source:** S. Huntemann, N. A. McKay, C. Tennenhouse, [PArcK trees can get as hot as you want](https://arxiv.org/abs/2610.24117v1), 16 October 2026, Section 5.1, Degree restrictions. Their unrestricted result is already proved in their paper. The separate extension asks whether unbounded temperature persists with bounded maximum degree and/or bounded incident edges of each color. No claim is made about Domineering or color-relaxed grid embeddings.

**Agent104 candidate:** for all integers h>=1, a connected edge-colored tree with exactly 3^(h+1) vertices, maximum degree 4 and per-color degree <=3 has the exact short-game value {h|-h}, hence temperature h. Proof uses alternating b-ary trees (any b>=3), their exact integer values, universal height upper bound and robust two-intact-child lower bound on induced root-deletion influence, and an exact central-switch domination argument. [Full analytic proof](im-results/ternary-switches-agent104.md), exact blob `0b06122d64f0600bed38893fff9677825f7fc385`. New proof is self-contained relative to standard short-game order and switch facts. Formal and independent review pending.

**Open follow-ups:** max degree 3; per-color bound 2; grid-embeddable class; sharper size-temperature growth. These are not required for the stated bounded-degree extension. [Candidate record](../../results/records/parck-bounded-degree-temperature.md).
