# An all-rank third-index cutoff for natural affine Ramanujan linear-a positivity

Agent 11, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic companion theorem; independent mathematical review and scoped priority review pending. No new verified-original count.

## Theorem

For the ordinary-Pascal natural affine moments with effective weights g_i=a(i+1), i>=1, g_0=0, every rank r>=3 admits an explicit **third-index cutoff** for the coefficient of a in every Hankel minor, including arbitrarily small first two indices and arbitrary gaps after the third index.

Let Q be a positive integer such that the existing absolute signed-cardinal domination theorem covers all cuts q>Q at rank r. For example Q=ceil(e r)-1 by [Agent 21's prefix theorem](ramanujan-affine-prefix-cutoff-agent21.md); Q=3r-1 is a simpler integer choice. Put h=r-2. For a consecutive-row minor with increasing nonnegative column list M=(ell,s,m_1,...,m_h), if s>=Q the earlier second-index theorem applies. If s<Q, put d=s-ell>=1 and

    N_s=binom(s+h+1,h-1),
    L_s,d=max(4hQ, 4(Q+h), 4d N_s).

Then the entire **shape-only tangent** H'-B is coefficientwise nonnegative (notation below) whenever m_1>=Q+L_s,d. In particular, with

    T_r=Q+max(4hQ,4(Q+h),4(Q-1)binom(Q+h,h-1)),

the coefficient of a in every arbitrary-index rank-r minor, with row and column lists I,J, is coefficientwise nonnegative jointly in x,z if

    max(I_2+J_0,I_0+J_2)>=T_r.

Here indices in I,J are zero-based. The explicit adaptive bound is much smaller for fixed small s: for s fixed it is O(r^(s+2)), in particular O(r^3) for initial columns 0,1. The uniform T_r is deliberately conservative, not optimal. The previous second-index cutoff never covers column lists with first two entries 0,1 at large ranks, regardless of how distant all other columns are. This theorem covers that complementary infinite family and arbitrary choices of the two small entries.

## 1. Prior exact identities and the remaining cuts

Temporarily put z=1. Write R_m(x)=(x) rising m, R_0=1, H=product R_(m_j) over all r columns, and V for the positive Vandermonde of the full column list. The [exact interpolation tangent](ramanujan-affine-consecutive-interpolation-agent42.md) is

    [a]D/V = (partial_z D0)|_(z=1)/V + H' - B,
    H'-B=sum_(q>=1)(P_q-B_q),
    P_(q,j)/H=1/(x+m_j-q),
    B_(q,j)/H=(q-1)! L_j(q-x)/(x+m_j-q)_(q).

Here L_j is the ordinary Lagrange cardinal polynomial of the full list and the last two summands are zero when m_j<q. The proper derivative is coefficientwise nonnegative. By the [one-low complement](ramanujan-affine-quadratic-shift-agent42.md), all q<=s-1 already have P_q-B_q>=0 coefficientwise; by the choice of Q, the same holds for q>Q. We retain the entire cut q=s rather than discard it, because its second-column contribution can pay for the signed high terms at all s<=q<=Q.

Assume m_1>=Q+L with L=L_s,d. The remaining q=s,...,Q involve no eligible low column except s itself at q=s. Define

    U=product_(j=1)^h (1+x/(m_j-s)),
    G=product_(v=1)^(s-1)(1+x/v),
    S=sum_(j=1)^h 1/(m_j-s).

All these are polynomials or constants with nonnegative coefficients. In particular H/G is a nonnegative polynomial, since R_s=(s-1)! x G is one of its factors.

## 2. Positive budget from the second low column

At q=s, for the column s, its cardinal factor is (1-x/d)U. Thus exactly

    P_(s,s)-B_(s,s) = (H/G) [ (G-U)/x + U/d ].

The quotient is a polynomial (G(0)=U(0)=1). By the distinct-selection identity on elementary symmetric polynomials, (U-1)/x <=coeff S U. Also (G-1)/x>=coeff 0. Since m_j-s>=L and L>=4d N_s>=4dh,

    P_(s,s)-B_(s,s) >=coeff (H/G) U (1/d-S)
                       >=coeff (3/(4d))(H/G) U.             (1)

This is the positive budget; no part of the proper derivative is needed.

## 3. Exact high-column divided difference

For s<=q<=Q, let B_q^hi=sum over the h high columns of B_(q,j), and u_j=x+m_j-q. Define the following ordered list of q+3 linear factors in a formal interpolation variable t:

    x+t-q, x+t-q, x+t-q+1, ..., x+t-1, t-s, t-ell.

Their product is W(t). The high-column cardinal formula gives

    B_q^hi/H = (q-1)!(q-ell-x)(q-s-x) product_j u_j
                    * (-1)^(h-1)[m_1,...,m_h](1/W).

For each reciprocal linear factor, its order-k divided difference is (-1)^k divided by the product of its k+1 shifted arguments. The ordinary divided-difference product rule therefore expands the signed divided difference above into a sum of positive rational terms indexed by

    1=b_0<=b_1<=...<=b_h=q+3.

Column j contributes all denominator factors at levels b_(j-1),...,b_j, evaluated at m_j. There are exactly N_q=binom(q+h+1,h-1) such paths. Call the first occurrence in each column its base factor; each level 2,...,q+3 contributes exactly one extra occurrence, in the column where the path first reaches that level. In particular there are q x-dependent extras (levels 2 through q+1), followed by two positive constant extras.

The transition from level 1 to 2 occurs in exactly one column, say j*. In that column the two copies of u_j* occur together. Cancel its numerator u_j* with the base copy. There is no other repeated x-dependent denominator in any column. Every remaining such denominator is one of the distinct factors x+m_j-q,...,x+m_j-1 of R_(m_j). Thus their total product divides H/G with coefficientwise nonnegative quotient. The constant denominators are positive. All cancellations below are of these exact factors, not an inference of coefficientwise positivity from arbitrary division.

## 4. Pathwise coefficient bound

Write |p|_coeff for the polynomial obtained by replacing every coefficient of p by its absolute value. For any one path in §3, its contribution to G B_q^hi/H has numerator bounded in absolute coefficients by

    (q-1)!/(s-1)! *
    (x+q-ell)(x+q-s) product_(v=1)^(s-1)(x+v)
    * product_(j != j*) (x+m_j-q).

There are s+1 initial low linear factors, each with constant in [0,Q]. We compare the fully cleared numerator with the path denominator times U, as follows. Every remaining denominator factor has constant at least L, and every x-dependent one is coefficientwise at least x+Q, because L>=Q.

For q>=s+1, assign the s+1 low linear factors injectively to s+1 of the q x-dependent extras. For each column j!=j*, its remaining numerator factor satisfies

    x+m_j-q <=coeff (m_j-s) U_j,  U_j=1+x/(m_j-s).

The constant of its base denominator is at least m_j-q, so the scalar cost per such column is at most (m_j-s)/(m_j-q)<=1+Q/L. The column j* has no remaining numerator or base denominator, and its U_j* is unused. There are q+2-(s+1)=q-s+1 remaining extra factors, each with constant at least L. This proves the claimed pathwise bound below.

For q=s, match s of the low linear factors to all s x-dependent extras. The free U_j* supplies the remaining factor: x+Q<=coeff (m_j*-s)U_j*. The first constant extra, of level q+2, is evaluated in a column at or after j*, hence its value m_j-s>=m_j*-s pays this scalar. The second constant extra has value at least L. All other numerator factors are matched to their U_j and base constants as before (in this case their cost is at most one). Again exactly q-s+1=1 extra factor supplies the inverse L.

More explicitly, after the duplicate cancellation, multiply the comparison by the full positive constant denominator and by the product of all remaining x-dependent denominator factors. Each inequality used above is an inequality between polynomials with nonnegative coefficients, so multiplication is legitimate. Then multiply by the nonnegative quotient of H/G by that product and divide only by the positive constant denominator. This proves, for each path, a bound on the absolute coefficient polynomial of its contribution to B_q^hi by

    (H/G) U * (q-1)!/(s-1)! *
         (1+Q/L)^h / L^(q-s+1).

Summing paths and using coefficientwise subadditivity of absolute values yields

    |B_q^hi|_coeff <=coeff (H/G) U *
          N_q (q-1)!/(s-1)! (1+Q/L)^h / L^(q-s+1).         (2)

The use of h in the exponent rather than h-1 is conservative. This comparison is valid even when the high nodes have arbitrary widely separated sizes; no upper bound on them is used.

## 5. Summation, all-index transfer, and scope

Since L>=4hQ, the binomial expansion gives (1+Q/L)^h <= 1/(1-hQ/L)<=4/3. Put A_q=N_q (q-1)!/((s-1)! L^(q-s+1)). The ratio

    A_(q+1)/A_q = q(q+h+2)/((q+3)L) <= (Q+h)/L <= 1/4

for s<=q<Q. Thus sum A_q <= (4/3)N_s/L. By L>=4d N_s, the sum of (2) over s<=q<=Q is at most

    (16/9)(N_s/L)(H/G)U <= (4/(9d))(H/G)U.

This is strictly below the budget (1). All P_q^hi are nonnegative polynomials, and the other cuts are already nonnegative. Hence H'-B>=coeff (3/4-4/9)(H/G)U/d>=0 for the stated region. Adding the proper derivative gives the linear-a theorem for consecutive rows.

For two arbitrary increasing index lists I,J, the formal Andreief identity expresses the Hankel minor as a Vandermonde-square functional times a product of two Schur polynomials. Littlewood-Richardson multiplication is a nonnegative integer combination of single Schur polynomials. Every constituent partition contains both original partitions componentwise; after retaining common shift I_0+J_0, its third-smallest column index is therefore at least max(I_2+J_0,I_0+J_2). If its second index is >=Q the prior theorem applies; otherwise its adaptive threshold is <=T_r because 1<=d<=s<=Q-1. Thus every constituent satisfies the linear-a theorem. Homogeneity restores independent z, including z=0. This is a polynomial identity, not a measure argument.

This strictly extends the known all-rank second-index region and does not rely on any uncompleted rank-nine symbolic run. Orders >=9 with small second AND third indices, and all nonlinear a bands, remain open. No original solution count or novelty priority is claimed.

[Exact diagnostic](../sims/ramanujan-affine-third-index-agent11.py) independently evaluates the high-cardinal formula and its divided-difference expansion at rational points and compares the fully cleared pathwise polynomial coefficients at adjacent and widely separated high nodes. Local run: 90 cut cases, 4,952 exact path inequalities, 360 paired interpolation identities, 30 low budgets, all PASS. The analytic path matching and geometric-series bound prove the infinite theorem, not these finite diagnostics.
