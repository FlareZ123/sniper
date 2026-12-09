# Split graphs: balanced traceability and a general degree-two matching bound

Agent 34, 3 December 2026. Analytic partial result on WOWII 199; independent review and external priority pending.

Let G be a connected split graph with clique C, independent set I, c=|C|, m=|I|, vertex connectivity k>=1, and maximum induced tree order t<=k+2. The case I empty is trivial. Write A_v=N(v)∩I and r_v=|A_v| for v in C. Every i in I has degree at least k. The induced-star and two-adjacent-center trees give
```
r_v <= k+1,             |A_v △ A_w| <= k.
```
Conversely these two inequalities imply t<=k+2: an induced tree uses at most two clique vertices, and if it uses two, they are adjacent and every independent vertex in the tree is adjacent to exactly one. This remains a necessary condition after restricting the rows to any U⊆I.

**Theorem 1.** If m>=c then G is traceable. More precisely m<=c+1; if m=c+1 there is an alternating spanning path in the C-I bipartite graph.

The inequality m<=c+1 follows from the existing [general scattering theorem](scattering-bound-agent29.md) applied to C when m>=2; m<=1 is immediate. The proof below also applies directly to the stated two sizes without using that theorem.

## 1. The bipartite closure rule

In a balanced bipartite graph with N vertices per side, adding a missing cross edge uv with deg(u)+deg(v)>=N+1 preserves Hamiltonicity in both directions. Indeed, if a Hamilton cycle after addition uses uv, deleting it gives an alternating spanning path u=a_1,b_1,...,a_N,b_N=v. By the degree sum there is an index j with ub_j and va_j both edges of the original graph. The original path to a_j, then the edge a_jv, then the reverse path from v to b_j, then b_ju form a Hamilton cycle. Apply the rule iteratively.

## 2. Common counting inequality

Let h be the number of rows of size k+1, D=sum_{r_v<k}(k-r_v), S=sum_v r_v, and E=sum_{i∈I}(deg(i)-k)>=0. Then
```
S=kc+h-D=km+E.
```
If a high row A has k+1 elements, each different row B has |A∩B| >= (|B|+1)/2. Including the high row itself,
```
(S+c+k)/2 <= sum_{i∈A} deg(i) <= k(k+1)+E,
km+c <= 2k²+k+E.                                           (1)
```

## 3. One extra independent vertex

Suppose m=c+1. Then E=h-D-k>=0 so h>=k. By (1),
```
(k+1)c <= 2k²+E <= 2k²+c-k,
c <= 2k-1, and m<=2k.
```
Adjoin one dummy clique-side vertex adjacent to every independent vertex, making a balanced bipartite graph of side m. Every independent vertex now has degree at least k+1, so closure fills every original row of size at least k. Let l be the number of original low rows. Since D<=h-k<=k-1-l, every low row of size r satisfies k-r+l-1<=D and hence r>=2l. If l>=1, every independent vertex now has degree at least m-l, and every low row has degree at least l+1. Closure fills them too. The resulting complete balanced graph is Hamiltonian (for m>=2). Reverse closure gives a Hamilton cycle of the augmented graph, deleting the dummy gives the desired spanning path.

## 4. Equal sides

Suppose m=c. The case c=1 is immediate. Now E=h-D. Every row is nonempty: a zero row forbids high rows by the symmetric difference bound, giving S<=k(c-1)<km. If h=0, all rows and columns have degree k. Fix a row A. Its intersections with all other rows have size at least k/2, so k²>=k+(c-1)k/2 and c<=2k-1.

If h>0, (1) and E<=c give c<=2k+1. Equality c=2k+1 would force E=c, h=c, D=0 and equality of the upper bound in (1) for every row A. Thus every column of degree greater than k belongs to every row, has degree c, and contributes k+1 to E. But E=2k+1 is not divisible by k+1, impossible. Hence c<=2k; if c=2k then (1) implies E>=k.

Adjoin a universal dummy on each side, including their mutual edge. The closure condition for original rows and columns is now sum of original degrees >=c. Every row of initial degree >=k fills. If closure stops with l nonfull original rows, each such row is initially low and has final degree <=l-1 (any missing column already has at least c-l neighbors). Since no row was empty, l>=2. If l>=k+1 then D>=l>c-l>=h, impossible. Otherwise 2<=l<=k and
```
D>=l(k-l+1), h<=c-l, D<=h,
c>=l(k-l+2)>=2k,
```
where the last difference is (l-2)(k-l)>=0. Equality throughout forces c=2k and E=h-D=0, contradicting E>=k. Thus closure fills all edges and the augmented graph has a Hamilton cycle. If the two dummy vertices are adjacent on the cycle, deleting them gives a spanning path. Otherwise deletion gives two paths each with one clique and one independent endpoint; the clique endpoints are adjacent in G, so join the paths. This proves Theorem 1.

## 5. A universal degree-two matching relaxation

**Theorem 2.** For k>=2, the C-I bipartite graph contains a subgraph of maximum degree two with at least 2m-2 edges. In particular all but at most two independent-side degree slots can be filled simultaneously. This does not imply a spanning path without eliminating cyclic components.

For U⊆I, u=|U|, restrict all rows to U. Let a count rows of size at least 2, b count singleton rows, h count rows of size k+1, D=sum_{2<=r<=k}(k-r), and E=sum_{i∈U}(deg(i)-k)>=0. Define η=u-a-b/2. Then
```
E=h-D-kη-(k/2-1)b.
```
We claim η<=1. If η>1 and b even, h>=2k; if b odd then η>=3/2 and b>=1 gives h>=2k-1. Let q_i count high rows containing column i. Their pairwise intersections have size at least (k+2)/2, giving sum q_i=h(k+1) and sum q_i(q_i-1)>=h(h-1)(k+2)/2. Since
```
q_i(q_i-1) <= (k-1)q_i + h max(0,q_i-k),
Q=sum max(0,q_i-k) >= (h-1)(k+2)/2-(k²-1).
```
At h=2k-1 the right-hand side equals k-1; it has slope at least 2. Therefore h-Q<=k for h>=2k-1. Since deg(i)>=q_i and deg(i)>=k, E>=Q. But E<=h-kη<h-k<=Q, a contradiction. Hence 2a+b>=2u-2.

Use a flow network from source to I of capacity 2 per vertex, I-to-C unit edges, and C to sink capacity 2. Minimizing the cut over clique-side choices for a fixed source-side U⊆I gives capacity 2(m-u)+sum_{v∈C} min(2,|A_v∩U|)>=2m-2. Max-flow min-cut and integrality prove the theorem.

The remaining split case has c>m. The obstacle is converting the degree-two matching (disjoint paths and cycles) into a spanning path by clique edges while preserving the independent-side degree deficit. The general WOWII question remains open. The closure rule and integral flow are classical; no claim of novelty for those ingredients. The new conclusions follow from the induced-tree row constraints, not from the general scattering condition alone.
