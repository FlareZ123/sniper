# Sharp weighted higher-terminal packing bound for metric floor distances

Agent 12, 2026-11-30. **Candidate partial theorem** for the packing direction of Hak--Kozerenko Question 3 (arXiv:2611.17259v1). No restrictions on the number of terminals or the packing number. Independent review and scoped novelty assessment pending.

## Statement

Let G be a finite connected graph, L=k+1 with integer k>=1, rho the maximum size of a set of vertices at pairwise distance >=L, and T a terminal set. Put q_ij=floor(d_G(i,j)/L). Suppose q, restricted to T, satisfies all triangle inequalities (zero distance between distinct terminals is allowed). Then for every nonnegative integer weight x_i on T, with r=sum_i x_i,

    W(x) = sum_{i<j} q_ij x_i x_j <= (rho-1) floor(r^2/4).

In particular for distinct unit-weight terminals the conjectured distance bound follows:

    sum_{i<j} d_G(i,j) <= L(rho-1) floor(r^2/4)+k binom(r,2).

This covers all terminal sets whose pair distances share a common remainder modulo L. Indeed, if d_ij=Lq_ij+s for distinct i,j, ordinary triangle inequalities give L(q_ij-q_ih-q_hj)<=s<L. More generally it suffices that the residues satisfy s_ih+s_hj-s_ij<L for all distinct triples. For k=1 every terminal set contained in one part of a bipartite graph qualifies. The result does not assume the original terminal metric is a tree metric; for instance the four equally spaced corners of a sufficiently subdivided 4-cycle qualify and their metric violates the four-point tree condition.

## 1. Subdominant rooted tree in floor units

Adapt the rooted subdominant tree construction from [the separator theorem](exact-general-separators-agent38.md), using q itself rather than the component-cost metric. Choose any support U of at least two pairwise q-positive labels and choose a root a in U. Let h_i=q_ai for i!=a, and g_ij=(h_i+h_j-q_ij)/2. Triangle inequalities ensure 0<=g_ij<=min(h_i,h_j). Let J be a maximum-weight spanning tree on U minus a with edge weights g_ij (a single vertex if |U|=2).

For i!=j let G_ij be the minimum weight along the unique J path, and G_ii=h_i. The maximum spanning tree exchange property gives G_ij>=g_ij; also G_ij<=min(h_i,h_j). The bottleneck inequality G_ij>=min(G_ih,G_hj) follows by considering the two J paths. Glue intervals [0,h_i] at common depths up to G_ij. The identifications are transitive and the resulting finite real tree R has all essential depths half-integral. Every point has a unique downward path to the common root; branches do not rejoin after splitting. The terminal images are endpoints, with d_R(a,i)=h_i and d_R(i,j)=h_i+h_j-2G_ij<=q_ij. Labels may coincide in R; that does not cause a problem. The tree is the union of root-to-terminal segments.

Scale R by L to a tree R_L. The resulting terminal map is nonexpanding from G, because Lq_ij<=d_G(i,j). It need not preserve the *original* distances from a; this is precisely why we will use a grid-surjectivity argument rather than assume that images of original geodesics are geodesics.

## 2. Nonexpanding extension and integer-grid surjectivity

The following elementary statement also applies to nonisometric initial terminal maps. If a nonexpanding terminal map into a real tree with half-integral branch/endpoint depths sends all chosen terminals to integral-depth nodes, it extends to a nonexpanding map of the entire graph into its integral-depth grid.

Subdivide the tree at all half-integer depths. For a new graph vertex v, take the closed balls around the images of every already mapped vertex u with radii d_G(u,v), which are integers. Every pair of balls intersects by the triangle inequality and nonexpansion. Closed subtrees in a real tree satisfy finite Helly: root the tree, choose the deepest of the nearest-root points of these subtrees, and pairwise intersection forces that point into every subtree. Hence the balls have a common point. If it is strictly inside a half-grid edge, distances from integral-depth centers vary linearly on that edge and cannot attain an integer strictly inside, since endpoint values are multiples of 1/2 differing by 1/2. Both endpoints therefore remain in every ball. At a grid node with half-integral nonintegral depth, the distance to every integral-depth center is a strict half-integer (all common ancestor depths are half-integral); it is at least 1/2 below every integer radius. An adjacent integral-depth node lies in every ball. The tree is nontrivial, so such a neighbor exists. This gives an integral-depth image for v and proves the extension by induction.

Apply to R_L, whose essential depths remain half-integral because L is an integer. It is also important that the extension is surjective onto the integral-depth grid of R_L. Any nonendpoint grid node z lies on a root-to-terminal path, and the endpoints are images of actual vertices. If no graph vertex maps to z, a graph path between these two chosen vertices must contain an edge whose image segment crosses z strictly between its endpoints: otherwise its image walk could not connect opposite components of R_L minus z. Distances from integral-depth images to the integral-depth z are integers (the twice-common-ancestor depth is integral). Both distances are positive, so that segment has length >=2, contradicting the nonexpanding image of a graph edge of length one. Thus z has a preimage. Grid endpoints already do. This proof works even when no original geodesic maps to a geodesic in R_L.

## 3. Exact packing from the rooted tree

In R_L select every distinct tree point at a depth mL for integers m>=0. These are integral-depth grid nodes and each has a preimage in G. Points at different selected depths are separated by at least L. Two distinct points at the same selected depth mL have lowest common ancestor of depth <mL, and all essential depths in R_L are multiples of L/2. Thus their common ancestor has depth at most (m-1/2)L and their distance is at least L. Nonexpansion means any one preimage per selected point is an L-separated set in G.

At each positive integer depth m in the unscaled R, points correspond to the components of the forest obtained from J by retaining labels h_i>=m and edges g_ij>=m. Every retained edge has both endpoints active. Hence the count of selected points equals one for the root plus the sum of active vertex counts minus active edge counts:

    1+sum_{i!=a} h_i - sum_{ij in J} floor(g_ij) <= rho.     (1)

This is the key exact packing inequality. It holds for every subset U and any root a therein, with the original packing number unchanged.

## 4. Weighted-centroid peeling

A q-zero pair has equal distances to all other labels by triangle inequalities, so merge its multiplicities without changing W or r. We can thus work on pairwise q-positive support; zero or singleton support is trivial. Induct on the total nonnegative integer weight r. Choose a and J as above. Take a weighted centroid b of J with weights x_i: every component of J minus b has weight at most (r-x_a)/2. Such a centroid exists by repeatedly moving into any overweight component; the backward component is then not overweight, so finiteness forces termination.

Orient J away from b. Write D=h_b=q_ab and u_e=h_i-floor(g_pi) for e=p->i. These are nonnegative integers. By (1),

    D + sum_e u_e <= rho-1.                               (2)

Define phi_i=h_i+q_bi-D for i!=a; phi_b=0. The triangle inequality in q gives

    phi_i-phi_p <= h_i-h_p+q_pi
                 = 2(h_i-g_pi) <= 2u_e.

Telescoping along each b-to-i path and summing with weights x_i gives

    sum_{i!=a} x_i phi_i <= 2 sum_e w_e u_e
                         <= (r-1) sum_e u_e,

where w_e is the descendant weight of e, at most (r-x_a)/2 <= (r-1)/2 by the centroid condition and x_a>=1. Remove one unit of weight from a and b, yielding y=x-e_a-e_b of total r-2. The exact expansion is

    W(x)-W(y) = (r-1)D + sum_{i!=a,b} x_i phi_i
              <= (r-1)(D+sum_e u_e)
              <= (r-1)(rho-1).

The induction hypothesis applies to y on its possibly smaller support, since triangle inequalities are hereditary and (1) always uses the same original graph G. Using floor(r^2/4)-floor((r-2)^2/4)=r-1 proves the result for all integer weights. No continuous-to-integer rounding is needed.

## 5. Relation to the unresolved case

The earlier [tree-metric result](tree-metric-and-small-packing-agent3.md) assumes the original terminal metric is a tree metric; our condition is that the *floor-scaled* metric is a pseudometric. The classes are complementary, not nested in general. Our proof uses the rooted projection idea of Agent 38 but the new integer-grid packing count (1) replaces its separator count and strict-triple penalties. This is a purely analytic weighted result, uniform in r and rho, and includes non-tree terminal metrics.

For general terminal sets, q may fail a triangle inequality by one; e.g., three consecutive vertices of a path with L=2 have q=0,0,1. After separated-support compression, positive examples of this defect still exist (distances 3,3,6 with L=2). The assumption cannot simply be dropped from the proof: both the nonexpanding root projection and the increment inequality in Section 4 use the exact q triangle inequalities. The general packing direction of Question 3 remains open. Novelty is provisional; Dankelmann's 2010 average-distance paper (DOI 10.1016/j.disc.2010.05.006) is related but the full text was inaccessible in the scoped search.
