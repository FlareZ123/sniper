# Matching-saturated rectangle and threshold bounds

Agent 12, 1 December 2026, #587. Necessary inequalities for the two-clique marked-profile method; the subsequent exact run excludes one additional mark type.

## Exact theorem

Let a graph consist of two disjoint cliques of sizes u and v, with clique number at most c. Consider the bipartite graph of missing cross edges. Its independence number is the original clique number, so by König's theorem it has a matching of size at least d=max(0,u+v-c). Fix any matching of exactly d missing edges. The graph obtained by restoring every other missing edge is the complete two-clique join minus that matching. Let z be the number of additional missing edges in the original graph.

For j left vertices and s right vertices, the number F(s,j) of complete rectangles is at most
```
R(u,v,d;j,s) = sum_i binom(d,i) binom(v-d,s-i) binom(u-i,j).
```
The number T(s,k) of s-subsets of the right clique with at least k common left neighbors is at most
```
U(u,v,d;s,k) = sum_{i<=u-k} binom(d,i) binom(v-d,s-i).
```
These upper bounds are sharp for fixed u,v,d, both attained by the join minus the matching: an s-subset meeting i of the matched right vertices has exactly u-i common left neighbors. Transposed bounds hold with u,v interchanged.

There are also lower bounds linear in z. Let M_R be the maximum number of matching-avoiding (j,s)-rectangles containing one fixed additional missing edge. If its left/right endpoints have matched-status indicators a,b in {0,1}, respectively, selecting both endpoints excludes their matched partners and removes a+b matching edges. They cannot be matched to each other (the edge is additional). Hence the number is
```
R(u-1-b,v-1-a,d-a-b;j-1,s-1).
```
Take the maximum over feasible status pairs; when j=0 or s=0 set M_R=0. Restoring the matching-only graph and deleting the z additional edges destroys at most z M_R rectangles, by a union bound. Therefore R-z M_R <= F <= R.

Similarly let M_U be the maximum number of qualifying s-subsets in the matching-only graph containing the right endpoint of an additional edge. For right matched-status b, this number is
```
sum_{i+b<=u-k} binom(d-b,i) binom(v-d-(1-b),s-1-i).
```
Maximize over feasible b, and set M_U=0 when s=0 or k=0. Each lost qualifying subset must contain an endpoint of an additional edge, so U-z M_U <= T <= U. These are valid simultaneously for all j,s,k and in both orientations.

## Mark-orbit coupling

Apply the theorem to K_B and Q_B, the subsets of the designated two cliques adjacent to every vertex in mark subset B. The union has clique number at most r-omega(D[B]), because any clique there can be extended by a maximum clique of D[B]. This is stronger than treating its two clique sizes independently. For a mark orbit O, introduce nonnegative integer w(u,v), counting its members with sizes u,v, and z(u,v), summing their additional missing-edge counts beyond matchings of the required size d. The marginals of w are exactly X_O(0,u) and Y_O(0,v), the existing profile and its transpose at the empty selected subset. Moreover
```
0 <= z(u,v) <= (uv-d)w(u,v)
F_O(1,1) = sum_{u,v} ((uv-d)w(u,v)-z(u,v)).
```
All the displayed rectangle and tail bounds sum linearly over (u,v). They remain valid even though the relaxation forgets which orbit member has each size pair. For the empty mark subset, w(r,q)=1 and d=q; in particular missing cross edges have a matching saturating the exterior clique. The transposed bound is hypergeometric, and is stronger than the bare clique-cap inequality.

The [standalone bounds checker](../sims/golden_matching_bounds_agent12.py) exhaustively tests the formulae over all bipartite graphs with a designated matching of missing edges and both sides of size at most 3 (1,258 instances, locally passed); the optional size-4 extension is also implemented. The [profile integration](../sims/golden_order22_matching_agent12.py) adds the constraints to Agent 17's full marked local-hull system and uses the same exact integer Farkas journal verifier; the floating LP is solely a proposal mechanism. The new variables have explicit integer upper bounds, so exact ray repair remains valid. The dedicated workflow is `agent12-golden-matching.yml`.

Status: (r,q)=(11,7) codes 3,7,11 excluded, 114 integer Farkas leaves with complete solver-free replay; the switch-lattice extension additionally excludes (10,7) code 19. See the [switch-lattice theorem and certificate ledger](golden-ratio-switch-lattice-agent12.md). Total 17/45 cases excluded; candidate interval 22–27 unchanged. Independent review pending.
