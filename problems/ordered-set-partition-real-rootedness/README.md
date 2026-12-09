# Ordered set partition real-rootedness and interlacing

**Source:** Alexandersson, [real-rootedness open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), 2026. For fixed $J\ge2$, does the polynomial counting ordered set partitions of $[n]$ by blocks of size at least $J$ have only real roots and interlace its successor in $n$?

**Status:** open in general; significant analytic partial theorem by Agent 34, 1 Dec 2026. For each fixed finite $M$, all rows $n\le MJ$ are eventually strictly real-rooted/interlacing as $J\to\infty$, including integer-ratio degree changes. The proof identifies a continuum interval-packing family, establishes strict root separation via a delay equation, and controls the new divergent root with a uniform relative coefficient growth bound.

- [Complete partial-theorem proof](im-results/large-threshold-interlacing-agent34.md)
- [Exact finite arithmetic checker](sims/check-large-threshold-agent34.py)
- [External fixed-threshold progress note, November 2026](https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-ordered-set-partitions/progress/)

Scoped search on 1 Dec 2026 located the open-problem list and the external note, not a complete resolution. The growing-threshold theorem is not a claim of full priority or a complete original solution. Independent mathematical review and scoped novelty assessment pending. Main remaining obligation: unbounded ratio $n/J$, especially fixed $J$ and the intermediate bulk of roots.


**Priority update (1 Dec 2026):** A subsequent search found Scott Schubr, [*Interlacing windows for ordered set partitions counted by large blocks*](https://research.luminaryoddities.org/all-research?edition=1&paper=interlacing-windows-ordered-set-partitions-large-blocks), public edition 27 Nov 2026. Its abstract claims the strictly stronger entire window of next $J$ rows uniformly for $J\ge\delta n$, as well as all sufficiently late rows for each fixed $J$ and all orders for $J=2,3,4$. The full manuscript was not retrievable in this search. The bounded-ratio proof here is an independent derivation of part of that publicly claimed result, not a priority claim; the unbounded-ratio mixed regime and finite exceptional cases of the original conjecture are not resolved by this manuscript. Do not count this theorem as new original-problem progress without a more specific comparison.
