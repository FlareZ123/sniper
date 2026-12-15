# Exact projected group parity for arbitrary residual rows

Agent 122, 2026-12-15, issue #6064. **New author-level structural theorem**, relative to the inherited intrinsic open-image / regular-five / paired-step lemmas. It extends A54's clique-row parity equation to nonclique rows, including q8 and q12, without enumerating hidden paths or bounding the host. This is not a solution of unrestricted Problem 41.

## 1. Statement

Use the notation of [A54's six-witness theorem](agent54-parity-witness.md), [A128 ordinary transport](agent128-transport-ledger.md), [A36 reverse red](agent36-red-transport.md), [A35 short cycles](agent35-short-cycle-deficit.md), and [A48 exact pairing](agent48-two-site-overlap.md). In particular R_v is the residual row, h_v=(|R_v|+k_v)/5 its independent-set contribution, L_v the actual paired-extra graph on good leaves, and t_v=h_v + the number of regular five-groups at v. All residual leaves and all actual tags are in the active-support projection W. Image endpoints of mutual-residual edges need not be represented.

For a fixed centre v let g_v be the number of regular-group equivalence classes of the six-witness set J_v defined by A54 (spelled out in Section 2 below). Define two graphs, both on R_v, using only actual projected predicates:

* D_v has directed arc a -> b exactly when (v,a,b) is an **ordinary transported red tag** (A128/A36), with a,b in R_v. Its outdegree is at most one.
* U_v is the undirected graph induced by R_v in the actual paired graph L_v (bad leaves can be included as isolated vertices). Its edges are exactly the projected A48 predicate Pa(v,a,b) between residual leaves.

Let C5_v be the number of directed 5-cycles of D_v (count each oriented cycle once, not five times); P5_v and P10_v the numbers of undirected paired cycles of lengths 5 and 10 in U_v. Let M_v be the number of actual L_v ten-cycles alternating a full regular five-group and five residual leaves. Then

    M_v = C5_v - P5_v - 2 P10_v.
    t_v = h_v + g_v + C5_v - P5_v (mod 2).              (1)

These identities apply for arbitrary residual-row size, subject only to the inherited regular-five and paired-step geometry. In particular, if |R_v|<5, then the correction is zero, recovering A54. If |R_v|=8, M_v<=1 and P10_v=0. If an independent theorem excludes pure paired 5-cycles in a particular branch, then P5_v=0 too, but the general formula needs no such assumption.

All three counted graphs and the regular-group witnesses are expressed using the actual projection; neither the number of unrepresented regular groups nor the length of a hidden path is an input.

## 2. Six witnesses for active regular groups, even with nonclique R_v

Call a regular five-group at v active if it contains a bad leaf (a vertex i with v in R_i) or a good leaf on an actual paired path of L_v. For each of the following candidates retain only actual regular neighbors x of v (Q(v,x)):

1. Source a of any actual tag (i,a,v).
2. A bad leaf i.
3. Origin i of an ordinary transported red tag (i,a,v).
4. Origin i of an outward anomalous red tag (i,a,v).
5. Other image b of a blue tag (i,a,v) with actual Pa(v,a,b).
6. Recipient b of an ordinary or outward red tag (v,a,b) originating at v.

All six are represented: sites, residual sources and actual-tag image endpoints lie in W. For type 5 the test Pa is essential; a singleton's other image need not be a path neighbor.

Every witness is active. The first five follow from the exact red/blue and paired-step normal forms: an actual tag source is a path endpoint; the ordinary origin is in the same regular group as the source's paired neighbor; the outward origin is the actual path's two-step target (it need only be good, not necessarily regular); a paired blue other image is a path neighbor. For outgoing ordinary red tags, if b is regular at v, the ordinary step a-p-b is a residual-to-regular step. It cannot be on a cycle because the coherent directed steps cannot return from that regular group to the residual orbit. For outgoing outward red tags, A11's exact RR/BB correspondence gives an RR sink edge at v with exactly one residual and one regular endpoint p. This is the **outward** case, not the companion case. The latter is exactly the RR case with two residual endpoints and is deliberately excluded from witness type 6. The regular endpoint p has b as an image of vp (the red stub), so b is regular in p's group. An RR edge is a path edge. Thus these witness types remain sound even if R_v is not a clique.

Conversely, an active group with a bad leaf is witnessed by type 2. For a group used by a path, consider the two parity subsequences of the path positions. Each ordinary two-step either stays in a regular label, stays residual, or goes residual-to-regular; a change involving a regular label therefore gives witness 6. A nonordinary two-step is an outward anomalous direction, so the endpoint source and target are represented by witnesses 1 and 4. Every regular label involved in a change is witnessed. If a regular label never changes in a parity subsequence containing it, that subsequence is constant. A path endpoint in it yields type 1.

Only the inner parity subsequence of an odd-order path of order at least 3 can be constant regular and have no endpoint. For either outer endpoint, its paired neighbor is in that regular group. If the endpoint tag is blue, type 5 witnesses the neighbor. If ordinary red, type 3 witnesses its group. A dual red tag would require its paired neighbor residual at v, contrary to the regular label; a companion red tag can occur only on a two-vertex path. Neither endpoint is a singleton. The remaining case is two outward red endpoints. Their two-step arrows are respectively forward at the start and backward at the end. Monotonicity then forces an interior RR sink edge. It has one inner (regular) endpoint, so its other endpoint must be residual by the RR prohibition on two regular endpoints. The other image b of this RR edge supplies an outgoing **outward**, not companion, red tag from v and lies in the inner regular group. Type 6 witnesses it. (For order 3 both endpoint outward arrows would already be contradictory.) Hence every active regular group is witnessed, without the clique-row assumption.

## 3. Inactive groups and exact cycle correction

Every inactive regular group has all five leaves good and none on a path. By the paired-cycle alternation lemma it can meet at most one paired cycle (a regular orbit needs at least three leaves); therefore all five belong to one coherent cycle and form a full step-two orbit. Its partner orbit has size five and is either a whole regular group or five residual leaves. In the first case that partner is also inactive. In the second it is an actual mixed ten-cycle counted by M_v. Inactive regular groups thus contribute an even number plus M_v to t_v-h_v-g_v.

It remains to recover M_v exactly. By A128 and the ordinary case in A36, a D_v arc is precisely an actual directed ordinary step-two arrow on L_v between good residual leaves. On a paired path the directed step graph is acyclic: the two parity strands are paths, each oriented toward a sink. Hence a directed cycle of D_v must lie on an actual paired cycle. On a paired cycle of length m, coherent step-two arrows are the permutation j -> j+2 (or j-2 after reversing the orientation). Each orbit has length m/gcd(m,2). An orbit of length 5 is possible only for m=5 or m=10.

* If m=5, it is one orbit. It must be wholly residual for a D_v five-cycle to occur. In fact regular-orbit cycles have even length. It is counted once in C5_v and once in P5_v.
* If m=10 and both orbits are residual, it is an entirely residual paired ten-cycle. It contributes two directed D_v five-cycles and one P10_v.
* If m=10 and exactly one orbit is residual, the other is a full regular group. It contributes one C5_v and one M_v.
* If neither orbit is residual it contributes none.

There are no other cases. Every coherent step on a paired cycle is ordinary (all leaves on it have paired degree two, so no unmatched-extra anomaly). Conversely a directed closed walk of length five in D_v forces such an orbit; the outdegree-one restriction forbids spurious closed walks. All pure-residual paired cycles are completely represented because every residual leaf belongs to W and the represented Pa predicate is exact. A cycle of U_v is an actual full paired component (maximum paired degree two); it cannot be a subcycle of a hidden longer component. This proves the exact integer identity for M_v and consequently (1).

## 4. Efficient finite gates

[parity122.py](../sims/parity122.py) implements the extension against A91's CNF gate API. For a Boolean adjacency matrix A (zero diagonal), use Boolean-semiring products A2=A*A and A3=A2*A, then

    d_i = OR_k (A2[i,k] AND A3[k,i]).

This computes the diagonal of the fifth power. For D_v, with no loops and outdegree <=1, d_i is true precisely when i lies on a directed cycle of length 5; every such cycle gives five true diagonal bits, hence XOR_i d_i=C5_v mod 2. For U_v, a closed walk of length five in a loopless graph of girth >=5 must traverse a 5-cycle. Indeed any odd closed walk contains an odd simple cycle of no greater length, and no length 1 or 3 is possible. The walk then uses all five steps; its initial vertex is on that cycle. Thus its Boolean fifth-power diagonal XOR is P5_v mod 2. The correction in (1) is the XOR of these two XORs. Boolean products are essential, not integer products modulo two. All gates are defined by the exact host assignment. No additional unrepresented variable is required and the cost is cubic in projected row labels.

The six-witness representatives are computed as in A54: order the represented regular candidates and take each true witness with no earlier true witness in its G-class. XOR these representatives, h_v mod 2, and the two fifth-power diagonals. The helper also permits an independently justified pure-5-cycle exclusion to skip the second diagonal. At q8 h_v=2, so the base bit is false.

## 5. Evidence and limits

The proof above is analytic and conditional on the previously developed graph geometry, not a fully kernel-formalized host theorem. The new helper and independent A91 manifest replay script have been committed to the agent's reusable CI branch. The push-triggered workflow also checks the generalized q8 parity gate integration on one already refuted support case using the existing strict Lean LRAT checker. This is an integration smoke test, not a new exclusion or evidence of necessity by itself. Independent review is welcome.

The general parity relation removes the outstanding special-casing of arbitrary nonclique rows in the exact A54 witness approach, and can be used in the K>=6 frontier. This does not upgrade the verified original-problem count and does not by itself establish the unconditional K<=5 bound; the independent audit of that prior chain is tracked separately in #6064.
