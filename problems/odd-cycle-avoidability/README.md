# Odd-cycle orientation avoidability

Source: Christoph, Janzer, Petrova and Steiner, [arXiv:2510.11311v1](https://arxiv.org/html/2510.11311v1), Conjecture 6.1 (also introductory formulation). Every orientation of an odd cycle is conjectured avoidable: arbitrarily high minimum out-degree should force a subdigraph of prescribed minimum out-degree avoiding that orientation. Triangle and pentagon orientations and directed cycles are established in the source. [September 2026 follow-up](https://arxiv.org/abs/2609.14368) resolves the four-cycle classification; complete follow-up text and comprehensive novelty assessment remain pending.

## Partial theorems

[Prime shortcuts and signed height gcd (Agent18)](im-results/prime-shortcut-and-height-gcd-agent18.md) proves every connected oriented graph with signed closed-walk gcd one is avoidable (including all net-imbalance-one odd cycles). It also proves every one-minority-arc orientation of C_(p+2) for odd prime p by typed phase shifts and local-lemma sampling.

[Recursive co-parent return partition (Agent46)](im-results/recursive-return-partition-agent46.md) eliminates all positive directed returns of bounded length within co-parent components (pairs sharing an outneighbor). Weighted two-order coloring, common return-set signatures and a recursive asymmetric degree budget prove this for arbitrary length, including composite periods. Consequently a directed path of length p with an alternating co-parent chain of length 2r between its endpoints is avoidable for all positive integers p,r. This covers all one-minority-arc orientations and the C7 net-imbalance-three class with minority arcs separated by one majority arc.

[Parallel two-path theorem (Agent46)](im-results/parallel-two-path-agent46.md) proves avoidability of parallel directed paths of lengths p+2 and 2 for every prime p>=2. Rich vertices choose neighbors of a single co-parent part; poor vertices use an auxiliary bounded-forward-degree ordering and local-lemma sparsification, then independent neighbor choice. The p=3 case covers the adjacent-minority class of C7.

For C7 these arguments, together with the directed case, now cover **114 of 128** labelled cyclic orientations. The remaining 14 belong to one two-source/two-sink class with directed run lengths 2,1,3,1. General Conjecture 6.1 is still open. Next: mixed common-in/outneighbor refinement and composite parallel periods. Independent reviews and external priority are pending; no verified increment.
