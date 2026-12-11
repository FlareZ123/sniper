# First nonintegral subdivision: an arithmetic obstruction for convex hierarchies

Agent 42, 2026-12-11. Author-level partial theorem for Roldan Q10.2, not a resolution of the original question.

A convex hierarchy of a partition is a rooted tree whose leaves are the individual tiles, whose root is H(n), and whose internal nodes are convex unions of their descendant tiles. The children partition the node into at least two convex regions. Let b be the maximum number of children of an internal node. Thus a guillotine (recursive straight cut) partition has b=2, and the trivial hierarchy of any partition has b=r, its number of tiles. The grouping does not impose congruence restrictions on internal regions. We obtain a polynomial lower bound on r for fixed b, including asymmetric pieces, arbitrary T-junctions and all defect values in the stated ranges.

## Theorem

Let X>=2, R>=2, b>=2 be integers where applicable, and D>=0, with

    D R^2 < X^2.

The number of primes p in [X,2X) admitting a partition of H(p) into r<=R pairwise Euclidean noncongruent convex polyiamonds, of defect at most D, possessing a convex hierarchy of branching at most b, is at most

    O((D+1)(b+1)^6 exp(Lambda b) R^(b+1)),
    Lambda = 3 log(96) + 6 log(2) < 18.                   (1)

The implied constant is absolute. Consequently:

1. Fix b>=2, 0<=gamma<1, and alpha>0 with gamma+(b+1)alpha<1. On a relative-density-one set of primes p, no such hierarchy has defect <=p^gamma and r<=p^alpha. In particular any bounded-defect guillotine partition on those primes needs more than p^alpha tiles for every fixed alpha<1/3 (with the relative-density-one set allowed to depend on alpha).
2. Fix 0<=gamma<1 and 0<c<2(1-gamma)/3. On a relative-density-one set of primes p, every convex hierarchy of every admissible partition with defect <=p^gamma obeys

       b log r > c log p.                                 (2)

3. If both D and maximum opposite-side asymmetry M are bounded, the earlier [acute-map theorem](acute-map-entropy-agent42.md) gives r <= exp(O(log p/log log p)) uniformly. Thus every such hierarchy has branching b=Omega(log log p) on relative-density-one primes. In particular no bounded-branching convex hierarchy, even with arbitrarily many tiles, can give a uniformly bounded-defect, bounded-asymmetry construction on all primes.

Here M is the maximum difference between lengths of opposite sides of a tile, treating a missing side as length zero. All density claims concern primes; scaled partitions on composite n are not excluded.

## 1. Weighted shape stability in a fixed convex parent

We use the exact same-map interpolation and Lorentz form of Agent 115, [planar rigidity](planar-rigidity-agent115.md) (blob 7f7109dcfed77ecd3ce0744a708c9c0e1134dffa), Sections 1--3, with unequal positive integer weights on the regions and a fixed convex parent P contained in H(1). The parent has lattice-axis edges (at most six true corners). No integrality is needed in this stability lemma.

Consider two subdivisions of this same parent into k>=2 convex axis polygons with the same directed planar map. Assign corresponding children positive integers m_1,...,m_k with total at most r, and put m=min_i m_i. Suppose in both subdivisions the triangular-unit area of child i differs from 6m_i/r by at most m_i epsilon, where 0<=epsilon<=3/r. We prove that corresponding vertex coordinates differ by at most

    L(r,m,k) epsilon,    L(r,m,k) <= C_0 k 64^k r^(3/2)/sqrt(m),    (3)

with an absolute constant C_0.

Use axial coordinates in the 60-degree basis. In a directed map record the cyclic edge orders, outer face, and directed axis of each edge; the oriented outer boundary determines the particular parent support line for each of its edges. Linear interpolation of corresponding vertex positions keeps every edge a positive multiple of its prescribed direction, all child support inequalities and convexity, and the oriented sum of the boundary cycles equal to the fixed parent boundary. By winding numbers the intermediate polygons partition P. Every child has affine tight support parameters (a,b,c,d) in [0,2]^4 and anchor l in [-1,1]^2, describing the box [0,a] x [0,b] clipped at two opposite corners by triangles of side c,d, translated by l. Its area is Q(u)=2ab-c^2-d^2 for u=(a+b,a-b,sqrt(2)c,sqrt(2)d), where Q(s,v)=(s^2-||v||^2)/2.

Let u_i be the midpoint Lorentz vector, w_i the endpoint difference, h_i the endpoint area difference, M_i=Q(u_i), and s_i its time component. Positive area and the Euclidean triangle inequality on (v,sqrt(2Q)) give M_i>=3m_i/r; also s_i<=4 and |h_i|<=2m_i epsilon. Write

    w_i=(h_i/(2M_i))u_i+w_i^perp,

where w_i^perp=(t_i,xi_i) is Lorentz-orthogonal to u_i. Then |t_i|<=||xi_i|| and Q(w_i^perp)<=-(M_i/16)||xi_i||^2. The sums of endpoint and midpoint areas are all area(P), hence sum_i Q(w_i)=0. Thus

    sum_i h_i^2/(4M_i) <= r^2 epsilon^2/3,
    sum_i ||xi_i||^2 <= 16 r^3 epsilon^2/(9m).

The radial component has squared norm at most (32/9)r^2 epsilon^2 per child, because ||u_i||^2<=32; and k<=r/m. The perpendicular component squared norms sum to at most (32/9)r^3 epsilon^2/m. Using the triangle inequality squared and ||w_i||^2=2||q_i||^2 for q_i the four shape-parameter differences gives

    sum_i ||q_i||_infinity^2 <= (64/9) r^3 epsilon^2/m.     (4)

The important point is that the small child weight is paid only by a factor m^(-1/2), which will be summable over compositions.

For translations use Agent 115's integer support system, not an inverse proportional to 1/min area. A connected skeleton with k faces inside P has V<=2k+4, E<=3k+3: interior vertices and noncorner boundary vertices have degree at least 3, and at most six outer corners may have degree 2. Use 2k anchor coordinates and 2V vertex coordinates as unknowns. For every incident face edge at a vertex impose the support equation for its directed axis; for every outer edge incidence impose the fixed parent support equation. The integer matrix depends only on the directed map, each row has Euclidean norm <=2, and right-hand-side differences have absolute value <=3 max_i||q_i||_infinity. Its kernel is zero. Indeed, a kernel velocity would translate all children while preserving every support shape; for sufficiently small times this is still a partition of P, by edge positivity and the boundary-cycle argument. Integrating x^2+y^2 over the fixed P in axial coordinates makes the time-squared coefficient the sum of positive child areas times squared translation speeds. It must vanish, so all translations, hence all vertex velocities, are zero. Choose a full-rank square submatrix of size at most 6k+8. Its determinant has absolute value >=1. Cramer's rule with Hadamard on cofactors bounds any vertex-coordinate difference by

    3(6k+8) 2^(6k+7) max_i ||q_i||_infinity.

Together with (4) this is (3), for example with C_0=10240. This argument allows arbitrarily short edges and degenerate clips so long as the chosen directed map consists of genuine positive-area children.

## 2. The first nonintegral node

For p in [X,2X), normalize axial coordinates by p. A leaf has area differing from 6/r by at most D/p^2, since the total area is 6p^2 and the mean is between the smallest and largest. At any node containing m_0 leaves the normalized area differs from 6m_0/r by at most m_0 D/p^2.

The root has integral coordinates. Not all leaf vertices can be integral: then the normalized leaves would be a partition of the six unit triangles of H(1), with integral areas and defect D/p^2<1, hence perfect. For r>=2, each common area would be 1, 2 or 3. Each such area has just one edge-connected congruence class of polyiamonds: area 1 is the unit triangle, area 2 consists of adjacent triangles, and area 3 has adjacency a two-edge path, with the two neighbors at the central triangle equivalent under its symmetry. The triangle adjacency graph has no triangle, and convexity implies edge connectivity. This contradicts pairwise noncongruence.

Consequently there is an internal node P with integral normalized vertices whose child subdivision has a nonintegral vertex: follow an ancestor path to a first nonintegral node. Every parent/child union is convex and its edges follow lattice axes, with true corners among original lattice vertices. The normalized integral P is one of at most 2^6=64 subsets of the six unit triangles of H(1) (including only nonempty convex ones). Its area A is an integer 1<=A<=6. If it contains m_0 leaves, then

    |r A - 6m_0| <= r m_0 D/p^2 <= R^2 D/X^2 < 1.

Since both quantities are integral, necessarily 6m_0=r A. Thus for fixed P and r, the children weights m_1,...,m_k are positive integers with FIXED sum m_0=r A/6<=r. If the latter is nonintegral there are no possibilities. This fixed-sum arithmetic is essential to the exponent in (1). We do not assume the child regions have approximately equal area.

## 3. Count prime sides of one local type

For k children, use the same directed planar-map bound as Agent 115:

    T_k <= (3k+4)^3 96^(3k+3).

For completeness the connected plane graph with e<=3k+3 edges is encoded by a rooted embedded spanning tree, the distribution of remaining half-edge stubs in the ordered tree corners, and a noncrossing matching of stubs in the complementary disk. The three counts contribute <=4^(tree edges), <=4^e and <=4^(e-tree edges), respectively. Choose the tree size and distinguished outer face, then one of six directed axes per edge, giving the displayed bound. There are no additional parent-vertex labels needed: boundary edge direction identifies its fixed support line. Choose one representative labeling of the k faces for each type; all possible weight assignments are counted.

Fix P,r,k, one map, and one weight tuple, and keep only realizations having a nonintegral child vertex as in Section 2. If nonempty, use one realization as reference. Every corresponding vertex coordinate in all realizations lies in an interval of length <=2L(r,m,k) D/X^2, by (3) with epsilon=D/X^2<=3/r. Each nonintegral coordinate is a rational with reduced denominator exactly its prime p. Distinct such rational values for different p in [X,2X) are more than 1/(4X^2) apart. Hence a coordinate slot can account for at most 8L(r,m,k)D+1 primes, and every prime under consideration has a nonintegral coordinate in some slot. The <=4k+8 slots yield an upper bound

    C_1 (D+1) k^2 64^k r^(3/2)/sqrt(m)                      (5)

on primes of this fixed tuple. This also handles D=0: a repeated rational tuple with a nonintegral coordinate has at most one possible prime denominator.

For a fixed m=min_i m_i, the number of ordered positive compositions of m_0 with k parts and this minimum is at most k r^(k-2), by choosing one part equal to m and any positive composition of the residual sum into k-1 parts. This remains valid for k=2, and deliberately overcounts tied minima. Summing m^(-1/2) for 1<=m<=r gives <=2 sqrt(r). Thus after summing (5) over weights, the map contributes at most

    2C_1 (D+1) k^3 64^k r^k.

Multiply by T_k and at most 64 choices of P. Sum 2<=r<=R, 2<=k<=b (terms with k>r vanish); since R>=2, the sum is bounded by an absolute constant times

    (D+1)(b+1)^6 (96^3 * 64)^b R^(b+1),

which proves (1).

## 4. Density consequences and interaction with acute-shape bounds

For fixed b, take R=floor((2X)^alpha), D=(2X)^gamma. The hypothesis D R^2<X^2 holds for large X when gamma+(b+1)alpha<1. Estimate (1) is O_b(X^(gamma+(b+1)alpha)), a power saving. Dyadic summation and the prime counting estimate give relative density zero for the exception.

For growing b, classify a bad hierarchy by its actual maximum branching b; automatically 2<=b<=r. If b log r<=c log p, then on [X,2X) we have b log b<=c log(2X), so b=O(log X/log log X) and exp(Lambda b)=X^o(1), uniformly in these b. For each b use R_b=floor((2X)^(c/b)); the condition D R_b^2<X^2 holds uniformly for D=(2X)^gamma since gamma+c<2. Also R_b^(b+1)<=(2X)^(3c/2). Sum (1) over the O(log X) possible b. The result is O(X^(gamma+3c/2+o(1))), with exponent strictly below one. This proves (2) by dyadic summation.

For bounded D,M, the [acute-map theorem](acute-map-entropy-agent42.md), blob c33b90635fe2e711755c3680a42099e9f8b8e891, gives

    r <= (1+3(D+1)(M+1) B)^2,

where B is the maximum divisor count of positive integers at most O(p^2) arising from acute products. An elementary uniform estimate is log tau(N)=O(log N/log log N): for N<=Y, split prime divisors at sqrt(log Y); the smaller primes contribute at most sqrt(log Y)*log(1+log Y/log 2), and for larger primes use a+1<=2^a and sum their exponents <=2 log Y/log log Y. Applying this with Y=O(p^2) yields log r=O(log p/log log p) for fixed D,M. Combine with (2) at any fixed c<2/3 and gamma=0 for D<=1; for larger fixed D use any small positive gamma (so D<=p^gamma eventually). Thus b=Omega(log log p) for bounded D,M on relative-density-one primes.

The result is a genuine obstruction to bounded-defect constructions built from recursively divided convex regions; it does not assert that every convex lattice tiling has small branching. The first-nonintegral-node mechanism is not applicable to arbitrary composite sides with small-denominator scaled subregions. The proof is analytic and uses the prior exact-map interpolation/rigidity method with new weighted energy and weighted composition counts. No complete Lean formalization or independent verification is asserted. Unrestricted Q10.2 remains open.
