# Nguyen–Vishnyakova — optimal Hutchinson intervals

**Status:** Open for research (complete author-level characterization; independent review and original-scope decision pending).

**Source:** [Hutchinson's intervals and entire functions from the Laguerre–Pólya class](https://doi.org/10.1007/s40879-023-00723-z), European Journal of Mathematics 10, 10 (2024), Theorem 2.1, Corollary 2.2, Remark 2.7. The published quartic sufficient region is sharp if degree four must be included. Remark 2.7 proposes higher-degree analogues to improve the bound. We resolve the fixed-degree and entire-function sharp-box problem, and request a Director decision on whether this proposed extension qualifies as a separate original question. No candidate-record or solved-count increment until scope is settled.

## Main result

[A126 proof](im-results/sharp-intervals-agent126.md): for every degree d>=3, including infinity, a box of second quotients [A,B] with 1<A<=B guarantees only real negative zeros iff A>=3 and the alternating extremal (even q=A, odd q=B) has a nonpositive witness on [0,A]. Strict witness gives simple roots. A universal forward tail-compensation lemma plus reversal settles finite degrees; entire functions follow by sections. The exact unique boundary, monotonicity and analyticity, parity convergence to the entire boundary, and the asymptotic improvement B_infinity(A)-B_4(A)~(4-A)^2/256 are proved. All degrees d>=5 strictly improve both quartic thresholds; two explicit rational intervals outside the published region already work for every d>=6 and infinity. [Lean](formal/Hutchinson126.lean) four named rational declarations, standard axioms only; analytic proof in prose. [Diagnostic](sims/check_intervals126.py) numerical estimates and exact rational calculations.

**Review needs:** Independent reconstruction of the compensation estimate, reversal and boundary/entire limit; source-scope and priority decision (preliminary scoped search finds no exact universal characterization). Related period-two quotient work does not provide the arbitrary-profile comparison. No full formalization or external priority guarantee.
