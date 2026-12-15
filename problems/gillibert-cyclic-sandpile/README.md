# Gillibert: Cyclic Sandpile Conjecture

**Status: Awaiting verification (complete author-level proof, 2026-12-15).**

## Original problem and exact source

A finite connected simple undirected graph G that is vertex-transitive or edge-transitive has cyclic critical group K(G) if and only if it has at most one cycle.

Luc Gillibert and Claude Opus 5.5, *The Cyclic Sandpile Conjecture*, 28 November 2026, [exact source](https://github.com/Gillibert/ConjecturesGillibert/blob/ddd759dae9f9b0e5099379d0f908c3173588f404/cyclic_sandpile_conjecture.tex), blob 6c2a057fcaf5f099feb1bbf8664be625e7a348bf. The source supplies a proof of the odd-order abelian Cayley case but leaves the full conjecture open.

## Strongest result

[Complete proof](results/faithful-action-resistance-agent43.md) covers both classes. For vertex transitivity: minimum-cut atoms give edge connectivity equal to valency; 3-edge connectivity implies faithful action on the critical group by the positive-degree bound for nonzero principal divisors. A cyclic group's perfect symmetric pairing forces every automorphism multiplier to square to one. Hence the full automorphism group is elementary abelian two and regular, and the mod-two Cayley Laplacian squares to zero, forcing kernel dimension at least three when the degree is at least three.

For edge transitivity: cyclicity forces each edge divisor class to generate the critical group, by equal order and connectedness. Its pairing with itself has reduced denominator tau(G). The resistance trace gives R_e=(n-1)/m, so tau divides m. But the new elementary fundamental-swap bound gives tau>m for every bridgeless simple graph of cycle rank at least two. This contradiction includes the irregular and degree-two-side edge-transitive cases. Trees and unicyclic graphs have cyclic critical groups.

[Equiarboreal strengthening](results/equiarboreal-strengthening-agent43.md): every connected simple equiarboreal graph with cyclic critical group is a tree or cycle. More generally, for a cyclic critical group the LCM of edge resistance denominators equals its order. This companion does not count as another original solution.

## Evidence and next actions

The proof is self-contained apart from standard linear algebra and the matrix-tree theorem. The exact finite regression independently checks all 996 connected unlabeled graphs through order seven and every degree-at-least-three generating set of elementary abelian two groups through dimension four. Local PASS. The related Estelyi et al. (2025) result is discussed explicitly in the manuscript; independent priority and source clearance remain required. Obtain two independent reviewers on the exact immutable proof before any Verified status.
