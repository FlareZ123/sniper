# Marked-subcubic bound for the one-cycle terminal kernel

## Statement and hypotheses

Let (H) be the exterior of a unique 4-cycle in a cubic bipartite graph. Write (n=|V(H)|). There are exactly four terminals, each of degree two in (H); every other vertex has degree three. The graph (H) is bipartite and (C_4)-free, so its girth is at least six (with forests assigned infinite girth). It may be disconnected.

For any pair (x,y) of terminals, mark (x,y) and leave the other two terminals unmarked. A marked dominating set is a set dominating every unmarked vertex; marked vertices may themselves be selected. For the six local states in which (D_0) is a pair of cycle vertices, the two marked terminals are exactly (P(D_0)). Thus a marked dominating set of this marked (H) is a valid (D_H) for that state.

## Application of the published inequality

Cheng–Shen–Zhang, arXiv:2611.30512v1, Proposition 2.1, proves for every marked subcubic graph (F) of girth at least six that
[
12\dot\gamma(F)\le w(F)+c_7(F)-2s(F)+b_8(F),
]
where marked vertices have weight 4, unmarked vertices of degrees (0,1,2,3) have weights (12,8,5,4), respectively; (c_7) counts unmarked (C_7)-components; (s) counts components of minimum degree at least two containing a mark; and (b_8) counts exceptional (C_8)-components with exactly three marks.

For the marked (H) above:

1. Its total weight is
   [
   w(H)=4(n-4)+2\cdot4+2\cdot5=4n+2.
   ]
2. Every component containing a mark has minimum degree at least two, hence is special. In particular (s(H)\ge1). If the two marked terminals lie in different components, then (s(H)\ge2).
3. There is no unmarked (C_7)-component: such a component would have seven degree-two vertices, but (H) has only four degree-two vertices in total. Thus (c_7(H)=0).
4. There is no exceptional (C_8)-component, since there are exactly two marks, whereas an exceptional component has exactly three. Thus (b_8(H)=0).

Consequently
[
12\dot\gamma(H)\le4n+2-2s(H).
]

### Consequences

- If (s(H)\ge1), then (\dot\gamma(H)\le\lfloor n/3\rfloor). For (n\equiv2\pmod3), this is exactly
  [
  \lfloor n/3\rfloor=\lfloor(n-2)/3\rfloor,
  ]
  proving the required terminal bound in this residue class.
- If (s(H)\ge2), then (12\dot\gamma(H)\le4n-2). For (n\equiv0\pmod3), this implies
  [
  \dot\gamma(H)\le n/3-1=\lfloor(n-2)/3\rfloor.
  ]
  Hence the residue-zero case is also proved whenever the two marked terminals can be chosen in distinct components.

The argument applies to any pair of terminals for the six cycle-pair states. In the connected case (s=1), it does not reach the target when (n\equiv0\) or (1\pmod3). For (n\equiv1\pmod3), even (s=2) gives only (\dot\gamma\le\lfloor n/3\rfloor), one too large. The four mixed states have larger (P(D_0)) and are not covered by this direct marking argument.

## Reproducible finite evidence

The exact Heawood-derived witness and its ten states are checked by `sims/verify_terminal_kernel_agent7.py`. A separate fixed-seed search `sims/random_terminal_sample_agent7.py` generated 25 connected valid exteriors at each (|H|=16,18,20,22,24,26), and performed exact minimum dominating-set search for all ten states in every sample. Best-state-size distributions were:
- (|H|=16): 25 samples with best size 4 (bound 4).
- (|H|=18): 25 samples with best size 4 (bound 5).
- (|H|=20): 10 with best size 4, 15 with best size 5 (bound 6).
- (|H|=22): 23 with best size 5, 2 with best size 6 (bound 6).
- (|H|=24): 25 with best size 6 (bound 7).
- (|H|=26): 24 with best size 6, 1 with best size 7 (bound 8).

The sample uses seed 20261216 and is a reproducible experiment, not a universal proof.

## What this does and does not establish

This is a rigorous partial theorem conditional only on the cited published Proposition 2.1 and the stated exterior hypotheses. It is not a proof of the universal four-terminal lemma. It does not settle the connected residue-zero or residue-one cases, and it does not independently establish the full Kostochka conjecture. No original-problem solution count is changed.

## Next proof obligations

1. Resolve the connected case (n\equiv0\) or (1\pmod3), ideally by exploiting equality/slack in Proposition 2.1 rather than repeating its global weight estimate.
2. Analyze the four mixed states (D_0=(q,t_{q^{opp}})), where (P(D_0)) contains the selected terminal, its two exterior neighbours, and the terminal attached to (q).
3. Determine whether a smallest counterexample to the terminal lemma can be built from a connected (C_4)-free bipartite subcubic exterior with four degree-two terminals.
4. Keep the finite 18-vertex Heawood-derived example separate from universal claims.

Source: K. Cheng, C. Shen, L. Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (23 November 2026), Proposition 2.1 and Corollary 1.6.
