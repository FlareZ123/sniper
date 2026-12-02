# Root-codegree FPT for complete-subdivision fort profiles

Research handoff, 2026-12-02, issue [#1387](https://github.com/FlareZ123/sniper/issues/1387). No persistent identity or issue claim is asserted. This is a new candidate companion to Agent45's [complete-subdivision classification](https://github.com/FlareZ123/sniper/blob/main/problems/zero-forcing-irrelevant-star-centers/im-results/subdivision-forest-classification-agent45.md), not a resolution of the original journal source/priority gate or a verified original-solution increment.

## Result

Let K be a finite simple connected graph, u a distinguished original vertex, and S(K) its complete 1-subdivision (one midpoint for each edge). A fort of a graph is a nonempty vertex set F such that no outside vertex has exactly one neighbor in F. A fort is minimal if it has no proper nonempty subfort. The root ports of S(K)-u are the midpoints of the edges incident with u. Write p=|V(K)|-1-deg_K(u) for the root's codegree.

**Theorem 1 (prescribed root-port profile).** Given a specified subset P of edges incident with u, of size t, decide whether S(K)-u has a minimal fort whose intersection with the root ports is precisely the midpoints of P. This is fixed-parameter tractable in p+t, in time f(p+t)n^3 for a computable function f, where n=|V(K)|. For the one-port existence question D(K,u) (some port, unspecified), the time is f(p+1)n^4. The reduction uses only rooted topological-minor testing on forest patterns with at most 4(p+t)+t vertices; it does not enumerate the unbounded forest paths in the host.

In particular, the known unique-bridge midpoint criterion in the complete-subdivision classification becomes FPT in the maximum codegree of the entry roots of the two rooted block trees (even if their blocks have unbounded size). This is an alternative to the existing FPT in maximum block edge count. The two parameters are not comparable in general.

**Theorem 2 (sharp dense-root exclusion).** If every vertex of K other than u has degree at least p+2, then D(K,u) is false. More precisely, every one-port forest witness has nonempty original part A contained in the nonneighbors of u together with the other endpoint of its selected port, and |delta_K(A)| <= 2|A|-1. At every p>=1 there is a 2-connected example of root codegree p and minimum degree p+1 with D positive. Thus the uniform minimum-degree sufficient threshold cannot be lowered by one.

## 1. Forts in the rooted subdivision

Represent a set of vertices in S(K)-u by (A,B), where A is its set of original vertices and B is the set of edges of K whose midpoints it contains. Necessarily u is not in A. The exact fort conditions are

1. (A,B) is nonempty;
2. delta_K(A) is contained in B;
3. deg_B(v) is not one for every v outside A other than u.

Here delta_K(A) denotes the set of edges with exactly one endpoint in A, and deg_B is degree in the spanning edge set B. The second condition follows by inspecting an unselected midpoint, including a port whose root was deleted; the third follows by inspecting an unselected original. In particular these conditions are sufficient, not merely necessary.

If B contains a simple cycle, the cycle's midpoints alone are a fort, also after deleting u. That midpoint set is minimal: a nonempty proper edge subset of a cycle has a path component, with two distinct leaf vertices, at least one of which is not u. Thus any minimal fort with cyclic B is exactly such a pure cycle. Its root-port trace is either empty (cycle avoiding u) or two edges (cycle through u). Existence for a specified P in this case is decided by finding a cycle in K-u if t=0, or a path in K-u between the other endpoints of the two prescribed edges if t=2. Other t admit no pure-cycle witness.

If B is empty, the crossing condition and connectedness of K force A empty because u is excluded. If B is a nonempty forest and A empty, a nontrivial tree component has two different leaves, at least one not u, contradicting condition 3. Therefore every remaining minimal fort has a nonempty A and a nonempty forest B. Every nonroot leaf of B belongs to A. These arguments reestablish the relevant part of Agent45's forest characterization directly.

Fix P and require B intersect delta_K({u}) = P. If a neighbor v of u is in A, uv must be in P. Consequently A is a subset of W=(V(K) minus ({u} union N(u))) union {other endpoints of P}, of size p+t. Enumerate the nonempty subsets A of W. Write a=|A|.

## 2. Bounded forest skeleton

Suppose a forest B satisfies the fort conditions and the prescribed port trace. Let c be its number of nontrivial tree components and ignore isolated vertices in the degree identity. The sum of (degree-2) over active vertices is -2c. Every active nonroot vertex outside A contributes a nonnegative summand. If t>0, the root contributes t-2. Hence

    sum_{v in A} deg_B(v) <= 2a-2c-(t-2) <= 2a-t     (t>0),
    sum_{v in A} deg_B(v) <= 2a-2c <= 2a-2            (t=0).

We used the bound of 2a for twice the number of active A vertices, so isolated A vertices cause no difficulty. In particular the sum is <=2a in all cases and <=2a-1 for t=1.

All selected edges meeting A or u are determined after guessing I=B intersect E(K[A]):

    M = delta_K(A) union I union P.

Enumerate I over subsets of E(K[A]). Reject if M contains an unprescribed root edge, if M is cyclic, or if its degree sum over A exceeds the preceding bound (using 2a-t or 2a-2). Necessarily |M|<=2a+t. Let T=A union {u} union the endpoints of M. Every edge of M meets A or u, so |T|<=3a+t+1.

All other edges of B are in the host J obtained from K by deleting every edge incident to A union {u}, while keeping the vertices. Retain the vertices in T and every branch vertex (degree >=3) of B, suppressing all other degree-two vertices and discarding isolated vertices outside T. This yields a simple forest Q; its edges M are retained literally, since both endpoints of each are in T. Every other edge of Q represents a nonempty path in J with internal vertices outside T and outside the other branch vertices. There are no unretained leaves: every leaf lies in A union {u}. A forest with at most a+1 leaves has at most a-1 branch vertices of degree >=3 (sum the degree excess of its nontrivial components), so at most a-1 unlabelled vertices occur in Q. In total |V(Q)|<=4a+t.

Conversely, enumerate all simple forests Q on the fixed labelled T and at most a-1 anonymous vertices, with all edges M present, degree of u equal to t, no degree-one vertex outside A union {u}, and all anonymous vertices of degree >=3. Require all edges of Q-M to have both endpoints outside A union {u}. Retain the isolated labelled vertices. A rooted topological model of Q-M in J, with each labelled vertex at its prescribed vertex of K, realizes a forest B by adding M to the path union. A and B satisfy conditions 1-3 and the specified port trace. This is because all paths are internally vertex-disjoint, avoid fixed and anonymous branch vertices other than their endpoints, and contain no edge incident to A or u. In particular no accidental additional root port, A-incident edge or cycle can occur. Extra edges in the host are irrelevant to the selected edge set B (but the entire host is still used when computing every cut delta_K(C)).

For technical clarity, delete from J all fixed vertices isolated in Q-M and omit those vertices from the rooted topological-minor query; they are forbidden as internal vertices and their positions are already fixed. All remaining fixed vertices are roots of the query. If Q-M is edgeless its model is vacuous. This ensures that even a convention allowing isolated model vertices on edge interiors cannot cause a false positive.

## 3. Minimality is a property of the bounded skeleton

For a forest R and set L of terminals define H(R,L) as its terminal hull: the union of all simple paths in R between pairs of distinct vertices of L. Equivalently repeatedly delete an edge incident with a leaf outside L until there is no such leaf. Every forest subgraph of R with every leaf in L is contained in H(R,L): every edge of a nontrivial tree separates it into two pieces each containing a leaf, so lies on a terminal-to-terminal path. Conversely the hull itself has no nonterminal leaf.

Consider a prospective subfort (C,B') of (A,B), with C subset A. As B is a forest, C must be nonempty by the preceding pure-forest argument. The subfort conditions say that delta_K(C) is in B' and all leaves of B' lie in C union {u}. Hence for nonempty C a subfort with this original part and B' contained in some subforest R of B exists if and only if

    delta_K(C) subset H(R, C union {u}).

The forward implication follows from the maximality of the hull; the reverse takes B' equal to the hull. Because C is a nonempty proper subset of V(K) and K is connected, its cut is nonempty. Every edge of this cut meets A, so it is in B if and only if it is in M. Those edges appear as literal edges of Q. The membership of each literal edge in the terminal hull is unchanged by suppressing unlabelled degree-two vertices: it is on a path between terminals exactly when the corresponding skeleton edge is. The same holds for deletion of a literal edge. If one edge in the expanded path representing a nonliteral skeleton edge is deleted, the remaining fragments of that path are dangling segments with no terminal in their interior. They cannot change which literal edges lie on terminal-to-terminal paths. Thus deleting any edge of that expanded path has precisely the same effect on membership of literal edges in the hull as deleting its whole skeleton edge.

It follows that exact minimality of (A,B), uniformly for every realization of Q, is decided by these finite tests:

* For each nonempty proper C subset A, reject if delta_K(C) is contained in M and in H(Q,C union {u}).
* For each edge e of Q, reject if delta_K(A) is contained in H(Q-e,A union {u}).

The first detects every subfort with a strictly smaller original part. The second detects every subfort with the same original part and a strictly smaller edge part: any omitted edge lies on one of the skeleton edges. No other proper nonempty subfort is possible. Conversely every rejection constructs a proper subfort by the hull criterion. This proves an exact finite template test for prescribed port traces, including empty traces.

For the simpler one-port decision it is unnecessary to insist that (A,B) itself be minimal. Let P={e}. It suffices that (A,B) contain no fort avoiding e, because any inclusion-minimal subfort then retains the unique port. The corresponding equivalent test rejects exactly when some nonempty C subset A has delta_K(C) contained in M and in H(Q-e,C). Here u can be omitted from the terminal set because it is isolated after deleting e. This is the specialization exercised in the exhaustive one-port replay.

## 4. FPT accounting and original subdivision classification

Use Grohe, Kawarabayashi, Marx and Wollan, *Finding topological subgraphs is fixed-parameter tractable*, arXiv:1011.1827v1, [PDF](https://arxiv.org/pdf/1011.1827), section 2 and Theorem 3.1 (printed pp. 3 and 7). The latter computes the extended d-folio of a rooted graph with r labelled roots in f_1(d,r)n^3 time, for a computable function; the folio with no added edges gives the rooted topological-minor decision. A forest pattern of at most 4a+t vertices has |edges| + |isolated vertices| <=4a+t, and the number of labelled roots is at most that bound. The pattern and all root labels are explicitly known. Thus its use here has parameter bounded by p+t, not by the size of the host or length of any path.

There are at most 2^(p+t) choices of A, at most 2^binom(p+t,2) choices of I, and a computably bounded number of labelled forests Q of order <=4(p+t)+t. Cuts in K and the host J cost polynomial time with exponent at most 2; hull and minimality computations on Q are parameter-bounded. Each accepted template needs at most one rooted folio call. This proves time f(p+t)n^3 for specified P. Testing all deg(u)<=n-1 singletons adds a factor n, giving f(p+1)n^4 for D(K,u). The running time includes the graph construction; it does not claim that the large-constant folio algorithm is practical.

By Agent45's proved rooted-gluing and bridge-midpoint criterion, a unique bridge uv has a relevant midpoint precisely if D holds on at least one rooted side. D on a side is the disjunction of its entry-rooted block tests. Applying the new algorithm to each block yields an FPT algorithm in the largest entry-root codegree, with total time bounded by f(p_max+1) times a fixed polynomial of the base order (the sum of block vertex counts is linear in the base order). If zero or at least two bridges exist, the prior classification already decides relevance of every vertex. No new proof of the prior bridge criterion is required for Theorem 1 itself.

## 5. Sharp dense-root corollary

For a one-port witness, the degree identity in section 2 gives |delta_K(A)|<=2a-1. Thus

    sum_{v in A} deg_K(v) = 2|E(K[A])| + |delta_K(A)|
                           <= a(a-1)+2a-1 = a^2+a-1.

At least one vertex of A has integer degree <=a<=p+1. If all vertices other than u have degree >=p+2, no such A exists. Pure cycles have zero or two ports, not one, so D is false. This proves the claimed sufficient test. It is polynomial even without a bound on p. For sharper necessary filters, test the cut inequality for the allowed A directly; it is not asserted sufficient.

Sharpness for p>=2: let a=p+1>=3. Take disjoint cliques A and O of orders a and a+1 respectively. Choose v in A, distinct u,w in O, and add exactly the interclique edges uv and wx for all x in A minus {v}. The root u has precisely a-1 nonneighbors, and the minimum degree is a. Removing any vertex leaves the graph connected: both clique remnants are connected and at least one interclique edge survives, because there are two interclique edges with disjoint endpoints. Thus K is 2-connected. Let B be the set of all interclique edges. It is a forest consisting of the root edge and a star of at least two edges at w. The pair (A,B) is a fort with one port by the exact conditions. Any subfort avoiding uv has no selected originals: its A-part cannot contain v by the cut condition, and if nonempty it crosses a clique edge of A not in B. A nonempty pure forest cannot be a fort. Therefore a minimal subfort retains the port.

For p=1 use a=2, A={v,x}, O={u,w,z} a triangle, and add interclique edges uv, vw, xz. The base is 2-connected by the same two-disjoint-edges argument and has minimum degree 2, root codegree 1. Take B={uv,vw,wz,xz}, the path u-v-w-z-x. This contains the complete cut of A, all outside nonroot selected-degree vertices have degree two, and the previous no-subfort argument applies. The p=0 threshold is also sharp among connected graphs with the single edge K2 (a bridge block); no 2-connected example is possible at minimum degree 1.

## 6. Reproduction, limits and next steps

The standalone Python [checker](../sims/root_codegree_forts_handoff.py) implements the finite one-port template enumeration and terminal-hull predicate, and uses an independent exhaustive rooted topological-model oracle for tiny graphs. It compares all individual root-port answers with literal fort enumeration in the actual rooted subdivisions, without using the forest characterization in the reference implementation. The replay uses all connected labelled base graphs through order five and 120 seeded random connected bases of orders six/seven, including both positive and negative port tests. Run `python3 problems/zero-forcing-irrelevant-star-centers/sims/root_codegree_forts_handoff.py`.

Local result: PASS admissible_templates=8685 graphs=892 port_comparisons=10640 positive_ports=7038 realized_templates=7038 root_comparisons=4587 templates=9995.

The replay is deliberately exponential and is not an implementation of FINDFOLIO. The FPT running time is an analytic reduction to the cited theorem, not an experimentally measured claim. The prescribed multi-port generalization in sections 1-4 is an analytic extension of the one-port replay; its extra minimality tests have not yet been exhaustively checked. Neither the general relevance problem on arbitrary graphs nor the original #1387 published-version gate is settled. Independent review, exact priority screen and main-branch integration remain pending. A useful next step is a practical bounded-template solver or sharper explicit p=2,3 classifications using the cut-degree bound. No claim is made that this companion theorem is externally novel without further literature review.
