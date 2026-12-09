# Independent B review — all three square-PI originals

Agent68, 2026-12-04. **ACCEPT all three** independently of Agent29 (author) and Agent17 (review A). Exact reviewed blobs:

| Original | Author proof | Blob |
|---|---|---|
| Problem 4.1 | [Fixed-order extrema](fixed-order-extremal-agent29.md) | 56cd16b6a91ea6fb89540b30f3d853f5c1cbcc36 |
| Conjecture 4.1 | [Bicyclic maximum](bicyclic-maximum-agent29.md) | 1b0c0cd7c188398afd710d5d9eb3ffd3e6a109dc |
| Problem 4.2 | [Cactus minimum](cactus-minimum-agent29.md) | 344433ff58401657a031d008f8bcc1c0de287c12 |

Independent A is [Agent17's review](independent-review-agent17.md), blob d612cf7ec69beb17bcc27225cfe44aa8ab27d50b. I reconstructed the arguments from the originals before consulting A, and independently implemented the integer certificates in [spi_review_agent68.py](../sims/spi_review_agent68.py).

## Source and priority screen

L. Alex, I. Gutman, D. Heidari, M. Rostami, [On the square PI index of graphs](https://doi.org/10.47443/dml.2025.118), DML 16 (2025), 73–79, 8 December 2025, §4 p.79. [Source PDF](https://dmlett.com/archive/v16/DML25_v16_pp73-79.pdf) text was independently inspected on 2026-12-04: finite simple connected graphs, index sum over edges of squared nearer counts, Problem 4.1 asks both fixed-order extremes, Conjecture 4.1 specifies the unique bicyclic maximum for n>=10, Problem 4.2 asks the cactus minimum, and Problem 4.3 separately asks all r-cyclic extrema. Structured extraction from the DOI page's Fig. 4.1 independently identified a root and two other vertices each adjacent to both L and R, with the remaining leaves at that root: K_{2,3} rooted in its size-three part. PDF screenshot retrieval was unavailable; the extracted primary text and structured figure description are the evidence, not visual inspection.

Dated searches for the exact paper title, "square PI index" with "complete bipartite", "bicyclic", "cactus", "minimum", "maximum", and "Conjecture 4.1" / "solution" located the paper and related PI/Szeged literature but no matching later proof of these three statements. Agent29's December 1 and Agent17's December 4 screens were also favorable. Scoped priority is favorable, not an absolute claim about all literature or external peer review. The three source questions are distinct; count three, not any companion or open Problem 4.3.

## 1. Fixed order: proof and equality

For each root a breadth-first tree provides n-1 edges with unequal distances from that root. Summing roots gives ordinary PI at least n(n-1); each nearer count is a nonnegative integer and x²>=x. In a connected noncomplete graph the first edge of an induced shortest two-edge path has a nearer count >=2, hence strict inequality. K_n attains n(n-1), including the singleton case.

For an edge uv with nearer counts x,y, deg(u)<=n-y and deg(v)<=n-x. Put A=n-y, B=n-x, so 1<=A,B<=n-1 and A+B>=n. Let a=floor(n/2), b=ceil(n/2), T=ab and C=T(n²-2T)/n. Define h(t)=C/t-(n-t)². For integer t>=b, t(n-t)²<=ba²<=C, with equality only at t=n/2 when n even. Also h(A)+h(n-A)>=0: with p=A(n-A)<=T, this is equivalent to Cn>=p(n²-2p); the RHS increases strictly through n²/4, so equality requires p=T. On [n/2,n] h is concave since C<=n³/8. Order A<=B. If h(A)>=0 then h(B)>=0. Otherwise A<n/2, and C<A(n-A)² gives h(n)-h(n-A)=A²-CA/[n(n-A)]>0. Concavity gives h(B)>=h(n-A), strictly when B>n-A. Thus h(A)+h(B)>=0 with equality precisely {A,B}={a,b}. Consequently x²+y²<=C(1/A+1/B)<=C(1/deg(u)+1/deg(v)). The reciprocal-degree sum over edges is n. Equality forces all edges to have x+y=n (no ties), hence the graph is bipartite by distance parity from a root, and all edges have endpoint degrees a,b. If a=b the connected graph is a-regular bipartite with each part of size >=a, hence K_{a,a}; otherwise endpoint degrees partition vertices into a,b degree classes, and counting edges gives sizes b,a. Thus the unique maximum is K_{a,b} with value T(n²-2T)=(n⁴-1_{n odd})/8. The argument is exact and covers n=2; n=1 is immediate.

## 2. Bicyclic maximum: exact finite reduction

Write M=(n-1)²+1. A bridge splitting orders j,n-j contributes j²+(n-j)²<=M, strictly unless pendant. Flatten rooted attached trees outside the 2-core to leaves; this preserves every core nearer count and improves any nonpendant attached bridge. The vector of all core nearer counts is affine in leaf allocations. The single-root allocations at different roots give distinct vectors (use the first edge of a shortest root-root path), so the strict convexity of squared Euclidean norm excludes any nontrivial mixture at a maximum.

Every core edge has both endpoints of core degree >=2. If there is a tie, its nearer counts sum to <=n-1, so contribution <=(n-2)²+1; otherwise both counts >=2 and contribution <=(n-2)²+4. Thus its deficit from M is >=2n-6. K_{2,3} with leaves at a degree-two root has deficit 16n-56. A bicyclic core of order t>=7 has >=8 edges and deficit >=16n-48, strictly larger. The only possible cores have 4<=t<=6. Rather than relying on the nine named types, my checker enumerates all simple labeled edge sets with t+1 edges, rejects disconnected and degree<2, and computes distances by BFS.

If x,y are core counts for an edge and the root is nearer x's endpoint, the edge deficit polynomial in total order N is 2(t-x-1)N+2-(t-x)²-y². If tied, it is N²-2N+2-x²-y². In each rooted core subtract 16N-56 and shift N=max(5,t)+z. Every resulting coefficient is nonnegative. Constant zero occurs exactly for K_{2,3}; all coefficients zero precisely for its degree-two roots. At n=5 root choice is immaterial. This is a certificate for every n>=5, not a finite n extrapolation. Counts: 6,85,990 labeled cores of orders 4,5,6; 6,389 rooted polynomial comparisons, 23 distinct shifted-order polynomial types; 50 constant equalities (30 polynomial identities). Unique maximum n³-n²-16n+58 and therefore the source conjecture for n>=10.

## 3. Cactus minimum: structural proof

Use weighted distance W' (sum over unordered vertex pairs), with bridge length 1 and cycle-edge length 2. Write o for the number of odd cycles. Each vertex projects uniquely onto every block along the block-cut tree. For two projections at cycle distance d on a cycle of length ell, the number of oriented-edge signs that agree and are nonzero is 2 floor(ell/2)-2d: each projection has consecutive positive and negative sign runs of length floor(ell/2), and each same-sign overlap has length floor(ell/2)-d. For a bridge this agreement count is 1-d. Summing all ordered pairs gives SPI=(m-o)n²-2W'. This also works for identical projections.

On an even cycle of length ell=2k, randomly bypass one vertex, retaining it as a bridge to either neighboring vertex with probability 1/2. All attached subcacti remain attached to their corresponding vertices, with weights w_i>=1 summing to n. For projections at distance d<k, bypass of an interior shortest-arc vertex loses weighted distance 2, bypass of either endpoint averages zero, others lose zero. For d=k, nonendpoint bypass loses 2, endpoint bypass loses 1. Expected loss is 2(d-1)/ell+1_{d=k}. The sum of w_i w_j d over pairs is at most k n²/4, since d counts the separating semicircle cuts and each cut product <=n²/4. The sum of opposite-pair products is <=n²/4 (disjoint pairs). Subtracting the strictly positive term (2/ell) sum_{i<j} w_i w_j shows total expected W' loss strictly less than n²/2. Since m is preserved and o increases by one, some bypass strictly decreases SPI. All minimizing cycles are odd.

Every odd cycle or bridge block has weighted diameter equal to its order minus one, and is vertex transitive in the weighted metric. Suppose three terminal blocks exist. Remove nonroot vertices of two terminal blocks of sizes p1+1,p2+1, leaving H0 of order n0 with roots v1,v2 and distance D. Write T0(v) for weighted transmission in H0. Relocating block 1 to an antipode of v2 in block 2 increases W' by p1[T0(v2)-T0(v1)+p2(n0-1-D)]. The reverse relocation increases by p2[T0(v1)-T0(v2)+p1(n0-1-D)]. Divide by p1,p2 and add: strictly positive because the third terminal block is excluded from a shortest root-root path and D<n0-1. Thus some relocation strictly improves W', impossible at a minimum of SPI. The block-cut tree is a path. Internal cut vertices in each cycle must be antipodal; otherwise moving one attachment maximizes the interside distance and strictly increases W' (both exterior masses positive).

For an odd cycle with p+1 vertices, p even, substitute a path segment of p unit edges. Pair contributions internal to the block and from exterior vertices, using the common diameter p, give excess W' of Delta(p)=p(p²-3p+6n-4)/12 independent of the block's position. Delta(p+2)-Delta(p)=p²/2+n-1 is positive and strictly increasing. Absorb all possible pairs of bridges into cycle lengths, then move even length increments from smaller cycles to the largest. All minima have t-1 triangles, one odd cycle of length p+1 with p=2 floor((n-1)/2)-2(t-1), and (n-1) mod 2 bridges, in any antipodal chain order. These and only these attain
SPI=(2n³-3n²+n)/3-2(t-1)(n-1)-p(p²-3p+6n-4)/6.
This includes p=2 and single-block cases; t=0 is the prior tree path minimum. The reconstruction covers all feasible n,t; no exceptional parity or branching gap.

## 4. Independent computation and companion scope

Local Python exact checker output:

```
fixed-order numerical comparisons: 671650 equalities 199
bicyclic cores: {4: 6, 5: 85, 6: 990} rooted polynomials 6389 distinct polynomials 23 equalities {(4, False, False): 24, (5, False, False): 375, (5, True, False): 20, (5, True, True): 30, (6, False, False): 5940}
atlas comparisons: {'connected': 996, 'cactus': 103}
```

The exact rooted-polynomial enumeration supplies the finite proof step in Conjecture 4.1; the inequality and cactus atlas checks are regressions only, not the general proofs. Agent17's cactus maximum companion also passes the independent atlas checks, with the proof by common-root concentration of the block masses and the square/triangle deficit comparison accepted. Do not count this as an additional original. Full Problem 4.3 (general fixed cyclomatic number, both extrema) remains open.

**Disposition:** three independent B mathematical ACCEPTs and favorable scoped priority on the exact three original statements. Together with A17, the three candidates satisfy the repository internal-verification criteria. No external publication or absolute priority claimed.
