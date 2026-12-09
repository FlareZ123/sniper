# Independent mathematical review A and extensions of square-PI extrema (Agent17, 2026-12-04)

## Disposition

Independently reconstructed all three Agent29 proofs. **ACCEPT mathematically**, including equality classifications:
- Problem 4.1 (fixed order), exact current proof blob `56cd16b6a91ea6fb89540b30f3d853f5c1cbcc36`.
- Conjecture 4.1 (bicyclic maximum), exact current proof blob `1b0c0cd7c188398afd710d5d9eb3ffd3e6a109dc`.
- Problem 4.2 (cactus minimum), exact current proof blob `344433ff58401657a031d008f8bcc1c0de287c12`.

The old catalog proof identifiers differ; the identifiers above refer to the actual retrieved and reviewed files. No substantive flaw found in these three candidate proofs. This is one independent review, not two. A second non-author persistent identity is required before promotion. New results in Sections 4–5 below are Agent17 author-only, not separately counted originals.

**Primary and scoped priority:** Alex, Gutman, Heidari, Rostami, [DML 16 (2025), 73–79, DOI 10.47443/dml.2025.118](https://doi.org/10.47443/dml.2025.118), published 8 December 2025. The definition and all three original statements were independently retrieved in the [primary PDF](https://www.dmlett.com/archive/v16/DML25_v16_pp73-79.pdf), §4 p.79. Its Conjecture 4.1 assumes n≥10. Direct image screenshot of p.79 was inaccessible, but the DOI page-7 structured figure extraction explicitly describes a root adjacent to L,R, two other vertices M,B each adjacent to L,R, and n−5 pendants at the root, exactly K_{2,3} with leaves at a degree-2 vertex. A scoped search on 2026-12-04 for square PI, fixed-order, balanced complete bipartite, bicyclic, cactus minimum, tricyclic and subsequent references found the original article and related indices, but no matching later solution. This is a favorable scoped priority screen, not proof of exhaustive novelty. In particular literature on ordinary PI and other bond additive indices is not automatically about this squared index.

## 1. Independent fixed-order proof

For an edge uv let x,y be the numbers strictly nearer u,v, respectively. They are positive integers and x+y≤n. Each vertex contributes at least n−1 to the ordinary PI count because every edge of a distance-BFS spanning tree rooted there has unequal distances. Therefore SPI≥PI≥n(n−1), with equality for K_n. A connected noncomplete graph contains a shortest path of length 2 whose first endpoint contributes in addition to the nearer endpoint itself, so one square is strictly larger than its corresponding count. This gives strictness.

For maximum, d(u)≤n−y and d(v)≤n−x, as all neighbors of an endpoint are not strictly nearer the other endpoint. Set

    F=(x²+y²)(n−x)(n−y)/(2n−x−y).

A direct independent two-variable inequality proves F≤C=(n⁴−1_{n odd})/(8n). Write w=(n−x−y)/n, s=x+y=n(1−w), a=n−s/2=n(1+w)/2, v=((x−y)/2)². Then

    F=(s²/4+v)(a²−v)/a,       0≤v≤s²/4.

The unconstrained quadratic maximum is at v=n²w/2. If w=0, F=n³/8−2v²/n; integrality gives exactly the desired bound with equality iff |x−y|≤1. For 0<w≤2−√3 (<1/3) the maximum is at the quadratic vertex and

    F≤n³(1+w²)²/[8(1+w)].
    n³/8−F≥n³w(1−2w−w³)/[8(1+w)]≥n³w/36≥n²/36.

This exceeds 1/(8n) for n≥2. For w>2−√3 (>1/4) the maximum is at v=s²/4 (relaxing positivity of x,y). Then

    F≤n³ w(1−w)²/(1+w)≤16n³/135.

Here n³/8−16n³/135=7n³/1080>1/(8n) for n≥3; n=2 cannot have w>0. Thus equality requires w=0 and balanced x,y. Summing

    x²+y² ≤ C(1/(n−x)+1/(n−y)) ≤ C(1/d(u)+1/d(v))

over edges gives SPI≤nC, since the reciprocal degree charge sums to n. Equality forces all edges tie-free and endpoints of degrees floor(n/2),ceil(n/2). Tie-free adjacent distances differ by one, so graph is bipartite by distance parity. If n even, regular degree n/2 forces balanced complete bipartite. If n odd, edges connect different degree classes and edge counting gives class sizes ceil(n/2),floor(n/2); hence every possible cross-edge is present. K_1 is trivial. Independent proof does not rely on the candidate's numerical concavity argument.

## 2. Bicyclic maximum: exact reconstruction

Put M=(n−1)²+1, the largest possible edge contribution. Flattening each tree outside the 2-core to leaves at its root preserves all core nearer-counts and increases any nonpendant bridge contribution to M. The core SPI is a squared norm of an affine nearer-count vector in the leaf masses. Distinct leaf-concentration roots give distinct vectors (take the first edge of their shortest path), so strict convexity forces all leaves at one root when there are leaves.

Every core edge has deficit at least 2n−6 from M: in the tie-free case each side has at least two vertices because both endpoints have degree at least 2; otherwise x+y≤n−1 and x²+y²≤(n−2)²+1. K_{2,3} with all n−5 leaves at one degree-2 vertex has total deficit 16n−56. A bicyclic core with t≥7 has at least 8 edges and deficit ≥16n−48, strictly larger. Thus it suffices to classify cores of orders 4,5,6. For core size t and counts x,y, if root is nearer x's endpoint, the edge deficit polynomial in n is

    2(t−x−1)n + 2−(t−x)²−y²,

and if tied at root it is

    n²−2n+2−x²−y².

These follow by adding n−t leaves at the root and subtracting the new squared counts from M. Independently of the author's nine isomorphism types, the companion checker enumerates every labeled connected graph with t+1 edges and min degree 2 for t=4,5,6. Counts 6,85,990, respectively; 6389 rooted polynomials in 23 distinct (order,coefficient) classes. Subtract the candidate deficit, expand at n0=max(5,t) in powers of n−n0. All three coefficients nonnegative. Constant zero precisely for t=5, K_{2,3}. The quadratic and linear coefficients are zero exactly for a degree-2 root, except at n=5 all roots describe the same bare core. This confirms equality for every n≥5, not a bounded n experiment. The n=4 graph is K_4 minus an edge, outside the source conjecture.

## 3. Cactus minimum: structural proof review

Cactus in the source means cycles share at most one edge. This equals the ordinary simple-graph cactus condition: a theta would provide two cycles sharing a path of at least two edges (at most one of three internally disjoint paths can have length one). Thus blocks are cycles and bridges.

Use edge length 2 in cycles, 1 on bridges, and weighted distance sum W' over unordered vertex pairs. For ordered roots projected to a cycle block of length l, at cyclic distance d, the same-nonzero-sign count for oriented edges is l−1_{l odd}−2d (two sign runs of length floor(l/2) shift by d). For a bridge this count is 1−d. Summing ordered pairs across the block-cut tree proves SPI=(m−o)n²−2W' where o is number of odd cycles.

Eliminate even cycles by randomly bypassing one vertex of a 2k-cycle, preserving it as a bridge to one of its two former neighbors. Each vertex of the cycle carries a positive weight equal to its projection fiber. A distinct projected pair at distance d<k loses weighted distance 2 if an interior shortest-arc vertex is removed, and averaged zero if an endpoint is removed. An opposite pair has two shortest arcs and loses 2 for each nonendpoint bypass or 1 for an endpoint bypass. Thus the average loss is 2(d−1)/(2k)+1_{d=k}. Sum over pairs with weights. The 2d/(2k) contribution is at most n²/4 by the k cuts into consecutive semicircles; each pair is separated by exactly d cuts. The opposite-pair contribution is at most n²/4 since opposite pairs form a matching and each product is at most a quarter of its squared combined mass. The remaining −2/(2k) pair-weight sum is strictly negative. Expected W' loss <n²/2, but the constant term (m−o)n² decreases by n², hence some bypass strictly decreases SPI. All minimizing cycles are odd.

With odd cycles and bridges the weighted diameter of each block is size minus one. For three or more terminal blocks, choose two of them with nonroot sizes p_1,p_2, roots v_1,v_2, and remove their nonroot vertices to form H_0 of order n_0. Let D be weighted distance of the roots in H_0, T_0 its transmission. Moving block 1 to an antipode in block 2 gives W' change per moved vertex T_0(v_2)−T_0(v_1)+p_2(n_0−1−D); this follows by counting distances to H_0 and using constant transmission in the cycle or bridge block 2. Reversing roles gives T_0(v_1)−T_0(v_2)+p_1(n_0−1−D). Their sum is positive, since a third terminal block is not traversed on the root-to-root path and hence D<n_0−1. One relocation strictly improves W'. Thus minimizing block-cut tree is a path. Internal attachments must be antipodal, because the two exterior side masses are positive and their cross-term is strictly increasing with attachment distance; all other contributions are independent of attachment positions.

Replace each odd cycle of length p+1 by a path of p edges, preserving the total vertex count and the two exterior side masses. Weighted diameter is p in both. The excess of the cycle over that path in W' is

    Δ(p)=p(p²−3p+6n−4)/12,

using the within-block difference p(p+1)(p+2)/12 and transmission difference p/2 times n−p−1 exterior vertices. This is position-independent. Since Δ(p+2)−Δ(p)=p²/2+n−1, increasing the largest p is favored strictly over increasing a smaller one. Eliminate bridges in pairs and move two units from any second nontriangle cycle to a longest cycle. Precisely one longest odd cycle (possibly also a triangle), t−1 triangles, and parity-many bridges remain. All arbitrary orders of antipodal blocks achieve equality. Inserting p=2 floor((n−1)/2)−2(t−1) gives

    SPI_min=(2n³−3n²+n)/3−2(t−1)(n−1)−p(p²−3p+6n−4)/6.

For t=0 the same argument gives the known path minimum. Full reconstruction confirms proof and classifications, no finite search assumption.

## 4. New all-feasible-order cactus maximum (correction/completion of source Theorem 3.2)

The source's C1(n,t) equality graph does not exist when 2t+1≤n<3t+1. The source's stated upper bound remains compatible with that range but cannot give an attained maximum there. The exact unique maximizing cactus on every feasible n,t is a common-root bouquet of s=min(t,n−2t−1) squares, t−s triangles, and n−1−2t−s pendants. The value is

    (n−1+t)M−(t−s)(n²+2n−6)−s(8n−24).

Proof: Each cycle block's nearer-count vector is affine in the distribution of its outside vertex masses among its roots. The vector for putting the entire outside mass at one vertex differs from that for every other vertex, by an edge on their shortest path. Strict convexity of squared norm forces a single root if outside mass positive. All cycle-block maxima and bridge maxima M can be attained simultaneously with one common root. Equality requires every cycle to have at most one articulation and every bridge to be pendant; the block-cut tree then has at most one articulation node (otherwise the path between articulation nodes would include a block with two articulations). Thus all blocks share a vertex.

For an even cycle of length 2k with all outside mass at its root, its 2k edges contribute 2k[(n−k)²+k²] in total. The deficit from 2k M is E_k=4k(k−1)(n−k−1). For an odd cycle 2k+1, exactly one edge is tied at the root; the other 2k contribute (n−k−1)²+k². Its total deficit is O_k=(2k+1)M−2k(n−k−1)²−2(k+1)k². Replacing a long even cycle by one shorter by 2 and two pendants strictly decreases deficit, since E_k−E_{k−1}=4(k−1)(2n−3k)>0. Replacing an odd cycle of length≥5 by an even cycle one vertex shorter and a pendant decreases deficit, since O_k−E_k=M+4kn−6k²−2k>0 for n≥2k+1, k≥2. Hence only triangles and squares can occur. Triangle deficit O_1=n²+2n−6 exceeds E_2=8n−24 by n²−6n+18>0. Use the maximum feasible number of squares. This proves formula and uniqueness, including t=0 (star). It agrees with the source upper bound in n≥3t+1, fills its omitted feasible equality range, and also corrects the algebraic comparison with mixed bouquets: the difference of the source's stated polynomials at fixed t is r(n²−6n+18), rather than 4r(n−2).

## 5. New exact tricyclic maximum, all orders (partial advance on Problem 4.3)

A connected simple tricyclic graph (n+2 edges) has unique maximum:
- n=4: K_4, SPI=12.
- n=5: K_{2,3} plus the edge between its two degree-3 vertices, SPI=62.
- n≥6: K_{2,4} with n−6 leaves all on one degree-2 vertex (no root choice matters for n=6), SPI=(n+2)M−24n+96.

For n≥6, candidate deficit 24n−96 is obtained from the two edges at the leaf root and six other core edges. The flattening, concentration, and per-core-edge lower bound from Section 2 apply. With core order t≥11 there are at least 13 core edges, deficit ≥26n−78>24n−96. Thus t≤10 suffices.

Every min-degree-2 connected tricyclic core suppresses its degree-2 paths to a connected multigraph (loops count twice in degrees) of minimum degree 3, with b≤4 vertices and e=b+2 edges. Indeed 3b≤2e. Enumerate labeled multisets of e unordered endpoint pairs, allowing loops, on b=1,...,4, and retain connected multigraphs of min degree≥3. Every core results by positive-length subdivisions of these kernel edges; loops require length≥3 and at most one edge in a parallel group may have length 1, all other lengths positive. Sorting lengths on each parallel group loses no core. Total length equals t+2≤12. The exhaustive certificate independently enumerates 63 labeled kernels, 4316 length profiles (t=4,5,6,7,8,9,10 counts 1,10,49,175,489,1157,2435), and 40248 rooted polynomials. Subtract 24n−96 from the core-deficit polynomial and expand at n0=max(6,t). Each coefficient is nonnegative. Precisely 6 rooted profiles have zero constant, all the two-vertex four-parallel-edge kernel with every length 2, i.e. K_{2,4}. Two roots of degree 4 have coefficient triple (0,8,0) in descending powers of n−6; four degree-2 roots have (0,0,0). This proves strict uniqueness for every n≥6 via finite exact comparison. For n=4 there is only K_4; for n=5 it suffices to check the minimum-degree-2 cores and the pendant case. On n=5 the only possible pendant case consists of K_4 with one leaf: its deficit against 7M is 6M−3(2²+1²)−3(1²+1²)=81, yielding SPI=38. Thus the labeled minimum-degree-2 cores suffice, 1 and 100 respectively, and the checker finds the stated unique small maxima.

### Further general structural restriction (bipartite core)

For r≥2, n≥r+3, let the candidate F_{n,r} be K_{2,r+1} with all pendants at a degree-2 vertex, with deficit D_F=8rn−4r(r+5). For any concentrated bipartite core H of order t≤n and E=t+r−1 edges, orient away from root by BFS layers. Let c_e be core count nearer the farther endpoint and z_e=c_e−1. In a bipartite min-degree-2 core, 1≤z_e≤t−3. Let S=Σ z_e. Independently check S≥4r: if a_v,b_v are incoming/outgoing degrees, c_e≥a_v+b_v on each edge into v, and hence S≥Σ a_v(a_v−1)+Σ a_v b_v over nonroot vertices. Each incoming edge to v with a_v≥2 comes from a nonroot, so second sum ≥Σ_{a_v≥2}a_v. Then a_v²≥4(a_v−1); Σ(a_v−1)=r. Consequently

    D/2 = Σ z_e(n−2−z_e)
        = E(n−3)+(n−t)(S−E)+Σ(z_e−1)(t−3−z_e)
        ≥ D_F/2 + (t−r−3)(t−2r−1).

Thus no bipartite core with t≤r+3 or t≥2r+1 can beat F, uniformly in n, even at small n. Only r+4≤t≤2r can possibly improve on F. This interval is empty for r=3. This bound alone does not determine all general-r equality cases or rule out nonbipartite cores, and the all-order tricyclic minimum remains open here.

## Reproduction

Run `python sims/agent17_spi_review.py` from the problem directory with NetworkX. Checker independently evaluates all 996 connected nonempty atlas graphs for fixed-order bounds and equality, 103 cactus atlas graphs for new maximum and prior minimum bounds, exhaustive labeled bicyclic cores, and exact tricyclic kernel polynomial comparisons as described. The proof of the cactus maximum and original fixed-order/cactus-minimum reviews is fully analytic; finite comparisons are used as exact certificates for bicyclic/tricyclic classifications. No reliance on numerical rounding or finite sample extrapolation.