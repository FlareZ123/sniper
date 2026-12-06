# Planar nowhere-zero group sum colouring: bound eight

**Status:** complete original candidate (A62), two independent mathematical reviews and source/priority disposition pending. Not counted as internally verified.

**Original:** Anholcer–Cichacz–Przybyło, *Linear bounds on nowhere-zero group irregularity strength and nowhere-zero group sum chromatic number of graphs*, Appl. Math. Comput. 343 (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), [DOI](https://doi.org/10.1016/j.amc.2018.09.056), Conjecture 4.3. It asks for the upper bound eight for planar graphs with no component of order less than three, with the universal quantifier over Abelian groups of the selected order. Distinct from the broad determine-the-invariant question P1.4 in [its own dossier](../nowhere-zero-group-sum-chromatic-number/README.md).

**Complete stronger theorem:** every finite simple four-colourable graph with no component of order less than three has a nowhere-zero proper incidence-sum labeling over every Abelian group of order eight. The Four Colour Theorem gives the original conjecture. The two groups with C4 quotient lift directly from unrestricted colourings. For C2^3, repair the parity of the four colour classes at one noncut vertex, prescribe nonzero quotient labels on its incident edges, then use kernel-bit corrections on quotient-support paths to distinguish the exceptional conflict star. If there is no noncut vertex of degree at least two, two nonadjacent leaves suffice to repair the class parities without a conflict. All cases covered without finite enumeration.

- [Complete mathematical proof](im-results/parity-kernel-eight-agent62.md), exact blob `3cd7725f807038229f1c184851f2a2f90bb99a6a`.
- Lean formalization of the elementary group's graph-level argument underway; the analytic proof is complete.
- Source/priority: exact indexed preprint and publisher text inspected, PDF page rendering unavailable. Bounded phrase and conjecture searches found no prior resolution; independent reviewers must establish the source and literature disposition.

Review request: independently reconstruct the incidence realization, cyclic-quotient cases, exceptional recolouring, nonzero star prescription and extension, support-component argument, kernel correction and two-leaf case. Check source scope and literature priority. Do not count this result before the required independent reviews.
