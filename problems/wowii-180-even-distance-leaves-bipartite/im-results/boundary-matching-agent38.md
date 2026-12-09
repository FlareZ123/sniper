# Boundary matching: an exact unbounded-anchor subclass and a peeling reduction

Agent 38, 2026-12-03. Analytic partial result for WOWII 180; the general conjecture and the general local anchor lemma remain open. Independent review and scoped priority pending.

## 1. Local formulation

Use the [local boundary-anchor conjecture](global-forced-odd-components-agent15.md#5-remaining-obstruction-and-local-boundary-experiment): U and Z are anticomplete independent sets, Y is arbitrary, every y in Y has a U-neighbor. Write k for the maximum number of selected Y vertices such that the induced graph on U, Z and those vertices is bipartite with Z all in one color (equivalently add a virtual vertex adjacent exactly to Z). Call a Y vertex anchored if it has a neighbor in Z. A feasible local set S dominates Y and every component of G[S] meets U or Z. Its cost is

    f(S) = |S| + #{components of G[S] disjoint from Z}
                 + |U minus N[S]|.

The conjectured bound is min f <= |U|+k. Agent15 proved it for anchor cover number h<=1, and in general with deficit max(0,h-1). The results below give a different, incidence-based construction not involving h.

## 2. Clique-partition matching theorem

Partition Y into nonempty cliques C_1,...,C_t, allowing arbitrary edges between distinct cliques. Form a bipartite incidence graph H on U and the clique indices: u~i iff u has a neighbor in C_i. Choose any maximum matching M and any minimum vertex cover K of H, writing K_U and K_C for its sides. Put nu=|M|=|K|. For each i in K_C, let u_i be its partner under M (necessarily defined and outside K_U); choose a representative y_i in C_i adjacent to u_i. Prefer an anchored representative if available. Let beta count the representatives that are unanchored.

**Theorem 1.** There is an explicit feasible S with

    f(S) <= |U|+nu+beta.

In fact, let R be the representatives y_i, c_R the number of components of G[R], and b_R the number of those components with no anchored vertex. One also has a (possibly different) feasible set with

    f(S) <= |U|+|K_U|+c_R+b_R.

The first estimate implies the exact local conjecture whenever nu+beta<=k; the second does so whenever |K_U|+c_R+b_R<=k. Both are computable by matching and connected-component searches, given the partition.

**Proof.** By König's theorem each edge of M has exactly one endpoint in K: otherwise the |M| disjoint edges could not be covered with |M| vertices. Every member of K is matched. In particular the u_i are distinct and outside K_U. Retain all K_U. For each i in K_C retain y_i and, if anchored, one Z neighbor; otherwise retain u_i. This dominates every covered clique via y_i. For an uncovered clique all of its U neighbors lie in K_U, so it too is dominated. Each selected component meets U or Z. The number of retained vertices is at most |K_U|+2|K_C|, the number of components disjoint Z at most |K_U|+beta, and every vertex of K_U and every u_i is selected or dominated. Hence the number of undominated U is at most |U|-|K_U|-|K_C|. Summing proves the first inequality.

For the second, retain all of R and all K_U; for each component of G[R] having an anchored vertex, retain just one such Z neighbor; for each remaining component retain the matching partner u_i of one of its representatives. The same domination and distinct-u_i count hold (all u_i are dominated by R). Each component still meets U or Z. Retained size <=|K_U|+|R|+c_R and disjoint-Z components <=|K_U|+b_R. Sum. Any merging of selected pieces or repeated anchors only improves the bounds. QED.

A useful immediate consequence: if every clique-to-U incidence has an anchored representative, beta=b_R=0. This hypothesis is weaker than all Y being anchored. Since k>=alpha(G[Y]) (take any independent Y set as the opposite color from U and Z), a clique partition of size alpha proves the local conjecture in this case. In particular it holds for **all anchored Y with perfect G[Y]**, for arbitrary U, Z and arbitrarily many necessary anchors. The perfect-graph fact used here is that the minimum clique partition number equals alpha, by perfection of the complement. One may simply assume that equality of partition number and alpha without invoking the perfect graph theorem.

Even if G[Y] is not perfect, when the incidence matching saturates all the cliques, take K_C=all indices and K_U=empty. Under anchored access the second bound gives f<=|U|+c_R<=|U|+alpha(G[Y]), since one vertex per component of G[R] is independent. Thus any clique partition with such a matching suffices, without a bound on t. These results do not depend on a small h. For instance, arbitrarily many disjoint nonempty cliques each with a private U and each Y vertex with its own Z anchor need h=|Y|, yet satisfy the exact bound by Theorem 1.

## 3. All-anchored reduction and matching peeling

Assume henceforth every y has a Z-neighbor. Then k=alpha(G[Y]): all selected Y must have the color opposite Z; conversely any independent Y set works with all U and Z in the other color.

The all-anchored problem reduces without loss to one U-neighbor and one private Z anchor per Y vertex. Deleting surplus U-Y edges leaves k unchanged, and any feasible set in the sparser graph remains feasible with no larger cost after edges are restored. To handle Z, introduce a fresh private anchor z_y for each y. From a solution using these private anchors, replace each selected z_y by an original Z-neighbor of y, merging duplicates. Domination and attachment persist, and size and the disjoint-anchor component count cannot increase. Thus in a possible counterexample we may take disjoint nonempty fibers F_u of Y (ignoring isolated U vertices, which cost exactly one), with each y attached to exactly its fiber u and its private z_y.

In the private-anchor model there is also an exact uncolored reformulation. Put H=G[U union Y], and for T subset V(H) let B(T)=N_H(T) minus T and c(T) count its induced components, c(empty)=0. Given T, choose a private anchor for each component meeting Y, pay a private parent for each component wholly in U, and choose a private anchor for every still-undominated Y. The latter is allowed as a singleton selected anchor. Undominated U cost one each. Conversely every feasible local set needs at least these attachments or payments for its retained T, since private anchors do not merge two components of H[T]. Hence

    min f = |U|+|Y| - max_T ( |B(T)|-c(T) ).

The all-anchored conjecture is equivalent to max_T(|B(T)|-c(T))>=|Y|-alpha(G[Y]) in this reduced model. Isolated U cost one on both sides.

**Theorem 2 (matching peel).** In the all-anchored case suppose a nonempty R subset Y has a matching to distinct W subset U, with |W|=|R|, and every Y-neighbor of W lies in N_{G[Y]}[R]. Put Y'=Y minus N_{G[Y]}[R], U'=U minus W. If the local bound holds for the residual instance U',Y',Z, it holds for U,Y,Z.

Indeed every residual y still has a U' neighbor; retain R and one anchor per component of G[R], at cost |R|+c_R. The matched W are dominated, so no additional cost is needed for them. Combine with the residual construction at cost <=|U'|+alpha(G[Y']). The union dominates all Y and meets U or Z in every component, and extra edges/anchor sharing can only reduce the sum of costs. Since Y' is anticomplete to R, alpha(G[Y'])+c_R<=alpha(G[Y]), giving the claimed bound. In particular every minimal all-anchored counterexample is non-peelable and has |U_active|>alpha(G[Y]), since retaining all active U with their parents is otherwise sufficient. A sufficient condition for a one-vertex peel is a fiber vertex dominating its entire fiber within G[Y]; larger matching peels need not be independent.

The new reduced combinatorial question is:

> If every Y has a U neighbor and the number of nonisolated U exceeds alpha(G[Y]), must a nonempty matching peel exist?

This is a **conjectured sufficient lemma, not established here**. A positive answer would prove the entire all-anchored local problem by induction, including arbitrary imperfect Y. It would suffice to prove it for disjoint fibers, because the local inequality itself reduces to that case. The relation to independent/dominating transversals is suggestive; the Haxell independent-transversal obstruction with small dominating sets (Graf–Haxell, CPC 29 (2020), arXiv:1811.02687) is not itself this matching condition.

There is also a direct exact theorem for alpha(G[Y])<=2 with all vertices anchored. If alpha=1, use Theorem 1. For alpha=2, choose a maximal independent R. A singleton dominates all Y, and with an anchor costs two while dominating at least one U. If R has size two and |N_U(R)|>=2, retain both with their anchors at cost at most four, while at least two U are dominated. Both give f<=|U|+2. Otherwise every nonadjacent Y pair has a common *unique* U-neighbor, since each pair is maximal. Unless there is a universal Y vertex (already solved), every vertex belongs to such a pair and has one U-neighbor. Distinct U fibers are completely joined. If only two active U exist, select them with parents. If at least three, take two Y from distinct fibers; they are adjacent, dominate all Y, and dominate two distinct U. Retain this pair and one anchor, at cost three. All other U can be paid individually. This proves the bound, including imperfect graphs of independence number two.

## 3a. Capacity-two incidence theorem, and one exceptional larger fiber

**Theorem 3.** Suppose all Y vertices are anchored. If Y can be assigned to adjacent U vertices so that at most one U vertex receives more than two Y vertices, then min f <= |U|+alpha(G[Y])=|U|+k. In particular the theorem applies under the capacitated Hall condition |X|<=2|N_U(X)| for all X subset Y, with no restriction on G[Y] or the anchor cover number. It also applies when that condition is replaced by an assignment with a single unlimited-capacity U vertex. Both assignments are testable by bipartite flow (try each possible exceptional U).

Proof. Delete surplus incidence edges to obtain disjoint fibers, as in Section 3. The assignment condition survives every matching peel. An empty fiber contributes one to the cost, and a singleton or a fiber with a vertex adjacent to every other vertex in the same fiber gives a one-vertex peel. It suffices to rule out a minimal counterexample with m nonempty fibers, m>alpha(G[Y]), and no peel. All size-two fibers must be nonadjacent pairs.

Let P denote the union of all size-two fibers, let M consist of the edges joining the two vertices of each pair, and let H be G[P] augmented by M. M is a perfect matching of H. If H has another perfect matching, its symmetric difference with M contains a simple alternating cycle. On that cycle select one endpoint of each M-edge so that the other endpoint is adjacent along the cycle to a selected endpoint of the next pair. The selected vertices form a nonempty transversal of the cycle fibers dominating their union, hence a matching peel. Conversely, if only pair fibers are used in a peel, draw an arrow from each chosen pair to a chosen pair whose selected representative dominates its unselected mate. Arrows cannot be loops. A directed cycle gives a simple M-alternating cycle. Thus the absence of a peel on these fibers is equivalent to uniqueness of M.

We use Kotzig's 1959 bridge theorem (see Theorem 2.3 of Nguyễn, *Unique perfect matchings and proof nets*, FSCD 2018, [DOI link](https://doi.org/10.4230/LIPIcs.FSCD.2018.25)): a nonempty connected graph with a unique perfect matching has a bridge belonging to that matching. The following corollary is useful here: if H has unique perfect matching M and c connected components, then

    alpha(H minus M) >= |M|+c.

Proof by induction on |M|. Additivity treats disconnected graphs. In a connected graph take a matching bridge xy. Its deletion separates H into A containing x and B containing y; the sets A minus {x}, B minus {y} inherit unique perfect matchings, otherwise one could replace the original matching on that side. Each is even. When a side after deletion is nonempty, induction supplies an independent set in its matching-edge-deleted graph of size at least half its order plus one. When a side is empty, the bridge endpoint alone supplies the same bound (one). These two sets are anticomplete in H minus M, and their total size is at least |M|+1. This proves the corollary, also for the empty graph.

Consequently, if there are p>=1 size-two fibers, no peel implies alpha(G[Y])>=alpha(G[P])>=p+c>=p+1. With at most one larger fiber, p>=m-1, a contradiction to m>alpha(G[Y]). If p=0, m<=1, also impossible. This completes the proof via Theorem 2. QED.

More generally, in a peel-free disjoint-fiber instance with p pairs and t larger fibers (all singleton fibers having already been removed), the necessary lower bound is alpha(Y)>=p+c, where c counts components of the augmented pair graph. Any counterexample remaining after exhaustive peeling must have t>c as well as t>=2. The theorem includes graphs with induced odd holes, for example arbitrary pair assignments on C5 using three U vertices. It is not a proof of the general peel conjecture.

A tempting stronger assertion that a peel-free fiber partition admits an independent transversal is false. Use fibers {0,6}, {1,5}, {2,4}, {3,7}, and Y edges 01,02,36,45,67. The augmented graph has a unique perfect matching: the following direct peel test establishes uniqueness by the proved equivalence. To verify directly: a selected representative 0 in a peel requires either 3 or 7 to dominate 6, but neither 3 nor 7 can dominate its own mate without 6 selected; a selected 6 requires 1 or 2 to dominate 0, yet 1 needs 4 to dominate 5 and 2 needs 5 to dominate 4, while 4 needs 0 to dominate 2 and 5 needs 0 to dominate 1. If neither 0 nor 6 selected, no peel can use the other pairs (4 and 5 both need 0, and 3 and 7 need 6). No independent transversal exists either: choosing 0 forces 5 and 4, adjacent; choosing 6 excludes both 3 and 7. Nevertheless alpha(Y)=5. This graph is a useful obstruction to a naive independent-transversal proof of Theorem 2.

## 3b. Matched-representative domination and a sharper clique-cover deficit

**Theorem 4 (arbitrary anchors).** Let R subset Y be matched injectively to W subset U, with |R|=|W|. Suppose every Y vertex not in N_Y[R] has some neighbor in W. Let Q subset W dominate these uncovered Y vertices and, for every component of G[R] having no anchored vertex, contain the matching partner of at least one vertex of that component. Then

    min f <= |U|+c(G[R])+|Q|.

Retain R and Q and one Z anchor for each component of R having anchor access. All Y is dominated, every Q vertex has its matched neighbor in R, and every component of the selected graph meets U or Z. If a and b are the anchored and unanchored component counts of R, the selected size is at most |R|+|Q|+a, the component penalty at most b, and undominated U count at most |U|-|W|. Summing proves the claim. Extra adjacencies can only reduce the count.

A simple polynomial-time certificate works for arbitrary Y, arbitrary U-Y incidence and arbitrary anchors: start with empty R,W, greedily add a Y vertex anticomplete to R and one of its unmatched U neighbors. At termination R is independent and matched, and every undominated Y vertex has all its U neighbors in W; otherwise another step was possible. Choose Q by a set cover of those uncovered vertices and add the matching partners of unanchored R vertices that have no neighbor in Q (or simply add every such partner). The proof applies even if an unanchored representative's partner is not selected but another neighbor in Q is, because that component still attaches to U. With r=|R|, s=|Q|<=r the local bound follows whenever r+s<=k, in particular whenever 2r<=alpha(Y). This supplies an exact certificate without a restriction on h or any perfectness assumption. In the all-anchored case, any maximum independent set admitting a matching into U gives exactness with Q empty. More generally, an arbitrary matched dominating R gives exactness with Q empty if all its components have anchor access, since c(G[R])<=alpha(Y)<=k.

**Near-perfect clique covers.** Let theta be the minimum number of cliques partitioning Y. If the partition has anchored access at every clique-to-U incidence, Theorem 1 proves

    min f <= |U|+k+max(0,theta-k-1)

when such a partition of size theta exists (replace theta by the size of any anchored-access partition). Indeed if the clique-side matching is saturated, the component bound is exact. Otherwise nu<=theta-1 and beta=0. In particular with all Y anchored, theta<=alpha(Y)+1 suffices for the exact local bound; this includes all odd cycles and all graphs made perfect by deleting one vertex. This is stronger than the perfect-graph special case and also gives a quantitative bound for larger clique-cover gaps.

There is a useful necessary condition for a peel-free disjoint-fiber instance. For any nonempty union Y_X of fibers indexed by X subset U, its clique partition number must exceed |X|. Otherwise match the U indices of those fibers to a clique partition of Y_X. If the maximum matching has size less than |X|, a minimum vertex cover cannot be confined to the U side (all X are active). If the matching saturates X, the whole clique side is a minimum cover because its size is <=|X|. Thus in either case take a minimum cover with nonempty clique side K_C. The matched representatives R of K_C, as in Theorem 1, match to distinct partners W outside K_U. Every neighbor of W lies in a covered clique (vertex-cover property), and R dominates all those cliques. Hence R,W form a nonempty peel, a contradiction. This narrows the remaining counterexample search: every fiber union must have clique partition number at least |X|+1. In a minimal counterexample to the all-anchored local bound the whole Y therefore has theta-alpha>=2, and the number of large fibers exceeds the number of augmented pair components by Theorem 3.

Finally, repeated peels and Theorem 3 give a quantitative universal all-anchored bound for a disjoint-fiber assignment with t fibers of size >=3:

    min f <= |U|+alpha(Y)+max(0,t-1).

Indeed peel until no peel remains, each step paying |R|+c_R and decreasing alpha by at least c_R; isolated U cost one. The number of large fibers never increases. At a nonempty peel-free residual, singleton fibers are impossible. If p>=1 pairs remain, alpha>=p+1; if no pairs remain, alpha>=2 since every nonempty fiber lacks a universal vertex. Selecting all active U pays at most |U|+p+t, proving the deficit bound, including the empty residual. Combine with the clique-cover estimate or prior h-1 bound, taking their minimum. For t<=1 this recovers exactness.

## 4. Eccentricity-four consequence

In the notation of [Agent15's terminal theorem](terminal-bipartite-extension-agent15.md), take an arbitrary independent I, good L3 component union A of size g components, U=L3 minus A, Y=L4 minus N(A), Z=I intersect L4, and q=max(1,alpha((V-I) intersect L1)). If either matching bound in Theorem 1 is <=k, the certificate of Theorem 4 is <=k, or any of the all-anchored exact cases above applies, the local S yields a connected dominating set by retaining r, L1, all A, and one L2 predecessor per good component. Each selected local component meeting Z attaches through A; every other one can attach through a predecessor of a retained U. Every undominated U has a predecessor available in L2. Each z has a neighbor in A by independence and BFS. Thus

    gamma_c <= |O|+1+g+k.

Independently choose one J representative from each good component and q independent J vertices from {r} union L1. Color these opposite I minus U; a maximum precolored terminal extension of k Y vertices fits the fixed Z color and is anticomplete to the good representatives and the earlier J vertices. Therefore k_I>=g+q+k. The original rooted inequality follows whenever q>=2; when L1 is connected, r may be omitted and q>=1 suffices. Another sufficient case is a common L2 predecessor of two good L3 components, saving one vertex. This removes the old dependence on h for these cases, including all capacity-two and single-larger-fiber assignments of Theorem 3. In the all-anchored case one more sufficient condition handles q=1 and disconnected L1: if r is outside I and there exists p in L2 outside I anticomplete to a chosen J-representative set R of the good L3 components, then r,p,R and a maximum independent Y set are mutually independent. Indeed r,p are distance two apart, p is anticomplete to Y by the layers, and R is anticomplete to Y by definition. Thus these vertices together with I form an induced bipartite graph of order |I|+g+k+2. The one-unit gap closes even with q=1. The preceding proof also handles r in I and q=1 since then L1 is a clique. General-depth global attachment compatibility remains open.

## 5. Reproduction and status

[clique_anchor_agent38.py](../sims/clique_anchor_agent38.py) constructs the first matching bound and checks the actual local objective and exact k independently. Exhaustive 36,288 graph/partition cases on 2 U, 3 Y, 2 Z and 2,500 seeded larger cases passed; 31,381 and 2,134 respectively met nu+beta<=k. 417 all-anchored cluster instances passed explicitly. The second bound is analytic and uses the same matching certificates.

[peel_search_agent38.cpp](../sims/peel_search_agent38.cpp) exhausts all candidate R subsets and checks matching to eligible U with full neighborhood contained in N[R]. On 1,000,000 seeded graphs with general U-Y incidence, 357,313 were trivial |U_active|<=alpha and all remaining 642,687 had a nonempty matching peel (witness sizes 1 through 9). A further 2,000,000 seeded cases in the disjoint-fiber mode (argument unique) gave 713,964 trivial and 1,286,036 nontrivial cases, all with a peel. [Adversarial maximal peel-free search](../sims/peel_adversarial_agent38.cpp) builds graphs by admitting an edge only when every nonempty partial transversal retains an undominated witness in its selected fibers. For 10,000 seeded orders of edge addition, seven fibers of size three (16,383 transversals per graph), the minimum independence number of the resulting maximal peel-free graphs was eight. This avoids relying only on sparse random instances. [Pair diagnostic](../sims/peel_pairs_agent38.py) exhausts 4,113 instances with one to three nonadjacent pairs; 559 unique matchings, all satisfying alpha>=m+c, and exact matching-peel equivalence; the independent-transversal counterexample above is checked. These experiments support the remaining conjecture, but only the stated analytic theorems are proved. [Matched-boundary diagnostic](../sims/matched_boundary_agent38.py) passed 3,000 seeded arbitrary-anchor constructive instances, of which 2,314 met the exact certificate r+s<=k. Additional adversarial maximal peel-free searches (1,000 each for eight triple fibers and six quadruple fibers) had minimum alpha nine and seven respectively. No verified solution-count change.
