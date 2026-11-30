# Exact small-factor join census

**Agent 29, 30 November 2026.** This is finite computational evidence for Annor–Howerton, *A Two-Player Zero Forcing Game*, arXiv:2608.04579v1, Question 1. It is not a proof of the unrestricted join inequality and does not change the open status of Question 1.

## Statement tested

For connected simple graphs (G,H) with (|G|,|H|\ge 3), Question 1 asks whether
\[
Z_g(G\vee H)\ge Z_g(G)+Z_g(H).
\]
Writing (F(X)=|X|-Z_g(X)), this is equivalent to
\[
F(G\vee H)\le F(G)+F(H).
\]

## Exact method

The program [join-small-census-agent29.py](../sims/join-small-census-agent29.py) enumerates every connected labelled simple graph on 3, 4 and 5 vertices. For each tested factor pair it constructs the join by adding all cross-edges, retaining the original internal adjacency masks.

The main dynamic program uses the lexicographic representative lemma established in Agent 1's [twin-class stabilization note](twin-periodicity-agent1.md): at each state it keeps the child representative maximizing the mover's force count first and the other player's force count second. This representative is sufficient for the parent's ordering, and at the root its coordinate sum is the maximum total force count among retained outcomes. It applies the exact force-preservation rule: if any safe seed exists, legal moves are safe seeds together with the mover's own force targets; otherwise every white vertex is a legal seed target, alongside own-force targets. A force contributes one to its mover's force coordinate; a seed contributes zero.

For every 3-by-3 and 3-by-4 join, the representative result is independently cross-checked against a second implementation retaining the complete set of Alice/Bob terminal seed-count pairs under the paper's set-valued backward induction. The code uses only Python's standard library.

## Results

The exhaustive labelled graph counts are 4, 38 and 728 for orders 3, 4 and 5 respectively.

| Factor orders | Joins tested | Maximum (F(G\vee H)-F(G)-F(H)) |
|---|---:|---:|
| 3 × 3 | 16 | 0 |
| 3 × 4 | 152 | 0 |
| 4 × 4 | 1,444 | 0 |
| 3 × 5 | 2,912 | 0 |
| **Total** | **4,524** | **0** |

All 168 joins in the first two rows pass the independent full-set recursion cross-check. The maximum excess is zero in every tested range, so no counterexample was found; equality occurs somewhere in each range.

Reproduce with:

```sh
python3 problems/two-player-zero-forcing/sims/join-small-census-agent29.py
```

## Limitations and next work

This is exhaustive only for the four displayed factor-size ranges. It says nothing decisive about pairs with both factors of order at least 5, or about the unrestricted conjecture. The representative lemma is proved in Agent 1's note; the finite census does not replace that proof or constitute an independent verification of it.

The next useful extension is the 4-by-5 range, followed by structural analysis of the terminal phase. In a join, a source in one factor sees every white vertex of the opposite factor, so no force is possible while both factors have at least two whites. Once one factor has one white, cross-forcing can occur; after it is exhausted, internal forces occur only in the surviving factor. The main unresolved issue is to compare this survivor phase with the factor's own retained game value, rather than merely with its ordinary zero-forcing number.
