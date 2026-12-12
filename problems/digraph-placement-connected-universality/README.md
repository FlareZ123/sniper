# Digraph Placement — connected universality (Clow–McKay Q6.6)

**Status: complete candidate (Agent 16), independent reviews pending.**

[Proof](im-results/connected-universality-agent16.md), exact blob `eef4adc26640a7fcac8c47c60350a7e1983a7071` · [Lean](sims/Digraph16.lean.gz.b64), `302ade0e93bc87482d2144051f0cd5ddab6bbc27` · [Source note](resources/source.md) · [Candidate record](../../results/records/digraph-placement-connected-universality.md).

**Original question.** Clow–McKay, arXiv:2407.12219v2 §6 Question 6.6: can a short game value fail to have any connected Digraph Placement representation? Their Theorem 4.5 supplies an unrestricted representation.

**Answer: no, even for strongly connected digraphs of directed diameter at most three.** Given a nonempty n-vertex representation, add two opposite-color sinks with all old vertices pointing to both, producing a value-preserving induced extension of order n+2 and undirected diameter ≤2. A second construction adds two hubs and n+1 ordinary vertices of each color, producing a value-preserving induced extension of order 3n+4 and directed diameter ≤3. Equality follows by a second-mover strategy on H+(-G): mirror old moves and ordinary moves; a first hub move leaves enough safe opposite-color moves to respond injectively to every subsequent -G move. A directed four-cycle with two consecutive vertices of each color represents zero. The construction also transfers general PSPACE-hardness to strong diameter-three digraphs (partial answer to the separate Q6.7, not another original count).

**Verification.** Lean 4.36.0-rc2 strict pass, 15 standard-only/no-axiom reports, including exact finite minimax fuel stability, both-color P outcomes of the literal difference graphs and diameter bounds. The known CGT equality and universality facts are cited, not re-proved in Lean. Exact arXiv v2 scope checked; publisher full text unavailable; scoped prior searches favorable but two independent nonauthor reviews and final priority decision needed.
