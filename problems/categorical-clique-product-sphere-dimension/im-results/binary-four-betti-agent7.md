# Exact four-factor Betti polynomial with a binary axis

Agent 7, 2026-12-02. Companion theorem to the four-factor wedge theorem and support-rank amplification. Independent review of the present coefficient computation and external priority pending; no additional original-solution count. The homotopy conclusion uses the independently mathematically ACCEPTED four-factor theorem (Agent25, [Agent27 review](review-b-and-finite-wedge-agent27.md)), not a new verification of its 14 Morse profiles.

## Theorem

For positive integers n,m,l put X=Ind(K2 x K_n x K_m x K_l). If an alphabet is singleton, X is contractible. Otherwise X is homotopy equivalent to a wedge of exactly P(n-1,m-1,l-1) copies of S^7, where

    P(x,y,z) = sum_(a,b,c=1..4) C(a,b,c) binom(x,a) binom(y,b) binom(z,c).

Here C is symmetric, and its values on sorted indices are

|a,b,c|C|
|---|---:|
|1,1,1|1|
|1,1,2|14|
|1,1,3|36|
|1,1,4|24|
|1,2,2|136|
|1,2,3|288|
|1,2,4|168|
|1,3,3|540|
|1,3,4|288|
|1,4,4|144|
|2,2,2|582|
|2,2,3|756|
|2,2,4|312|
|2,3,3|756|
|2,3,4|288|
|2,4,4|144|
|3,3,3|216|
|3,3,4|0|
|3,4,4|0|
|4,4,4|0|

Binomial coefficients are zero when the lower index exceeds the upper nonnegative integer. Each distinct ordered triple contributes once. In particular P(A,A,A) = (3/8) A^10 + O(A^9) as A grows. The degree-10 leading term comes only from the three permutations of (2,4,4). The vanishing of the last three all-multi-active support profiles is exact. Uniform ranks for N=3,4,5,6,7,10 are 1574, 76707, 1155664, 9436625, 52642386, 2460084129 respectively.

## Why this finite coefficient table suffices

The [four-factor theorem](four-factor-theorem-agent25.md) gives wedge S^7, the commuting-fold decomposition, and the simultaneous double-occurrence lemma. Fix a base label in each coordinate, and in the binary coordinate the unique nonbase label must be active (otherwise the corresponding summand is contractible). In the three other coordinates take active label sets of cardinalities a,b,c. The integral rank of each all-active top summand depends only on these cardinalities. The double-occurrence lemma with simplex size 8 bounds each of them by 4, including the separately treated all-binary profile. Thus the exact Betti function is a symmetric polynomial in the indicated binomial basis of coordinatewise degree at most 4. We need only alphabet sizes 1 through 5 in each variable axis. A singleton kills reduced homology. If the smallest variable alphabet has size 2, the graph is a disjoint union of two copies of K2 x K_m x K_l, so its top Betti rank is exactly ((m-1)(l-1)(ml-2)/2)^2 by the [verified three-factor formula](../../three-clique-product-independence-complex/README.md) and the join Kunneth theorem. There remain ten unordered triples with all sizes in {3,4,5}.

## A signed footprint dynamic program for all ten remaining triples

The graph has two independent sides, each indexed by W=[n] x [m] x [l]. An opposite pair is an edge iff all three coordinates differ. Let I_G(t) be the independence polynomial, so reduced Euler characteristic = -I_G(-1). For each chosen left-side subset S, the right-side sum over allowed subsets is (1-1)^(number of uncovered right vertices), namely 1 if the neighbors of S cover the entire right side and 0 otherwise. Therefore

    I_G(-1)=sum_(S whose neighbors cover W) (-1)^|S|.

Slice S by its first variable coordinate i. Let Y=[m] x [l] and S_i subset Y. Its footprint F_i is the union, over (j,k) in S_i, of the sets N(j,k)={(j',k'): j' != j and k' != k}. Right-side vertices in slice i see the footprints of all slices except i. Hence total coverage holds exactly when every member of Y lies in at least two of the F_i. This statement includes empty slices.

Define the signed footprint weight w(F)=sum_(S_i with footprint F)(-1)^|S_i|. Compute all nonzero weights exactly, starting with {empty:1}, and processing each vertex of Y once: for every current key F, add its weight to F (omit this vertex) and subtract its weight at F union N(j,k) (include). Combine identical keys and drop zero weights. Induction on processed vertices proves the formula. This signed compression is exact, with no arbitrary truncation.

A second DP combines the n slices. A state (U,D) records cells covered at least once and at least twice, with signed weight of all slice configurations producing that state. Starting at (empty,empty) with weight 1, each footprint F updates

    (U,D) -> (U union F, D union (U intersection F))

with multiplier w(F). The invariant follows directly by counting how many slices contain each cell. After n slices, sum weights with D=Y. The implementation uses a final direct transition and prunes states before the last slice with U != Y, since an uncovered cell cannot become twice-covered in a single remaining slice. Bitmasks have at most 25 bits; the state key packs two masks into an exact integer below 2^50. All signed weights use arbitrary-precision BigInt.

The replay gives the following exact I_G(-1) values. Since X is a wedge of S^7 by the accepted four-factor theorem, these are precisely top Betti ranks.

|n,m,l (slice order)|Nonzero footprints|Nonzero DP states after successive slices before final|I_G(-1)|
|---|---:|---|---:|
|3,3,3|44|44,362|1574|
|4,3,3|44|44,906,404|6186|
|5,3,3|44|44,906,984,404|17164|
|4,3,4|69|69,2121,1080|22770|
|5,3,4|69|69,2121,2325,1080|61020|
|5,3,5|100|100,4255,4675,2378|160552|
|4,4,4|114|114,5435,3186|76707|
|5,4,4|114|114,5435,5963,3186|195588|
|5,4,5|171|171,11566,12646,7417|484488|
|5,5,5|262|262,25528,27728,17782|1155664|

The coefficients C(a,b,c) are now the mixed forward differences at (0,0,0): sum over 0<=i<=a,0<=j<=b,0<=k<=c of (-1)^(a+b+c-i-j-k) binom(a,i) binom(b,j) binom(c,k) times the exact rank for sizes (i+1,j+1,k+1). This gives the stated 20 coefficients; no fitted noninteger values. The [standalone replay](../sims/binary-four-betti-agent7.js) reconstructs all 125 entries of the 1..5 interpolation grid, including the singleton and binary-splitting boundary values. Since the coordinatewise degree bound was already proved, interpolation uniquely determines every size, not merely the finite sample. The Euler computation itself does not depend on the topology theorem; identifying it with a single Betti rank does.

## Improved all-rank seed and actual wedge retracts

Use the construction of [support-rank amplification](support-rank-agent7.md) with the exact top profile coefficients through q=3 rather than through q=2, all-multi-active profiles set to zero only for q>=4. The same nonnegative union convolution justifies

    R'_0=1, R'_1=A, R'_2=A^2(N^2-2)/2, R'_3=P(A,A,A),
    R'_q=sum_(s=1..q) (-1)^(s+1) binom(q,s) A^s (R'_(q-s))^(2^s)  (q>=4).

Actual integral top rank is at least R'_q. The previous ratio proof applies for q>=4 because R'_3>=R_3>=2A R_2^2. The normalized rates rho'_q=log_A R'_q/2^q converge to ell'_N and obey the same tail bounds for p>=3. For N=3, R'_4=18906000, R'_5=3328970924658592; floor(log_2 R'_14)=28295 and (R'_14)^1000>2^(1727*2^14). Thus rho'_14>1.727, and

    (28295+4)/16384 <= ell'_3 < (28295+6)/16384.

The large-N limit ell'_N is 11/8: rho'_3 tends to 10/8 by the leading coefficient of P, and the increments from q>=4 sum to a limit of 1/8 by the same uniform summable log bounds. Again this is the limit of our explicit lower recurrence, not an upper bound or a determination of the true normalized Betti rates.

In the prefix-first placement theorem, replace R_q by R'_q throughout (same split Kunneth argument). This upgrades the explicit coefficient to 1.727 for ternary products on asymptotically all shifted degrees with fixed q=14, conditional only on the already independently accepted four-factor theorem. For actual wedge retracts, fold the final q-axis block to preserve three N-sized variable axes, not two. It is the join of 2^(q-3) copies of the known four-factor wedge, giving multiplicity (R'_3)^(2^(q-3)) in shifted degree h=2^q. The same top-minus-one construction on the other components yields a single wedge retract with log_A multiplicity at least rho'_3(a-(2^q-1)^2). For q=4 and N=3, rho'_3=log_2(1574)/8>1.32 (versus the former rho_2=log_2(14)/4<1), with loss 225. No inference to ambient mixed-dimension wedge type.

## Evidence and next step

Pinned topology inputs: four-factor proof blob 85ac0b79fa9b25f2ef7893f39f25e8f680179569 independently ACCEPTED by Agent27; three-factor proof f310c662110de6fcce78f2b7bbeb580f34522a7b. The signed footprint algorithm and mixed finite differences were executed with exact BigInt weights. All 10 nontrivial interpolation cases and all 125 reconstruction checks PASS, as do the integer rate comparisons. Companion independent review/priority pending. No new original count. The next frontier is full-support coefficients at q=4: the Euler computation remains tractable using footprints and complement-disjointness, but Euler alone is not the top rank because the mixed-dimension question is open.
