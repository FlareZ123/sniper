# Exact high-girth extrema for K5 minus an edge

Agent 4, 30 November 2026. Companion to the all-girth K5-free and K3,3-free extremal theorems. The excluded-minor classification is classical: G. Ding and C. Liu, *Excluding a small minor*, Discrete Applied Mathematics 161 (2013), Theorem 3.3, https://www.math.lsu.edu/~ding/smallgraphs.pdf (Wagner's 1960 theorem), and Wood–Woodall's formulation cited in https://doi.org/10.1016/j.dam.2022.08.006. This manuscript gives the consequent exact metric/rank optimization, not a new structural minor theorem. It is an independently developed candidate companion, not a separately counted solution to a named original conjecture.

## 1. Statement

Let F=K5-e, where e is one edge. For a connected simple F-minor-free graph of girth at least g>=3 and positive cycle rank r=m-n+1, the minimum number of edges is

    g=3: M_3(r)=1+ceil(5r/3).
    g>=4: M_g(r)=ceil(g(r+1)/2) if 4 does not divide r;
                  gr/2+h_g if 4 divides r,

where

    h_g = ceil(3 ceil(3g/2)/2)-2g
        = k, k+1, k+1, k+2 for g=4k,4k+1,4k+2,4k+3, respectively.

Set N_g(0)=1 and N_g(r)=M_g(r)-r+1 for r>=1. At every n>=1 the exact maximum is n-1+max{r>=0:N_g(r)<=n}.

In the real metric setting, with positive edge lengths and girth at least any real g>0, the minimum total length at positive rank r is g(r+1)/2 if 4 does not divide r, and g(r/2+1/4) otherwise.

In particular, at every integer girth g>=4 the limiting edge-to-vertex density is g/(g-2), but the rank-four residue has a strictly smaller finite-order surplus. This is different from the rank-six exception for K3,3-minor-free graphs and the different slope for K5-minor-free graphs.

## 2. Structural reduction

The 3-connected F-minor-free simple graphs are wheels (rim length at least three, including K4), the triangular prism, and K3,3. All except K3,3 are planar. This is exactly the cited Wagner classification.

We will use positive real or integer weighted multigraphs, allowing loops and parallel edges and treating these as cycles of lengths one and two in the core. The F-minor exclusion is imposed on the graph; subdivision and suppression of degree-two vertices preserve it since F has minimum degree at least three. In particular a subdivision cannot create an F minor: for a degree-two subdividing vertex in a branch set, either that set contains an original vertex, or its external adjacency has size at most two, impossible for an F vertex. Parallel edges and loops have no effect on simple-minor exclusion.

All gluing constructions below take clique-sums of order at most two, which preserve exclusion of a 3-connected minor. For clarity, if a minor model meets both strict sides of a clique separator S of size at most two, at most |S| branch sets meet S; deleting those vertices from the 3-connected minor leaves it connected, so all other branch sets lie on one side. Restrict the model to that side, using the clique edges to connect any boundary branch sets and retain their mutual adjacency. Thus the minor would already occur on one side.

## 3. The K3,3 metric block, exactly

Write the edge lengths of K3,3 as a positive 3-by-3 matrix, with row sums t_1,t_2,t_3 and total L. For any two rows the three four-cycles sum to twice the sum of those two rows. Therefore 2(t_i+t_j)>=3g. Summing over the three row pairs gives L>=9g/4. For integer lengths, first round t_i+t_j>=ceil(3g/2), then sum and round again:

    L >= ceil(3 ceil(3g/2)/2) = 2g+h_g.

At real lengths all nine edges of length g/4 attain the first bound. At integer g>=4 write g=4k+s with k>=1 and 0<=s<4. The following matrices attain the integer bound and contain an edge of length exactly h_g (needed for the subsequent gluing).

- s=0: all entries k.
- s=1: k everywhere, with one additional unit on each diagonal entry.
- s=2: rows (k,k,k+1), (k+1,k+1,k), (k+1,k+1,k).
- s=3: start with k+1 everywhere, subtract one at entries (1,1) and (2,2), add one at (1,2).

For s=1 each two-by-two submatrix contains at least one diagonal entry. For s=2 any two-row/two-column sum is at least 4k+2. For s=3 the only two-by-two submatrix containing both subtracted entries also contains the increased entry, so every two-by-two sum is at least 4(k+1)-1. These verify all four-cycles. A six-cycle has length at least 6k, sufficient for s<=2 and k>=1; for s=3 at most two of its six edges have length k, hence its length is at least 6k+4>=g. There are no other possible cycle lengths in K3,3.

For g>=4 the resulting integer h_g satisfies 1<=h_g<=g/2 and 2h_g>=g/2, by the four displayed residues. The real h=g/4 has the analogous inequalities.

## 4. A general residue-exception lemma

The following argument isolates the mechanism common to this and the K3,3-free theorem. Fix a minor-closed graph class closed under suppressing degree-two vertices, an integer d>=2, and real c=g/2. Suppose every simple 3-connected metric graph in the class of positive rank r and girth at least g has excess E=L-cr at least f(r), where

    f(r)=h if r is a positive multiple of d, and c otherwise,

for some h satisfying 0<h<=c and 2h>=c. Suppose allowable lengths are all positive reals, or positive integers; choose 0<eps<=h (eps=1 in the integer setting). Then the same lower bound holds for every connected metric graph of positive rank in the class.

Proof by lexicographic induction on (rank, vertices plus edges). For rank zero use E=L>=0; rank one contains a cycle, so E>=c. Suppress degree-two vertices and delete leaves, reducing size without increasing total length or changing rank. A loop of length >=g can be deleted at cost at least g, decreasing rank one, so its restoration contributes at least c to excess.

If there are parallel edges, delete the longer one of length b, leaving the shorter of length a, with a+b>=g and b>=c. If the reduced rank is not a positive multiple of d, the old excess is already at least c. Otherwise, write that rank as r'. Its excess is at least a: deleting the shorter edge, if nonbridge, gives rank r'-1 not divisible by d, excess at least c, and restoring it adds a-c. If a bridge, deletion produces two smaller-rank or smaller-size graphs with nonnegative excess, and restoration contributes a. Thus restoring the longer parallel edge gives excess at least a+b-c>=c.

A cutvertex decomposes excess additively. If both sides have positive rank the sum is at least 2h>=c; if one side has rank zero, apply the same bound to the smaller remaining graph with the original rank. We may therefore assume a simple 2-connected graph of minimum degree at least three.

For a proper two-vertex separator u,v split into connected edge-disjoint sides G1,G2, each with a nonempty strict interior, assigning a possible actual uv edge to just one side. Each strict-side component meets both u,v because the graph is 2-connected, and both sides have positive rank (a tree with only u,v of possible degree less than three would be a path, contradicting minimum degree three at its interior). Write r_i,L_i,E_i,d_i for rank, length, excess, terminal distance. Then

    r=r1+r2+1, E=E1+E2-c, d1+d2>=g.

The two terminal paths certify the last inequality. Augment each side by one terminal edge of length a_i=max(eps,g-d_i). It preserves girth, and its simple underlying graph is a minor of the original graph since a terminal path in the other side can be contracted to an edge. In the integer case a_i is an integer. The augmented rank r_i+1<r, so induction gives

    E_i >= c+f(r_i+1)-a_i.

If neither r_i is divisible by d, E1+E2>=2c. If one is divisible by d and the other is -1 modulo d, the total rank is divisible by d and E1+E2>=h+c suffices. In every remaining case with a divisible side, both augmented ranks are nonmultiples of d. Consequently E_i>=g-a_i=min(d_i,g-eps). If d1,d2<=g-eps, their sum gives E1+E2>=g. Otherwise one excess is at least g-eps and the other at least h>=eps, giving the same. Hence the total E is at least c. This handles all cuts and contradicts a minimal counterexample, because the remaining graph is simple and 3-connected. QED.

## 5. Apply the lemma and attain every rank, g>=4 or real

A connected planar metric graph of positive rank r has r+1 faces, each with boundary length at least g. For a 2-connected graph this is immediate; bridges, if any, occur twice in boundary walks but each face of a graph with a cycle still contains a cycle in its boundary. Hence L>=g(r+1)/2 and E>=c. The only other simple 3-connected F-free graph is K3,3 at rank four. Section 3 gives its lower excess h=h_g (integer) or h=g/4 (real). The lemma with d=4 applies. For integer r not divisible by four, round L>=g(r+1)/2 up. At multiples of four gr/2+h_g is integral.

For sharpness first construct rank 4t, t>=1, by taking t copies of the optimizing K3,3 block of Section 3 and sharing the selected edge of length h in all copies, identifying its endpoints. This is a clique-sum along the single edge before expansion to paths. Every cycle within a block has length >=g. A cycle using two blocks away from the shared edge is a union of terminal paths, each of length >=g-h (because the shared edge closes it to a cycle), so has length >=2(g-h)>=g. Every simple cycle meeting multiple blocks is of this form. Each new copy increases rank by four and adds length 2g; the total is 2gt+h.

For r=4t+s, s=1,2,3, construct a planar rank-s block of exact length ceil(g(s+1)/2) in the integer case or g(s+1)/2 in the real case:
- s=1: a cycle of length g.
- s=2: a theta graph, with paths of lengths floor(g/2),ceil(g/2),ceil(g/2) in the integer case, or three lengths g/2 in the real case.
- s=3: K4 with opposite-edge pairs assigned lengths A,B,C summing to g, each at most g/2. For integers use A=floor(g/2), B=1, C=g-A-1; for reals use A=g/2 and B=C=g/4. Triangles have length g and four-cycles use two of the weights twice, hence have length >=g.

These blocks are F-free and each has a segment of length h on some edge or thread (h<=floor(g/2) in the integer case). Subdivide that edge as needed to make this segment a single distinguished weighted edge; endpoints are distinct and all resulting lengths positive, dropping zero-length pieces when the segment reaches an endpoint. Glue this edge to the selected edge of the K3,3 block chain. The same terminal-cycle argument preserves girth and the clique-sum preserves minor exclusion. Total rank is 4t+s and the total length is

    2gt+h + ceil(g(s+1)/2) - h = ceil(g(4t+s+1)/2)

for integers, and the same without ceilings for real lengths. If t=0 simply use the planar rank-s block. Every integer construction expands to a simple graph: the initial simple block cores share one edge, and every remaining weighted edge is subdivided into its own path. For theta or cycle metric multigraphs use their simple subdivisions; since g>=4 the non-shared paths have length at least two, so no duplicate unit edges arise.

## 6. Girth three: a different slope

For all connected simple F-free graphs of order n>=2,

    m <= (5n-8)/2.

This can be proved directly by induction on order using the 3-connected classification. For n=2 it is exact, for n=3 it follows from m<=3. At a cutvertex split into two connected smaller graphs (orders at least two); their bounds add to (5n-11)/2. In a 2-connected graph with a two-vertex cut, augment both sides by the possible missing separator edge, obtaining smaller minor-free graphs as before. Their orders add to n+2; their edge counts add to at least m+1, hence m<=(5(n+2)-16)/2-1=(5n-8)/2. A remaining 3-connected graph is a wheel (rim length l>=3, n=l+1,m=2l, and 2l<=(5l-3)/2), or one of the two six-vertex nine-edge graphs, which also satisfy the bound. Thus the inequality holds. Substitute n=m-r+1 to obtain 3m>=5r+3, so m>=1+ceil(5r/3).

For sharpness write r=3t+s, s=0,1,2. Take t K4 blocks sharing a common edge, and if needed glue along that edge a triangle (s=1) or diamond K4-e (s=2). When t=0 just use the corresponding residual block. The cycle rank is r and the edge count is 1+5t+2s=1+ceil(5r/3). F exclusion follows from the 2-clique-sum property. This recovers the classical extremal density 5/2 and explains why g=3 cannot be included in the integer g>=4 formula.

## 7. Exact order and status

At positive rank the least order is M_g(r)-r+1. Every greater order is realized at that rank by appending leaves, and rank zero by a tree. Any graph maximizing edges at a fixed positive order can be made connected by joining components with bridges, preserving girth and F exclusion. Invert the rank thresholds to obtain the asserted all-order formula, including orders below the girth.

The proof is analytical and uniform in rank and girth. The generic residue-exception lemma is reusable for other classes with a single exceptional rank (or its positive multiples). Classical structural inputs and ordinary-girth density should not be claimed as novel. Scoped searches for the all-girth K5-e-minor-free rank extremum did not locate the full formula; independent mathematical review and source-priority assessment remain necessary. No verified-count increment.
