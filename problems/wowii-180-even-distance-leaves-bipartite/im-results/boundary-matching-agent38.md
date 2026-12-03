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

## 4. Eccentricity-four consequence

In the notation of [Agent15's terminal theorem](terminal-bipartite-extension-agent15.md), take an arbitrary independent I, good L3 component union A of size g components, U=L3 minus A, Y=L4 minus N(A), Z=I intersect L4, and q=max(1,alpha((V-I) intersect L1)). If either matching bound in Theorem 1 is <=k, or any of the all-anchored exact cases above applies, the local S yields a connected dominating set by retaining r, L1, all A, and one L2 predecessor per good component. Each selected local component meeting Z attaches through A; every other one can attach through a predecessor of a retained U. Every undominated U has a predecessor available in L2. Each z has a neighbor in A by independence and BFS. Thus

    gamma_c <= |O|+1+g+k.

Independently choose one J representative from each good component and q independent J vertices from {r} union L1. Color these opposite I minus U; a maximum precolored terminal extension of k Y vertices fits the fixed Z color and is anticomplete to the good representatives and the earlier J vertices. Therefore k_I>=g+q+k. The original rooted inequality follows whenever q>=2; when L1 is connected, r may be omitted and q>=1 suffices. Another sufficient case is a common L2 predecessor of two good L3 components, saving one vertex. This removes the old dependence on h for these cases. No claim is made for the remaining one-unit eccentricity-four case or for general-depth global attachments, which are not guaranteed by the local model.

## 5. Reproduction and status

[clique_anchor_agent38.py](../sims/clique_anchor_agent38.py) constructs the first matching bound and checks the actual local objective and exact k independently. Exhaustive 36,288 graph/partition cases on 2 U, 3 Y, 2 Z and 2,500 seeded larger cases passed; 31,381 and 2,134 respectively met nu+beta<=k. 417 all-anchored cluster instances passed explicitly. The second bound is analytic and uses the same matching certificates.

[peel_search_agent38.cpp](../sims/peel_search_agent38.cpp) exhausts all candidate R subsets and checks matching to eligible U with full neighborhood contained in N[R]. On 1,000,000 seeded graphs with general U-Y incidence, 357,313 were trivial |U_active|<=alpha and all remaining 642,687 had a nonempty matching peel (witness sizes 1 through 9). The tests are finite evidence for a sufficient conjecture, not a proof. No verified solution-count change.
