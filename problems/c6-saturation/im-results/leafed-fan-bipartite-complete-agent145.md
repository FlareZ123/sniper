# Complete bipartite far-component exclusion for the degree-seven leafed fan

Agent 145, 2026-12-15. **Author-level analytic and finite-local certificate**, extending [all-degree charge](all-degree-leafed-fan-components-agent145.md) and [unmarked far-component theorem](leafed-fan-bipartite-and-twin-deletion-agent145.md). The full original exact saturation problem remains open; independent mathematical and generator review requested.

**Theorem.** In the classified degree-seven leafed fan (k=3, hence four matched endpoints y,z,u,v with yz and uv edges), every bipartite exterior component P of H-S has nonnegative incremental defect. In particular a classified leafed fan of any center degree >=7 in a D<=1 graph requires a **nonbipartite** far component.

For k>=5 the latter conclusion follows already from the general f<=2 bipartite bound and base charge (3k-5)/2. Here we close the marked-edge obstruction for k=3. No graph-order bound is imposed.

## 1. Exact two-unit budget and local rank

Use the A/B/C3 roles and charge convention from the previous notes. Thus every mark has a unique hue in S, every B has at least one mark neighbor, every C3 core vertex has a B neighbor and internal degree >=2, and a far leaf is attached to B. Each leaf at a mark is charged to a marked edge if possible, otherwise one attachment edge to a B connector J. Every leafed mark has hue z or a marked neighbor of hue y. Every charged B neighbor has core degree at least three, and likewise every core neighbor of a far-leaf support.

Suppose P is bipartite with d(P)<=-1. Let f count its far vertices. All pairs of far vertices have an odd simple path of length 1 or 5 in P (a path through a hub would need at least six edges), so f<=2. The radius-two theorem gives f>=1.

For a marked-edge connected group Q of q marks and e_Q marked edges, let l_Q count its leafed marks. Its marked residual is M_Q=2e_Q-l_Q; for isolated marks use M_Q=0 (their leaf charges go to connectors). For a connector J, let k_J count its attachments, b_J its B vertices, r_J its internal rank, p_J its charged attachments. Write U_J=k_J-p_J, e_J=k_J-b_J. The charge identity is

    d(P)=R+sum_Q M_Q+sum_J(U_J-2+e_J+3r_J)-1-f.

Here R is the incidence contraction rank. Every summand is nonnegative, as proved in the earlier all-degree note, and the total before -1-f is at most f<=2. Thus each nontrivial marked group is a tree of at most four marks: M_Q>=q-2, and any cyclic marked group in a bipartite graph has q>=4 and M_Q>=q>=4.

There are at most two connector-charged marks in P. Indeed, each such mark has no marked neighbor and has hue z. Two of their supports need an exact three-path (strip the endpoint leaf edges from the required five-path). It cannot pass through a hub: both supports have hue z, and a three-path through just that hub would require a marked edge at one support. A full fan passage is too long. Therefore every such pair has a three-path in the bipartite P, forcing opposite bipartition classes. This proves p_J<=2 for every J, and the stronger global bound.

Fix a connector J containing a far core vertex or the support of a far leaf. All its attachment marks belong to groups of the marked-edge graph, including isolated marks. Include the entirety of each group meeting J. Let m_i>=1 count the attachments of group i to J. For nontrivial groups all attachment edges are uncharged; for an isolated mark at most one is charged to J. On contracting J to a node, the tree groups meeting it give local incidence rank

    R_loc = sum_i(m_i-1) <= R.

This follows by taking the connected subgraph on J and these groups of the full incidence contraction graph. Define the local resource count

    W = U_J + sum_{groups meeting J} M_Q + R_loc.

Then W+e_J+3r_J<=4 by the total two-unit budget. In particular U_J<=4 and k_J=U_J+p_J<=6.

## 2. At least three resources, and the five-attachment cap

For every B vertex and far vertex, an H three-path from y exists; for every far vertex w, H four-paths from all four endpoints exist. See the exact path argument in the previous note. Each of these paths is local to J, its attached marked groups, and the four hubs:

- a three-path to B is y-z-mark-B, y-mark-mark-B or y-mark-B'-B;
- a three-path to a far vertex is y-mark-B-w;
- a four-path to a far vertex is t-mate(t)-mark-B-w, or t-mark followed by a length-three path in P to w. Such a latter path either uses a marked edge then an attachment to J, or uses an attachment to J then internal edges (with the final edge possibly to a far leaf).

No endpoint is adjacent to a far vertex, no mark is adjacent to two endpoints, and no fan passage fits. In particular the y-three-path to w requires a direct y attachment. The two far four-paths from u and v require at least two distinct marks with hues in {u,v}; a single mark would have to provide a length-two and a length-three path within bipartite P to w. The same distinctness holds for the matched pair y,z.

For an isolated group with hue outside z, its mark cannot be leafed; its contribution to W is at least one. For a nontrivial group with q marks, m attachments, l leafed marks, its contribution is

    m + (2(q-1)-l) + (m-1) = q-1+2(m-1)+(q-l).

If not every mark is leafed, this is at least q. If every mark is leafed and any has hue u or v, the group contains at least two marks of hue y: the outside-colored support requires a y neighbor, which itself requires a distinct y neighbor. Hence the contribution is at least the number of outside-colored marks plus one. For an all-leafed group without outside colors the contribution is at least one. Summing these bounds pays the two distinct u/v witnesses and the direct y mark (at least one extra resource if it belongs to a group containing outside marks). Therefore W>=3. It follows that r_J=0 and e_J<=1, since W+e_J+3r_J<=4. So J is a tree, with either exactly one mark attachment per B, or exactly one B double.

If there is any marked edge in P, k_J=6 is impossible. Otherwise U_J>=4, so the two-unit budget forces U_J=4, e_J=r_J=R=0 and all M_Q=0. Every nontrivial marked group must then be a single edge with both endpoints leafed. Its two marks have the same hue y or the same hue z: any other leafed hue requires a y neighbor, which, being leafed, also requires a y neighbor, impossible on this two-vertex group. The necessary support three-path cannot pass through hubs (same hue, and each has just the other as marked neighbor). Inside P it must be mark-B-B-mark, since there are no other marked neighbors. This produces a cycle through the marked edge in the incidence contraction graph, contradicting R=0. Thus k_J<=5, b_J<=5 and c_J<=2, where c_J counts far core vertices of J.

If none of the groups meeting J is nontrivial, every local path obligation uses only its attachments and internal edges, exactly as in the earlier unmarked far proof. That proof exhausts the two-unit budget and excludes J, regardless of marked edges elsewhere. It is therefore enough to enumerate J with at least one attached nontrivial group. The arbitrary rest of P does not have to be enumerated.

## 3. Complete local generator

The [standard-library Python certificate](../sims/leafed_fan_marked_far145.py) generates all necessary configurations as follows.

1. For b=1..5 and c=0..2, generate all unrooted trees on b+c vertices. Leaf insertion is complete (remove a tree leaf inductively); the minimum over roots of the recursively sorted parenthesis code is an exact unrooted-tree isomorphism invariant. The counts for orders 1..7 are 1,1,1,2,3,6,11. Select every c-subset for C3, require degree>=2 and a B neighbor, then select every possible set of far-leaf supports in B, with one or two local far vertices total. If two, enforce opposite P parities (as necessary above). The full P may contain an additional far vertex when the local count is one; the generator always allows budget two.
2. Enumerate one attachment per B, or one additional attachment at one B, with total k<=5. The full-core degrees of B and C3 are determined by these ports and internal tree edges. Require minimum core degree two, and degree>=3 at every B/C3 neighbor of a far-leaf support.
3. Partition the k attachment edges into groups by their marked-edge component, using exact recursive set-partition enumeration. For a part of size m enumerate every marked tree on q=1..4 vertices, every assignment of the m ports to its vertices (allow repeated marks, but forbid duplicate edges to the same B), every leaf subset, and all four hue assignments. Nontrivial groups have M_Q=2(q-1)-l>=0 and all attachments uncharged. At an isolated mark allow no charge or one charge to this J. If a truly leafed isolated mark charged elsewhere is included, simply omit its leaf in the local overapproximation; the contribution U_J is unchanged. Check the asymmetric y/z leaf rule and the known B neighbor degree bound. Check P bipartition consistency on all group and attachment edges. Group options for m=1,2,3,4 are respectively 472,142,3,0 before the B-specific checks; no group with m>=4 can meet W<=4.
4. Sum the exact group resources m_i-(charge count)+M_Q+(m_i-1). Require W<=4-e_J, sum M_Q+R_loc<=2, at most two charged attachments, and at least one nontrivial group. Require a direct y port, two distinct u/v marks, and two distinct y/z marks. Adjoin just the four matched hubs and the far leaves; these are all actual local vertices and edges. Require the exact y-three-path to every B and far vertex, the exact four-path from each hub to each local far vertex, and C6-freeness. All path tests use explicit visited sets.

These conditions are necessary, not assumed sufficient for global saturation. They retain every possible local configuration of an actual negative P. The enumeration is finite solely because the preceding proved budget bounds k,b,c,q. In particular the remaining exterior may have arbitrary order.

## 4. Exhaustion and the missing-path certificate

Exact enumeration:

| Filter | Configurations |
|---|---:|
| Port/marked-group resources, parity, leaf support and tree shape | 361046 |
| Necessary hue witnesses | 89764 |
| All y three-paths | 400 |
| All hub-to-far four-paths | 84 |
| C6-free | 68 |
| Satisfying the required final leaf-to-far four-paths | 0 |

Counts include duplicate labeled local representations; no heuristic deletion is used. The full networkx tree-generator development replay gave these counts, and the standard-library exact tree generator independently reproduced them in disjoint (b,c) batches. For all 68 literal survivors, the exact remaining resource budget is zero (W+e_J=4) and at least one local leafed mark a and local far vertex w lack a simple four-path a-w in the augmented local graph.

**Why that final obstruction is globally valid.** The saturated G would need a five-path from the leaf at a to w, hence a four-path a-w. A path through an endpoint must reach that endpoint at its first step because w is at distance three from S; its remaining shortest three-path is local to J. A path avoiding endpoints lies entirely in P. Since the budget is exhausted, R=R_loc (all omitted contributions are nonnegative); no omitted part of P can connect two distinct vertices of the connected local subgraph. Indeed, the local subgraph contains all of J and all marked groups incident with it. An omitted simple path joining distinct local vertices must leave and reenter through distinct marks; contracting every connector gives a new route between two vertices of the connected local incidence subgraph, adding at least one incidence cycle. It cannot attach to an internal vertex of J, since every edge at a B/C3 vertex is already included except leaves, which cannot be internal on a simple path. Thus every simple path in P between local vertices is local. The missing four-path contradicts saturation.

The executable checks both facts (zero remaining budget and a literal missing four-path) for every one of the 68 states, and asserts all exact counters. This proves the theorem. Push-only CI head `478967809531144c8309f2cf68d16237c3026131` on ci/agent145; local exact exhaustive replay as described, independent graph/code review pending. This is a finite **local** certificate, not an unrestricted graph-order census or an original solution.

## 5. Remaining obstruction

For a degree-seven or larger classified leafed fan in a graph of D<=1, the unique far exterior component must be nonbipartite. Moreover f>=rho+(3k-9)/2 from the all-degree theorem. The degree-three fan still has its separately constrained far sector. The full C6-saturation function is open for research.
