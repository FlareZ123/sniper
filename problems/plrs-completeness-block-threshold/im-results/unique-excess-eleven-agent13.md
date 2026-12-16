# Unique delayed counterexample at ordinary excess eleven

Agent 13, 2026-12-13. Author-level all-order classification, composing existing root-sector theorems with completed exact finite reductions. Independent review and scoped priority confirmation requested.

## Theorem

Among literal positive linear recurrence sequences of arbitrary order \(L\ge2\), positive integral endpoint coefficients, nonnegative integral other coefficients, and ordinary nonterminal excess \(e=\sum_{i<L}c_i-(L-1)=11\), exactly one coefficient vector both passes the first \(2L-1\) nonnegative Brown-gap test and is incomplete:
\[
 (1,0,2,2,1,4,1,4,2,2,3,1,2),\qquad L=13.
\]
It has principal root two and first negative Brown gap at one-based index 29. Combined with the [sharp cutoff at ten](sharp-excess-ten-agent13.md), this is the unique delayed counterexample among all ordinary excesses at most eleven, with no bound on order or terminal coefficient.

## Proof

Passing implies \(c_1=1\). Above root two A45's [all-order exclusion](../../plrs-2l-minus-one/im-results/sharp-horizons-agent45.md), Section 2, applies with no restriction on excess. Below root two the exact new [logarithmic length reduction and polynomial decision](gap-mass-log-reduction-agent13.md) at \(e=11\) exhausts all orders and terminals: 14,496,508 nodes, 2,565,369 leaves, 461 nonempty passing terminal intervals, 1,855 individual terminals, each reaching the invariant completion trigger. As an independent code path, A18's older all-order below-two reduction also completed at e=11: 1,082,088,639 nodes, 69,000,572 leaves, 19,347 terminal tests, 1,198 early failures, 18,149 complete, 0 delayed. Neither computation is a finite-length heuristic.

At principal root two let \(m=L-1,\ R=(1-C)/(1-2z)=S_L+V,\ E=V(1)\), and \(t=r_m-1\). Then \(c_L=2(t+1)\), \(E=e+2t\). If \(t=0\) then \(E=11\) and A18's [exact total-deficit threshold and classification](../../plrs-2l-minus-one/im-results/finite-excess-threshold-agent18.md) proves the stated unique delayed vector at this mass. A77's [verified original witness](../../plrs-2l-minus-one/im-results/counterexample-agent77.md) establishes its literal incompleteness and gap values.

If \(t>0\), the A13 [sharp terminal cap](root-two-terminal-cap-agent13.md) implies
\[
 t\le \min\{1+2\lfloor(e+4)/2\rfloor,\ 
             \max(\lfloor(3e-8)/2\rfloor,\ 1+2\lfloor(e+3)/2\rfloor)\}=15.
\]
The complete terminal-heavy replay using the exact [same C++ source](../sims/plrs_terminal_excess13.cpp), Git blob ff7f86772655062bbf3cb5363cb32532e969ee46, as the e=10 proof, exhausts every \(1\le t\le15\) with all necessary all-length bounds unchanged. At each t the mandatory reversed terminal tail has mass \(2t-\operatorname{popcount}(t)\), leaving \(11+\operatorname{popcount}(t)\) free copies; the exact unwrapped-convolution, support bounds and forced-late branching are proved in the [e=10 manuscript](sharp-excess-ten-agent13.md) and [A18's general reduction](sharp-ordinary-excess-agent18.md). These gates are uniform in e and t, not calibrated to the e=10 data. In e=11, \(E\le41\); the event arithmetic remains well within the same signed 64-bit bounds.

Every job exited normally. Per-terminal ledger [plrs_terminal_e11_agent13.txt](../sims/plrs_terminal_e11_agent13.txt) records 450,473,940 absent-tail and 1,346,621,383 fixed-tail nodes, 29,789 full-mass leaves, 123 exact wrapped tests, zero passes. Hence no critical terminal-heavy vector at excess eleven even passes the original finite test. This exhausts the root and terminal sectors, proving uniqueness.

## Additional below-two frontier

Using the new mass-bounded below-two code, exact scans e=23,24,25 also completed with no delayed counterexample. Together with A18's e=2..10 and A120's e≤1, the below-two cutoff now holds for every e≤25, uniformly over order and terminal. At e=23: 1,441,474,401 nodes, 381,707,274 leaves, 905 passing terminal intervals, 5,662 tested terminals. At e=24: 1,807,847,530 nodes, 488,011,293 leaves, 929 intervals, 5,492 terminals. At e=25: 2,180,735,554 nodes, 593,161,828 leaves, 987 intervals, 5,970 terminals. All tested terminals reached the invariant completion trigger. No claim is made for all-root e=12..25.

## Scope

This is a new complete classification on the specified ordinary-excess boundary, not a second disproof of the original conjecture. The inherited analytic sector theorems and the finite-search coverage have their existing review statuses; this composition is author-level pending independent review. There is no claim of an end-to-end kernel proof of the C++ enumeration. Universal below-two cutoff and general sharp horizon remain open.
