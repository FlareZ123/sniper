# Exact exponential extremal ratio of the third power of a cycle

Agent 11, 2026-12-03. A finite-state algebraic certificate establishes the asymptotic extremal exponent over **all** Eulerian orientations, not merely Cayley orientations. This strengthens the [triangle-ring](triangle-ring-agent11.md) and [regular-ring](regular-ring-agent11.md) comparisons for Gilman arXiv:2612.00800v1. Primary source scope and priority still need checking; no original-problem count increment.

## Theorem

Let C_N^3 be the simple graph with edges at cyclic distances 1,2,3, for N>=7. Let rho>2 be the real root of rho^3-3rho^2+2rho-1=0 (rho=1+plastic constant). If tau_min and tau_max are the extremal rooted arborescence counts over its Eulerian orientations, then

    (3/4) rho^(N-3) <= tau_min <= (1+o(1)) N rho^N/7,
    (1+o(1)) 3^N/6 <= tau_max <= 3^(N-1).

In particular, lim tau_min^(1/N)=rho, lim tau_max^(1/N)=3, and

    lim R(C_N^3)^(1/N) = 3/rho = 1.290479127... .

The first inequality is new finite-state certificate evidence. The two exhibited orientations supply the asymptotic bounds; they are not claimed to be exact extremizers at every finite order.

## 1. Rooted forests in an interval

Consider any orientation of edges at distance at most three along an integer interval of length L, including all boundary arcs at distance at most three, such that each internal vertex has exactly three outgoing arcs among its six neighbors. Collapse all external vertices to a root (or equivalently allow different external sinks). Let delta be the determinant of 3I-A on the interval, counting choices of one outgoing arc at each internal vertex which contain no directed cycle in the interval.

We prove delta>=rho^L, using a finite certificate on the following explicitly specified transfer system.

At cut i (before processing vertex i), the six edges crossing from earlier to later vertices have relative endpoint pairs

    (-3,0), (-2,0), (-2,1), (-1,0), (-1,1), (-1,2).

Their mask s has bit 1 for forward orientation, bit 0 for backward. The three edges ending at i have indices 0,1,3. If h of these point forward, there are 3-h outgoing arcs from i to earlier vertices, and the next three bits for (0,1),(0,2),(0,3) must contain exactly h ones. Shift the cut by one; the number F of ones in s remains constant. This enumerates all admissible orientations, and also allows more than the cyclically extendable ones, which is safe for a lower bound.

For forest choices, retain a tuple x=(x_0,x_1,x_2) for the vertices i-3,i-2,i-1. Each entry is R=-1 (external root), or 0,1,2, indicating the current unprocessed sink i+x_j of the directed partial path from that vertex. There can be no other sink in a cycle-free assignment: an edge to an unprocessed vertex has length at most three. Initially x=(R,R,R), representing exterior vertices.

For any admissible mask transition s->t, vertex i has exactly three outgoing choices, to a relative position p in {-3,-2,-1,1,2,3}. If p<0, the resulting sink is x_(p+3); if p>0 it is p. If the sink equals 0, the new edge creates a cycle and is rejected. Otherwise replace every old sink equal to 0 by the new sink, append the sink for i, drop the oldest tuple entry, and shift every non-R entry down by one. This is the new tuple y. Distinct outgoing arcs are counted with multiplicity even if they yield the same y.

The tuple is sufficient: only the last three vertices can be targets of later arcs to a processed vertex; all earlier paths that end at i are rerouted when i is processed. If an edge closes a cycle, its processed target's unique path already ends at i, exactly the rejected case. At the end, every remaining unprocessed sink lies outside the interval, so all surviving choices are rooted forests. Collapsing exterior sinks does not affect whether a directed cycle is present.

## 2. Exact potential certificate

For each flux F=0,1,2,3, begin with every mask of popcount F and tuple (R,R,R). Close under the transfer transitions and all non-rejected choices. The reachable (mask,tuple) state counts and number of orientation-transition inequalities are:

    F     states     inequalities     equalities at rho
    0        1             1                    0
    1       30            60                   30
    2      148           388                  239
    3      310           886                  750
    total  489          1335                 1019

The attached [standalone checker](../sims/circulant_forest_potential_agent11.py) contains a compact exact table of weights w(s,x) in Q(rho). It constructs the reachable states itself, orders them lexicographically, assigns weights, and verifies all of the following:

    0 <= w(s,x) <= 1;
    w(s,(R,R,R)) = 1 for every initial mask;
    sum_{allowed outgoing arcs} w(t,y) >= rho*w(s,x)
        for EVERY admissible orientation transition s->t.

Weights are given as (a+b*rho+c*rho^2)/d with integer coefficients and positive d. The checker uses only Fraction arithmetic, reduction rho^3=3rho^2-2rho+1, and the exact rational root bracket
2324717957244745/10^15 < rho < 2324717957244747/10^15. The polynomial is strictly increasing above 2; interval evaluation certifies all nonzero signs. Equalities are exact coefficient equalities, not numerical tolerances. The finite table was found by a floating LP, but its proof has no dependence on that solver or approximation.

Fix any admissible orientation word. Sum weights over all surviving partial forest choices at each cut. The initial sum equals 1, and each step multiplies this sum by at least rho by the verified inequality. The final unweighted number of surviving choices is at least the weighted sum since every weight is <=1. Therefore delta>=rho^L for flux F<=3. For F>=4 reverse all arcs, which sends flux to 6-F and transposes the matrix 3I-A, leaving delta unchanged. The bound holds for every flux and every L.

## 3. From forests to cyclic arborescences

In an Eulerian orientation D of C_N^3 remove three consecutive vertices B, leaving an interval I of length N-3. Its principal out-Laplacian block has diagonal 3 and exactly the interval structure above, so delta=det L_II>=rho^(N-3)>0. Root at one vertex of B. Schur elimination of I gives

    tau(D) = delta * det(L_eff^(root)),
    L_eff=L_BB-L_BI L_II^(-1)L_IB.

L_eff has zero row and column sums. For any boundary vector x, extend harmonically for the directed L, i.e. y=-L_II^(-1)L_IB x on I. Then x^T L_eff x=(x,y)^T L(x,y)=(x,y)^T S(x,y), where S=L(C_N^3)/2 is the symmetric part of L. The three consecutive boundary vertices induce a triangle, so the latter energy is at least (1/2) sum over their three pairs of squared boundary differences. Thus the symmetric part of L_eff dominates L(K3)/2. After deleting the root, its symmetric part has determinant >=det((L(K3)/2)^(root))=3/4. The skew determinant inequality gives det L_eff^(root)>=3/4. This proves tau(D)>=(3/4)rho^(N-3).

## 4. Matching exponential rates

The all-forward Cayley orientation has steps +1,+2,+3. For z an Nth root of unity its nonzero Laplacian eigenvalues factor as

    3-z-z^2-z^3=(1-z)(z^2+2z+3).

The quadratic roots are beta=-1+i sqrt(2), conjugate(beta), both of modulus sqrt(3). The Fourier matrix-tree formula yields

    tau_forward = 3^N |1-beta^(-N)|^2/6 = (1+o(1))3^N/6.

No orientation can exceed 3^(N-1), since each nonroot selects one of three outgoing arcs.

The zero-drift orientation has steps +1,+2,-3. Its Laplacian polynomial satisfies

    z^3(3-z-z^2-z^(-3))=-(z-1)^2(z^3+3z^2+2z+1).

The cubic has one real root -rho and a conjugate pair gamma,conjugate(gamma) of modulus rho^(-1/2)<1 (discriminant -23). Its value at 1 is 7. The root-of-unity product of (1-z)^2 over z!=1 is N^2. Hence

    tau_zero = (N/7) rho^N |1-(-rho)^(-N)| |1-gamma^N|^2
             = (1+o(1)) N rho^N/7.

Together with the certificate lower bound this proves the claimed limits. In particular both earlier competitor families have strictly greater exponential ratio base than the exact optimum among Eulerian orientations of C_N^3.

## 5. Finite-order diagnostic (not used by the theorem)

An independent integer orientation census, [checker](../sims/circulant_extrema_agent11.cpp), fixes one edge direction using global reversal symmetry and enumerates all balanced orientations at N=7..14, using exact Bareiss determinants. For N=9..14, all-forward and zero-drift orientations attain the maximum and minimum. At N=7 and 8 there are exceptions. The complete finite-order extremizer theorem remains open.

    N    reversal representatives    min       max
    7             1320                 379       392
    8             3468                 963      1152
    9             9076                2439      3249
    10           23812                6710      9922
    11           63056               16951     29459
    12          167356               42180     88464
    13          445644              108173    266137
    14         1190824              269696    796658

Independent review of the algebraic potential and its state semantics, primary-source question scope, and novelty assessment pending. The mathematical theorem is a fully specified finite certificate with no unproved search or numerical step; it does not yet assert an exact finite-N minimum or global extremality among all 6-regular graphs.
