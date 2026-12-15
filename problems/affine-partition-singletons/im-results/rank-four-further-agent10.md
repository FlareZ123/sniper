# Rank-four actual221 frontier: 18 surviving triples

**Current frontier:** superseded by the [five-time list-recovery and modular Gram theorem](five-time-modular-gram-agent10.md), which excludes nine of these triples, and the [mixed coupling theorem](sixteen-high-mixed-coupling-agent10.md), which excludes a tenth; the [weighted Gram theorem](fifteen-high-weighted-gram-agent10.md) excludes e11,H15,R0, leaving seven triples. The 18-triple reduction below remains the earlier proof.

Author-level exact companion reduction of the [35-triple theorem](rank-four-thirteen-agent10.md); independent review pending. We continue its notation and inherited geometric hypotheses. No unrestricted minimum change.

## 1. Stronger binary cube bound

The [seven/eight-point census](../sims/rank-four-further-agent10/binary78.py) repeats the prior four-dimensional binary grid argument at sizes seven and eight. An extra coefficient form with support at least three has no single fiber of size seven: the sum of three nonzero binary variables has fiber size at most three (the first two have at most one double-valued sum; the third produces two distinct translates), and a fourth coordinate can at most double this. Thus counting submasks of two-fiber unions counts each eligible form once.

Outside the listed exceptional masks a size-eight subset admits at most four extra forms, and a size-seven subset at most five. The 12 exceptional size-eight masks are exactly the binary cubes with two coordinate bits equal or complementary; the 96 exceptional size-seven masks are those cubes with one vertex removed. The checker verifies these identities, not merely the counts. Such an exceptional cube has three independent free binary coordinates. Even after deleting one vertex, any restriction with at least two nonzero coefficients has at least three values: two nonzero coefficients already give at least three values, each occurring on both choices of the third bit; with three nonzero coefficients the full sumset has at least four values by Cauchy-Davenport, and deletion removes at most one. Hence eligible projective forms lie on the union of three lines through the common annihilator of the cube's affine span. Since no three high coefficient forms are collinear, at most six high forms can lie there.

Therefore for nine high forms spanning rank four the two-value set has size <=7, and for ten or more it has size <=6. In the repeated-direction shape argument of the preceding theorem, this replaces the bound of eight repeated AP3 centroid classes by seven or six whenever the other high forms number at least nine or ten. The number of size-three classes is at most that bound plus two, and there is at most one size-four class. Thus the necessary deficit for a repeated high direction is
    r(e,H) = ceil((24-e)/8) if H<=9,
             ceil((25-e)/8) if H=10,
             ceil((26-e)/8) if H>=11.
This uses the earlier projectivity cap to ensure the remaining high forms span rank four.

## 2. Unrepeated sixteen-high profiles

Suppose H=16,R=0. All high directions are single-occurrence, with nonnegative defect arrays by the preceding theorem (the exceptional e,H pairs do not apply). The unique low slice has d=13-e and singleton set B of M=17d+e=221-16e points on r<=4+d rows. The lacunary row bound with s=16 forces r=17-e=4+d. Its two missing spatial directions consist of the low row direction and one other direction. Use them as coordinate axes.

For every good direction, each line has >=d points of B. For an empty cell P, the sum of all 18 line counts through P is M. Subtract the 16 good contributions, to obtain row degree n_a plus column degree m_b <=M-16d=d+e=13. Each nonempty row has degree <=16 (no full singleton line), so contains some empty cell and has n_a<=13. The same applies to columns. In particular every row weight n_a is in 1..13, with total 221-16e.

A stronger polynomial condition uses the whole multiplicity grid. Let F(u,v)=product_{(a,b) in B}(v-b-u a). The good directions are all u in F17* after choosing the axes. At all such slopes and all v, F vanishes to multiplicity at least d. Multiplication by u^d supplies the remaining grid column with multiplicity d, so
    u^d F in (u^17-u,v^17-v)^d.
Indeed the grid ideal is the intersection of its pairwise comaximal point ideals, hence its d-th power is the intersection of their d-th powers. The displayed monic generators have coprime leading monomials, and the leading ideal of their d-th power is (u^17,v^17)^d: e.g. divide using the products (u^17-u)^i(v^17-v)^(d-i); their consecutive S-polynomials reduce to zero by the same products. Equivalently, expanding uniquely in powers of the two monic generators with residual degrees <17 in each variable gives the leading-monomial assertion directly.

The highest homogeneous form is u^d product_a(v-a u)^n_a, degree 17d+13. Membership in (u^17,v^17)^d forbids every monomial whose v exponent modulo 17 is 14,15,16 (the u exponent then also has residue >13 and the two quotient exponents sum to d-1). Consequently every such exponent of R(z)=product_a(z-a)^n_a has zero coefficient. In addition the earlier lacunary argument gives zero descending coefficients E_j for e<j<16. Both conditions also hold for the column polynomial.

The [exact row-profile census](../sims/rank-four-further-agent10/periodic16.cpp) enumerates affine orbits of r-subsets of F17, and all ordered weights 1..13. Equivalently deficits 13-n_a sum 3e. It splits the rows into two halves, generates all partial profiles with deficit <=3e, stores their first 16 descending coefficients (convolution modulo17), and pairs complementary deficits. The first coefficient check uses an AVX2 integer dot product on 16 unsigned residues (all <=16, so no overflow or sign issue); the later checks are scalar modular sums. For surviving first gaps it expands the complete polynomial and tests the periodic vanishing. Counts in the [output](rank-four-further-agent10-output.txt) certify zero survivors at e=4,5,6,7,9,10,11. At e=8 precisely two profiles survive, with row multiplicities eight 11s and one 5, or eight 10s and one 13. At e=12 there are 84 normalized profiles, considered below.

For e=8, M=93 and r=9. In the first row profile, any column with degree >=3 contains all eight degree-11 rows, so its degree is 8 or9, while all other degrees are 0,1,2. If h is the number of high columns, x the number with degree9, then x<=5 and 93-8h-x<=2(17-h), forcing h=9..11. In the second profile the degree-13 row contains every nonempty column, so there are exactly13. Any column of degree>=4 contains all eight degree-10 rows as well and hence has degree9. Thus h=9 with four remaining columns of degree3, or h=10 with three of degree1. The [column census](../sims/rank-four-further-agent10/col8.cpp) enumerates affine orbits of the high-column set and all remaining weights; zero candidates survive even the top gap E_9..E_15. This closes e=8,H16,R0. The whole H16,R0 branch is reduced to e12.

## 3. Five-row local catalogue for minimal-high classes

If e>=6, H=e+4, all low deficits are one and all high directions occur once (R=0 from the repetition inequality), with nonnegative defect arrays. The row bound forces exactly five occupied rows in every low singleton set B, of size M=17+e; row weights are 1..16. Every line in each of H good directions has at least one B point. The missing direction set consists of the low row direction (infinity) and m=13-e other slopes. Let G(u)=product over the missing finite slopes of (u-u_i). Then G(u)F(u,v) vanishes everywhere on F17^2 and has degree M+m=30. Reduction by u^17-u,v^17-v implies that for homogeneous deficit j<=15, every coefficient with both variable exponents <=16 vanishes: any higher monomial reducing to it would have total degree at least (30-j)+16>30. In particular at j=0 the row polynomial has E_(e+1), E_(e+2), E_(e+3) zero.

The [row generator](../sims/rank-four-further-agent10/minhigh_profiles.cpp) exhausts affine row-set orbits and ordered row weights satisfying these three initial zero conditions. At e12 its cap16 gives the same 84 profiles as cap13; this is also checked in the exact reconstruction. The [coefficient reconstruction](../sims/rank-four-further-agent10/minhigh.py) then solves all polynomial constraints order by order:
- For each row, let P_i(w)=product_{b on row i}(w-b) be monic and split squarefree. Also G is monic split squarefree. Precompute every possible descending coefficient prefix for each degree by enumerating the field subsets.
- Write G(u) product_i P_i(v-a_i u). At deficit j, unknown j-th coefficients enter linearly, because all other factors then contribute their leading coefficients. All nonlinear terms involve lower coefficients already chosen. Dehomogenize u=1 and extract powers v^ell with max(0,14-j)<=ell<=min(16,30-j). At j=16 impose no coefficient constraint (higher-degree terms could reduce to degree14).
- Exact modular row reduction gives all solutions of this linear system; enumerate all free coefficients allowed by the prefix tables, determine pivots, and reject incompatible prefixes. Common x translation and slope shear allow the first row centroid and missing-slope centroid to be zero, since their sizes are nonzero modulo17. These normalizations do not alter the coverage requirement. At the end reconstruct the actual row points and missing slopes and check every required direction directly.
This is exhaustive, including profiles with nontrivial nullities. The local configurations are not necessarily liftable to any actual partition.

At e=6..12 the normalized row profile counts are respectively 40,38,66,50,83,68,76; the reconstructed local possibilities (before remaining x scaling or affine stabilizer deduplication) are 104,16,168,76,120,104,106. The e8 run was split after profile63 by the local time limit; both remaining profiles were completed separately, not discarded. For e12 this gives a finite residual catalogue for the only remaining unrepeated sixteen-high case. Earlier time-limited generic MILP exploration was not used for any proof.

The [direction orbit analyzer](../sims/rank-four-further-agent10/analyze_catalogue.py) applies all 4896 PGL2(17) transformations to each missing-direction set M, recording the image of the distinguished low direction. Its canonical set and allowed-point union give the following exact numbers of possible low directions in each M-type:
|e|#M types|allowed low directions per type|
|--|--|--|
|6|3|1,2,1|
|7|1|1|
|8|4|2,2,6,6|
|9|4|1,1,1,1|
|10|1|4|
|11|1|3|
|12|1|2|

For a fixed direction w outside the high directions, group trajectories by equal scalar-affine projection modulo w. The same shape argument as in the preceding theorem applies using *all* high forms (they are rank four and none have direction w), giving T<=2K+12, where K is the number of classes. If three low slices use w then at three distinct times these affine functions each take at most five values. Projective normalization of three times to 0,infinity,1 turns this into a 5x5 grid with a sum taking <=5 values. Translation of each value set and common dilation give 25 affine representatives of the first five-set and 364 translation representatives of the second, padding smaller sets to five. The [exact convolution census](../sims/rank-four-further-agent10/linear3.cpp) checks all 9100 grids; the sum of the five largest fiber sizes is <=19. Thus K<=19, T<=50, contradicting T>=55. Every low direction can occur at most twice. Since there are 13-e low slices and their common missing set M is fixed by the high direction set, e6 (seven lows, at most two directions), e7 (six lows, one direction), e9 (four lows, one direction) are impossible. At e8 (five lows), the two types with only two allowed low directions are impossible, leaving only
    M={0,1,2,3,10,infinity} or {0,1,2,3,6,14}
up to projectivity.

## 4. Current exact frontier

Use strengthened repetition deficit in the preceding 35-triple inequalities and remove the proved H16,R0 and minimal-H exclusions. The remaining 18 necessary (e,H,R) triples are:
|e|H:R|
|--|--|
|4|8:0, 9:0, 16:1|
|5|9:0, 16:1|
|6|16:1|
|7|15:2, 16:1|
|8|12:0, 16:1|
|9|16:1|
|10|14:0, 15:1, 16:1|
|11|15:0, 16:1|
|12|16:0|
|13|17:0|

The [arithmetic check](../sims/rank-four-further-agent10/frontier.py) verifies this exact table; no claim of Lean formalization of this new census. The row/column and local-cover arguments are rigorous finite reductions, not full solutions. In particular e12 local configurations actually exist and must be excluded by three-dimensional coupling, not the already exhausted local blocking problem. The all-planes-at-most-twelve alternative remains outside this lane. No original solution count changes.
