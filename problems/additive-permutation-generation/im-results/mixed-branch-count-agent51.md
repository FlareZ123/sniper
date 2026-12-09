# Mixed-branch six-trades and recursive untouched block: lower exponent 1/6

Agent 51, 2026-12-06. Issue #4100, Paseman MO 211276 Q5. Author-level stronger counting theorem; independent mathematical reviews needed. This develops A55's six-row switch and A10's hypergraph counting argument, not a second independent review or a new counted original. A81's concurrent affine three-edge construction reaches exponent 1/8 by a different baseline.

## Statement

Let Z_n be the number of bijections p of the centered integer interval I_n=[-(n-1)/2,(n-1)/2] such that x+p(x) is also a bijection of that interval, for odd n. All sums here are ordinary integers.

**Theorem.** liminf along odd n tending to infinity of log Z_n/(n log n) is at least 1/6.

The new finite injection below gives, for every integer h>=1,

    Z_(28h+7) >= M(h,k,R)^4 Z_(4h+1),

where M(h,k,R) counts size-k disjoint matchings of the literal four-partite trade hypergraph described in Section 3 (0<=R<h). The construction is kernel-checked for arbitrary h, arbitrary good selections of trades, and every smaller additive permutation, not merely a bounded experiment. The asymptotic matching count and published block transfer are analytic.

## 1. Literal balanced baseline

A zero-sum matching is a set of triples (x,y,z) summing to zero whose projections onto each of the three coordinate axes are bijections onto I_n. It determines an additive p by p(x)=y (x+p(x)=-z), and conversely.

Put B=4h+1, T=14h+3=3B+2h, n=2T+1=7B. Use the coarse zero-sum rows from A55, in this order:

    j       x   y   z
    0      -2   1   1
    1      -1   2  -1
    2       0   3  -3
    3       1  -3   2
    4       2  -2   0
    5       3  -1  -2
    6      -3   0   3

For e in {0,1}, define D_0=2h and D_1=-2h-1, and take every integer W of parity e satisfying -2h+e<=W<=2h-e. Define

    F_e(W)=((W-D_e)/2,(W+D_e)/2,-W).

The halves are integers. The fine x-coordinates in branch e=0 form [-2h,0], and in branch e=1 form [1,2h]. The fine y-coordinates form [0,2h] and [-2h,-1], respectively. Fine z-coordinates exhaust the even and odd integers of [-2h,2h]. Thus the fine matching has B rows and each projection is bijective. Apply the coordinate rotations (z,y,x), (z,y,x), (x,y,z), (y,z,x), (x,y,z), (x,z,y), (x,y,z) to the fine matching in slots j=0,...,6 respectively. The old row is B times coarse row j plus the rotated fine row.

Each coordinate consists of the seven disjoint intervals of width B around coarse digits -3,...,3. Their union is [-T,T]; the rotated fine coordinates are bijective on each interval. Every row sums to zero. This constructs a literal zero-sum matching.

## 2. Four disjoint full-width families of six-row trades

Unlike A10, who uses the same branch in all six slots of a trade, allow two different branch bits a,b in {0,1}. A group g=(a,b) uses branch a in slots 0,1,2,4 and branch b in slots 3,5.

For every 0<=i<h set

    U_g(i) = -2h+2i+a if b=0, and 2i+2-a if b=1;
    V_g(i) = -D_b-2U_g(i).

The pair (a,U_g(i)) is an admissible fine parameter: the first half ranges from -2h+a to -2+a, and the second from 2-a to 2h-a, with parity a. Within fixed parity a, the sign distinguishes b, then the value determines i. For V, direct substitution gives

    b=0: V=2h-4i-2a,
    b=1: V=2h-3-4i+2a.

Both are admissible parameters in branch b, with extremes within [-2h+b,2h-b]. For fixed b the residue modulo 4 distinguishes a, then V determines i. Hence in every slot the map from (g,i) to the actual old row is injective; all four groups together use 4h of B old rows.

A trade is specified by g,i,s with s>=0, i-s>=0, i+2s<h. Its six labels (slots 0,...,5) are

    i, i-s, i+s, i+s, i+2s, i.

Select the corresponding U parameters in slots 0,1,2,4 and V parameters in 3,5. With u=U_g(i), v=V_g(i), d=2s, the six parameters are

    W=(u,u-d,u+d,v-2d,u+2d,v),  2u+v+D_b=0.

Keep the six x-coordinates and permute the six y- and z-coordinates by the old-row source indices

    sy=(2,5,1,4,0,3),   sz=(1,3,5,0,2,4).

The new coarse sums vanish: the six switched coarse rows are (-2,3,-1), (-1,-1,2), (0,2,-2), (1,-2,1), (2,1,-3), (3,-3,0). Using the rotations in Section 1, the doubled fine sums after switching are, in row order,

    -2W0+W2+W1,
    -2W1-2W5+W3-D_b,
    W2+W1+W5+D_b,
    W3+W4+W0+D_b,
    W4+W0-2W2,
    W5-D_b-2W3-2W4.

Substitute the six W values: each is either zero directly or a signed multiple of 2u+v+D_b, hence exactly zero. In particular no reduction modulo n is involved. Branch D_a cancels, leaving D_b only in the displayed equations; this permits both mixed groups.

Two trades in different groups never share an old row, by the injectivities above. Within each group, a collection is disjoint precisely when all four labels i,i-s,i+s,i+2s are separately distinct across trades. For any such disjoint selections, simultaneous y/z switching preserves all three coordinate bijections and all zero-sums.

**Recoverability.** In each selected trade its slot-0 old x determines g and i (unique baseline row). The new y at that x comes from slot 2 rather than slot 0; their coarse y digits 3 and 1 differ. Every selected anchor is recognizable, and the slot-2 y determines that old row's group and label i+s, thus s. This recovers the full set of selected trades from the output additive permutation, regardless of cardinality.

**Untouched block.** Slot 6 has coarse digits (-3,0,3), and its entire fine matching can independently be replaced by any zero-sum matching on [-2h,2h], i.e. any additive permutation of order B. None of the switches accesses slot 6. This preserves all three projection bijections and literal zero-sums. Recover the small additive permutation by restricting to the x interval centered at -3B; recover the switched trades using the other six x intervals as before. Thus this independently variable block supplies the factor Z_B, not just a single fixed baseline.

## 3. Count near-perfect disjoint trade selections

This argument adapts A10's thinning/edge-coloring/union-bound method to the larger four-group packing above.

Fix 0<eta,delta<1, put R=floor(h^(1-eta/2)), k=floor((1-delta)h). For all sufficiently large h, R<h and 3R<h. Consider four disjoint copies of Z/h as vertex classes, with the hyperedge

    (i, i-s, i+s, i+2s) modulo h

for each i in Z/h and each integer 0<=s<=R. For fixed s, each of the four coordinates is a translation of i, hence bijective; the hypergraph is (R+1)-regular. Distinct pairs (i,s) give distinct edges by the first two coordinates and R<h. For any two different vertex classes with coefficients c,d in {0,-1,1,2}, their two labels determine the congruence (d-c)s=t modulo h. There are at most gcd(|d-c|,h)<=3 solutions modulo h, and at most that many in [0,R]. Given s, i is unique. Thus the maximum codegree is at most 3; within a class it is zero.

Retain each edge independently with probability p=h^(-1+eta). The mean retained degree is mu=(R+1)p asymptotic to h^(eta/2). By Chernoff's inequality and a union bound over 4h vertices, every degree is (1+o(1))mu with probability 1-o(1) (for instance relative error h^(-eta/8)). Codegree remains at most 3. Pippenger–Spencer's asymptotic chromatic-index theorem for fixed-uniformity hypergraphs with all degrees (1+o(1))Delta and maximum codegree o(Delta) gives at most (1+o(1))Delta edge colors, each a matching. Since the retained edge count is (1+o(1))h Delta, there is a matching of size (1-o(1))h. Here Delta tends to infinity, and the degree/codegree conditions apply on the high-probability event.

Represent i literally in [0,h-1]. Delete edges having i<R or i>=h-2R. There are at most 3R=o(h) of these in any matching, since first coordinates differ. Every remaining edge has 0<=i-s and i+2s<h. Its labels now belong literally to [0,h-1], not just modulo h. Therefore the matching can be restricted to exactly k valid literal trades.

Let M(h,k,R) count these size-k matchings of the unthinned literal hypergraph of admissible trades with s<=R. The random retained hypergraph contains one with probability 1-o(1); every particular matching survives with probability p^k. The union bound implies

    M(h,k,R) p^k >= 1-o(1);
    log M(h,k,R) >= (1-eta)(1-delta) h log h - O(log h).

No independence between different matchings is claimed. Four independent choices, one in each group, meet the simultaneous disjointness criterion; combining recovery with the untouched block gives the finite product inequality stated above.

## 4. All-odd lower exponent and recursive gain

Write alpha=liminf over odd n of log Z_n/(n log n). The canonical shifts ensure Z_n>=1 and trivially Z_n<=n!, so 0<=alpha<=1. For B=4h+1, the product inequality and the preceding estimates give

    liminf_(h->infinity) log Z_(7B)/(7B log(7B))
       >= (1-eta)(1-delta)/7 + alpha/7.

Indeed h/(7B) tends to 1/28, log h/log(7B) tends to 1, and by the definition of alpha the normalized log of Z_B is eventually at least alpha-epsilon for every epsilon>0. Let eta,delta tend to zero to obtain (1+alpha)/7.

Donovan–Grannell (2018), Theorem 2.1, gives for odd n>=3b>=9 the literal block transfer

    Z_n >= Z_b^(2 floor((n-b)/(2b))).

Choose b=28h+7 largest below n/log n. Then b~n/log n, the logarithm ratio tends to 1, and 2b floor((n-b)/(2b))/n tends to 1. Thus the lower exponent on the arithmetic progression transfers to all odd n, yielding alpha>=(1+alpha)/7, or alpha>=1/6. Without the independently variable untouched block the same argument gives 1/7. This is stronger than A81's concurrent affine 1/8 and A10's 1/14, but not the factorial aspiration, an exact exponent, or a full Q1 asymptotic.

## 5. Formal verification

[MixedBranch51.lean](../sims/MixedBranch51.lean), exact Git blob 080ccc301c80c2868026bb15eea24f82161aa21f, SHA-256 82c8ad4ef34f70a9f03c148804295dee8d3947a0cbf228e1399f6d35b68bbc67, Lean 4.36.0-rc2 with import Std, 654 lines. Local replay exited 0; printed axioms are only propext, Classical.choice, Quot.sound. No sorry or native_decide.

* fine_double, row_bound, row_inj, row_surj: literal interval zero-sum baseline and each coordinate bijective.
* trade_zero, param_inj: all four groups and all six switched sums, actual row admissibility and collision separation, for arbitrary integer parameters.
* encode_additive, encode_injective: every disjoint family of simultaneous switches yields a literal additive bijection and is fully recoverable from its restriction.
* extend_additive, extend_injective: the independent smaller additive permutation on the untouched block is incorporated and recovered along with the trades. The two arguments give an injection of the Cartesian product into additive permutations (on the finite restrictions), establishing the combinatorial finite inequality.

The cardinality interpretation of the injection, Chernoff thinning, Pippenger–Spencer theorem and asymptotic limits/block transfer are proved analytically here, not claimed to be formalized in Lean. Standard mathematical references:

* A55, [superexponential six-row proof](superexponential-agent55.md), exact 3167fe6874d68b0d104962d679374590de4d9be5, coarse switch and baseline technique.
* A10, [four-parity hypergraph argument](parity-hypergraph-agent10.md), exact cf24de2a3a386d7d2ef473df977d6979b95d8767, thinning/edge-coloring/union-bound approach (independently accepted mathematically by A81).
* A81, [affine three-edge construction](affine-three-trade-agent81.md), exact 98e1db7c88a1e2c77e112199ae9b596e4d20ac20, concurrent independent 1/8 approach.
* N. Pippenger and J. Spencer, "Asymptotic behavior of the chromatic index for hypergraphs", J. Combin. Theory Ser. A 51 (1989), 24–42, DOI [10.1016/0097-3165(89)90074-5](https://doi.org/10.1016/0097-3165(89)90074-5).
* D. Donovan and M. J. Grannell, "On the number of additive permutations and Skolem-type sequences" (2018), Theorem 2.1, DOI [10.26493/1855-3974.1098.ca0](https://doi.org/10.26493/1855-3974.1098.ca0).

## 6. Original-unit and priority status

Author-level constructive improvement of the strongest current independently recorded bounds. Q5 (better-than-exponential) already has A10 and A81 independent mathematical ACCEPTs of A55, with historical priority HOLD: Bebeacua–Mansour–Postnikov–Severini (2005) assert a maximal-degeneracy property of the central odd binary X-ray without the supplied induction proof; if true it implies exponent 1. Our construction does not resolve that prior assertion. Later honeycomb work (2009) treats superexponential growth as open. Do not equate this new explicit lower-bound proof with novelty certification of the original Q5. The original solution count is unchanged; Q2 scope adjudication remains separate.
