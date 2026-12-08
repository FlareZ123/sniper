# Haynes–Henning TI-augmentation constants

In a finite simple graph on at least three vertices, let $\operatorname{ti}(G)$ be the fewest missing edges whose addition permits a partition into an independent dominating set and a total dominating set. Haynes and Henning's Problem 7.1 asks for the supremum $c_d$ of $\operatorname{ti}(G)/|V(G)|$ over graphs of minimum degree at least $d$. Their Conjectures 7.3 and 7.4 propose $c_2=1/4$ and $c_3=1/6$, respectively. Conjecture 6.1 is the upper-bound form of 7.4. [Original article and DOI](https://doi.org/10.7494/OpMath.2025.45.2.179) · [Full paper, sections 6–7](https://opuscula.agh.edu.pl/vol45/2/art/opuscula_math_4510.pdf).

| Scope | Conclusion | Status |
|---|---|---|
| Minimum degree at least one | Sharp ratio $1/3$, attained by the three-vertex path | Complete first case of Problem 7.1 |
| Minimum degree at least two | Sharp ratio $1/4$, attained by the four-cycle | Complete candidate for Conjecture 7.3 |
| Cubic graphs | Sharp ratio $1/6$ over this subclass, with an upper bound $n/8+1/2$ outside two connected exceptions | Partial result for Conjecture 6.1/7.4 |

The [degree-one and degree-two manuscript](im-results/degree-two.md) treats the integer rounding cases by reducing to a nearly balanced bipartition. The [cubic theorem](im-results/cubic.md) combines a cut-edge count with the independent domination theorem of Brešar, Dravec and Henning. The general minimum-degree-three upper bound and the higher-degree constants are open in this dossier.

The [C++ checker](sims/check_augmentation.cpp) computes exact augmentation distance by taking a minimum over *all* one-edge supergraphs when direct partition testing fails. No extremal bound is used in this recurrence. All labeled graphs of orders 3 through 7 were checked. Among minimum-degree-two graphs their numbers by order are 1, 10, 253, 12,068 and 1,052,793, with respective maximum augmentation costs 0, 1, 1, 1 and 1. The [Lean file](sims/Defects.lean) checks the general partition-repair implication, defect-set separation and arithmetic, using Lean 4.36.0-rc2 with Std. The subdivision argument and independent domination input are mathematical proofs in the manuscripts.

The degree-two conjecture remains a candidate pending independent reviews and priority assessment. The sharp degree-one ratio is a case of a broader problem, and the cubic theorem is a subclass of the degree-three conjecture.
