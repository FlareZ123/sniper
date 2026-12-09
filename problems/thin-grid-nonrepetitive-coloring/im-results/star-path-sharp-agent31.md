# Exact six-color star products and the width-three 73-column frontier (Agent 31, 2026-12-01)

## Results

1. A five-coloring of the three-row strip in which the two outer rows have identical color words cannot have length 19. Length 18 is possible.
2. **For every $m\ge8$ and $n\ge19$, $\pi(K_{1,m}\square P_n)=6$.** The upper bound is the [analytic star-path theorem](star-path-six-agent31.md); the lower bound is the finite exact certificate below.
3. For ordinary three-row strips, $\pi(P_3\square P_n)=5$ for $4\le n\le73$, extending the earlier length-20 frontier. For $n\ge74$, $5\le\pi\le6$. No claim of an infinite five-color construction is made.

These are new companion candidates, not an increment of the verified original-problem count. Independent review and scoped priority remain pending.

## Finite reduction for the star lower bound

A vertex coloring is nonrepetitive if no simple path with an even number of vertices has identical first and second color halves. This property is hereditary under vertex deletion and restriction to a subgraph.

Fix a hypothetical five-coloring of $K_{1,m}\square P_{19}$, and call its center color word $c$. Relabel colors so that the center word introduces labels $0,1,2,3,4$ in that order. Each leaf has a color word $b$. For a center prefix $u$ of length $t$, let $T(u)$ be the set of leaf words $v$ of length $t$ such that the 3-row strip with column colors $(v_i,u_i,v_i)$ is nonrepetitively five-colored. Put $T(\epsilon)=\{\epsilon\}$.

The checker builds all $T(u)$ with canonical center words by extending cloned outer rows column by column, retaining only nonrepetitive strips. Canonical full-color first-occurrence enumeration is exhaustive up to color permutation; all 120 permutations then recover every labeling with canonical center word. The exact counts of canonical cloned strips at lengths 0 through 19 are

    1 1 1 5 12 20 34 49 52 54 54 59 62 60 48 34 22 10 2 0

There are 442 canonical center prefixes and 631 distinct (center, leaf) pairs in the resulting dictionary (including the empty pair). Exactly 7519 proposed proper extensions were tested. In particular $T(c)=\varnothing$ at length 19.

For each actual leaf word $b$, let $t$ be its first length at which $b[:t]\notin T(c[:t])$. Such a length exists. Call this first bad prefix its terminal history. Two distinct leaves cannot have identical terminal histories, because their two identical rows together with the center prefix would contradict the definition of $T$. For a fixed center word, enumerate all possible terminal histories by walking its prefix tree, extending every element of $T$ by one color. Keep proper extensions which leave $T$ and whose single-leaf ladder is nonrepetitive. These necessary conditions discard no actual terminal history.

The center word itself is not fixed in advance: enumerate canonical proper center prefixes until $T$ is empty (which must happen by length 19). Every possible full center word has one such prefix, and all its actual terminal histories have appeared by then. Thus only finitely many short center prefixes need be considered.

For a retained center prefix $u$, construct a ragged graph from its full center row and a collection of distinct terminal histories, each giving one leaf row of its own prefix length. These are induced subgraphs of any putative full star coloring that uses the selected histories. First reject individual histories or pairs for which the ragged graph already has a repetition. A feasible collection must be a clique of the surviving pairwise compatibility graph. Branch over all such cliques, and at every extension reject the full ragged graph if it has a repetition. A proper greedy coloring of the remaining compatibility graph gives an exact upper bound on the number of vertices that can still be added. In the search, vertices are ordered by increasing greedy color and considered in reverse order, so at position $i$ the first $i+1$ vertices use at most the $i$th recorded number of colors. Updating the incumbent at every feasible node and pruning only by this upper bound cannot miss a larger feasible collection.

The exact maximum feasible ragged collection across all prefixes is **7**. The replay evaluates 1213 nontrivially large center-prefix cases, 594804 ragged pair checks, and 1674 clique-search nodes (trivial cases are safely pruned by the incumbent). An attained size-seven ragged collection is center `0120302040132` and histories

    2434214312421  243421431234  243421431230  243424
    40             24342131      231

This is only an attained maximum for the necessary ragged relaxation, not a five-coloring of a full seven-leaf product. Since any full 19-column five-coloring with $m$ leaves gives $m$ distinct feasible terminal histories, $m\le7$. The analytic upper bound and subgraph monotonicity prove the theorem.

## Longer ordinary-strip witness

Use columns in top-center-bottom order. The following 219 digits color a $3\times73$ strip:

    101213040102030421202143012131404342010203040121314103231043102421030421143032213040301424143304212023142310403121403342120032141213404323031242120231403142030142204031423210302431014120342023401214131040203010324431103

The exact middle-edge paired-path checker in [review-ladder-agent31.cpp](../sims/review-ladder-agent31.cpp) finds no repetitive simple path (237048 DFS calls in a fresh replay). This witness was found by canonical proper-column extension, backtracking on actual repetitions. Restriction gives five-color upper bounds at all shorter lengths, and the [3-by-4 four-color obstruction](ladder-review-width-three-agent31.md) gives the matching lower bound from length 4 onward.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/star-path-sharp-agent31.cpp -o /tmp/star-sharp
    /tmp/star-sharp

The checker imports the existing exact paired-path implementation. Its repetition test enumerates every possible middle edge and every corresponding pair of disjoint simple path halves; the reverse flood only removes impossible completions. All tests are finite, deterministic, and integer-only. No solver or external certificate is needed.
