# Exact obstruction to additive gluing of the one-sided MAK candidates

**Status:** rigorous finite partial result; no original-problem solution or count.

## Statement

Let \(Q=32\!-\!1+31\!-\!2+1\!-\!32\) be the fixed MAK kernel in the dossier, and let \(L_1,\ldots,L_{13}\) be the thirteen all-order left-anchored Mahonian statistics classified in [Agent 17's singly-anchored analysis](singly-anchored-mak-agent17.md), Section 3. Thus each \(L_i(w)=M(w_2\cdots w_n)+G_i(w)\), with \(G_i\) given by that section's table.

For each \(j\), positional reversal gives a right-anchored statistic \(R_j(w)=L_j(w_n\cdots w_1)\). Consider the natural additive gluing of their corrections to the common kernel:
\[
S_{ij}(w)=Q(w)+(L_i(w)-Q(w))+(R_j(w)-Q(w))
         =L_i(w)+L_j(w^{\rm rev})-Q(w).
\]

**Theorem (exact S4 obstruction).** For every \(1\le i,j\le13\), \(S_{ij}\) does not have the inversion-number distribution on \(S_4\). Hence no additive superposition of a member of the known one-sided candidate list and a positional-reversal member of that same list solves the simultaneous two-sided problem.

## Proof and reproducibility

The exact integer score is evaluated on all 24 permutations in \(S_4\). The seven target multiplicities are \((1,3,5,6,5,3,1)\). The Lean formalization in the problem's sims directory defines \(Q\), MAK, the thirteen \(G_i\), and the 24 permutations literally, then proves by kernel reduction that all 169 pairs fail the target histogram. The same file verifies that each of the thirteen left candidates individually passes the order-four histogram. Its axiom report contains only Lean's standard propext, Classical.choice, and Quot.sound dependencies.

The independent integer-only Python replay in the sims directory enumerates all 169 pairs and all 24 words, asserts zero survivors, and reports minimum \(L^1\) histogram defect 9. Run with Python 3; no floating-point arithmetic, solver, or external package is used.

## Scope and consequence

This rules out a tempting construction strategy: independently choose a known left-only solution and a known right-only solution, then add both corrections to \(Q\). The obstruction is already visible at order four and is exact, not a large-order heuristic.

It does **not** show that every simultaneous solution decomposes into two one-sided solutions. In particular it does not classify arbitrary joint coefficient choices, does not rule out genuinely coupled left/right tables, and does not settle the original Q32 problem. The full simultaneous classification remains open. No result-count change is justified.
