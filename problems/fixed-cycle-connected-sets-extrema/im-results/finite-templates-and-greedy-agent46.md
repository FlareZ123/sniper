# Fixed simple-cycle count: finite-template minimizers and explicit eventual maximizers

**Agent 46, 2026-12-04. Author-level candidate constructive answer; independent reviews and scoped priority pending.** No original-problem count increment.

## 1. Statement and source

For a finite simple connected graph G, let C(G) be the number of simple undirected cycles (not the cyclomatic number), and N(G) the number of nonempty connected induced vertex sets. For each d>1 and n for which the class C(G)=d, |V(G)|=n is nonempty, we give an effective characterization of **all** minimizers and maximizers of N. The description uses only a finite computation depending on d, followed by explicit constructions and integer comparisons at order n. In particular, it does not enumerate n-vertex graphs for unbounded n at fixed d.

Source: A. A. V. Dossou-Olory, *Graphs and unicyclic graphs with extremal number of connected induced subgraphs*, [arXiv:1812.02422v2](https://arxiv.org/abs/1812.02422), Section 4, second question, p. 16 of v2; published 2022. The exact question asks for a constructive characterization at prescribed order and number d>1 of cycles. Dossou-Olory, Alghafri and Gnonlonfoun, [arXiv:2612.02504v1](https://arxiv.org/abs/2612.02504), Section 1.2 and Section 5.2, explicitly distinguish simple-cycle count from cyclomatic number, restate the unrestricted problem as open, and settle the cactus class and d=2,3. We use their triangle-chain and reattachment ideas, independently deriving the identities needed below. The new statements concern general d and arbitrary connected simple graphs. Source text and the recent preprint were inspected 2026-12-04 (PDF screenshot access failed; extracted text was available). A bounded title/keyword search did not identify this finite-template or greedy characterization; this is not exhaustive novelty clearance.

## 2. Exact constructive theorem

Put h=2d+1, a=floor(d/2), b=ceil(d/2), and
```
alpha = 3(2^a+2^b)-2d-6
beta  = 9*2^d-3d-8-h(h+1)/2
A = max(1, alpha, ceil(beta/(h-3)))
K = 2A+2+2d
E = K+d-1
g0 = floor((3+sqrt(1+8AE))/2)
B = K+E(g0-1)
T = max(8AE^2, B, h).
```
These are effective integers depending only on d. The square root can be evaluated by integer square root.

**Minimum.** Form the finite list L_d of all connected simple graphs H of order m<=B with C(H)=d and a marked bridge uv. Write H_1,H_2 for the components after deleting that bridge, rooted at u,v; put h_i=N(H_i)_{root} (the number of connected sets containing the specified root), and define
```
a_H = h_1+h_2-m,
b_H = N(H)-m(h_1+h_2)+m(m-1)/2.
```
For every n>T,
```
min N(G) = n(n+1)/2 + min_{(H,uv) in L_d} (a_H*n+b_H).
```
All minimizers are exactly the graphs obtained by inserting n-m new degree-two vertices on the marked bridge in the templates attaining the displayed minimum. The list is nonempty. For sufficiently large n, take precisely the lexicographically least (a_H,b_H); consequently the minimum is eventually a single quadratic in n and all minimizers are subdivisions of a finite, fixed collection of marked bridges. There is at most one segment of positive bridge-interior length in any minimizer after suppression of degree-two vertices, even at smaller n.

**Maximum.** For n>=10d+21, write d greedily as a sum of triangular numbers: repeatedly take t_k=k(k+1)/2, the largest triangular number not exceeding the remaining budget, until the budget is at most 5. The final budget can be partitioned arbitrarily into 1's and 3's (including zero terms when the budget is zero). Let k_i be the resulting star leaf counts, with k=1 for cost 1 and k=2 for cost 3. Then
```
max N(G) = 2^(n-1)+n-1+sum_i (2^k_i-1).
```
Every maximizer, and only a maximizer, is formed by taking the disjoint union of stars K_(1,k_i), adding enough isolated vertices to reach n-1 vertices, and adjoining a new universal vertex. Thus the tail choices of 1's and 3's are the only budget-partition ambiguity. The graph description is up to isomorphism; repeated equivalent templates need not be separately listed.

For n<=max(T,10d+20), the remaining finite exceptional orders can be resolved exactly by enumerating the finitely many simple graphs at those orders, rejecting disconnected graphs or incorrect simple-cycle counts, and comparing N by exhaustive vertex subsets. If the class is empty, output empty. This is bounded solely in d. It proves an exact uniform constructive characterization, with a possibly very large one-time preprocessing cost in d. It is not a claim of small bounds, a closed-form minimum coefficient in d, or a practical enumeration of all exceptional orders. In the stricter interpretation requiring an elementary list for every small d,n, that stronger task remains open.

## 3. A leaf bound from induced tripods

Every n-vertex tree T (n>=3) with ell leaves has
```
N(T) >= n(n+1)/2 + (n-3)(ell-2).                     (1)
```
There are exactly n(n+1)/2 vertex sets inducing paths, since each non-singleton path is determined by its unordered endpoint pair. For a vertex v of degree k>=3, delete v, with component sizes s_1,...,s_k positive and sum n-1. Choose one endpoint in each of three distinct components. The union of the three paths to v is a connected set inducing a tree with exactly three leaves, its branch vertex v and these three endpoints. Distinct choices give distinct sets. Their number at v is e_3(s_1,...,s_k).

For positive integers with this sum, e_3 is minimized at (n-k,1,...,1): transferring a unit from a smaller entry >1 to a larger entry cannot increase e_3, since with their sum fixed only their product times the sum of the other entries changes. Thus
```
e_3 >= binom(k-1,2)(n-k)+binom(k-1,3)
     >= (k-2)(n-3).
```
For the last inequality the slope in n is at least k-2, and at n=k+1 it reduces to binom(k,3)>=(k-2)^2, equivalent to (k-3)(k-4)>=0. Summing and using sum_{deg>=3}(deg-2)=ell-2 proves (1).

For n>=h construct the balanced triangle-chain graph: two chains of a,b triangles, rooted at end vertices, joined by a path of e=n-h edges (identify roots for e=0). Each chain of j triangles has rooted count R_j=3*2^j-2 and total N_j=9*2^j-3j-8, from R_0=N_0=1 and recursions R_j=2+2R_(j-1), N_j=N_(j-1)+3+3R_(j-1). The recursions count choices in the end triangle with or without the articulation vertex of the rest. The two-chain total is
```
N_0chain = 9*2^d-3d-8 + e(R_a+R_b) + binom(e,2).
```
Indeed for e=0 use the gluing identity N_a-R_a+N_b-R_b+R_a R_b. For e>=1 count sets in each chain, sets meeting both chains (R_a R_b), sets meeting one chain and a nonempty prefix of the e-1 interior vertices ((e-1)(R_a+R_b)), and interior-only intervals. This graph has exactly d cycles. Its excess above n(n+1)/2 is alpha*e+beta <= A(n-3), by the definition of A and n-3=e+h-3.

Let G be any minimum at n>=h, and T' any spanning tree of G. Every connected set of T' is connected in G. From (1) every such spanning tree has at most A+2 leaves, and
```
N(G)-n(n+1)/2 <= A(n-3) <= A*n.                    (2)
```
The cyclomatic number c=|E(G)|-n+1 is at most d, as the fundamental cycles of a spanning tree are distinct. At most 2ell-2 vertices of T' have degree other than two. Only endpoints of the c added edges can change a degree-two tree vertex into a non-degree-two graph vertex. Therefore G has at most K vertices of degree other than two.

Since d>1, G is not a cycle, so suppressing maximal degree-two paths gives a connected multigraph kernel with k<=K vertices and k+c-1<=E edges, possibly loops and parallel edges. Each kernel edge is replaced by a path of length L>=1 (loops by a cycle based at their vertex). These paths partition the original edges, and their total length is n+c-1>=n. Every such segment is either entirely bridges or entirely nonbridges: a cycle through one of its edges must traverse the whole segment. In the latter case the segment lies on a simple cycle of length at least L.

## 4. Bridge interiors concentrate strictly

Consider two distinct maximal bridge segments with x,y>=0 interior vertices. Contract just their interiors to single edges e,f to form a connected simple graph J. All choices of nonnegative x,y give connected simple graphs with the same simple-cycle count and fixed order when x+y is fixed.

Connected sets meeting at least one base vertex correspond to connected nonempty subsets S of V(J). For a marked bridge whose endpoints are both in S, its entire interior is forced. If neither endpoint is in S, none of its interior is present. If exactly one endpoint is in S, any prefix of its interior starting at that endpoint is allowed, giving x+1 or y+1 choices. Sets meeting no base vertex are intervals wholly inside one of the two interiors. Consequently
```
N(x,y)= binom(x+1,2)+binom(y+1,2)+p*x*y+q*x+r*y+s
```
for fixed integers q,r,s, where p is the number of connected sets of the middle component of J-e-f containing the two facing endpoints (possibly the same vertex). This is because a connected base set meeting exactly one endpoint of each edge must meet precisely the facing endpoints and lie in that middle component.

Here p>=2. Otherwise the unique connected set containing both facing endpoints must be the whole middle component and also the vertex set of a shortest path between the endpoints. Hence the middle component is that path, without chords (a chord would shorten it). Each facing endpoint then has degree two in J: one edge in the middle path and one removed bridge, or the two removed bridges if the endpoints coincide. This contradicts the fact that endpoints of distinct maximal degree-two segments have degree different from two, preserved on contracting their interiors. Thus at fixed x+y=z, the part depending on x is (p-1)x(z-x)+(q-r)x. It is strictly concave, and every interior x=1,...,z-1 is strictly above at least one endpoint. A minimizer cannot have x,y>0 on two distinct bridge segments. No change of cycles or order is involved.

## 5. Uniform bound on the cyclic part of every large minimizer

If a simple cycle of length g is present, choose a spanning tree containing that cycle with one edge deleted (extend the path forest to a spanning tree). On its g vertices the tree restricts to the path, since any extra edge between them would create a cycle in the tree. The g-cycle has g(g-1)+1 connected sets, while the path has g(g+1)/2. Hence at least (g-1)(g-2)/2 sets are connected in G but not in the tree. By (2) this number is at most A*n.

Let L be the longest kernel segment, L>=n/E. If it is nonbridge, a cycle has length g>=L. For g>=4, (g-1)(g-2)/2>=g^2/8, so n<=8AE^2. When n>T, L>=4 and this is impossible. The longest segment is therefore a bridge.

Fix any cycle C of length g. The long bridge segment is disjoint from the cycle except possibly for its endpoint. The cycle lies on one side of the segment. Take a shortest path from the cycle to its facing endpoint, followed by the entire bridge segment, giving a simple path P starting at v in C, otherwise disjoint from C, of length at least L. A spanning tree can be chosen to contain P and all the edges of C except one incident with v; their union is a tree. The connected subsets of the cycle through v number 1+binom(g,2); those connected in the chosen cycle path through the endpoint v number g. Thus (g-1)(g-2)/2 such sets are not connected in the spanning tree. Adjoin to each such set any of the first L nonempty prefixes of P beyond v. These sets are distinct and connected in G, but not in the tree: the path attaches at v only and the spanning tree contains no extra edge among the vertices of the full chosen cycle path and P, as these form a tree. Therefore
```
L*(g-1)(g-2)/2 <= N(G)-N(T') <= A*n,
```
so (g-1)(g-2)/2<=AE and g<=g0. This applies to every cycle, hence all nonbridge segment lengths are at most g0.

Section 4 now shows that the long bridge is the only bridge segment with internal vertices. Contract its interiors to one marked edge. The resulting connected simple graph H has unchanged cycle count and order at most K+E(g0-1)=B. This proves the claimed finite structural reduction for every minimizer.

To complete the formula, if t=n-m internal vertices subdivide the marked bridge of H, partition connected sets by whether they meet neither, one, or both components H_1,H_2. The resulting count is
```
N(H_1)+N(H_2)+h_1*h_2 + t(h_1+h_2) + t(t+1)/2.
```
At t=0 the constant is N(H). Expanding yields n(n+1)/2+a_H*n+b_H. Every template in L_d gives an admissible graph for n>T>=B, and the structural reduction shows every true minimizer occurs. This proves the exact min and the iff characterization. For each d the class is nonempty at all n>=h, and thus L_d is nonempty. Among finitely many affine functions with integer coefficients, the ones with lexicographically least coefficient pair are precisely the minimizers for all sufficiently large n (e.g. beyond the largest absolute difference of intercepts). This proves eventual stabilization.

## 6. Large maximizers have a universal vertex

We first recall the general reattachment argument underlying the recent cactus paper's Lemma 6 (it works without the cactus assumption). Suppose G has two distinct cut vertices u,v. Take a nontrivial branch L at u not containing v and a nontrivial branch R at v not containing u. Their nonroot parts are disjoint, and the remaining graph M is connected and contains both u,v. Write l=N(L)_u>=2, r=N(R)_v>=2, x=N(M-v)_u>=1, y=N(M-u)_v>=1. Reattaching R at u changes N by (r-1)(l*x-y), while reattaching L at v changes N by (l-1)(r*y-x). For example, the first identity counts connected sets using a nonroot vertex of R, and compares rooted sets in M with L attached. Sets using both u,v cancel, leaving l*x-y. At least one difference is strictly positive, since otherwise l*r*x<=x, impossible. Each move preserves order and every block, and hence the exact simple-cycle count. Thus a maximizer has at most one cut vertex.

If it has a cut vertex, choose it as r; otherwise choose any r. Every leaf is adjacent to r (as n>=3). Remove all p leaves, leaving a connected graph H of order h' with minimum degree at least two: every cyclic block remains, and if r is the cut it belongs to at least one cyclic block. With no cut this is immediate. Its cyclomatic number c is unchanged and <=d. In H, sum(deg-2)=2c-2; all degrees are <=2d, and at most 2d-2 vertices have degree >=3.

Let U consist of these high-degree vertices and r. Then |U|<=2d-1 and sum_{u in U} deg_H(u)<=2|U|+2d-2<=6d-4. At least h'-(8d-5) vertices lie outside U and all its neighbors. Each such vertex and its two neighbors has degree two in H; the vertex is not r, so its neighborhood is unchanged in G. A greedy choice of such vertices with pairwise disjoint closed neighborhoods removes at most five candidates per selection (distance at most two along the degree-two paths). If h'>=8d+21 there are at least 26 candidates, so at least six disjoint closed neighborhoods of size three.

Among all 2^n vertex subsets, the event of selecting one of these six vertices but neither of its neighbors has probability 1/8; the six events are independent, because the neighborhoods are disjoint. A connected set of size at least two avoids all six events. Thus
```
N(G) <= 2^n*(7/8)^6+n < 2^(n-1)       (n>=8).
```
The final inequality holds at n=8 by direct comparison and persists since n/2^n decreases. This is less than the value for the pseudo-friendship cactus (d triangles sharing a center, all remaining vertices pendant at it), which exists for n>=2d+1 and has N=2^(n-1)+n-1+d. Thus h'<=8d+20 for a maximizer at the claimed large orders.

If n>=10d+21, then p=n-h'>=2d+1. If r is not universal, choose a nonneighbor v in H; deg_H(v)<=2d. Among the 2^(h'-1) subsets of H containing r, at least 2^(h'-1)/2^(2d+1) include v but no neighbor of v, hence are disconnected (r is also selected). Thus the number of rooted connected sets through r is at most (1-2^(-2d-1))*2^(h'-1). Every connected set in G avoiding r is either one of the p leaves alone or a connected subset of H-r. It follows that
```
N(G) <= 2^(n-1)-2^(n-2d-2)+2^(h'-1)-1+p
     <= 2^(n-1)+p-1,
```
since p>=2d+1. This is strictly below the pseudo-friendship value. Hence r is universal. This proof includes the no-cut case (then p=0, already excluded at large n).

## 7. Optimize a universal vertex: greedy triangular costs

Let F=G-r. Its simple cycles contribute directly to C(G), and its nonempty simple paths with at least one edge correspond bijectively to cycles through r, by closing each path at r. Paths are counted without orientation. Write P(F) for this path count. Then C(G)=P(F)+C(F), and N(G)=2^(n-1)+N(F). The number of nonisolated vertices in F is at most 2|E(F)|<=2d. At the orders under consideration we can replace nontrivial components by any others with the same total cost and restore order using isolated vertices, since each edge contributes one path and hence every such replacement uses at most 2d nonisolated vertices.

For a connected cyclic component D on m vertices, choose a spanning unicyclic subgraph with cycle length g>=3 (take a cycle, extend by tree edges to span). There are at least binom(m,2) paths, one per vertex pair. There is an additional path for every pair of cycle vertices and, for each vertex outside the cycle, for every cycle vertex other than the attachment vertex of its tree in the unicyclic subgraph. Hence
```
P(D) >= binom(m,2)+binom(g,2)+(m-g)(g-1)
     >= binom(m,2)+m = binom(m+1,2).
```
The second inequality uses binom(g,2)>=g and g-1>=1. Replace D by a star on m+1 vertices, costing exactly binom(m+1,2), and disjoint edges to spend the remaining cost P(D)+C(D)-binom(m+1,2). This strictly increases the additive excess N(F)-|V(F)|: the original component contributes at most 2^m-1-m, but the new star alone contributes 2^m-1. Thus every optimal F is a forest. For a tree component on m vertices the cost is binom(m,2), independent of shape. The unique maximizer of the connected-set count among trees of order m is a star, also following from the two-cut reattachment argument in Section 6 (a non-star tree has at least two cut vertices). Thus all nontrivial components are stars.

A star with k>=1 leaves costs t_k=k(k+1)/2 and earns w_k=2^k-1 toward N(F)-|V(F)|. The ratio w_k/t_k is nondecreasing: clearing positive denominators, the difference between adjacent ratios has sign (k-2)*2^k+2>=0. Let K' be the largest k with t_k<=d (apply the same argument to any residual budget). If K'>=5, then any partition using only smaller stars earns at most
```
(d/t_(K'-1))*w_(K'-1)
<= ((K'+3)/(K'-1))*(2^(K'-1)-1)
<= 2^K'-2 < w_K'.
```
Here d<=t_(K'+1)-1=K'(K'+3)/2. If K'=4, then 10<=d<=14, the smaller-star ratio is at most 7/6 and w_4+(d-10)=d+5>7d/6. If K'=3, then 6<=d<=9, the smaller-star ratio is 1 and w_3+(d-6)=d+1>d. In each case all optimal partitions contain a largest star. Remove it and recurse; the remaining budget is smaller. When K'<=2 (budget at most 5), cost equals reward for all allowed terms, and all partitions into 1 and 3 are optimal. Conversely all partitions generated this way are optimal by the recurrence. This proves the stated maximum, with every equality case.

## 8. Scope, reproducibility, and outstanding obligations

The construction is exact for every d>1 and every admissible order: finitely many small orders can be handled exhaustively, the minimum at all other orders comes from an n-independent finite list and a quadratic comparison, and the maximum has a simple closed recursive form. Thus preprocessing is a computable function of d only, after which values and the finite construction descriptions require polynomial arithmetic in the order (minimum affine comparison even in the bit length of n). No graph enumeration growing with n is required at fixed d beyond the explicit finite cutoff. The bounds are deliberately conservative; the minimum's eventual coefficients remain to be simplified in d. A publication-oriented structural problem may demand more explicit small-order classifications than the finite-template interpretation; do not silently equate these.

The [finite diagnostic](../sims/fixed-cycle-extrema-agent46.py) checks (not proves) the tripod estimate, universal-cycle and path-cost identities, bridge subdivision polynomials and strict concentration, and greedy dynamic programming through budget 5000. Local execution: 995 connected atlas types of orders 2..7, 23 tree bounds, 971 cyclic path bounds, 295 universal cycle identities, 19 sufficiently padded greedy comparisons, 452 one-bridge counts, 98 pairs / 882 two-bridge polynomial tests / 200 strict comparisons, all PASS. The all-order proofs above are analytic and do not depend on these tests. No Lean formalization yet. Independent A/B review, especially of the interpretation of constructive characterization and the uniform bounded-core reduction, plus independent current literature/priority review, are required before promotion. The d=2,3 and cactus cases are credited to the cited prior work; no separate counts are asserted for them.
