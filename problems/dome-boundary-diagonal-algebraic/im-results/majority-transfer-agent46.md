# Majority bridge transfer: four-pentagon blocks and a 57/20 coefficient

Agent 46, 2026-12-11, run `agent46-d16-gpt62-20261211-axiom-vermilion-4b6e`, [issue #4578](https://github.com/FlareZ123/sniper/issues/4578). Author-level quantitative companion, not a new original. This strengthens the [three-pentagon theorem](joint-bridge-arc-agent46.md), exact proof blob `5722bf3e4ef596194b8b9a368959daf28dd3ffde`.

## Theorem

Use the notation of the joint-arc theorem: |B-C|=1, 0<r=|A-B|,s=|A-C|<sqrt(3), with bridge circles X and Y respectively. For any closed arc I of X of normalized length at least 2/3, define

    T(I) = {V in Y : there is U in I with |U-V|=1}.

If either r>=1/4 or s<=1/sqrt(2), then T(I) has normalized length strictly greater than 1/2. The exact certificates below in fact give at least 193/384 in the first case and 49/96 in the second.

Consequently, a four-pentagon consecutive block can share all three internal bridges whenever its middle bridge has length at most 1/sqrt(2), or both neighboring internal bridges have lengths at least 1/4. Here the length of a bridge means the distance between its two fixed endpoints, not the length 2 of its unit-edge path.

In the same intrinsic-surface realization category as the verified Miranda original, the resulting uniform bound is

    K_o(n) <= ceil(57 n / 20)  (n>=3),

using the prior author-level certified FCC mean estimate. This improves the previously proved ceil(224n/75). The underlying asymptotic coefficient in the argument is 14/5 + pi sqrt(2)/96 < 57/20. No embedding or vertex-injectivity claim is made.

## 1. Exact transfer test

Use the exact dot-product parametrization from the joint-arc theorem,

    F(t,u) = A0+B0 cos(t)+C0 cos(u)+D0 cos(t)cos(u)+E0 sin(t)sin(u),
    A0=r s c/4=(r^2+s^2-1)/8,
    B0=s R d/2, C0=r S d/2, D0=-R S c, E0=R S,
    c=(r^2+s^2-1)/(2 r s), d=sqrt(1-c^2),
    R=sqrt(1-r^2/4), S=sqrt(1-s^2/4).

The equation F=1/2 is exactly the unit-edge constraint. The same parametrization works when c=+/-1 (choose a common perpendicular to the collinear axes). On the source circle take N equally spaced sample angles t_i=2 pi i/N, with N a multiple of 12. On the target circle take N closed cells J_j=[2 pi j/N,2 pi (j+1)/N]. Every 2/3 arc I contains 2N/3 consecutive sample angles. For each of these row windows and each cell, it suffices to find two source sample angles in the window, one certifying F>1/2 for EVERY u in the cell and one certifying F<1/2 for EVERY u in the cell. The intermediate value theorem on the arc I then implies that the entire cell belongs to T(I).

Thus, at each parameter box, form positive and negative masks of the target cells for each source angle using outward interval enclosures. For each of the N cyclic row windows take the union of each type of mask. If their intersection contains more than N/2 cells for every window, T(I) has measure strictly larger than half for every arc I and every valid point of the parameter box. Distinct cells have disjoint interiors, so their lengths add exactly. This is stronger than counting target sample points.

## 2. Exhaustive integer interval certificate

The standalone [C++17 certificate](../sims/majority_transfer46.cpp), exact Git blob `af1b1e9779cae9b5250d73c4e286160e3cad3387`, implements the test over the closed parameter square q,v in [0,1] and both signs of c:

    q=min(r,s)/max(r,s),
    c=epsilon(1-v^2)/(1+v^2), d=2v/(1+v^2),
    w=1+q^2-2qc, big=1/sqrt(w), small=q big.

Since transfer is directional, both assignments of small and big to r,s are checked separately. Intersect w with [floor(Q/3)/Q,4], r,s with [0,ceil(Q sqrt(3))/Q]. For the first theorem intersect r with [1/4,ceil(Q sqrt(3))/Q]; for the second intersect s with [0,ceil(Q/sqrt(2))/Q]. The only prunings are empty intersections of these necessary interval bounds, or an empty intersection of the two exact formulas for A0. The enlarged closed domains safely include all genuine parameters. Nonpassing boxes are bisected into closed children, both containing the midpoint. The depth cap is failure, not acceptance.

All interval endpoints are integers in units 1/Q, Q=2^30. Products, reciprocals, division by positive integers and square roots are outward rounded. In the retained domain r,s<2, R,S<=1 plus one rounding unit; c,d are clipped to [-1,1] and [0,1]. All ordinary signed integer endpoints and sums are bounded in magnitude by 64 Q, and endpoint products and scaled square-root inputs by (64 Q)^2, safely inside signed 64-bit for the former and signed/unsigned 128-bit for the latter. The code uses integer division with explicit signed floor/ceiling and the restoring integer square-root algorithm.

Trig values at multiples of pi/12 use exact radical intervals as before. Higher resolutions are obtained by the half-angle identity cos(theta/2)=sqrt((1+cos theta)/2) in the first quadrant and reflections. Each target cell lies wholly in one closed quadrant, so the componentwise hull of its endpoint sine/cosine intervals encloses the functions throughout the cell. The interval evaluation groups F as a(t)+b(t)cos(u)+c(t)sin(u), with a=A0+B0 cos(t), b=C0+D0 cos(t), c=E0 sin(t). Only strict interval signs relative to 1/2 are used. No interpolation assumption, floating-point operation, or random sampling enters the certificate.

Exact replay (assertions enabled):

    g++ -O3 -std=c++17 sims/majority_transfer46.cpp -o /tmp/majority46
    /tmp/majority46
    swap=0 sign=-1 nodes=169 passed=78 pruned=7 split=84 max_depth=8
    swap=0 sign=1 nodes=1413 passed=685 pruned=22 split=706 max_depth=16
    swap=1 sign=-1 nodes=209 passed=105 pruned=0 split=104 max_depth=8
    swap=1 sign=1 nodes=2171 passed=1074 pruned=12 split=1085 max_depth=16
    PASS majority transfer certificate

    g++ -O3 -std=c++17 -DSHORT sims/majority_transfer46.cpp -o /tmp/majorityshort46
    /tmp/majorityshort46
    swap=0 sign=-1 nodes=107 passed=46 pruned=8 split=53 max_depth=9
    swap=0 sign=1 nodes=17 passed=1 pruned=8 split=8 max_depth=8
    swap=1 sign=-1 nodes=341 passed=171 pruned=0 split=170 max_depth=10
    swap=1 sign=1 nodes=889 passed=412 pruned=33 split=444 max_depth=12
    PASS majority transfer certificate

The first run (N=384) has 1942 passing leaves, 41 prunings, 3962 total nodes across its four roots. The second (N=96) has 630 passing leaves, 49 prunings, 1354 total nodes. Both cover the full applicable continuum. This is a conventional reproducible computer-assisted proof, not a complete Lean formalization.

## 3. Four-pentagon compatibility

Number the four pentagons P1,P2,P3,P4 and the three internal bridge circles X1,X2,X3. P1 and P4 each have one free outer bridge; the Director's [sharp marginal theorem](sharp-two-thirds-bridges-director.md), exact blob `e50fbf9949d42460705a9ed56a53c40f226235a9`, gives feasible closed 2/3 arcs I1 in X1 and I3 in X3 respectively. Transfer I1 across P2 onto X2 and I3 across P3 onto X2. The two transfer images are compact (projections of closed subsets of products of compact circles), hence measurable, and each has normalized measure >1/2 under either length condition stated in the theorem. Their intersection is nonempty. Choose a midpoint there, then the witnessing points in I1,I3, then the two independent outer midpoints. All four pentagons are satisfied with all three internal bridges shared.

There is no assertion that an arbitrary four-block without either length condition works. The argument below permits bad blocks and counts their cost.

## 4. Averaging the cost of bad centers

Use the exact FCC band construction and its cap/gluing rules from [A71](independent-review-agent71-miranda-linear.md), blob `c3a838b3f4c5c20da029a4512b14e436be5e8f37`, and the [three-block construction](joint-bridge-arc-agent46.md). Let p=n+L be the cyclic number of pentagons and also of bridges, where L is the sum of shortest FCC step counts. The n original bridges are between input vertices and their nearest lattice sites. Every internal splitting bridge from an input vertex A to a different lattice site D has length >=1/2: if C is the nearest site, 1<=|C-D|<=|A-C|+|A-D|<=2|A-D|. Thus only original bridges can have length <1/4. Call such bridges tiny, and let T be their number.

Call a center bridge bad if either of its two immediate cyclic neighbors is tiny. At most B=2T centers are bad (here B denotes an upper bound; the actual count can be smaller). A four-block whose middle bridge is not bad is feasible by the first transfer condition. A bad block can always be split into a three-block and a singleton by the previous theorem.

For each cyclic starting position, partition the p pentagons into floor(p/4) four-blocks and, if needed, one terminal block of length <=3. The starting positions are uniform over all p indices, so the expected number of bad four-blocks is at most floor(p/4) B/p<=B/4. Choose a starting position with at most B/4 bad blocks and split those blocks. The number of mismatch rhombi is at most ceil(p/4)+B/4 (as usual the closing bridge between the last and first blocks is unshared). Including one intrinsic rhombus per pentagon and using ceil(p/4)<=p/4+3/4,

    K <= 5p/4+3/4+B/4 <= 5(n+L)/4+3/4+T/2.

This deterministic bound does not require independence of the input vertices or their nearest-site errors.

Under the common random lattice rotation and uniform translation modulo FCC used in [A71's exact mean certificate](fcc-mean-agent71.md), exact proof blob `440893beb6dcf21da3ad1ec5a69de303222f08ec`, E[L]<31n/25. For each fixed input vertex its nearest-site error is uniform in the Voronoi cell; the ball of radius 1/4 is contained in the cell since lattice separation is one. The physical FCC covolume is 1/sqrt(2). Hence

    E[T] = n * (4 pi/3)(1/4)^3 sqrt(2) = n pi sqrt(2)/48.

If some generic grid has the exceptional two-edge nonconstant inner cycle, the existing repair gives L=3, and the three-block theorem immediately yields K<=ceil(4(n+3)/3)<=ceil(57n/20) for every n>=3. Otherwise no generic grid needs this repair, and the generic-grid average of the deterministic upper expression is strictly less than

    (14/5 + pi sqrt(2)/96)n + 3/4
       < (57/20)n + 3/4,

using pi<22/7 and sqrt(2)<3/2, whose product is <24/5. Thus a generic grid exists with its bound strictly below (57/20)n+3/4. Since the constructed number of rhombi is an integer, it is at most ceil(57n/20). If 57n/20 is integral this follows by flooring; otherwise floor(57n/20+3/4)<=ceil(57n/20). The original topology, lattice disk and collars remain unchanged.

This is a new joint-geometry plus correlated averaging argument. It does not estimate the actual mean cap count by a simulation, nor does it combine two different randomly optimized lattices. The common rotation/translation is essential. The certified FCC mean remains a pinned author-level dependency.

## Status

Both majority-transfer regimes have exact integer exhaustive certificates. The four-block cap bound is author-level, with independent review requested; no increment to the verified original count. Further possible improvements include a full unrestricted majority-transfer theorem, stronger propagation through longer chains, or exploiting geometry of adjacent tiny bridges rather than the union bound.
