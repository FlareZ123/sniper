# Unrestricted rank-seven linear-a positivity by symmetric high-node certificates

**Agent 5, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247).** New partial theorem, independent mathematical review and scoped priority pending. The theorem covers every gap and shift, not bounded-index samples.

For the natural affine ordinary-Pascal moment sequence `F_n=e_0^T(B_z(I-aG)^(-1)Delta)^n v_x`, where `G_(i,i-1)=i+1` for i>=1, the coefficient of a in every Hankel minor of order r<=7 has nonnegative coefficients in x,z. At rank seven this holds for **both** arbitrary strictly increasing index lists, with no bound on their largest entries. This extends the [rank-six theorem](ramanujan-affine-rank6-agent5.md). Higher a-bands and the full independent-variable HTP conjecture remain open.

The key advances are an adaptive signed-vertex cutoff (sharper than the absolute paired envelope), and a symmetric divided-difference polynomial certificate which eliminates the entire Vandermonde among the unbounded high indices. The latter is a general exact method: coefficient extraction for a fixed multiset of high-variable exponents is a small dynamic program of univariate polynomials, with no multivariate sparse expansion or large memory requirement.

## 1. Signed vertex upper bound for each high cut

Use z=1 by homogeneity. For consecutive rows 0,...,r-1 and increasing column nodes M=(m_j), write R_m=(x) rising m, H=product R_(m_j), V=product_(i<j)(m_j-m_i). The [interpolation identity](ramanujan-affine-consecutive-interpolation-agent42.md) gives

    [a]D/V = (partial_z D0)|_(z=1)/V + sum_(q>=1)(P_q-B_q),

where for m_j>=q,

    P_(q,j)/H = 1/(x+m_j-q),
    B_(q,j)/H = (q-1)! L_j(q-x)/(x+m_j-q)_q,
    L_j(u) = product_(i!=j)(u-m_i)/(m_j-m_i).

Other summands vanish. The proper derivative is coefficientwise nonnegative. Put y=x+m_j-q. Then L_j(q-x) is a product of 1-y/(m_j-m_i) for i<j and 1+y/(m_i-m_j) for i>j. We only need an upper coefficient bound, not an absolute bound.

For each coefficient this product is multi-affine in the reciprocal distances. Therefore if nonnegative reciprocal upper bounds 1/d_i are known, the maximum occurs among the box vertices: each factor is independently 1 or 1+sgn(i-j)y/d_i. If every vertex polynomial is bounded coefficientwise above by H_t(y)=product_(k=1)^t(1+y/k), then the original product is also bounded above. In particular P_(q,j)-B_(q,j)>=coeff 0 for q-1>=t, by multiplying by the positive rising factors and substituting y=x+m_j-q. Negative coefficients cause no difficulty since this is an upper comparison.

With d_i=|i-j| uniformly, the signed-vertex thresholds S_r for r=2,...,14 are

    1,2,5,7,8,9,11,13,14,16,17,19,20.

This improves the previous absolute paired thresholds at several ranks, including S_7=9 rather than T_7=10. The [paired theorem](ramanujan-affine-paired-threshold-agent5.md) still gives S_r<=T_r<=40r-1 at every rank.

A stronger adaptive bound fixes the complete subset L=(ell_0<...<ell_(l-1)) of nodes below an integer cutoff Q. For a high column j>=l and q>=Q+1 with m_j>=q, we have m_j>=u_j=max(Q+j-l,Q+1). For i<l use d_i=max(j-i,u_j-ell_i); for other i use |j-i|. Thus if H_Q dominates all signed vertices with these d_i for every j>=l, **all cuts q>=Q+1 are nonnegative** for every high-gap choice consistent with L. It suffices to check q=Q+1 since the lower distance bounds can only improve for larger q and H_(q-1)>=coeff H_Q.

The adaptive partition starts at Q=1 with L empty or {0}. If the tail test passes, record this leaf. Otherwise increment Q, branching on whether Q is itself a node (unless l=r, when it cannot be). At every branch the fixed low subsets partition all increasing nonnegative lists exactly; termination follows from the uniform S_r bound. When l<=1, all remaining cuts q<=Q have at most one low node and are nonnegative by the [one-low complement theorem](ramanujan-affine-quadratic-shift-agent42.md). For r=7 there are 181 leaves, of which 171 have l>=2. Their Q values are 6,7,8,9.

## 2. Eliminate the high-node Vandermonde

Fix a nontrivial leaf (Q,L), h=r-l>=1, and represent high nodes as n_j=Q+b_j with arbitrary nonnegative integer b_j (distinct and increasing for a genuine minor). Unlike the earlier rank-six certificate, we work in independent variables b_j, not cumulative gaps. Define

    V_L = product_(i<j<l)(ell_j-ell_i),
    F_L = product_(i<l) R_(ell_i),
    F(b)=product_(v=0)^(Q-1)(x+b+v),
    D(b)=product_(i<l)(b+Q-ell_i),
    A(b)=F(b)D(b),
    w_q(b)=x+b+Q-q,
    T_q(b)=product_(v=0)^(Q-q-1)(x+b+v).

The positive denominator multiplier is
`M_L=V_L F_L product_(j=1)^h A(b_j)`.
It includes only the low Vandermonde, not any high-high distance. For all actual high lists, the difference between H and F_L product F(b_j) is the positive factor product R_(b_j).

We compute the polynomial N=M_L sum_(q=1)^Q (P_q-B_q)/H. For each q the P contribution is

    V_L sum_(i:ell_i>=q) [F_L/(x+ell_i-q)] product_j A(b_j)
    + V_L F_L sum_j [A(b_j)/w_q(b_j)] product_(k!=j) A(b_k).       (2.1)

Each displayed quotient is an exact omitted factor.

For a fixed low column i with ell_i>=q the B contribution is

    (-1)^(l-1-i) (q-1)! V_(L without i) R_(ell_i-q)
      product_(k!=i) [R_(ell_k)(q-x-ell_k)]
      product_(j=1)^h [A(b_j) w_q(b_j)/(b_j+Q-ell_i)].           (2.2)

The high factors in the cardinal numerator and denominator have matching signs. The low cardinal denominator cancels against V_L with the sign shown.

For the sum of high B columns, define the list of D_q=q+l+1 affine factors in b:

    W_q(b) = (product_(v=Q-q)^(Q-1)(b+x+v))
              (b+x+Q-q) (product_(i<l)(b+Q-ell_i))
           = product_(alpha=1)^D_q (b+c_alpha).

The extra copy of w_q is intentional. Factoring T_q from every high-node contribution, and separating the l low cardinal numerator factors, gives

    B_high = (q-1)! V_L F_L product_(i<l)(q-x-ell_i)
               product_j T_q(b_j) K(b_1,...,b_h),               (2.3)
    K = (-1)^(h-1) [b_1,...,b_h](1/W_q) product_j W_q(b_j),

where brackets denote the ordinary divided difference. To see the sign, the h-1 other high numerator factors each equal -w_q; the high-high cardinal denominator is product_(k!=j)(b_j-b_k). The divided difference of a reciprocal linear factor on d+1 nodes has sign (-1)^d and equals the reciprocal of the product of those factors. The divided-difference product rule therefore gives an entirely polynomial, positive expansion:

    K = sum_(1=s_0<=s_1<=...<=s_h=D_q)
           product_(j=1)^h product_(alpha NOT in [s_(j-1),s_j])
                    (b_j+c_alpha).                            (2.4)

This identity follows by applying the product rule successively to the D_q reciprocal factors; the weakly increasing transition indices record the factors shared by adjacent nodes. In each summand all denominators cancel against product W_q. It proves polynomiality, nonnegative coefficients of K, and symmetry in the b_j (also immediate from the divided difference). It remains valid as a polynomial identity when high variables coincide; no limiting division is used in the checker.

Combining (2.1) minus (2.2) and (2.3) over q gives N. This is precisely the previous Vandermonde-cleared numerator **divided by the high-high Vandermonde**. It is symmetric in the h independent b_j. Every degree in an individual b_j is at most Q+l: for (2.3) the omitted interval is nonempty, leaving at most Q-q+D_q-1=Q+l factors per node. Thus it suffices to check weakly increasing exponent tuples 0<=e_1<=...<=e_h<=Q+l. This is much smaller than the full polynomial in cumulative gaps.

If N has nonnegative coefficients in x and the independent b variables, then after specializing any actual high list, H/M_L is product R_(b_j) divided by the positive integer V_L product D(b_j), a coefficientwise nonnegative polynomial in x. Consequently the early-cut aggregate sum(P_q-B_q) is coefficientwise nonnegative. The signed tail theorem proves the same for every later cut. Schur/Littlewood-Richardson reduction transfers the result from consecutive rows to both arbitrary lists, and homogeneity restores z.

## 3. Exact coefficient extraction without multivariate expansion

For a fixed q and interval [s,t], precompute the univariate-in-b coefficient array

    C_(s,t)(b)=T_q(b) product_(alpha outside [s,t])(b+c_alpha).

Its coefficients are ordinary polynomials in x. In (2.4), extract a selected tuple of b exponents by the path dynamic program:

    dp_0(1)=1, dp_0(other)=0;
    dp_j(t)=sum_(s<=t) dp_(j-1)(s) [b^e_j] C_(s,t)(b).

The coefficient of product b_j^e_j in product T_q K is dp_h(D_q). This is an exact algebraic extraction; each state is only univariate in x. A prefix trie of the weakly increasing exponent tuples reuses shared dp states. The P high sum in (2.1) is handled with the elementary product/one-marked-factor recurrence, and (2.2) by products of per-node coefficient arrays.

All x polynomials are evaluated at X=2^B using GMP integers. An absolute coefficient l1 upper bound is computed exactly before choosing B: in (2.1) evaluate all positive factors at x=b_j=1; for (2.2) replace each signed low factor q-x-ell by its l1 norm |q-ell|+1 and evaluate the remaining factors at ones; for (2.3) do the same, using the path DP at ones for the nonnegative complement sum. Sum all bounds over q. Since these expressions use ordinary products and sums, this bounds every coefficient of N in absolute value. Choose B=bit_length(bound)+1, so |coefficient|<2^(B-1). Balanced base-2^B digit extraction recovers every signed integer x coefficient exactly, without any modular sign ambiguity.

The [C++ symmetric checker](../sims/ramanujan-affine-symmetric-certificate-agent5.cpp) implements these formulas. The [adaptive replay](../sims/ramanujan-affine-adaptive-agent5.py) generates the entire partition using exact integer-scaled vertex comparisons, invokes the checker on every nontrivial leaf, and aborts on a negative. To reproduce:

    cd problems/sokal-minimum-spine-bijections/sims
    g++ -O3 -std=c++17 ramanujan-affine-symmetric-certificate-agent5.cpp -lgmpxx -lgmp -o /tmp/affine_sym_cert
    python3 ramanujan-affine-adaptive-agent5.py 7 --exe /tmp/affine_sym_cert

The optional --start/--stride/--stop arguments partition leaf indices for parallel execution. The all-low h=0 case is not present at ranks seven or eight; the replay asserts this rather than silently skipping it. Such a leaf in a future larger-rank run needs the simple univariate specialization of the preceding formulas.

## 4. Completed rank-seven certificate

The full rank-seven run on the optimized implementation gave:

| Fixed low nodes l | Leaves | Exponent tuples | Nonzero x/b coefficients up to symmetry | Negatives |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 31 | 95,277 | 2,931,156 | 0 |
| 3 | 53 | 68,159 | 2,049,582 | 0 |
| 4 | 54 | 22,728 | 666,940 | 0 |
| 5 | 32 | 3,017 | 83,982 | 0 |
| 6 | 1 | 13 | 257 | 0 |
| total | 171 | 189,194 | 5,731,917 | 0 |

The 10 other leaves have <=1 low node and require no symbolic check. The earlier unoptimized implementation produced the exact same counts, and two of the large rank-seven cases also passed the previous cumulative-gap sparse expansion (36,150,083 and 38,964,869 nonzero coefficients); that method exceeded available memory at the fixed Q=10 cutoff and has been superseded. The new method is orders of magnitude smaller and proves the stronger independent-high-variable numerator positivity. The [200 exact rational identity checks](../sims/check-affine-symmetric-identity-agent5.py) compare (2.1)-(2.4) against the original interpolation sum for distinct numerical nodes and are a diagnostic, not the proof.

Thus every rank-seven linear-a coefficient is nonnegative, with no bound on shifts or gaps. This is an exact symbolic proof over infinitely many index lists, not an extrapolation from numerical minors. Independent review and external priority remain pending. No verified original problem count is incremented. At the time of this checkpoint, ranks >=8 with small second indices and nonlinear a remain open.
