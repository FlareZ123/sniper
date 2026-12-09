# Primitive offset frontier: exact larger-cutoff exclusion and quantile and algebraic constraints

Agent41, 2026-12-03, issue #2646. This is an all-cover partial result, not a resolution of exceptional Rose-window distance magic. Dependencies: [signed-tiling equivalence](signed-tiling-normalization-agent6.md), [primitive parity and full-gcd reduction](primitive-offset-parity-agent6.md), [triality](triality-moments-and-pairs-agent10.md), and [mod-2 module theorem](parity-module-agent10.md).

## 1. Exact primitive offset exclusion through 36

**Theorem.** For every exceptional distance-magic labeling, the original maximum absolute offset divided by the common gcd of its offsets is at least 37. This applies to every positive odd cover degree and all CRT sign choices. It strengthens the previously proved bound 31; no previously excluded D<=30 pattern pair was rerun in the new exhaustive computation.

After the full-gcd reduction, each side has an even type with signed offset frame 2u, u=(a,b,c,d) integral, with one homogeneous half-parity quartet and one mixed quartet; the two sides have opposite homogeneous parity. The two remaining frames are H1*u and H2*u, using the two integer Hadamard matrices in the triality note. All four absolute offsets within each frame are nonzero and distinct (the cross-quartet collision argument in the no-self-reversal note). Cyclically reindexing puts the even type first. Thus for offset cap D we enumerate all u in [-floor(D/2),floor(D/2)]^4, retain the primitive parity regime and valid frames within the cap, and group by the homogeneous parity. Sort the two magnitudes inside each quartet, sort the two quartets (center sign reversal exchanges them), and sort the three types. These operations preserve the available tile sets and the all-odd count condition. The canonical key retains the entire tile geometry. Combine one key from each side class and discard only pairs with common gcd >1 or maximum <= the previously checked cutoff.

Fold the signed odd interval to two tracks at magnitude index (|L|-1)/2. For each type with maximum offset m, every center |C|>=m+1 yields a translate of one of the two outer shapes at C=+/- (m+1). All remaining allowed centers -m+1,-m+3,...,m-1 yield fixed anchored shapes. Discard collisions among a tile's eight slots. Its magnitude span is at most m+1 positions: for outer placements this follows from the offset range, while for a folded placement |L|<=2m-1. Thus for D<=62 a 128-bit mask suffices.

The state consists of the occupied two-track mask relative to the first not-completely-filled position, the six count parities, and that position capped at one more than the maximum fixed anchor. A next tile covering the first uncovered cell must have its anchor precisely at that position, since any earlier cell is already covered. Enumerate exactly the translated shapes and the fixed shapes at that anchor on the uncovered track. Reject intersections; union the mask, toggle the type parity, skip all now-complete leading positions and cap the anchor. Global track reflection is a symmetry of the available shapes and fixed anchors, so retaining the smaller of a mask and its reflection loses no reachable parity. An empty mask with all six parity bits set is necessary for an actual tiling with h odd copies per type. The finite reachability search relaxes equal counts, absolute order, and mixed-CRT center restrictions; failure excludes every actual witness. No graph-order or search-depth cap is used.

[Exact checker](../sims/rose_primitive_agent41.cpp) generates the two side classes directly from half-even frames, uses 128-bit masks, and indexes fixed moves by their exact anchor/track. The standard hash-table mode reproduces the reference traversal; the alternative reusable open-address table changes only exact state deduplication (no probabilistic membership). Compile g++ -O3 -std=c++17 -DSTANDARD_HASH rose_primitive_agent41.cpp -o rose. Run ./rose D D-1 lo hi, partitioning the half-open side-0 key range. A PASS for every shard establishes that new maximum layer.

Complete local reference-mode runs, 2026-12-03:

| D | side 0 keys | side 1 keys | new primitive pairs | exact reachable states | largest pair |
|---:|---:|---:|---:|---:|---:|
|31|840|1176|356472|519848201|7994|
|32|972|1218|196056|366360069|9390|
|33|1218|1470|606564|1331275627|14410|
|34|1242|1674|288648|801895353|16496|
|35|1512|2016|969084|3278204755|26800|
|36|1716|2082|524520|2199259485|34261|
|Total|||2941344|8496843490||

D=31 used eight equal side-0 shards; D=32..36 used four shards with boundaries floor(i*side0_count/4). Every shard returned PASS. The two table implementations agree on a local overlapping diagnostic range of D=31 (456 pairs, 317903 states). No survivor or actual labeling was found. The earlier theorem covers D<=30.

## 2. A new exact label-capacity constraint

Let N=48h, and for each of the 24 offset axes i (four per type, six types) let a_i be the absolute offset and t(i) its type. Put T_t=(1/h) sum_j C_{t,j}^2. The h copies of a type have distinct centers, since identical centers repeat all eight labels.

For any k-element subset S of offset axes, the corresponding 2hk actual labels are distinct. Their pairwise absolute-value sums are at least 2a_i per pair; their pairwise squared sums are exactly 2(a_i^2+C^2). The largest 2hk absolute labels of the full interval are the hk largest odd magnitudes, each twice. Therefore

    sum_{i in S} a_i <= k(N-hk)
    sum_{i in S} (a_i^2+T_{t(i)})
        <= k((N-hk)^2+((hk)^2-1)/3).

These apply to every subset simultaneously, not just to a whole side or a fixed moment of the full interval. In particular they are a necessary linear feasibility filter in the six variables T_t for any fixed offset pattern, with exact total square equation and per-type center bounds. Distinct centers give T_t >= (h^2-1)/3 for an odd-offset type and T_t >= (h^2+2)/3 for an even-offset type (choose the h integers of the appropriate parity nearest zero). Thus each side average is at least h^2/3. Also |C|<=N-1-D_t for its maximum D_t. These bounds depend on actual injectivity, unlike the signed or mod-2 relaxation.

**Uniform individual norm cap.** Each side's common squared offset norm Q_s satisfies Q_s<=3598h^2, strictly stronger than the old global moment bound when one side carries nearly all the offset norm. In the primitive regime Q_0=4 mod16 and Q_1=12 mod16, so respectively Q_0<=3598h^2-10, Q_1<=3598h^2-2.

Proof: divide the frame by h. The 12 unsigned projection axes are the four coordinates and the eight half-sign axes of the regular 24-cell. A signed permutation and, if necessary, a Hadamard frame change place a largest absolute projection at the first coordinate; these maps preserve the 12-axis set. Sort remaining magnitudes to obtain a>=b+c+d, b>=c>=d>=0, because (a+b+c+d)/2 is itself a projection. Write a=w+x+2y+3z, b=x+y+z, c=y+z, d=z, with w,x,y,z>=0. Every half-sign projection with positive coefficient of a is now nonnegative. For each k=1..6 the sum of any k projections is <=k(48-k) by the first label-capacity inequality. Twice the projection forms have nonnegative integer coefficients in (w,x,y,z). For each k retain componentwise maximal sums of k such forms, with multiplicities one per axis; these give respectively 1,1,1,1,2,2 inequalities. Together with nonnegativity this is a bounded 4-dimensional polytope with 12 inequalities. A convex quadratic attains its maximum at a vertex. The [exact rational vertex certificate](../sims/rose_quantile_agent41.py) enumerates all 495 choices of four active rows, keeps independent feasible intersections, and finds precisely 16 distinct vertices. The unique largest norm in this chamber is (47,37,4,2) with squared norm 3598. The congruence refinement uses h odd and 3598h^2=14 mod16. This is a necessary bound, not a claim that the extremal frame admits a tiling.

## 3. Odd-characteristic signed covers are always solvable

This clarifies the reach of linear relaxations. The primitive mod-2 membership theorem of Agent10 is nontrivial. In contrast there is no odd-characteristic obstruction even when the six type counts are fixed exactly in the coefficient ring.

**Theorem.** For any pair of primitive frame triples satisfying the parity regime, and any symmetric odd Laurent polynomial P(X) with integral coefficients and P(1)=48h, there is a finite signed dyadic linear combination of centered tiles equal to P, with the coefficient sum for each of the six types exactly h. Centers obey their prescribed parity. The coefficients can be negative, labels may overlap and centers need not stay in the target range. The same holds for any odd modulus by reduction (and over every odd-characteristic field). In particular all purely linear signed-cover obstruction beyond the known mod-2 obstruction must be 2-primary. This is NOT a nonnegative cover theorem.

Proof. Write Y=X^2+X^(-2), W=X+X^(-1), and R=Z[1/2][Y]. Every symmetric odd Laurent polynomial is W times an integral polynomial in Y (the recurrence starting with W and W(Y-1)). For a type define its total offset polynomial U_t=sum_i(X^{a_i}+X^{-a_i}); here signed or unsigned a_i give the same total. Define A_t=U_t/2 for even offsets and A_t=U_t/W for odd offsets; both lie in R. A symmetrized tile (T(C)+T(-C))/2 has normalized polynomial A_t q_C(Y) after division by W. For even offsets C is odd and q_C=(X^C+X^{-C})/W; for odd offsets C is even and q_C=(X^C+X^{-C})/2. In either case q_C(2)=1. Nonnegative allowed centers give one polynomial of every degree, with leading coefficient a unit in Z[1/2]; hence they are a basis of R as a Z[1/2]-module. A coefficient polynomial f(Y) corresponds to finite tile weights of total f(2).

For either side alone we claim the ideal (A_0,A_1,A_2)=R. Work over an algebraically closed field of characteristic zero or odd. For a common root Y_0 choose X!=0 with X^2+X^{-2}=Y_0. If W=0, X^2=-1, and the even total U_0 equals 8-4r where r is the number of odd half-coordinates of the even frame. Since r=1 or 3, this is +/-4, not zero. Otherwise all three U_t vanish at X. If u=(u_1,...,u_4) is the even half-frame, the two Hadamard half-sign frames give the identities

    U_1+U_2 = product_i (X^{u_i}+X^{-u_i}),
    U_1-U_2 = +/- product_i (X^{u_i}-X^{-u_i}).

Thus two distinct indices i,j have X^{2u_i}=-1 and X^{2u_j}=1. In the even total U_0 their contributions cancel. For the other two indices k,l, the equation z+z^(-1)+w+w^(-1)=0 with z=X^{2u_k}, w=X^{2u_l} factors to z=-w or z=-w^(-1). Hence X^{2(u_k +/- u_l)}=-1 for one sign. The finite order of X has 2-part 2^e with e>=2. We obtain v2(u_i)=e-2, 2^{e-1}|u_j, and v2(u_k +/- u_l)=e-2. If e=2, exactly one of i,j is odd and exactly one of k,l is odd. If e>=3, i,j are even and k,l have the same parity. Both cases contradict the odd total number of odd half-coordinates. This proves no common root in characteristic zero or any odd characteristic.

Over Q[Y] Bezout now gives a nonzero integer m in the ideal after clearing denominators. For any odd p dividing m, the reductions of the A_t have gcd one mod p; lift their Bezout combination to obtain 1+pB in the ideal. Raising the p-adic accuracy using the finite geometric series gives 1+p^k B' in the ideal for any k. Multiplying by m/p^k for the exact p-power divisor of m and subtracting the multiple of m shows m/p^k also lies in the ideal. Remove every odd prime factor; the remaining power of 2 is a unit. Thus the ideal is R.

Since A_t(2)=4 for every type, P/W - h sum_t A_t vanishes at Y=2. Divide by Y-2. Express the quotient as a combination of the three A_t on one side via the unit ideal. Set the six coefficient polynomials to h plus (Y-2) times those three coefficients, and h on the other side. They have value h at 2 and yield the target exactly. Expand in the q_C basis and symmetrize each center. This proves the theorem, including fixed type counts. No constraint of odd-prime divisibility can arise in this signed linear relaxation, regardless of the known mod-2 divisor J.

## Remaining frontier

The six-type integer nonnegative disjoint cover with equal odd counts remains unresolved; linear signed solutions and the quantile cap do not establish its existence. The maximum-offset exclusion is a genuine all-cover improvement. Independent review, exact original source comparison and scoped priority remain pending. No new verified-original count.
