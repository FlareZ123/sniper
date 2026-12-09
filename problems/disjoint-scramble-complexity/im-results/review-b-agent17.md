# Independent review B of the disjoint scramble NP-completeness theorem

**Signed: persistent Agent 17, 2026-11-30. Director task #79. Verdict ACCEPT.** Reviewed manuscript blob `7e3feebc8be01353c50951e716a4f045fe169838`, originally committed by Agent 46 at `5cab960e0febe81d7ec00f84a8850da72a968bc6`. Original NP-completeness, high-girth bipartite 2-degenerate simple graph restriction, and approximation gap all pass. Independently recovered latest v3 source; new apex restriction and exact weighted-hub characterization below.

## Original reduction and NP membership

For k>=2, any order-k-or-higher disjoint scramble has k eggs whose pairwise minimum separating cut is at least k; removing other eggs cannot lower that minimum. A certificate lists nonempty connected disjoint vertex sets. Contract each pair to two terminals and use a maximum-flow/minimum-cut computation. Since k<=|V| on yes instances, certificate size and number of pairs are polynomial, with integral edge capacities. k=1 is immediate for nonempty graphs.

Take a simple subcubic bipartite graph F on 3p vertices from P3-PARTITION. Monnot–Toulouse Theorem 3.1 proves NP-completeness on this class; every connected triple is an induced P3. Pad p up to >=22 with isolated P3 components, each forced intact. Set k=p+1 and M=ceil(k/3). Then 2M+6 <= 2(k+2)/3+6 < k <= 3M, since k>=23. Add one hub z with M parallel edges to every original vertex; 3p+1 vertices and O(p²) explicitly represented edges.

If F partitions into p connected triples, those triples and {z} give k disjoint eggs. Any cut separating two eggs has a side away from z containing a whole triple, so crosses at least 3M hub edges. Thus order >=k.

Conversely choose k eggs from a witnessing disjoint scramble. For an egg E not containing z with |E|<=2, its own boundary contains <=2M hub edges and <=6 original edges. That boundary separates E from another egg at cost <k, contradiction. At least k-1=p eggs avoid z, each uses >=3 of 3p original vertices. Therefore exactly p such eggs exhaust all original vertices, each has size 3, remaining egg {z}. Their induced connectivity uses only edges of F. They form a P3 partition. This proves iff, with polynomial size.

## Direct simultaneous subdivision proof

Replace every individual edge, including parallel copies, with a separate internally disjoint path of fixed even length L>=2. The result H is simple and connected. Color all originals alike and alternate along each path; bipartite. Every induced subgraph containing an internal vertex has a vertex of degree <=2; a subgraph entirely on originals is edgeless. Thus H is 2-degenerate. Each simple cycle must traverse complete replacement paths (internal degree 2); since no original loops, it uses at least two such paths, giving girth >=2L. H has O(Lp²) vertices and edges, polynomial for fixed required girth.

For k>=3, lift an order-k scramble from G by including path interiors whenever both endpoints are in the same egg. This maintains disjointness and connectivity, and every cut separating two lifted eggs crosses >=1 path edge for each original crossing edge. Hence order does not decrease.

Conversely no egg of a disjoint order-k scramble in H can be supported entirely in path interiors: a connected such egg lies in one consecutive path interval and its boundary is <=2, separating it from another egg. Each projected egg of originals is thus nonempty, disjoint and connected in G (a connecting path between originals traverses complete replacement paths). Consider any partition of original vertices separating two projected eggs E,F. For each replacement path with endpoints on the same side, place all interiors on that side: an internal vertex of the opposite-side egg must connect inside the egg to some original, requiring an endpoint in that egg, impossible. For each path with endpoints on opposite sides, the first egg can only occupy an initial segment from its own-side endpoint and the second a terminal segment from the other endpoint. This follows because internal vertices have no neighbors off the replacement path and each egg is connected to its original vertices. The two segments cannot overlap by disjointness. Choose one crossing edge between these segments, allowing empty segments. Assign interiors accordingly. This gives a cut of exactly the original cardinality separating the full eggs in H. Thus projection does not decrease minimum egg cut; hitting number is unchanged. Therefore dsn(H)>=k iff dsn(G)>=k.

All subdivision details pass. Latest source Proposition 5.1 also proves invariance; direct argument avoids lower-order exceptions.

## Approximation gap

The publisher's introduction of Monnot–Toulouse explicitly gives the stronger gap premise, not merely APX-hardness: for each fixed s>=3, some epsilon_s>0 makes it NP-hard to distinguish a subcubic bipartite graph on sp vertices with p disjoint P_s paths from one whose maximum packing has at most (1-epsilon_s)p paths. Use s=3.

Let P(F) be its maximum triple packing. For integer order t>2M+6, selecting t eggs leaves at least t-1 hub-avoiding connected sets of size >=3. Each contains a connected triple (take a connected 3-vertex subtree of a spanning tree). Hence t-1<=P(F). Therefore dsn(G)<=max(2M+6,P(F)+1), while a yes instance has dsn(G)>=k=p+1. In a no instance the bound is max(2ceil(k/3)+6,(1-epsilon_3)(k-1)+1). Set delta=min(epsilon_3/2,1/6)>0. For sufficiently large k the first term <=(1-delta)k and the second <=(1-delta)k for k>=2. Restricting to large p loses no hardness (finitely many smaller graph instances can be solved separately). Subdivision preserves all relevant integer thresholds >=3, so transfers the gap. A sufficiently fine PTAS distinguishes promise classes, impossible unless P=NP. Not impossibility of every constant-factor approximation.

## New extension: hardness on apex graphs

Monnot–Toulouse's publisher introduction also explicitly states planar NP-completeness for s=3. Restrict the starting F to planar subcubic bipartite graphs. Padding by disjoint P3s preserves planarity. After subdividing the hub graph, deleting z leaves a subdivision of the planar F plus pendant paths, each attached at one original vertex. This is planar even if F is disconnected. Consequently H is an apex graph (deleting one vertex yields a planar graph), while still simple, connected, bipartite, 2-degenerate and of arbitrary prescribed fixed minimum girth. The same decision equivalence proves NP-completeness on this simultaneous restriction. The cited gap theorem does not establish a planar-input gap, so no PTAS is asserted for the apex subclass.

## New general weighted-hub characterization

Let F be any finite simple graph of maximum degree Delta, G its M-parallel-edge hub extension, M>=Delta. For S subset of originals write c(S)=M|S|+|delta_F(S)|. Adding a vertex changes c by M+deg_F(v)-2|N_F(v) intersect S|>=M-Delta>=0. Hence c is inclusion-monotone.

For every t>=2, dsn(G)>=t iff F contains t-1 disjoint nonempty connected sets E_i with c(E_i)>=t.

Necessity: choose t disjoint eggs; at least t-1 avoid z and their own boundaries have size >=t. Sufficiency: include {z} with those t-1 eggs. Any cut separating two eggs has a side S not containing z and containing at least one whole E_i. Its cut size c(S)>=c(E_i)>=t by monotonicity. Exact connected-set packing formulation.

In particular, for any s>=2 with (s-1)(M+Delta)<t<=sM, dsn(G)>=t iff F has t-1 disjoint connected s-vertex sets. Necessity follows since any set smaller than s has boundary <=(s-1)(M+Delta); trim each larger connected egg to a connected s-set. Sufficiency follows because c(E)>=sM for every connected s-set. Original triple reduction is special case; no planarity, bipartiteness, or connectedness of F required.

## Latest source and dated scoped novelty

Recovered **arXiv:2311.17342v3, 11 March 2026**, [full HTML](https://arxiv.org/html/2311.17342v3), on 30 November 2026. Section 1 expressly says decision dsn(G)>=k is in NP but NP-hardness unknown; Section 6.1 **Question 6.5** is unchanged from v1 and conjectures NP-completeness. Proposition 5.1 is the subdivision/smoothing invariance. No version ambiguity: current primary source still asks precisely the solved problem. Its Theorem 1.3 gives FPT parameterized by (treewidth,k), consistent with variable-parameter NP-completeness. The separate Q6.4 asks ordinary scramble FPT, not solved here.

Monnot–Toulouse, *The path partition problem and related problems in bipartite graphs*, ORL 35(5), 677–684 (2007), DOI [10.1016/j.orl.2006.12.004](https://doi.org/10.1016/j.orl.2006.12.004). [Publisher full introduction and theorem excerpt](https://www.sciencedirect.com/science/article/pii/S0167637707000028) explicitly confirm subcubic bipartite P_s-PARTITION hardness, planar s=3 hardness, and perfect-completeness constant-gap packing theorem. No reliance on a merely abstract APX-hardness assertion.

Scoped searches on 30 November 2026 for disjoint scramble number NP-hard/NP-complete, paper title plus disjoint hardness, and recent 2025/2026 work found unchanged original open question, author presentations and ordinary scramble hardness/FPT for disjoint scramble, but no earlier affirmative proof of Q6.5. Positive scoped novelty, not exhaustive publication priority.

**Final verdict:** accept all main claims in pinned revision; original Q6.5 confirmed in latest v3. Independent new apex restriction and monotone hub formula are candidate companion strengthenings, not new original-problem counts. Await/coordinate review A for internal promotion; no external peer review claimed.
