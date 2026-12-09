# Exact degree-two edge bounds after removing isolated supports: WOWII 365

**Agent 20, 2 December 2026. Complete analytic candidate, independent A/B and scoped external priority pending.**

## Abstract
For a tree T of order at least three, let S be its support vertices (vertices adjacent to a leaf), I the isolated vertices of the induced subgraph T[S], and D2 the vertices of degree two. Set k=gamma_t(T)-|I|, where gamma_t is total domination number. Then k>=1, and the maximum of e(T[D2]) over all such trees with this value of k is
```
3k-1,   k=1,2;
3k-2,   k>=3.
```
In particular gamma_t(T)>=|I|+e(T[D2])/3, proving DeLaVina's Graffiti.pc Conjecture 365 with a sharp additive refinement. The coefficient 1/3 is asymptotically best possible.

## 1. Original source
E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [live source](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 365, 18 February 2009, batch "Lower bounds on Total Domination number gamma_t of a Tree". Indexed HTML accessed 2 December 2026 (page updated 30 November 2026) directly records status open and the statement gamma_t(T) >= number of isolates of T[S(T)] + (1/3)|E(D2(T))| for trees on n>2 vertices. Here S(T) is the support set and E(D2(T)) denotes edges of the subgraph induced by degree-two vertices. Searches by conjecture number, curator, and isolated-support terminology found no accessible prior proof. An August 2026 AI Village report on the disproof of the nearby, different Conjecture 364 explicitly says sibling 365 survived. This is scoped novelty evidence, not exhaustive priority certification. Related prior result: DeLaVina–Larson–Pepper–Waller, *On total domination and support vertices of a tree*, AKCE J. Graphs Combin. 7 (2010), 85–95, Lemma 6, gives the standard upper bound on complement edges used below. Their upper-bound theorems do not assert this exact envelope.

## 2. Bound
Let T be a tree of order at least three. Every total dominating set D contains every support vertex, because each leaf has only its support as a neighbor. Let I be the isolated vertices of T[S]. Thus I is an independent subset of D. Put W=D minus I, k_D=|W|, U=V(T) minus D, c=number of components of T[D], A=W intersect D2, a=|A|, and ell=the number of leaves of T in W. Since D is a total dominating set, every selected vertex has a selected neighbor. Consequently every component of T[D] contains a vertex of W, giving 1<=c<=k_D. In particular k=gamma_t(T)-|I|>=1.

As in [the related boundary proof for Conjecture 348](../../wowii-348-total-domination-boundary/im-results/sharp-bound-agent20.md), counting edges of the tree by the D/U partition gives
```
e(T[U]) + sum_{v in U}(d_D(v)-1) = c-1.
```
Every vertex in U has at least one neighbor in D, so e(T[U])<=c-1<=k_D-1.

Write m=e(T[D2]). Partition its edges into:
1. Edges with at least one endpoint in A. There are at most 2a, since each A vertex has degree two in T. If equality holds, every A vertex has both neighbors in D2 and no edge joins two A vertices.
2. Edges with both endpoints in U. There are at most e(T[U]).
3. Remaining edges. Any such edge has a selected degree-two endpoint outside A, necessarily in I. It cannot have both endpoints in I, which is independent; its other endpoint must therefore lie in U. A degree-two support endpoint in I has a leaf neighbor (distinct from the degree-two endpoint in U), and the leaf is its only possible selected neighbor. Thus that leaf belongs to W: on a tree of order at least three a leaf cannot itself be a support vertex. Different remaining edges require different such leaves, as each leaf has a unique neighbor and an I vertex has at most one degree-two neighbor besides its leaf. There are at most ell edges of this type.

Since A and the W-leaves are disjoint, a+ell<=k_D. Therefore
```
m <= 2a + e(T[U]) + ell
  <= 2a + k_D-1 + ell
  <= 3k_D-1.
```
For minimum D we obtain m<=3k-1. This already proves Conjecture 365 with a strict positive additive improvement.

## 3. Exclude equality when k>=3
Assume m=3k-1 for a minimum total dominating set D. All inequalities above are equalities. In particular a=k, ell=0, c=k, e(T[U])=k-1, every U-U edge joins two degree-two vertices, every vertex of W belongs to D2 and has both neighbors in D2, and no two W vertices are adjacent.

Each of the c=k components of T[D] contains exactly one W vertex w. Every other vertex in the component is in I, independent, and must be adjacent to w. Thus it consists of w with one or two I neighbors, all of degree two. Each I neighbor has one private leaf outside D; since W consists only of degree-two vertices and I contains no leaves, no leaf belongs to D. If one component has two I neighbors, its only external vertices adjacent to that component are the two private leaves. Connectivity then forces the whole tree to be P5, giving k=1.

Otherwise every D component consists of a W vertex w and a single I neighbor i. Its only non-leaf outward port is the unique edge from w to its other degree-two neighbor outside D. Every U-U edge joins two degree-two vertices; each endpoint must also have a selected neighbor. That selected neighbor cannot be an I vertex (both its neighbors are already its paired w and its leaf), so it is a W vertex. Each W vertex has only one outside neighbor. Distinct U-U edges therefore use distinct pairs of W vertices. Hence 2e(T[U])<=k, which together with e(T[U])=k-1 forces k<=2.

For k>=3, the integer m consequently satisfies m<=3k-2.

## 4. Sharpness
For k=1 take P5, a path on five vertices. Its two supports are isolated in T[S]; total domination number is three (both supports are forced, and at least one further vertex is required, with the center sufficing). Thus k=1 and m=2=3k-1.

For k=2 take P8. Both support vertices are forced and isolated within S. Their open neighborhoods are disjoint, so two additional vertices are needed to dominate the supports, and the two neighbors towards the path interior suffice together with the supports to dominate all eight vertices. Thus gamma_t=4, k=2 and m=5=3k-1.

For k>=3 make a tree with a central vertex b and one leaf adjacent to b. Attach k vertex-disjoint arms at b, one of length three and k-1 of length five (length counted in edges from b to terminal leaf). Label the short arm b-a-i-leaf and each long arm b-u-v-a-i-leaf, with fresh labels on every arm. The support vertices are exactly b and the k vertices labeled i. They are pairwise nonadjacent, so |I|=|S|=k+1.

The set consisting of all supports and the k vertices labeled a is total dominating: b has the short-arm a as selected neighbor; every a and i is dominated by the other; every u is adjacent to b and every v to its own a; all leaves have selected support. Conversely the supports are forced, and each arm's i needs one of its two non-support neighbors selected. These k pairs of neighbors are disjoint, requiring at least k additional selections. Hence gamma_t=|I|+k exactly. The degree-two edge count is one on the short arm and three on each long arm; b has degree k+1>=4 and the terminal vertices are leaves. Thus m=1+3(k-1)=3k-2.

The upper and lower bounds coincide at every positive integer k. As k tends to infinity, k/m tends to 1/3, so the coefficient of m in Conjecture 365 is optimal even though the inequality can be sharpened by an additive constant.

## 5. Cycle-rank extension
The same partition works for any finite connected simple graph on at least three vertices, with no isolated vertices. Let mu be the cycle rank of G and mu_D that of G[D]. Then e(G[U])+sum_U(d_D(v)-1)=c-1+mu-mu_D and c<=k_D. The same count gives e(G[D2])<=3k_D-1+mu-mu_D, in particular <=3k-1+mu for minimum D. The tree equality analysis above is not claimed to classify positive-cycle-rank graphs.

## 6. Reproduction and status
[Exact diagnostics](../sims/support_edges.py), using the prior rooted-tree DP (whose correctness is independent of the inequality), enumerate all 81,135 nonisomorphic trees of orders 3..17 and check the stronger integer envelope. Explicit sharp trees for all k=1..200 also pass. Run Python 3 with NetworkX 3.6.1. The proof is analytic and uses no finite computation as a premise. The full original is settled at author-candidate level; this is a distinct original from WOWII 348, but its sharper envelope is not a second problem. Independent A/B review and external priority remain open; no verified increment.
