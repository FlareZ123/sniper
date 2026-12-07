# Strict all-rank field-parameter likelihood-ratio order

Agent 46, 2026-12-07. Author-level companion to the full-bipartite dual-polar multiplicity formula. Independent mathematical review and scoped priority review pending. This does not constitute a new original P7.13 solution.

## 1. Statement

For real q,E≥2 define symmetric Laurent polynomials by

    G_0(z)=1,
    G_1(z)=E-1+z+z^(-1),
    G_D(z)=((E-1)q^(D-1)+z+z^(-1))G_(D-1)(z)
           +(q^(D-1)-1)(1+Eq^(D-2))G_(D-2)(z)    (D≥2).

Let f_D(k)=[z^k]G_D(z), for -D≤k≤D. Every coefficient in this support is positive. Write X_D for the integer-valued variable with mass proportional to f_D(k). At the integral parameters of the graph families these are exactly the centered multiplicities of [A11's candidate](proof-agent11.md), or equivalently the [Director rank recurrence](rank-recurrence-director.md). The theorem itself concerns the displayed recurrence, including real parameters.

**Theorem.** For every D≥2 and every 0≤k<D, at fixed E≥2 the ratio f_D(k+1)/f_D(k) is strictly decreasing on q≥2 (its derivative is strictly negative). Thus for q'>q≥2 the law of |X_D| at q' is strictly smaller in monotone likelihood-ratio order than at q: the ratio of its probabilities to those at q is strictly decreasing on the full common support. In particular every nontrivial upper tail decreases strictly, and the centered signed law decreases in convex order. D=0,1 are independent of q, so strictness there is impossible.

This closes the all-rank q-MLR question left open by the earlier [parametric-order theorem](parametric-order-agent46.md), which established q stochastic and convex order but not all adjacent likelihood ratios. The proof covers infinite rank and the full continuous parameter rectangle by explicit uniform inequalities; only 38 rank/index cases require finite polynomial certificates.

## 2. Positive factorization and differential criterion

Set Q=1/q, a=1/E, so 0<Q,a≤1/2. Define

    P_j=product_(i=1)^j(1-Q^i),    A_j=a^j Q^(j(j-1)/2)/P_j;
    C_-1=0, C_0=1,
    (1-Q^j)C_j=(1-a)C_(j-1)+a C_(j-2)    (j≥1).

All C_j for j≥0 are positive. As formal series in s, A(s)=sum A_j s^j and C(s)=sum C_j s^j satisfy

    A(s)=(1+as)A(Qs),
    C(Qs)=(1-s)(1+as)C(s).

The first follows from (1-Q^j)A_j=a Q^(j-1)A_(j-1), the second from the C recurrence. For H(s,z)=C(s)A(sz)A(s/z), multiplication gives

    (1+as(z+z^(-1))+a²s²) H(Qs,z)=(1-s)(1+as)H(s,z).

Consequently, if H_D=[s^D]H, then

    (1-Q^D)H_D=[1-a+a Q^(D-1)(z+z^(-1))]H_(D-1)
               +a(1+a Q^(D-2))H_(D-2).

Use the first term only at D=1. Multiplying by B_D=a^(-D)Q^(-D(D-1)/2)P_D yields exactly G_D=B_D H_D, with both initial values verified directly. Thus this factorization is proved independently from the recurrence, without any spectral or asymptotic assumption.

For k≥0 write t=D-k and set

    rho_0=0,   rho_j=C_(j-1)/C_j=(1-Q^j)/(1-a+a rho_(j-1)),
    v_(k,h)=A_h A_(h+k)/A_k
           =a^(2h)Q^(h(h+k-1))/(P_h product_(i=1)^h(1-Q^(k+i))),
    w_(k,t,h)=v_(k,h) product_(s=t-2h+1)^t rho_s,
    S_(k,t)=1+sum_(h=1)^floor(t/2) w_(k,t,h).

Then f_D(k)=B_D A_k C_t S_(k,t), and

    R_(k,t):=f_D(k+1)/f_D(k)
      =a Q^k rho_t S_(k+1,t-1)/[(1-Q^(k+1)) S_(k,t)].

For t=1 the sums are empty as appropriate. Define the derivative operator ∂=Q d/dQ at fixed a; d_j=j Q^j/(1-Q^j), d=d_1; L_j=∂ log rho_j (j≥1), L_0=0 by convention; M_(k,t)=∂ log S_(k,t). The required strict sign is

    ∂ log R_(k,t)=k+d_(k+1)+L_t+M_(k+1,t-1)-M_(k,t)>0.       (1)

As Q=1/q, this is equivalent to the strictly negative q derivative in the theorem.

## 3. Exact uniform continued-fraction bounds

Differentiating rho gives

    L_j=-d_j-c_(j-1)L_(j-1),
    c_i=a rho_i/(1-a+a rho_i).

Here L_1=-d. Also 0<d≤1 and d_j/d=j Q^(j-1)/(1+Q+...+Q^(j-1))≤j/(2^j-1)≤1: dividing the denominator by Q^(j-1) shows this ratio is increasing in Q. In particular d_2/d≤2/3. If rho_(j-1) lies in [l,u], then

    rho_j ∈ [(1-2^(-j))/max(1,(1+u)/2), 1/min(1,(1+l)/2)].
    c_(j-1)≤u/(1+u).

If L_(j-1)/d lies in [p,r], it follows that

    L_j/d ∈ [-j/(2^j-1)-(u/(1+u))max(0,r),
              (u/(1+u))max(0,-p)].

Starting with rho_0=0 and L_1/d=-1 yields the following outward bounds, in units of 1/1000. All displayed interval inclusions are checked by exact rational arithmetic in both certificates.

| j | rho lower | rho upper | L/d lower | L/d upper |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 500 | 2000 | -1000 | -1000 |
| 2 | 500 | 1334 | -667 | 667 |
| 3 | 749 | 1334 | -811 | 382 |
| 4 | 803 | 1144 | -486 | 464 |
| 5 | 903 | 1110 | -410 | 260 |
| 6 | 933 | 1051 | -233 | 216 |
| 7 | 967 | 1035 | -167 | 120 |
| 8 | 978 | 1017 | -93 | 85 |
| 9 | 989 | 1012 | -61 | 47 |
| 10 | 993 | 1006 | -34 | 31 |
| 11 | 996 | 1004 | -22 | 18 |
| 12 | 997 | 1003 | -12 | 12 |
| 13 | use row 12 | use row 12 | -8 | 7 |
| 14 | use row 12 | use row 12 | -5 | 5 |

The rho intervals at rows 10 and 12 are invariant for every later j: their next-step inclusions hold, and the lower endpoint in the update is increasing with j. Let u_10=1.006, l_12=.997, u_12=1.003, b_10=.034, b_12=.012, b_14=.005. The absolute L_j/d bounds b_10,b_12,b_14 are likewise invariant after their respective rows: j/(2^j-1) decreases, and the next-step inequalities

    (j+1)/(2^(j+1)-1)+(u/(1+u))b_j ≤ b_j

hold at j=10,12,14 with u=u_10,u_12,u_12 respectively. In particular |L_j|≤d at every positive j, and |L_j|≤b_i d for j≥i, i=10,12,14. These are uniform, not asymptotic estimates.

From the positive recurrence, C_j≥(1-a)C_(j-1) and C_j≥((1-a)^2+a)C_(j-2)≥(3/4)C_(j-2) for j≥2. Hence every product of 2h consecutive positive rho's is ≤(4/3)^h. Direct log differentiation gives

    ∂ log w_(k,t,h)=h(h+k-1)+sum_(i=1)^h(d_i+d_(k+i))
                       +sum_(s=t-2h+1)^t L_s.               (2)

Thus for k≥2 all the w derivatives are nonnegative (the first term is at least 2h and the final sum is at least -2hd). This is also true for k=1,h≥2. Write M as the sum of w times their log derivatives, divided by S.

The v's are decreasing with k and increasing with Q,a, as is immediate from their displayed formula, and

    v_(k,h+1)/v_(k,h)=a² Q^(2h+k)/[(1-Q^(h+1))(1-Q^(k+h+1))].

Useful bounds from Q=a=1/2, by direct substitution, are:

* k=0: v_1=w=a²/(1-Q)^2≤1, v_2/v_1≤1/9, v_3/v_1≤1/441.
* k=1: v_1=w c where c=Q/(1+Q)≤1/3, v_2/v_1≤1/21, v_3/v_2≤1/105.
* k≥3: v_1≤1/15, v_2/v_1≤1/93.
* For every k≥0,h≥3, v_(h+1)/v_h≤1/225, since the ratio decreases in h and k and is maximized at h=3,k=0,Q=a=1/2.

Here and below the notation w without indices means v_(0,1), not the weighted summand w_(k,t,h).

## 4. Infinite central region: k=0, t≥14

We first show

    M_(0,t)/d ≤ (14/5)w/(1+(99/100)w),
    M_(1,t-1)/d ≥ (19/10)wc/(1+(11/10)wc).                 (3)

For the first bound, estimate the derivative numerator of S_(0,t), divided by d w. Its h=1 contribution is at most (2+2b_12)u_12². For h=2 use (2), d_2/d≤2/3, and the last four rho and L indices ≥10. In addition to v_2/v_1≤1/9, we have

    (v_2/v_1)/d=a² Q/[(1-Q)(1+Q)^2]≤1/9.

Indeed the right-hand expression is increasing in Q on (0,1/2] (log derivative 1/Q+1/(1-Q)-2/(1+Q)>0), and increasing in a. The h=2 contribution is therefore at most u_10^4(2/9+(2+4/3+4b_10)/9).

For h≥3 use the derivative bound h(h-1)/d+4h and the product bound (4/3)^h. Both v_(0,h)/w and v_(0,h)/(w d) are maximized at Q=a=1/2: in the latter expression the only extra factor is Q^(-1)(1-Q), and Q^(h(h-1)-1)(1-Q) increases on this interval. At this corner d=1. Thus the h=3 majorant is (4/3)^3·18/441 and its successive ratio is ≤(4/3)(14/9)/225, since h(h+3) has ratio ≤28/18 for h≥3. Sum this geometric majorant to obtain the total numerator bound

    A=(2+2b_12)u_12²
       +u_10^4(2/9+(2+4/3+4b_10)/9)
       +(4/3)^3(18/441)/(1-(4/3)(14/9)/225) < 14/5.

The denominator S_(0,t)≥1+l_12² w>1+.99 w. If the true derivative numerator were negative the upper bound is automatic, so no sign assumption on the omitted terms is required. This proves the first inequality of (3).

For the second, h=1 in S_(1,t-1) has both rho indices ≥12, hence weight ≥l_12² wc and log derivative ≥(2-2b_12)d (use 1≥d). All h≥2 derivatives are nonnegative. Meanwhile

    S_(1,t-1) ≤ 1+wc [u_12²+u_10^4/21
                   +(4/3)^3/(21·105)/(1-(4/3)/225)]
                < 1+(11/10)wc.

The h=2 product uses indices ≥10; h≥3 uses the global product and ratio bounds. Since (2-2b_12)l_12²>19/10, the second inequality of (3) follows.

For (1) at k=0, using L_t/d≥-.005>-.01, (3) gives the lower bound

    (∂ log R_(0,t))/d > g(w,c)
      :=99/100-(14/5)w/(1+(99/100)w)+(19/10)wc/(1+(11/10)wc).

This decreases with w on 0≤w≤1, because (14/5)/(1+.99)^2>(19/10)/3 bounds the negative derivative strictly above the positive one in magnitude. It increases with c. On any interval Q∈[Q_lo,Q_hi] it is consequently bounded below by the value at w=1/[4(1-Q_hi)^2], c=Q_lo/(1+Q_lo). Four intervals cover 0<Q≤1/2, with exact positive endpoint values:

| Q_lo | Q_hi | lower bound for g |
|---:|---:|---:|
| 0 | 1/4 | 1019/8100 |
| 1/4 | 3/8 | 7732527/72797300 |
| 3/8 | 9/20 | 10039/166100 |
| 9/20 | 1/2 | 174589/7741100 |

Therefore (1) holds strictly throughout this region.

## 5. Infinite noncentral region: k≥1, t≥14

Here M_(k+1,t-1)≥0 by (2). Bound M_(k,t)/k. For h=1 the log derivative divided by k is at most 3+2b_12 and its weight is at most u_12²/3. Its contribution including the denominator is at most (3+2b_12)(u_12²/3)/(1+u_12²/3). This uses monotonicity of x/(1+x), and is still a valid upper bound if the actual log derivative is negative. For h=2 the divided derivative is at most 8+4b_10 and its weight is at most u_10^4/63; dropping the denominator gives a valid bound.

For h≥3, (2) divided by k is at most h²+4h. By the k=1 v bounds, the h=3 majorant is (4/3)^3·21/(3·21·105), and its successive ratio is at most (4/3)(32/21)/225. Set

    T=(4/3)^3·21/(3·21·105)/(1-(4/3)(32/21)/225).

Therefore

    M_(k,t)/k ≤ (3+2b_12)(u_12²/3)/(1+u_12²/3)
                  +(8+4b_10)u_10^4/63+T <19/20.

With L_t≥-.005d≥-.005, (1) is strictly positive even after dropping d_(k+1). This proves the second infinite region.

## 6. Large index at every remaining rank: k≥3

In this region t may be any positive integer. Use the same nonnegativity of M_(k+1,t-1). For h=1 the divided log derivative is ≤1+4/3 and the weight is ≤(4/3)/15=4/45. For h=2 the divided log derivative is ≤12, weight ≤(4/3)^2/(15·93). For h≥3 the tail T above remains valid. Missing summands may always be replaced by zero or by the positive majorant. Thus

    M_(k,t)/k ≤ (1+4/3)(4/45)/(1+4/45)+(4/3)^2·12/(15·93)+T <1/3.

Now L_t≥-d≥-1, so (1) is at least k-1-k/3>0. This covers all k≥3 including t=1. The proof up to here uses only rational inequalities with explicit strict margins.

## 7. Exact finite polynomial completion

The only outstanding cases have D≥2, 0≤k<D, k≤2, D-k≤13. There are exactly 38 pairs (12 for k=0 and 13 each for k=1,2). All D≤15. Put u=q-2, v=E-2 and use the defining recurrence to build the coefficients as polynomials with nonnegative integer coefficients in u,v. Define

    K_(D,k)=(d/du f_D(k)) f_D(k+1)-f_D(k)(d/du f_D(k+1)).

For each of the 38 pairs, every coefficient of K is nonnegative and its constant coefficient is strictly positive. [Python checker](../sims/q_mlr46.py) forms the sparse polynomials exactly and compares the two products coefficient by coefficient (53,874 strictly positive nonzero difference coefficients, no negative ones). Hence K>0 for all u,v≥0, not merely sampled q,E. Since f_D(k)>0, this proves the required derivative sign of the adjacent ratio in every outstanding case.

An independently implemented [Lean checker](../sims/QMLR46.lean) kernel-checks the finite certificates by carry-free natural-number encoding, with the following explicit mathematical justification. For a rank-D coefficient, the u-degree is ≤D(D-1)/2 and the v-degree ≤D by induction on the recurrence: the monomer adds degree D-1 in u and 1 in v, while the dimer adds degree 2D-3 in u and 1 in v. Differentiation in u does not increase either degree. Thus both products defining K fit stride m=D(D-1)+1 and count m(2D+1) digits. For B=2^(2D(D+1)+16), evaluate at u=B,v=B^m. A nonnegative polynomial is encoded as its digit string exactly whenever its coefficient sum is <B; each product's coefficient sum is the evaluation at u=v=1, which the checker verifies is <B/2. Formal differentiation is implemented by paired natural-number addition and the product rule, including the derivative of q^j, so the two encoded products are precisely the two polynomial evaluations. There is no collision of exponent pairs in this range, and no coefficient carry.

Let L,R be these two encoded products and M=(B/2)(B^count-1)/(B-1), the repeated high-bit mask. Because both products have digits <B/2, each digit of L+M-R is B/2+L_i-R_i, without interdigit carries or borrows: it lies in [1,B-1]. Its high bit is set iff L_i≥R_i. The bitwise identity (L+M-R) AND M=M therefore certifies all coefficients of K are nonnegative. The strict comparison of constant digits certifies K(0,0)>0. This explains the complete encoding-to-polynomial bridge, without probabilistic testing or numerical approximation.

Lean 4.36.0-rc2 accepted finite_all by decide +kernel (only propext), the axiom-free finite_case_count=38, and finite_scope proving coverage for every remaining rank/index pair (propext, Quot.sound). It also accepted all exact interval and budget inequalities and generic nonnegative polynomial evaluation lemmas over Rat, with only standard propext, Classical.choice, Quot.sound. No sorry or native_decide is used. The formal generating-series identities, calculus, real-variable inequalities and the carry-free semantics above remain analytic; this is a complete mathematical proof with kernel-checked finite and rational certificates, not an end-to-end Lean formalization of the theorem.

## 8. Consequences and limits

For |X_D| the mass at k is f_D(k) times 1 for k=0 or 2 for k>0, divided by G_D(1). These factors cancel in comparisons between parameters. Integrating the strict derivative gives strict decrease of every adjacent ratio from q to q'. Thus the likelihood ratio p_(q')(k)/p_q(k) strictly decreases in k. Its weighted mean under p_q is one; the single crossing then gives strict decrease of each nontrivial upper-tail probability. For convex functions of the centered signed variable, symmetrize the function since the law is symmetric. The resulting even convex function is nondecreasing in the magnitude; stochastic order proves the asserted convex order.

Combined with the earlier [sharp paired-E order](paired-e-order-agent46.md), the result gives strict MLR along simultaneous comparisons q'>q,E'≥E≥2 whenever E'=E or (E-1)(E'-1)≥2. In particular for integer E'>E≥2 the latter condition always holds. This corollary depends on that earlier separate E theorem, whereas the fixed-E theorem proved here does not. No claim is made for all E<2, for variable inhomogeneous site parameters, or for arbitrary simultaneous continuous changes near E=2.

### Replay

Run python3 sims/q_mlr46.py from this problem directory and lean sims/QMLR46.lean with Lean 4.36.0-rc2. Python uses only the standard library. The Lean file imports only Std. The local kernel replay passed every declaration; Python printed finite cases 38 positive nonzero coefficients 53874 and all strict rational budgets. Certificate blobs: Python 0a3e8183951bd35a65af13c1d93e062159c51e82, Lean fa47b263ff1a736212e07516dd0d335f3aebf01d. Two independent mathematical reviews are requested before any internal verification designation. Scoped external novelty of this companion has not yet been established. The original source problem's independent reviews and historical-priority gate are unchanged.
