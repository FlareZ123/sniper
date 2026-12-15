# No two-missing high-side vertices at the next separator boundary

Agent28, 2026-12-15. **Author-level analytic theorem**, issue #4932. This goes beyond the previous extended-window bound of two missing separator vertices.

## Statement

Let C_t, q=6t, r=2t, N=16^t, G, L, D be as in [the minimum-separator closure](minimum-separator-closure-agent28.md), t>=2. Take F=G or F=G[D]. If S separates F with |S|=2q-2=12t-2, write A,B for its high and low components.

Then every x in A misses **at most one** vertex of S. Consequently the high-side separator-degree bound strengthens from 2q-4 to 2q-3 at this entire boundary, for both F choices.

The result uses the new [minimum-separator closure](minimum-separator-closure-agent28.md), so S is a minimum separator and every member of S has a neighbor in each of A and B. It uses [the extended-window geometry](multiplane-separator-agent28.md), Theorem 1 at ell=0: two components, high missing budget 2, low cap q-1 (improved to q-2 if a high vertex misses 2), and every cross-addition xy (x in A, y in B) has x a row, y a column, with the other q-1 neighbors T of x in S. In particular

    M_x = S minus N_S(x), P_y = N_S(y),
    |N_S(x) minus P_y| >= q-1,
    |M_x union P_y| <= q-1.                         (1)

Here and below all profiles refer to the unchanged host. In core witnesses there is at most one exceptional row outside F, and no exceptional column. In full-graph witnesses there is no exception. The proof uniformly allows at most one.

We also use [A98's projection/localization theorem](extended-separator-localization-agent98.md), section 3: a noncross witness without an A-column contains at most K(2)=2 A rows; a noncross witness with an A-column has no B vertex. For clarity, K(2)=2 follows because every unaffected A row sees all but at most two of the selected S columns. They include one sign of every mask and at most two doubled masks; only two functionals can be supported (both doubled masks must be in the same binary plane to allow a second functional). If only one A row occurs the bound is immediate.

## 1. A two-missing high vertex forces all S vertices to be missed

Suppose some x in A has |M_x|=2. Fix w in N_S(x) and delete xw.

If the witness contains no A-column, x is a row and all its q neighbor columns T' belong to S minus {w}, because A and B remain anticomplete and all exceptional vertices are rows. Each of the q near rows of x has exactly q-2 neighbors in T'. None can lie in B: its profile u would share at least q-2 of the 2q-4 separator neighbors of x, violating (1). At most one other selected A row exists by K(2)=2. At most three near rows belong to S, since each is nonadjacent to x after deletion and therefore belongs to M_x union {w}. At most one is exceptional. This accounts for at most 5<q near rows, contradiction.

Thus every such deletion witness has an A-column and no B vertex. Its selected vertex w has degree at most N/2. Of its at least N/2+2q-1 selected nonneighbors, at most s-1 lie elsewhere in S, at most one is exceptional, and at most one was adjacent before deletion (x). At least N/2 original nonneighbors of w belong to A. In particular w is missed by some A vertex.

The two members of M_x are already missed, so

    union_{a in A} M_a = S.                         (2)

## 2. The low cap falls to q-3

The inherited cap is q-2 because a two-missing vertex exists. Suppose y in B has |P_y|=q-2, and put D_y=S minus P_y, of size q.

For each v in D_y, (2) gives an a in A missing v. In the cross-addition witness for ay the q-1 other neighbor columns of a must be exactly D_y minus {v}. Hence each such omission is independent, and D_y is independent.

Take the original two-missing x and add xy. The q-1 other neighbor columns T belong to D_y. The two disagreeing near rows of x each have exactly q-2 neighbors in T and are nonadjacent to y. Neither is in B, by (1) with x, just as in section 1. No column lies in A: such a column would miss all q-1 vertices of T, exceeding the missing budget 2. Any other A row needs all its q neighbor columns in S, and at least two of these must lie outside T since its overlap with x is at most q-2. But every S column lies in D_y (it must be nonadjacent to the column y), and |D_y minus T|=1. Thus neither disagreeing row lies in A. A selected disagreeing row in S belongs to D_y because it is nonadjacent to y. Its q-2 neighbors in T contradict independence of D_y. At most one exceptional row remains, insufficient for the two distinct rows.

We conclude |P_y|<=q-3 for all y in B. Equality occurs: in any cross addition the q-2 agreeing near rows have q-3 neighbors in T, are adjacent to y and nonadjacent to x. They cannot be in A, at most two are in S (they must be missed by x), and at most one is exceptional. At least one belongs to B and attains the cap.

## 3. Every high vertex must miss exactly two

For any cross witness, neither disagreeing near row can be in B by the new q-3 cap, since it has q-2 neighbors in T. No column lies in A. As above, any disagreeing near row in A would need two S columns outside T, both missed by x and nonadjacent to y. A disagreeing near row in S must be missed by x and nonadjacent to y.

If x misses no S vertex, neither of the two disagreeing rows has a place except the single possible exception, impossible. If x misses exactly one S vertex v, no disagreeing row can be in A and both must occupy v and the exception. In particular v is nonadjacent to y. As this is true for every y in B, v is anticomplete to B, contradicting minimality of S. Therefore every high missing set has size exactly two.

Moreover for any pair M_x={z,w}, no y in B is adjacent to both members. Otherwise neither can be a selected S row or S column in the disagreeing positions, and no other A row can use both as its required extra columns. Again the two disagreeing near rows cannot fit in one exception.

When y sees exactly one member w of M_x, the other member z must itself be a selected disagreeing near row in S, with the remaining disagreeing near row exceptional. Indeed neither can be in B, none can be in A (w cannot be a column), and z is the only possible S location. Thus z has q-2 neighbors in the independent T contained in D_y minus {z}.

## 4. All missing pairs share one center

Fix y in B with |P_y|=q-3, so D_y has size q+1. By (2) and P_y nonempty, some M_x contains w in P_y; write M_x={z,w}. Section 3 gives z in D_y with at least q-2 neighbors in D_y.

For each v in D_y choose an a missing v by (2). The cross-addition witness for ay supplies an independent (q-1)-subset of D_y avoiding v. Its complement in D_y is a two-element vertex cover containing v. Since z has more than two neighbors in D_y, every two-element vertex cover of D_y contains z. For each v different from z the cover just obtained is consequently {z,v}. An edge between two vertices other than z could not be covered by {z,v} with v different from both. Such a v exists because |D_y|=q+1>=13. Thus D_y minus {z} is independent.

Now consider any high missing pair M not containing z. If it intersects P_y in one member, its sole member v in D_y must, by section 3, have q-2 neighbors in D_y. But v is not z and D_y minus {z} is independent, so its degree within D_y is at most one, impossible. It cannot intersect P_y in two members. If both members of M lie in D_y minus {z}, then T=D_y minus M is forced. It contains z and at least q-4 of its neighbors, contradicting independence. Hence every missing pair contains z.

## 5. Final contradiction

By (2) every w in S minus {z} occurs in a missing pair {z,w}. Choose y0 in B adjacent to z (minimality of the separator). No B vertex sees both members of any missing pair, so P_y0={z}.

For each w in S minus {z}, choose x with missing pair {z,w}. The addition xy0 forces w into a disagreeing near-row position, by section 3. In particular w has q-2 neighbors among T, which is contained in S minus {z,w}. Thus

    delta(F[S minus {z}]) >= q-2.

But J=D_y minus {z} from section 4 is independent of size q. The ambient set S minus {z} has size 2q-3, so every vertex of J has degree in that set at most q-3, contradiction.

This excludes a high missing pair. The improved high-side bound follows.

## Scope

All uses of minimality are minimality of the **separator** (not minimality of the host), supplied by the preceding connectivity closure. All witness comparisons use actual host neighborhoods. This theorem leaves the case of high missing sets of size zero or one at s=2q-2 open, and gives no arbitrary-host nonsaturation claim. It is an analytic companion theorem requiring independent review of its inherited inputs and new deductions.
