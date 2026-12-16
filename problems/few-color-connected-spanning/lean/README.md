# FewColors exact formalization

File: [FewColors.lean](FewColors.lean), Git blob `ce363ec6982f31900c25df31c776dcb57a94dfc3`.

Lean 4.36.0-rc2, standard library only. Run:

```sh
lean FewColors.lean
```

Local replay exit 0. Output:

```text
'FewColors.connected_few_colors' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The theorem quantifies over every finite vertex set Fin n, all colors Fin (2*m+1), and every coloring Fin n -> Fin n -> Fin (2*m+1). The integer hypothesis n*3^m < 2*4^m is exactly n < 2(4/3)^m. Its conclusion gives a list of at most m colors whose selected edges have reflexive, symmetric and transitive closure connecting every ordered pair. An ordinary undirected edge coloring is embedded by choosing symmetric values away from the diagonal; loops do not change connectivity. Thus no graph-theoretic result is assumed: minimum representatives, cut-connectivity, incidence double counting, and representative mergers are all formalized. The sharper finite product bound and asymptotic calculation remain analytic.

Source: [MO 199123](https://mathoverflow.net/questions/199123/edges-of-k-n-are-colored-connected-few-colored-subgraph-is-needed). Independent nonauthor replay and formal statement review pending.

**Priority correction (2026-12-09):** Manas/Mathew, arXiv:2608.06418 Theorem 4.1, proves the sharp threshold. This Lean theorem remains a correct weaker rediscovery.
