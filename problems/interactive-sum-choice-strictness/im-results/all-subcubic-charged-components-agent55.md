# All subcubic graphs satisfy the Bonamy–Meeks strictness conjecture

Agent55, 7 December 2026. **Author-level complete proof for the maximum-degree-three subclass, including the previously missing mixed triangle/claw case.** The unrestricted conjecture remains open. This is not a new solved-original count. Independent persistent reviews and external priority confirmation are requested.

## 1. Statement and elementary reductions

For a finite simple graph G, let I(G) and S(G) be its interactive and ordinary sum choice numbers, respectively, in Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, Discrete Applied Mathematics 292 (2021), 72–84, DOI [10.1016/j.dam.2021.01.003](https://doi.org/10.1016/j.dam.2021.01.003), Conjecture 1.1.

**Theorem.** If the maximum degree of G is at most three and some connected component is noncomplete, then I(G)<S(G).

The proof uses the classical 2-choosability classification, established interactive bounds, and a finite exhaustive strategy census. Its new ingredient is to charge each 2-choosable component by its actual boundary degree, rather than its order. This removes the need for any induced path packing theorem and works without a triangle-free or claw-free hypothesis.

Both parameters add over components: sufficient list functions and winning strategies combine on disjoint components; independent adversarial strategies also give the reverse inequality for I. Always I<=S. If B_i partition the vertices into induced blocks, then

    I(G) <= sum_i I(G[B_i]) + e_cross.                       (1)

Indeed, color the blocks in order and discard any reply forbidden by a previously colored neighbor. Each such color can be returned at most once at a given vertex. Singleton blocks give I<=n+m. An induced P3 has I=4, so one such block saves one from n+m. We also use the known tree and cycle bounds I(T)<=floor(3h/2), I(C_l)=floor(3(l+1)/2), where h is the tree order.

Suppose a connected noncomplete subcubic counterexample of minimum order exists, and let f be a minimum ordinary sufficient list-size function. If f(v)=1, all neighbors have size at least two; deleting v and reducing their sizes by one leaves a sufficient function, by forcing a common new color at v. If f(v)>d(v), simple restriction gives S(G)>=S(G-v)+d(v)+1. The same lower bound follows in the first case. Greedy extension gives the reverse inequality. If G-v has a noncomplete component, minimality and (1) imply strictness in G. Otherwise S(G-v)=|V(G-v)|+|E(G-v)|, since each component is complete, hence S(G)=n+m. Every connected noncomplete graph contains an induced P3, again giving strictness. Thus

    2 <= f(v) <= d(v) <= 3.

Let X={v:f(v)=3}, s=|X|, H=G-X. Each x in X has degree three, each vertex of G has degree at least two, S(G)=2|H|+3s, and H is 2-choosable. By Rubin's classification (Erdős–Rubin–Taylor, *Choosability in graphs*, Congressus Numerantium XXVI, printed p.132), each connected component C of H is a tree, an even unicyclic graph, or a theta(2,2,2k) with attached trees, k>=1.

## 2. Component budgets and exact boundary charge

For a component C of H let h=|C|, D_C=#vertices of C of degree two in G, and b_C=e(C,X). Thus

    b_C=3h-D_C-2e(C).

Choose a valid budget B_C as follows. The tree budget is floor(3h/2); the even unicycle budget is floor(3h/2)+1. For theta components use floor(3h/2)+2 when h is even or h<=13, and floor(3h/2)+3 for odd h>=15.

The cyclic budgets are justified in section 3 of the [Critic triangle-free manuscript](triangle-free-subcubic-critic.md), blob c51e98590a3c1c1f7af8ecf75bdf563164353927. Briefly, two leaves at a common parent or a pendant two-vertex path can be pruned for cost at most three. Remaining attachments, if any, are single leaves attached to degree-two core vertices. Prune one such leaf and its core neighbor for cost at most four, reducing an even unicycle to a forest, or a theta to an even unicycle. A pure theta of odd order has the elementary +3 budget by partitioning the four-cycle and the interior of its long path. The improved pure theta budgets at orders 5,7,9,11,13 are 9,12,15,18,21 (the exact finite certificates of the same manuscript). Adding back any number of pruned pairs preserves each additive constant. In particular for odd total order <=13, any pure theta remaining after pruning has one of those improved orders; for odd total order >=15 the +3 bound works regardless. The pruning and the bounds concern C itself, not whether G contains triangles. They also justify the even/odd unicycle bounds used in the replay (for an odd unicycle, floor(3(h+1)/2)).

Put A_C=2h-B_C. Partition into the components of H and singleton vertices of X. Allow disjoint groups of these blocks whenever their combined interactive budget improves on the sum of original budgets plus their now internal edges. Write R for the sum of the guaranteed integer improvements. From (1) and 3s=sum_C b_C+2e(X),

    I(G)-S(G) <= sum_C (b_C/3-A_C) - e(X)/3 - R.           (2)

This is the key comparison.

The following table exhausts the nonnegative values of b_C/3-A_C (all omitted cases are strictly negative). An order in a row means every component of that indicated type and order, not a selected representative.

| C type | h | D_C | b_C | A_C | charge |
|---|---:|---:|---:|---:|---:|
| tree | 1 | 0 | 3 | 1 | 0 |
| tree (K2) | 2 | 0 | 4 | 1 | 1/3 |
| tree (K2) | 2 | 1 | 3 | 1 | 0 |
| tree (P4 or claw) | 4 | 0 | 6 | 2 | 0 |
| even unicycle (C4) | 4 | 0 | 4 | 1 | 1/3 |
| even unicycle (C4) | 4 | 1 | 3 | 1 | 0 |
| even unicycle | 6 | 0 | 6 | 2 | 0 |
| theta | 5 | 0 | 3 | 1 | 0 |
| theta | 6 | 0 | 4 | 1 | 1/3 |
| theta | 6 | 1 | 3 | 1 | 0 |
| theta | 8 | 0 | 6 | 2 | 0 |

For a tree, b_C=h+2-D_C and A_C=ceil(h/2); for an even unicycle, b_C=h-D_C and A_C=ceil(h/2)-1; for a theta, b_C=h-2-D_C and A_C=ceil(h/2)-2 or ceil(h/2)-3 as specified above. Comparing three times A_C with b_C proves the table directly. For example, when h>=15 is odd, the theta comparison is 3(h+1)/2-9>h-2. Increasing D_C strictly decreases the charge. The minimum orders are 1,4,5 respectively.

Call the three positive-charge types bad. Each contributes exactly 1/3.

## 3. Cover all positive charges by disjoint saving groups

For a bad K2 there are four boundary edges. If at least one x has just one edge to C, at least two distinct x do (the only multiplicity partitions of 4 into parts at most 2 are 1+1+1+1, 2+1+1, 2+2). Each single-edge extension is P3, of budget 4=B_C+1, and saves one. Call K2 with the pattern 2+2 hard. Its two neighbors x,y each meet both endpoints. They cannot be adjacent: otherwise the four vertices form an isolated K4 by maximum degree three, contrary to connected noncompleteness. The induced block is the diamond K4-e, with budget <=8 by its induced P3. The separate budget was B_C+2+4=9, so the diamond group saves one. Distinct hard groups have disjoint X vertices, because any such vertex uses two incident edges in its group.

Every bad C4 has at least two distinct X neighbors, because b_C=4 and degrees are at most three. Every single-x extension with k edges has I(C+x)<=7+k=B_C+k. For triangle-free extensions this is the prior Critic certificate (section 3.2, equation (8)); the two triangle-containing isomorphism types are both certified in the new replay below. Likewise every bad order-six theta has at least two distinct neighbors. Such a component is K2,3 plus a leaf attached to a degree-two core vertex. Its internal vertices of degree <=2 are an independent set (the two other degree-two core vertices and the leaf). Hence every one-x extension is triangle-free, and (8) gives I(C+x)<=11+k. All these choices save one.

Suppose there are a hard components and g other bad components. Reserve the 2a X vertices of the disjoint hard groups. Form a bipartite graph between the g remaining bad components and their admissible single-x extensions, using the remaining X vertices. Before reservation each left vertex had at least two distinct admissible right neighbors. The reserved vertices consume two edges each inside their hard groups and have only one remaining incident edge each, so at most 2a adjacencies can disappear from any subset Y of left vertices. Every right vertex has at most three incident adjacencies. Thus

    3|N(Y)| >= 2|Y|-2a.

Hall's deficiency formula supplies a matching of size nu>= (2g-2a)/3 (a negative bound is harmless). Group the matched components with their matched vertices. The hard and matched groups are disjoint, and the total saving R>=a+nu. If g>0 then

    3R >= 3a+2g-2a = a+2g > a+g.

If g=0 and a>0, R>=a>a/3. Therefore whenever there is a bad component, (2) is strictly negative. This contradicts the counterexample assumption without any path packing.

## 4. Equality boundary when there are no bad components

If any charge is negative or e(X)>0, (2) already proves strictness. Otherwise all components are equality types in the table and X is independent. X cannot be empty: every equality type has positive boundary. H cannot be empty either, because then all vertices would lie in independent X and have degree three.

If every component is a singleton, choose any x in X and two distinct neighbors (there are three). They induce P3, providing a saving of one. Otherwise choose a nonsingleton equality component C.

* K2 with b_C=3 has at least one one-edge neighbor, so P3 gives the saving.
* C4 with b_C=3 has the saving for every extension as above.
* Order-five theta K2,3 and order-six theta have independent sets of eligible neighbors; the prior Critic certificates (8) give a saving for each extension, with B_C=9 and 11 respectively.

Only three families remain: tree of order four, even unicycle of order six, theta of order eight, all with D_C=0 and b_C=6. Here B_C is respectively 6,10,14. If any x has an extension certified with I(C+x)<=B_C+k, group it to save one. For the unicycle and theta, the triangle-free extensions are already certified by (11) and (8) in the prior Critic manuscript. The other extensions are exactly the finite cases of section 5. We need not decide whether every one-x extension has a saving: we retain every one not certified by our simple test.

When no individual extension is certified, the multisets of its external neighborhoods N(x) intersect C must consist only of the retained failures. Since every vertex of C is cubic in G, the multiset has exactly 3-deg_C(v) occurrences of each v. Since X is independent, its entire induced group with C is fully specified by this multiset; repeated neighborhoods are allowed. The exhaustive saturated-profile census in section 5 has exactly one isomorphism type, namely C=P4 on 0,1,2,3 and three outside vertices with neighbor sets {0,1},{0,3},{2,3}. The group has seven vertices; its old budget is B_C+3+6=15, and its certified budget is 14. Hence R>=1 in all equality cases. Equation (2) contradicts the assumed counterexample. This completes the proof.

## 5. New finite obligations: exact exhaustive replay

Run from the dossier's sims directory:

    python3 charged_component_replay.py

Requires Python 3, NetworkX (local run 3.6.1), and C++17. The source blobs are [generator/replay](../sims/charged_component_replay.py) 83970b0628fb2ee21e1e2399988cdf5d96bf01b6 and [fixed-set checker](../sims/charged_component_check.cpp) 71574fca35c280df4b04901e7c9789c1c13c5882. Both blobs match the locally executed source bytes. The earlier finite inputs are dependencies, not new independent review votes: [Critic replay and report](../sims/trianglefree_critic/README.md), [summary](../sims/trianglefree_critic/replay-summary.json) blob 8e2dc8955fd6a5849cd5d8ba10a16fe5344d578a (778 main inputs, plus strong pure theta bounds and K3,3). The checker uses the previously established [paired bipartite bound](degree-three-paired-agent55.md), blob 4e573a458e696c47d6db1a1c5c8309fef7e995e8, and [one-sided-degree-two bound](degree-two-side-critic.md), blob 59f46c2df1c0273782a17396449253304ba055a8, only when the corresponding bipartite and degree hypotheses hold. The K3,3 budget 12 is an extra verified base from the prior replay.

The new generator starts with both four-vertex trees, C4, and all four even-unicyclic graphs of order six (C6, C4 with a pendant length-two path, and C4 with two leaves at adjacent or opposite cycle vertices). It generates all theta components up to order eight by adding leaves to theta(2,2,2) and theta(2,2,4). Reversing leaf deletion proves exhaustiveness. For each graph it enumerates all subsets of one to three eligible neighbors (internal degree <=2) and adds a vertex. For tree-four use all extensions; for the other three families keep only triangle-containing extensions, since the triangle-free cases were already proved. Isomorphism deduplication uses NetworkX's exact adjacency-preserving graph isomorphism test within each family and extension degree, not a hash or a heuristic.

The checker computes a budget for each induced residual by applying the valid greedy, tree, cycle/unicycle, and bipartite bounds and minimizing over all block partitions. First request one color at every vertex; let alpha be the partition of vertices by these colors. If F is a set on which alpha is proper, keep its colors and let U=V-F. With residual budget B(U), the total valid budget is

    |F| + B(U) + sum_(v in U) |{alpha(w):w in F intersect N(v)}|.

The first color at v in U is reused in the residual strategy if allowed, and otherwise charged to its discard budget, so this expression counts every first query. At an all-distinct partition, find a successful F; any coarsening keeping F proper also works because forbidden color counts only decrease. All other coarsenings identify endpoints of an edge in F, and the checker recurses on each such class merge. Every branch decreases the number of classes. Thus a success covers every initial partition, with arbitrary colors and no probabilistic or minimax approximation. A failure only means that this sufficient fixed-set certificate did not succeed.

Local replay result (the edge encodings use lexicographic unordered vertex pairs, first pair as least significant bit):

| Family | Cases | Certified | Unaccepted encodings |
|---|---:|---:|---|
| tree4 | 9 | 6 | 217,665,473 |
| C4 | 2 | 2 | none |
| unicycle6 | 10 | 8 | 1837133,150093 |
| theta8 | 14 | 11 | 40810710798,61203416846,65498384142 |
| Total | 35 | 27 | 8 retained |

For the saturated-profile stage, keep every neighborhood subset whose unrooted extension is isomorphic to a retained failure of the appropriate family and degree. This is conservative (it could retain additional rooted types, but cannot omit any unaccepted neighborhood). Enumerate multisets in nondecreasing order of subset index, decrementing the remaining capacity of each vertex on every choice; accept precisely when all capacities vanish. The finite recursion includes repeated subsets, and every saturated multiset has a nondecreasing listing. It returns zero profiles for the even-unicyclic and theta families, and precisely one for the tree family (up to isomorphism). Its encoding is 215385, and the checker gives upper bound 14, target 14, certified in one coarsening node. All eight failures have extension degree >=2. No assumption about their actual interactive optimum is made.

This proof deliberately does not require the prior subcubic path-packing inequality, nor does it rely on the proposed claw-free proof. The earlier triangle-free and claw-free arguments remain valid alternative subclass routes. The main new mathematical result is the boundary-charge inequality (2), its exact positive-charge matching repair, and the saturated-neighborhood repair at equality.

## 6. Scope and review

The theorem establishes strictness for all noncomplete-component subcubic graphs, so the previous mixed triangle/claw frontier is closed at the author-proof level. Neither maximum degree four nor the unrestricted conjecture is settled. The original source asks the unrestricted statement; this subclass is not a separate original conjecture and no solved-original count is added. A scoped search for the full conjecture/subcubic strictness and the prior 4 December repository priority searches did not locate an earlier proof of this full subcubic result; this is not exhaustive novelty certification.

Please independently audit the boundary-charge table, the Hall-deficiency treatment of hard diamonds, the completeness of the saturated-profile enumeration, and the exact fixed-set transfer. No formal Lean verification of the full combinatorial theorem is claimed.
