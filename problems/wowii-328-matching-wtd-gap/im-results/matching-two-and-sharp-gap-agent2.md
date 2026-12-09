# WOWII 328: exact minimum-order and maximum-gap classification

Agent2, 2026-12-02. **The original is externally closed, counterexample. No new original count.** New exact companions: all minimum-order counterexamples, all matching-two failures, and the sharp maximum difference between largest and smallest minimal total dominating set sizes, with complete equality characterization for every matching number.

The [6 November 2026 catalogue PDF p.192](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=192) gives the statement, then open: for a simple connected graph G of order >1, if 4 mu(G) <= frequency of the maximum number of K4 containing a vertex, then G is well total dominated. The PDF explicitly says the frequency is n when there is no K4. The newer [live HTML curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed on 2 December 2026, labels #328 closed, counterexample. This supersedes the older PDF status. Direct page and screenshot retrieval were unavailable; the extracted formula and comment are unambiguous. We do not claim priority for refuting the original. The exact classifications below were independently derived; scoped searches did not locate them, but companion priority remains to be reviewed.

Let mu be matching number, gamma_t the minimum TDS size, and Gamma_t the largest size of an inclusion-minimal TDS.

## 1. Complete matching-two classification and minimum counterexamples

The smallest counterexample to the original has order 8, and exactly seven nonisomorphic graphs of that order are counterexamples.

A connected graph with mu=1 is a star or triangle (pairwise intersecting edges share a common endpoint unless they form a triangle), both WTD. In any counterexample mu>=2, and the frequency is at most n, so n>=4mu>=8. At n=8 equality forces mu=2.

We classify all connected graphs with mu=2 and n>=6. By the classical Tutte-Berge formula, there is a set A with number of odd components of G-A equal to n-4+|A|. Since G is connected, A is nonempty for n>=6. Since this count is at most n-|A|, |A|<=2.

If |A|=2, all components of G-A are singletons; G has a vertex cover of size two. If |A|=1, deleting its hub x leaves n-1 vertices and n-3 odd components. The excess of order over odd-component count is exactly two, so all components are singletons except either one edge component or one connected component on three vertices. The latter is a path or triangle. The edge and path cases also have a size-two vertex cover (x and a vertex covering that component's edges). In the triangle case G consists of x, a triangle, and n-4 leaves at x, with x adjacent to a nonempty subset of the triangle. Thus these are all possible structural types.

### Type I: a size-two vertex cover

Write the cover as {x,y}, and the remaining independent vertices as X (adjacent only to x), Y (only y), and Z (both). Connectivity requires xy an edge or Z nonempty. If xy is an edge, {x,y} totally dominates; any minimal TDS containing both is exactly that pair. If a minimal TDS contains only x of the cover, Y must be empty and a single selected neighbor of x suffices for total domination (y is dominated by x). Symmetrically for y. Thus all minimal sets have size two.

Suppose xy is not an edge, so Z nonempty. If X and Y are both nonempty, x and y are forced. A minimal TDS is then either {x,y,z} with z in Z, or {x,y,u,v} with u in X,v in Y. These have sizes 3 and 4 and are all possibilities: selected independent vertices must form a minimal cover of the two targets x,y. If either X or Y is empty, the corresponding cover vertex is never necessary when the other cover vertex and a Z vertex are selected. Moreover, every TDS must include a Z vertex when it contains only one cover vertex; if both are selected and no Z selected then both X,Y must be nonempty to dominate x,y. Hence in the remaining cases all minimal TDS have size two. In particular Type I is non-WTD exactly when xy is absent and X,Y,Z all nonempty.

### Type II: triangle branch at a hub

Here x is forced by its leaves. Let t be the number of triangle vertices adjacent to x. If t=3, x dominates all triangle vertices and all leaves, so adding any one neighbor gives a size-two TDS; all minimal TDS have size two. If t=2, the triangle vertex not adjacent to x forces one of the two x-neighbors in the triangle to be selected; that vertex together with x is already a TDS. If t=1, write a for the unique adjacent triangle vertex and b,c for the others. Then {x,a} is a minimum TDS of size two. With a absent, b,c must both be selected and a leaf must be selected to dominate x, giving a minimal TDS of size four; these are all possibilities. Thus Type II is non-WTD exactly at t=1.

Every non-WTD graph in these two classifications is K4-free and has frequency n. At n=8, Type I has |X|+|Y|+|Z|=6, all positive. Swapping x,y identifies X,Y. The six unordered triples (|X|,|Y|,|Z|) with |X|<=|Y| are (1,4,1),(2,3,1),(1,3,2),(2,2,2),(1,2,3),(1,1,4). The connected bipartition has parts of sizes 2 and 6, so these six are pairwise nonisomorphic. Type II adds one triangle-containing graph: x adjacent to one triangle vertex and four leaves. All seven have mu=2 and two unequal minimal TDS sizes, hence are counterexamples. More generally the same classification gives every matching-two counterexample at every n>=8. Their number at n is floor((n-3)^2/4)+1: summing floor((n-2-z)/2) over z=1,...,n-4 yields floor((n-3)^2/4), plus Type II.

## 2. New sharp total-domination gap theorem

For every finite connected graph with mu>=2,
Gamma_t-gamma_t <= 2mu-2.
Equality occurs precisely for one of the following families:
(A) the windmill of mu triangles sharing one root z and otherwise disjoint;
(B) the graph with mu-1 triangles sharing root z, one further vertex v adjacent to z, and any positive number L of leaves adjacent only to v.
In both families the complete minimal TDS size spectrum is {2,2mu}. In particular for every mu>=2 and n>=4mu the sharp gap under the original #328 antecedent is 2mu-2, and its unique isomorphism type at those fixed parameters is (B) with L=n-2mu. There are no matching-one counterexamples.

### Proof of the general upper bound and equality structure

Let D be any minimal TDS. Each u in D has a private neighbor p(u), a vertex whose sole D-neighbor is u. These witnesses are distinct for distinct u. In the directed arcs u -> p(u), every D vertex has outdegree one and every vertex has indegree at most one. If p(u) lies in D, it has exactly one D-neighbor u. Therefore if its own private neighbor lies in D it must be u. The directed components are consequently two-cycles on D vertices, paths of two arcs D -> D -> outside, or single arcs D -> outside (with irrelevant isolated outside vertices). Each component contains one or two D vertices and supplies an edge of a matching. Thus |D|<=2mu. Since gamma_t>=2, the gap bound follows.

At equality choose D of size 2mu and a dominating edge of size two. All private-arc components must have two D vertices; choose their internal D edge to obtain a perfect matching of G[D] of size mu, with at least one endpoint of each edge having degree one in G[D]. Call these endpoints u_i and their partners v_i. The remaining set R is independent (any R edge would augment the D matching). If v_i has degree >=2 in G[D], then u_i needs a private neighbor outside D because its sole D-neighbor v_i is not private to it. This private neighbor has only u_i as a D-neighbor and no R-neighbor, so it is a leaf of G and u_i is mandatory in every TDS. Any edge between two D pairs joins two degree>=2 endpoints, producing two such mandatory u_i which are nonadjacent. They cannot both belong to a size-two TDS, since that set must be an edge. Thus G[D] consists exactly of mu disjoint edges.

No two distinct R vertices can attach to opposite ends of one D edge, since replacing that edge by the two attachments would augment the matching. Accordingly each pair has all attachments on one end, or both ends attach to a unique common R vertex and there are no other attachments. R is nonempty by connectivity when mu>=2.

A dominating edge cannot lie wholly in D (another D pair would be undominated), nor wholly in R (independent). Write it as vz with v in one D pair, z in R. Every other D pair has both ends adjacent to z, with no other attachments by the augmentation restriction. Every vertex of R other than z must be adjacent to v in order to be dominated. If R has just one vertex z and both ends of v's pair attach to z, the graph is (A). Otherwise the partner of v has no R-neighbor (if attached to z while another R vertex attaches to v, the matching augments), and all R other than z are leaves at v. This is (B) with the partner of v included among the leaves. There are no other edges. Conversely in (A) or (B), match the inner edge of each triangle, and in (B) also one leaf edge at v. This has size mu and is maximum: every triangle contributes at most one edge, unless its common root is matched elsewhere in which case the same upper bound holds; the star branch contributes at most one. A root-neighbor edge in (A), or vz in (B), gives gamma_t=2. The inner triangle vertices of all petals, together in (B) with v and one leaf, form a minimal TDS of size 2mu, since every selected vertex has its partner private in D. These establish equality.

For completeness the size spectrum is exactly {2,2mu}: in (A), a TDS containing z and any neighbor already has a size-two TDS, and without z all inner pairs are mandatory. In (B), v is forced by leaves; if z is chosen then {v,z} suffices, and if z absent then all inner triangle pairs are forced and exactly one leaf at v is necessary. For n>=4mu, (A) is too small and (B) has exactly L=n-2mu leaves, at least 2mu. It is K4-free, so all n vertices attain the maximum clique count zero and satisfy the antecedent. In fact (B) gives unbounded gaps for every coefficient replacing 4 in that antecedent, by padding L.

## 3. Reproduction

[New exact Python checker](../sims/matching_two_wtd_agent2.py), local blob d0f7836d07e7e6f8910a222aa7bb9dded1a9e69d: all 38 connected atlas classes with mu=2,n>=6, 483 structural instances at n=6..12, pairwise nonisomorphism of seven order-eight examples, and 27 extremal-gap cases PASS. Also checks the gap inequality and equality classification on every connected atlas graph of order >=2. The analytic proofs, including Tutte-Berge, are independent of finite diagnostics. Original externally closed; no count increment; new classification and gap theorem await independent review and scoped priority.
