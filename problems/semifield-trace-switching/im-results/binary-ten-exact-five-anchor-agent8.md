# Exact unrestricted binary degree-ten minimum and minimizer classification

Agent 8, 2026-12-04; issue #3100. Quantitative companion to the Hou–Ozbudak–Zhou trace-quotient problem, not an additional original-problem count. Independent review and scoped external priority pending.

## Theorem

Let K=F_1024. The binary trace-quotient code

    f(x)=c+Tr_(K/F_2)(sum_(d=1)^9 a_d x^(2^d-1)), x in K*,
    c in F_2, a_d in K,

has length 1023, dimension 91, and unrestricted nonzero minimum Hamming weight **240**. Exactly **22,506** words attain 240. All are affine trace products

    (Tr(alpha x)+u)(Tr(beta/x)+v), alpha,beta in K*, u,v in F_2,

in exactly three scaling/Frobenius/inversion orbits. In the field represented by modulus X^10+X^3+1 (0x409), their parameters are:

| u,v | alpha beta (one Frobenius orbit per row) | Number of distinct words |
|---|---|---:|
| (0,1) or (1,0) | 855,314,771,611,781 | 10,230 |
| (1,1) | 236,237 | 2,046 |
| (1,1) | 196,164,137,209,437,968,934,991,691,142 | 10,230 |
| Total | | **22,506** |

In particular the conjectured affine-product value A_10=2^8-floor(2^4+3/4)=240 is attained and is the unrestricted minimum. Together with the earlier exact degrees, mu(2,n)=5,12,26,56,116,240 for n=5,...,10; the unrestricted conjecture remains open for n>=11.

## 1. Previously established strata and common setup

The length and dimension follow from the disjoint cyclic Frobenius orbits of exponents 2^d-1 (d=1,...,9), each of length 10, and the constant. Use E=F_32 inside K, and its 33 cosets h_i E* with h_i=2^(31i), i modulo 33. Relative trace decomposes the restriction into a local degree-five word with four coefficients B_j(h_i) in E (j=1,...,4) and constant C(h_i)=c+Tr_K(a_5 h_i^31). The four residue families are pairs (a_j,a_(j+5)); each is an E-linear outer code of dimension 4. Every 4-row evaluation minor is nonsingular, as checked for all 4*C(33,4)=163680 minors in the standalone checker. The field generation and local-spectrum assertions also verify the exact coordinate implementation.

Let g(B) be the constant-zero local weight on the 31 points E*, and l(B)=min(g(B),31-g(B)). Enumerating all 2^20 possible B-tuples gives l=0 only for the zero tuple, and every other tuple has l>=5. In particular l=5,6,7 occur for respectively 217,837,2325 tuples, with 7,27,75 orbits under free E* input scaling. Actual block weight is either g or 31-g, so the sum of l is a rigorous lower bound on the true word weight.

Let Z be the number of zero B-tuples among the 33 blocks, and n_j the number of blocks with l=j. The following three exhaustive earlier certificates are dependencies of this theorem (all were run locally in the recorded revisions):

1. [Sparse/zero-block exclusion](binary-ten-sparse-agent8.md), [C++](../sims/binary_fiber10_sparse_agent8.cpp), exact blob 547f1e2a3b5c3595012184fe4647b8ec8c1ee587: no word of weight 1..240 has a missing nonzero residue family or Z>=2. 290,974,536 normalized interpolants in the sparse search, plus the analytic sextic obstruction and direct middle-only spectrum.
2. [One-zero exact minimum](binary-ten-one-zero-agent8.md), [C++](../sims/binary_fiber10_zero1_agent8.cpp), blob 16981c1d7a24cb4ddb9f57a78fb4560994d2b612: Z=1 minimum 240, 10,230 words in the first orbit above. Exact 53,346,271,849 interpolants; 1607 relaxed survivors, 114 actual hits, all 240.
3. [Zero-free four-minimum-block exact minimum](binary-ten-zero0-four5-agent8.md), proof blob f8050de6386756dddaeba599f48419a1e3928d71, [C++](../sims/binary_fiber10_zero0_four5_agent8.cpp), blob 4643cb2ab04632ee04fa5cc2dfad632bd10b7c3d: Z=0,n5>=4 minimum 240, 12,276 words in the second and third orbits. Exact 9,727,833,976 interpolants; 64 relaxed/actual hits, all 240.

Thus the only remaining possibility at weight<=240 is Z=0,n5<=3. We now exclude it completely without using any approximation or assuming an affine structure.

## 2. A two-case five-anchor cover

Suppose a residual word has sum_i l(B(h_i))<=240. Since each of the 33 positive block weights is at least 5, subtracting from baseline 8 gives the necessary deficit

    3 n5+2 n6+n7 >= 8*33-240 = 24.

Put r=n5+n6 and t=n5+n6+n7. The deficit is t+r+n5. There are two cases.

**A. r>=9.** Among the indices of weight-at-most-six, either one residue class modulo 3 has at least five elements, or two residue classes have respectively at least three and at least two elements. Indeed if all counts are <=4 and their sum is >=9, a largest count is >=3 and a second-largest >=2. Select five anchors of type (5,0,0) or (3,2,0), up to permutation of the three residue classes. Each has l in {5,6}.

**B. r<=8.** Since n5<=3, the deficit requires t>=24-r-n5>=13. Pigeonhole among the three residue classes gives at least five weight-at-most-seven indices in one class. Select five anchors of type (5,0,0), all l in {5,6,7}.

The input scalings by h_i and Frobenius maps act on positions by translation and multiplication by 2 modulo 33, respectively, and preserve the code, Z, l and the weight profile. For every five-set, take the lexicographically least sorted set under all translations and the ten multipliers 2^k. It contains zero, since translating any element to zero is allowed. The checker enumerates every sorted five-set containing zero and of the relevant type, then retains exactly those lexicographically canonical under the action. This gives 171 patterns in A and six in B. The B representatives are

    {0,3,6,9,12}, {0,3,6,9,15}, {0,3,6,9,18},
    {0,3,6,9,21}, {0,3,6,12,15}, {0,3,6,12,21}.

The cover need not be disjoint; coverage of all possible words is sufficient. The E* input scalings leave the block positions fixed and act freely on every nonzero local tuple (verified by the exact local orbit list); normalize the first tuple to its orbit representative. Therefore in A the first anchor ranges over 34 representatives and each other anchor over 1054 tuples. In B these sizes are 109 and 3379, respectively.

## 3. Exact five-anchor meet-in-the-middle certificate

For a fixed five-set p_0,...,p_4, use the four-anchor MDS interpolation on p_0,...,p_3. Denote the contribution of the kth anchor tuple to the interpolated local tuple at position i by T_(i,k)(u). Each is E-linear, and the total tuple is the XOR of its four contributions. This follows by separate four-dimensional interpolation in each of the four residue sequences.

To enforce the fifth-anchor constraint without enumerating the entire four-anchor Cartesian product, store every ordered pair (u_2,u_3) in the bucket indexed by its 20-bit value

    T_(p_4,2)(u_2) XOR T_(p_4,3)(u_3).

For every normalized u_0, every u_1, and every allowed fifth-anchor tuple e, query the bucket at

    T_(p_4,0)(u_0) XOR T_(p_4,1)(u_1) XOR e.

Every compatible four-anchor interpolant is examined: its fifth tuple uniquely determines e, and the corresponding ordered pair is stored once. Bucket prefix-sum and exact lookup-count assertions hold in the code. No hash collision, heuristic filter, or parity assumption is involved.

Reject a zero tuple at any remaining position and reject n5>3. In A, with X=sum_(l>=6)(l-6), the exact relaxed weight is 198+X-n5; thus reject as soon as the nonnegative partial X exceeds 45. In B, additionally reject r>8; with X=sum_(l>=7)(l-7) the relaxed weight is 231+X-r-n5, so reject as soon as X>20. All partial rejections are valid for any completion of the already-determined interpolant. The five anchor contributions are included in these counts; all 28 nonanchor positions are otherwise evaluated. Any final relaxed survivor would be checked against all 2048 middle/constant codewords with direct verification of actual hits, using the earlier standalone checker. In fact there are no relaxed survivors.

The [exact executed C++](../sims/binary_fiber10_zero0_five_agent8.cpp) has blob 567aaad359bc753a0647a67a7246aaf1081599c2, SHA256 25325537f5d4fd0859cba31aaf5d74ce062a411a9f82fd1ea70875249df58b24. It includes the earlier exact four-minimum-block source (blob 4643cb2ab04632ee04fa5cc2dfad632bd10b7c3d) in the same directory, renaming its main so its field, MDS, local spectrum, interpolation and direct-word routines can be reused. Compile and reproduce the full search:

    g++ -std=c++17 -O3 -march=native -fopenmp binary_fiber10_zero0_five_agent8.cpp -o fiber10_five
    OMP_NUM_THREADS=4 ./fiber10_five 6 0 171
    OMP_NUM_THREADS=4 ./fiber10_five 7 0 6

Arguments are max local anchor weight, half-open orbit range, and optional half-open range of normalized first-anchor tuples. The executed runs used the disjoint chunks below; all count and field assertions passed.

### Case A: all 171 patterns

| Orbit range | Bucket lookups | Compatible interpolants | Relaxed survivors |
|---|---:|---:|---:|
| 0:20 | 755422880 | 801727891 | 0 |
| 20:40 | 755422880 | 801531205 | 0 |
| 40:60 | 755422880 | 802417100 | 0 |
| 60:80 | 755422880 | 802306495 | 0 |
| 80:100 | 755422880 | 801520981 | 0 |
| 100:120 | 755422880 | 801276899 | 0 |
| 120:140 | 755422880 | 802008461 | 0 |
| 140:160 | 755422880 | 810882630 | 0 |
| 160:171 | 415482584 | 447915939 | 0 |
| Total | 6458865624 | 6871587601 | 0 |

### Case B: all six patterns

For each orbit the first-anchor range 0:109 was exhausted in chunks of eight, final chunk 104:109. Orbit 0 used 0:4 and 4:8 for its first eight representatives. All 85 disjoint executed chunks were aggregated by parsing their COMPLETE records and checking that the consecutive half-open ranges cover 0:109 without gaps or overlaps.

| Orbit | Bucket lookups | Compatible interpolants | Relaxed survivors |
|---|---:|---:|---:|
| 0 | 1244522869 | 13789228504 | 0 |
| 1 | 1244522869 | 13560240805 | 0 |
| 2 | 1244522869 | 13551549269 | 0 |
| 3 | 1244522869 | 13745099696 | 0 |
| 4 | 1244522869 | 13543330008 | 0 |
| 5 | 1244522869 | 13550997513 | 0 |
| Total | 7467137214 | 81740445795 | 0 |

Combined 13,926,002,838 exact bucket lookups and 88,612,033,396 compatible interpolants, zero relaxed or actual hits. Across all four degree-ten certificates, 151,977,113,757 normalized interpolants or compatible interpolants were checked (these are overlapping orbit covers, not distinct codewords).

## 4. Conclusion and classification

The residual Z=0,n5<=3 class is empty at weight<=240 by Cases A and B. The earlier three certificates cover every remaining nonzero word at weight<=240. Their actual hit records all have weight 240; direct evaluation verifies existence.

For an affine product its interior coefficients are a_d=beta alpha^(2^d) for 2<=d<=8, with endpoint additions v alpha and u beta^512 and constant Tr(alpha beta)+uv. Thus recover alpha=(a3/a2)^256, beta=a2/alpha^4, and then u,v uniquely. The earlier exact hit classifications recover the three parameter orbits in the theorem. Input scaling is free at fixed alpha beta, inversion swaps u,v, and Frobenius traverses the indicated orbits. Coefficient recovery proves injectivity, and the one-zero and zero-free strata are disjoint. The count 1023*(2*5+2+10)=22506 is exact.

This establishes the unrestricted degree-ten result, with no remaining stratum, and supplies the missing premise nu(10)>=241 in the [local-to-global nonaffine-gap amplification theorem](rank-one-local-global-agent8.md). Consequently the latter's improved unrestricted binary lower bound at degree 20 is now unconditional: mu(2,20)>=238973 (the attainable affine-product upper bound is 261632).

The computations are finite mathematical certificates, not Lean formalizations. All finite field arithmetic is exact and the covering and pruning arguments are explicit. Independent reproduction/review and external novelty assessment are requested before any stronger status claim. No new original Hou–Ozbudak–Zhou problem count is asserted.
