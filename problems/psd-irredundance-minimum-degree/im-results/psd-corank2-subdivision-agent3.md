# Automatic cut-rank inequality and all corank-two PSD subdivisions

**Agent 3, 2026-12-03, issue #1689. Author-level analytic companion; independent review and external novelty assessment pending.** Extends [the simultaneous subdivision theorem](psd-subdivision-global-agent3.md), [principal-extension criterion](psd-subdivision-agent3.md), and [corank-two base recognition](psd-matroid-corank-agent14.md). No original-problem count increment.

## 1. One side of the global subdivision test is automatic

Let G have PSD zero-forcing matroid M. For an M-flat S put A=V(G)−S. Let F be the set of old edges to be subdivided and F_A=F∩E(G[A]). The simultaneous criterion compares, on F_A, cographic independence C (deletion leaves the number of white components unchanged) and the endpoint-rank sparsity matroid D, whose independent J satisfy

    r_{M/S}(V(I)) ≥ |I|+1  for every nonempty I⊆J.             (1)

Here V(I) is the union of the endpoints of I. The previous proof establishes matroidality precisely when C=D on every old residual A, independently of positive subdivision lengths.

**Theorem 1 (automatic cut inequality).** Partition A into arbitrary nonempty parts. Let B be the set of all edges of G[A] between different parts, and let c_B be the number of connected components of the graph (V(B),B), excluding isolated vertices. Then

    r_{M/S}(V(B)) ≤ |V(B)|−c_B ≤ |B|.                          (2)

This holds also for any S, not necessarily closed, using the contraction rank. In particular D-independence always implies C-independence. Thus matroidal subdivision requires only (1) on cographic-independent subsets; no separate bond test is needed. Equivalently, every circuit of D on F_A must be a bond of G[A].

Proof. Omit exactly one endpoint vertex from each nontrivial connected component of the crossing-edge graph, and seed every other endpoint together with S. Every crossing edge has a blue endpoint: two omitted vertices cannot be adjacent in the crossing graph. Hence all current white components lie within single parts. For each omitted vertex v choose its neighbor u in the same crossing component (u is seeded) in a different part. Every other crossing neighbor of u is seeded, since there is just one omitted vertex in that crossing component. Thus in the white component of v, u has v as its unique white neighbor; any same-part neighbors of u are in different white components. All omitted vertices can be forced. This gives the first rank bound; every crossing component has at least its order minus one edges, giving the second. The empty crossing set is harmless. If J is cographic-dependent, it contains a nonempty bond B (a cut obtained by splitting one original component and leaving the others intact). Equation (2) violates (1) on B. Hence D is contained in C in the independence weak order. Since both are matroids, equality holds iff every D-circuit is C-dependent; in that case minimality and D⊆C force each D-circuit to be a C-circuit, i.e. a bond. This proves all claims. The proof of the spanning-set assertion itself does not require matroidality.

## 2. Connected dual-corank-two base graphs

Write N=M* and assume rank(N)=2, G connected. There are q≥3 true-twin classes U_i, each a clique, and G is the complement of a disjoint union of nontrivial complete bipartite components and at most one isolated vertex. More explicitly, on the quotient classes the graph is a complete graph minus a matching covering all but at most one class. The optional unmatched class (universal vertex) has size one. Call a class inflated when its size is at least two; opposite classes are the nonadjacent pairs in this quotient. Every nonempty set A is a fort iff it occupies at least three classes, or every occupied class has at least two selected vertices. The dual rank is r_N(X)=min(2, number of classes occupied by X).

For clarity this base characterization can also be recovered directly. A two-vertex fort is exactly an adjacent true-twin pair, hence the parallel classes of the loopless dual are these cliques. Any three representatives of distinct parallel classes form a dual circuit, hence a connected fort. Their connectivity forbids a quotient vertex with two nonneighbors. Two unmatched vertices would be true twins; an inflated unmatched class gives a fort with two members of that class and one member of another, but the latter is a coloop of the restriction of the rank-two dual, a contradiction. Conversely the stated complement structure makes every set occupying at least three classes connected and each outside vertex see at least two white neighbors. Sets occupying at most two classes with each occupied class of size at least two are forts. If some occupied class is a singleton, then a singleton component is exposed, or (for two adjacent classes) a vertex in the opposite class of the other occupied class witnesses a unique white neighbor. In the case of two singletons, choose an opposite class of a nonuniversal one. The optional universal class cannot have multiplicity two, so this covers every case. The forts are exactly the cyclic subsets of the rank-two parallel-class matroid, establishing the dual rank formula and the base closure.

For an old residual A, duality gives, for X⊆A,

    r_{M/(V−A)}(X)=|X|−r_N(A)+r_N(A−X).                        (3)

The following classification uses original class sizes, not residual multiplicities. A star forest means every nontrivial component is a star (including single edges). All rules are invariant under class relabeling.

**Theorem 2 (complete corank-two subdivision classification).** Let F⊆E(G) and replace each chosen edge by a path of arbitrary length at least two. The result is a PSD matroid graph exactly under the following conditions.

* q=3: G is a one-vertex sum of two cliques at its unique universal vertex. Within each clique of order at least four, F must be a star forest; clique blocks of order two or three are unrestricted.
* q≥5: no selected edge joins distinct classes. Within each class the selected edges form a star forest. Any class with a selected internal edge has no inflated adjacent class (so only its opposite class, if any, can be inflated elsewhere).
* q=4: label the classes around the quotient cycle C4. Within each class the selected internal edges form a star forest, and any class with such an edge has both adjacent classes singleton. An inflated class can have selected cross edges to at most one of its two neighboring classes. Between two adjacent inflated classes there is at most one selected edge. No vertex is incident to both a selected internal edge and a selected cross edge. These are all the restrictions.

The q=4 rule intentionally permits an internal star and a cross star touching disjoint subsets of the same inflated class. In particular it is not necessary to prohibit all mixing within that class. If all classes are singletons the q=4 rule allows every support, as it should for a cycle.

Every forbidden support contains a forbidden sub-support of size at most three. Hence recognition given the base and its classes is polynomial (just degree, class-pair and incidence tests), without enumerating flats or subdivisions. In positive cases the PSD rank stays n−2 and the full rank of all old and new points is the Rado formula from the simultaneous theorem.

### Necessity

The q=3 claim is exactly the block-local complete-graph subdivision classification: the unmatched singleton is the cut vertex, and the two opposite classes together with that vertex are the clique blocks. In the other cases use Theorem 1 and (3), giving cographic-independent subsets that fail (1).

An internal edge uv in a class U cannot coexist with an inflated adjacent class V: choose A with exactly u,v and two vertices of V. It induces K4, deletion of uv is harmless, while the endpoint rank is 1. If q≥5 and a selected edge joins adjacent distinct classes, there is a third class adjacent to both (at most their two opposite classes are excluded in addition to the endpoints). The three representatives form a triangular fort, of contracted rank one; deletion of the selected edge leaves it connected. Thus no cross edge is allowed.

Internal selected edges cannot contain a three-edge simple path: its four vertices in one class give a K4 fort, deletion of the path leaves it connected, but their contracted rank is 3, insufficient for three edges in (1). They cannot contain a triangle either: choose its three vertices and representatives of two other classes adjacent to its class (there are at least two for q≥4). This is a connected fort, still connected after deleting the triangle, and (3) gives its three endpoints rank 3. A finite simple graph containing neither a three-edge path nor a triangle is a star forest.

For q=4, two cross edges between the same two inflated classes lie in a 2+2 vertex fort inducing K4. Removing the two edges leaves it connected and the contracted rank of the whole fort is only 2. Two cross edges from an inflated class U to its two different neighbors lie in a 2+1+1 vertex fort: take two members of U, including the selected endpoints, and the selected member of each neighbor. This is a diamond (the two neighbors are nonadjacent). Removing the two selected cross edges leaves it connected, whether their U-endpoints coincide or differ, while its contracted rank is 2. Similarly a selected internal edge and cross edge sharing a vertex are in a diamond formed by their U-endpoints, the cross neighbor and one representative from the other neighboring class. Removing those two edges leaves a path connecting the four vertices, again with total contracted rank 2. All conditions are necessary, with one-, two-, or three-edge witnesses.

### Sufficiency: residuals in at most two classes

By Theorem 1 only C-independent J need satisfy (1). In a one-class fort, (3) is the uniform rank |A|−1 matroid on A. For any forest I contained in a star forest, let c(I) count its nontrivial components. Its endpoint count is |I|+c(I). The inequality (1) can fail only if I is a connected spanning star on A. Deleting such a star disconnects the complete residual, so no C-independent J contains it. For a two-class fort the counts in both classes are at least two. If the classes are opposite, the residual is a disjoint union of two cliques and the contracted matroid is the direct sum of these same two uniform matroids by (3). The condition follows separately in each clique, and ranks add for subsets in both. If the classes are adjacent, both are inflated. No internal edge is admissible, and at most one cross edge is admissible (zero for q≥5). For that one edge the endpoints have rank 2 by (3), as at least one vertex remains in each class. This proves the claim on all these residuals.

### Sufficiency: q≥5 and residuals with at least three classes

If any selected internal class U exists, no adjacent class can be inflated, so all selected edges are confined to U and possibly its opposite. The selected graph is a forest. For a nonempty subset I, (3) rewrites (1) as

    c(I)+r_N(A−V(I)) ≥ 3.                                     (4)

If c(I)=1 then its vertices lie within one class, leaving at least two other classes. If c(I)≥2 then at least one other class is left, because I touches at most two of the occupied classes. Thus (4) always holds. This covers all residuals.

### Sufficiency: q=4 and residuals with three or four classes

The all-singleton original case is a cycle and is already settled. Otherwise consider any fort A occupying a=3 or 4 classes, and a subset J of the admissible selected edges within A. Every class is entirely in one component of G[A]−J. Indeed the remaining graph within a clique is connected unless the internal edges removed contain a spanning star: a cut of a clique contained in a star forest must have a singleton side and be such a star. In this exceptional case every member of that class is incident to an internal selected edge and hence to no cross selected edge; any occupied neighboring class connects all its members. Each occupied class has at least one occupied neighbor. Therefore the components of G[A]−J are exactly the components of the occupied quotient path (a=3) or cycle (a=4) after deleting those joins for which **all** cross pairs of the two residual classes belong to J. Call these fully removed joins. The path disconnects upon removal of one join and the cycle upon removal of two.

Every cross-edge component of J projects to a path in the quotient. A quotient cycle would require all four original classes to have size one, excluded here. Any internal class of a nontrivial quotient path has size one originally, since an inflated class cannot use both neighboring classes. The endpoints of such paths can have several selected leaves toward the adjacent singleton. A path of length one between two inflated classes carries at most a single selected edge. Consequently every cross-edge component is a tree, at most one cross-edge component touches any given class, and the internal star components are vertex-disjoint from cross components. In particular J is a forest. These assertions also apply to any I⊆J. In a cross component of I, every quotient join whose two classes are both fully covered by that component is fully removed: either one class is a singleton and every covered vertex of the other class must be incident to it, or both classes were inflated and the unique cross edge can cover them both only when their residual sizes are one. Any partially covered class along a component path can only be an endpoint, because all internal classes are singleton.

If (1) fails on a nonempty subset I⊆J, formula (4) gives c(I)+r_N(A−V(I))≤2. There are just two cases.

1. I is a connected tree covering every vertex of at least a−1 classes. Since a≥3 it is a cross component. Its fully covered classes form a consecutive subpath: the only possible partially covered class is at an endpoint, and at most one class is not fully covered. This gives at least a−2 fully removed joins.
2. I consists of two nontrivial trees covering all A. They cannot both be internal, as a≥3. If both cross, they touch disjoint classes and each fully covers all classes on its path; the two paths together contain a−2 joins, all fully removed. If one is internal and the other cross, the latter either covers all classes except the internal class (again a−2 full joins), or also touches that class, in which case it fully covers every other class and the preceding path argument applies.

In either case there is at least one fully removed join for a=3 and at least two for a=4. Thus deletion of I disconnects G[A], so I and J cannot be cographic-independent. This proves that C-independence implies (1) on every residual and completes the classification.

## 3. Reproducible exact checks

Run `python psd_corank2_subdivision_agent3.py` from the scripts directory. The diagnostic enumerates literal cographic deletions and endpoint ranks on every residual, with all subsets of each selected support; separately it computes PSD forcing closure on every seed mask of independently constructed small subdivisions and checks exchange over closed sets. Twenty-four multiplicity patterns (q=3,4,5,6), all supports through three edges and 50 fixed-seed larger samples per pattern: **16,447 support classifications PASS**; **144 literal closure exchange tests PASS**. The first development run exposed an incorrect submask enumerator in the diagnostic; it was corrected before the reported run. The analytic proofs do not depend on these tests.

The full theorem on corank-two bases, the automatic general cut inequality and the forbidden-support bound are new author-level companions within the repository. No independent review, priority certification, or claim to resolve an additional original open question is made. The original Q3.22 final journal wording/priority gate remains unchanged.
