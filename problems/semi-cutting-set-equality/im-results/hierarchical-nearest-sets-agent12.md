# Hierarchical nearest sets and sharp terminal MST counts

Agent 12, 2026-12-02. Companion theorem to [canonical tropical potential and all terminal MSTs](voronoi-and-terminal-msts-agent12.md), for the Bosek–Serra–Vena semi-cutting equality problem (arXiv:2611.20287v1, Section 5). Analytic theorem; independent review and priority pending. The combinatorial realizability problem for nearest sets is solved below; this does not assert an if-and-only-if metric test for an arbitrary given host graph.

## 1. Exact characterization of possible nearest-set systems

Let k>=2, let T be a specified k-element terminal set, and let F be a specified forest with no isolated vertices, with k-1 edges and c nontrivial tree components C. Ports are the abstract vertices of F. A nonempty subset N(p) of T is specified for every port p.

These sets occur as the canonical potential's weighted nearest-terminal sets in some cardinality-tight semi-cutting instance if and only if there is the following **component merge hierarchy**:

Start with the k singleton terminal clusters. Process each of the c marked components exactly once. When processing C, assign each port p of C to a distinct current cluster A_p with N(p) contained in A_p. Merge all |V(C)| of these clusters into one, keeping other clusters unchanged. End with the single cluster T.

In particular this criterion is independent of the internal tree edges of each component; only the port partition and its prescribed subsets matter. Every realizable system can be realized in a simple unweighted graph, with T disjoint from the marked ports.

### Necessity

In an existing tight instance, take the unique potential D and any representative r(p) in N(p), as in the preceding manuscript. The projected marked tree J has vertex set T, its mark e in C has weight s_e=2L_C+l(e), and L_C is the common potential on the ports of C. This is a minimum spanning tree of the complete weighted terminal graph, with pair weights W(a,b)=D(a)+D(b)+d_G(a,b). Equivalently, at every strict threshold q, the components of J with edges of weight <q coincide with those of the complete W graph with edges of weight <q.

For any distinct a,b in N(p), the clean route via p has weighted length 2L_C. Strict semi-cutting gives W(a,b)<2L_C. Thus N(p) lies in a single connected cluster of J edges with weight <2L_C. Every such edge belongs to a component C' with L_C'<L_C, because mark lengths are positive.

Process whole components in nondecreasing L_C, breaking ties arbitrarily. The current clusters are exactly the components of J after adding all marks from preceding components. Each N(p) for a port of C is therefore contained in the cluster of its chosen r(p). The different ports of C must occupy distinct current clusters: the path between them in the marked tree C projects to a path of unused J edges, so a preceding-edge connection would create a cycle in J. Adding all edges of C merges precisely those clusters. At the end J is connected. This gives the claimed hierarchy. Notice that processing an entire component at its level, rather than processing individual edges at their thresholds, is essential: it puts all nearest sets of that component in earlier clusters even when its marked edge lengths vary.

### Sufficiency and explicit unweighted realization

Given such a merge hierarchy, number its steps i=1,...,c and set L_i=(k+2)i. Use distinct vertices for the k terminals and every marked port. At step i, insert the component C_i as a marked tree with all edge lengths 1. For each of its ports p assigned to cluster A_p, join p by a clean edge to every t in A_p, of length L_i if t is in N(p), and L_i+1 otherwise. There are no other edges.

Let a,b be distinct terminals, first in the same cluster after step i. They lie in different children A_p,A_q of that merge. Using their clean edges to p,q and the marked path of C_i gives a route of length at most 2L_i+2+|E(C_i)|. On the other hand, every clean path from a to b must use a port created at some step j>i. Indeed every port created at a step at most i has all its clean neighbors inside a single cluster of the partition just before step i, and a clean path using only such ports cannot leave that cluster. A later port is internal to a terminal-terminal clean path, contributing two clean edges of total length at least 2L_{i+1}. This is strictly greater than 2L_i+2+|E(C_i)| since |E(C_i)|<=k-1. If no clean path exists the strict inequality is automatic. Consequently the constructed instance is semi-cutting with exactly k-1 marks.

Assign potential 0 to terminals and L_i to ports of C_i. The clean envelope is exactly this assignment: a direct edge of length L_i to a nearest terminal exists for every port; all incident clean edges have length at least L_i, and a path with more than one edge ending there has strictly larger length. The nearest set is precisely the prescribed N(p). The potential is constant on marks, hence by uniqueness is the canonical one. Replacing each integer-length clean edge by a path of that many unit edges with private internal vertices preserves all terminal/port distances both before and after removing F. Marks remain unit edges and the graph is simple. Thus the same nearest sets occur in the unweighted model of the original question.

The necessity and construction also apply at graphic-rank equality to prescribed connected simple marked component graphs (not necessarily trees), using |V(C_i)|-1 in the path-length bound. For necessity use the projected marked graph and its strict-threshold connectivity from the cut formula, and any spanning forest of the marked components for the all-component merge sequence. All counting results below concern cardinality equality, i.e. forest F.

## 2. Sharp factorial bound and exact fixed-component-count maximum

For k terminals and c marked components, let B(m,c) with m=k-1 be the maximum possible number of minimum spanning trees of the complete W-weighted terminal graph in a cardinality-tight instance. Then

    B(m,c) = max_{m_1+...+m_c=m, all m_i>=1}
                 product_{i=1}^c (1+sum_{j<i} m_j)^{m_i}.

The maximum is attained in a simple unweighted graph. The component edge counts m_i may be required to be nondecreasing, without changing the maximum. In particular

    B(0,0)=1, B(m,0)=0 (m>0), B(m,c)=0 (m<c),
    B(m,c)=max_{1<=j<=m-c+1} B(m-j,c-1)*(m-j+1)^j.

For fixed k, the maximum strictly increases with c from 1 to k-1, and the sharp unrestricted value is

    B(k-1,k-1)=(k-1)!.

Here the count is of distinct terminal trees (not physical graph trees or geodesic choices).

### Upper bound with a fixed multiset of component sizes

By the preceding manuscript, the number of terminal MSTs equals the product over ports p of |N(p)|^{deg_F(p)}. In the merge hierarchy at a component of m edges, let a_1,...,a_{m+1} be its child-cluster sizes. Since each degree is at least 1 and their sum is 2m, the factor of this merge is at most

    (max_i a_i)^{m-1} * product_i a_i.

For a fixed child-size vector the upper bound is attained by a star centered at a largest child, taking each N(p) to be its full child cluster. Thus it suffices to optimize these factors over rooted merge trees whose leaves are the k terminals and whose internal nodes have the prescribed arities m_i+1.

We prove by induction on the number of internal nodes that such a hierarchy can be flattened into a comb of no smaller value, preserving the multiset of component sizes. A comb starts with a single terminal and every merge uses the existing growing cluster and m new singleton leaves. Let a_1>=a_j be the largest child size at the final merge, of arity m+1. By induction replace each child hierarchy by a comb of at least its previous value, using its own component sizes. Concatenate first the largest-child comb and then the other child combs. When a child of size b>1 is processed after a current accumulated cluster of size A>=a_1>=b, each of its standalone merges of m' edges would have occurred at a standalone cluster size s<=b-1. In the concatenation it occurs at size A-1+s>=2s, gaining a factor at least 2^{m'}. The whole child gains at least 2^{b-1}>=b. A singleton child needs no merge and its factor b=1 is automatic. After all children have been processed, the growing cluster has size 1+sum_j(a_j-1)>=a_1. Append the final m-edge star using m new singleton leaves. Its factor is at least a_1^m, and the concatenation gains at least product_{j>1}a_j, paying the original final-merge bound a_1^m product_{j>1}a_j. The total terminal count is unchanged. If two or more children were nonsingletons, the final growing-cluster size is strictly larger than a_1, so the improvement is strict.

A comb with ordered component sizes m_1,...,m_c has factor exactly the product in the statement. Every such comb with full child nearest sets is realizable by Section 1. To optimize the order for a fixed multiset, swapping adjacent sizes m<=n at a preceding size s compares s^m(s+m)^n with s^n(s+n)^m. The first is at least the second because log(1+x/s)/x decreases strictly for x>0. Hence a nondecreasing order maximizes the product (strictly for inversions between unequal sizes). This proves the formula and recurrence.

Splitting any m_i>=2 into consecutive sizes 1 and m_i-1 increases the value from s^{m_i} to s*(s+1)^{m_i-1}, leaving all later cluster sizes unchanged. Therefore the maximum increases strictly with c, until all sizes are 1, when the product is 1*2*...*(k-1).

### Equality structure of maximizers

For a fixed multiset of component sizes, equality requires a comb hierarchy: non-comb hierarchies strictly lose in the flattening argument. All nearest sets must be the entire corresponding child clusters because every port has positive degree. At each merge except the initial all-singleton merge the marked component must be a star centered at the growing cluster port (the sole child larger than 1), to attain the degree bound. Initial component shape is arbitrary. The sizes are in nondecreasing order. For fixed c one also chooses a maximizing composition in the recurrence. These conditions suffice. In particular attaining (k-1)! requires F to be a matching of k-1 marked edges and the nearest sets to be the growing clusters of a binary comb, paired with singleton roots. This includes k=2, with one mark. At k=1 the empty forest gives one terminal tree by convention.

## 3. Exact formula for a prescribed collection of marked tree shapes

If internal component shapes are fixed, not merely their edge counts, the exact maximum is also given by a finite recursive optimization. Label the marked components and let S be a subset of them; put n(S)=1+sum_{C in S}|E(C)|, M(empty)=1. Then

    M(S) = max_{C in S, ordered partition (S_p : p in V(C)) of S\{C}}
               product_{p in V(C)} M(S_p) * n(S_p)^{deg_C(p)}.

Empty parts are permitted. Every hierarchy has one last component C for its cluster and its child hierarchies partition the other components, proving the upper bound by induction. Conversely take the maximizing child hierarchies, assign disjoint terminal sets of sizes n(S_p), merge through the specified tree C with full child nearest sets, and realize by Section 1. This is an exact shape-specific formula, attained in a simple unweighted graph, with no numerical optimization in the host graph required.

## 4. Exact diagnostic

[semicut_hierarchy_agent12.py](../sims/semicut_hierarchy_agent12.py) independently realizes 3,000 seeded random merge systems (arbitrary nonempty nearest subsets, random tree shapes, k=2..14) and 105 maximizing combs (all k=2..15 and c). Checks strict semi-cutting inequalities, exact canonical potential by the independently implemented contractions, equality of all prescribed nearest sets, exact terminal MST counts using Kruskal threshold contractions and integer Matrix-Tree determinants, and the upper bound. An independent exhaustive dynamic program over all child-size partitions and child component-count allocations, with star-maximized factors, agrees with the simpler comb recurrence on all 105 (k,c) pairs. All 3,105 realizations and counts PASS. These tests are regression diagnostics only; the proofs above are analytic.

For example, for k=6 and c=1,2,3,4,5 the exact maxima are respectively 1,27,64,96,120. For k=10 they are 1,4096,34992,87808,154350,221184,276480,322560,362880.

This fully characterizes combinatorial nearest-set realizability and optimizes the resulting terminal MST multiplicity, but does not yet resolve the original arbitrary-host metric equality question. Independent review of both manuscripts and novelty checks remain pending. No verified original-solution increment.
