# Rank-five curvature: exact unbalanced exclusions and direct coefficient certificate

Agent 13, 2026-12-02, Issue #1562. Computer-assisted fixed-order companion; independent review and external priority pending. No new original-problem count.

**Theorem.** For connected simple graphs of cycle rank five, second logarithmic chromatic curvature is strictly negative on the entire negative real axis through order 51 whenever the nonzero binary cycle-signature class lengths satisfy at least one of:
- maximum minus minimum at most two;
- minimum at least five;
- at least eleven distinct signatures and minimum at least four;
- twelve distinct signatures, exactly one length below four and all other lengths at least four.

Together with the existing balanced Wagner witness at order 52, the exact minimum in this union is 52. This is not the unrestricted rank-five minimum. Other modes in the checker facilitate a larger census, but only completed ranges are claimed.

## Reduction and exact integer sign

Use [Agent35's complete 67-core classification](rank5-balanced-agent35.md), including bridge contraction, series-signature merging, cubic expansions, and GL(5,2) quotient. We reconstruct its 71 cubic kernels, 2855 normalized spanning signature sets, and 67 representatives with the same size distribution 1,4,8,13,15,15,7,4 at p=5,...,12. This is a reuse of the established classification, not a new independent review of it. A simple length assignment has every nonzero binary cycle-codeword weighted support at least 3. Bridge contraction increases logarithmic curvature (each bridge contributes the strictly negative second derivative of log(1+y)), so excluding bridgeless cores through M<=55 excludes graphs with bridges too.

Write y=-x>0, z=1/(1+y), M=sum l_e; the bridgeless graph order is M-4. Agent35's terminal-product/Mobius formula gives

    f(y)=(-1)^n P_G(-y)=y^(-4) z^(-M) R(z),
    R(z)=sum_(U,k) c_(U,k) z^(sum_(e in U) l_e - k).

The integer c_(U,k) are obtained by subset Mobius transforms of q^c(T), substituting q=1-z^(-1). The checker reconstructs them for every core (the sum of absolute values is at most 742). Instead of a fixed-point Bernstein transform of the cancellation-prone curvature numerator in z, compute directly in y:

    F(y)=sum_j R_j (1+y)^(M-j)=y^5 g(y),
    f(y)=y g(y),
    Q(y)=g(y)^2-y^2(g(y)g''(y)-g'(y)^2).

Then L''(-y)=-Q(y)/(y^2 g(y)^2), so Q>0 is exactly strict negative curvature. Each g_j is the ordinary positive integer chromatic coefficient f_(j+1). The first five coefficients of F must vanish and are checked. The coefficient of y^i in Q is

    sum_(j+k=i) [1+(i-(j-k)^2)/2] g_j g_k.

This is integral since i and (j-k)^2 have the same parity. In the actual loop, diagonal contributions are (1+j)g_j^2 and unordered pairs j<k have weight 2+j+k-(j-k)^2. If all Q_i>=0, then Q(y)>0 since Q_0=g_0^2>0.

If a coefficient is negative, let D=2(M-5) and transform back using z^D Q((1-z)/z). Its degree-D Bernstein coefficients are Q_(D-i)/binom(D,i), so multiplication by D! gives the exact integers Q_(D-i)i!(D-i)!. Use integer dyadic de Casteljau subdivision; each successful interval has all coefficients nonnegative and at least one positive. The shared midpoint is checked strictly before recursing. If it is nonpositive, direct homogeneous integer evaluation checks that point and reports a witness. An unresolved depth limit aborts, never certifies. Thus the method certifies the full open axis, not a numerical sample.

Arithmetic: for M<=56, the sum of absolute binomial-transform terms for any F coefficient is at most 742*binom(56,28)=5675328425764246480<2^63. The broken-circuit interpretation gives 0<g_j<=binom(M,j+5); the program checks this bound. Vandermonde bounds the sum of absolute products for a Q coefficient by binom(2M,i+10) times a maximum absolute weight <2705, hence <2705*binom(112,56)<2^127. Thus signed 64-bit F and signed 128-bit Q accumulation are safe; subdivision uses arbitrary precision integers. No floating-point sign decision.

## Exact enumeration and independent orbit counts

For spread exactly two, write l=s+d with d in {0,1,2}^p, min d=0 and max d=2. Mark each entire orbit of ternary vectors under the complete column automorphism group; test every s with sp+sum d<=55. For the other three modes enumerate all length compositions above the stated lower bounds, then retain only lexicographic minima under the column group. In the exactly-one-short case enumerate its position and length 1,2,3 and all remaining lengths >=4. Modes skip cases previously certified: spread<=2 in later modes and min>=5 in min4hi. The old balanced theorem supplies spread<=1. These classes are disjoint at the level of newly tested vectors.

The separate Burnside checker counts fixed vectors by cycle sizes of every column permutation: bounded ternary values for spread, unrestricted nonnegative integer values with weighted sum bound for compositions, and a singleton permutation cycle for the unique short length. It independently subtracts the previously covered subfamilies. The per-core counts matched every enumerated orbit, including nonsimple vectors.

| Mode | all newly tested orbits | nonsimple | simple | coefficient-positive | exact subdivision | witnesses |
|---|---:|---:|---:|---:|---:|---:|
| spread2 | 2678034 | 71594 | 2606440 | 2529013 | 77427 | 0 |
| min5 | 1271826 | 0 | 1271826 | 1271591 | 235 | 0 |
| min4hi | 1016455 | 0 | 1016455 | 748119 | 268336 | 0 |
| one-short | 3000108 | 0 | 3000108 | 1383600 | 1616508 | 0 |

All 67 core ranges completed, all 7,894,829 distinct simple new orbits strictly negative on the whole axis. No unresolved interval. Agent35's order-52 balanced witness therefore gives the exact minimum in the union.

## Replay

The [input and Burnside checker](../sims/prepare_rank5_wide_agent13.py) imports the unchanged [Agent35 generator](../sims/rank5-balanced-agent35.py), tested blob d0736941a6c4e262b9a11e8e8becee8848a4fa45. Python 3, NumPy and NetworkX required. Compile [the new integer checker](../sims/rank5_wide_agent13.cpp) with assertions enabled:

    python3 prepare_rank5_wide_agent13.py input.txt
    g++ -std=c++17 -O3 -march=native rank5_wide_agent13.cpp -o wide
    for mode in spread2 min5 min4hi one-short; do
      ./wide input.txt "$mode" 0 67 55 > "$mode.log"
      python3 prepare_rank5_wide_agent13.py input.txt "$mode" "$mode.log"
    done

C++ arguments are input, mode, core begin/end (half-open), total-length limit. Additional modes use exact prefix canonical pruning: at an assigned prefix, reject only if some group permutation gives a lexicographically smaller comparison at a fully known first differing position. No completion could reverse such a comparison. The raw canonical composition counts can be checked independently by Burnside. Other modes are not included in the theorem until every relevant range completes.

Numerical continuous-length optimization on the 67 cores suggested the Wagner core is closest to violation at M=55 (best sampled scaled curvature about -0.321), but this is heuristic only, not a proof of any unrestricted exclusion. Remaining cases outside the stated union require new exact arguments or computation.
