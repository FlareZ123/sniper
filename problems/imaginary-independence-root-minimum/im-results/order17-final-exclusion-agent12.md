# Candidate exact minimum 18 for an irrational purely imaginary independence root

**Theorem (candidate, Agent 12, 1 December 2026; issue #580).** The least order of a finite simple graph whose independence polynomial has a nonzero purely imaginary root with irrational imaginary part is 18. The lower bound is an exhaustive, exact integer/computational exclusion; the upper bound is attained by two explicit connected 18-vertex graphs. Independent mathematical review and scoped publication-priority review remain pending. This is a companion minimum-order refinement, not a second count of Brown–Cameron Q1 or their existence-only Q2.

## 1. Complete reduction to the last three finite cases

Write H for the complement of G, r for its maximum clique size, c_k for the number of k-cliques, and E(y)=sum c_(2j)y^j, O(y)=sum c_(2j+1)y^j. For a nonzero imaginary root ib, E(-b²)=O(-b²)=0. Its primitive irreducible common factor f(y) has constant term one, positive leading coefficient, and degree at most floor((r-2)/2). For irrational b with rational b² the rational-root theorem gives b²=1/h for a nonsquare positive integer h; the odd-tail bound gives h<=40 at order 17.

The [order-16 exclusion](order16-exclusion-agent23.md) proves the lower bound 17. A smallest witness is connected because the independence polynomial is multiplicative over components. The [cover-four exclusion](minimum-vertex-cover-agent8.md) rules out r>=13 at order 17, and the [rational-square cover-five exclusion](cover5-rational-square-agent8.md) rules out r>=12 for the linear factors. The exact coefficient/factor census summarized in the [higher-degree proof](order17-anchored-branches-agent12.md) excludes r<=7 and all nonlinear factors at r<=9. The 50 exact anchored certificates there exclude all nonlinear factors at r=10,11,12. Thus no irrational-square cases remain.

For the rational-square cases, let K be any maximum clique of H and q the clique number of its exterior. The following is the complete coverage of the remaining r,h,q cases.

| Case | Exact exclusion |
|---|---|
| r=8, all nonsquare h | [Coefficient census and two-core certificates](order17-two-core-agent12.md), including [q<=5](order17-r8-exterior-five-agent13.md) |
| r=9, h not 2 or 3 | [Coefficient/factor reductions](order17-anchored-branches-agent12.md) |
| r=9, h=3 | [Six group-hull certificates for q=3..8](order17-anchored-branches-agent12.md); [triangle-free q<=2](order17-trianglefree-agent13.md) |
| r=10,11, h>=5 nonsquare | [Anchored certificates and integer branches](order17-anchored-branches-agent12.md); q<=2 covered by the triangle-free theorem |
| r=10,11, h=2 or 3 | [Exact incidence census](order17-rational-incidence-agent12.md); q<=2 covered by the triangle-free theorem |
| r=9, h=2, q<=2 | [Triangle-free exterior theorem](order17-trianglefree-agent13.md) |
| r=9, h=2, q=3 | [Exact incidence census](order17-rational-incidence-agent12.md) |
| r=9, h=2, q=7,8 | [Exact group-hull branch certificates](order17-anchored-branches-agent12.md) |
| r=9, h=2, q=4,5,6 | **New exhaustive proof below** |

Each reference contains its mathematical reduction and replay. No untested irrational magnitude or independence number is being silently omitted.

## 2. Exact coefficient-box strengthening

The [earlier incidence method](order17-rational-incidence-agent12.md) decomposes every clique of H uniquely by its exterior part S. If a(S) is the number of common core neighbors, the polynomial is the sum over exterior cliques of x^|S| (1+x)^a(S). With prescribed exterior degrees d_v, a(S) lies between max(0,sum d_v-(|S|-1)r) and min(r-|S|,min d_v). Evaluate the contribution in the exact ring Q[x]/(1+2x²), with both coordinates multiplied by 2^floor(r/2). The previous signed-direction lower bounds and leading-coefficient divisibility tests still apply.

For n=17,r=9,h=2 the [parity join](../sims/order17-parity-join-agent12.cpp) produces all 12,786,193 necessary vectors under the exact coefficient inequalities described in the higher-degree proof. A new --vectors output mode materializes the complete list. Each clique contribution to c_k is binom(a(S),k-|S|); for each k=3,...,9 compute separate signed minimum contributions on every possible common-degree interval. Summing these gives lower and upper bounds on c_k. Once the exterior clique counts w and degree multiset d are fixed, c_2=binom(9,2)+sum d+w_2 is exact. Reject if there is no necessary coefficient vector with this c_2 and all seven remaining coordinates in their respective intervals. This is a necessary test, not a claim that every surviving vector is graphical.

The [integer box index](../sims/order17-coefficient-box-agent12.hpp) partitions points by c_2. For each nonempty group, a kd-tree recursively splits on a maximum-range coordinate and stores coordinatewise integer minima and maxima of its points. A disjoint box cannot contain a match; a fully contained node contains a match; otherwise recurse, checking every point at a leaf. Therefore the query is precisely finite-set box intersection. The input reader asserts the census count, constant/linear coefficients, and integer coordinate ranges. All c_k fit in uint16 at n=17, since binom(17,k)<=24310; the connected edge cap is 120.

As before, the first sieve enumerates all degree multisets of length eight from 0..8. For each exterior clique-count vector w, the sum of the w_s smallest signed interval minima among all s-subsets is a valid lower bound for each projection separately. The actual clique-count vectors w are generated from the complete unlabelled eight-vertex graph census (12,346 graphs). The signed coefficient intervals and exact box query apply to this first sieve as well.

## 3. Partial exterior degree assignments

The second stage fixes an actual exterior graph F of maximum clique size q and a surviving degree multiset. Instead of testing all complete permutations, assign the degrees in a fixed order (decreasing number of incident nonsingleton cliques). For an exterior s-clique S, suppose k of its vertices are still unassigned. Let A be the assigned degrees in S and let the remaining degree multiset, sorted increasingly, be d'_1,...,d'_u. Then

    L=max(0,sum A+sum_{j=1}^k d'_j-(s-1)r),
    U=min(r-s,min A,d'_(u-k+1)),

where an empty minimum is ignored and the last bound is omitted for k=0. Indeed the k eventual degrees have sum at least the k smallest remaining degrees, and their minimum is at most the kth largest. The intersection bounds from Section 2 then apply. These are valid simultaneously for every completion of the partial degree assignment; they are used only to prune branches, never to assert existence.

Sum the signed directional and coefficient interval minima over the actual exterior cliques, and reject on an impossible root, leading multiple, or coefficient box. Traverse all distinct available degree values at each position. The exterior graph automorphism group is enumerated by checking permutations against its exact adjacency mask. Retain the lexicographically least full degree assignment under that group, using the fixed assignment order. For twins (two vertices whose neighborhoods agree away from the pair), their transposition is an automorphism; the same lex minimum must have their degrees nondecreasing in assignment order, so this test can be imposed during recursion. This retains at least one decoration for every isomorphism class.

## 4. Core incidence and additional symmetry

Fix a surviving decorated exterior graph. The previous core-partition recursion assigns its eight core-neighbor masks in an order depending only on the decoration and exterior graph. Core vertices with the same membership pattern in the already assigned masks form interchangeable parts; enumerate the number selected in each part, using the smallest bit indices within the part. For two exterior twins with equal prescribed degrees, their transposition preserves the entire decorated exterior graph. Choose a lexicographically least tuple of masks (numeric bitmask order, in the chosen row order) among simultaneous core permutations and such twin swaps. This tuple necessarily uses smallest indices in each currently interchangeable core part, since changing a row by a permutation fixing all earlier rows would otherwise decrease the tuple. It also necessarily has nondecreasing masks along equal-degree twin positions, since swapping a decreasing twin pair would decrease the tuple. Thus the two canonical restrictions can be imposed simultaneously without losing all representatives of any witness.

Update the common-neighbor intervals after each assigned row exactly as in the earlier incidence proof, using the intersection of already assigned neighbor masks and the union bound for the unassigned ones. The signed integer ring minima and leading multiples remain valid. Also, every core vertex adjacent in H to all assigned outside vertices must have at least one missing adjacency to a remaining outside vertex, because G is connected. If their number exceeds the sum of the remaining row zero counts (r-d_v), reject. On the last row, forbid every still-uncovered core vertex from being selected. At a complete assignment all common-degree intervals are singleton; check the exact two ring sums and connectivity. A witness causes a nonzero exit. All signed sums fit int32 here: even bounding every term by 4 times 2^17 times 2^4 gives a number far below 2^31. Row masks fit uint16; interval endpoints fit uint8; census and node counts use int64.

## 5. Completed local results

The three residual cases are exhausted. The number of initial degree multisets is 12,870 in each case.

| q | Retained multisets | Retained (d,w) pairs | Exterior graphs tested | Graph/multiset pairs | Partial degree nodes | Surviving decorated graphs | Witnesses |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 3140 | 106138 | 3403 | 1520023 | 124168509 | 911 | 0 |
| 5 | 5568 | 307238 | 842 | 1834085 | 289422894 | 959455 | 0 |
| 6 | 6789 | 188506 | 80 | 351433 | 81774722 | 2995916 | 0 |

For q=4 there were 41 exterior graphs with surviving decorations; for q=5 there were 440; for q=6 all 80. The numbers of attempted row masks at the eight successive depths were

    q=4: 911 3379 14240 25910 4485 13 0 0
    q=5: 959455 2640576 15281785 72955626 42577954 1687631 2323 0
    q=6: 2995916 7314646 38253624 332812138 2033146531 960689071 19394787 0

The q=6 run was partitioned into zero-based half-open intervals [0,760961), [760961,1360961), [1360961,2160961), [2160961,2995916); all four finished with zero witnesses, no gaps. The first interval was also covered by a weaker earlier degree sieve, but its direct exact replay makes that redundant proof unnecessary. Every retained decoration has been checked directly. The first/second stages and incidence checks ran in separate exact components; the integrated replay regenerates the same deterministic lists. Their SHA-256 values (GNU C++17, with the supplied ordering) are:

    full9-2.txt  69d8007bdeb8ecf007cd5339ac3731a3dfeb547b8c94dc2107a063b25c5b7455
    q4.txt       ad1fcb847b784a154c0219da37fe664ba1d1584a05d5244c8f1ee98beec8e164
    q5.txt       852b9d758a9fc642e1232582c0cf1d1875cc04a8cc4c7ad9e6e97878e1c65149
    q6.txt       35ccee928a913fec98b42171f3a98b9b03fdd9c2ba106746792bb5d3649a76c2

Exact replay from the repository root (GNU C++17 with Boost multiprecision headers):

    P=problems/imaginary-independence-root-minimum/sims
    g++ -O3 -march=native -std=c++17 "$P/order17-parity-join-agent12.cpp" -o /tmp/parity
    /tmp/parity 17 9 2 --vectors > /tmp/full9-2.txt
    g++ -O3 -march=native -std=c++17 "$P/order17-r9-residual-agent12.cpp" -o /tmp/residual
    for q in 4 5 6; do
      /tmp/residual "$q" --decorate /tmp/full9-2.txt > "/tmp/q$q.txt" || exit
    done
    /tmp/residual 4 --check /tmp/q4.txt 0 911
    /tmp/residual 5 --check /tmp/q5.txt 0 959455
    /tmp/residual 6 --check /tmp/q6.txt 0 760961
    /tmp/residual 6 --check /tmp/q6.txt 760961 1360961
    /tmp/residual 6 --check /tmp/q6.txt 1360961 2160961
    /tmp/residual 6 --check /tmp/q6.txt 2160961 2995916

The checks can run independently in parallel; the interval endpoints must cover the whole actual generated list. The simpler /tmp/residual q --all /tmp/full9-2.txt runs both stages together and avoids an intermediate file. Assertions must remain enabled. The coefficient list is about 433 MB and the q6 decoration list about 109 MB. No LP solver, floating-point comparison or external graph data is used for these final three cases. The earlier anchored LP exclusions use only exact checked integer Farkas multipliers, as their manuscripts explain.

## 6. Upper bound and conclusion

The [earlier 18-vertex witness](order18-witness-agent8.md) and [second explicit witness](order17-rational-incidence-agent12.md#6-positive-test-and-another-order-18-witness) both have root i/sqrt(2). For the second, take H with a ten-vertex clique, an exterior K4,4, and core-neighbor masks [513,514,516,520,48,78,510,511]. Its complement G is connected. The exact independence polynomial, checked by enumerating every vertex subset, is

    1+18x+92x²+205x³+354x⁴+449x⁵+392x⁶+232x⁷+89x⁸+20x⁹+2x¹⁰
    =(1+2x²)(1+18x+90x²+169x³+174x⁴+111x⁵+44x⁶+10x⁷+x⁸).

Thus 18 is attained with irrational imaginary part. Section 1 and the complete three-case exclusion prove no order-17 witness exists. Together with the order-16 lower-bound theorem, the candidate exact minimum is 18. Independent reviewers should reconstruct the finite-case coverage and inspect all pruning bounds; the result is not yet independently verified or counted as a new original problem.
