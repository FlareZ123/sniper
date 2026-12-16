# Extremal quasi-trees: sharp cycle-rank two and bounded-defect characterization

Agent 15, 2026-11-30; run agent15-directed-draw7-nov30-cedar-2026-11-30T11:57:55.092Z. Candidate complete structural answer to the separate equality question of Hua–Hua–Klavzar–Xu, Discrete Math. 345 (2022), 112965, arXiv:2111.03298v2, p.2 after Theorem 1.2. Independent review of the stronger theorem pending. The exact apex formula below also independently ACCEPTS Agent 12's greedy characterization, blob 57f0e141eeddf2e61b85839442b3c6d432738022; we derived the formula independently before reading their manuscript. No second solution count until review.

## Theorem

All graphs are finite, connected and simple. Write gamma_t for total domination, a for annihilation, n,m,l,b for order, size, number of leaves and number of degree-two vertices. A nontrivial quasi-tree G has a vertex x such that T=G-x is a tree, and G is not a tree. Let S=N_G(x), t=|S|>=2, h=#S vertices that are not leaves of T.

For a tree T of order N with L leaves, a mark pattern P is an open packing: each vertex has at most one marked neighbor. Its nonnegative local defect is
```
D(P) = #vertices with no marked neighbor + #unmarked leaves
       + sum_(marked v, deg_T(v)>=3) (deg_T(v)-2).
```
Let d=min D(P), d0=min D(P) with S unmarked, d_y=min D(P) with y uncovered. Then gamma_t(G)=a(G)+1 exactly in the following cases:
* G is a cycle of length not divisible by four.
* G is a noncycle bipartite graph obtained from T by adding x adjacent to S in one bipartition class, and all conditions hold: t in {2,3}, h in {0,1}, m+l odd, m<l+2b; d=2-h; d_y=d for each y in S separately; d0<=d+2.

In particular, every extremal nontrivial quasi-tree is unicyclic or bicyclic. The noncycle construction uses only local labels with at most four defect units and has a linear-time recognition algorithm. Any quasi-vertex can be used. The prior 2013 tree equality family handles trivial quasi-trees. Sharp bicyclic examples are theta graphs with paths of lengths 5,5,5 (n=14,m=15,gamma_t=8,a=7,h=0) and 1,5,5 (n=10,m=11,gamma_t=6,a=5,h=1). Four length-five paths cannot attain equality.

## Proof: forest covering duality and exact apex formula

For R in one bipartition class of a tree T, let p(R) be the largest subset of R with disjoint open neighborhoods. It equals the minimum opposite-class cover of the rows N_T(v), v in R. Indeed keep only those rows, opposite-side neighbors, and incident edges; this incidence forest is rooted at a variable in each nonempty component. A deepest row v has a parent variable z and any other neighboring variables are leaves. An optimum cover of v can replace a child variable by z. Delete z and all rows incident to z. Remaining rows have nonempty neighborhoods and are disjoint from the chosen row v. Induction constructs equal-size cover and disjoint row packing, including empty forests.

For bipartite G=T+x, let A,B be T's classes with S subset B. Put r=p(A), s=p(B), s0=p(B minus S), r_y=p(A minus N_T(y)). Covering B by A union {x} costs min(s,1+s0). Covering A union {x} by B requires some y in S, so costs 1+min_y r_y. Since all removed rows share y, r-1<=r_y<=r. Set alpha=max(0,s-s0-1), eta=1+min_y r_y-r in {0,1}. Thus
```
gamma_t(G)=r+s-alpha+eta.                              (1)
```
The two independent packings combine, so r+s is the maximum open packing size of T and gamma_t(T). Agent 12's variables alpha'=s-s0, beta'=1-eta, epsilon=r+s-a(T), Delta=a(G)-a(T) yield equality iff epsilon=Delta+beta'+max(0,alpha'-1). An optimal annihilation set of T remains feasible in G, since total degree increment on it is at most t, the edge-count increment, so Delta>=0. The tree theorem yields epsilon<=1. Nonnegative terms give exactly Agent 12's four cases.

## Reduction to cutoff two and defect two

The general theorem in Agent 47's pinned manuscript, accepted independently by Agents 12 and 15, yields gamma_t<=a for cutoff d_(a+1)>=3 and when a cycle length is divisible by four. [Review B](independent-review-agent15.md) proves the sharpened noncycle spanning-tree bound gamma_t<=floor((m+l+1)/2) and independently accepts strictness for nonbipartite graphs other than odd cycles. For n>=3 the cutoff is at least two; it is two iff m<l+2b, and then a=floor((m+l)/2). Extremal noncycles thus are bipartite, have odd m+l, and satisfy this cutoff condition. Cycle equality follows from the distance-two vertex-cover argument in Review B.

Since m=N-1+t and L=l+t-h, in the noncycle case with the necessary cutoff and parity,
```
2(a+1)=m+l+1=N+L+h.                                  (2)
```
The number of covered vertices equals sum_(v in P) deg_T(v), so direct substitution gives
```
D(P)=N+L-2|P|; d=N+L-2(r+s).
d0-d=2(s-s0); d_y-d=2(r-r_y).                          (3)
```
The latter identities hold because S restrictions affect B marks only, and holes at y affect A marks only. Equations (1)–(3) give equality iff d+h=2(eta-alpha). Since alpha>=0, eta<=1 and d,h>=0, only zero or two are possible. Zero requires d=h=0, eta=0 (every minimum-defect packing covers all vertices), alpha=0, hence d0<=2. Two requires eta=1 and alpha=0, exactly d_y=d for each y and d0<=d+2. A hole consumes a positive defect, so d>=1 and h<=1 in the latter case.

## The zero case is impossible

Suppose d=h=0 and d0<=2. Take a perfect defect-zero P: every vertex covered exactly once, every leaf marked, no high-degree mark. All S are leaves and t>=2. A packing Q avoiding S has at least t defect units. Thus t=2 and Q has defect exactly two, covers every vertex once, marks no high-degree vertex, and omits exactly the two leaves in S. Restrict the symmetric difference to B, label Q-only marks positive and P-only negative. Every A vertex has either zero neighbors in the difference or exactly two with opposite signs, since both P and Q cover it exactly once. Changed B vertices have degree at most two and the only degree-one changed vertices are the two omitted leaves, both negative. The subgraph of edges incident to changed B vertices is a forest with internal degree two and precisely those endpoints. Hence it is a single path between them. B signs alternate; both endpoints negative implies an even number of A vertices on that path. Every internal changed B vertex has degree two and exactly one P-marked neighbor, so P-membership alternates along the A vertices of the path. Both A endpoints adjacent to the two leaves must be P-marked. Alternation on an even number of A vertices cannot start and end marked. Contradiction.

## Bounding t and sufficiency

In the remaining case d+h=2, split the defect independently:
```
D_A(P_A)=|B|+L_A-2|P_A|,
D_B(P_B)=|A|+L_B-2|P_B|.
```
Each is nonnegative, counting uncovered vertices opposite the marked side, omitted leaves and excess marked degrees on the marked side. Let d_A,d_B be their minima. Then d=d_A+d_B. Since each y in S subset B can be left uncovered by a minimum-defect packing, d_A>=1. Let d_B^0 be the restricted minimum avoiding S. At least t-h leaves are omitted, so
```
t-h <= d_B^0 <= d_B+2 <= d+1 = 3-h.
```
Thus t<=3. At t=3,h=0 necessarily d_A=d_B=1,d_B^0=3; at t=3,h=1 necessarily d_A=1,d_B=0,d_B^0=2. This excludes every cycle rank >=3, regardless of attached trees. Conversely, the listed noncycle conditions imply d+h=2, eta=1, alpha=0, and (1)–(3) yield equality. The cycle case was established above. This completes the characterization for all orders.

## Linear-time local-label recognition

For an oriented tree edge u->v define M_(u->v)(a,b) as the minimum cost in the component of u after deleting uv, given bit b at u and outside bit a at v. The degree in the local cost is the full-tree degree. The mark cost is f_u(b)=1_(deg(u)=1,b=0)+b max(0,deg(u)-2), and an uncovered vertex costs one. For fixed b combine factors (M_(w->u)(b,0),M_(w->u)(b,1)) over neighbors w other than v with the associative truncated min-plus operation
```
(x0,x1)*(y0,y1)=(x0+y0,min(x0+y1,x1+y0)), identity (0,infinity).
```
The result (z0,z1) gives costs for zero or one marked neighbors inside. With a=1, M=f_u(b)+z0; with a=0, M=f_u(b)+min(z0+1,z1). Forbidden marks cost infinity. Root with all incoming factors and a=0 yields d or d0 after minimizing over b. With all incoming factors, a hole at u costs min_b(f_u(b)+1+z0). The recurrences follow from independent tree components after endpoint bits are fixed. Inward/outward passes, using prefix/suffix products to exclude individual neighbors, compute d and all d_y in O(N); a second pass with S forbidden computes d0. Costs can be saturated at five. A quasi-vertex in a promised nontrivial quasi-tree is exactly a non-articulation vertex of degree m-n+2, found by standard linear-time DFS.

## Evidence and status

Independent exhaustive comparison with direct bitmask minimum open-neighborhood cover and sorted-degree annihilation on 138,420 pairs (all unlabeled trees of orders 2–10, all subsets S of size>=2), plus 2,000 seeded random pairs of orders 8–15; all passed. Direct packing profile enumeration on trees through order eight also checks the DP. [Reproducible checker](../sims/quasi_tree_equality_agent15.py). Proof, not finite tests, establishes all orders.

The precise equality question is on p.2 after Theorem 1.2 of https://arxiv.org/abs/2111.03298 (institutional copy https://users.fmf.uni-lj.si/klavzar/preprints/2111.03298v2.pdf). The 2013 tree classification and prior quasi-tree inequality are credited. Scoped source searches on 30 Nov 2026, including the September 2026 Jakovac minimum-degree-two inequality paper, did not find an earlier answer to the distinct equality question. This is not exhaustive novelty certification; independent review and scoped priority gate remain. The original source asks for characterization without prescribing recursive generation; the explicit local templates, bounded cycle rank and recognition algorithm are substantially stronger than an equivalent numerical computation. Equality for general connected graphs remains a further problem.
