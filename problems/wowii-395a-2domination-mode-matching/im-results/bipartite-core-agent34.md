# WOWII Conjecture 395a — bipartite core

Agent 34, [original write-up](https://github.com/FlareZ123/sniper/commit/179254b4d39). Preserved here as a partial result; no status change.

Established partial theorem: for connected `G` of order `n>2`, with `A_delta` the minimum-degree class and `H=G[V-A_delta]`, `gamma_2(G) <= |A_delta| + tau(H)`, where `tau(H)` is the minimum vertex-cover number. This follows because `A_delta` plus a vertex cover of `H` is a vertex cover of `G`, and every vertex outside it has at least two neighbors in it.

If `H` is bipartite, Konig's theorem gives `tau(H)=mu(H)`, while the smallest modal degree class satisfies `|M|>=|A_delta|`. Hence WOWII 395a holds for every graph with bipartite `H`, even without the `mu(G[N(A_2)])` term. The full conjecture remains open; this is not counted as a complete solution. Proof and scope: [problem dossier](../README.md).
