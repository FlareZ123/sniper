# Sharp separator bound for tree metrics after terminal-component contraction

Agent 3, 2026-11-30. Candidate analytic partial theorem for Hak--Kozerenko Question 3. This strengthens the earlier tree-metric terminal theorem in a genuinely different direction: the original terminal distance matrix need not be a tree metric. No additional original-problem count.

## Statements

Let G be a finite connected simple graph, T a set of r>=2 distinct terminal vertices, S the sum of their ordinary graph pair distances, m=floor(r^2/4), A_r=(r^3-r)/6, and s the maximum number of pairwise disjoint terminal-free vertex sets each separating two terminals.

Let C_1,...,C_p be the connected components of G[T], with sizes a_i>=1. Contract each C_i to a terminal x_i, deleting loops and duplicate edges, obtaining H. Give a terminal weight zero and every other vertex weight one; an edge uv has length (w(u)+w(v))/2. In H no distinct terminals are adjacent. The terminal distances c_ij in this positive-length graph equal the minimum number of nonterminal vertices on an x_i--x_j path, and are positive integers for i!=j.

**Theorem 1.** If c is a tree metric, then S <= A_r + m s. In particular this holds whenever G[T] has at most three connected components, regardless of the number of terminals or their original distance matrix. More generally it holds for every p for which this contracted cost metric is a tree metric.

**Theorem 2.** The same sharp bound holds for every graph and terminal set with s<=1, without a tree-metric hypothesis or a restriction on p.

For every r>=2 and s>=0 the bound is sharp: take a path of r+s vertices whose r terminals occur in two contiguous groups of floor(r/2) and ceil(r/2) at the ends (for s=0, all vertices are terminals). Each of the s interior nonterminals is a singleton separator and no packing can exceed s. Each inserted nonterminal adds m to the pair-distance sum A_r of the original path.

## 1. Contraction and a general metric inequality

A terminal-free subset separates two terminals of G iff its image separates two distinct contracted terminals in H. This is because all terminal-component paths remain available upon deleting any such subset, and every contracted path lifts to a walk in G. Thus s is unchanged by contraction. If p=1 then s=0 and the ordinary distance sum is at most that of a path on r vertices: every connected graph has a spanning tree, and the Wiener index of an r-vertex tree is at most A_r (delete a leaf inductively; its sorted distances to the other vertices are at most 1,...,r-1).

For p>=2, fix a shortest weighted path P_ij in H for each unordered pair of contracted terminals. Such paths are simple because all edges have positive length. They use exactly c_ij nonterminal vertices. If an intermediate terminal x_h is visited then
    c_ih+c_hj=c_ij.
Since c has strictly positive distinct-terminal distances, for any three distinct terminals at most one can satisfy this betweenness relation. Call a triple strict if none does.

Choose lifts of the intercomponent/nonterminal edges of P_ij in G. For any u in C_i and v in C_j, connect these lifts inside each encountered component, using internal distances to the fixed entry and exit vertices. Endpoint components contribute their internal distances to their attachment vertices; each intermediate component C_h contributes at most a_h-1 internal edges. The contracted path has c_ij + 1 + (# intermediate terminals) edges. Consequently
    d_G(u,v) <= d_Ci(u,exit_i) + d_Cj(entry_j,v)
               + c_ij+1 + sum_{x_h internal on P_ij} a_h.
In any connected a-vertex graph, the sum of distances from a given vertex is at most a(a-1)/2, by the geodesic argument for sorted distances. Summing the display over each pair of components and including the within-component upper bounds A_(a_i) gives
    S <= sum_i A_(a_i)
         + (1/2) sum_{i<j} a_i a_j(a_i+a_j)
         + W_c + sum_{i<j} sum_{x_h internal on P_ij} a_i a_j a_h,
    W_c := sum_{i<j} a_i a_j c_ij.
Expand r^3=(sum a_i)^3. Then A_r equals the first two terms plus sum_{i<j<h} a_i a_j a_h. At most one of the three possible intermediate terms is charged for any triple, and no term is charged for a strict triple. Thus the useful general reduction is
    S <= A_r + W_c - Q,
    Q := sum_{strict triples {i,j,h}} a_i a_j a_h.             (1)
This needs no assumption on H or c. In particular the original problem reduces to proving W_c-Q<=m s for positive integral component weights summing to r; the subtraction of strict triples is essential, not a heuristic.

## 2. Parity-preserving projection for tree metrics

Suppose p>=2 and c is realized isometrically by a finite real metric tree R; retain its minimal subtree containing all contracted terminals. Root at x_1. Suppress unmarked degree-two points; each branch point has depth (c_1i+c_1j-c_ij)/2 for two terminal descendants in different branches, so all essential depths and edge lengths are half-integral. Subdivide to a half-unit grid. Terminal depths are integers. Call a grid node half-depth if its depth is a strict half-integer, and let h be their number.

We construct a nonexpanding map f:H->R fixing the contracted terminal embedding and mapping nonterminal vertices to half-depth nodes (terminals to integer-depth nodes). In the weighted metric of H, distance parity between vertices u,v is (w(u)+w(v))/2 modulo 1: every path length is an integer sum of internal vertex weights plus these endpoint contributions. In R the parity of the distance between grid nodes is the sum of their depth parities modulo 1 because twice the common-ancestor depth is integral.

Inductively assume some vertices, including all terminals, have been mapped with the required parity and nonexpansion. For a new vertex v, the closed balls of radii d_H(u,v) around the already mapped f(u) are pairwise compatible by the triangle inequality and nonexpansion. Closed subtrees in a real tree have the finite Helly property: root the tree, take the deepest of their nearest-root points, and pairwise intersection forces that point into every subtree. Thus the balls intersect. If a point in their intersection is interior to a half-grid edge, no ball boundary lies strictly within the edge, so both endpoints are in the intersection. If a grid node in the intersection has the wrong depth parity, its distances from all ball centers differ from their radii by at least 1/2 and are smaller, by the two parity formulas above. An adjacent grid node exists since R is nontrivial, is at distance 1/2, and lies in all balls. In every case there is a grid node of the required parity. Taking it for f(v) extends the map.

Each half-depth node z of R belongs to some terminal-to-terminal path, since R is the minimal subtree. Its fiber is a terminal-free separator. Indeed, any H-path between such terminals maps, by joining successive images with their tree segments, to a continuous walk crossing z. If neither endpoint of a segment is z, a segment with z in its interior and two nonterminal endpoints has length at least 2: their distances from z are positive integers. A segment with terminal and nonterminal endpoints has length at least 1/2+1=3/2. These exceed the respective H-edge lengths 1 and 1/2. There are no terminal-terminal edges. Therefore some path vertex maps to z, proving separation and nonempty fiber. Fibers of distinct nodes are disjoint, so
    s>=h.                                                    (2)

The use of nonterminal vertex cost and parity, rather than ordinary distance, is what permits the argument even when the ordinary terminal metric is not a tree metric.

## 3. Paying for the half-depth branch nodes

For positive integer branch weights b_1,...,b_d with sum r, define P_2=sum_{i<j} b_i b_j and P_3=sum_{i<j<k} b_i b_j b_k. For d>=2,
    P_2-P_3 <= floor(r^2/4)=m.                             (3)
For d=2 this is the balanced product bound. For d>=3, merging two weights x,y changes P_2-P_3 by xy(r-x-y-1)>=0, because at least one positive integer weight remains outside. Merge repeatedly to two weights. This proves (3) including all integer parity cases.

Compute W_c by the usual tree-edge cut formula: each half-unit edge separating terminal weight b from r-b contributes b(r-b)/2. Group these edges by their unique half-depth endpoint z. The branches of R-z contain terminal weights b_1,...,b_d, all positive (minimality of R), with sum r and d>=2 (leaves are marked terminals). Their incident-edge contribution is
    (1/2)sum_i b_i(r-b_i)=P_2(z).
By (3), this is at most m+P_3(z). Every triple of contracted terminals counted by P_3(z) has its tree median at z and its three vertices in distinct branches, so is strict. The weights of such a triple are exactly a_i a_j a_h. Every strict triple has a unique median, so is counted at most once as z varies (strict triples with integer-depth medians need not be counted). Thus
    W_c <= m h + sum_z P_3(z) <= m h+Q.
Combine (1) and (2) to obtain S<=A_r+m s. Every three-point metric is a tree metric by the three nonnegative half-perimeter arms, so the claimed p<=3 case follows. This completes Theorem 1.

## 4. Separator-packing number at most one, arbitrary metric

For any contracted terminal pair x_i,x_j the number c_ij is a lower bound for s. To see it, label each H-vertex v by the minimum number of nonterminal vertices on a walk from x_i to v (including v when nonterminal). Along a directed traversal of any edge, the label increases by at most 1 if entering a nonterminal, and by at most 0 if entering a terminal. Every x_i--x_j path therefore first reaches each integer level 1,...,c_ij at a nonterminal of that exact label. The corresponding nonterminal level sets are pairwise disjoint separators. This argument works with arbitrary p.

If p>=2 and s<=1, positivity forces every c_ij=1 (and s=1). All triples are strict. Equation (1) now says S<=A_r+P_2-P_3, where P_2,P_3 use the component sizes a_i. Apply (3), proving Theorem 2. The case p=1 was handled in Section 1.

## 5. Scope and remaining question

The proofs are analytic and require only elementary tree Helly, shortest paths, and integer cut weights. The exact inequality for all r when p<=3 is a new subclass, not a claim that the original arbitrary-r Question 3 is fully solved. The prior [ordinary terminal-tree metric theorem](tree-metric-and-small-packing-agent3.md) and [block-cactus theorem](block-cactus-separators-agent16.md) remain valid independent subclasses. The cost-metric reduction (1) applies even outside these classes, including non-tree metrics and separator packings s>=2. This next step has now been completed in [the four-component cost theorem](component-cost-four-separators-agent3.md), extending the sharp inequality to arbitrary four-component terminal-induced subgraphs. Novelty is provisional; source is Hak--Kozerenko arXiv:2611.17259v1, Q3, and no additional original problem is counted.
