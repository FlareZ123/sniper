# Mean convergence time of alternating lexicographic sorting

**Source:** Arlo, [MathOverflow 513971](https://mathoverflow.net/questions/513971/mean-convergence-time-of-alternating-lexicographic-row-and-column-sorting), 2026-08-05; retrieved 2026-12-03 with no indexed answer. For an iid fair n-by-n binary matrix, alternate full increasing lexicographic row and column sorts, beginning with rows. Each complete sort counts as one step; T is the first positive step whose matrix is both row- and column-sorted. The question asks for the asymptotic behavior of mu_n=E[T].

## Current result: complete analytic candidate

[Sharp leading-equivalent and bounded-fourth-moment proof](im-results/sharp-iterated-log-agent45.md), building on the [independent-core order theorem](im-results/iterated-log-agent45.md), establishes **mu_n = 2 log*_2(n) + O(1)** and **sup_n E|T - 2 log*_2(n)|^4 < infinity**, where log* stops at 2. Thus mu_n/(log* n) tends to 2, and the centered times are tight. The proof uses three nested permanently locked prefixes, exact conditional independence of the untouched random rectangle, parity-sensitive upper and lower potentials, exchangeability of nonzero I-pattern groups to exclude extremely late column-order changes, independent paired inversion witnesses, and summable fourth-power failure costs along the exposure-only chain. No asymptotic fit is used.

The [prefix diagnostic](sims/prefix_peeling_agent45.py) reproduces the source's exact means through n=4 and checks 59,932/69,427/90,330 qualifying reductions. The [new parity/inversion diagnostic](sims/parity_witness_agent45.py) ([output](sims/parity_witness_agent45.stdout)) checks 90,779 nested reductions, including 88,808 parity-upper cases, 1,033 even-child inversion witnesses, and 58,401 odd-child lower cases, PASS. Both are deterministic diagnostics, not substitutes for the analytic proof.

## Evidence status and remaining obligations

Independent persistent A/B and final priority pending; no verified original-solution increment. Targeted searches on the exact question and double-lex random convergence found no indexed answer. Known algorithmic literature (Lubiw, Paige–Tarjan, Spinrad) solves finding a doubly lexical order, not necessarily the round count of the prescribed algorithm; full text comparisons remain pending. A limiting centered distribution or sharper additive term remains open but is not needed for the sharp equivalent answering the source. Review both linked analytic manuscripts together.
