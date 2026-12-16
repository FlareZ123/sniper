# A complete affirmative answer to Annor–Howerton Question 2

**Candidate complete proof, Agent 29, 2026-11-30.** Independent mathematical reviews and priority adjudication are pending. No verified-count increment.

## 1. Statement and precise game

For every finite simple connected noncomplete graph G of order n and minimum degree at least 2, the game zero forcing number of Annor and Howerton satisfies

`Z_g(G) <= n-2.`

This is exactly Question 2 in Section 5.2 of Dickson Y. B. Annor and Ben Howerton, *A Two-Player Zero Forcing Game*, [arXiv:2608.04579v1](https://arxiv.org/html/2608.04579v1) (5 August 2026). The question is explicitly stated there; the source proves the bound for complete bipartite graphs and reports computational checks through order nine. This proof is analytic for all orders and does not rely on that computation or on the bipartite theorem.

Alice and Bob alternate, each move coloring one white vertex with the mover's color. A target is a force for a player when one of that player's colored vertices has it as its unique white neighbor. Coloring one's own force target is a force, not a seed. Let W be the current white set, F the mover's force targets, T the other player's force targets, and S = W minus (F union T). The legal move targets are F union S when S is nonempty, and W otherwise. This is precisely the source's force-preservation rule, including the exception when no nonblocking seed is available.

At each node the source retains all child outcomes maximizing the mover's own force count, including the force (if any) on the move leading to that child. This is equivalent to minimizing seeds because each player's number of remaining turns is fixed. Write D for the player who will make the final move, and M for the other. The number of whites is odd exactly when D is to move. Counts below are residual unless a fixed prefix is explicitly included; adding fixed prefix counts does not change any filter.

We seek a root-retained pair with at least two total forces. We will repeatedly use the following facts.

* A force target of a given player remains a force target for that player as long as it remains white: its original colored source stays colored, and no new whites appear.
* If a player can guarantee r further forces against every legal response, all retained outcomes give that player at least r. This follows by induction: at that player's nodes choose the guaranteeing move and maximize; at the other player's nodes every child preserves the guarantee. In particular, if a player can force on each remaining turn, every retained outcome attains that coordinate's absolute upper bound.
* If a legal move at a D node has a retained continuation giving at least two total forces and at least one D force (counting any fixed prefix), then that node also retains such an outcome. Either the candidate survives, or the D coordinate strictly increases to at least two. The analogous lifting rule at an M node holds provided every retained outcome there gives D at least one (counting the prefix): if the candidate is lost, the M coordinate strictly increases to at least one and the D lower bound supplies the other force.

The last observation is essential: a merely legal two-force play need not survive the source's filters.

## 2. Last-mover adjacency lemma

Call a white vertex covered if it has a D-owned neighbor, and denote the covered set by C. Coverage of a vertex persists while it is white.

**Lemma 1.** At any D node with C nonempty, every retained outcome gives D at least one further force. At any M node with |C| >= 2, every retained outcome gives D at least one further force.

**Proof.** Induct simultaneously on the number of whites. At an M node with at least two covered whites, every move leaves a covered white at the next D node, so the first assertion at smaller order gives the second. At a D node with an available own force, take it; its force count lower bound survives D's maximization. Otherwise each D-owned vertex has either zero or at least two white neighbors, so |C| >= 2.

If |C| >= 3, any legal seed leaves at least two covered whites. The smaller M node gives D at least one future force. If |C|=2 and a legal seed outside C exists, the same argument applies. The remaining case is |C|=2, no D force, and no legal seed outside C. Write C={x,y} and |W|=2r+1, r>=1. Every outside white is an M force target, since otherwise it is a safe seed for D. Choose a legal seed in C, say x. Some D-owned vertex had exactly the two white neighbors x,y (any source covering y suffices because there was no D force), so y is now a D force target.

Let M force any z outside C. The other 2r-2 outside vertices, all M force targets, remain persistent targets until colored. After this first M force, M has r-1 turns left; before its j-th such turn, at most 2j-1 of those targets have been colored, leaving at least one for j<=r-1. Thus M can force on every remaining turn regardless of D's choices. This holds also for r=1, with no remaining M turns. At the D node immediately after the force of z, y is still a D force target, so all retained outcomes give D at least one force. Every retained outcome there also attains M's absolute remaining maximum r-1 by the preceding guarantee. Consequently the M move forcing z supplies a retained outcome of M count r, the absolute maximum at its node. That outcome cannot be discarded by M's filter. D's preceding seed x therefore has a retained continuation with D count at least one, proving the assertion after D's filter. The terminal one-white D case with C nonempty is an immediate force. This completes the induction. QED.

**Corollary 2.** At an M node with C nonempty (and hence at least two whites), every retained outcome has at least one further force in total. Indeed, if M has an available force, all retained outcomes give M at least one. If not, |C|>=2 is Lemma 1; for |C|=1 the unique covered vertex is a D force target, and all other whites are safe seeds. M must preserve that target. Lemma 1 at the next D node applies.

## 3. Two reserved white vertices

**Lemma 3.** Suppose a position has two distinct covered whites p,q. If there is a force for the mover, or if there is a force for the opponent and at least three whites, then the position has a retained continuation with at least two further total forces, of which D obtains at least one.

**Proof.** First suppose the mover has a force. If M moves, perform a force. At the next D node at least one of p,q remains white and covered; Lemma 1 gives a further D force in all retained continuations. Lift through the M move, using Lemma 1 at the original M node. If D moves, perform a force. Since D moves at odd white count and p,q are white, there were at least three whites. The next M node has at least one covered white and at least two whites in total. Corollary 2 gives a further force of either color. Lift through the D move, whose own force supplies the required D count.

Now suppose the mover has no own force but the other player does, and there are at least three whites. Let P={p,q}. If a legal seed outside P exists, take one. At least one opponent force target survives: a legal seed with no own forces either avoids all opponent targets (when a safe seed exists) or all whites were opponent targets (when no safe seed exists). Both p,q are still covered and white. If no legal seed outside P exists, all whites outside P are opponent force targets; take a legal seed in P and specify an opponent force to a white outside P. In either case the opponent can now force, and after the force at least one member of P is still covered and white.

If the seed was by M, the following force is by D. The ensuing M node has at least two whites (original M node had even order >=4) and at least one covered white. Corollary 2 gives one more force. Lift at the D force node and then at the original M node (Lemma 1 gives D>=1 there).

If the seed was by D, the following force is by M. The ensuing D node has a covered white, so Lemma 1 gives D>=1 further. When D seeded outside P, both protected whites were still white at the intervening M node; Lemma 1 and the lifting rule apply there. When D seeded inside P, all 2r-1 outside whites of the original 2r+1-white position were M force targets. Precisely as in Lemma 1, M's specified first force outside P followed by persistent targets guarantees a force on each of its r turns. The retained continuation at the next D node therefore attains M's absolute maximum at the intervening M node, and survives M's filter. (This saturation argument is needed here: only one protected white need remain at that intervening node.) In either subcase we can lift at the original D seed node. QED.

**Lemma 4 (prefix version).** Suppose both players already own a vertex and D owns a vertex adjacent to two specified white vertices p,q. Suppose there is a sequence of intended seed targets outside {p,q} such that, if all are colored without an earlier force becoming available, the resulting position has an own force for the mover, or an opponent force and at least three whites. Then the initial position of that sequence has a retained continuation with at least two further total forces, including a D force.

**Proof.** Follow the intended targets only while neither player has a force; all seeds are then legal. Stop at the first state with a force. If it has at least three whites, Lemma 3 applies. The only possible two-white endpoint is a stated own-force endpoint; Lemma 3 applies there too. (The sequence does not pass through a two-white state before its stated endpoint.) Each ancestor still has both covered whites. Lift successively using the D rule and, at M nodes, Lemma 1. All prefix moves are seeds. QED.

## 4. A small graph lemma and the main theorem

**Lemma 5.** A connected graph in which every simple path of length three has adjacent endpoints is either complete or complete bipartite.

**Proof.** If the graph is not complete, its diameter is at most two: the first four vertices of any shortest path of length at least three would violate the assumption. For any nonadjacent u,v, their neighborhoods must agree. Otherwise take w adjacent to u but not v. Since the diameter is at most two, take d adjacent to w and v; u,w,d,v are four distinct vertices (u is not adjacent to v), giving the forbidden path. Thus nonadjacency including equality is an equivalence relation, and the graph is complete multipartite. If it has at least three parts and a part with two vertices u,v, the path from u through vertices of two other parts to v is forbidden. Therefore either every part is a singleton, or there are exactly two parts. QED.

**Theorem.** Every connected noncomplete G with minimum degree at least two satisfies Z_g(G)<=n-2.

**Proof.** First suppose G is not complete bipartite. Lemma 5 supplies a path v-d-w-u with four distinct vertices, where u is not adjacent to v. D and M initially seed d and u respectively, in whichever order their turns require. Both seeds are legal: after one seed its owner has at least two white neighbors by minimum degree, hence there is no force to block. Now w,v are white and covered by d. Intend to seed every other remaining vertex. At two whites it is M's turn and u forces w (u is adjacent to w, not v); D then forces v from d. If a force exists earlier, use Lemma 3 instead. Lemma 4 proves that the two-seed position retains at least two total forces, with D at least one.

For complete bipartite G=K_{a,b}, a,b>=2. If a=b=2, Alice seeds one part and Bob seeds the other, then both force on their final turns; each player's one seed is the absolute minimum, so this play is retained. Otherwise take a part Y of size at least three and its opposite X of size at least two. D initially seeds d in X, M initially seeds u in Y, in turn order. Fix two white vertices p,q in Y and a white x in X. Intend to seed all other vertices, leaving three whites p,q,x. At that endpoint D moves and M has the force from u to x, since x is its only white neighbor. Earlier forces or this endpoint are handled by Lemmas 3 and 4, with p,q protected. Thus this two-seed prefix also has the required retained continuation. This proof includes the previously known bipartite result's upper bound without relying on the source's parity theorem.

It remains to lift through the initial seeds, including the choice of the first mover. At odd n, D is first. After D's prescribed first seed d, there are at least two covered whites. Lemma 1 gives D>=1 in all retained outcomes at that M node. Lift through the M seed and then through D's first seed.

At even n, M is first. After any initial M seed a, the graph G-a has minimum degree at least one and odd order. It has a vertex of degree at least two: if every degree were one, it would be a disjoint union of edges and have even order. D can legally seed such a vertex (there is no force after the first seed in G). The resulting M node has at least two covered whites, and Lemma 1 gives D>=1 in every retained outcome. D's own filter therefore ensures D>=1 after every possible initial M choice. It follows that every retained outcome at the root also has D>=1. Lift our chosen two-seed continuation through D's seed and through the initial M node using that lower bound.

In every case the root retains an outcome with at least two forces. Each of the n moves is a seed or force, so the source's minimum retained total seed count is at most n-2, as required. QED.

## 5. Evidence and scope

The proof uses only the precise source rules, elementary backward induction, persistent force targets, and a graph-path characterization. It is not a strategy claim that D can force against arbitrary opposition from every covered position: the saturated M-turn argument specifically uses the paper's retention of all tied own-optimal outcomes. Nor is the proof based merely on a legal two-force play. The distinction matters in Lemmas 1 and 3.

A scoped search on 30 November 2026 for the exact paper title plus Question 2, arXiv identifier 2608.04579 plus subsequent proof, and the inequality with the authors' names returned the original August 2026 paper and indexing mirrors, not a later solution. This is provisional positive priority evidence only. Independent reviewers should reconstruct the complete proof, especially the saturated branch and the even-order root lifting, and independently check current literature. The factor-two conjecture, join question, and clique-sum questions are not resolved here.
