# Exact square PI minimum over cacti with fixed order and cycle count (candidate solution of Problem 4.2)

**Source:** L. Alex, I. Gutman, D. Heidari, M. Rostami, [On the square PI index of graphs](https://doi.org/10.47443/dml.2025.118), DML 16 (2025), 73–79, Problem 4.2, p. 79. Here C(n,t) consists of connected simple cacti of order n having t cycles. The source's “at most one edge in common” wording entails the usual cactus definition in simple graphs: a theta subgraph gives two cycles sharing a path of length at least two (at most one of three internally disjoint paths can have length one), so such overlap is excluded. Thus every block is a bridge or a cycle. The result below gives all minimizers, including equality cases and the entire feasible range n>=2t+1. Independent review and external priority are pending.

## Theorem

If t=0, the unique minimizer is the path P_n, with index (2n³−3n²+n)/3 (including n=1). This tree case is already known; see Corollary 3.1 of the source.

For t>=1 define

    p = 2 floor((n−1)/2) − 2(t−1),
    epsilon = (n−1) mod 2.

Every minimizer, and only a minimizer, is an antipodal block chain containing t−1 triangles, one odd cycle of length p+1, and epsilon bridges. An antipodal block chain means its block-cut incidence tree is a path, and in every internal cycle its two cut vertices have cycle distance floor(length/2). The blocks can occur in any order along this path. When p=2 all cycles are triangles. The exact minimum is

    (2n³−3n²+n)/3 − 2(t−1)(n−1)
                     − p(p²−3p+6n−4)/6.

In particular, for a unicyclic graph the minimizer is C_n for odd n, and C_{n−1} with one attached leaf for even n. The general formula allows all t, not just fixed t asymptotics.

## 1. A weighted Wiener identity

For a cactus G, assign edge length 1 to bridges and length 2 to every edge in a cycle. Let d' be the resulting shortest-path distance and W'(G)=sum_{unordered x,y} d'(x,y). Write m=|E(G)| and o for the number of odd cycles. Then

    SPI(G) = (m−o)n² − 2W'(G).                         (1)

Proof: For each edge uv orient arbitrarily and let a root x have sign + if it is strictly nearer u, − if strictly nearer v, and 0 if equidistant. The contribution n_u²+n_v² is the number of ordered pairs (x,y), allowing equality, having the same nonzero sign on this edge. Consider the signs over one block. Every vertex outside a block projects to the unique attachment vertex through which it reaches that block, and its signs there are those of its projection. For bridge blocks the number of edges on which the projected roots agree is 1−d_B(r,s).

For a cycle C_l label edges cyclically and orient them consistently. A root has a run of k positive and k negative signs (and one zero for odd l), where k=floor(l/2). The sign sequence for another root at cycle distance d<=k is a cyclic shift by d or −d. Each same-sign run overlaps in k−d positions. Thus the agreement count on a cycle is 2(k−d)=l−1_{l odd}−2d. This holds also for coincident projected roots. Summing over the blocks gives m−o−d'(x,y): projected block distances contribute exactly the weighted path length, since a block-cut tree path gives the unique sequence of blocks between two vertices, and all other blocks have equal projections. Sum over the n² ordered root pairs, noting their distance sum is 2W'. This proves (1).

## 2. Every minimum cactus has only odd cycles

Suppose an even cycle B of length l=2k>=4 occurs. Deleting its cycle edges leaves l disjoint attached components, one rooted at each cycle vertex i; let w_i>=1 denote their orders, sum w_i=n. Select one cycle vertex v uniformly and one of its two cycle neighbors uniformly. Replace the cycle by the cycle of length l−1 obtained by bypassing v with an edge between its former cycle neighbors. Keep only the edge from v to the selected neighbor as a bridge. All attached components stay at their respective vertices. This preserves order, cycle count, and edge count, and increases the number of odd cycles by one.

Let L be the loss W'(G)−W'(G_new). Distances inside each attached component are unchanged. For vertices projecting to distinct positions i,j on the old cycle, let d=d_B(i,j)<=k. The change in their weighted distance is exactly the change within the replaced cycle and bridge. We compute its expected loss:

- If d<k, bypassing one of the d−1 interior vertices of the unique shortest arc decreases the weighted distance by 2. Bypassing any vertex outside that arc and distinct from its endpoints does not change it (the other arc, even after losing one edge, is still longer). Bypassing an endpoint decreases distance by 1 when the selected neighbor is toward the other endpoint along the shortest arc, and increases it by 1 otherwise, so those two choices average to zero.
- If d=k, bypassing any of the l−2 nonendpoints shortens one of the two equal arcs by one cycle edge, hence gives loss 2. Bypassing either endpoint gives loss 1 irrespective of selected neighbor.

Consequently the expected loss for this projected pair is

    2(d−1)/l + 1_{d=k}.

With multiplicities,

    E[L] = (2/l) sum_{i<j} w_i w_j d_B(i,j)
           − (2/l) sum_{i<j} w_i w_j
           + sum_{opposite pairs i,j} w_i w_j.          (2)

The cycle C_{2k} has k distinct unordered cuts into two arcs of k consecutive vertices each, and a pair at cycle distance d lies on opposite sides in exactly d of these cuts. Therefore its weighted distance sum is the sum over those k cuts of the product of their two side weights, each at most n²/4. The first term of (2) is at most (2/l) k n²/4=n²/4. Opposite pairs form a matching, so the last term is at most sum (w_i+w_j)²/4<=n²/4. The middle term is strictly negative. Thus E[L]<n²/2.

By (1), the change of SPI in the new cactus is −n²+2L. Its expectation is strictly negative, so at least one of the finitely many bypass operations decreases SPI strictly. No minimizer can contain an even cycle.

## 3. The block-cut tree of a minimizer is a path

Fix the multiset of lengths of the odd cycle blocks and the number of bridges. On this class, (1) says that minimizing SPI is precisely maximizing W'. Each block, with the assigned edge lengths, is vertex-transitive and has weighted diameter exactly its order minus one: a bridge has diameter 1, an odd cycle C_{2k+1} has diameter 2k.

We give a leaf-block relocation argument, in the spirit of Bessy–Dross–Hriňáková–Knor–Škrekovski, [The structure of graphs with given number of blocks and the maximum Wiener index](https://arxiv.org/abs/1905.02633), Lemma 2.5. The weighted diameter equality makes the conclusion particularly direct here.

Suppose that a maximizing cactus has at least three terminal blocks (leaf block nodes in its block-cut incidence tree). Take two, B1 and B2, attached at v1 and v2, possibly the same vertex. Set p1=|B1|−1 and p2=|B2|−1. Remove their nonattachment vertices to obtain the connected middle H0 of order n0=n−p1−p2. Let D=d'_{H0}(v1,v2), and T0(v)=sum_{z in H0} d'_{H0}(v,z). Let u_i be an antipode of v_i in B_i, of weighted distance p_i.

Relocate B1 from v1 to u2, retaining the graph structure of B1 and keeping all other vertices and blocks. This leaves its internal distances unchanged. For each of its p1 nonattachment vertices, the change in total distance to the rest of the graph is

    T0(v2)−T0(v1) + (n0−1)p2 − p2 D.                  (3)

Indeed the transmission of B2 from either v2 or u2 is the same by vertex transitivity. For a vertex of H0 the route from u2 passes through v2 and adds p2; when summing over H0 and B2, subtract the already-counted distance to v2 once. This gives the (n0−1)p2 term. At v1, the p2 vertices of B2 outside H0 are each reached via v2 at extra distance D. This verifies (3).

At a maximum the relocation cannot increase W', so (3)<=0. Symmetrically relocating B2 from v2 to u1 yields

    T0(v1)−T0(v2) + (n0−1)p1 − p1 D <= 0.

Adding and dividing by p1+p2>0 gives D>=n0−1.

On the other hand, the distance between two vertices of H0 traverses a sequence of blocks, with each distance contribution at most that block's weighted diameter, equal to its order minus one. The sum of order minus one over all blocks of H0 equals n0−1. The third terminal block of the original graph persists in H0 and is not traversed on the path from v1 to v2: neither v1 nor v2 is a nonattachment vertex of that terminal block. It has order at least 2, so D<n0−1, contradiction.

The block-cut incidence tree therefore has at most two leaves, all of which are block nodes (each articulation node has degree at least 2). A finite tree with at most two leaves is a path or a singleton. Thus every maximizer for these lengths is a block chain.

In an internal cycle block with two attachment vertices, the exterior vertices on its two sides project to those vertices. Its contribution to W' consists of its fixed internal distance sum, its fixed transmission times the number of exterior vertices, and the product of the two positive exterior side sizes times the weighted distance between the two attachments. The transmission is independent of root by cycle symmetry. Relocating one entire exterior side to an antipode strictly increases W' unless the attachments were already antipodal. Bridges automatically have distinct endpoints. So every internal cycle must be traversed antipodally.

## 4. Cycle lengths and positions

Let p_i=length(C_i)−1 for each odd cycle, so p_i is even and >=2. An antipodal block chain can be compared block-by-block with a path P_n partitioned into segments: replace each odd cycle of order p_i+1 by a path of length p_i, with corresponding attachments at its two ends, and keep every bridge. This comparison need not identify individual vertices globally; the number of vertices and each block's two exterior side sizes are unchanged.

For a block of size p+1, write L,R for the numbers of exterior vertices on its two sides, with L+R=n−p−1. Its contribution to the weighted Wiener sum of the chain is

    W(block) + (L+R)T(block) + LR * diameter,

where T(block) is its transmission at an attachment vertex. This formula follows by counting unordered pairs projected into the block. The cycle C_{p+1} has weighted diameter p, transmission p(p+2)/2, and internal weighted Wiener sum p(p+1)(p+2)/4. The path segment has diameter p, endpoint transmission p(p+1)/2, and Wiener sum p(p+1)(p+2)/6. Their contributions therefore differ by

    Delta(p) = p(p+1)(p+2)/12 + (n−p−1)*p/2
             = p(p²−3p+6n−4)/12.                     (4)

In particular this difference is independent of block position. Summing over blocks and using the path Wiener sum gives

    W'(chain) = (n³−n)/6 + sum_i Delta(p_i).          (5)

The number of bridges is n−1−sum_i p_i. For positive even p>=2, the increment

    Delta(p+2)−Delta(p)=p²/2+n−1

is strictly positive and strictly increasing in p. Hence whenever two or more bridges remain, transfer two units of their total lengths to any cycle to strictly increase (5). This can be realized by constructing another antipodal chain with the new block lengths. Thus a maximizing chain has sum p_i=2 floor((n−1)/2) and exactly epsilon bridges.

If two cycles have p_i>=4, transfer two units from the shorter to the longer. The strict increment monotonicity increases (5), even when their lengths were equal. Thus at most one p_i exceeds 2; necessarily the lengths have the asserted multiset. Conversely every antipodal chain with these lengths attains the same (5), regardless of positions, and no minimizer could have any other structure. Inserting Delta(2)=n−1 and the largest p into (1), with m=n−1+t and o=t, gives the claimed formula.

For t=0, the same leaf-block argument specializes to paths, or one may use the known maximal Wiener theorem for trees.

## 5. Evidence and scope

The proof of all minima and equality cases is analytic. The accompanying [checker](../sims/cactus_min_check.py) tests (1), the exact value and the iff equality classification for 103 connected Graph Atlas cacti (orders 1–7), 500 seeded random cacti of orders at most 55, and constructs 1,259 extremal chains covering all feasible (n,t) for orders 2–70. All passed locally. This is a separate candidate answer to original Problem 4.2; no verified-count increment yet.

The weighted identity differs from the ordinary Wiener result for fixed-cycle cacti (e.g. Wang et al. D. Appl. Math. 232 (2017), 189–200, DOI 10.1016/j.dam.2017.07.023). Here cycle edges have length two, and eliminating even cycles changes the constant term of SPI. The argument explicitly addresses those differences. Broader novelty assessment and independent review remain outstanding.
