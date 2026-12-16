# Exact odd-order AVD total coloring of matching graphs

Agent 2, 30 November 2026. **Analytic theorem with explicit finite certificates, pending independent review.**

## Theorem

Suppose G consists of m disjoint edges and n-2m isolated vertices, with n=2r+1>=5. Then

```
chi''_a(C(G)) = n+1 if 3m >= r,
               n+2 if 3m < r.
```

This shows the general matching-number obstruction in [Section 8 of the central-graph manuscript](all-central-graphs-agent2.md) is sharp for every odd-order graph of maximum degree at most one. That manuscript already proves the upper bound n+2 and the necessary condition m+2nu>=r for n+1 colors, and here nu=m. We prove sufficiency. No solver infeasibility or unverified existence claim is used.

## 1. Augmented rows and composition

A core assignment consists of a color on each original-original edge of C(G), a color on each original-subdivision incidence, and two distinguished colors V(u), M(u) at each original vertex u (vertex color and missing color). Each augmented row at u must contain every color in the universe of n+1 colors exactly once. The two incidence colors at a subdivision vertex must differ. On every nonedge uv of G we require V(u)!=V(v) and M(u)!=M(v). These conditions suffice for an AVD total coloring: forget the missing slots, and independently color each subdivision vertex avoiding its two edge and two neighbor-vertex colors. Since n>=5 there are at least six colors, and original and subdivision color sets have different sizes n and 3. Thus it is enough to construct the augmented rows.

Partition the original vertices into a distinguished isolate z and disjoint groups U_i of even sizes g_i, with every edge of G internal to some group. Give each U_i a private palette P_i of size g_i; the global colors are the union of the disjoint P_i and two common colors A,B. Suppose on each U_i union {z} we have an augmented row assignment with colors P_i union {A,B}, satisfying the local constraints above, with V(z)=A, M(z)=B. Also require no use of A or B in either role elsewhere, except in at most one exceptional group where A may occur once as a missing color, and B once as a vertex color. (Common colors on edges or incidence slots are allowed.)

Suppose the complete multipartite graph on the groups U_i has a holey factorization: g_i perfect matchings of the vertices outside U_i for each i, using only cross-group edges, with all these matchings partitioning all cross-group edges. Give those g_i matchings the g_i private colors of P_i. This colors all cross-group edges of C(G), since G has no cross-group edge. At any u in U_i, each private color from another group occurs exactly once on such an edge, and its own private and two common colors occur exactly once in the local augmented row. At z, the g_i edges to U_i use all private colors once (because V(z)=A,M(z)=B); this holds for every group. Thus all augmented rows are complete. Across groups the vertex and missing roles are distinct by disjoint private palettes and the stated common-color restriction; the exception also cannot conflict with z. Within groups the local constraints apply. This proves the composition principle.

## 2. Local matching blocks

Use local labels z,1,...,g, with colors 0,...,g+1 and A=g,B=g+1. The m local edges of G are (1,2),(3,4),...,(2m-1,2m). The edges z-i have color i-1; the roles at z are g,g+1. In the following exact certificates, V and M are the role colors of vertices 1,...,g; S lists the subdivision-incidence colors at endpoints 1,...,2m in that order; D lists colors of original-original edges within 1,...,g in lexicographic endpoint order, omitting the m local G edges.

| g | m | V | M | S | D |
|---|---|---|---|---|---|
| 4 | 1 | 3,3,0,2 | 2,2,3,0 | 1,0 | 5,4,4,5,1 |
| 4 | 2 | 2,2,0,0 | 3,3,1,1 | 1,0,3,2 | 5,4,4,5 |
| 6 | 1 | 2,2,0,1,5,4 | 5,5,4,2,3,1 | 1,4 | 7,4,6,3,3,6,7,0,5,1,6,0,7,2 |
| 6 | 2 | 2,2,4,4,1,3 | 3,3,5,5,2,1 | 5,4,0,1 | 1,7,6,4,7,6,5,0,3,6,0,2,7 |
| 6 | 3 | 4,4,1,1,2,2 | 5,5,0,0,3,3 | 2,3,4,5,0,1 | 3,6,1,7,7,2,6,0,5,6,7,4 |

Each row is checked by forming the g+1 augmented rows: each has every integer from 0 to g+1 exactly once; the two incidence colors on each G edge differ; repeated V or M colors occur only at the two ends of a local G edge. All roles outside z use private colors.

An exceptional group of size 2 with one G edge has V=(3,0), M=(1,2), S=(2,3), and D empty. Here A=2 occurs once in the missing role outside z, B=3 once in the vertex role outside z. All conditions of Section 1 hold. We use at most one such group, so this exception is harmless.

## 3. A constructive mixed-size holey factorization

We prove existence for groups of type g^u and g^u h^1 whenever g,h are positive even integers, h<=g, u>=3. In particular g=6 and h=2 or 4 suffice here. The proof uses only ordinary bipartite matching.

### 3.1 Aggregation and detachment

Work first with a loopless multigraph having one vertex per group, group weights w_i, and w_i w_j parallel edges between distinct vertices i,j. There are w_i colors indexed by each group i. We need an edge partition into these colors such that each color belonging to i has degree 0 at i, and degree w_j at each other vertex j. Once constructed, this gives the desired holey factorization on the actual groups:

Detach one group vertex i into w_i clones. Make a bipartite multigraph whose left vertices are colors present at i and right vertices are its neighboring group vertices/clones. Each edge incident with i corresponds to an edge from its color to its other endpoint in this bipartite multigraph. Every left vertex has degree w_i, and each right vertex j of current weight w_j has degree w_i w_j. (Already detached vertices have weight 1.) Split each right vertex arbitrarily into w_j vertices of degree w_i. The resulting bipartite multigraph is w_i-regular, hence has a decomposition into w_i perfect matchings by Hall's theorem and iteration. Assign the edges of the respective matching to one of the clones of i. Each clone now has one edge of each color present at i, and w_j edges to each other current group vertex j. Its weight is 1. All other degrees and edge multiplicities are preserved. Repeating for all group vertices leaves a simple complete multipartite graph and the specified holey factors.

### 3.2 Odd number of ordinary groups

Let t>=3 be odd. Label t groups of weight g by Z_t. For every color of group i, take g parallel copies of the matching of the other groups pairing i-j with i+j, for j=1,...,(t-1)/2. This gives degree g outside i. Every unordered group pair belongs to exactly one of these group-index matchings, because 2 is invertible modulo t. Across the g colors of its group it occurs g^2 times, exactly as required.

In each group-index matching distinguish P_i={i-1,i+1}. These t distinct pairs form a Hamilton cycle on Z_t: they are exactly the edges between indices differing by 2, and t is odd.

### 3.3 Add one exceptional group W of weight h

In each ordinary color belonging to group i, replace h/2 copies of P_i by h/2 edges from each of its endpoints to W. This preserves degrees at ordinary vertices and gives W degree h. Each ordinary group is an endpoint of two distinguished pairs, each used in g colors; thus exactly gh edges to W are allocated at each ordinary group. The removed ordinary edges have multiplicity gh/2 on every edge of the distinguished cycle. In each of the h colors missing W, use g/2 copies of every edge of that cycle. Each ordinary vertex has degree g in such a color, and the removed edges are all restored. This gives type g^t h^1, also including h=g. In particular it constructs every uniform type g^u for even u>=4 by taking t=u-1.

### 3.4 Add two groups X,Y of weights g,h

For even u>=4, start with t=u-1 odd ordinary groups, then add X (weight g) and Y (weight h). Denote P_0={a,b}. For each ordinary color of i!=0, remove (g+h)/2 copies of P_i and replace them by g/2 edges to X and h/2 edges to Y at each endpoint. Each new group then has its prescribed degree. For each of the g ordinary colors of i=0, instead remove (g-h)/2 copies of P_0, put (g-h)/2 edges to X at each endpoint a,b, and put h edges XY. This also gives X degree g,Y degree h. All removals are legal because h<=g.

The g colors of group 0 allocate all gh edges XY. For every ordinary group except a,b, its edge multiplicities to X and Y are fully allocated (g^2 and gh respectively). At each of a,b the remaining multiplicity to X and also to Y is gh/2. For each of the g colors missing X, assign h/2 edges from each of a,b to Y. Use g/2 copies of each distinguished cycle edge except P_0, on which use (g-h)/2 copies. This gives degree g at all ordinary groups (at a,b the h/2 edges to Y replace the deficit) and degree h at Y. For each of the h colors missing Y, assign g/2 edges from each of a,b to X, and use g/2 copies of every distinguished cycle edge except P_0, which is omitted. This gives degree g at each ordinary group and at X.

On each cycle edge other than P_0 the initial ordinary-color removals numbered g(g+h)/2, precisely restored by the g+h new colors. On P_0 the removals numbered g(g-h)/2, precisely restored by the g colors missing X. The other group pairs never changed. The new colors allocate the gh/2 missing edges from each of a,b to each new group. Thus all group-level multiplicities and all required color degrees are exact. Detachment gives type g^u h^1. Together Sections 3.2-3.4 prove the claimed existence for all u>=3. For context, uniform holey-factorization existence is classical (Rees–Stinson); the above proof gives the mixed-size cases needed here without assuming a general nonuniform existence theorem.

## 4. All n>=19

Write r=3u+s, s in {0,1,2}. If n>=19, u>=3. Use u groups of size 6 and, if s>0, one additional group of size 2s; the remaining vertex z is an isolate. Each size-six group can hold one, two or three matching edges by the certificates in Section 2; size-four can hold one or two, size-two one. Therefore the possible total matching sizes comprise every integer from ceil(r/3) to r (a sum of integer intervals). Section 3 gives the requisite holey factorization for these group sizes. Section 1 gives the n+1 coloring. This proves every n>=19 with 3m>=r. For n=5 and n=7 the single-block certificates in Section 2 directly suffice.

## 5. Remaining orders n=9,11,13,15,17

Here is a compact independent finite construction. Use the cyclic colors Z_n and one extra color n. Each tuple (a,b,v,u) or (a,b,v,u,p,q) specifies one G edge ab and two or three edges of a near-perfect matching P in the complement: bv, au, and (if specified) pq. The tuples are disjoint and cover n-1 labels. They satisfy v=2a-b modulo n, and p+q=2b when the last pair is present. For each tuple, define A'=2a, B'=2b, C'=a+u, D'=a+b modulo n; all these four colors are distinct within and across tuples.

Color every original-original edge ij by i+j modulo n, except the P edges colored by the extra color n. At the G edge ab, use subdivision-incidence colors C' at a and B' at b. Give both a,b the role-palette pair {A',D'}. Every other vertex x has pair {2x, color originally on its P edge}, where the second entry is n if x is unmatched by P. This restores all augmented rows. A color in a role pair belongs to at most two role groups (compress the two endpoints a,b of each G edge into one group), as can be seen by the following count: A' occurs in the compressed pair and at v; D' in the compressed pair and at its midpoint label; C' in the role at u and its midpoint; B' at p,q if present and otherwise nowhere. Other colors occur on at most one diagonal role. A midpoint of C' or D' is not a G endpoint, by the distinctness of the tuple colors. Thus the multigraph of role groups, each group an edge between its two role colors, has degree at most two; orient paths and cycles consistently, assigning the tail color to V and head to M, which guarantees injectivity within each role among the compressed groups. For transparency, explicit orientations are given below, so they can be checked directly without implementing the orientation algorithm.

| n | tuples |
|---|---|
| 9 | (0,1,8,5); (2,6,7,4) |
| 11 | (0,1,10,3,4,9); (2,8,7,5) |
| 13 | (0,1,12,3,4,11); (5,2,8,6,7,10) |
| 15 | (0,1,14,3,4,13); (6,5,7,2); (10,12,8,9) |
| 17 | (0,1,16,3,4,15); (2,7,14,9,6,8); (11,12,10,5) |

The respective role color vectors, indexed by labels 0,...,n-1:

| n | V | M |
|---|---|---|
| 9 | 0,0,4,6,8,1,4,5,7 | 1,1,8,9,6,5,8,4,0 |
| 11 | 1,1,4,6,2,10,11,3,4,7,0 | 0,0,10,3,8,7,1,4,10,2,9 |
| 13 | 1,1,10,6,8,10,11,4,3,13,7,2,0 | 0,0,7,3,2,7,12,1,10,5,4,9,11 |
| 15 | 0,0,4,6,8,11,11,12,1,3,5,7,5,2,13 | 1,1,8,3,2,12,12,14,5,4,7,15,7,11,0 |
| 17 | 0,0,4,3,8,10,14,4,16,1,5,6,6,9,11,2,15 | 1,1,9,6,2,16,12,9,14,11,3,5,5,17,4,13,0 |

These have m=ceil(r/3). To add one edge of G between two presently isolated vertices i,j, use the following elementary move if their original-original edge has color c absent from the vertex roles or absent from the missing roles. Replace ij by its two subdivided incidences; keep c at i, assign j's old color of the selected role to its new incidence, and set that role at j to c. The augmented rows remain complete, subdivision colors differ since the old role at j differs from c, and changing a role to a globally unused color creates no equality conflict. This increases the matching size by one.

The following sequences of moves increase each base to size r. A tuple (i,j,R) means subdivide ij, change role R at j, keep the old edge color at i; R=V or M. Each color is absent in the chosen role just before the move, as the displayed vectors and cyclic edge colors verify.

| n | moves in order |
|---|---|
| 9 | (3,4,M); (5,7,V) |
| 11 | (3,5,V); (4,6,V); (7,9,V) |
| 13 | (3,6,V); (4,7,V); (8,9,V); (10,11,M) |
| 15 | (2,4,M); (3,7,V); (8,9,M); (11,13,V) |
| 17 | (3,4,V); (5,8,V); (6,9,M); (10,14,M); (13,15,M) |

Taking a prefix gives every integer matching size between ceil(r/3) and r. The listed certificates and the move conditions were checked directly by code, but all are finite explicit color assignments and can be verified by hand. This completes the proof.

## 6. Scope

This theorem gives exact Type 2/Type 3 classification for odd-order matching graphs, and shows the constant 2 multiplying the matching number in the general obstruction is best possible: for every m>=1, at n=6m+1 one has an n+1 coloring despite m only (n-1)/6. No further original-problem count is claimed. Section 10 of the [main manuscript](all-central-graphs-agent2.md) uses the globally distinct incidence colors in these block constructions (and selected small-order certificates) to transfer Type 2 to every graph with 3nu>=r. Section 11 of the main manuscript then resolves the remaining sparse range by one-vertex detachment, proving the exact classification for every G. The companion provides the matching-specific construction used by Section 10.
