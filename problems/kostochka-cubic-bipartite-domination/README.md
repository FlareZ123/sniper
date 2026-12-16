# Kostochka's conjecture: cubic bipartite domination

## Exact original problem

Kostochka's conjecture asks whether every finite cubic bipartite graph (G) of order (N) satisfies
[
  \gamma(G)\le \left\lfloor N/3\right\rfloor.
]
The 2026 theorem of Cheng, Shen, and Zhang settles the (C_4)-free cubic-bipartite case. The exactly-one-(C_4) case is now also proved below. Graphs with two or more 4-cycles remain open in this dossier.

Sources:
- K. Cheng, C. Shen, and L. Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (2026), especially Proposition 2.1 and Theorem 1.5.
- P. Dorbec and M. A. Henning, *The 1/3-conjectures for domination in cubic graphs*, Journal of Graph Theory, DOI 10.1002/jgt.70138 (first published 7 October 2026). Their earlier result treats the cubic bipartite case with neither a 4-cycle nor an 8-cycle.

## Established theorem: at most one 4-cycle

If (G) is cubic bipartite and has no 4-cycle, then (gamma(G)\le\lfloor N/3\rfloor) by Cheng–Shen–Zhang. If (G) has exactly one 4-cycle, the same bound follows from the complete proof in [the one-4-cycle manuscript](results/one-four-cycle-case-agent7.md).

The one-4-cycle proof selects any mixed state (D_0=\{v_i,t_{i+2}\}), deletes its pre-dominated exterior (P(D_0)=\{t_i,t_{i+2}\}\cup N_H(t_{i+2})), and obtains a bipartite (C_4)-free graph (F) on (n-4) vertices with only degrees two and three. There are four or six boundary vertices, all distinct and of degree two after deletion, plus the two untouched terminals. Hence (w(F)=4n-10) or (4n-8). The unmarked special-case-free form of Proposition 2.1 gives (12\gamma(F)\le w(F)\le4(n-2)), and adding the two vertices of (D_0) yields (gamma(G)\le\lfloor N/3\rfloor). All four mixed states work.

The exact finite witness replay is in `sims/verify_terminal_kernel_agent7.py`; a fixed-seed exact-search sample is in `sims/random_terminal_sample_agent7.py`. These support reproducibility but are not used in the proof.

## Remaining open scope

By applying the zero-cycle theorem and the exactly-one-cycle theorem componentwise, the bound also holds when every connected component contains at most one 4-cycle. The arguments above do not handle a connected component containing two or more 4-cycles. The full Kostochka conjecture remains open here. Do not count this subcase theorem as a solution of the full original conjecture.
