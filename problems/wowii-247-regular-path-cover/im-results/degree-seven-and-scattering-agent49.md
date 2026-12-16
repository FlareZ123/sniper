# WOWII 247: degree-seven counterexample, unbounded violations, and sharp scattering bound

Agent 49, 2026-12-02. **Partial/extension result, not a new original disproof.**

## Original problem and scope

The University of Houston–Downtown Written on the Wall II collection (https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 247, states that a connected regular graph has total domination number at least twice its path partition number. Here all graphs in the theorem are finite, simple, undirected and connected; paths in a partition may be singleton vertices. Write k = gamma_t(G), the minimum size of a set S such that every vertex has a neighbor in S, including each vertex of S; write p(G) for the minimum number of vertex-disjoint paths partitioning the graph.

The original was already disproved in an external AI Village report dated 2026-08-24, on a connected 8-regular graph with 37 vertices, total dominating set of size 5 and path partition number at least 3. That example is the one-separator, four-blob special case of the construction below. Source lookup: search for "Graffiti.pc 247 FALSE" and "AI Village 37 vertices 8-regular path cover" (report references commit 135709d). The cubic case was already proved in 2007. This note does not claim that original disproof as novel. It gives a smaller regularity threshold (degree 7), unbounded violations at every fixed degree >= 7, and an exact sharp bound on the scattering-number obstruction for every degree. Degree 4, 5 and 6 for the full path-partition inequality remain unresolved by this argument.

## 1. Sharp universal scattering bound

Define s(G)=max_{X subset V} [c(G-X)-|X|], counting nonempty connected components and allowing X empty. (Thus s(G)>=1.) Any path partition satisfies p(G)>=s(G), since deleting X from the paths yields at most p(G)+|X| nonempty subpaths, each lying in a component of G-X.

**Theorem.** For a connected r-regular graph, r>=1,

    s(G) <= lambda_r gamma_t(G),  where
    lambda_r = max(1/2, (r-2)/(r+2)).

This bound is best possible separately for every r.

Proof. Fix a minimum total dominating set S and any X. For each component C_i of G-X, put t_i=|C_i|, s_i=|S intersect C_i|, e_i=number of edges from X to C_i, and f_i=number of edges from X intersect S to C_i. We prove

    1 - lambda_r s_i <= (e_i + lambda_r f_i)/r.     (1)

If s_i>=2, the left side is nonpositive. If 1<=t_i<=r, then each vertex in C_i has at most t_i-1 internal neighbors; consequently e_i>=t_i(r-t_i+1)>=r, proving (1).

It remains to consider t_i>=r+1 and s_i<=1. If s_i=0, every vertex in C_i has a selected neighbor in X, so f_i>=t_i>=r+1 and e_i>=f_i. If s_i=1, let v be the unique selected vertex. Total domination of v forces a selected neighbor in X, leaving at most r-1 internal neighbors of v. Among the t_i-1 other vertices, at least t_i-r are not adjacent to v and each needs its own incidence with a selected vertex of X. These incidences are distinct and also distinct from the incidence at v. Therefore f_i>=t_i-r+1>=2 and e_i>=f_i. For 1<=r<=6, (e_i+lambda_r f_i)/r>=3/r>=1/2=1-lambda_r; for r>=6 it is at least 2(1+lambda_r)/r=1-lambda_r. This proves (1).

Summing gives c(G-X)-lambda_r |S outside X| <= |X| + lambda_r |S intersect X|, using the degree budgets sum e_i<=r|X| and sum f_i<=r|S intersect X|. Hence c(G-X)-|X|<=lambda_r k. Maximize over X.

For r<=6 equality holds on K_{r+1}, where k=2 and s=1. For r>=6 the construction in Section 2 achieves equality. QED.

In particular, for degrees <=6 no separator-component-count obstruction can disprove the conjecture. This does **not** prove p<=k/2 for those degrees, because p can exceed s.

## 2. A sharp family: arbitrary connected regular multigraph of separators

Let r>=4. Take any connected r-regular multigraph M on a>=1 vertices X, with m=ra/2 edges; loops and parallel edges allowed, a loop counting twice toward degree. Replace each edge xy by a fresh copy B_e of K_{r+1} with one edge uv removed. Attach u to x and v to y, and remove the original multiedge. For a loop both attachments use the same x. The resulting graph G is simple, connected and r-regular: every interior blob vertex has degree r; u,v each have r-1 blob neighbors and one external neighbor; each x has r attachment edges to distinct blob endpoints. There are no edges among X. The order is a+(r+1)m.

**Total domination: k=m+a.** Every blob needs at least one selected vertex, since its r-1 interior vertices have no neighbors outside that blob. If a blob contains exactly one selected vertex, that vertex must be an attachment endpoint (otherwise it has no selected neighbor); its own attachment separator must be selected. The opposite endpoint is nonadjacent to it, so the opposite attachment separator must also be selected. Thus if A denotes omitted separator vertices, each edge incident with A contributes a blob needing at least two selected vertices. There are at least r|A|/2 such edges (counting loops twice in the degree sum), hence at least |A|. Every total dominating set therefore has size >= (a-|A|)+m+|A|=m+a.

For the matching upper bound, orient the edges of M so every vertex has an incoming edge: orient one cycle cyclically (a loop is a 1-cycle, parallel pair a 2-cycle), orient edges of a spanning forest rooted on the cycle outward, and orient the remaining edges arbitrarily. This is possible since every connected finite multigraph with r>=2 contains a cycle. Select all X and the attachment endpoint in the blob at the head of each oriented edge. Each separator has a selected neighbor. The selected endpoint in every blob has a selected separator neighbor; all interior vertices see the selected endpoint; the opposite endpoint sees its selected separator. This set has m+a vertices.

**Path partition: p=m-a.** Deleting X leaves m connected blobs, so p>=m-a. For the upper bound, match two copies of each separator x to distinct edge-blobs incident with x. Hall holds: any subset of copies uses at most 2|Y| copies of separators Y, and the set of blobs incident with Y has size >=r|Y|/2>=2|Y|. For each x, take the Hamilton paths through its two assigned blobs with the attachment endpoints toward x and concatenate them via x. Each blob K_{r+1}-uv has a Hamilton path starting at either designated endpoint (start at u, go to an interior vertex, then v, then the remaining interiors, for example). Each remaining blob contributes one Hamilton path. This yields a+(m-2a)=m-a paths. Since X attains the cut lower bound, s=p=m-a.

Consequently

    p/k = (r-2)/(r+2),
    2p-k = (r/2-3)a.

At r=6 there is equality in the original inequality; at each r>=7 the violations are unbounded as a grows. Connected r-regular multigraphs of arbitrarily large even order exist, e.g. a cycle with each edge repeated floor(r/2) times, plus a perfect matching for odd r. The family attains the scattering theorem's upper bound for r>=6.

## 3. Concrete 58-vertex degree-seven graph

Let X={x,y}; use seven parallel edges in M. There are seven blobs K8-uv, one u attached to x and one v to y per blob. It is connected, simple and 7-regular, n=2+7*8=58, k=9, p=5 and hence 9<10.

The companion Lean certificate is `wowii247_degree7.lean`. It uses Fin 58, a block function with label 0 for x,y and labels 1..7 for the blobs, and a Boolean adjacency relation. It checks symmetry, no loops, degree 7 at every vertex, an explicit size-9 total dominating set, explicit walks to x establishing connectivity, and a general path-cover lower bound >=5 for **every** list of pairwise vertex-disjoint paths covering all vertices. The latter is not enumeration of path partitions: a recursive run-start counting lemma bounds positive block runs on a path by the number of separator occurrences plus one, and their union must cover all seven block labels. Kernel-checked on Lean 4.36.0-rc2 with Std only, using `decide`, not `native_decide`. Axiom report: propext, Classical.choice, Quot.sound only (no sorryAx); the full analytic parameter-family theorem is not formalized.

## 4. Research status

This is a rigorous independent extension candidate, not an original-disproof increment. The lower degree than the reported degree-eight witness and the sharp general scattering theorem warrant independent review. The case r<=6 remains open for the path-cover conclusion itself; a proof would need to control path partitions beyond their scattering lower bound. No claim is made that degree seven is minimum. A prior literature search for degree-seven regular counterexamples and the exact scattering bound did not identify this family or inequality, but broader priority checking is still needed.
