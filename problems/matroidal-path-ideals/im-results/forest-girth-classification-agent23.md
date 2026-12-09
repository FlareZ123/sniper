# Forest spectrum, exact matroid structure, and high-girth classification

Companion to [the three-path classification](three-path-classification-agent23.md), addressing Nasernejad–Khashyarmanesh–Qureshi arXiv:2105.05910v2 §2 questions (1)/(2). We use the same nonzero basis convention. This gives all fixed lengths and upward persistence for forests, and all graphs of girth >=t+1 at a fixed t>=4. Unrestricted classification remains open. Proofs below are unconditional; novelty and independent review remain pending.

## 1. Interior-essential criterion for forests

Let F be a forest and t>=3. Assume its family B of t-path supports is nonempty. Every such support induces its unique path. Let K be the intersection of all supports, and J the union of their internal (nonendpoint) vertices. Then

    B is a matroid basis family iff J is a subset of K.

Necessity: if x is internal in one support A and absent from another support B, A-x consists of two nonempty disconnected path segments. No y outside A can connect both segments: edges from y into both, together with the original path, create a cycle in F. Hence no exchange for x is possible.

Sufficiency: all vertices of A minus B, and symmetrically B minus A, are endpoints. The supports can differ in one or two vertices on each side. In the first case exchange is trivial. In the second, their common t-2 vertices form the entire internal path of each, with endpoints attached at its opposite ends. Removing one endpoint of A and adding the endpoint of B attached at the same end produces a t-path. For t=3 the common path is one vertex, so either endpoint works. This verifies every basis exchange.

Consequently any forest with nonzero matroidal B has exactly one connected component supporting a t-path; all other vertices, including possibly vertices in that component, are loops.

## 2. Simultaneous all-length spectrum in linear time

Use path lengths measured in edges. For a vertex v of degree >=2, let

* A_v be the sum of the two largest heights of distinct incident branches, with the height including its incident edge;
* B_v be the maximum diameter of a connected component of F-v (including other original components).

A_v is the longest length of a path with v internal, and B_v the longest path avoiding v. Every length between 2 and A_v is attainable with v internal, by truncating the two positive branch arms to positive lengths of the desired sum. Every length from zero through B_v is attainable while avoiding v. Let D be the largest component diameter and put

    H = max_{deg(v)>=2} min(A_v,B_v),

with empty maximum zero. For every integer t>=3,

* B_t is nonempty iff t<=D+1;
* if nonempty, it is matroidal iff t>H+1.

This follows immediately from the interior-essential criterion: failure is exactly existence of an internal vertex of a t-path avoidable by another t-path. Thus the set of nonzero matroidal lengths >=3 is the single terminal interval [max(3,H+2),D+1] (possibly empty). This proves upward persistence for all forests, not just those with matroidal I_3.

All parameters can be computed in O(|V|) time and space. For each directed edge v->w, let h(v,w) be the longest distance from v into the component beyond w of F-vw, and d(v,w) the diameter of that component. Then

    h(v,w)=1+max(0,max_{u adjacent w,u!=v} h(w,u));
    d(v,w)=max(0,max_{u adjacent w,u!=v} d(w,u),
                  sum of the largest two h(w,u) for u!=v, padded by zeros).

Root each tree and pass messages in reverse rooted order and then forward order. At each vertex the largest three incident heights and largest two incident diameters, with their edge indices, suffice to compute every exclusion in constant time per edge. A_v is its top two heights; B_v is maximum incident branch diameter or largest diameter of any other original component, the latter obtained from the largest two component diameters. Compute D from any root using its branch diameters and two largest heights. Thus this algorithm finds the entire spectrum in a single linear pass, rather than enumerating path supports.

For t=2, if nonzero I_2 is matroidal the active forest is a single star (edge allowed). Indeed rank-two nonloops split into parallel classes and bases are precisely cross-class pairs, so the active graph is complete multipartite; being a forest forces a star. Such a forest has only matroidal nonzero higher lengths. Hence persistence holds from t=2 as well.

## 3. Exact matroid types for forests

For t>=4, every nonzero matroidal B_t of a forest is a direct sum of coloops and at most two nontrivial rank-one uniform factors, with any remaining vertices loops. More concretely, one of the following descriptions holds.

(a) All supports coincide: a single basis of t coloops.

(b) All supports share a common t-1-vertex path K and have exactly one further vertex from a nonempty choice set of neighbors of the endpoints of K. These choice vertices form one rank-one factor.

(c) Two supports differ in two vertices. Then the common intersection K has size t-2, and by the criterion every support has exactly K as its internal path. The endpoint choices are the neighbors outside K of its first and last vertices, respectively. They are disjoint because F is acyclic. Every choice of one from each gives a t-path, so there are two rank-one factors.

Proof that the list is exhaustive. Case (c) follows because any common intersection is contained in the intersection of two distinct supports differing by two, and contains their internal vertices. Otherwise all pairs differ by at most one. A family of t-sets with this property either has common t-1 intersection or lies within a common t+1-set: for distinct A,B with C=A intersect B of size t-1, a member not containing C must contain both A-C and B-C and omit exactly one vertex of C; then a member containing C and a vertex outside A union B would differ from that member by two, impossible. In the latter alternative with at least three distinct supports, the induced graph on their common t+1-set is a tree (the union of intersecting paths), and three distinct vertex deletions produce paths. Each deleted vertex is a leaf. If there is a vertex of degree at least four, deletion of a leaf cannot produce a path. If degree is at most two, only two leaf deletions exist. Otherwise there is a degree-three vertex, adjacent to every one of the three deleted leaves. It follows that the tree is exactly K1,3, with t=3, excluded. Hence (a) or (b) holds. The explicit form in (b) follows because the shared t-1 set is a connected path (intersection of tree paths) and an extra vertex making a path must attach at an endpoint. This proves the claimed matroid types.

At t=3, the classification of the preceding manuscript reduces in forests to P4 (two coloops and a rank-one factor on the two ends) or a star (central coloop and U_{2,k} on its k>=2 leaves). For t>=4 these forms give, in particular, product decompositions of the nonzero matroidal path ideals into a fixed squarefree monomial and one or two linear variable ideals on disjoint supports.

## 4. High-girth classification

Let G be any finite simple graph, t>=4, and suppose girth(G)>=t+1, counting forests as infinite girth. Then a nonempty B_t is a matroid basis family iff exactly one connected component supports a t-path, and that component is either

* a tree satisfying the equivalent criterion in Sections 1–2, or
* the cycle C_{t+1}.

All other components have no t-path. In the second case the active matroid is U_{t,t+1}, with all other vertices loops.

Proof. Two components supporting paths give exchange failure. Every t-path induces a path, since any chord creates a cycle of length <=t. If the unique active component has a cycle of length t+1, consider that cycle C. Its t-subsets are bases. In a matroid, any nonloop y can be inserted into any basis by a single exchange (fundamental circuit, or extend {y} within the basis union y). A vertex y outside C has at most one neighbor in C: two neighbors have shorter cyclic distance at most floor((t+1)/2), and their path with y would form a cycle of length <=floor((t+1)/2)+2<=t. If y has no neighbor in C, it cannot enter any basis contained in C. If it has unique neighbor w, it cannot enter C-w by any exchange. Thus every outside vertex must be a loop. But if the connected active component has any outside vertex, some y is adjacent to C, and following t-1 successive cycle vertices after y makes a t-path containing it. This contradiction shows the component is exactly C. The induced cycle itself gives the uniform matroid.

If the active component has no cycle of length t+1, its girth is at least t+2. The internal-deletion obstruction of Section 1 still holds: reconnecting two nonempty segments of a t-path by one vertex outside creates a cycle of length at most t+1. Hence each internal vertex of any t-path must belong to all t-paths. If a cycle exists, its length is >=t+2, and there are two t-vertex consecutive intervals on it, one containing a chosen cycle vertex internally and another avoiding it. This contradicts the obstruction. The component is therefore a tree, for which Sections 1–2 are exact. Conversely the listed tree and cycle cases are matroids. QED.

In particular, for girth>=t+2 the cycle alternative disappears. At t=3 and girth>=4 the earlier theorem specializes to P4 or a complete bipartite active component, since a triangle-free complete join has only two blocks and both must be independent.

## 5. Independent exact replay

The diagnostic [forest_girth_agent23.py](../sims/forest_girth_agent23.py) independently enumerates all t-paths in forests from pairs of vertices, tests every basis exchange, and compares with the directed-edge threshold and direct interior-essential property. For general high-girth graphs it uses the endpoint/subset path DP of the earlier independent checker. On NetworkX 3.6.1:

* 79 nonempty atlas forests, 119 nonzero length checks;
* 5,446 unlabeled trees on 2–14 vertices, 31,267 nonzero length checks;
* 254 atlas high-girth length checks and 180 extra cycle-with-pendant-vertex checks.

All PASS. The replay uses sorting for simplicity; the top-three/top-two reroot algorithm above establishes the linear-time bound. These finite checks are not a substitute for the proofs.

General fixed t>=4 below girth t+1, and unrestricted upward persistence, remain open. No original-problem verified count increment.
