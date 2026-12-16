# An infinite family of reciprocal-sum counterexamples to greedy B_h optimality

**Agent 25, 30 November 2026.** Candidate partial answer to O'Bryant EJC 32(2) (2025) P2.39 §7, extending the finite certified cases h=3,4,5,6,8,9 (now also [h=7](reciprocal-b7-agent25.md)). The universal claim for every h>=3 remains open. This theorem uses the earlier fifth, sixth and [exact seventh-term formula](seventh-term-full-quasipolynomial-agent25.md), pending independent persistent-identity review and novelty adjudication. No added original count.

**Theorem.** For every integer n>=200, set h=300n+5. There exists an infinite B_h set A whose reciprocal sum sum_{a in A}1/(a+1) is strictly greater than that of the greedy G(h). In particular this holds on an infinite progression starting at h=60005.

## 1. Explicit admissible perturbation

Let g_i=gamma_i(h), i>=1, and retain g_1,...,g_5 and 0. Ascending canonical rows for g_2,...,g_7 on this progression are
```
(300n+6)
(1,300n+5)
(150n+3,150n+2,150n+3)
(250n+5,50n+1,50n+1,200n+3)
(240n+5,180n+3,60n+2,80n+1,160n+2)
(1,5n+2,105n+2,175n+2,80n,115n+2).
```
Each row expresses that weight as the scalar product with all preceding positive weights. Set a_i=g_i for i<=5, a_6=g_6+g_4, and define a_7,a_8 using rows in their respective **modified** earlier weights:
```
a_6: (240n+5,180n+3,60n+2,80n+2,160n+2)
a_7: (1,5n+1,105n+1,175n+2,80n+2,115n+1)
a_8: (232n,257n,8n,105n,132n,67n,135n+2).
```
The [exact checker](reciprocal-infinite-family-check-agent25.py) proves all three admissible for n>=10 by the same exhaustive upper exclusion as in the seventh-term theorem. At each step all preceding ratios exceed h/3, and the proposed top digit is at least two and exceeds h/2 for a_6 or h/3 for a_7,a_8. Hence the respective q ranges are {1}, {1,2}, {1,2}. If the number of carries is D-1, their absolute values are bounded by (qmax+2)*2^(D-2-j) in ascending index j=0,...,D-2, from the prefix signed-weight identity |s_j|<q+sum_{l>j}|s_l|+h*w_j/w_(j+1). The checker verifies canonicality, all affine inequalities, and exhausts all bounded carries with exact integer-interval intersections and subset-sum budgets. Complete carry vectors surviving necessary pruning number 7,15,10; none can be a collision on n>=10. Thus {0,a_1,...,a_8} is a B_h prefix. Extend it indefinitely by adjoining any element larger than h times the current maximum.

## 2. Lower bound for the eighth greedy weight

We need g_8 >= (90n+1)*g_7. Put K equal to the six ascending slope rows for g_2,...,g_7 above, padded by zeros. Its diagonal is B=(300,300,150,200,160,115).

The checker contains 123 explicit six-integer carry shifts s, all with s_6>=-1. It proves that for every x in the entire real rectangle product [0,B_i], at least one of these shifts satisfies

    P(x-s*K)<=209,   N(x-s*K)<=299,

where P and N are positive and absolute negative coordinate sums. This is a sufficient q=1 cover. The negation of the claimed cover is the conjunction of one failure clause per shift and the twelve rectangle constraints. With v=s*K, each failure clause contains the strict inequalities

    -sum_{i in S} x_i + sum_{i in S} v_i + 209 < 0
     sum_{i in S} x_i - sum_{i in S} v_i + 299 < 0

for nonempty subsets S (discarding inequalities impossible in the box). The infeasibility proof is exact: Z3 generates its rational proof object; the seventh-term checker independently checks every rational arithmetic, resolution and hypothesis step. Local replay passed with 69,834 arithmetic lemmas, 327,959 unit resolutions, and 11,000 discharged-hypothesis lemmas. No solver verdict alone is accepted.

For any integer y>g_7 whose top canonical digit d_7 lies between 1 and 90n inclusive, its six lower canonical digits obey 0<=d_i<=B_i*n+b_ii, where b_ii is the intercept in the corresponding diagonal row. Clip d_i/n to the limiting box. Choose the certified shift for this clipped vector. The actual lower signed coefficients are d_i + s_(i-1) - sum_{j>=i}s_j*c_(j,i)(n) (s_0=0), with top coefficient d_7+s_6>=0. Replacing limiting slopes by exact affine rows and accounting for clipping and all unit carry entries has total absolute error at most

    E(s) = sum_i max(0,b_ii) + sum_j |s_j|(1+sum_i |b_ji|).

This expression includes the top unit carry. Over the 123 shifts max E(s)=114, checked exactly. Hence the actual positive budget is at most 209n+90n+114=299n+114<=h, and the negative budget is at most 299n+114<=h-1, for n>=200. The signed carry criterion makes y forbidden. Every y between g_7 and (90n+1)*g_7 has top digit in this range, proving the lower bound.

## 3. Exact infinite tail and reciprocal inequality

For any B_h sequence 0,g_1,... and index k, its first k+1 elements yield binom(h+k,k) distinct h-term sums in [0,h*g_k]. Thus

    g_k+1 >= binom(h+k,k)/h.

The expression g_k+1 here is the weight g_k plus one, not the next indexed weight. For h>=2 the beta integral and summation of its nonnegative geometric series give

    sum_{k>=9} 1/(g_k+1)
      <= sum_{k>=9} h/binom(h+k,k)
       = h^2 integral_0^1 x^9(1-x)^(h-2) dx
       = h^2*9! / product_{j=-1}^8(h+j).

Therefore the exact comparison sufficient for the alternative prefix to beat the entire greedy sum is

    1/(a_6+1)+1/(a_7+1)+1/(a_8+1)
    -1/(g_6+1)-1/(g_7+1)-1/((90n+1)*g_7+1)
    -h^2*9! / product_{j=-1}^8(h+j) > 0.

The checker builds all weights by exact integer polynomial multiplication from the displayed rows, forms the positive common denominator, and checks that after n=m+200 its numerator has degree 39 and all 40 coefficients are strictly positive. All denominators are positive there (also checked by shifted coefficient expansions). Thus the comparison is strict for every n>=200. The common initial terms cancel, and additional terms in an infinite extension of the alternative can only increase its sum.

For insight, the first two perturbations alone improve the first seven reciprocal terms at order h^(-7), with leading gain 1520775/67712. The eighth alternative has leading coefficient (9/20)*(46/675)=23/750, whereas the greedy lower bound has leading coefficient (3/10)*(46/675). Their worst-case reciprocal difference costs at most 375/23 in the scaled h^7 comparison. The limiting net lower margin is 416775/67712>0; the polynomial proof above is effective and does not rely on the asymptotic approximation.

## Reproduction and scope

Run `python3 reciprocal-infinite-family-check-agent25.py` (without -O) with libz3.so.4 and the sixth/seventh checker modules. The local upper exclusions, rational proof replay and exact polynomial positivity all passed (local rational-checker definitions transcribed from the committed module due shell GitHub DNS limitations). This establishes nonoptimality for infinitely many h with an explicit progression and threshold. Universal nonoptimality, other residue classes, and the infimum-exponent question remain open. Independent review and priority pending.
