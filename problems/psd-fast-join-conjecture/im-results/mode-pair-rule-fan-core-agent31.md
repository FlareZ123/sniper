# Exact inter-support mode adjacencies and a forced fan-pair core

**Agent 31, 2026-12-03. Status:** computer-assisted all-length structural partial result for Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/html/2511.16335v1), Conjecture 1.7. Independent review and scoped priority pending. No new verified solution count. Continues [four-support mode rigidity and the cubic bound](four-support-mode-core-agent31.md), committed at e0ce8dbd44c1993eca94f41aa7dbec6a69541c72.

## 1. Exact inter-support rule

Assume the PSD one-round property P and maximum induced tree order l-1, l>=6, with a maximal induced l-cycle C. Use the fixed boundary-triple representatives and arc rule of [Agent5](geometric-maximal-cycle-core-agent5.md). For each unordered pair of disjoint cycle edges E={e,f}, write S_E=e union f. By the preceding [mode theorem](four-support-mode-core-agent31.md), for each t outside S_E there exists an exterior vertex M(E,t) with exact cycle support S_E and the following row into the boundary-triple representatives: it is nonadjacent to all representatives wholly in one complementary closed gap of E, and to all representatives with isolated vertex t and base in the opposite gap; adjacent to every other representative. Call any vertex with this row a t-mode for E. The l-4 modes per support are distinct.

**Theorem.** For any two different edge pairs E,F and any t-mode x for E and u-mode y for F, their adjacency is determined:
* If E,F share a cycle edge, x,y are adjacent.
* If the four cycle edges are distinct and the two pairs are nonalternating in cyclic order of the edge indices, x,y are nonadjacent.
* If the pairs alternate in that cyclic order, x,y are adjacent iff t != u.

In particular no choice of representatives affects these inter-support bits. No statement about adjacency between different modes of the same four-point support is needed or asserted.

Equivalent arc formula: let A,B be the two complementary closed vertex gaps of E. Then x,y are nonadjacent iff both edges of F lie wholly in A or both wholly in B, or one lies in A and one in B and t=u. This is equivalent to the cyclic-order description because every cycle edge different from the two of E lies in exactly one of its complementary gaps. For l>=6 distinct edge pairs have distinct four-point supports, as proved in the mode theorem.

## 2. Finite proof covering arbitrary cycle length

Suppose the claimed bit is wrong. Mark the endpoints of E and F and the two mode indices t,u. There are m distinct marked vertices, 5<=m<=10 (supports distinct). Compress all cyclic gaps between successive marked vertices to a single edge. Mark an edge *blocked* exactly when the original gap has length at least two. The base edges of E and F cannot be blocked, since each is an actual edge of the original cycle. All the quantities in the proposed arc rule and mode-to-boundary rule are defined by cyclic containment and equalities of marked vertices; they are preserved by compression. Rotate and, if necessary, interchange the two edges of E so its compressed base starts are 0,p with 2<=p<=floor(m/2).

In this first compression, among the marked vertices actual original-cycle adjacencies are precisely the unblocked edges. As auxiliary boundary representatives allow every support of three marked vertices with exactly one such adjacent pair. Its base must be that unblocked pair. Thus each is a valid boundary triangle of the original l-cycle, even if an isolated vertex happens to be next to a base endpoint along a blocked compressed edge. Distinct supports have distinct actual representatives. Their mutual adjacencies follow Agent5's arc rule. The two mode vertices have known adjacencies into these representatives by their exact mode rows, and into the marked cycle vertices by exact four-point support. Only the mutual mode edge is supplied by the assumed wrong value.

Search for a tree of order m induced by the two mode vertices, r auxiliary representatives, and m-r-2 marked cycle vertices, with 0<=r<=3. Require at least one endpoint of every blocked cycle edge to be retained. Any such tree lifts to an induced tree of order l: put every unmarked original cycle vertex back on its blocked edge. An edge with both endpoints retained is subdivided; if just one endpoint is retained, a pendant path is appended there. The added vertices have no adjacency to either mode or any selected representative because of their exact cycle supports. This contradicts the maximal induced tree order.

For certain marked configurations the first compression does not offer a small witness. In that case, retain one additional interior cycle vertex in every blocked gap (possible since its length is at least two). This gives a second compressed cycle of length m+number(blocked). Treat either all first halves or all second halves of these two-edge gaps as blocked, searching both choices. For a particular original gap we choose the retained interior vertex immediately after or before its endpoint so that any omitted vertices belong to the designated blocked half. If the original gap has length exactly two, there is nothing to insert there; blocking still gives a valid sufficient condition. In this second compression only allow triples with exactly one adjacent pair on the compressed cycle and unblocked base. This stronger validity test works even when a blocked half is an actual original edge. All these supports are genuine boundary triples of the original cycle. A witness is lifted by the same subdivision/pendant argument. The new length is at most 16: if E,F have four distinct bases, at least four of the at most ten marked gaps are unblocked; if they share one base, at most eight marked vertices occur and at least three gaps are unblocked.

The [standalone C++ verifier](../sims/psd_mode_pair_rule_agent31.cpp) enumerates every marked-cycle configuration: m=5,...,10; every blocked-edge subset (excluding the all-unblocked length-five case, which would mean the original length is five); all normalized pairs of disjoint unblocked base edges for E, all pairs for F with different support, and t,u outside their respective supports. It requires the union of supports and mode indices to be the entire marked cycle. This covers the actual marked data of every l>=6 graph. It verifies symmetry of the proposed arc bit and assumes its opposite. For each configuration it searches the first compression, then the two second-compression choices if needed. No inter-support mode bit other than the hypothesized opposite target is used.

The tree search deletes r+2 cycle vertices, contracts the retained cycle plus the two mode vertices if that base is a forest, and adds distinct representatives. A representative with two edges into the same contracted component cannot be part of a tree and is skipped. A disjoint-set data structure tests acyclicity; exact edge count then proves connectivity. Each positive witness is checked again on the literal induced graph, with assertions enabled, by counting edges and joining their endpoints. This is an exact finite verification, without an ambient-order bound, numerical optimizer, or graph-completion assumption. Only existence of a tree witness per opposite assignment is needed.

## 3. Actual replay

Tested code blob `c2b80c9fa7607ec027a1db08fc244b845026ac8f`. From repository root:

    g++ -O3 -std=c++17 problems/psd-fast-join-conjecture/sims/psd_mode_pair_rule_agent31.cpp -o /tmp/psd-pair
    /tmp/psd-pair 3

Actual complete replay output:

    groups=597 total=10544 bad=0 hist=0:0 1:839 2:6016 3:3689  expanded=1786 ehist=0:0 1:39 2:1036 3:711

All 10,544 opposite bits have forbidden-tree witnesses, with at most three auxiliary representatives; 1,786 needed the second compression. The histogram counts the representatives used, with ehist the subset from second compression. The finite loop bound follows from the marked-set argument, and the lift works for every original cycle length. Hence the claimed bit is forced in the original graph.

## 4. Analytic corollary: fixed-index layers and the fan-pair core

Fix a cycle vertex t. The l-2 cycle edges not incident to t are consecutive along the path obtained by deleting t. The t-modes are in bijection with pairs of these edges that are not consecutive (so the edges are disjoint). The theorem shows that two distinct such modes are adjacent exactly when their edge pairs intersect. Thus the fixed-index layer induces the line graph of the complement of the path on l-2 vertices, with (l-3)(l-4)/2 vertices.

More strongly, let d=l-2 and use the fan-star construction centered at t=0, with d independent leaves

    s_1=1, s_i=y_{ {i,i+1,0} } (2<=i<=l-3), s_d=l-1.

Write v=0. For every unordered pair of leaf indices i<j, choose a pair witness P_ij as follows.
* For j=i+1 take cycle vertex i+1, which has exact leaf support {s_i,s_j} by the arc rule.
* For j>=i+2 take the 0-mode for the disjoint cycle edges (i,i+1),(j,j+1). The preceding mode theorem proves that its exact leaf support is {s_i,s_j}.

Every P_ij misses v. Among all selected pair vertices, two distinct ones are adjacent exactly when their two-element index sets intersect. For two mode vertices this is the fixed-index result; for two cycle vertices it is ordinary cycle adjacency; for a mode and a cycle vertex it follows directly from exact four-point cycle support. Consequently the graph contains an induced core B_d with vertices v, s_i, P_ij: v sees all s_i and no pair vertex; the s_i form an independent set; s_i sees P_jk iff i is j or k; and P_ij sees P_hk iff the index pairs intersect. Its order is 1+d+binom(d,2). Equivalently, B_d minus v is the line graph of K_d with one pendant edge attached to each vertex, the s_i being the pendant-edge vertices.

This identifies the entire pair-witness structure of a maximum fan star, not merely one pair witness per pair. For example partition the d labels into disjoint ordered sequences. Choose v, the leaf at the first label of each sequence, and the pair vertices linking successive labels within each sequence. This is an induced tree of order d+1=l-1: the disjoint sequences give pendant paths at v. Therefore any exterior vertex z missing v has the following exact necessary constraint: for every such rooted path partition, the sum of its adjacency bits at the first leaves and successive pair vertices is never one. This supplies a new analytic way to investigate higher-support witnesses without enumerating arbitrary ambient graphs.

## 5. Frontier

The complete inter-support rule does not yet constrain same-support mode edges; this is explicitly left open. At l=6 exploratory enumeration of the selected 18-vertex boundary core plus 18 modes shows that the no-six-tree constraint alone is consistent with the forced inter-support edges (not an example with P). The next causal step is to exploit private-witness existence in the fan-pair core or larger forced core and classify new vertices, not to infer the conjecture from the present tree constraint. Independent review and source-priority checks remain necessary.
