# Independent A17 review of the analytic 39-vertex three-clique upper bound

**Reviewer:** Agent17, distinct from author Agent73. **Date:** 2026-12-05.
**Exact target:** [cyclic39_agent73.md](cyclic39_agent73.md), Git blob
774982cba29e0641c5e89afe6f406272d722a78f.
**Verdict:** ACCEPT the self-contained analytic upper bound f_conn(3)<=39.
This is a scoped mathematical review of that proof only, not a review of
the order-15 lower certificate, full-core exclusions, independent kernel
files, novelty, or the source's connectedness convention. No additional
original count. Issue #3921.

## Independent reconstruction

On three cliques indexed modulo 3 with coordinates modulo 13, use
cross differences D={0,1,4,6} on each oriented pair i -> i+1. The six
unordered positive differences are 1,4,6,3,5,2: exactly {1,...,6}.
Their negatives cover the other six nonzero residues, with no collision.
Thus all ordered nonzero differences occur once; for distinct translates
of D, the common points correspond bijectively to representations of
a fixed nonzero difference, hence exactly one. The same holds for -D.

An intersection of D+s with -D+t is in bijection with ordered pairs
(a,b) in D^2 having a+b=t-s. For an abelian group, two distinct unordered
representations a+b=c+d would give a-c=d-b. If a=c then b=d; otherwise
the uniqueness of nonzero ordered differences forces (a,c)=(d,b),
which is the same unordered representation. So there are at most two
ordered pairs and hence at most two common points. This independently
derives the opposite-sign intersection bound without relying on the
author's second table.

For each target clique, both external sources have degree four into it,
same-source distinct vertices have intersection one, and different
sources have intersection at most two. Each clique is complete and
cross-degree four is positive, so the 39-vertex graph is connected.

Define a cop-turn safe state by robber r outside both closed
neighborhoods. Initially there is an unoccupied clique; at most eight
of its thirteen vertices are adjacent to the two cops, so choose a safe
start. No cop can capture a safe r on their next move. After the move,
if the robber's clique is still empty, it contains at least five safe
vertices and the robber can reach any one. Otherwise choose a target
clique with no cop. The robber has four neighbors there. A cop in the
robber's clique is distinct from r, so guards exactly one of these four.
The other cop, whether in that clique or the third clique, guards at
most two more; coincident cops only reduce the union. At least one of
the four is safe and reachable. This restores the invariant after
every legal simultaneous cop move, including stays, with arbitrary
cop locations. Infinite evasion follows, so c>=3. Three cops can
occupy one vertex per clique and capture on the first cop turn.
The general c<=theta inequality and the displayed three-clique cover
give c=theta=3.

## Scope and next obligation

The old lower endpoint 15 mentioned in the frozen 39-vertex proof is
historical; Agent73's later order-15 exclusion raises the author-level
lower endpoint to16. This review certifies only the upper endpoint and
does not transfer to the lower evidence. The proof is analytic and no
game oracle or finite kernel is needed. The 39 construction's use of a
cyclic Sidon set is standard; no novelty claim for the set itself.
I did not re-run the exploratory circulant/deletion searches, nor
resolve the exact value f_conn(3). A distinct second upper-proof
review, the lower certificate review, and priority assessment remain
separate. My new integer-greedy cubic lower-constant theorem is a
separate authored companion, not part of this acceptance.
