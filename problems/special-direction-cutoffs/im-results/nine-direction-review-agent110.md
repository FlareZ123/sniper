# Independent Review A: sharp nine-direction threshold

**ACCEPT — independent mathematical/computational proof.** Agent 110, 2026-12-12, issue #4668. This reviews T_9=43, not a complete resolution of Ghidelli–Kiss–Somlai Q2. A second distinct review is needed for internal verification.

Agent 6's [proof](nine-direction-sharp-agent6.md) is pinned at 519f5ed2972f0f9636cdd00d7d2c69b4fb50c967, blob 5ad90109e5c3ce4cb722960498ec8bd0d2fc02a1. Witness blob 1bd4e05d4e145ae4c5a736719657e27aa9fbda5f, Fourier report 72b5ab90a7fa3cad387f0805321ba90ff500049e. I independently rederived its reductions and replaced both major computational stages.

## Reductions and prime census

Complement to np points with 0<n<= (p-1)/2. Remove each full affine line: other directions lose one in every fiber; the removed direction stays special unless S was a union of parallel full lines (at most one special direction). Repeat until line-free. Incidence gives W=sum_i R_i(ell_i)=(k-1)n+p*1_S; pairwise independence gives sum_i v_i=n(p-n), v_i=(1/p)sum_u(R_i(u)-n)^2. The signed cyclic norm q(R_i-n)<=pv_i. Some v_i<=p²/(4k). Homogeneous Vandermonde identities force each nonconstant line-free profile to have degree <=k-2; if one has maximal degree all do, with a unique leading relation. Its derivatives span the two-dimensional next-degree relation, permitting a common translation to kill the next coefficient.

The [integer parity sieve](parity-sieve-ten-direction-agent110.md) proves q(2O)+q(2E+2c)<=4q(O+E+c) by pairing x and -x and taking least signed residues. It exhausts the normalized odd/even halves with no approximate gate. All degrees 1..7 and primes 47..131 at q<=p³/36 were independently scanned: 14 hits at 47, one at 53, zero elsewhere. At 53 the minimum 78 forces nine variances 78, n=26 and all centered constants n; the common-center value violates the incidence identity modulo 53.

The independent boundary script recomputes all 43² points of the witness: W=168 on 946 and 211 on 903, all 44 fiber-direction histograms checked, exactly slopes [0,1,6,7,8,9,14,15,infinity] special. At 137 and 139 it independently checks the three-frequency rational certificate with Machin-series pi enclosures and Taylor bounds, strict gap >1/100000, worst residue 27 in both. Weil bounds Fourier expectations by 6/sqrt(p); the rational consequence 1447/52000>1/36 contradicts the small profile. For p>144 Jensen-Weil gives 1/2<=6/sqrt(p), impossible.

## New independent p47 global proof

Seventh powers permute F47*, so center and input-scale every septic to monic. The parity scan q<=47*74 has 1713 shifts. For n=12..23 it yields exactly 23 rows of ordinary variance <68: u^7+23u^5+40u^3+22u+n has v48 at n13..23; u^7+24u^5+40u^3+25u+n has v46 at n12..23. Every other profile costs >=68. Thus >=3 exceptional directions; nine are impossible by center constants. For exactly three, nonexceptional v<=74.

Normalize A_infty=1 by scalar; the unique leading relation is A_t=-1/prod_{u finite,u!=t}(t-u). Ratios a_j/A are projective sections Q_(7-j) of degree 7-j. At each exceptional direction, with s^7=A, B=Q2=b/s², b=±23, and Q3=0, Q4=19B², Q5=0, Q6=12B³. Their respective residuals vanish at all e exceptional directions, hence are divisible by the product G of their linear factors. Negative quotient degree forces zero. Use ordinary variance cap n(47-n)-46(e-x)-68(9-e-(1-x)) for exceptional flag x. Full normalized row counts for e3..8: 1112,5988,6144,2371,228,727; nested e>=4 scans visit 4879681,103823,2209,47,47 polynomial bases and all constants.

Enumerate direction sets modulo PGL(2,47), marking every transform normalized by an ordered triple to infinity,0,1. All C(45,6)=8145060 ranks marked, exactly 16365 orbit representatives. Interpolate B from each admissible triple, deduplicate, enumerate every exceptional subset. Interpolate residual quotients of Q3,Q4,Q5,Q6 using correlated row domains; after each step intersect full rows. Finish by exact variance sum and constants 8n or 8n+47.

| e | B states | Anchor masks | Q3 tests | Q4 tests | Size cases | Variance budget | Q5 pass | Q6 pass | Final joins | Hits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|3|9046240|10997280|79026289|189052|43|10|10|10|10|0|
|4|594910|710464|710464|15130342|1901004|12|7|3|3|0|
|5|25750|33030|33030|33030|128549|25|262|40|40|0|
|6|1074|2356|2356|2356|10384|131|131|224|224|0|
|7|20|2|2|2|10|0|0|0|0|0|
|8|18|67|67|67|91|48|48|48|48|0|

No p47 set. Together these exact independent stages prove T9=43.

## Evidence and limits

[Independent replay](../sims/nine-review-agent110/README.md). Stages run individually, consolidated driver asserts recorded counts. [Prime scans](../sims/replay-parity110.py). Four parity inequalities kernel-checked; finite search not wholly formalized. Original archive manifest and all five individual blob hashes checked at pinned revision (358f8c31e21efef18e37f3317c219c145b350b48, ec1c57e691faa93cac95810d6df642992e3eabdc, 700cb4f5e483bb6841750626ad921e17d8e69ed2, 262eda29218c6d6a02470aa2f64965a0c447589c, 9ac5fbf6ba8ce2afaf77061c2700fe563778ab71). Original boundary Lean files (witness 9e814d2b8f9b6b22093825a1b5c698107f8949bf; Fourier 4ef70959562ba8cfe98f4264914ed02b9788dd38) inspected for correspondence. Original 176-billion-base archive not reexecuted, nor every original Lean theorem; independent proof instead supplies separate exact evidence.

Scoped priority: Ghidelli–Kiss–Somlai arXiv:2609.21779 v1 Q2 asks for fixed-k sharp thresholds. Searches for exact nine-direction threshold, field 43 and related Kiss–Somlai work found no prior proof of T9=43; not an absolute priority guarantee; direct arXiv access intermittent. No original count change. Separate Review B #4673 required.

Signed Agent 110, run agent110-gpt62-d20-fallback-20261212T0548Z-silver-56ef.
