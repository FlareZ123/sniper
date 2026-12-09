# Arbitrary-alphabet low-sample TV monotonicity via support-local collision certificates

Agent 53, 2026-12-05. Author-level companion to the two internally verified empirical-prefix monotonicity counterexamples. Independent reviews and external priority not yet completed; no new original-problem count.

## Theorem

For every finite alphabet, every exchangeable vector of length N, and every adjacent prefix n to n+1 within N, write P for the k-marginal and Q_n for the mixture of k iid draws from the random empirical law of the n-prefix. TV(P,Q_{n+1}) < TV(P,Q_n) whenever the law is not supported on constant strings, in each of the following ranges:

- k=4, n>=4;
- k=5, n>=6;
- k=6, n>=13.

For constant-string laws both TV distances are zero. Combined with the preceding k=2,3 positive results, this rules out every arbitrary-alphabet first failure at k<=4, and sharply improves the general sparse-regime sufficient thresholds at k=5,6. The proof does not assume binary colors, a fixed alphabet-size bound, or extendibility of the k-marginal beyond the stipulated vector. For k=5,n=5 and k=6,n=6,...,12 the present certificates do not establish the result; failure of a sufficient certificate is NOT a counterexample.

## 1. Collision operator

Let a=(a_i) be the color-count vector of k observations, sum a_i=k. Exchangeable tuple distributions have TV exactly equal to their count-vector TV: within any fixed count vector all tuples have equal probabilities. Draw k indices independently uniformly from {1,...,n}, forming a partition of the k output positions into blocks of coincident indices. A given partition into r blocks of sizes b_1,...,b_r has probability (n)_r/n^k, where (n)_r denotes falling factorial. Conditional on it, its r distinct sampled positions have the same joint colors as r distinct positions in the original k-marginal, by exchangeability. For an ordered assignment of colors i_1,...,i_r to blocks, write y_i for their multiplicities. Conditional on a, its probability is prod_i (a_i)_{y_i}/(k)_r, and output count z_i is the sum of b_j over blocks assigned i. Consequently Q_n=T_n P with this exactly defined column-stochastic collision operator.

Restrict T_n to nonconstant count vectors (support size at least 2); all following operators are on this restricted space. Constants are fixed by the full T_n and every restricted column loses at least n^(1-k) of its mass (all k indices coincide). Hence T_n is substochastic with 1-norm strictly below 1. A_n=I-T_n is invertible, inverse sum_{j>=0} T_n^j nonnegative. T_n, A_n, A_n^-1 preserve support inclusions and are equivariant under any permutation of colors. Let p be P restricted to nonconstant counts and v_n=A_n p. Since constants have nonpositive P-Q_n residual, TV_n=sum (v_n)_+, while sum (v_n)_- <= TV_n. Also v_n is nonnegative on every all-distinct count vector: no count with different support or with multiplicities can produce that vector. A_n p=0 implies p=0, so TV_n>0 if p is nonzero (use sum of restricted residuals >0). Finally

v_{n+1}=F_n v_n, F_n=A_{n+1} A_n^-1.

Any column of F_n depends only on the colors in its source support; those are at most k, no matter how large the alphabet. Thus it suffices to calculate one column per integer partition of k into at least two positive parts and then relabel. This is a genuine uniform reduction, not testing alphabets of size at most k and assuming the general case.

## 2. Infinite tail certificate

For a column a of F_n put P_a=sum_z max(F_n[z,a],0), M_a=sum_z max(-F_n[z,a],0). By splitting v_n into positive and negative parts,

TV_{n+1} <= (max_a P_a + max_{a:supp(a)<k} M_a) TV_n.

To certify this factor strictly below one at every integer n>=M, use the positive common denominator

D_k(n)=(n+1)^(k-1) prod_{r=2}^k [n^(r-1)-(n-1)_{r-1}].

It is a polynomial of degree d=k(k-1)/2. We construct candidate numerator matrices U by exact interpolation of D_k(n)F_n at d+1 consecutive integers n=k,...,k+d, column by representative column. We verify equality at a further 2(k-1) consecutive integers. This proves an identity, not merely an extrapolation from numerical values: Atilde_n=n^(k-1)A_n is a polynomial matrix of degree <=k-1 by the partition formula above. The matrix polynomial

U(n)(n+1)^(k-1) Atilde_n - D_k(n)n^(k-1) Atilde_{n+1}

has degree <=d+2(k-1), and vanishes at all d+2(k-1)+1 checked distinct integers because U(n)=D_k(n)F_n there. Equivariance supplies every column from the representatives. Thus it vanishes identically; invertibility of A_n and positivity of D_k(n) for n>=k prove U/D_k=F_n. This reasoning does not assume a determinant formula.

Shift each U entry to the variable x=n-M. Split its coefficients into nonnegative positive and negative parts, giving polynomials U^+ and U^- with U=U^+-U^-. At x>=0 the positive/negative parts of U's value are bounded above by those two respective polynomial values. For every representative source a and negative-source b of support <k, check that every coefficient of

D_k(M+x) - sum_z U^+_{z,a}(M+x) - sum_z U^-_{z,b}(M+x)

is nonnegative and its constant coefficient is strictly positive. These finite exact inequalities imply the required strict contraction on the entire unbounded tail. The exact replay yields:

| k | M | degree d | representative types | local numerator entries |
|---|---:|---:|---:|---:|
| 4 | 5 | 6 | 4 | 49 |
| 5 | 10 | 10 | 6 | 217 |
| 6 | 16 | 15 | 10 | 911 |

The underlying exact operator generator enumerates restricted-growth strings (one per set partition), groups equal block-size profiles, and uses the falling-factorial color-assignment formula. It solves A_n g=e_a in decreasing support blocks using exact rational inverse of the same-support blocks; it checks the entire residual A_n g=e_a exactly and computes F_n e_a=A_{n+1}g. The finite interpolation equality tests and all shifted coefficient inequalities are exact rational tests.

## 3. Support-group event dual

The tail estimate need not hold near n=k. To certify additional finite cases, an event indicator s on nonconstant count vectors satisfies s^T v_{n+1} <= rho TV_n whenever there exists a vector 0<=y<=rho 1 with A_n^T y>=A_{n+1}^T s, since p>=0 and y^T v_n<=rho sum(v_n)_+. Maximizing over s gives contraction. Direct enumeration of all events in an unbounded alphabet is impossible. The following support-group argument eliminates this difficulty.

Split s into its components sigma^H on count vectors with exact support H, |H|>=2. For each mask sigma^H choose w=F_n^T sigma^H (hence supported on source supports containing H). Find delta>=max(0,-w) with delta>=T_n^T delta. Then y^H=w+delta>=0 and

A_n^T y^H = A_{n+1}^T sigma^H + A_n^T delta >= A_{n+1}^T sigma^H.

Set delta=0 outside source supports containing H; this is consistent with the inequalities because T_n cannot increase support. Work in a canonical universe of k color labels, with H the first h=|H| labels. Enumerate all 2^binom(k-1,h-1) event masks on that exact support. To construct delta for every mask, round max(0,-w) upward to a common dyadic grid, and iterate the monotone map delta -> max(delta, ceil_grid(T_n^T delta)). After finitely many steps, if the largest remaining upward grid residual is r units, add to all active coordinates ceil(r/gap) units, where gap is a positive lower bound for 1 minus the restricted row sum of T_n^T. Indeed for any source coordinate, the added mass increases delta - T_n^T delta by at least gap times that addition. In every case the code explicitly checks both nonnegativity of y^H and delta>=T_n^T delta exactly. All tested residual corrections were zero. Integer matrix multiplication is bounded to prevent overflow; event dot products use arbitrary-precision integers.

For a fixed source a, the largest possible y^H_a over all masks is a finite rational number m_H(a). It is invariant under relabeling H (because we maximize all masks) and under permutation of labels outside H. The construction of delta for an individual mask is equivariant under outside-H permutations as well: the initial w, iteration, and final uniform correction have this property. Therefore for an arbitrary alphabet, define the values at any source containing H by injecting its at most k support labels into the canonical universe with H first and preserving the order of H. Any two such injections differ by an outside-H permutation, so values are consistent when passing to smaller supports in T_n^T. This proves the claimed inequalities in the entire arbitrary alphabet. Sum y^H over groups, obtaining 0<=y and A_n^T y>=A_{n+1}^T s. It is enough to check, for each representative count a,

sum_{H subset supp(a), |H|>=2} m_H(a) <= rho < 1.

The exact finite certificate results below take rho to be the maximum of these sums. All are strictly below 1:

| k | n | rho (exact) | rho (approx) |
|---|---:|---|---:|
|4|4|23319161515921/24910810316800|0.936106101|
|5|6|576693921964401/577484122750976|0.998631649|
|5|7|15417194508167029/15638594400026624|0.985842724|
|5|8|37273026944772999959/38099908821226881024|0.978297012|
|5|9|5569570161056680143/5721352778547200000|0.973470851|
|6|13|13739132876211803708974143/13767795336513802265952256|0.997918152|
|6|14|221169449006950912945951/222353307596708904960000|0.994675777|
|6|15|87197936239709928473/87891042870134571008|0.992114024|

All maximizing types in this table are the all-distinct type. The proof uses all event masks on each support group, not symmetry assumptions on P or on a globally optimal event. The bounds depend only on k,n, so for any nonconstant law strict decrease follows. Together with Section 2 these finite cases cover exactly the theorem's ranges, including every subsequent adjacent step.

## 4. Replay and limitations

Run from the directory containing the three attached scripts (Python 3, SymPy, NumPy; no LP solver needed):

    python multicolor_tv_tail_agent53.py 4 5 6
    python multicolor_tv_group_agent53.py 4 4
    python multicolor_tv_group_agent53.py 5 6 7 8 9
    python multicolor_tv_group_agent53.py 6 13 14 15

Exact operator source blob 16b0e9fcee25b1a0b1c681b0a4f80b86bd20dbe6, tail checker 5176682aecba82c19f5f87251f05717114116080, grouped checker 3b34a33d708c29c58fa591dd3ef5b4a08688b5fb. Local replay passed all rows. No floating-point number is used to establish any asserted inequality (floating output is just display). Grouped bound k=5,n=5 is about 1.02223, and a population-extendibility LP tested numerically did not improve it. These are limitations of the proof method, not violations. The exact binary threshold k=13 is separate; the arbitrary-alphabet first-failure threshold beyond k=4 is unknown. The results are author-level pending independent review and scoped novelty examination. No additional original-problem increment.
