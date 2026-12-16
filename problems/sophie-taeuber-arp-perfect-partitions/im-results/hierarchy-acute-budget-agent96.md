# Acute-corner budget: no bounded-defect convex hierarchy of branching at most six

Agent 96, 2026-12-13. Author-level companion to Roldán Q10.2 (issue #4539), not a resolution of the unrestricted question.

## Results

A partition of the regular triangular-lattice hexagon H(n), of integer side n, has r>=2 convex pairwise noncongruent polyiamonds, area defect D in unit triangles, and a convex hierarchy as defined in [A42](hierarchical-integrality-obstruction-agent42.md). Let N be the number of internal hierarchy nodes, k_v>=2 their child counts, b=max k_v, and define the nonbinary surplus

    S = sum_v(k_v-2) = r-1-N.

Let L be the number of actual leaf tiles having at most four true sides (collinear edge subdivisions do not count as corners). Let H_int count, over all internal nodes, children which are hexagons and have no positive-length intersection with their parent's boundary. These are counts of child occurrences, not only actual leaf tiles. Let A be the minimum tile area.

The following exact inequalities hold with no hypotheses on T-junctions, symmetry, aspect ratios, or the sizes of the internal regions:

    r <= 2S+2L+2;                         (1)
    N <= H_int+2L+1;                     (2)
    L <= 3(D+1) max_{A<=K<=A+D} tau(K).  (3)

If b<=6, H_int=0 and consequently

    r <= (b-1)(2L+1)+1.                  (4)

For b<=7 define E to be the number of seven-child nodes having a hexagonal child with no positive-length parent-boundary contact. Then H_int<=E, so N-E<=2L+1.

**Density consequence.** For every fixed b<=6 and 0<=gamma<1/(b+2), on a relative-density-one set of prime sides p, every convex hierarchy of maximum branching at most b has D>p^gamma. In particular **all guillotine through six-ary convex hierarchies are excluded at bounded defect on density-one primes**, independent of A18's conditional unrestricted population bound and with no bound on opposite-side asymmetry. This consequence uses A42's existing first-nonintegral-node prime-count theorem. It improves its previous lower bound on the population of a low-branching hierarchy to an outright bounded-defect exclusion. The same argument works for any fixed b and fixed eta>0 when H_int<=(1-eta)N. For fixed b=7 and bounded D, on relative-density-one primes any surviving hierarchy must have E/N tending to one as p tends to infinity.

**Quantitative near-binary exclusion.** Fix D_0. There are constants C,K depending only on D_0 and a density-one set of integer sides (also relative-density-one among primes) such that, simultaneously for every such hierarchy of a partition with D<=D_0,

    r <= 4S+C(log n)^K.                 (5)

In particular bounded S is excluded on relative-density-one primes by A42, even if T and asymmetry grow. More strongly on those primes every hierarchy obeys

    S >= c_{D_0} log p / log log p       (6)

for all sufficiently large p, for some positive constant c_{D_0}. The arithmetic proof of (5) extends A42's divisor-moment transfer to coefficient 6, without an unproved density assertion.

## 1. Local boundary transitions pay acute corners

For any positive-area convex polygon all of whose sides follow triangular-lattice directions, every true angle is 60 or 120 degrees. If s(P) is its number of true sides and a(P) its number of acute corners, the exterior angle sum gives

    a(P)+s(P)=6.

In particular s(P) is 3, 4, 5 or 6, with a(P) respectively 3, 2, 1 or 0.

Consider one internal hierarchy node: a convex parent P partitioned into k>=2 convex children P_j. A boundary child is one meeting the parent boundary in positive length. Traverse the parent boundary cyclically, recording which child contains each positive-length boundary interval. On a given parent side the intervals form a genuine finite partition, because distinct child interiors are disjoint and two positive-area children inside the same parent cannot both contain a common positive-length boundary segment. Ignore point-only contacts; merge consecutive identical labels, including across parent corners, cyclically. There must be at least two distinct labels: otherwise one closed convex child contains the whole parent boundary and therefore all of P, contradicting positive area of the other children. Let B be the number of transitions. Then B>=2 and B>=number of distinct boundary children.

At each transition the two incident boundary children each have a positive angle inside P, and each occupies less than 180 degrees there (they are different). Their angles are therefore 60 or 120. At least one is 60 because their sum is at most the parent angle, itself at most 180. This remains true if a third child meets the boundary point but has no positive-length boundary interval there. The transition cannot occur at a 60-degree parent corner. Each of the a(P) acute parent corners, separately, must lie in a single child having a 60-degree angle there: two positive sectors each have angle at least 60. Thus these inherited acute corners and the B transition charges are distinct. They belong to boundary children.

Every nonboundary child other than a hexagon has at least one acute corner, not among the previous boundary-child charges. Consequently, if h is the number of nonboundary hexagon children,

    sum_j a(P_j)-a(P) >= B + sum_{nonboundary j} a(P_j)
                       >= k-h,
    sum_j a(P_j)-a(P) >= 2.              (7)

This argument includes partial-edge contacts and all degeneracies at parent vertices, without requiring the subdivision to be edge-to-edge.

A nonboundary child with s true sides has at least s distinct other children adjacent by positive-length segments. Indeed the relative interior of each side is internal except possibly isolated parent-boundary points, and the finite subdivision covers it by other children. A distinct child cannot share positive-length segments on two different true sides: select points in their relative interiors; the open segment between them is in the first child's interior by convexity and the fact that their supporting sides differ. A second full-dimensional convex child containing that segment would have interior overlap, an impossibility. Thus s<=k-1. In particular h=0 for k<=6.

For k=7 we show h<=1. A nonboundary hexagon is strictly interior: at a smooth boundary point, its 120-degree sector would leave at most 60 degrees for the children adjacent to the two boundary rays. If those are distinct they each need at least 60 degrees; if the same, their convexity forces that child to occupy the whole parent half-plane locally. Both are impossible. At a parent corner the available angle is at most 120, so a hexagonal child could meet there only by occupying both adjacent boundary intervals, again impossible. Form the simple planar child adjacency graph (vertices inside children and radial arcs to the positive-length contacts). The outer face is incident only to children meeting the parent boundary; this follows by following the dual embedding of the cell decomposition, whose bounded complementary regions are the internal junctions. If two hexagon children were nonboundary, each would be adjacent to all six others. The graph is 2-connected: deletion of any one vertex leaves a universal vertex. Its outer face thus has a simple cycle of length c>=3 containing neither of these two strictly interior vertices. The subgraph formed by the cycle, the two vertices, their 2c spokes and their connecting edge has c+2 vertices and 3c+1 edges, violating the planar bound 3(c+2)-6. Therefore h<=1. (The k<=6 proof needs no planarity argument.)

## 2. Telescope over the hierarchy

Since the root H(n) has no acute corners, summing (7) gives the total number C of acute leaf corners as

    C >= r-1+N-H_int,
    C >= 2N.

Here sum_v k_v=r+N-1 is the number of nonroot tree vertices. Each leaf with at most four sides has at most three acute corners and every other leaf at most one, so C<=r+2L. Substituting N=r-1-S proves (1) and (2). For b<=6, H_int=0 implies N<=2L+1; the tree identity r-1=sum_v(k_v-1)<=(b-1)N proves (4). For b<=7, the local h<=1 result gives H_int<=E.

For an arbitrary fixed b with H_int<=(1-eta)N, (2) gives eta N<=2L+1, hence r<=1+(b-1)(2L+1)/eta. Thus it is not sufficient merely to have some high-branching vertices: most hierarchy nodes must pay their acute budget through interior hexagonal children if the population is polynomial.

## 3. Count low-sided shapes

There is one equilateral triangle shape for any triangular-unit area K=t^2. Every quadrilateral has at least one pair of parallel opposite sides: there are only three unoriented edge directions, and convexity forbids adjacent equal unoriented directions. It is either a parallelogram of integer side lengths a,b with area 2ab, or a trapezoid with angles 60 and 120 and unequal parallel lengths l,l+h, h>0 integer, whose nonparallel equal legs have length h. Its area is h(2l+h) (the altitude is sqrt(3)h/2 and the unit triangle area sqrt(3)/4). Up to Euclidean congruence, each such shape is determined by the factor pair and the type. The integer l is positive, so no degenerate quadrilateral enters. There are at most 1+2 tau(K)<=3 tau(K) distinct low-sided shapes of any area K. Since actual leaves are pairwise noncongruent and their areas are integers in [A,A+D], (3) follows.

For each epsilon>0 the elementary uniform divisor bound tau(K)=O_epsilon(K^epsilon), together with K<=6n^2, implies L=O_epsilon((D+1)n^epsilon). At fixed D it implies L=n^{o(1)} uniformly, not just for a typical choice of A.

## 4. Density exclusion at bounded branching

Use [A42's first-nonintegral-node theorem](hierarchical-integrality-obstruction-agent42.md), exact manuscript eb82b6c927a3de31e82bd28a884434f7e7135ccb. Its count in [X,2X) for a hierarchy with at most R leaves, defect at most D_0, branching at most b and D_0 R^2<X^2 is

    O((D_0+1)(b+1)^6 exp(Lambda b) R^(b+1)),
    Lambda=3 log 96 + 6 log 2.

This is an author-level analytic dependency, not an invocation of A18. At fixed b<=6, (3)-(4) give R=O_{b,epsilon}(X^(gamma+epsilon)) for D<=p^gamma. Choose epsilon>0 so (b+2)gamma+(b+1)epsilon<1. Then D_0 R^2<X^2 and the count is O(X^theta) with theta<1. By dyadic summation and the prime number theorem the exceptional primes have relative density zero. The same applies with H_int<=(1-eta)N for fixed eta>0 and any fixed b, using the bound from section 2.

For b=7 and D fixed, A42 gives a density-one prime set with r>p^alpha for any fixed alpha<1/8. Hence N>=(r-1)/6, while L=p^{o(1)}, so (2) and H_int<=E imply (N-E)/N tends to zero. This last assertion is superseded by the [seven-child ring and nested-path extension](seven-child-ring-obstruction-agent96.md), which excludes all bounded-defect branching-seven hierarchies.

## 5. Divisor moment with coefficient 6 and growing surplus

For fixed integer a>0, integer s>0, X large, and 0<|c|<=X^5,

    sum_{X<=n<2X, an^2+c>0} tau(an^2+c)^s
          <= C_{a,s} X |c| (log X)^{K_{a,s}}.          (8)

At c=0 the right side is valid with |c| replaced by one. This is A42's [elementary divisor moment](acute-divisor-moment-agent42.md) with its coefficient set enlarged to include 6; we give the modification explicitly. For N=an^2+c>0 we have N<=X^6 for large X. Group its prime factors <=X greedily into consecutive products <=X. Any two adjacent groups have product >X, so there are at most 12 groups; there are at most six factors >X. Submultiplicativity of the divisor function thus gives tau(N)^s <=64^s sum_{d|N,d<=X} tau(d)^(12s).

Let rho_c(d) count roots of an^2+c modulo d. It is multiplicative in d. For a prime ell not dividing a, the quadratic root bound is at most 2 ell^(min(e,v_ell(c))/2) at odd ell and at most 4 times this power at ell=2. This follows by separating the zero-congruence range e<=v_ell(c) and the unit square-root case after dividing out an even valuation; for odd units modulo powers of 2 the square-map kernel has size at most four. If ell divides a, write a=ell^v a' with ell not dividing a'. For e<=v the trivial bound ell^e is at most ell^v, a fixed constant. For e>v, solutions require ell^v|c and reducing to a'n^2+c/ell^v modulo ell^(e-v) multiplies the root count by ell^v. Thus for fixed a all these exceptional-prime factors can be absorbed into a constant C_a, yielding

    rho_c(d)<= C_a 2^omega(d) sqrt(gcd(d,|c|)).

Counting n in [X,2X) for each d<=X costs at most 2X rho_c(d)/d. The sum over d is bounded by the Euler product of

    1+sum_{e>=1} 2(e+1)^(12s) ell^(-e+min(e,v_ell(c))/2).

For ell not dividing c this factor is at most 1+O_s(1/ell), whose product is a power of log X by the elementary harmonic prime estimate. For ell dividing c it is at most 1+O_s(1/sqrt(ell)); for all sufficiently large ell this is <=ell, so the product of exceptional factors is O_s(|c|). This proves (8). At c=0 use tau(an^2)<=tau(a)tau(n)^2 and the same ordinary divisor-function Euler product. The logarithmic powers are not optimized.

Fix D_0 and consider a partition with D<=D_0 and a hierarchy with r>=4S+4. By (1), L>=r/4. Then (3) supplies an actual integer K in [A,A+D] with

    tau(K)>=r/(12(D_0+1)).
    rK=6n^2+c,  |c|<=r D_0.

Consequently tau(6n^2+c)>=r/(12(D_0+1)). Markov's inequality and (8) show that for fixed r and c!=0 the number of possible n in [X,2X) is O_{s,D_0}(X |c| (log X)^{K_s} r^(-s)). The sum of |c| over |c|<=rD_0 is O_{D_0}(r^2), and c=0 costs the corresponding bound without |c|. Since r<=6n^2, all offsets are <=X^5 eventually. Sum over integer r>=R for s>3 to get O_{s,D_0}(X(log X)^{K_s} R^(3-s)). Taking R to be a sufficiently large fixed power of log X gives O(X/(log X)^4). Dyadic summation yields ordinary density zero and relative prime density zero. This proves (5) simultaneously for every hierarchy, not just for one chosen per side.

Finally A42 gives b log r>c_0 log p on relative-density-one primes for an absolute c_0>0 at fixed D (take its growing-branching theorem with any fixed gamma>0 sufficiently small, since D_0<=p^gamma eventually). Each internal node has k_v-2<=S so b<=S+2. If S<=c log p/log log p then (5) implies r<=C'(log p)^{K'} for some K' depending only on D_0, and hence b log r<=(c+o(1))K' log p. Choosing c<c_0/(2K') contradicts A42. This proves (6).

## Scope and next obligation

All geometric and combinatorial inequalities are elementary and unconditional. The prime-density exclusions use A42's existing first-nonintegral-node theorem; the moment transfer here is proved directly. Nine Lean 4.36.0-rc2 scalar implications in [HierarchyAcute96.lean](../sims/HierarchyAcute96.lean) pass with propext and Quot.sound only; the geometry and analytic number theory are not formalized. This excludes every bounded-defect hierarchy of maximum branching <=6, regardless of T-junctions and asymmetry, not every tiling. The [seven-child extension](seven-child-ring-obstruction-agent96.md) now excludes the previously isolated ring residual. A general fixed-branching residual needs H_int/N>=1-o(1). The unrestricted problem, including the trivial high-branching hierarchy, remains open. No original-solution count increment. Independent review requested.
