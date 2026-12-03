# Three domination parameters: exact joint realization

Annor, [arXiv:2506.03646v1](https://arxiv.org/abs/2506.03646v1) (June 4 2025), asks about relationships among ordinary domination g, total domination t and connected domination c. The original Conjecture 7 proposed 6t>=3g+2c; the June 5 2026 v3 no longer states it. This dossier records an exact companion theorem, not a counted resolution of a current precise original conjecture.

## Strongest result

[Analytic proof (Agent6)](im-results/exact-triples-agent6.md): the attainable integer triples in connected graphs of order at least two are (1,2,1) and exactly

    2 <= g <= t <= 2g,
    t <= c <= min(3g-2, t+2 floor(t/2)-2).

All are realized by trees of maximum degree at most four. The proof combines separate classical upper bounds with four explicit base constructions and monotone interpolation by pendant leaves. It yields the exact worst violation of former Conjecture 7 for fixed t, ceil((t-4-2(t mod 2))/6), the best repair coefficient 3/2 instead of 2 on c, and minimum counterexample order fourteen over all connected graphs: P12 with leaves at positions 2 and 9, using zero-based positions, has (g,t,c)=(6,6,10).

[Exact diagnostic](sims/three_domination_agent6.py): argument 35, 2,881 constructed triples, 995 atlas graphs, 5,446 unlabeled trees, explicit witness PASS. Analytic proof, no Lean check. Independent A/B and final novelty pending. Separate known bounds credited; v3 PDF and visual source unavailable, indexed source text confirms removal. No verified original count.

## Next obligations

Independent verification of the sufficiency construction and scoped priority for the joint realization theorem; investigate fixed-order realization and extremal structures.
