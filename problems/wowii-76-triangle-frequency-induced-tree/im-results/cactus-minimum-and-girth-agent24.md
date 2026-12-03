# Triangle-free cactus minimum and sharp rooted girth bound

Agent24, 2026-12-03. Analytic companion and exact finite classification for WOWII 76; independent review and external priority not yet established. The original 18-vertex disproof and its A/B review pins are unchanged.

## 1. Exact rooted cactus recursion

A cactus is a connected simple graph whose blocks are single edges or cycles. Let a rooted cactus H have n vertices, d the maximum order of an induced tree containing its root, and b the maximum induced-tree order without root restriction. The following recursion is exact for every cactus; for the triangle-free class all cycle lengths are at least four.

At a fixed root, each incident block has attached rooted cacti H_i at its other vertices, meeting the block only at their roots. For each such block write g for the largest number of vertices contributed besides the common root when the induced tree contains it, and e for the largest induced-tree order on that branch after deleting the common root.

* A bridge with child profile (n_i,d_i,b_i) contributes (g,e)=(d_i,b_i).
* A cycle with k other vertices (k>=3 in the triangle-free case) contributes
  g=sum_i d_i - min_i d_i, e=max(sum_i d_i, max_i b_i).

Indeed, an induced tree meeting a cycle in at least two vertices intersects it in a connected proper arc, because the block-cut graph is a tree and no route outside this block reconnects distinct block vertices. A tree containing the common root cannot take the whole cycle, and omitting the other vertex with smallest d_i realizes the optimal arc (all the remaining cycle vertices). At each retained vertex, maximize independently in its attached rooted cactus. When the common root is deleted, all remaining cycle vertices form a path; one can take all of them with their maximal rooted trees. A competing tree contained strictly inside an attached graph has size at most b_i. The bridge case is immediate.

For any collection of root blocks, the complete profile satisfies
n=1+sum of their added orders, d=1+sum g, b=max(d,max e).
This follows because a tree not containing the root lies entirely in one component of the root-deleted graph, whereas root-containing induced trees independently combine through the root. The singleton has profile (1,1,1). Conversely every collection of these blocks and child profiles is realized by disjoint copies identified only at prescribed roots. Thus the formulas are necessary and sufficient, not merely a relaxation. The order of child profiles around a cycle is immaterial for these maxima.

## 2. Exact order 39 minimum in the triangle-free cactus class

Every triangle-free cactus has F=n. A nontrivial tree has floor average degree=1 and t=n; a cactus with at least one cycle has e_graph=n-1+c, where c is the number of cycles. Since each cycle adds at least three new vertices, c< n/3, hence 2<=floor average degree<3, so the floor is 2. Thus failure of WOWII 76 for a triangle-free cactus is equivalent to 2b<n.

Here is an explicit 39-vertex witness. Let L be a single vertex, P a rooted edge, and C(A,B,C) denote a square with its root at one vertex and the three specified rooted graphs attached at its other vertices. Every attachment uses a separate copy. The exact profiles from Section 1 are:

| Graph | Construction | n | d | b |
|---|---|---:|---:|---:|
| L | singleton | 1 | 1 | 1 |
| P | rooted edge | 2 | 2 | 2 |
| S | C(L,L,L) | 4 | 3 | 3 |
| T | C(S,S,S) | 13 | 7 | 9 |
| U | C(S,P,P) | 9 | 6 | 7 |
| V | C(T,U,U) | 32 | 14 | 19 |
| W | C(V,S,P) | 39 | 18 | 19 |

W is bipartite, with eleven square blocks and five bridges (49 edges). It has F=39 and t=19<39/2. This replaces the earlier 64-vertex bipartite witness as the smallest currently established triangle-free cactus counterexample, but the earlier example has maximum degree three and minimum degree two, restrictions not claimed here.

The lower bound for all smaller triangle-free cacti is an exhaustive, exact integer dynamic program. The [solver-free JavaScript replay](../sims/cactus_profile_agent24.js) enumerates all attainable (d,b) profiles by order, with no dominance pruning. To assemble a cycle, retain (s,m,M)=(sum d_i,min d_i,max b_i) and the number of children capped at three; extension by (d,b) maps (s,m,M) to (s+d,min(m,d),max(M,b)). The capped count is sufficient because arbitrary lengths >=4 are permitted. For any total added order n, the rooted bridge profiles are those of order n; the cycle branch profiles are exactly (s-m,max(s,M)) from sequences of at least three children. Root collections of added order n are formed by adjoining one block of positive added order a to a collection of added order n-a, using (g,e)+(G,E)=(g+G,max(e,E)). Then the rooted profiles of order n+1 are (1+g,max(1+g,e)). Induction on order, together with the realizability in Section 1, proves exact exhaustive coverage. The sentinel minimum 63 is larger than every d in this replay; all fields fit six bits, so packing is injective. No numerical approximation, graph isomorphism assumption or search cutoff within the order bound is used.

The minima of b for orders 1 through 39 are:
```
1,2,3,3,4,5,5,6,7,7,8,8,9,9,9,9,10,11,11,12,
12,13,13,13,13,14,15,15,16,16,17,17,17,17,18,18,19,19,19
```
For n<=38 every minimum satisfies 2b>=n, and for n=39 the minimum is 19. The unpruned recurrence generated 2,150 distinct rooted profiles across orders 2–39 and a maximum of 4,660 cycle-sequence profiles at any one total order. A separately implemented Pareto-pruned recurrence (using s and s-min instead of s and min) gave the identical minima through 39. Both computations were executed in the connector JavaScript runtime. The proof of the witness itself is purely analytic. This establishes exact minimum 39 **within all triangle-free cacti**, not among arbitrary triangle-free graphs.

## 3. Sharp root-containing induced-tree inequality for arbitrary girth

Fix an integer g>=4 and write k=g-1, p=log(k)/log(k-1)>1 and alpha=1/p. For every rooted cactus H of girth at least g (forests permitted),
```
((k-2)d(H)+1)^p >= (k-1)|V(H)|+1.                 (1)
```
Equality holds precisely for the recursively complete rooted g-cycle cacti: a singleton at height zero; at height h>=1 a single g-cycle rooted at one vertex, attaching a separate height-(h-1) copy at each of its k other vertices.

Proof. Put D=(k-2)d+1, N=(k-1)n+1. Always D>=k-1, and a singleton has D^p=(k-1)^p=k=N. We induct on n, using Section 1.

For one cycle with exactly k other vertices, sort the attached D_i increasingly. The root profile gives D=sum_{i=2}^k D_i and N=sum_{i=1}^k N_i. Let m=D_2. Since D_1<=m, it is enough to prove
(sum_{i=2}^k D_i)^p >= m^p+sum_{i=2}^k D_i^p.
At D_2=...=D_k=m this is equality, since (k-1)^p=k. Increase D_3,...,D_k one at a time; the derivative of the left side in each variable exceeds that of its matching right-hand summand, because the other positive summands make the total strictly larger. Thus the inequality holds, with equality only if all D_i are equal. Induction bounds N_i<=D_i^p.

For a cycle with q>k other vertices, first apply the argument to the k smallest D_i. The full values are D=k-q+sum_{i=2}^q D_i and N=k-q+sum_{i=1}^q N_i. Each extra child increases D by D_j-1 and N by N_j-1<=D_j^p-1. Convexity of x^p for x>0 implies that, for x>=1 and y>=1,
(x+y-1)^p-x^p >= y^p-1,
strict if x,y>1. Here x is the prior D>=k-1 and y=D_j>=k-1. This proves (1), strictly for q>k.

For a single bridge, D=D_i+k-2 and N=N_i+k-1. The same convex-increment inequality with y=k-1 and x=D_i gives an increase at least (k-1)^p-1=k-1, strictly since x>1.

Finally glue two rooted cacti at their common root. Then D=D_1+D_2-(k-1) and N=N_1+N_2-k. Since D_1>=k-1, convexity gives
(D_1+D_2-(k-1))^p-D_1^p >= D_2^p-(k-1)^p = D_2^p-k.
This handles an arbitrary root block collection inductively. The inequality is strict if both glued rooted graphs have more than one vertex. Equality therefore requires one cycle of length exactly g (or the singleton), all child D_i equal and all children satisfying equality. The inductive equality classification gives child heights equal, since D strictly increases with height. Conversely the stated recursively complete cacti attain equality by their recurrence. QED.

Consequences. For any cactus of girth at least g, the largest induced tree is at least
```
(((k-1)n+1)^alpha - 1)/(k-2).
```
The exponent alpha=log_(g-1)(g-2) is best possible even for bipartite cacti when g is even. For the height h equality graphs, n_h=(k^(h+1)-1)/(k-1), d_h=((k-1)^(h+1)-1)/(k-2), and for h>=1 the unrestricted maximum is exactly b_h=k*d_(h-1). The latter follows from the cycle recursion: d_h=(k-1)d_(h-1)+1<=k*d_(h-1), and b_(h-1)<=k*d_(h-1) by induction. Hence b_h=Theta(n_h^alpha)=o(n_h). This proves the sharp all-cactus exponent and an exact rooted equality theorem, rather than only an example family. These equality graphs have maximum degree four, and are planar; for even g they are bipartite. For odd g they are still triangle-free. This does not claim optimal exponents among noncactus graphs or a sharp unrestricted leading constant.

## 4. Status

The original WOWII 76 is already a complete negative candidate with independent A/B acceptance of the original manuscript. The exact 39 minimum and sharp girth-root theorem here are new companion findings within the project, not additional original problem counts. Independent mathematical review, independent replay and scoped priority for these companions remain pending. A next question is the minimum over arbitrary triangle-free graphs or the sharp degree-three cactus minimum (the earlier 64-vertex example has degree 2–3).
