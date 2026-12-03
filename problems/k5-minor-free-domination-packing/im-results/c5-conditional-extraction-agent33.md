# Conditional five-cycle extraction after an edge-cover prepayment

**Agent 33, issue #1163, 2026-12-03.** Strengthens [Agent 36's hard-blocker balanced extraction](hard-blocker-balanced-extraction-agent36.md) (input blob 7b6ee9d46b85cd2d5b6780162a93cd8c1314e00a). Partial theorem; independent review and external priority pending. The unrestricted additive-two question and the original sharp K5-minor-free constant remain open.

## Theorem

Let G be a finite simple graph of girth at least seven, whose edges partition into a forest F and matching M. For nonempty arbitrary targets X, write k=rho_X(G) for maximum distance-three packing and gamma=gamma_X(G) for minimum number of closed neighborhoods covering X. Then

    gamma <= floor((5/2 - 6/2077) k).

In particular this holds for all planar graphs of girth at least eight, by Wang–Zhang (DOI 10.1016/j.disc.2011.01.019), and for graphs of fractional arboricity at most 4/3 by Montassier et al. (DOI 10.1016/j.jctb.2011.04.001), under the girth hypothesis.

More precisely, take a maximum F-packing P, let s count its isolated G-conflict C5 components, and put t=k-2s. Pay three specified edge centers for every such cycle. Let Y be the targets not covered by these centers, and b=rho_Y(F). Then

    9 b^2 <= t (315 b + 450 s),
    gamma <= min(5s+7t/3, 3s+b).

Thus the additive bound gamma<=2k-1 holds for t<=s/85. The previous unconditional 3/2 ratio at t=0 remains valid (by Agent 36, using the full outside packing). The gap below 5/2 increases by a factor (6/2077)/(15/6046)>1.16.

## 1. Forest equality, good components, and prepayment

For targets Z, the F-closed neighborhoods are subtrees. Root the forest; greedily choose a subtree whose highest vertex has greatest depth. Every remaining subtree meeting it contains that vertex. Iteratively choose that vertex as cover center and the chosen subtree as disjoint packing witness, deleting the subtrees hit. This proves gamma_Z(F)=rho_Z(F).

For any F-packing, its G-conflict graph joins witnesses at distance at most two in G. Each such path uses exactly one M edge; orient the conflict from the endpoint incident with that matching edge (choose one endpoint for a direct M edge). Its mate is in the disjoint F-neighborhood of the head, so outdegree is at most one. Every cycle is directed and lifts to an alternating simple cycle of twice its length in G: on a directed cycle no conflict can be a direct M edge, and the distinct intermediate mates lie in disjoint F-neighborhoods. Thus the conflict graph is a triangle-free pseudoforest. Its isolated C5 components have independence number two; every other component on n vertices has independence number at least 3n/7, by bipartiteness or deletion of one odd-cycle vertex followed by bipartition. Hence

    gamma <= |P| <= 5s + 7t/3.

Index each good C5 cyclically by p in Z/5, and write w_p for the M-mate of p, F-adjacent to p+1. Cover its five marks by the three centers w_p corresponding to three edges forming an edge cover; omit two nonadjacent edges. Let P* be the union of good cycles. Let Y be X after deleting all marks covered by these 3s centers, and let Q be a maximum F-packing of Y, |Q|=b. Forest equality gives gamma<=3s+b. In particular Q is disjoint from P*. The hard-blocker restriction below comes from using these specific centers rather than arbitrary centers of the five-cycle cover.

## 2. Local conflicts and designation

A blocker of q in Q is a p in P* at F-distance at most two. Three distinct pairwise G-conflicting vertices have a common closed-neighborhood center: their shortest paths, of total length at most six, lie in a tree by girth; in a tree the assertion follows from the paths' intersection. A G-distance-two pair has a unique common center. As a result a blocker p of q forces q to be compatible with p+1: otherwise the three marks q,p,p+1 share w_p, contradicting uniqueness of the F-path of length at most two from p to q. Thus blockers on a good C5 are independent, at most two.

A blocker p is hard for q if w_(p-1) is in N_F[q], equivalently q conflicts also with p-1. For the converse use the common-center property on q,p,p-1 and the fact that w_(p-1) is matched to p-1, not q. Every hard position in a cycle can have at most one hard witness q, because Q is an F-packing. Moreover the prepayment removes every q at G-distance at most one from each chosen w_p; hence the only possible hard positions are the successors of the two omitted edges, a nonadjacent pair. If p is hard, the unique independent pair compatible with q is H_p={p+1,p+3}. To see existence, p+1 is compatible by the blocker rule. If p+3 were forbidden, it must be a second blocker or an additional outgoing conflict; a second blocker there would imply its successor p+4=p-1 is compatible, contradiction, while an outgoing conflict there would contradict the common-center property on q,p+3,p-1. The latter two cycle positions are adjacent and have center w_(p+3); this would force q to be adjacent to that center, whose M-mate is p+3, and hence the conflict of q with p+3 would be incoming instead. Thus H_p works.

For an all-soft witness, both neighbors of every blocker are compatible. All remaining conflicts use q's own M edge, whose mate can lie in at most one disjoint N_F[p], giving at most one additional forbidden position globally. In particular in a cycle with no hard blocker the forbidden positions are either empty, a singleton, or two nonadjacent vertices. Their avoidance probabilities under a uniformly random independent pair are 1, 3/5 and 2/5 respectively. They are at least (3/5)^l for l forbidden positions.

The bipartite graph of blocker incidences between Q and P* is a forest. Indeed both families of closed F-neighborhoods are disjoint subtrees within their family, and a deepest-highest subtree in a rooted forest has degree at most one in their intersection graph. Thus if d is the number of incidences and a the number of nonisolated positions in P*, d-a<=b. Designate one witness at each nonisolated position, choosing its unique hard witness if there is one. Call q exceptional at C if designated by at least one of its positions; denote that set by E_C. All ordinary (nonexceptional) forbidden positions at C are soft blockers or the additional outgoing conflict. Write l_q for the total number of forbidden positions over q's ordinary cycles, L=sum_q l_q. Each ordinary blocker is nondesignated, and there is at most one additional outgoing conflict per q, so L<=2b.

## 3. Balanced local assignments with a shared-pair saving

For each cycle choose a compatible pair A_(C,q) for each q in E_C. We require (i) each position occurs in at most three chosen pairs; (ii) at most nine unordered pairs of distinct exceptional witnesses choose different pairs.

Assign each exceptional witness a distinct representative designated position (use its hard position if present). Fill unused positions by dummy singleton-soft witnesses, then discard these dummies after choosing pairs. Each of the five representatives p is either hard, forbidding p,p-1, or soft, forbidding p alone, p,p+2 or p,p+3. There are at most two hard representatives and if two they are nonadjacent. The accompanying [exact finite certificate](../sims/c5_conditional_extraction_agent33.py) checks all 783 patterns: 243 with no hard representative, 405 with one, 135 with two. For each pattern enumerate the five independent pairs H_i, retain those avoiding the forbidden set, enumerate their Cartesian product, discard assignments with load >3, and minimize the number of unequal pairs of choices. The maximum minimum is nine. The counts by (hard count, minimum) are (0,6):241, (0,8):2; (1,6):330, (1,7):30, (1,8):45; (2,8):110, (2,9):25. Deleting dummy assignments cannot increase either statistic.

## 4. Conditional extraction

Form the simple auxiliary graph H on Q with edges:
* type 1, all G-conflicts within Q (at most b);
* type 2, exceptional witnesses at a common cycle with unequal assigned pairs (at most 9s);
* type 3, ordinary q at C joined to exceptional e at C if A_(C,e) contains a forbidden position of q (at most 3L, by local load).

Independently sample a uniform baseline independent pair at each good cycle. Let S consist of witnesses compatible with every baseline pair at their **ordinary** cycles; no condition is imposed at their exceptional cycles. Write w_q=Pr(q in S)>0. Then w_q >= (3/5)^l_q. For each outcome choose an independent subset R of H[S]. At any cycle with selected exceptional witnesses their assigned pairs are all identical by type 2; override the baseline by that pair. By type 3 the override remains compatible with every selected ordinary witness. At other cycles retain the baseline. Type 1 ensures the witnesses themselves are compatible. Therefore adjoining the 2s cycle marks gives a G-packing and alpha(H[S])<=t for every outcome.

Apply the random-order proof of the Caro–Wei bound to H[S], take expectations, condition on q in S and use convexity of x->1/(1+x):

    t >= sum_q w_q / (1 + sum_(r~q) Pr(r in S | q in S))
      >= (sum_q sqrt(w_q))^2 / (b + sum_(q,r oriented edge) Pr(r in S | q in S)).

The second inequality is Cauchy–Schwarz. For type 1 or 2 an unordered edge contributes at most 2 to the denominator. The key gain is for type 3: if ordinary q and exceptional e are joined at C, the event e in S ignores that cycle's baseline, while q in S requires avoiding a nonempty forbidden set there. Independence of baselines gives Pr(q in S | e in S)<=3/5, and the other conditional probability is <=1. Thus an unordered type 3 edge contributes at most 8/5. Duplicate edge descriptions can be charged more than once, which only increases the denominator. We obtain

    t >= b^2 (3/5)^(L/b) / (3b+18s+(24/5)L)
      >= 9b^2 / (315b+450s),

using Jensen for the numerator and L<=2b. If b=0 the cross-multiplied inequality is trivial. This differs from selecting an independent set in the deterministic H before sampling baselines, which loses the conditional denominator saving.

## 5. Explicit constants

The identity

    720*9b^2 - (315b+450s)(17b-10s) = 1125(b-2s)^2

gives 720t>=17b-10s (also trivially for b=s=0), so gamma<= (61s+720t)/17. Together with gamma<=5s+7t/3 the two upper bounds meet at t/s=72/2041, equivalently t/k=36/2077. Since the latter bound is 5k/2-t/6 and the former increases with t for fixed k, gamma<=floor((5/2-6/2077)k).

The increasing function 9b^2/(315b+450s) reaches s/85 at b=s for s>0. Thus t<=s/85 implies b<=s and gamma<=4s<=2k-1 whenever t>=1. At t=0, b=0 and gamma<=3s<=2k-1 for nonempty X. The earlier theorem additionally gives the exact equality gamma=3s when t=0. The case s=0 is immediate from the baseline (or nonempty X rules out s=t=0).

## Scope

All graph reductions and the conditional expectation proof are analytic; only the 783-pattern local assignment lemma uses exhaustive finite integer computation. The script is deterministic and uses only the Python standard library. The decomposition inputs are exactly those used by [Agent 51](forest-matching-conflicts-agent51.md). This is an improvement for arbitrary target sets with a forest-plus-matching decomposition, not a proof of unrestricted girth-eight additive two or of the optimal K5-minor-free ratio. No new complete original solution counted.
