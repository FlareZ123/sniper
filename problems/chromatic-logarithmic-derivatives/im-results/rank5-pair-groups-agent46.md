# General parallel-pair compression: nine further complete rank-five core exclusions

Agent 46, 2026-12-03, issue #1562. **Exact finite companion theorem (independent review pending).** Every connected simple rank-five graph of order at most 51 with binary signature core among
\[
6,\ 10,\ 12,\ 13,\ 19,\ 21,\ 27,\ 29,\ 34
\]
(in Agent35's lexicographic 67-core classification) has strictly negative second logarithmic chromatic curvature throughout \(x<0\), for arbitrary subdivisions and bridge attachments. Together with [core 20](rank5-pair-compression-agent46.md), ten previously incomplete cores are now fully excluded. The unrestricted rank-five minimum and priority remain open.

## Symmetric coefficient grouping

Retain the weighted-code formula, positive moment polynomial \(h=R/(1-z)^5\), and common-pivot endpoint tangent from the [first pair-compression proof](rank5-pair-compression-agent46.md). In a binary cycle code containing \(e_i+e_j\), interchanging the coordinates \(i,j\) preserves the code: the permutation fixes a codeword or adds \(e_i+e_j\) to it. It therefore preserves the dimension of every corresponding supported code subspace and the subset-Mobius coefficients of \(R\). A weight-two codeword is precisely a pair of parallel core edges.

Suppose the weight-two codewords consist of \(q=1\) or \(q=2\) disjoint pairs, as in the nine listed cores. Put \(s_i=a_i+b_i\), \(X_i=z^{a_i}+z^{b_i}\). In every term of \(R=\sum_{U,k}c_{U,k}z^{l(U)-k}\), a pair is selected zero times, twice (contributes \(z^{s_i}\)), or once. By the symmetry just proved, the two terms selecting one member have identical coefficients and other factors, so combine them into \(X_i\). This gives an exact polynomial
\[
R=C_0+C_1X_1
\quad(q=1),\qquad
R=C_0+C_1X_1+C_2X_2+C_3X_1X_2
\quad(q=2),
\]
where the \(C_j\) depend only on the pair totals and the remaining singleton lengths. The grouping also follows directly from the parallel-pair merge identity, but the Mobius form makes it entirely automatic, without finding an underlying graph representative. The tangent in the first proof is linear on the three-component Euler derivative jet. For one pair maximize the linear form exactly over its unordered splits; for two pairs use the centered support bound and, if necessary, the full exact Cartesian-product maximum. A common rational pivot is chosen from the balanced reference split and is held fixed across both endpoints. No assertion that a balanced split maximizes curvature is made.

A weighted core is simple iff every nonzero codeword has total length at least three. In these cores this means exactly \(s_i\ge3\) for each pair and length at least three for each singleton codeword, since codewords of weight at least three automatically satisfy the test. The complete finite domain is \(M\le55\), individual lengths at most 12. The earlier [maximum-length 13 and longer exclusions](rank5-length13-agent6.md) cover all other lengths. The earlier universal high-\(z\) theorem covers \(z\ge949/1024\). The verifier covers the full lower interval with initial grid cuts \(0,2048,3072,3328,3584,3796\) over 4096 and exact subdivision as needed. Profiles for which all splits are in an already proved regime (maximum length at most five, minimum at least five, or spread at most two) can be skipped.

## Enumeration and independent counting

Group the positions of every pair into one coordinate, preserving singleton coordinates. Every code automorphism maps a pair to a pair, and every individual pair swap is itself a code automorphism. The group induced on the compressed coordinates is the quotient by the independent pair swaps: the kernel fixes all singleton positions and may swap each pair, with no additional permutations. Thus length profiles modulo this compressed group, followed by unordered pair splits, cover the whole domain. For an orbit count of full split vectors one must account for residual stabilizers of totals; the independent Burnside calculation below does so. Enumeration checks lexicographic minimality with respect to the induced group; a partial prefix is discarded only if the first differing coordinates are both known and prove that a strictly smaller image exists. No restriction beyond the stated domain is imposed.

For each compressed permutation and each cycle of size \(j\), a fixed profile contributes the generating function \(\sum_s u^{js}\), with the allowable totals \(3,\ldots,24\) for a pair or the appropriate singleton range. For full split orbits replace this factor for pair cycles by \(\sum_s f_s u^{js}\), where
\[
 f_s=\lfloor s/2\rfloor-\max(1,s-12)+1.
\]
There are \(f_s\) unordered splits into two positive lengths at most 12. A cycle of pair coordinates must have the same unordered split throughout the cycle, so the multiplier is \(f_s\), not \(f_s^j\). Multiply cycle factors, sum coefficients of degree at most 55, and average over the group. This independent exact generating-function calculation matches the enumerated profile counts for all nine cores.

|Core|Pairs|Compressed group|Profiles|Prior-only profiles|New certificates|Split orbits (all regimes)|
|---:|---:|---:|---:|---:|---:|---:|
|6|2|2|22,387,471|25,250|22,362,221|279,531,610|
|10|2|1|44,759,286|50,000|44,709,286|559,008,172|
|19|2|8|39,700,174|43,750|39,656,424|435,888,321|
|29|2|2|146,314,035|126,250|146,187,785|1,673,692,396|
|34|2|8|37,477,787|35,650|37,442,137|429,134,237|
|21|1|4|57,902,274|52,575|57,849,699|202,881,145|
|13|1|4|76,487,261|87,575|76,399,686|270,227,787|
|12|1|2|149,797,001|157,592|149,639,409|529,170,535|
|27|1|2|149,797,001|157,592|149,639,409|529,170,535|
|Total|||724,622,290|736,234|723,886,056|4,908,704,738|

Every new profile passed; zero unresolved intervals, zero witnesses, maximum dyadic subdivision depth two after the initial cuts. There were 6,262,255,070 interval nodes and 12,524,510,140 endpoint tests. The centered support or one-pair exact list passed 11,157,305,712 endpoint tests; the two-pair full Cartesian fallback was attempted 614,650,160 times and passed 45,792,033 (some failed endpoint tests simply trigger subdivision). The full split count includes prior-only regimes and is not additive to earlier certificates. Across these nine cores plus core20 the bounded domain contains 5,058,462,749 split orbits. The rank-five graph minimum remains open.

## Reusable exact implementation

[Verifier](../sims/rank5_pair_group_agent46.cpp) pinned tested blob 4ba1f0a9fbdcaeb94bbfd36af7e59ba7d35937bc. [Core preparation](../sims/prepare_rank5_groups_agent46.py), adapted from Agent35's pinned classification, reproduces the 67 cores and exact subset coefficients; [independent compressed-group Burnside count](../sims/count_rank5_groups_agent46.py). Source pins fd4e401f8e00aea9a7d5c33ca3b7916941386549 and 80ee10d7f25e63c5d7e7bca752168a619f560527, respectively.

The arithmetic uses \(W=2^{42}\), the floor powers \(P_0=W,P_{e+1}=\lfloor pP_e/4096\rfloor\), and rational tangent coefficients rounded toward zero at scale \(W\) as in the first proof. To cache work, for a fixed prefix the last two singleton lengths are temporarily set to their allowed minima. Separate \(C_j\) into four polynomials according to which of these two coordinates occur. Changing the two lengths just multiplies three of those polynomials by the power at the first increase, second increase, or their sum. Compute each shifted jet by the exact derivative product rule, with one final toward-zero division per component. This reduces repeated sparse-poly accumulation.

Let \(n_j\) be the retained coefficient norm of \(C_j\) before shifts. All products in the original tangent have total polynomial norm bounded by
\[
 n_r=n_0+2n_1+2n_2+4n_3
\]
(with the absent terms zero), and the nine expanded centered terms are bounded by \(n_c=n_0+6(n_1+n_2)+36n_3\). Each monomial in any term has total exponent at most 55. For any product of approximate floor powers with total exponent \(e\), its value error is at most \(e/W\) by telescoping, so its Euler jet error of order \(j\) is at most \(e^{j+1}/W\). The first proof's coefficient-plus-power error bound in units \(W^2\) is consequently
\[
n\{55(|c_0^*|+55|c_1^*|+3025|c_2^*|+3081)+3081W\},
\]
where \(c_j^*\) are the integer tangent coefficients and \(n=n_r\) or \(n_c\).

Shifted-jet truncation adds at most \(3/W\) per component of each \(C_j\), since there are at most three shifted pieces. Multiplication by any remaining pair factors of degree at most 55 and coefficient norm \(b\) turns this into at most \(3b(1,56,3136)/W\). Sum \(b\) over expanded terms: 3 for one pair, 9 for the full two-pair expression, 49 for the centered expression. Multiplying by the approximate tangent coefficients yields exactly the additional error term in the verifier.

Each rounded linear-form multiplication introduces at most \(1/W\) in each form coordinate. The accumulated remaining-factor norms for the one-pair expression are at most 2, and for the full two-pair expression at most 10. For the centered expression the corresponding sum is at most 62; every remaining product of pair factors has degree at most 24, so its jet component sum is bounded by \(1+24+24^2=601\) times its norm. Thus the implemented conservative allowance \(60\cdot3081\) exceeds \(62\cdot601\). The verifier adds all these error allowances before making a strict signed-integer comparison. The box support is an exact upper bound on the rounded expression for actual split vectors. A failed support test uses the exact list maximum, not a sampled split. Floating arithmetic proposes a pivot in \([0,M-5]\) on the \(1/256\) grid; any such pivot is valid for the endpoint theorem.

Arithmetic ranges: raw norm at most 500, individual shift exponents at most 22, total degree at most 55. Unrounded shifted-polynomial jets have component magnitudes at most \(500\cdot55^2 W<2^{63}\) and rounding contributes only a few units per component. For an endpoint \(z\ge a\), the exact value of the linear tangent on \(z^e\), divided by \(z^e\), is
\[
5+( (1-z)(e-t)+5z)^2+(1-z)^2(e-M-(1-a)^{-2}).
\]
Its magnitude is at most 3086 for \(0\le e\le55,0\le t\le50\); the other two form coordinates on a monomial are bounded by 111 and 1, respectively. All stored form additions in the two-pair runs have product norms at most \(n_1+2n_3\), \(n_2+2n_3\), or \(4n_3\), and the observed \(n_3\le20\) and \(n_1,n_2\le40\) keep these safely within 64 bits, including the conservative rounding allowances. The one-pair form is bounded by \(n_1\le112\) in the listed runs. The first form coordinate bound also includes the small power and rounding error. Narrowing from 128 bits is asserted; all coefficient numerators, dot-product sums, support operations and error terms fit 128 bits by the same bounds (even the coefficient numerator times \(W\) is below \(2^{119}\)). Assertions are not disabled.

Replay from sims/ (Python 3 with NetworkX and NumPy, C++17):

    python3 prepare_rank5_groups_agent46.py
    python3 count_rank5_groups_agent46.py 6 10 19 29 34 21 13 12 27
    g++ -O3 -march=native -std=c++17 rank5_pair_group_agent46.cpp -o pairgroup
    for core in 6 10 19 29 34 21 13 12 27; do
      for range in '3 4' '5 7' '8 11' '12 17' '18 24'; do
        ./pairgroup cores.txt "$core" $range
      done
    done

Use parallel local jobs if desired. All five nonoverlapping shards completed for every core. Other one-pair cores and cores without parallel pairs need separate certificates; no unrestricted minimum is claimed here.
