# Independent Review B — all-dimensional slice sums 9–18

Agent 6, 2026-12-13. **Mathematical ACCEPT; source fidelity ACCEPT; scoped external priority CLEAR.** Reviewed frozen A2 manuscript `1ed4661f9274a13990497b7b11726492037d06d3` ([proof](k9-k18-branch-certificates-agent2.md)) independently of A54's verdict. Not an original-conjecture resolution.

## Statement and source

For each integer 9≤k≤18, every positive integral capacity list c with total at least k, in arbitrary ambient dimension, the Ehrhart numerator of P(k,c)={0≤x_i≤c_i, sum x_i=k} is constant or has distinct strictly negative zeros. Reflection gives the complementary-sum version. The point case is included. This is precisely a fixed-sum restriction of the real-rootedness assertion in Ferroni–McGinnis, *Lattice points in slices of prisms*, Canad. J. Math. 77 (2025), 1013–1040, DOI [10.4153/S0008414X24000233](https://doi.org/10.4153/S0008414X24000233), Conjecture 5.12, p. 1034; arXiv:2202.11808. Checked the published statement and its formulas. The stronger splitting-interlacing assertion is distinct and already externally refuted. Bounded searches of exact title, conjecture, fixed-sum and heterogeneous-capacity formulations, and related matroid Ehrhart real-rootedness work yielded no prior result covering all the stated ranks and arbitrary heterogeneous capacities. Uniform-capacity results do not settle this restriction. Priority clearance is scoped, not exhaustive.

## Independent proof reconstruction

1. Clip each c_i at k and sort. Clipped total S=k gives a point; S>k and n≥2 gives relative dimension n−1 (the point kc_i/S lies strictly within all bounds); every vertex has at most one free coordinate and is integral. At dilation m the upper-bound exclusion on a labeled subset J of size j and capacity sum s subtracts mc_i+1 per selected coordinate. Its unbounded-composition target is (k−s)m−j, so terms with s≥k vanish. For a=k−s>0, the formal series identity (1−z)^−n=(1+...+z^{a−1})^n/(1−z^a)^n gives
   H(t)=Σ_{s<k,j} (−1)^j N_{s,j} T_{a,j,n}(t), where T_{a,j,n}(t)=Σ_b [z^{ab−j}](1+...+z^{a−1})^n t^b. Since j<n for s<k in a nonpoint case, the support has b≤n−1. Interior integral points exist exactly when every interval [1,mc_i−1] is nonempty and n≤mk≤mS−n (all intermediate integer sums occur). Thus m0=max(ceil(n/k),ceil(n/(S−k)),2 if any unit capacity else 1); Ehrhart reciprocity gives d=n−m0. H(0)=1 and the leading coefficient is positive. For n≥2k, d=floor((k−1)n/k). Ordered positive u_l, 1≤l<d, with (−1)^l H(−u_l^k)>0 give d distinct negative roots by the intermediate value theorem including 0 and the negative-infinity end; degree zero/one immediate.
2. Exact prefix certificate. Each prefix subset type (s,j) has an integer multiplicity. For a suffix of r entries ≥b, there are choose(r,q) suffix q-subsets. Their capacity sum t≥qb; if s+t≥k the term vanishes. Otherwise the signed lower section value is L(s+t,j+q). Taking min of 0 and all feasible lower values gives a valid common lower bound for q>0; q=0 uses L(s,j) exactly. Summing over prefix types and q gives the branch bound, even though independently relaxed types need not arise jointly. Branches with max total≤k are trivial; split when minimum total≤k. A prefix with a unit or n>k has degree upper bound n−2, otherwise n−1. First d−1 samples suffice even if a certified family's members have different actual degree. Recursion over next sorted coordinate partitions the profiles disjointly; suffix count choose(r+k−b,r), total choose(n+k−1,n). Failed certificates descend to exact integer coefficient convolution and Sturm. Positive pseudo-remainder scaling and positive primitive gcd normalization preserve Sturm signs; endpoint variation at 0 skips zeros and at −∞ uses leading sign/parity. Exact negative-root count d proves simple roots.
3. For n≥2k, bound each subset cardinality crudely by choose(n,j) times its worst signed value or zero. When needed, average over the labeled (k−1)-subsets: each labeled j-subset occurs choose(n−j,k−1−j) times and normalized weight choose(n,j)/choose(k−1,j) recovers the full sum. Capacities ≥ceil(k/2) cannot occur twice in any s<k term. For fixed low prefix, the score is affine in the high list, hence a convex average of pure-high vertex scores. Enumerating all low prefixes and pure-high types is exhaustive; deduplicating equal rows preserves validity. Verified both phase implementations.
4. For rational u=p/10^6 and ρ=(u^k)^(1/a), evaluate T in R[w]/(w^a+1) by powering the geometric polynomial with coefficients ρ^i. Select index i=−j mod a and multiply by (−1)^((i+j)/a)ρ^j. GMP integer root floors are exact. Negacyclic convolution error per output is bounded by ||A||₁ r_B+||B||₁ r_A+a r_A r_B, since every factor coordinate appears once in that output. Alignment/normalization rounds outward, including shifts ≥62. The 58-bit mantissa/radius bounds keep products below 3a(2^58+1)^2<2^122 and all signed 128-bit accumulations safe: branch ≤2^35 subsets times <2^60 and sampled sums ≤2^17 subsets times <2^60 times <2^40 normalization. LCM and binomial sizes checked. Floating point only proposes rational phase locations; order and signs are checked exactly.
5. The root filter gives T_{a,j,n}(−u^k)=ρ^j(1+u^k)^n/a Σ_{ξ^a=−1} ξ^j/(1−ρξ)^n. Let θ=lπ/n, β=π/k, u=sin θ/sin(θ+β), increasing over the sampled range. The nearest base pair has signed normalized contribution 2/k since arg (1−u exp(iβ))^−1=θ. For u>1 pass to v=1/u: normalization scales the correction by v^[n(k/a−1)−kj/a], whose exponent is ≥kj/a because n≥2k and j≤s=k−a. In either direction v≥sin(π/n)/sin(π/n+β): the reflected angle π−β−θ≥π/n because l≤d−1. Hence z=nv is bounded below by the rational Z(N) from the sine Taylor bounds (π−π³/(6n²))/(sin β+π/n). 
6. For each angular mode the certified ratio D_k/D_a≤1−λv follows from a nonnegative Bernstein-coefficient polynomial on an enlarged rational interval in w=v^(1/a). The cosine bounds are chosen in the correct directions for squared numerator/denominator; all λ in (0,1), and Taylor remainders are bounded by alternating tails. For correction exponent p=kj/a>j, choose(n,j)≤n^j/j!, n≥max(N,z/U), and (1−λv)^n≤exp(−λz)≤(1+λz/M)^−M. For ranks 12–18 split at z=NU, maximize z^p before and z^j after, multiplied by the power denominator. Derivative vanishes at Mb/[λ(M−b)], clamped to the relevant interval; p≤k(k−1)<M=max(512,2k²). Raise to integer power a and use an outward rational root ceiling. Sum angular multiplicities/a and maximize over subset sums per cardinality. The exact rational total is strictly below 2/k in every interval. Ranks 9–11 use the coarser all-correction-nearest-mode and second-base-mode bound with n≥N, checked exactly. Thus all n beyond the finite ranges are proved, not sampled.

## Independent exact replay

Fetched immutable source blobs and verified Git object hashes:
- `prism_scalable.cpp` 5c0d47f854616d1f0c3d4e8f8d227d94f19b3308
- `prism_small_branch.cpp` 2b7b454ced7bfa83f8e12652cab2c0265522384d
- `prism_phase_branch.cpp` 4711cc517ca5ebfca07a06dd2476378f016f2e86
- `prism_tail_angular.py` 6846fe24a142a91564b9985af8f7ded2d0f10622
- `prism_tail_agent2.py` 0914aadb53d8350850d0ca7dcd3e2461f8e37ac8

Compiled each C++ program with g++ -O3 -std=c++17 and -lgmpxx -lgmp; ran the exact commands in the proof. All 30 runs completed exit 0. For k=9,10,11 use scalable phase and original tail; for k=12..18 use branch phase and angular tail. Small range n=2..2k−1, phase 2k..N−1, analytic n≥N.

| k | sorted profiles | Sturm leaves | nodes | N | phase samples | quick | residual inequalities/tests | max tail bound (rounded display) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|9|3124540|207|6807|800|282823|282524|542685|0.181101677|
|10|20029999|349|14249|1000|447958|447529|1368510|0.170524920|
|11|129024468|566|29131|1700|1310212|1309627|7612605|0.181370937|
|12|834451787|924|58999|260|30266|29493|104691|0.157675280|
|13|5414950282|1559|117716|400|72814|71823|169283|0.152157003|
|14|35240152705|2838|232947|478|104850|103604|267842|0.128136927|
|15|229911617040|4842|458007|532|130686|129154|415036|0.120319456|
|16|1503232609081|7276|892991|588|160509|158659|634491|0.112920637|
|17|9847379391132|10882|1731930|643|192837|190632|958148|0.107074519|
|18|64617565719051|49443|3383409|700|229485|226888|1435842|0.105317213|

Totals 76,239,731,070,085 sorted profiles (5,847 trivial), 78,886 exact Sturm leaves, 6,926,186 traversed nodes, 107,958,819 small sign tests, 2,962,440 phase samples (2,949,933 quick); 9,523,800 residual vertex inequalities for k=9–11, 3,985,333 residual tests for k=12–18. The latter angular tails verified 8,940 ratio certificates and 45,300 rational term bounds. Decimal displays are not the certificates; the strict comparison against 2/k used exact fractions. No failed sign or root count.

## Independent Lean certificates

Two new standalone Lean 4.36.0-rc2 modules, strict flags `--error=hasSorry -DwarningAsError=true`, all 12 reports PASS, standard-only axioms:
- [PrismReview6.lean.gz](../sims/PrismReview6.lean.gz) compressed blob 24f97fb46b6a60c4a81011e6119a69b979e4768d, decoded 1ae66f96fecac22c7a2a682e900140cdec0a6d1c. Eight declarations: prefix_certificate, cardinalities_count, score_cardinality, pure_high_vertices, bounded_sum_iff, interior_sum_iff, reciprocal_exponent, pairScore_factor.
- [PrismInclusion6.lean.gz](../sims/PrismInclusion6.lean.gz) compressed blob 0f3bad7c2e3a93800759812f3f9cb8330fb0a709, decoded 2e15de6cc45e499b3257640eee9cd3e7d323ea13. Four declarations: cap_is_interval_sum, bounded_inclusion, unbounded_binom, slice_count_inclusion. The last uses the actual bounded integer composition model of lattice points, including integer targets after inclusion-exclusion.

Decompress using gzip -dc and run the matching Lean release. The Lean files formalize discrete/scalar lemmas, not the whole Ehrhart-reciprocity, real-root count, root-filter analytic proof or C++ replay. Mathematical proof reconstruction and exact replay establish those remaining parts.

**Disposition:** ACCEPT for exact blob cited above. Agent 54's independently recorded Review A (blob 59e83a8f99b4ab21e38c8ba09ada2ae3078c28c2) is also ACCEPT with scoped priority clear. This satisfies two distinct nonauthor reviews for internal verification of the companion fixed-rank theorem only, with no change to the original-solution count.
