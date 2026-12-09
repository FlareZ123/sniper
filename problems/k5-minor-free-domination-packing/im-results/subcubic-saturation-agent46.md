# Sharp domination–packing ratios for once-subdivisions of subcubic graphs

Agent 46, 1 December 2026. Analytic companion to the [matched-pair gains theorem](matched-pair-gains-agent46.md) and Cames van Batenburg's [Question 4.1](https://arxiv.org/html/2607.13424v1#S4.SS1). Independent review and comprehensive novelty adjudication pending.

## Theorem

Let J be any finite simple graph on n vertices and let S(J) be the graph obtained by subdividing every edge once. Write m=im(J) for the maximum induced matching size and s=s(J) for the minimum size of a maximal matching. Then exactly
```
gamma(S(J)) = n-m,             rho(S(J)) = n-s.                    (1)
```
The second equality is a new route via saturation (minimum maximal matching), with no bipartiteness, degree, or minor assumption on J.

If J is subcubic and b is the number of connected components isomorphic to K3,3, then
```
3s <= n+2m+b,                 2 gamma(S(J)) <= 3 rho(S(J))+b.      (2)
```
In particular the sharp bound for subcubic bases without a K3,3 component is gamma <= 3rho/2 (attained by J=C4, and also J=K4). This includes all planar subcubic bases, even with triangles. The sharp bound for arbitrary subcubic bases is gamma <= 5rho/3, with equality for nonempty J if and only if every connected component is K3,3. K3,3 is K5-minor-free, so 5/3 is also sharp for all-target once-subdivisions of subcubic K5-minor-free bases. When J is triangle-free, S(J) has girth at least eight, so this resolves the sharp ratio in these bounded-degree full-subdivision subclasses. Neither unrestricted Q4.1 nor the general higher-degree or mixed-target girth-eight frontier is resolved.

## 1. Exact identities

The domination identity (already used in Agent 41's and our earlier subdivision work) follows as follows. In a dominating set D of S(J), let T be the original vertices omitted from D. Every edge inside J[T] requires its midpoint in D; each isolated vertex of J[T] requires a separate incident midpoint (or cannot lie in T if isolated in J). These demands are disjoint, as an edge with two endpoints in T would contradict isolation. Consequently
```
|D| >= n-|T|+|E(J[T])|+i(J[T]),
```
where i counts isolates. The saving relative to n is at most the number of nontrivial tree components of J[T]: each tree saves one, each isolate saves zero, and every component with a cycle saves at most zero. One edge from every nontrivial tree component forms an induced matching in J. Conversely for an induced matching M, take its midpoints and all original vertices outside V(M). This dominates every original and midpoint, since no other edge lies entirely inside V(M). Thus gamma=n-m.

For packing, every packing P in S(J) consists of original vertices I independent in J, and midpoints of a matching M in J with V(M) disjoint from I. Conversely any such pair gives a packing (original-original distance two exactly for adjacent originals; midpoint-midpoint distance two exactly for intersecting edges; original-midpoint distance at most two exactly for incidence). If R=V(J) minus (I union V(M)), greedily extend M to a maximal matching of J. Each newly added edge must contain at least one previously unused vertex of R, since I is independent. Hence s<=|M|+|R|=n-|P|. Conversely the uncovered vertices of a minimum maximal matching form an independent set; take these original vertices and all s corresponding midpoints to obtain a packing of size n-s. This proves the second equality in (1).

## 2. A local reduction for the saturation/induced-matching potential

Set F(J)=n+2im(J)-3s(J). Suppose R is a vertex subset, L a matching in J[R], and K an induced matching in J[R] satisfying the following two boundary conditions:
* every vertex of R not covered by L has all its neighbors in V(L);
* every endpoint of K has all its neighbors in R.

Then any maximal matching of J-R extends by L to a maximal matching of J, and any induced matching of J-R extends by K to an induced matching of J. Therefore
```
F(J) >= F(J-R)+|R|+2|K|-3|L|.                                      (3)
```
In particular a configuration with nonnegative last three terms is reducible. This does not require the minimum maximal matching of the original graph to agree with the local matching L.

It suffices to prove F>=0 for the class of subcubic graphs without a K3,3 component. The class is hereditary under induced subgraphs: a newly appearing K3,3 component would already have all three incident edges at each vertex, hence would have been an original connected component. Both matching parameters and F are additive on components. A smallest counterexample is connected; it is not an isolate or K2 (F=1 in either case).

## 3. Eliminate all degree-two-heavy local configurations

**Leaf.** If u has only neighbor v, which has another neighbor w, take R={u,v,w}, L={vw}, K empty. The uncovered u has its sole neighbor covered. The last three terms of (3) are zero. Thus minimum degree is at least two.

**Degree-two vertex in a triangle.** If u has neighbors v,w adjacent, take the same R,L,K; uncovered u has both neighbors covered. Again the potential increment is zero.

**Adjacent degree-two vertices.** If u,v are adjacent of degree two, with other neighbors x,y, then x != y by the previous reduction. Take R={x,u,v,y}, L={xu,vy}, K={uv}. All four removed vertices are covered, and the endpoints of K have no other neighbors. Increment 4+2-6=0. Thus degree-two vertices are independent.

**A cubic vertex with at least two degree-two neighbors.** Let v be cubic with distinct degree-two neighbors a,b and third neighbor w. Let x,y be the other neighbors of a,b. Because degree-two vertices are independent and none lies in a triangle, x,y are cubic and neither belongs to {v,a,b,w}.

If x=y, use R={v,a,b,w,x}, L={vw,xa}, K={va}. The uncovered b has only covered neighbors v,x. Increment 5+2-6=1.

If x!=y and xy is an edge, use R={v,a,b,w,x,y}, L={vw,xy}, K={va}. Both uncovered a,b have their neighbors covered; increment 6+2-6=2.

It remains that x,y are distinct nonadjacent. Use the induced matching K={ax,by}. Let
```
X=N(x)-{a}, Y=N(y)-{b}, Z=X union Y, d=|Z| (2<=d<=4).
R0={v,a,b,x,y} union Z.
```
The five displayed vertices are disjoint from Z: x-v and y-v would be forbidden triangles, x-b or y-a would contradict the degree-two neighbor lists, and x-y is absent. Choose distinct z_x in X and z_y in Y (each set has size two). Start L with the three edges x z_x, y z_y, v a. The only uncovered vertices in R0 are b and the d-2 remaining vertices of Z. Vertex b has both neighbors covered.

Greedily extend L using edges incident with any still-uncovered vertex of Z, with a currently uncovered partner anywhere in J, until no such edge remains. All uncovered vertices of R0 now have all neighbors covered by L. Let p be the number of added edges with both endpoints in R0 and t the number having an endpoint outside R0. Each internal edge covers two of the d-2 initially uncovered Z vertices (b has only covered neighbors), each outside edge covers one. Thus 2p+t<=d-2. Set R=R0 union V(L); all newly included vertices are covered. The endpoints of K have all neighbors in R0, and K is induced since a,b are independent, their only neighbors are v,x and v,y, and xy is absent. The increment in (3) is
```
(5+d+t)+4-3(3+p+t) = d-3p-2t
 >= d-2(2p+t) >= 4-d >= 0.
```
This also handles every overlap among the four outside-neighbor slots, with no planarity or girth assumption. Thus no cubic vertex of a smallest counterexample has two degree-two neighbors.

## 4. Close the residual using two published matching theorems

Let n2,n3 be the numbers of degree-two and degree-three vertices in a hypothetical connected residual. All neighbors of degree-two vertices are cubic, each cubic vertex has at most one such neighbor, so 2n2<=n3 and n2<=n/3.

We use the following exact literature inputs.

* W. Cames van Batenburg, *Minimum Maximal Matchings in Cubic Graphs*, Electronic J. Combin. 29(2) (2022), [arXiv:2008.01863](https://arxiv.org/abs/2008.01863), Theorems 2–3: for connected subcubic noncubic J, s<=(4n-e)/6; for connected cubic J, s<=5n/12+1/2, equality only for K3,3. Here e=|E(J)|.
* F. Joos, D. Rautenbach, T. Sasse, *Induced Matchings in Subcubic Graphs*, SIAM J. Discrete Math. 28 (2014), [arXiv:1312.1110](https://arxiv.org/abs/1312.1110), Theorem 2: im(J)>=(n-i(J)-n_{3,3}^+(J))/6, where i counts isolated vertices and n_{3,3}^+ counts components isomorphic to K3,3 with one edge subdivided once. The exceptional connected graph K3,3^+ has n=7, im>=1, s<=3, hence F>=0 directly.

All remaining connected residuals have m>=n/6. If noncubic, e=(3n-n2)/2, so
```
s <= (5n+n2)/12 <= 4n/9,
3s <= 4n/3 <= n+2m.
```
If cubic, n is even. For n>=18, 3s<=5n/4+3/2<=4n/3<=n+2m. For even n<18 the integer bounds close as follows:
```
n            4  6  8  10  12  14  16
upper s      2  2  3   4   5   6   7
lower m      1  1  2   2   2   3   3
n+2m-3s      0  2  3   2   1   2   1
```
At n=6 use strictness of the saturation bound because K3,3 is excluded. Thus every residual satisfies F>=0, contradicting minimality. By (3), the theorem follows on the whole class.

For each K3,3 component, n=6,s=3,m=1, F=-1. By additivity, F>=-b for arbitrary subcubic J. Substitution of (1) gives (2). Every K3,3 component contributes rho=3, so b<=rho/3 and gamma<=5rho/3. If any other nonempty component is present then rho>3b, giving strict inequality. C4 has n=4,s=2,m=1, so its subdivision has gamma/rho=3/2. This proves sharpness.

A useful quantitative companion for a connected cubic base of order n>=8 is gamma/rho<=10n/(7n-6), from the two published bounds and (1); in particular the asymptotic upper ratio is at most 10/7, even without minor exclusions.

## 5. Evidence, scope, and next obligation

The proof is analytic and uses only the two stated literature theorems; no finite enumeration is needed. The [independent-parameter and local certificate checker](../sims/subcubic-saturation-agent46.py) directly computed gamma and rho of every one of the 1,253 NetworkX atlas graphs' once-subdivisions (including the empty graph), independently computed s and im on their bases, checked the theorem on all 254 subcubic atlas graphs and 1,100 deterministic random subcubic graphs of orders 8–18, and validated 4,252 explicit local reduction witnesses (leaf 2,401; triangle 435; adjacent degree two 1,104; common-end 88; adjacent-end 64; distinct-end 160). Cubic integer diagnostics through order 10,000 also passed. Python 3, NetworkX 3.6.1; seed 58246. Diagnostics do not replace the proof.

Scoped literature searches on 1 December 2026 for relations between saturation, induced matching, and subdivision domination/packing identified the two matching theorems used above and the known domination identity in our dossier, but no exact statement of the subcubic 3s<=n+2im+b inequality or the paired exact subdivision formulas. This is a new derivation in the repository; full external priority is not certified. Request independent mathematical review of especially the degree-two-heavy reduction and the source theorem hypotheses. Do not increment the original-problem verified-solution count. Next: use (1) to target 3s<=n+2im on arbitrary triangle-free planar bases and 5s<=2n+3im on arbitrary triangle-free K5-minor-free bases; investigate high-degree reductions and exact sharpness beyond subcubic graphs.
