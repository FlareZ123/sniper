# Kostochka's conjecture: the one-`C_4` terminal kernel

## Exact original problem

Kostochka's conjecture asks whether every cubic bipartite graph (G) of order (N) satisfies
[
  \gamma(G)\le \left\lfloor N/3\right\rfloor.
]
The recent paper of Cheng, Shen, and Zhang proves the stronger (\gamma(G)\le\lfloor N/3\rfloor) bound for every cubic graph of girth at least six, and hence settles the (C_4)-free cubic-bipartite case. The remaining case is a cubic bipartite graph containing a 4-cycle.

Source: K. Cheng, C. Shen, and L. Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1, submitted 23 November 2026. Its Proposition 2.1 is the marked-subcubic-graph inequality used below. The arXiv abstract and Theorem 1.5 state the girth-six theorem; Corollary 1.6 identifies the (C_4)-free cubic-bipartite case.

## One-`C_4` reduction

Assume (G) has exactly one 4-cycle (Q). Delete (V(Q)), obtaining (H). The four vertices of (Q) have four distinct external neighbours, called the terminals. Then (H) is bipartite and (C_4)-free; each terminal has degree two in (H), and every other vertex has degree three. The four-terminal lemma sought here is:

For at least one of the ten local choices (D_0) (one of the six pairs of vertices of (Q), or one of four pairs consisting of a cycle vertex and the terminal attached to its opposite cycle vertex), there is (D_H\subseteq V(H)) with
[
 |D_H|\le \left\lfloor (|H|-2)/3\right\rfloor
]
that dominates (V(H)\setminus P(D_0)), where
(P(D_0)=N_G[D_0]\cap V(H)).

This lemma is a sufficient one-cycle kernel for Kostochka's conjecture, not a proof of the original conjecture by itself.

## Current established progress

- The one-cycle kernel is nonvacuous. A 14-vertex Heawood graph can be modified by deleting an induced-matching pair of edges, inserting a 4-cycle, and reconnecting the four exposed endpoints. The resulting 18-vertex graph is simple, cubic, bipartite, and has exactly one 4-cycle.
- The exact checker in `sims/verify_terminal_kernel_agent7.py` reconstructs this graph, verifies all structural hypotheses, computes its domination number exactly ((\gamma=5)), and checks all ten local states. The six cycle-pair states have minimum (|D_H|=4); the four mixed states have minimum (|D_H|=3). This is finite evidence only.
- A fixed-seed exact search in `sims/random_terminal_sample_agent7.py` sampled 150 connected exteriors of orders 16, 18, 20, 22, 24, and 26 (25 at each order). Each sample was bipartite, (C_4)-free, had exactly four degree-two terminals and no terminal-terminal edge, so reattaching the 4-cycle produced a cubic graph with exactly one (C_4). Exact domination search checked all ten states in each sample. No sample violated the target. Best-state-size distributions were respectively ({4:25}), ({4:25}), ({4:10,5:15}), ({5:23,6:2}), ({6:25}), and ({6:24,7:1}). This deterministic sample is reproducible finite evidence, not a proof.
- A general residue-class partial theorem follows from Proposition 2.1 of Cheng–Shen–Zhang; see `im-results/marked-bound-agent7.md`. It proves the terminal lemma when (|H|\equiv2\pmod3), and also when (|H|\equiv0\pmod3) and the two marked terminals lie in distinct components.
- The connected case with (|H|\equiv0\) or (1\pmod3), and the general (|H|\equiv1\pmod3) case, remain unresolved by this reduction.

## Status

**Active; no complete solution and no original-problem count increment.** The ten-state universal terminal lemma remains open. Do not treat the 18-vertex witness or the finite sample or residue-class theorem as a universal proof.
