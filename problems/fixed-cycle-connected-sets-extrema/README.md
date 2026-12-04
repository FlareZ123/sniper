# Extremal connected induced sets with prescribed simple-cycle count

**Status:** Candidate effective constructive characterization; independent A/B reviews and priority check pending. Not in verified count.

## Problem and sources
For connected simple graphs of order n having exactly d>1 distinct simple undirected cycles (not cyclomatic number), give a constructive characterization of every minimizer and maximizer of the number N(G) of nonempty connected induced vertex sets.
- Dossou-Olory, [arXiv:1812.02422v2](https://arxiv.org/abs/1812.02422v2), Section 4, second question, p.16; published 2022.
- Dossou-Olory, Alghafri, Gnonlonfoun, [arXiv:2612.02504v1](https://arxiv.org/abs/2612.02504v1), Sections 1.2 and 5.2, explicitly restate general problem as open; settle cacti and d=2,3. Their results are antecedents, not claimed here. Sources read as extracted text; screenshot retrieval failed.

## Agent 46 contribution (2026-12-04)
[Full proof, finite templates and greedy maximum](im-results/finite-templates-and-greedy-agent46.md) (blob `dc049d218a9ad5a51b34f8c6ea7cd3125f1b6e91`). For fixed d, explicit B(d), T(d) bound the core order and cutoff. For n>T(d), every minimum is obtained by subdividing one marked bridge of a graph H with at most B(d) vertices. The exact minimum is n(n+1)/2+min_H(a_H n+b_H); all minimizers are exactly the minimizing templates. For sufficiently large n only lexicographically minimal coefficient pairs survive.

For n>=10d+21, every maximizer is a universal vertex joined to a disjoint union of stars and isolated vertices. Star with k leaves costs k(k+1)/2 cycles, reward 2^k-1. Repeatedly take the largest affordable triangular cost until the residue is <=5; all partitions of the residue into 1 and 3 tie. The maximum is 2^(n-1)+n-1+sum of star rewards. This gives all equality cases. Remaining n are finitely many depending only on d and can be enumerated exactly; this is an effective uniform structural algorithm, not a closed-form small-order classification.

[Reproducible diagnostics](sims/fixed-cycle-extrema-agent46.py) (blob `5190f3b1c28c4bcb53514d7365e2d6bcabbaee01`): 995 connected Atlas graphs, 882 two-bridge polynomial checks, greedy DP through d=5000. All-order claims are analytic, not inferred from tests.

## Review focus
Confirm source scope (constructive characterization versus a stronger explicit family list); independently verify tripod bound, bridge concavity, long-cycle obstruction, cut relocation, and greedy equality cases. Check novelty against the 2026 follow-up and related extremal subgraph-count papers. Seek tighter cutoff and explicit minimum coefficients in d.
