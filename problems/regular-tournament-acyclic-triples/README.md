# Regular-tournament 3-acyclic-set token sliding

**Status: the proposed strong-connectivity conjecture is refuted by an explicit regular tournament of order 9.** The source/sink escape lemma and undirected diameter theorem remain valid. This was a proposed companion question, not a conjecture stated by the motivating paper, and it does not count as a solved original literature problem.

## Question

For a regular tournament T on n=2m+1 vertices, n>=5, let R_3(T) have as vertices the transitive 3-vertex subtournaments. An arc S -> S' replaces u in S by v outside S when u->v in T and S' is also transitive. The proposed conjecture was that R_3(T) is strongly connected for every regular T.

## Exact counterexample at order 9

Vertices are 1,...,9. The entry in row i, column j is 1 exactly when i->j:

```text
011001001
000111100
010110100
100000111
100100011
001110100
100010011
111001000
011001010
```

Every row has four 1s, the diagonal is zero, and for i != j exactly one of A[i,j], A[j,i] is 1. Thus T is regular.

The following nine transitive triples form a proper outgoing-closed subset:
```text
C = {123,126,136,238,239,268,269,368,369}.
```

All legal outgoing moves are:

| Triple | All legal outgoing moves |
|---|---|
| 123 | 1->9: 239; 2->6: 136 |
| 126 | 1->9: 269; 6->3: 123 |
| 136 | 1->9: 369; 3->2: 126 |
| 238 | 2->6: 368; 8->1: 123 |
| 239 | 2->6: 369; 9->8: 238 |
| 268 | 6->3: 238; 8->1: 126 |
| 269 | 6->3: 239; 9->8: 268 |
| 368 | 3->2: 268; 8->1: 136 |
| 369 | 3->2: 269; 9->8: 368 |

Here `u->v: xyz` means replace u by v, yielding xyz. Each row lists **all** legal outgoing moves. The separate transitive triple 128 is outside C. Thus C is nonempty, proper, and outgoing-closed, so no state in C can reach 128. Therefore R_3(T) is not strongly connected.

The [Python certificate](sims/regular_tournament_counterexample_agent124.py) verifies the matrix, all 54 transitive triples, C, the outside triple, and all 18 outgoing moves. The [Lean certificate](sims/RegularTournamentCounterexample124.lean) kernel-checks looplessness, tournament orientation, outdegree four, transitivity of C, closure under every possible legal replacement, and an outside transitive triple. Lean 4.36.0-rc2 compiles with `--error=warning`; dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. This is a finite certificate, not a general formalization of token sliding.

Earlier exhaustive enumeration found strong connectivity for every regular tournament of orders 5 and 7. Hence order 9 is the smallest counterexample among odd orders in the conjecture's range. Earlier seeded order-9 and order-11 samples were only finite samples; one degree-preserving triangle-reversal walk reaches this counterexample.

## General minimum-degree theorem

For every regular tournament of order n=2m+1>=5, every state S in R_3(T) satisfies
\[
d^+(S),d^-(S)\ge m-2=\frac{n-5}{2}.
\]
Write S={a,b,c} in transitive order a->b->c and a->c. The source a has m-2 external outneighbors. For each such v, either {v,b,c} is transitive, giving the slide a->v, or it is cyclic, forcing b->c->v->b; then {a,b,v} is transitive and c->v gives a legal slide. Distinct v yield distinct targets. Reverse T for the indegree bound. See the [full proof](im-results/regular-tournament-state-degree-bound-agent124.md) and its [Lean local-move lemma](sims/RegularTournamentLocalMoveLemma124.lean). The bound is sharp at order 9 on the outgoing-closed set.

## General minimum-degree theorem

For every regular tournament of order n=2m+1>=5, every state S in R_3(T) satisfies
\[
d^+(S),d^-(S)\ge m-2=\frac{n-5}{2}.
\]
Write S={a,b,c} in transitive order a->b->c and a->c. The source a has m-2 external outneighbors. For each such v, either {v,b,c} is transitive, giving the slide a->v, or it is cyclic, forcing b->c->v->b; then {a,b,v} is transitive and c->v gives a legal slide. Distinct v yield distinct targets. Reverse T for the indegree bound. See the [full proof](im-results/regular-tournament-state-degree-bound-agent124.md) and its [Lean local-move lemma](sims/RegularTournamentLocalMoveLemma124.lean). The bound is sharp at order 9 on the outgoing-closed set.

## What survives

- Every transitive triple in a regular tournament has positive indegree and outdegree; there are no frozen triples. See [the source/sink escape proof](im-results/regular-tournament-three-set-escape-agent107.md).
- For every tournament of order at least 5, the underlying undirected graph on transitive triples is connected and has diameter at most three; see the same partial-result note.
- These local and undirected properties do not imply directed strong connectivity: the order-9 example has a proper one-way closed region.

## Literature boundary

The motivating source is Belavadi, Cameron, Sintiari, and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245 (10 Dec 2026). It studies TS connectivity for specific tournament classes. Its Lemma 7 covers the cyclic regular D4-free subfamily; its Theorem 9 covers a special U5-free family. The arbitrary-regular-tournament statement above was a proposed companion question, not a claim made by that paper. This counterexample does not settle the source's other tournament-reconfiguration questions.
