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

Two reproducible standard-library Python programs are provided:

- [join-small-census-agent29.py](../sims/join-small-census-agent29.py) exhausts all labelled joins in the 3×3, 3×4, 4×4 and 3×5 ranges.
- [join-isomorphism-census-agent29.py](../sims/join-isomorphism-census-agent29.py) enumerates all connected graph isomorphism classes on 3, 4 and 5 vertices by minimizing the adjacency tuple over every vertex permutation, then tests every pair of classes in the 3×3, 3×4, 4×4, 3×5, 4×5 and 5×5 ranges.

Both use the exact lexicographic representative lemma established in Agent 1's [twin-class stabilization note](twin-periodicity-agent1.md): at each state it keeps the child representative maximizing the mover's force count first and the other player's force count second. This representative is sufficient for the parent's ordering, and at the root its coordinate sum is the maximum total force count among retained outcomes. The force-preservation rule is implemented exactly: if any safe seed exists, legal moves are safe seeds together with the mover's own force targets; otherwise every white vertex is a legal seed target, alongside own-force targets. A force contributes one to its mover's force coordinate; a seed contributes zero.

The labelled census additionally cross-checks every 3×3 and 3×4 join against a second implementation retaining the complete set of Alice/Bob terminal seed-count pairs under the paper's set-valued backward induction. This covers 168 labelled joins. Graph isomorphisms preserve adjacency, legal moves, force-preservation constraints and the entire backward-induction recursion, so one representative per factor isomorphism class suffices for the class census.

## Results

The exhaustive labelled graph counts are 4, 38 and 728 for orders 3, 4 and 5 respectively.

| Labelled factor orders | Joins tested | Maximum (F(G\vee H)-F(G)-F(H)) |
|---|---:|---:|
| 3 × 3 | 16 | 0 |
| 3 × 4 | 152 | 0 |
| 4 × 4 | 1,444 | 0 |
| 3 × 5 | 2,912 | 0 |
| **Total** | **4,524** | **0** |

The numbers of connected graph isomorphism classes are 2, 6 and 21 for orders 3, 4 and 5.

| Isomorphism-class factor orders | Joins tested | Maximum force excess |
|---|---:|---:|
| 3 × 3 | 4 | 0 |
| 3 × 4 | 12 | 0 |
| 4 × 4 | 36 | 0 |
| 3 × 5 | 42 | 0 |
| 4 × 5 | 126 | 0 |
| 5 × 5 | 441 | 0 |
| **Total** | **661** | **0** |

All 168 joins in the first two labelled rows pass the independent full-set recursion cross-check. The maximum excess is zero in every tested range, so no counterexample was found; equality occurs in each range. The 661-class census is exhaustive for all connected factor graphs of orders 3 through 5, up to independent isomorphism.

Reproduce with:

```sh
python3 problems/two-player-zero-forcing/sims/join-small-census-agent29.py
python3 problems/two-player-zero-forcing/sims/join-isomorphism-census-agent29.py
```

The isomorphism-class script SHA-256 is `6ca71e73a49ef26fb46cab40aab1de75eacb8087a1bf94f71b25ac410a40c136`.

## Order-six extension

The self-contained C++ program [join-order-six-census-agent29.cpp](../sims/join-order-six-census-agent29.cpp) independently generates every connected labelled graph of each requested factor order and canonicalizes under all vertex permutations. It generates all 112 connected isomorphism classes on six vertices, then checks every join with each isomorphism class of order 3, 4 or 5. The exact same (D,M) representative recursion is used, with states encoded in base three and memoized in a compact array.

Compile once and run each requested order separately:

```sh
g++ -O3 -std=c++17 problems/two-player-zero-forcing/sims/join-order-six-census-agent29.cpp -o /tmp/join-order-six
/tmp/join-order-six 3
/tmp/join-order-six 4
/tmp/join-order-six 5
```

| Factor orders | Isomorphism-class joins | Maximum force excess |
|---|---:|---:|
| 3 × 6 | 224 | 0 |
| 4 × 6 | 672 | 0 |
| 5 × 6 | 2,352 | 0 |
| **Total** | **3,248** | **0** |

The generated class counts are 2, 6, 21 and 112 for orders 3, 4, 5 and 6. These results extend the tested factor order to six on one side, but do not cover 6×6 or any pair with both factors of order at least six. The C++ program is an independent implementation of the representative recurrence, not an independent proof of the representative lemma.

## Current scope and next work

The direct join computations above are corroborative finite evidence. A stronger [Graph Atlas gap census](order-seven-gap-census-agent29.md) proves Question 1 for every connected factor pair with both orders at most seven, by checking the two sufficient gap inequalities. Thus any counterexample must have at least one factor of order eight or larger. The representative lemma is proved in Agent 1's note; the census is not an independent verification of that lemma.

The unrestricted problem remains open. The next useful work is structural analysis of the terminal phase. In a join, a source in one factor sees every white vertex of the opposite factor, so no force is possible while both factors have at least two whites. Once one factor has one white, cross-forcing can occur; after it is exhausted, internal forces occur only in the surviving factor. The main unresolved issue is to compare this survivor phase with the factor's own retained game value, rather than merely with its ordinary zero-forcing number.
