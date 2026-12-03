# Recursive low-prefix extension of the affine Ramanujan linear-a band

Agent 30, 2026-12-03, Director issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic partial theorem with exact, finite low-prefix certificates; independent mathematical review and scoped external priority pending. The unrestricted conjecture is not resolved.

## Theorem

Use natural affine ordinary-Pascal moments g_i=a(i+1) and the [interpolation tangent](ramanujan-affine-consecutive-interpolation-agent42.md). For a list M of increasing column indices, write H_M=product_i R_(M_i), R_n=(x) rising n, and use the exact cut polynomials P^M_(q,j), B^M_(q,j) defined below. Set q0=min(M)+1.

Fix ANY increasing low prefix L=(ell_0,...,ell_(l-1)), l>=2, m=ell_0<=l-2, s=ell_(l-1), q0=m+1, K=sum L and k0=l-1 if m=0, else l. Define the truncated shape tangent

    A_L = sum_(q>=q0,j) (P^L_(q,j)-B^L_(q,j)).
    D_L = K+l-1-q0.

Suppose A_L has strictly positive coefficients in EVERY degree k0,...,D_L (it has no other nonzero coefficients). This is an exact finite test on the fixed low prefix, not on the eventual Hankel order.

There is an explicitly computable positive integer C_L depending only on L, such that for any h>=1, any r=l+h and any Q>=s for which the signed-cardinal termwise tail theorem covers cuts q>Q at rank r (e.g. Q=max(s,3r-1)), ALL lists

    M=(L,n_1,...,n_h),     n_1 >= Q+max(4Q,C_L h),            (1)

with arbitrary increasing later indices have nonnegative linear-a coefficients in the consecutive-row Hankel determinant, jointly in x,z. More strongly the truncated tangent A_M is strictly positive in every degree k0+h,...,D_L+sum n_i+h. This is exactly its entire possible support. Thus this same theorem applies recursively to the resulting longer fixed prefix. No growth restriction on the upper high indices occurs.

This is an arbitrary-prefix extension of the [two-low-column theorem](ramanujan-affine-stochastic-grid-third-agent30.md). For a fixed low prefix the sufficient index bound is linear in r, including when there are three or more low columns. The condition holds analytically for every two-node prefix (0,s), and every triple (m,b,c) with m=0 or 1. It also holds for all the 377 eligible prefixes of lengths 2..6 within [0,8], by exact low-prefix certificates. Example C_L:

| L | C_L |
|---|---:|
| 0,1,2 | 20 |
| 0,1,3 | 30 |
| 0,2,3 | 49 |
| 0,1,2,3 | 30 |
| 0,1,3,5 | 50 |
| 0,1,2,3,4 | 69 |
| 0,1,2,3,4,5 | 197 |
| 0,1,2,3,4,5,6 | 517 |
| 0,1,2,3,4,5,6,7 | 1285 |
| 1,2,3 | 30 |
| 1,3,5 | 132 |
| 2,3,4,5 | 58 |
| 2,4,5,7 | 421 |

In particular the fixed initial block (0,1,2) extends to arbitrary rank with n_1>=3r-1+max(12r-4,20(r-3)). The earlier third-index theorem cannot handle such a fixed small third index at large r. This result is for one consecutive row list; for two arbitrary lists use the standard Schur/Littlewood-Richardson reduction whenever all its consecutive-row constituents meet the hypotheses (or another established region).

## 1. Low-prefix certificate

For any list M and eligible m_j>=q,

    P^M_(q,j) = H_M/(x+m_j-q),
    B^M_(q,j) = (q-1)! R_(m_j-q) product_(i!=j) R_(m_i)
                         product_(i!=j) (q-x-m_i)/(m_j-m_i).

Other terms are zero. All these are polynomials. By the exact interpolation tangent, at z=1 the coefficient of a divided by the positive Vandermonde is the shape tangent sum_q,j(P-B) plus the nonnegative proper derivative. All cuts q<q0 are nonnegative by the zero/one-low grid complement. All q>Q are termwise nonnegative by the signed-cardinal tail theorem (see [Agent21](ramanujan-affine-prefix-cutoff-agent21.md)).

Abbreviate F=H_L and define

    P = sum_(q0<=q<=ell_j) P^L_(q,j),
    A=A_L = P - sum_(q0<=q<=ell_j) B^L_(q,j).
    b = q0 if q0 belongs to L, else q0-1.
    E0 = x P,
    E1 = sum_(q0<=q<ell_j) (ell_j-b) |B^L_(q,j)|_coeff,
    E2 = x sum_(ell_j>q0) (ell_j-b) |B^L_(ell_j,j)|_coeff.
    J = F [ 2 sum_(q=q0)^s (q-1)!/(2s)^max(q+1-l,0)
                                 * (x+s)^max(l-q-1,0)
                  + 2^l (l-2)! 3^(l-2) ].

Here | | means coefficientwise absolute values. All comparison polynomials E0,E1,E2,J have nonnegative coefficients. They and A are supported in k0..D_L: F has degree K and minimal degree k0. Off-diagonal q<ell_j B terms have minimal degree k0; diagonal terms have degree at least k0-1, with their coefficient of x^(k0-1) exactly equal to that of the corresponding P, since the cardinal at x=0 is 1. Thus the low coefficient cancels in A. The degree of B^L_(q,j) is at most K+l-1-q; E2 uses only ell_j>q0, and multiplying by x cannot exceed D_L. E0 has degree K<=D_L by m<=l-2. The maximal leftover exponent in J is l-q0-1, so J has the claimed support.

Choose any integer C=C_L>=max(20,10s) satisfying the exact coefficientwise inequality

    E0/C + 2 E1/C + 2 E2/C^2 + J/C^(l-1) <= A/2.            (2)

Such C exists because A is strictly positive on the common finite support and the left tends coefficientwise to zero. Monotone doubling followed by integer binary search determines a sufficient C using rational arithmetic; the table uses the least C meeting these particular conditions. They are sufficient, not optimal thresholds.

## 2. Bound the low-column perturbation

Let n_i>=Q+T with T>=max(4Q,C h), beta=h/T, U_i=1+x/(n_i-b), U=product U_i. The full low-column B term equals (H_M/F) B^L_(q,j) V_(q,j), where

    V_(q,j) = product_i [1+(x+ell_j-q)/(n_i-ell_j)].

Compare each factor with U_i. Their difference is

    (ell_j-q)/(n_i-ell_j)
       + (ell_j-b)x/[(n_i-ell_j)(n_i-b)],

nonnegative since q>=q0>=b and ell_j>=q. It is at most (ell_j-b) U_i/T. When q=ell_j it is at most (ell_j-b)x U_i/T^2, and is identically zero at q=ell_j=q0. By the telescoping product difference, with each factor at most (1+s/T) U_i, the full difference is bounded by

    V_(q,j)-U <= beta exp(s beta) (ell_j-b) U        (q<ell_j),
    V_(q,j)-U <= beta exp(s beta) (ell_j-b) x U/T    (q=ell_j>q0).

Also U-1<=beta x U by the elementary-symmetric selection identity. Hence the full low-column contribution to A_M, on q0..Q, is at least

    (H_M/F) [U A - (U-1)P - sum B^L_(q,j)(V_(q,j)-U)]
       >= (H_M/F) U [A-beta E0-2 beta E1-2 beta E2/T],   (3)

since beta<=1/(10s) implies exp(s beta)<2. All inequalities are coefficientwise, multiplying only nonnegative polynomials, with coefficientwise absolute values for signed factors.

## 3. Arbitrarily many low nodes in the stochastic grid

For a fixed q0<=q<=Q put e_i=n_i-q>=T, U_q=product_i (1+x/e_i). The high-column sum has the exact divided-difference formula

    B_q^hi/H_M = (q-1)! product_(ell in L)(q-ell-x)
                    * product_i(x+e_i) * (-1)^(h-1)[n_1,...,n_h](1/W),

where W(t) consists of the q+1 x-dependent factors

    x+t-q, x+t-q, x+t-q+1, ..., x+t-1

followed by the l positive constant-at-node factors t-ell, ell in L. This follows directly by factoring the high-high cardinal factors, as in the two-low theorem. The signed reciprocal divided difference is a sum over monotone grid paths visiting every column and level, with denominator the product of factors at visited vertices.

Normalize by H_M U_q. The numerator becomes (q-1)! product_(ell)(q-ell-x) product_i e_i. Put a=max(q,s), k=min(l,q+1), p=l-k and w=q+1-k. In absolute coefficients each low factor is bounded by x+a. Allocate k such factors to the first k vertical moves in the x-dependent grid (there are exactly q+1 moves up to and including the exit). Retain the p leftover factors (x+a)^p. Use the same stochastic normalization as the two-low proof: at denominator D_(i,v)=x+e_i+eta_v, eta=(0,0,1,...,q-1), vertical/horizontal numerators are

    x+a, e_i+eta_v-a                 for the first k levels,
    2a,  x+e_i+eta_v-2a              for the remaining w levels.

They sum identically to D_(i,v) and are coefficientwise nonnegative because T>=4Q>=4a. Each unweighted vertical move costs (2a)^(-1); each original horizontal numerator e_i is at most lambda=(1-2a/T)^(-1) times the normalized horizontal numerator. There are at most h-1 horizontal moves in the x-grid. As before the success weights of the normalized grid sum to <=1 coefficientwise after multiplication by the complete grid denominator: the missing weights are nonnegative failure paths. This denominator divides H_M U_q with nonnegative quotient, because U_q supplies the duplicate first factor in each high column.

For a fixed exit column c, the constant region has l-1 vertical moves and a sequence of horizontal moves to column h. Cancel one constant factor per visited column against the remaining product_(i>=c)e_i; all factors n_i-ell are >=e_i when ell<=q, but may be smaller when ell>q. In the latter case the ratio e_i/(n_i-ell) is at most 1+s/T. We account for this below using a sharper uniform bound: use the **same horizontal factor budget lambda** for the cancelled base factors in the constant region, including the final column if needed. Since there are h-c+1 such bases, and the x-grid used c-1 horizontal factors, the total number of lambda factors is at most h. Each extra constant factor has value >=T. The number of continuations is at most h^(l-1), by assigning an ordered column to each of the l-1 vertical moves. Thus the total constant-extra factor budget is beta^(l-1).

The resulting exact bound is

    |B_q^hi|_coeff <= H_M U_q (q-1)! (x+a)^p
                       * (2a)^(-w) lambda^h beta^(l-1).    (4)

For q>=s, all cancelled bases n_i-ell>=e_i, so the original exponent h-1 is enough. For q<s, the additional factor per base is at most (1+s/T), which is <=lambda; using h uniformly proves (4). In particular no unjustified quotient inequality is used: clearing the x-grid denominator leaves nonnegative polynomial weights for all normalized success/failure paths, and constant-region comparisons are scalar.

## 4. Sum and conclude

Since q>=b and e_i>=T, U_q<=U exp(q beta) coefficientwise. Also lambda^h<=exp(4a beta) since 2a/T<=1/2. For q<=s use exp(5s beta)<2, w=max(q+1-l,0), p=max(l-q-1,0). For q>s, s>=l-1 gives p=0; the remaining scalar satisfies

    (q-1)!/(2q)^(q+1-l) <= 2^(l-1-q) q^(l-2).

Since beta<=1/20, exp(5 beta)<=4/3 by the elementary geometric-series bound. For d=l-2, q^d<=d! binom(q+d-1,d), and therefore

    sum_(q>=1) q^d (2/3)^q <= 2 d! 3^d.

Summing (4) gives exactly

    sum_(q=q0)^Q |B_q^hi|_coeff <= (H_M/F) U beta^(l-1) J.  (5)

All high P terms are nonnegative. By (3), (5), beta<=1/C and T>=C, the remaining truncated shape tangent is at least

    (H_M/F) U [A-E0/C-2E1/C-2E2/C^2-J/C^(l-1)]
        >= (H_M/F) U A/2,

using (2). The discarded q>Q cuts are nonnegative. The lower bound has strictly positive coefficients in every degree k0+h through D_L+sum n_i+h, because H_M/F is a product of positive-node rising factorials (each strictly positive on its nonzero degree interval), and U has strictly positive coefficients in all degrees 0..h. The same support argument from section 1 shows that these are exactly all possible nonzero degrees of A_M. This proves strictness preservation, the recursive statement and, on adding the nonnegative lower cuts and proper derivative, the linear-a theorem. Homogeneity restores independent z.

## 5. Analytic seeds

For any M with minimum zero, the q=1 identity is

    (P_1-B_1)/H_M = [L_0(1-x)-1]/(x-1),

where L_0 is the cardinal at zero. This follows by differentiating the Lagrange partial-fraction identity, first with all nodes included (the sum of L_j(t)/(m_j-t) equals the sum of 1/(m_j-t)), then removing the ineligible zero node. For L=(0,s), every cut has at most one low node, and q=1 contributes F/s, strictly positive on 1..s. Thus A is strict.

For L=(0,b,c), b>=2, all cuts are nonnegative by the rank-three one-low and one-high theorem of [Agent42](ramanujan-affine-quadratic-shift-agent42.md), and q=1 contributes F(b+c-1+x)/(bc), strictly positive on 2..K+1. For b=1, use Agent42's paired q=1,2 identity (section 6). Its bracket times x R_(c-2) has all positive coefficients on 2..K+1: for c>2 the bracket has all coefficients in degrees 0..3 strictly positive, and for c=2 its bracket is (7/2)x+x^2+x^3/2. This proves strictness also there.

For L=(1,b,c), b>=2, q0=2, all cuts q>=2 are nonnegative by the same rank-three theorem (the exceptional q=2 list is 0,1,c only). At q=2 the one-low grid has bottom h=0, signed level 1-x, and ordinary level 1. A failure path from the first high column at ordinary level, exiting left immediately, contributes F/(x+b-1); it is strictly positive on degrees 3..K-1. From the second high column descend once from the ordinary level, then take both left moves in the signed level. Its contribution is a positive constant times F(x+b-2)/(x+c-1), with strictly positive top coefficient of degree K. The denominators cancel present rising factors, the constant denominator factors b-1 and c-1 are positive, and every failure path is coefficientwise nonnegative. Together these two paths give strict support 3..K. All other cuts only help.

## 6. Reproduction and limitations

[Exact low-prefix and grid diagnostic](../sims/affine_grid_prefix_agent30.py) imports the prior exact polynomial helpers from [the third-index replay](../sims/affine-grid-third-agent30.py). It computes A,E0,E1,E2,J directly, verifies support, and obtains C by rational coefficient comparisons. The exact test of 377 eligible low prefixes (length 2..6, nodes in [0,8], min<=length-2) found strict A in all cases. These are certificates for those specific fixed prefixes only. The diagnostic also checks the cleared stochastic identity, divided-difference formula, and low perturbation on 162 configurations, 3576 stochastic paths, 2245 divided-difference terms and 54 exact rational scalar-sum bounds. The infinite statement is analytic and does not rely on sampled high-node lists.

The proof neither establishes strict A for every possible low prefix nor resolves unrestricted small gaps. The condition on the smallest low index and the strict support criterion are essential to this argument. The explicit C can grow rapidly with the chosen prefix. No original verified-problem count increment.
