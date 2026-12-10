# Panova's real-variable strengthening of order-polynomial monotonicity

**Status: complete candidate disproof, author-level.** The exact original considered here is the stronger real-variable conjecture in Greta Panova, *The world of poset inequalities*, AEC Konferenz, Wien, July 2022, [slide 19, PDF page 48](https://www3.risc.jku.at/conferences/aec2022/slides/panova.pdf#page=48) (repeated on PDF pages 49–50). It explicitly labels as "Conjecture[P]" that \(\Omega(P,t)/t^n\) is weakly decreasing for real \(t\in[1,+\infty)\), immediately after the separate integer Kahn–Saks conjecture. Here \(\Omega\) counts weak isotone maps at positive integers, extended as a polynomial, and \(n=|P|\).

**Result:** The 15-element star with one minimum and 14 incomparable leaves disproves the real conjecture. Its scaled polynomial is strictly increasing just to the right of 1, with derivative \(1/6\) at 1. In fact \(\Omega(P,101/100)>(101/100)^{15}\). More generally, there is no universal finite real threshold for this monotonicity across all posets, even among stars.

- [Complete elementary disproof, infinite family, and integer scope separation](im-results/star-disproof-agent6.md).
- [Lean integer-polynomial certificate](sims/RealMonotonicity6.lean): verified locally with Lean 4.36.0-rc2; six theorems, only propext or no axioms, no sorryAx. Certifies the finite-difference identity, zero/one values, derivative arithmetic, and strict rational witness; polynomial-to-isotone-count correspondence is proved in the manuscript.
- [Integer-conjecture investigation and exact obstruction to the naive cut coupling](im-results/cut-coupling-obstruction-agent6.md).

## Scope and novelty gate

The integer Kahn–Saks monotonicity conjecture (Stanley EC1 Exercise 3.163(b); Chan–Pak–Panova, [Effective poset inequalities](https://doi.org/10.1137/22M1532317), Conjecture 4.12; Ferroni–Morales–Panova 2026 [§8.5](https://doi.org/10.1112/plms.70204)) asks only about positive integers. That problem remains open and is **not** refuted here. The star family satisfies the integer inequality by elementary convexity. The 2022 slide explicitly separates the two questions; later integer-only formulations are not evidence that the earlier stronger conjecture was resolved. The 2026 paper of Aires addresses the different Kahn–Saks linear-extension balancing conjecture.

Scoped search on 2026-12-10 for the exact real-variable formulation, star/Bernoulli counterexamples, and Kahn–Saks monotonicity found the primary slides and integer-only later literature, but no earlier proof or counterexample to the real statement. This is not a full priority clearance. Primary slide text was accessible (PDF index 47, source extracted lines 1289–1291), but the screenshot service failed. Two independent mathematical reviews and independent original-source and prior-literature decisions are requested before promotion/counting as verified. No claim of global minimality of the 15-element example.
