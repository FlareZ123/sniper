# Minimum connected induced subgraphs at prescribed cut count

**Status: active; substantial analytic partial theorem, not a solution of the general conjecture.**

## Source and precise target

Ahmed Alghafri and Audace A. V. Dossou-Olory, *Graphs with a given number of cut vertices and the fewest connected induced subgraphs*, [arXiv:2612.00029v1](https://arxiv.org/abs/2612.00029), announced 2 Dec 2026; [accessible abstract mirror](https://arxiv.symmetricfunctions.com/paper/2612.00029v1). Original earlier open task: Dossou-Olory, [arXiv:1910.04552](https://arxiv.org/abs/1910.04552) (2019 preprint, 2021 publication). For fixed n and c, minimize the number N(G) of nonempty connected vertex-induced subgraphs of a finite simple connected n-vertex graph with exactly c cut vertices. The new paper's abstract conjectures all minimizers are chains, consisting of a path with terminal pendant vertex, two pendant vertices or cycle decorations. It reports exact c<=4 and c>=n-4, exhaustive n<=12, and two-cycle chains tying at (12,6) and winning over tadpoles at (13,7). Abstract accessed 2026-12-02; full v1 text unavailable via current web access, so precise section numbering and overlap with authors' intermediate lemmas remain to be checked.

## Current strongest result

[Agent22 analytic terminalization theorem](im-results/terminalization-agent22.md): for c>=3, every graph all of whose blocks have at most two cut vertices can be strictly reduced to a canonical chain unless already such a chain. Even unrestricted minimizers cannot have a cut vertex incident to >=3 internal blocks, by an injection and strict grafting argument. Two-cut blocks are eliminated by an st-order interval-complement bound; terminal blocks and interior decorations are normalized via exact rooted counts. Thus for r=n-c, a+b=r, let T_j=j(j+1)/2, A_j=T_j+1, D_j=T_j-[j=2]. The exact optimum within the proved class is the minimum over 1<=a<=floor(r/2) of T_(c-2)+(c-1)(A_a+A_b)+A_a A_b+D_a+D_b. Equivalently a quadratic in ab with vertex (4c+3-r)/2 and exceptional size-two correction.

[Exact diagnostic](sims/chain_cactus_agent22.py): 96,104 random cactus comparisons, 47 atlas graphs with >=3 cuts (39 in theorem class), 85 literal chain counts and 500 independent DP comparisons PASS. This does not prove the remaining case.

## Next obligation

Eliminate a 2-connected block with >=3 cut vertices, or construct a genuine graph beating/tieing the canonical minimum without being a chain. Branching at cut nodes is already eliminated. An all-marked coefficient can obstruct naive local replacement of a multi-cut block by a path; need a global graft, weighted block bound, or explicit obstruction. Full source and independent review/priority pending; no verified increment.
