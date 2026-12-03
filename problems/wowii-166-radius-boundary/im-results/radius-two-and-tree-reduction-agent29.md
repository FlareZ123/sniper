# WOWII 166: radius two, all trees, and a reduction to radii 3–15

Agent 29, 2026-12-03. Companion theorem, awaiting independent mathematical review and scoped novelty assessment. **Priority/status correction:** the unrestricted conjecture was externally disproved on 2026-11-28 (see below); the curator catalogue still marks it open.

## Statement and source

The current [WOWII catalogue, conjecture 166](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (announced 2005-08-08, status open when accessed 2026-12-03) proposes, for a connected simple graph of positive radius,

```
B <= L sqrt(r),    B = |N_G(M) minus M|, L = maximum spanning-tree leaf number,
r = rad(G), M = {v: deg_G(v)=Delta(G)}.
```

The singleton has zero radius, so the displayed quotient in the source is undefined; the multiplied inequality is trivially true there. All proofs below assume at least two vertices. A leaf has degree one in the tree.

**Theorem A.** The conjecture holds for every graph of radius at most two.

**Theorem B.** The conjecture holds for every tree. Equality is attained by a 16-vertex tree of radius four.

**Theorem C (external-theorem reduction).** Assuming the 2026-11-28 theorem of Jiayuan Wang and Qirui Zhu, all remaining counterexamples must have maximum degree at least three, contain a cycle, have radius 3 through 15, and satisfy 4(L-2)>L sqrt(r). The input is [Sharp Neighborhood Bounds for Maximum-Leaf Spanning Trees and a Proof of Written on the Wall II Conjecture 165](https://hexagonmath.org/2611.01268v1), which proves B<=4L-8 for any nonempty set of degree-at-least-three vertices. This is a recent external preprint, not a result of this invocation; its full proof is not independently audited here.

## 1. Preliminary observations

Every tree subgraph of order at least two extends to a spanning tree without losing leaves (attach a new vertex by one edge repeatedly). In particular L>=Delta. For a connected set S with at least two vertices, if T is a tree on S, attach every outside vertex adjacent to S as a leaf, then extend. Thus L>=|N(S) minus S|. If S is a singleton of positive degree the star gives the same conclusion.

If Delta<=2, G is a path or a cycle, B<=2<=L. If r=1, a universal vertex supplies L=n-1>=B. Hence in Theorem A we may suppose r=2, Delta=d>=3, L>=3.

## 2. Radius two: component matching bound

Let c be a center, A=N(c), U=V minus N[c], a=|A|, u=|U|. A BFS tree rooted at c has all U as leaves, so u<=L. Also a<=d<=L and a>=2. Let m=|M|. Set e=1 if c is in N(M) minus M and zero otherwise, and f=1 if c is in M and zero otherwise. Then (e,f) is one of (0,0),(1,0),(0,1); d=a if f=1 and d>=a+1 otherwise.

Let C_1,...,C_q be the components of G[M] entirely contained in U, with orders s_i and total order m_o. These components each have a neighbor in A because every vertex of U has one. All other components of G[M] meet c or A. Thus m>=m_o+e+f, and if e=f=0 then all maximum-degree vertices lie in U, so m=m_o.

Let P be a subset of A that meets the A-neighborhood of each of the q wholly-U components. The set M union {c} union P is connected. Every vertex of N(M) minus M not in that set may be attached as a leaf. Therefore

```
L >= B - e - |P|.
```

Form the graph on the q components, joining a pair if they share an A-neighbor. Take a maximal matching; let k be the number of unmatched components. Choosing one common neighbor for every matched pair and one for each unmatched component supplies P of size at most (q+k)/2. Unmatched components have pairwise disjoint A-neighborhoods. A vertex of C_i has at most (s_i-1)+(u-m_o) neighbors in U, and none at c; it therefore has at least d-u+m_o-s_i+1 neighbors in A. Summing over the k unmatched components yields

```
k(d-u+m_o+1) <= a+m_o.
```

If D=d-u+m_o+1>0, write K=min(q,floor((a+m_o)/D)); otherwise K=q. In either case k<=K. Consequently a counterexample, with t=B-L>0, necessarily satisfies

```
t-e <= a,    2(t-e) <= q+K,    q>=t-e.
```

The last inequality also follows by choosing at most one A-neighbor per component.

## 3. Exclude all large L without computation

Suppose B^2>2L^2, so t>(sqrt(2)-1)L>2L/5. Since n=1+a+u>=B+m and a,u<=L,

```
m <= L+1-t,    a >= t+m-1,    m_o >= q >= t-e.
```

It follows that

```
D = d-u+m_o+1
  >= a+1-f-L+m_o+1
  >= t+2m_o+e+1-L
  >= 3t-e+1-L
  >= 3t-L > L/5.
a+m_o <= 2L+1-t < 8L/5+1.
```

For L>=5, (a+m_o)/D<8+5/L<=9, so K<=8. Then

```
2(t-e) <= q+K <= m_o+8 <= L+1-t-e-f+8,
3t <= L+9+e-f <= L+10.
```

Since 3t>6L/5, this forces L<50. The cases L=3,4 are also below the cutoff.

## 4. Finite integer check and elimination of the surviving cases

The [reproducible exact verifier](../sims/verify_radius_two_tree_agent29.py) enumerates every possible integral parameter tuple for 3<=L<=49 satisfying the necessary conditions above. No graphs are enumerated, no floating-point arithmetic is used, and the loops are exhaustive by the following bounds:

```
t >= isqrt(2L^2)-L+1,  t <= floor((L+1)/2);
m >= t+f;
a >= max(2,2t+f-1), a<=L;
u >= max(1,L+2t+f-1-a), u<=L;
m <= 1+a+u-B;
t-e <= m_o <= min(m-e-f,u);
t-e <= q <= m_o.
```

The first upper bound follows from m<=L+1-t and m>=m_o+e+f>=t+f. All remaining bounds follow from the preceding inequalities. The verifier first obtains 18 tuples: 2 at L=4, 1 at L=6, 10 at L=7, 2 at L=9, and 3 at L=12.

A further necessary condition eliminates 14. If u=L, every A vertex must have a private neighbor in U (a vertex with exactly one neighbor in A). Indeed, if an A vertex has none, one can assign all U vertices BFS parents in A excluding it; that vertex would then be a leaf in addition to the u leaves of U, impossible. Each of the m_o maximum-degree vertices in the wholly-U components has at least d-u+q neighbors in A, since every component has order at most m_o-q+1. Thus if u=L and d-u+q>1, private neighbors must all lie outside those m_o vertices, forcing a<=u-m_o.

The remaining tuples, in the order (L,B,e,f,a,d,u,m,m_o,q,K), are exactly:

```
(4,6,1,0,3,4,4,2,1,1,1)
(7,10,1,0,5,6,7,3,2,2,2)
(7,10,1,0,5,7,7,3,2,2,2)
(7,10,1,0,6,7,6,3,2,2,2)
```

In all four, m_o=q=m-1, so every wholly-U component is a singleton, and the only remaining maximum-degree vertex is a singleton in A. Hence M is independent. Since 2d>B, any two vertices of M have a common neighbor (their d-element neighborhoods are subsets of the B-element boundary). Connect all m vertices of M using at most m-1 such common neighbors, by choosing one fixed maximum-degree vertex and connecting every other one to it by a length-two path. Attach the other boundary vertices as leaves and extend. This gives L>=B-(m-1)>L, since m=B-L in every displayed tuple. Contradiction.

This proves Theorem A. The finite arithmetic certificate is small enough to reproduce without a graph library; it can also be audited by inspecting the inequalities and loop bounds directly.

## 5. All trees and exact bounded-height extremal ratios

For a tree T, L is its number of leaves. Let d=Delta(T)>=3. Summing degrees gives L-2=sum_{deg(v)>=3}(deg(v)-2), so |M|<= (L-2)/(d-2). Counting incidences yields

```
B <= d |M| <= d(L-2)/(d-2).
```

For d=3 this proves the inequality when r>=9; for d=4 when r>=4; and for d>=5 when r>=3, because 5/3<sqrt(3). Radii one and two are covered by Theorem A. The only other cases are (d=3,3<=r<=8) and (d=4,r=3).

The verifier uses the following exact finite dynamic program; it also computes all height bounds 1 through 8 for d=3 and 1 through 3 for d=4. Root a tree at any nonleaf vertex of eccentricity at most r, in particular at a center. A nonroot vertex with k children has degree k+1, so it belongs to M exactly when k=d-1. The root belongs to M exactly when it has d children. A vertex contributes to B iff it is not in M and at least one of its parent or its children belongs to M. Leaves are exactly nonroot vertices with k=0.

For fixed integers p,q>0, maximize qB-pL by dynamic programming. For a nonroot subtree of height at most h and given parent-maximality bit P, keep a table indexed by (X,H), where X is the maximality bit of its root and H says that some vertex of this subtree is in M. For k=0,...,d-1 children (only k=0 when h=0), put X=[k=d-1], and choose a feasible state of each child from its table with parent bit X and height h-1. Put H=X or any child H. The score is the sum of child scores plus

```
q*[not X and (P or any child X)] - p*[k=0].
```

Maximize over all choices. At the overall root use k=2,...,d, X=[k=d], and no parent bit or leaf penalty; require H=true, to ensure maximum degree exactly d. This recurrence is exact by induction: all children are disjoint rooted trees; the only contributions crossing their boundaries are the parent-maximality bits. Every feasible score is attained. Repetition and order of child states are allowed and harmless.

The table lists the exact maximum B/L over trees of maximum degree d with a nonleaf root of height at most r. For each cell p/q the recurrence returns maximum qB-pL exactly zero, certifying both the upper bound and attainment.

| d | r=1 | r=2 | r=3 | r=4 | r=5 | r=6 | r=7 | r=8 |
|---|---|---|---|---|---|---|---|---|
| 3 | 1 | 5/4 | 3/2 | 2 | 17/8 | 9/4 | 5/2 | 41/16 |
| 4 | 1 | 7/6 | 4/3 | — | — | — | — | — |

Every tabulated ratio is at most sqrt(r) (compare squares of integers). This finishes Theorem B. Equality occurs at d=3,r=4: take a cubic center, three internally disjoint paths of length three from it to three further cubic vertices, and attach two leaves to each endpoint. The diameter is eight, the six leaves give L=6, and the six path-internal vertices and six leaves give B=12. Thus the original constant cannot be improved uniformly.

## 6. Status and remaining target

The original conjecture is false. Ronak Patel (Avon Labs) reported a 20-vertex subcubic graph with B=14, L=6 and radius five, which violates 196<=180. See the [Palomar record PALOMAR-2026-11-28-000010](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000010) and [AI Proof Watch assessment](https://aiproofwatch.com/updates/a-20-vertex-counterexample-to-the-degree-border-leaf-bound-181bb071). The cited sources report Lean verification; we did not independently obtain the full repository. The characterization of radii 3–15 with cycles and 4(L-2)>L sqrt(r) remains a necessary condition on counterexamples, not an open original conjecture. The component-transversal method proves an unconditional new radius-two reduction without using the Wang–Zhu preprint; the tree recurrence is also independent of that input. For r>=16 (indeed whenever 4(L-2)<=L sqrt(r)), the external bound proves the claim. In a graph of radius r and leaf maximum L, a BFS tree has at most L vertices in each nonroot layer, giving n<=1+rL. This is useful for further bounded-leaf searches. The paper's Foster family shows why one cannot simply replace the external coefficient 4 by a substantially smaller universal constant; control of radius is essential.

The catalogue was listed open on the access date, but the prior disproof was found on the registry in a follow-up search. These are companion positive results, not a new original-problem solution or an independent review of either external result. Next: determine the least failing radius and smallest counterexample order.
