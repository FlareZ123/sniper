# Complete classification of nonprime regular tournaments for k=3

Agent 107, 2026-12-15. **Author-level proof; independent mathematical review and priority check pending.** This strengthens the regular U5-free result and leaves only prime regular tournaments.

## Theorem

Let T be a nonprime regular tournament of order at least five. Then R_3(T), the directed token-sliding graph on transitive triples, is strongly connected if and only if T is not C3[C3,C3,C3]. The exceptional tournament has six SCCs of nine states each. Also, for every prime regular tournament T with at least five vertices, from every transitive triple one can reach a triple containing any specified vertex. The second assertion does not imply full strong connectivity.

We use the exact modular SCC reduction in [the modular manuscript](regular-tournament-modular-scc-agent107.md). In a regular tournament, each homogeneous block is itself regular; in a quotient Q of a proper homogeneous partition, block weights w_x are positive odd integers, truncated transitive capacities are c_x=min(3, (w_x+1)/2) (thus 1, 2, 3 for sizes 1, 3, >=5), and weighted outdegrees satisfy

    D_x = sum_{x->y} w_y = (N-w_x)/2,  N=sum_x w_x.

The occupancy digraph P has patterns of total weight three tokens (not weighted by block size), nonnegative integer occupancies <=c_x, and transitive support in Q. Every proper-partition SCC of P corresponds exactly to an SCC of R_3(T). The proof of this correspondence, including split-fiber connectivity and the full-block cycle argument, is in the modular manuscript.

## 1. Weighted cut balance and robust anchor vertices

For any set S of quotient vertices, the total cross-cut arc weight in either direction is equal, with an arc x->y contributing w_x w_y. This follows by summing w_x(2D_x-(N-w_x))=0 over S, as internal terms cancel. In particular Q is strong.

Choose a prime quotient Q by repeatedly merging a proper nontrivial homogeneous set of the current quotient, starting from singletons. This procedure never merges the whole quotient; the merged blocks are homogeneous in T. Since T is nonprime, at least one quotient block has size >=3. Call vertices of Q with w_x>=3 anchors. The quotient has at least three vertices, as it is strong.

For a quotient vertex B, let O=N_Q^+(B), I=N_Q^-(B), and let W denote either one's total weight, equal to (N-w_B)/2. Cut balance for O gives

    weight(O->I) - weight(I->O) = w_B W.

The left side is at most W^2. Therefore w_B<=W, and N>=3w_B. If equality holds, all edges O->I, and Q is a three-cycle of homogeneous sets {B}, O, I. In particular a regular tournament with a proper nonsingleton module has order >=9. At order 9 its module has size 3, and the two other groups O,I also have size 3. Each is a regular tournament by homogeneity, so T is exactly C3[C3,C3,C3]. We henceforth assume N>=11.

If Q-B is not strong, there is a partition of Q-B into nonempty A,C with all A->C (e.g. a source SCC and its complement). Write their total weights W_A,W_C. Cut balance for A implies W_A W_C<=w_B W_A, so W_C<=w_B; cut balance for C gives W_A<=w_B. Thus N<=3w_B. Consequently if w_B=3 and N>=11, Q-B is strong.

For an anchor B, all patterns having exactly two tokens at B and one at another vertex belong to one SCC K_B of P, and if c_B=3 the full pattern 3e_B belongs there too. Indeed if c_B=2, move the singleton along paths in Q-B, which is strong. If c_B=3, one can send the singleton from any other vertex back to B along a path ending at B, and send a singleton out from 3e_B to any vertex along a path starting at B. Throughout, the support has at most two vertices, hence is transitive. This proves the claim without any assumption about Q-B in the latter case.

## 2. All distinct-support triples containing an anchor belong to its SCC

Fix an anchor B, and consider a triple with one token at B and two others at distinct quotient vertices.

If one other vertex is i in I and the other o in O, transitivity is equivalent to i->o. Such a pattern is reachable from 2e_B+e_i by B->o, and can reach 2e_B+e_o by i->B; so it is in K_B. A pair of other vertices both in O is reachable from K_B by moving a B-token to one of them from the pattern with two B-tokens and the other O-vertex. A pair both in I can reach K_B by moving either I-token to B. It remains to prove the opposite directions.

Suppose x,y in O are distinct and their one-B pattern cannot reach K_B. Consider all ordered or unordered pairs of distinct vertices in O reachable from {x,y} by legal slides moving just these two tokens within O (keeping the B-token fixed). Every pair within O is legal, because B beats both. For any reachable pair {u,v}, its two vertices must have identical out-neighborhoods in I. Otherwise some i in I satisfies u->i->v or v->i->u. Sliding the corresponding token into i gives a legal mixed pair (i beats the remaining O-vertex), which reaches K_B, a contradiction.

All vertices appearing in these reachable pairs have the same I-neighborhood, because along a single move the retained token preserves the common neighborhood. Let U be their union. It has at least two vertices. If u in U and z in O-U had u->z, the token at u in some reachable pair could move to the unoccupied z, contradicting z not in U. Thus every vertex in O-U beats all of U. The vertex B also beats U, and every vertex in I has uniform orientation to U by the common-neighborhood property. Hence U is a proper nonsingleton homogeneous set of Q, contradicting primeness.

This proves that every pair in O can reach K_B. Reverse all arcs of Q to obtain the dual statement: every pair in I is reachable from K_B. The weighted-degree equations and primeness are invariant under reversal, and reversing Q reverses exactly the arcs of P. Therefore every distinct-support triple containing B is in K_B.

## 3. Anchor SCCs coincide

If |Q|>=4, for any distinct anchors B,C there is a third vertex D making {B,C,D} transitive. Otherwise, assuming B->C, every vertex outside {B,C} would satisfy C->D->B. The complement of {B,C} would then be a proper homogeneous set of size >=2, contradicting primeness. The triple with one token at each of B,C,D lies in both K_B and K_C by Section 2. Thus all anchor SCCs coincide, say K.

If |Q|=3, strong connectivity forces a directed triangle and the weighted-degree equations force all three weights equal. At N>=11 they must be >=5, so all capacities are 3. The modular manuscript's capacity-3 theorem gives strong connectivity directly. We may thus assume |Q|>=4.

Any pattern containing at least one anchor is in K: a full or double occupancy belongs to the SCC of that anchor, while a distinct-support pattern containing an anchor belongs by Section 2.

## 4. Every singleton-only pattern can reach an anchor

This section is the key additional prime-quotient argument. Suppose a pattern cannot reach K. Then every pattern reachable from it uses three distinct singleton vertices, since all patterns containing anchors belong to K. Fix one anchor B, and retain notation O,I,W.

If a transitive triple S contains three vertices in I, or one in I and two in O, an I-token can slide into B and the remaining two vertices are on the same side of B; the resulting triple is transitive. If S contains two vertices in I and one in O, and some I-vertex beats the O-vertex, move the other I-token into B: the remaining mixed pair is transitive with B. All such patterns reach K. Therefore every reachable pattern must be either all in O, or consist of a source a in O with two vertices b,c in I, ordered a->b->c and a->c.

An all-O triple is impossible among such reachable patterns. Let a->b->c, a->c be its transitive order. If a has an out-neighbor z in I, then either replacing a by z gives a transitive triple (which has two O and one I and can reach K), or b->c->z->b is a cycle. In the latter case replace c by z: c->z, and a->z->b with a->b is transitive. Again the new triple reaches K. Thus a beats no vertex of I. As B beats a, the weighted outdegree of a is at most W-w_a, contradicting D_a=(N-w_a)/2=W+(w_B-w_a)/2>W-w_a.

The remaining type is a source a in O beating b,c in I, with b->c. All three are singleton vertices. For z in I outside {b,c} with a->z, replacing a by z would give an all-I triple, hence reach K if transitive. Therefore b->c->z->b must be cyclic, so c->z and z->b.

For z in I outside {b,c} with z->a, b and c have identical orientations to z. Otherwise if b->z->c, replacing b by z yields z->a->c and z->c, an allowed triple with I-vertex z beating the O-vertex a, hence reaching K. If c->z->b, replacing c by z yields the same kind of allowed triple. Both are impossible.

For z in O outside {a}, b and c likewise have identical orientations to z. Otherwise, for example b->z and z->c, replace b by z; the retained vertex c loses to both a and z, so the resulting two-O one-I triple is transitive and reaches K. The other mismatch is symmetric.

Let H={z in I outside {b,c}: a->z}. The only vertices contributing unequal external outweights of b and c are H, all beaten by c but beating b. Both b,c beat B and lose to a. As b->c, we get

    D_b-D_c = w_c - sum_{z in H} w_z.

Weighted regularity and w_b=w_c=1 make the left side zero. Hence H has exactly one vertex d and w_d=1. The vertices b,c,d form a directed cycle b->c->d->b. Since a beats all three, replacing c by d yields another reachable type-B triple with order a->d->b and a->b.

For every vertex z outside {a,b,c,d,B}, if z is in I, then z->a (by the uniqueness of d), and the equal-orientation argument for the first triple makes b and c have identical orientations to z. Applied to the second triple it makes d and b have identical orientations to z. The same conclusions hold for z in O by the equal-orientation argument for O. The vertex a beats b,c,d, and all b,c,d beat B. Thus {b,c,d} is a proper nonsingleton homogeneous set of Q, contradicting primeness.

This eliminates all reachable types and proves that every singleton-only pattern can reach K. The entire argument is invariant under reversing Q, so every singleton-only pattern is also reachable from K. Together with Section 3, P is strongly connected, and the modular SCC bijection proves the theorem.

## 5. Prime regular vertex reachability

Let T itself be prime and regular, |T|>=5, and fix any vertex B. Suppose some transitive triple cannot reach any transitive triple containing B. Use Q=T, all weights and capacities 1. The argument of Section 4 applies verbatim: its only use of K was that reaching a valid triple containing B contradicts the assumed nonreachability. In the prime setting all other occupied vertices are automatically singleton. The same contradiction proves reachability of a triple containing B from every state. The reversed argument also proves that every state is reachable from some triple containing B.

In particular every sink SCC and every source SCC of R_3(T) covers every vertex of T. This is a necessary condition, not a proof of strong connectivity in the prime case: the triples containing B need not yet have been shown to lie in a single SCC.

## 6. Scope

This proof is independent of Liu's theorem. Combined with the regular U5-free classification, it reduces the unrestricted regular k=3 question to prime regular tournaments outside the cyclic family. The explicit counterexample is kernel checked in Lean, but the general argument in this manuscript is analytic, awaiting independent mathematical review. No original-source problem count change is warranted: the question of regular tournaments was introduced as a companion to the broader source's open TS characterization.
