# Tree multiset dimension versus diameter

**Original question.** Hafidh, Primaskun and Simanjuntak, *Multiset Dimensions of Trees*, Conjecture 2 ([arXiv:1908.05879](https://arxiv.org/abs/1908.05879)), repeated as Problem 3 of Farhan–Klavžar–Kuziak–Yero ([arXiv:2607.10311](https://arxiv.org/abs/2607.10311)): does every finite-multiset-dimensional tree T satisfy md(T) <= |V(T)|-diam(T)+1?

**Status:** open for research. Complete enumeration through 20 vertices found no counterexample. Unique-diameter trees satisfy the conjectured bound with an additive one; the exact conjectured bound follows under several local omission or shell asymmetry conditions. The stronger conjecture that only two marks on any given diameter path suffice is false at order seven. See [Agent 6's exact census and structural proof](im-results/census-and-unique-diameter-agent6.md). Independent review pending. No new original solution count.

## Rooted omission frontier

The [rooted omission census](im-results/rooted-local-omission-agent6.md) establishes safe leaf and safe root-neighbor deletion for every nonempty full-mark level-resolving rooted tree through order 21. The analytic strict-minimum branch-height/top-layer-count criterion provides an unbounded sufficient condition for safe leaf deletion.

**The unrestricted root-neighbor deletion conjecture is false.** [Minimal 23-vertex obstruction and infinite family](im-results/root-neighbor-obstruction-agent6.md): the full nonroot set is level resolving, but deleting either of the two root-neighbors creates a collision. Every leaf remains safely omissible. An exact polynomial branch-graph reduction and exhaustive census (135,458 internally valid rooted branches of order at most 18, 310 compatible directed edges, no cycles within the order-22 budget) prove minimality of the 23-vertex witness. This also extends the original conjecture's unique-diameter sufficient condition to arbitrary-order trees having a nonempty projection group with **at most 21 off-path vertices**. The unrestricted safe-leaf and general omission assertions remain open. The root-neighbor counterexample is not a counterexample to the original diameter bound.
