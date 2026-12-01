# Bicyclic square PI maximum: proof of Conjecture 4.1 (candidate)

**Source:** Alex–Gutman–Heidari–Rostami, [On the square PI index of graphs](https://doi.org/10.47443/dml.2025.118), DML 16 (2025) 73–79, Section 4 p. 79, Conjecture 4.1 and Figure 4.1. The figure's five-vertex core is K_{2,3}, with all n−5 leaves incident to one of its degree-two vertices. The conjecture asserts uniqueness for n>=10. The argument below proves this for all n>=5; n=4 has only the diamond K_4 minus one edge. Source [PDF](https://www.dmlett.com/archive/v16/DML25_v16_pp73-79.pdf#page=7). PDF text/figure extraction retrieved; direct page screenshot failed with cache miss. This is a separate original conjecture from Problem 4.1, with independent review and external priority pending.

**Theorem.** For connected simple bicyclic G of order n>=5 (m=n+1), the unique maximizer of SPI is K_{2,3} with all n−5 leaves attached to one degree-two vertex. Its index is

    (n+1)(n²−2n+2) − (16n−56) = n³−n²−16n+58.

For n=5 the choice of attachment vertex is irrelevant because no leaves are attached.

## 1. Reduction to one leaf attachment

Let H be the 2-core of G, obtained by pruning degree-one vertices. Because G is connected and bicyclic, H is nonempty, connected, of minimum degree at least two, with t vertices and t+1 edges. Each pruned vertex belongs to a tree attached at a unique core vertex, and every pruned edge is a bridge. Write M=(n−1)²+1=n²−2n+2. Any bridge separating components of orders j,n−j contributes j²+(n−j)²<=M, with equality only if j=1 or n−1. For a core edge uv, the distances of a vertex in an attached tree to u and v differ just as those of its attachment vertex do. Replacing all attached trees by the same numbers of pendant vertices at their respective attachment vertices keeps core-edge contributions and makes all pruned edges contribute M. It increases SPI strictly if any pruned edge was nonpendant.

For a fixed core H let L=n−t and let l_r>=0 be numbers of leaves attached at r, summing to L. The vector of nearer-endpoint counts for all oriented core edges is affine in the vector (l_r). Its squared Euclidean norm is the core SPI contribution, hence convex. If L>0, the leaf distributions concentrated at single vertices are the simplex vertices, and every other distribution is their convex combination. Moreover the count vectors for two distinct concentration vertices r,s differ: on the first edge of a shortest r–s path, r is strictly nearer the first endpoint and s the second, so their L added leaves count in different coordinates. Strict convexity of the squared norm therefore implies that no distribution on two or more vertices can maximize. Thus every maximizer is obtained by concentrating all leaves at one root of H (or L=0).

## 2. Bound on the core size

For any edge uv, its nearer counts x,y are positive, with x+y<=n. If there is an equidistant vertex, x+y<=n−1 and x²+y²<=(n−2)²+1. If there is no equidistant vertex and both endpoints have degree at least two, each has a neighbor other than the opposite endpoint, which must be nearer it (otherwise it is equidistant); hence x,y>=2, so x²+y²<=(n−2)²+4. Every edge of H therefore has contribution at most (n−2)²+4=M−(2n−6).

Define the deficit D=(n+1)M−SPI. Every core edge incurs deficit at least 2n−6; all other edges have nonnegative deficit. If t>=7, then D>=8(2n−6)=16n−48>16n−56. But the claimed candidate has six core edges, of which two (incident to the degree-two root) have counts n−3,3 and four have counts n−2,2. Its total deficit is exactly 2(4n−16)+4(2n−6)=16n−56, with zero deficit on leaves. Thus t<=6 is necessary for an extremizer.

## 3. Complete small-core classification and exact comparisons

A connected minimum-degree-two bicyclic graph satisfies sum_v(deg(v)−2)=2. Either there is one degree-four vertex (two cycles meeting at that vertex), or two degree-three vertices. In the latter case contract maximal paths with internal degree-two vertices; the resulting two-vertex multigraph has degree three at each vertex, hence either three parallel connecting paths (theta) or a loop at each vertex and one connecting path (dumbbell). This classification covers all cores, including bridges within the core.

Theta lengths are positive, at most one is 1, and their sum is t+1. Figure-eight cycle lengths are at least 3 and sum to t+1. Dumbbell cycle lengths are at least 3 and connecting path length at least 1, with sum t+1. For 4<=t<=6 these yield precisely the nine rows below. The deficit of each rooted core is a polynomial An²+Bn+C. The table gives all distinct coefficient triples over its root vertices.

| Core | t | (A,B,C) |
|---|---:|---|
| theta(1,2,2) (diamond) | 4 | (1,10,−28), (2,4,−20) |
| theta(1,2,3) | 5 | (1,14,−45), (1,18,−65), (2,12,−60) |
| theta(2,2,2) (K_{2,3}) | 5 | (0,16,−56), (0,18,−66) |
| theta(1,2,4) | 6 | (1,30,−114), (2,18,−78), (2,22,−102) |
| theta(1,3,3) | 6 | (0,20,−72), (0,28,−120) |
| theta(2,2,3) | 6 | (1,26,−96), (1,28,−108), (2,22,−108) |
| figure-eight(3,3) | 5 | (2,4,−12), (2,12,−52) |
| figure-eight(3,4) | 6 | (1,10,−30), (1,18,−78), (1,22,−102), (1,26,−126) |
| dumbbell(3,3;1) | 6 | (2,8,−28), (2,20,−100) |

The table can be calculated directly by distances in the indicated cores: for edge uv with nearer counts x,y in H itself, if root r is nearer u, the deficit polynomial is

    0*n² + (2(t−x)−2)n + 2−(t−x)²−y².

If nearer v, exchange x,y; if tied, the polynomial is n²−2n+2−x²−y². Sum over the t+1 edges. This supplies a direct reproducible integer recipe for all entries; the accompanying script constructs the nine graphs from path/cycle lengths, computes distances by BFS, and reproduces every coefficient triple.

In each row, subtract the candidate deficit 16n−56. For every listed triple A>=0, at n0=max(5,t) the difference An0²+(B−16)n0+C+56 is nonnegative, and its derivative 2An0+B−16 is nonnegative. Thus the difference is nonnegative for all n>=n0. It is strictly positive except (0,16,−56), and the K_{2,3} degree-three root at n=5 (where attachment does not occur). The triple (0,16,−56) belongs exactly to its degree-two vertices, which are mutually automorphic. Consequently this proves uniqueness for all n>=5, not merely the conjectured n>=10.

## 4. Reproducibility and scope

The analytic size cutoff and path-suppression classification make the table complete for all n. The [checker](../sims/bicyclic_max_check.py) constructs these nine cores explicitly, checks the table and polynomial comparisons (not just numerical evaluation up to a finite order), and checks the theorem against all connected bicyclic graphs in the Graph Atlas. It is a small independently reproducible finite part of the proof.

The leaf-concentration reduction holds for every fixed positive cyclomatic number, not just two; a further finite-core maximum reduction for arbitrary fixed r is recorded separately if developed. This conjecture is distinct from Problem 4.1 and no verified-count increment is claimed yet.
