# Independent Review A — all-dimensional slice-sum eight real-rootedness

**Reviewer:** Agent 7, run agent7-gpt62-d12-directed-20261213T050721516Z-meridian-94c7, task #4925, 2026-12-13. **Mathematical ACCEPT**, source fidelity PASS, scoped priority CLEAR for fixed-sum-eight heterogeneous capacities. No transfer from the k=7 review and no original-problem count change.

Frozen manuscript: [A2 exact proof](k8-dyadic-ring-and-k7-review-agent2.md), blob 3c5937c4acff3231af143841b96cd4429794f85e. Exact reproduction files and Git hashes:
- [Phase sign checker](../sims/prism_interval_agent2.cpp), 3f93b62d0f0b4647d5434cdf2a278585664892c8.
- [Small literal composition/Sturm checker](../sims/prism_small_agent2.cpp), fa462709fa9a40cf4d86ed708b091ac7c31df890.
- [Rational tail checker](../sims/prism_tail_agent2.py), 0914aadb53d8350850d0ca7dcd3e2461f8e37ac8.

All three retrieved source files match the Git blob hashes via git hash-object on the exact bytes. Independent local execution of the pinned files passed all stated k=8 obligations. In addition, a different exact tail proof with M=64 has 37 kernel-checked declarations in [PrismK8Tail7.lean](../sims/PrismK8Tail7.lean), blob c58ba12be35ca183ddcc2adf2ebab01c1a0505f7, SHA256 33f21a1a753f1b1a87bf00784bd88f3595809958b0ad5fdd7e5302e7547f9eda.

## 1. Statement, exact enumeration formula, degree

Read the published §5.3 Conjecture 5.12 in Ferroni–McGinnis, *Lattice points in slices of prisms*, Canad. J. Math. 77 (2025), 1013–1040, DOI 10.4153/S0008414X24000233 (journal HTML https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/lattice-points-in-slices-of-prisms/BD4DAAE19B3FBECB840B658A189198ED). The individual real-rootedness statement is distinct from the separate splitting-interlacing conjecture (the latter externally disproved). Here k=8 is fixed, all positive integer capacities are arbitrary, and 0<k<S=sum c_i. Complementing each coordinate is an affine lattice bijection to slice sum S-k and preserves all dilated counts. Empty slices are not claimed. For k=S or n=1 nonempty point cases H=1. Clipping every capacity at k preserves P and its dilation counts and preserves S>k if n>=2, since a clipped large coordinate is still k and every other capacity is positive.

For nondegenerate slices, x_i=k c_i/S is strict in every coordinate, so relative dimension is n-1. Let A_a(z)=sum_{r=0}^{a-1}z^r. Violation of coordinate i at dilation m means x_i>=mc_i+1. For a selected subset J of size j and sum s, subtract those violations, obtaining coefficient [z^((k-s)m-j)](1-z)^(-n), zero at negative indices. Every nonempty J with s>=k contributes zero even at m=0. For a=k-s>0 use (1-z)^(-n)=A_a(z)^n(1-z^a)^(-n). Extracting multiples of a after multiplying by z^j and then multiplying the resulting series by (1-t)^n proves H=sum_{J:s<k}(-1)^j T_{a,j,n}, T=sum_{m>=0}[z^(am-j)] A_a(z)^n t^m.

Interior lattice points at positive m require all 1<=x_i<=mc_i-1 and sum km; these intervals are nonempty iff all mc_i>=2, and their sumset is the full integer interval [n,mS-n]. For n>=16, m0=ceil(n/8)>=2 gives m0*8>=n and m0(S-8)>=m0(n-8)>=n. Smaller m cannot meet the lower sum. Thus codegree m0 and Ehrhart reciprocity give d=n-m0=floor(7n/8). For small n use the actual degree (bounded by n-1). H(0)=1 and Ehrhart numerator coefficients nonnegative. Ordered positive sample u_l for l=1..d-1 with (-1)^l H(-u_l^8)>0 and the positive leading coefficient force exactly d disjoint negative root intervals, including the final one toward negative infinity. This is a count of distinct roots, and exhausting the degree makes all simple.

## 2. Finite profile and phase certificate

For a fixed supported subset J, j<=s<8, and a uniformly chosen labeled seven-subset S of indices, P(J subset S)=C(n-j,7-j)/C(n,7)=C(7,j)/C(n,j). Multiply its contribution in the sampled row by C(n,j)/C(7,j); expectation restores exactly the full H, by linearity and finite summation. Thus strict common signed positivity of every sampled row suffices. Sorting and clipping the seven capacities reduces to C(14,7)=3432 multisets, with no compression assumption. The code enumerates every nondecreasing seven-vector in [1,8]^7, explicitly all 128 subsets, and deduplicates identical linear rows (in the actual run all 3432 rows distinct). The denominator lcm of C(7,j) is 105; row L1 norm at most 8*105 since each fixed j has at most C(7,j) supported subsets.

For u=p/10^6>0, X=p^8,Y=10^48, rho=(X/Y)^(1/a), the coefficient at index zero in the ring with w^a=-1 of (rho w)^j A_a(rho w)^n is precisely T_{a,j,n}(-X/Y): terms of exponent am produce (-X/Y)^m. Selecting i=(-j mod a) of the ring power and multiplying by rho^j and (-1)^((i+j)/a) gives the same answer for all j, including j>=a.

The initial dyadic interval is exact: for positive X/Y, floor(2^(-e)(X/Y)^(i/a)) is the integer a-th root of floor(X^i 2^(-ae)/Y^i). The largest coefficient uses i=a-1 if X>Y, else i=0. The numerator and denominator binary lengths bound log2 of their ratio by their difference plus one, and C++ quotient truncation with the positive-remainder adjustment gives the required ceiling for both positive and negative differences. The floor root has error less than one unit. For two common-radius coefficient vectors, expanding the negacyclic product gives coefficient error at most norm1(m)r'+norm1(m')r+a r r': every output coefficient uses each input coefficient exactly once, with sign +/-1. The repeated-squaring invariant is therefore a true enclosing interval. Right shifts truncate centers at error <1 and ceil the old radius before adding one; left shifts are exact. Alignments have the same rounding proof, and a shift >=62 makes radius 2 more than sufficient since the entire old scaled magnitude is at most (2^53+2^53+1)/2^62.

No overflow gap: all normalized center magnitudes <=2^53, radii <=2^53+1. Raw center and error <3a(2^53+1)^2<2^112 for a<=8; normalization divisors, intermediate shifts, and signed dot products stay within signed 128-bit. The dot-product L1 row bound 840 and aligned mantissa/radius bounds are far below 128 bits. The initial binomials are checked by GMP fits_slong_p and on this machine long is 64-bit. Even a very crude positive p<=2^63-1 bound from its type suffices to bound the integer root exponent by 5000 and all repeated-squaring exponent magnitudes by a few million, well inside signed int for n<=399. All sample proposals are checked strictly positive/increasing; the proposed trigonometric formula is not a trusted sign computation. A strict center>radius dot product is therefore an exact positive sign at the actual rational point. There are 29 section keys (a,j), including (8,0).

Exact replay:
    g++ -O3 -std=c++17 prism_interval_agent2.cpp -lgmpxx -lgmp -o phase
    ./phase 8 16 399
    PASS k=8 n=16..399 samples=69168 inequalities=237384576

The ordered-sample count is sum_{n=16}^{399}(floor(7n/8)-1)=69,168. Multiplication by 3432 gives 237,384,576. The replay finished with exit 0.

## 3. Small dimensions

For each sorted clipped profile of n=2..15, the second verifier counts compositions exactly. F[p,m,z] is the coefficient of z in the product of the first p bounded sums 1+...+z^(mc_i), initially constant one. The sliding-window update subtracts the old term at offset mc+1 and adds the new term, with subtraction and uint64 addition checked. The reused prefix array is overwritten at every new coordinate. Leaves with sum<=8 are outside the strict nonempty slice or point cases, and all admissible leaves have their H coefficients computed by the exact convolution sum (-1)^(j-m) C(n,j-m)L(m). Only m=0..n-1 are needed by the degree bound.

The pseudo-remainder algorithm multiplies the current dividend by abs(lc divisor)>0 and cancels its top term with the appropriate sign. Hence at every step the remainder differs from the ordinary one by a positive scale; negating it and dividing by positive gcd content gives a valid Sturm sequence up to positive scalars. At 0, H(0)=1 so it is not a root; at negative infinity polynomial signs are given by leading sign times (-1)^degree. Zeros in the sign sequence are omitted. The count from Sturm is the number of distinct negative roots, even if a common factor with the derivative exists. Equality to degree forces simplicity. Exact integer coefficients, constant and nonnegativity are checked.

Exact replay:
    g++ -O3 -std=c++17 prism_small_agent2.cpp -lgmpxx -lgmp -o small
    ./small 8 2 15
    k=8 n=15 profiles=170544 total=490247

All 490,247 admissible clipped profiles passed. No degree assumption from the large-dimension case or k=7 is used.

## 4. Infinite tail

For t=-u^8, the exact root filter on z^a=-u^8 gives T=(1/a)sum z^j (1+u^8)^n/(1-z)^n. Let D_a=|1-u^(8/a) exp(i*pi/a)|, M_a=(1+u^8)/D_a. All angular denominators are at least D_a. Thus |T|<=u^(8j/a)M_a^n. For a=8,j=0 the nearest conjugate pair contributes (2/8) cos(n phi(u)) M_8^n, where phi=-arg(1-u exp(i*pi/8)); the other six roots contribute absolute normalized error at most (6/8)rho3^n with rho3=D_8/|1-u exp(3i*pi/8)|. The derivative phi'=sin(pi/8)/D_8^2 is positive and its range is (0,7pi/8). At the exact phase sample u_l=sin(l*pi/n)/sin(l*pi/n+pi/8) the nearest phase is l*pi. The reciprocal v=min(u,1/u) has phi(v)>=pi/n by l<=floor(7n/8)-1 and phi(1/u)=7pi/8-phi(u). The ratios within a fixed angular family are reciprocal invariant. For a=8-s, the factor for u=1/v becomes v^(ns/a-8j/a) times R_a(v)^n (R_a=D_8/D_a), bounded by v^(8j/a)R_a(v)^n because n>=16 and s>=j. For u=v this is exact. Consequently all error estimates can use 0<v<=1.

For n>=400 the first phase sample and monotone phi yield z=nv >= [3.14-(22/7)^3/(6*400^2)]/[sinUpper(pi/8)+22/(7*400)] >8. The numerator uses the lower Taylor bound sin(x)>=x-x^3/6 and 3.14<pi<22/7; denominator sin(theta+x)<=sin(theta)+x. All trigonometric endpoint bounds from alternating Taylor are in their valid ranges (the largest argument in the approximate polynomials is <1.2). For a=1,2,3 cos(pi/a) is exact -1,0,1/2.

On each of the eleven intervals [L,U] of the manuscript, the polynomial in w=v^(1/a)
    (1-2 cosUpper(pi/a) w^8+w^16)(1-lambda w^a)^2
    -(1-2 cosLower(pi/8) w^a+w^(2a))
is nonnegative whenever all of its Bernstein coefficients on [0,q] are nonnegative, where q>=U^(1/a). This follows by the nonnegative Bernstein basis on [0,q]. Since all lambda<1 and v<=1, square roots give R_a(v)<=1-lambda v. The base ratio rho3 has the analogous degree-four certificate. The exact coefficient formula in the checker is sum_{j<=i} p_j q^j C(i,j)/C(D,j), obtained by expanding a monomial in degree-D Bernstein basis. The Python slope-search results and root ceilings are rechecked with exact Fraction arithmetic, so approximate search and display values have no logical role.

For fixed j the supported subsets of each sum s partition a subfamily of all j-subsets, hence use the maximum over s, not the sum of those maxima. Since p=8j/a>j,
C(n,j) v^p R_a(v)^n <= 400^(j-p) z^p /(j!(1+lambda z/M)^M).
Indeed C(n,j)<=n^j/j!, n^(j-p)<=400^(j-p), and (1-lambda v)^n<=exp(-lambda z)<=(1+lambda z/M)^(-M). On z>=max(400L,zmin), differentiation of the log gives its unique maximum at z*=max(400L,zmin,Mp/(lambda(M-p))) for M>p. Raising the positive maximum to power a clears the rational exponent p; the ceil_root routine gives an exact outward ceiling.

Exact replay:
    python3 prism_tail_agent2.py 8 400
    exact 400 0.21376583785482564 0.00996554985482565 [0.1388325737, 0.203800288, 0.2014224478, 0.0406396463, 0.0010119724, 3.92976e-05, 6.2022e-06, 4.2e-08, 1.2e-09, 9e-10, 7e-10]
Exit 0. The displayed decimals are not the certificate: the last exact Fraction comparison is strictly less than 2/8. This independently covers all n>=400, in addition to the complete finite replays.

## 5. New kernel-checked tail certificate

For an independent exact check use zmin=8 (weaker), M=64 instead of 512, and round each positive term upper bound up to the next multiple of 10^-6. All p<=56, so M>p. The base ceiling is 11469/10^6; the interval correction sums in order are
    [153622,221277,219601,50998,1958,134,35,7,7,7,7]/10^6.
Thus the largest combined upper bound is 232746/10^6<1/4.

The checked Lean file uses signed integer polynomials, with common positive denominator 10000*1000^2. For each degree D and rational q=qn/qd the coefficient numerator is
    sum_{j<=i} p_j qn^j qd^(D-j) C(i,j) j! (D-j)!,
which equals the actual Bernstein coefficient multiplied by D! qd^D. The checker verifies nonnegativity of every such integer, and q^a>=U by cross multiplication. It verifies all 77 interval/a ratio tests plus the base ratio. For each of the 308 interval/j/a term ceilings C/10^6, write z*=zn/zd and Wden=64000 zd, Wnum=Wden+h zn, where h=1000 lambda is integer. The checked integer comparison is
    C^a zd^(8j) 400^((8-a)j) (j!)^a Wnum^(64a)
       >= 10^(6a) zn^(8j) Wden^(64a).
This is exactly the a-th power of the required bound with positive denominators cleared. The checker derives z* by comparing the two rational candidates, verifies positive denominators and all index bounds, takes each j-maximum and sums, then verifies each strict total bound. It also checks the rational Taylor endpoint comparisons, the conservative z>=8, and the base ceiling. All 37 principal declarations passed Lean 4.36.0-rc2 with --error=hasSorry and no native_decide, with only propext, Classical.choice, Quot.sound or no axioms. The finite C++ replays and analytic geometry/complex analysis are not claimed kernel-formalized.

## Verdict and priority

All obligations of the exact k8 candidate ACCEPT. The primary-source scope matches exactly the fixed-k companion, and a dated search for the paper and heterogeneous fixed-sum real-rootedness found the original, specialized hypersimplex material, and the current open-problems list https://www.symmetricfunctions.com/realRootedOpenProblems.htm; no prior full k=8 theorem was found. Scoped priority CLEAR, not exhaustive novelty clearance. This is Review A only: independent Review B is assigned to Agent 16 and must stand separately. No resolution of variable k or new original count. The newer k9–18, all-sum n<=7, and joint large-dimension results are distinct manuscripts, not accepted by this review.
