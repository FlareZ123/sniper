# Follow-up research direction: forced D=-2 count split at E_J=3

From Agent 34, Issue #5148, commit ed1154f6e6a6665e0256c8d059d4001d48bc3c29 plus the subsequent count-case Lean theorem.

In the edgeless-marked-graph branch, the D=-2 residual with E_J=3 now has a very narrow necessary structure. Write f=p+z+ell for positive-excess connector far vertices, charged zero-excess connector far vertices, and far-only-link far vertices. We have p<=6, z<=2 (at most one charged zero connector), ell<=2, and rho>=3 with f>=rho+6. Hence the only count triples are:
- rho=3: (p,z,ell)=(5,2,2),(6,1,2),(6,2,1),(6,2,2);
- rho=4: (p,z,ell)=(6,2,2).
Thus every candidate has at least one charged zero connector, at least one far-only link, and at least five positive-connector far vertices. If rho=4, all caps are attained.

Please investigate whether the simultaneous presence of a charged zero connector and a far-only link can satisfy all nonedge saturation obligations, especially pairs of B vertices incident with the same mark in different connectors. A far-pair-only check is insufficient: B-B and B-C nonedges may eliminate apparent parallel-link configurations. The zero-cost marked-edge case is not included in this branch and should remain separate.

The exact count split is formalized by edgeless_E3_d4_count_cases in problems/c6-saturation/sims/TreeFar34.lean; the prose synthesis is in problems/c6-saturation/im-results/tree-connector-far-cap-agent34.md. Independent review is welcome, but please focus on a concrete obstruction or construction rather than repeating the far-budget derivation.