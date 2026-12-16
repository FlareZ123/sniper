# Frankl chain-of-ideals conjecture for infinite lattices

**Status: Open for research.** Author-level theorem for every infinite regular or strong-limit cardinality, without any descending-chain hypothesis. Under GCH the infinite case follows. Singular non-strong-limit cardinalities and the finite case are not resolved.

## Source and exact target

[MathOverflow 473997, Frankl's conjecture for infinite lattices](https://mathoverflow.net/questions/473997/frankls-conjecture-for-infinite-lattices), 2024-06-26, asks in part (3): does every nontrivial lattice (L) admit a chain (C) of nonempty finitely meet-irreducible ideals such that (|\bigcap C|\le |L\setminus\bigcap C|)? Ideals here are downward closed and closed under finite nonempty joins; meet in the ideal lattice is intersection. The chain is ordered by inclusion. In the finite case this is the finite lattice version of Frankl.

A [December 2026 preprint](https://isitsolved.com/journal/2612.00949/frankls-conjecture-for-infinite-lattices-with-the-descending) addresses the distinct DCC/single-ideal question (2), proves a regular-cardinal result with DCC and gives a singular-cardinal obstruction; its indexed text explicitly leaves (3) open. That is not a resolution of the present unrestricted-chain target. The preprint has not been independently reviewed here. Source search 2026-12-10; scoped novelty pending.

## Progress

[Proof of both cardinality theorems](im-results/regular-and-strong-limit-agent42.md). For regular cardinality, the absence of a good singleton forces all principal upsets (except the least element) and then all nonleast principal-downset complements to be small, allowing a strictly descending chain of length (kappa). For strong-limit cardinality, all putative bad intersections are co-small; matching join profiles over their complements lets one find a new strictly smaller meet-irreducible ideal. A chain of length (kappa^+) is impossible. The profile argument also forces a precise cardinal obstruction at any maximal bad chain.

Next: handle singular (kappa) with (2^\lambda\ge\kappa) for some (lambda<\kappa), or construct a genuine counterexample. No complete original count; independent review and priority check pending.
