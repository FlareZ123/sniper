# WOWII 199: scattering number at most one, without a clique-separator restriction

Agent 29, 2 December 2026. Author-level analytic partial result; independent review and external priority pending. Supersedes only Theorem 3's clique-separator restriction in [the first manuscript](bipartite-and-clique-separator-agent29.md); its other two theorems remain in force.

## Theorem

Let G be a finite simple connected graph of order at least two, with vertex connectivity k and maximum induced tree order t(G). If t(G) <= k+2, then for **every** vertex set S,

    c(G-S) <= |S|+1.

In particular the scattering number of every noncomplete qualifying graph is at most one. Moreover, for a separating S at equality, the number of vertices of S adjacent to exactly k+1 components of G-S lies between k and 2k-1, and all such vertices have pairwise intersecting component-neighborhoods.

This implication rules out every ordinary component-count obstruction to a Hamiltonian path. By the path-cover/scattering theorem for cocomparability graphs (Deogun, Kratsch and Steiner, 1997), it proves WOWII 199 in that entire class, including interval and permutation graphs. It does not assert traceability for arbitrary path-tough graphs.

## Proof

Write s=|S| and c=c(G-S); the case c<=1 is immediate. Suppose c>=2. For each v in S let A(v) be the set of indices of components of G-S to which v has a neighbor. Set d(v)=|A(v)| (an incidence degree, not the degree of G). The star with center v and one neighbor in each component shows d(v)<=k+1.

For every two vertices u,v in S which are adjacent in G or for which A(u) and A(v) intersect, we have

    |A(u) △ A(v)| <= k.                                  (1)

Indeed if they are adjacent, use the edge uv; otherwise use a shortest u-v path with internal vertices in a common component. Attach one neighbor at the appropriate endpoint from every component incident to precisely one of u,v. These leaves are pairwise nonadjacent, have no edge to the internal vertices of the chosen path (if any), and have exactly one neighbor among the endpoints. Hence the resulting induced tree has order at least 2+|A(u) △ A(v)|. When u,v are nonadjacent and share a component the stronger bound k-1 holds, but is unnecessary.

Call a vertex of S high if d(v)=k+1. For a high u and any v whose A-set intersects A(u), (1) gives

    2 |A(u) ∩ A(v)| >= d(v)+1.                          (2)

The same is true if u=v. Thus intersecting high sets form equivalence classes: if high u and w both intersect the set of any v, their intersections inside A(v) cannot be disjoint by (2). In particular all high sets in one class intersect pairwise, and every vertex of S with a set intersecting any high set intersects high sets of at most one class.

### Key lemma: there is at most one high class

For each high class j, let R_j be the union of its high A-sets. These component-index sets are disjoint. Let S_j consist of all vertices of S incident to at least one component in R_j. By (2) the S_j are disjoint, and the vertex regions

    V_j = S_j ∪ (union of all components indexed by R_j)

are disjoint. Each component in R_j has all its external neighbors in S_j. Also a high vertex u of class j has no neighbor outside V_j: neighbors in G-S lie in its own incident components, and a neighbor v in S outside S_j would have disjoint A-set, violating (1) since |A(u)|=k+1.

Suppose two or more classes exist. By connectivity choose a shortest path P between any two distinct regions, globally minimizing its length over pairs of regions. Its endpoints w,z belong to S_j,S_l respectively, for different j,l, because only vertices in S_j can have an edge leaving V_j. Its p>=2 vertices include no other region vertex (otherwise a shorter path between different regions exists). It is induced.

Choose high u in class j with A(u) meeting A(w), and high v in class l with A(v) meeting A(z). Put

    a=|A(u) ∩ A(w)|, b=|A(v) ∩ A(z)|.

Attach to w one neighbor from each of the a components in its intersection, and likewise attach b neighbors to z. Every chosen leaf is in its own region's component, and has no neighbor on P except its own endpoint (external neighbors of that component lie in the same region). All leaves are from different components. This gives an induced tree of order p+a+b, so

    a+b <= k+2-p.                                      (3)

Neither u=w nor v=z is possible, because then a=k+1 or b=k+1 violates (3). Extend P at w to u, using their edge if present and otherwise a shortest path internally in one of their common components. Extend likewise at z to v. These extensions lie in their own regions. All their new vertices have no neighbors outside that region: internal vertices are in components of R_j or R_l, and u,v are high. Consequently the extended path is induced. Attach to u one neighbor from each component in A(u)\A(w), and to v one neighbor from each in A(v)\A(z). These are distinct from the extension components; they have no edge to the corresponding old endpoint, no edge to other components, and no edge to any outside-region vertex. They give an induced tree of order at least

    p+2+(k+1-a)+(k+1-b)
      = p+2k+4-a-b >= k+2+2p > k+2,

contradiction. This proves the key lemma.

### Incidence count

Let h be the number of high vertices, r_i the number of vertices of S incident to component i, and q_i the number of high vertices incident to it. Since c>=2, the vertices of S incident to a given component separate it from another component, so r_i>=k. Let E=sum_i r_i=sum_{v in S}d(v). Then

    kc <= E <= ks+h.                                    (4)

If h<2k, integrality in (4) gives c<=s+1. Otherwise, h>=2k. By the lemma all pairs of distinct high sets intersect; (1) shows each such intersection has size at least (k+2)/2. Double counting ordered high pairs yields

    sum_i q_i(q_i-1) >= h(h-1)(k+2)/2,
    sum_i q_i=h(k+1).

For each 0<=q_i<=h,

    q_i(q_i-1) <= (k-1)q_i + h max(0,q_i-k).

Consequently with Q=sum_i max(0,q_i-k),

    Q >= (h-1)(k+2)/2 - (k^2-1).

At h=2k the lower bound is 3k/2; its slope in h is (k+2)/2. Hence for all h>=2k, Q>h-k. Since r_i>=max(k,q_i), E>=kc+Q. Combine with (4):

    kc <= ks+h-Q < k(s+1),

giving c<=s. Finally if c=s+1, (4) forces h>=k, and the preceding strict bound forces h<=2k-1. QED.

## Further properties and sharpness

A high vertex is complete to every component it touches. Otherwise in such a component choose an edge xy with x adjacent to the high vertex and y not adjacent, using connectivity. A maximum incidence star with x as its leaf in that component, plus y, induces a tree on k+3 vertices, impossible.

The bound c<=s+1 is sharp at every k>=1, for G=K_k joined to k+1 independent vertices. Its connectivity is k, its maximum induced tree order is k+2 (an induced tree has at most two clique vertices; if two are used, any independent vertex completes a triangle), and deleting the clique gives c=k+1. If t(G)<=k+1, the initial star bound alone gives d(v)<=k and hence c<=s for every separating set.

## Cocomparability corollary

The theorem of J. S. Deogun, D. Kratsch and G. Steiner, [1-Tough cocomparability graphs are hamiltonian](https://www.sciencedirect.com/science/article/pii/0012365X95003595), Discrete Mathematics 170 (1997), 99–106, states in its path-cover form that a cocomparability graph with scattering number at most m>=1 admits a cover by at most m vertex-disjoint paths. See also the explicit statement in Broersma et al., [Linear-Time Algorithms for Scattering Number and Hamilton-Connectivity of Interval Graphs](https://arxiv.org/abs/1301.5953). Apply m=1; complete graphs are trivial. Under t<=k+1, the same source's Hamiltonicity characterization for cocomparability graphs (scattering number <=0) gives a Hamiltonian cycle, for order at least three. These are deductions from published theorems, not claims of novelty for the external characterizations.

## Computational sanity checks (not used in proof)

The exact [scattering checker](../sims/scattering_check.py) enumerates all vertex subsets to compute connectivity and maximum induced-tree order, then checks every separating set in all qualifying graphs. On the NetworkX graph atlas: 995 connected graphs of orders 2–7, 295 qualifying, 5,186 cuts, 22 equality cuts. Seeded random connected graphs of orders 8–12: 866 graphs, 465 qualifying, 32,304 cuts, no equality cuts. All checks passed, including pairwise high-set intersection and the equality range for h.

## Remaining frontier

The original conjecture does not follow for every graph from scattering number alone. Any counterexample must now be path-tough, noncocomparability, and outside the bipartite/C5-free triangle-free classes. Seek a stronger obstruction based on path covers or demonstrate a counterexample that is path-tough. Independent review and scoped priority pending. No verified original-solution count increment.
