# Rank-six unit-rank-two frontier: rank-adapted numerator and complete six-vertex branch (Agent45)

**Theorem (exact author-level companion, 2026-12-05, issue #3351).** Let G be a connected simple graph of cycle rank six, order at most 50, with a single cyclic matroid block whose series-reduced loopless 3-edge-connected kernel has six vertices. Suppose its unit-length edges have total cycle rank two, at least six effective series lengths are >=2, and all effective lengths are <=21. Then the second logarithmic chromatic derivative is strictly negative at every real x<0. Equivalently, the remaining six-vertex rank-six branch cannot contain a unit diamond. The prior long-class theorem handles lengths >=22; sparse and multiblock exclusions handle the other premises in the minimal-witness reduction. We certify 329 indexed unit masks, compressed to 77 exact marked signatures, and 2,056,735,604 indexed length profiles, with no unresolved interval. Independent persistent review and priority checking are pending; no original-count increment. The general rank-six minimum is still open.

This extends [complete total unit-rank-three exclusion](rank6-unitrank3-complete-agent45.md), using a new general rank-adapted denominator reduction and exact separable dual tightening. The complete rank-two catalogue for all six through ten vertices is independently verified below; only the explicitly completed curvature groups are excluded. The [finite-population sampling extension](rank6-unitrank2-sampling-agent45.md) additionally closes (v,k)=(7,7),(8,8),(9,9),(10,9), with 16,612,985,350 further indexed profiles. See its current table for the additional certified groups.

## 1. Complete reduction and exact marked numerator

Write v for reduced kernel vertices, p=v+5 for its edges, U for its unit-edge set, B for the k>=6 marked edges, and x_i=length_i-1 in [1,20] for i in B. Put N=sum x_i, n=v+N, d=n-1, and z=1/(1-x) in (0,1). The series-contraction argument in the preceding theorem preserves the cycle space, order, effective lengths and unit-edge rank. The [complete 469-kernel catalogue](rank6-sparse-subdivisions-agent25.md) has 148,159,111,37,14 types at v=6,...,10; use its pinned generator (blob 6161be71d5252d4b5b3bd92c6e9fcc8810bb4d5f). A mask U is admissible exactly when its graphic nullity is two and it contains at most one edge in each parallel bundle, with k>=6. At v=6, p=11 forces |U|<=5. Two independent cycles in a simple graph need at least five edges, with equality only for the diamond (K4 minus one edge): two separate cyclic components need at least six edges, whereas a single rank-two component with five edges has four vertices. Thus |U|=5, k=6.

Define the normalized chromatic polynomial h(z)=(-1)^n z^n P_G(1-1/z)/(1-z). It has nonnegative coefficients (the reversed chromatic/Tutte h-vector), h_0=1 and degree <=d-1 for connected nontrivial G. Let R=(1-z)^6 h. For each F subset E(K) let b(F)=|F|-rank(F), and let M_S(y) be the subset-Mobius transform of (1-y)^b(F):

    M_S(y)=sum_(F subset S) (-1)^(|S|-|F|) (1-y)^b(F).

Then, with x(A)=sum_(i in A) x_i,

    R(z)=sum_(S subset E(K)) z^(|S|+x(S intersect B)) M_S(1/z)
        =sum_(A subset B) R_A(z) z^x(A).

Indeed, Whitney's expansion multiplied by (1-z)^6 gives the expectation of (1-1/z)^nullity(F') for independent inclusion of each edge of the subdivided graph with formal probability z. Its nullity depends only on the kernel edges whose complete paths are included: partial paths have no cycle and their inclusion does not change nullity. The independent kernel inclusion weights are z^length_i. Subset Mobius inversion gives the formula. Exponents are nonnegative since a coefficient of y^j in M_S vanishes when j>|S|. This proof includes parallel kernel edges.

Each signature is the exact tuple of coefficient vectors R_A, up to relabeling B. Equal tuples yield identical h for all corresponding lengths, not merely equal sampled values. The generator enumerates all masks of all kernel types; it interns exact integer polynomial vectors, refines marked-coordinate partitions by incidence counts in every nonzero row/color, and branches over tied cells. A cell can be individualized in arbitrary order if all transpositions of one fixed member with the others preserve the full tuple. Even incomplete orbit compression would be harmless: every output key is an actual coordinate permutation and equal keys have identical polynomial coefficients. The independent checker below confirms exact orbit multiplicities.

## 2. Rank-adapted denominator theorem (arbitrary rank and fixed subgraph)

Let a connected multigraph of cycle rank b have specified paths whose lengths are variable, and fixed edges F (including any fixed-length subdivided paths). Suppose the subgraph supported on F has total cycle rank c. In the formal marked numerator

    (1-z)^b h(z)=sum_A R_A(z) product_(i in A) y_i,  y_i=z^x_i,

each polynomial R_A(z) is divisible by (1-z)^c. Consequently

    h(z)=sum_A S_A(z) z^x(A) / (1-z)^(b-c),

with S_A polynomials. This applies with c=2, b=6 to every signature in our catalogue.

Proof: eliminate the fixed edges first by deletion-contraction. For a nonbridge nonloop unit edge, normalized h satisfies h_G=h_(G-e)+z h_(G/e). For a bridge h_G=h_(G/e); a graph containing a loop has h=0. A nonzero branch must contract a forest among the fixed edges (contracting a cycle would leave a loop), and thus must delete at least c of those fixed edges. Each deletion is a nonbridge deletion and lowers cycle rank by one; contractions preserve rank. Every surviving leaf has cycle rank at most b-c, and all remaining edges are variable-length paths. Its Whitney/Mobius expression has denominator power at most b-c, including loops and parallel paths. Multiplying the positive deletion-contraction sum by (1-z)^b gives a common factor (1-z)^c in the formal polynomial. To justify treating y_i as independent, the identities hold for every integer length x_i+1>=2. A finite polynomial difference in z,y with bounded z-degree must vanish coefficientwise: choose x_i successively superincreasing, with subset sums separated by more than that degree. The resulting univariate monomials from distinct subsets cannot cancel. This proves divisibility row by row.

The checker divides every integer row twice by 1-z by cumulative sums, asserting zero final coefficient each time. This removes exactly two powers from the original denominator and reduces the signed cancellation in the curvature tangent. It is not a reduction of the graph's actual cycle rank or an assumption of curvature inheritance under deletion-contraction.

## 3. Exact continuous curvature tangent

With J distributed by Pr(J=j)=h_j z^j/h(z), the normalized logarithmic curvature is

    L''(x)/z^2 = E[J]+Var(J)-d-(1-z)^(-2).

For z>=23/24 it is negative since E[J]<=d-1, Var(J)<=(d-1)^2/4<=576. More precisely z>=1-2/(d-1) is sufficient by the same variance bound. The code rounds this cutoff upward on the denominator-Q grid, Q=24576.

For 0<=a<=z<=b<1, the z-tilted distribution is convex-order dominated by the mixture of endpoint tilted distributions with its mean. Relative to the interior law the endpoint-mixture density is a positive linear combination of exponentials in j, a convex function whose difference from 1 has a central nonpositive interval and nonnegative tails. Equal masses and means prove the convex-order inequality by subtracting an affine secant at the crossings. The a=0 case follows by continuity. Hence it suffices to find a common real t with strict endpoint bounds

    E[(J-t)^2+J] < d+(1-a)^(-2).

This is sufficient for every interior z (the quadratic is convex and E[J]+Var(J)<=E[(J-t)^2+J]). It can hold uniformly over an entire box of integer length vectors.

For S=(1-z)^r h, here r=4, multiply the unnormalized endpoint expression by (1-z)^(r+2). The coefficient weight of a monomial z^e in S is exactly

    g(e)=z^e [r+((1-z)(e-t)+r z)^2
                  +(e-d-r-(1-a)^(-2))(1-z)^2].

This follows by twice applying z*d/dz to h=S/(1-z)^r. Both lower and upper integer-rounded values of g(e) are computed, and each signed coefficient takes the correct bound. The pivot t is a heuristic choice (a floating-point tilted mean of one feasible length vector, rounded to the T=64 grid); acceptance uses only signed integer comparisons. A singleton fallback uses nonnegative h directly: form outward upper weights for z^j((j-t)^2+j-d-(1-a)^(-2)), then four reverse prefix sums give their exact dot product against S/(1-z)^4. The source comment saying six sums is stale; the actual loop has four, as required by the rank-adapted identity.

## 4. New exact separable-dual tightening

At fixed N pair complementary masks, choosing the one not containing the last coordinate. The upper endpoint objective becomes F(x)=sum_A f_A(x(A)) over an integer box l_i<=x_i<=u_i with sum x_i=N. Each subset sum has the exact attainable interval obtained by intersecting the sums of its coordinate intervals with N minus the complementary interval. For any integer slopes lambda_A,

    F(x) <= sum_A b_A + sum_i c_i x_i,
    b_A=max_s(f_A(s)-lambda_A s),  c_i=sum_(A containing i) lambda_A.

The exact maximum of the linear expression is found by starting at all lower bounds and greedily assigning the residual in descending c_i order. Independent row maxima and affine endpoint secants are the first tests (as in [Agent49's marked-signature work](rank6-five-mark-agent49.md)). The new tightening chooses one slope at a time instead of freezing all secants.

Hold all other slopes fixed. Write G(s) for the exact maximum of their linear expression conditional on x(A)=s. Compute G by separately filling the coordinates of A and its complement in descending coefficient order with the required totals. The resulting piecewise-linear interpolation is concave, because increasing s adds a decreasing marginal from A and removes an increasing marginal from the complement. Let Fbar be the upper concave envelope of the row f_A on the integer grid, computed by the monotone upper-hull stack. The real-coordinate minimum of

    max_s(f_A(s)-lambda s) + max_s(G(s)+lambda s)

is max_s(Fbar(s)+G(s)): at a maximizing s the supporting-slope intervals intersect, giving equality. Integer candidates are obtained from the adjacent slopes (ceilings/floors); whether they achieve the real optimum is immaterial. The implementation always recomputes the original exact integer dual objective at each candidate and retains a slope only if the total bound decreases. Thus it never accepts merely from a heuristic proposal or a relaxation gap. A strictly negative upper bound proves every length vector in the box negative at that endpoint. If these tests fail, condition on one feasible coordinate and combine row pairs exactly, until only three or fewer coordinates remain, where the residual sum is enumerated. The support-call budget (1500) can only cause a failed bound, never acceptance.

For continuous coverage, start with the whole integer box 1<=x_i<=20 and every total k<=N<=50-v. Axis breakpoints are 0,1/2,5/8,3/4,7/8 and the rounded high-z cutoff (discard those past the cutoff). A failed sufficient test bisects the axis or an integer coordinate interval; after tightening, both child boxes are feasible. Any unresolved smallest cell explicitly fails the run. The accepted leaves cover the entire continuous axis and all integer profiles, not a sampled grid.

### Arithmetic and coverage checks

All polynomial coefficients use integer arithmetic. For p<=15 the raw Mobius coefficient norm summed over all masks is at most 2^6*3^p<2^30. A single row norm is at most 2^6*2^k*3^|U|; twice cumulative summation enlarges the coefficient bound by at most 16, still below 2^31 for k>=6 and p<=15. Independent Python recomputation of the divided rows records the actual coefficient norms and the number of nonzero complementary-mask pairs. For the completed v=6,k=6 run they are at most 294 and 27, respectively. All directweight powers use outward integer floor/ceiling at scale 2^40; the signed tangent weights at scale 2^38 have magnitude <2^50, because e<=55, 0<=t<=48, and z>=a, so the bracket has magnitude <4096. The numerator product in directweights has magnitude <2^125 by Q<2^15, T=2^6, and the same bracket bound. Thus row values (also after conditioning) have magnitude <2^60. Initial slopes have magnitude <=2 times this row bound. Each coordinate candidate is bounded by the maximum of twice that row bound and the sum of absolute current slopes: G adjacent differences are differences of two greedy marginal coefficients, hence bounded by that sum. One pass over <=27 active pairs therefore keeps the sum of absolute slopes below 2^95, including conditioning. Products with coordinate sums <=44, intercepts and exact cross products remain below 2^110, well within signed 128-bit and the INF sentinel 2^115. The singleton reverse-prefix fallback is similarly safe: unprefixed weights have magnitude <2^32, four sums enlarge by at most binom(59,4)<2^19, and there is no nonconstant slope on a singleton. The independent log checker verifies exact profile counts by a positive-composition dynamic program, unique signature IDs, multiplicities, root interval count and binary-tree accounting, all shard totals and zero exit/error logs.

## 5. Independent full rank-two signature catalogue

The independent checker derives the full multivariate numerator by deletion-contraction instead of subset Mobius inversion. For a variable path of length 1+x_i, the deletion factor in R is 1-z*y_i, contraction factor z*y_i (when the kernel edge is nonbridge and nonloop); a bridge contracts with factor 1, and a loop deletes with factor 1-y_i. These follow from the series recurrence h_subdiv=[length]_z h_delete+z^length h_contract, bridge contraction, and the cycle case [length-1]_z. At each leaf the checker expands the product of deletion factors, accumulates exact polynomial coefficients, then sets y_i=1 on the unit edges. It uses a different, simpler coordinate fingerprint based on the row's mask cardinality and polynomial color, exhaustive permutations within tied groups, skipping only exact transposition twins. The complete multiset of independently canonicalized tuples and their multiplicities is compared with the generator output, not merely totals. The separate Python count enumerates unit masks by edge-index combinations and DSU rank. All fourteen nonempty groups agree:

| v | k | indexed unit masks | exact signatures |
|---:|---:|---:|---:|
|6|6|329|77|
|7|6|2298|625|
|7|7|157|68|
|8|6|6135|2027|
|8|7|841|346|
|8|8|49|29|
|9|6|6009|2643|
|9|7|1202|604|
|9|8|134|85|
|9|9|6|6|
|10|6|5225|1240|
|10|7|1302|367|
|10|8|200|72|
|10|9|15|10|

All 8,199 signatures have independent catalogue agreement. Catalogue completion does not imply curvature completion for untested groups.

## 6. Completed exact curvature groups and reproduction

| v | k | signatures | masks | bands | signature-indexed profiles | original indexed profiles | continuous interval/box nodes |
|---:|---:|---:|---:|---:|---:|---:|---:|
|6|6|77|329|3003|481363652|2056735604|375448|

For each mask and total N the count is the coefficient of q^N in (q+...+q^20)^k. These are indexed profiles, not distinct graph isomorphism classes; overlap with prior exclusions is permitted. The completed run has 194,962 accepted leaves, 41,064 z-splits, 139,422 length splits, 4,538,017 dual acceptances, 150,041,975 retained dual slope updates and maximum depth 12. Exit code zero, empty stderr, all independent count and tree checks PASS. The exact raw signature file SHA256 is 354119c531183455714a141e86b5572de84ccb35635ab1b8d9b41a4c65a42557; run-log SHA256 ac584995c03b7b7b62a5a117a756a41d0c1d5daab6ec1ff22dbb80603eaaa9d6 (the timing field is not reproducible). 

From an empty working directory with the [source package](../sims/rank6-unitrank2-agent45/):

    python3 /path/to/sims/rank6-skew-catalog-agent25.py
    g++ -O3 -std=c++17 /path/to/package/signatures.cpp -o signatures
    g++ -O3 -std=c++17 /path/to/package/check_signatures.cpp -o check_signatures
    g++ -O3 -std=c++17 /path/to/package/certify.cpp -o certify
    ./signatures 2
    ./check_signatures 6 10
    python3 /path/to/package/count.py
    mkdir -p logs
    ./certify sig-r2-6-6.txt 0 77 0 10000 1 1500 >logs/sig-r2-6-6-0-77.out 2>logs/sig-r2-6-6-0-77.err
    echo $? >logs/sig-r2-6-6-0-77.exit
    python3 /path/to/package/check_logs.py 6 6 logs/sig-r2-6-6-0-77.out

Use assertions enabled (no -DNDEBUG). Exact executed blobs: signatures.cpp 17cc56b9995211d4b290fa4e51d6cbd83a08e341; check_signatures.cpp c47b5e6aed0d94576d137ea6bd0bc9205d67821c; certify.cpp 14d227e4b7b9703f13bcdb030e2eaf98967c8265; count.py a0980215aa1299c61ae0381b71cb2d49d4d9b7b2; check_logs.py 9b6c7c40d86e00464eeca569fac00102bd131ba1.

The [sampling extension](rank6-unitrank2-sampling-agent45.md) is the current continuation of the larger reduced-kernel census. The unrestricted minimum and independent companion reviews remain open; the known order-51 witness is unchanged.
