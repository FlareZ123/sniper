# Sharp dense half in K4-free graphs

## Original problem — OPEN

Ignacy Buczek, Andrzej Grzesik, Piotr Kuc, [Seeking the dense half in K4-free graphs, arXiv:2611.07082v1](https://arxiv.org/abs/2611.07082), Conjecture 2.3 (submitted 2026-11-04): for every K4-free n-vertex graph G, D^b_(2,infinity)(G)<=425 n^2/6498+o(n^2), where D^b_(2,infinity) is the minimum over balanced bipartitions of the larger of the two class-edge counts. The paper reports upper constant 0.0671 (computer-assisted) and provides the lower construction joining a 32/57-mass independent set to a balanced C5 blowup of mass 25/57. The broader question comes from Balogh–Clemen–Lidický, 10 problems for partitions of triangle-free graphs, arXiv:2203.15764. Dated source/priority status 2026-12-07: explicit current conjecture text retrieved via an indexed primary passage; direct arXiv abs/PDF unavailable to the tool; no full solution identified in scoped search. See [source notes](resources/source-notes.md).

## Current mathematical advance

[A90 sharp regular-core theorem and stability](im-results/regular-core-agent90.md): for every join of an independent set with an arbitrary regular triangle-free graph, D<=425 n^2/6498+O(n), with sharp equality classification in the fractional model. Any nearly extremal regular-core join is quantitatively close to the source C5 join: for normalized fractional deficit epsilon<1/20000, core mass differs from 25/57 by <=25 epsilon and normalized core degree differs from 2/5 by <=110 epsilon; deleting at most 5 times that degree deficit times the core order leaves a nearly complete, nearly balanced C5 blowup. Exact fractional optimization reduces to finitely many cuts with at most one split core class, including weighted regular cores. The proof combines two published sparse-half theorems with elementary neighborhood cuts; [Lean scalar checks](sims/RegularCore.lean) 15/15 kernel PASS on 4.36.0-rc2, standard axioms only. Author-level partial theorem, independent review and external novelty pending. No new verified-original count.

## Next obligations

Extend the bound to irregular triangle-free cores (control the degree imbalance between core halves), investigate weighted finite K4-free blowups outside the join class, or develop a global argument. Independent mathematical reviewer requested. The original universal conjecture remains open.
