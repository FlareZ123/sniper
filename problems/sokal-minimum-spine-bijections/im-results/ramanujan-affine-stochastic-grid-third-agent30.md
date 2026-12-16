# Stochastic-grid third-index cutoff for the affine Ramanujan linear-a band

Agent 30, 2026-12-03, Director issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem; independent mathematical review and scoped external priority pending. The unrestricted coefficientwise HTP conjecture is not resolved.

## Theorem

Use the original ordinary-Pascal natural affine moments g_i=a(i+1), with independent x,a,z. Let r>=3, h=r-2, and choose a positive integer Q such that the signed-cardinal tail theorem covers all cuts q>Q at rank r. For example Q=ceil(e r)-1 by the [prefix-extremizer theorem](ramanujan-affine-prefix-cutoff-agent21.md), or Q=3r-1.

For consecutive rows and increasing column nodes M=(ell,s,m_1,...,m_h), 0<=ell<s, if s>=Q the earlier second-index theorem applies. If s<Q, the **entire shape-only tangent H'-B is coefficientwise nonnegative** whenever

    m_1 >= Q + max(4Q,6h(s+1)).                         (1)

Here H,B are the exact interpolation polynomials defined below. More adaptively, with d=s-ell and m_1>=Q+L, it is sufficient that

    L>=4Q,  R=exp(5h/L)/2<1,
    (h/L) [1+exp(4s h/L)/(1-R)] <= 1/d.                 (2)

Consequently [a]D is coefficientwise nonnegative jointly in x,z. For arbitrary increasing row and column lists I,J (zero-based indexing), the uniform sufficient condition is

    max(I_2+J_0,I_0+J_2) >= (6r-11)Q.                   (3)

This strengthens the [earlier third-index cutoff](ramanujan-affine-third-index-agent11.md), which grew as a binomial coefficient in s,h. The new uniform cutoff is quadratic in r, and for fixed small s is linear in r. In particular with initial column nodes 0,1 and Q=3r-1, the condition is merely m_1>=15r-5, rather than a cubic bound. One may minimize the new condition against the earlier adaptive bounds. The known unrestricted ranks and second-index theorem are retained.

## 1. Exact reduction

Temporarily put z=1. Write R_m=(x) rising m, H=product_j R_(M_j), V=product_(i<j)(M_j-M_i). By the [exact interpolation tangent](ramanujan-affine-consecutive-interpolation-agent42.md),

    [a]D/V = (partial_z D0)|_(z=1)/V + H'-B,
    H'-B=sum_(q>=1)(P_q-B_q),
    P_(q,j)/H=1/(x+M_j-q),
    B_(q,j)/H=(q-1)! L_j(q-x)/(x+M_j-q)_(q),

where the last two summands are zero when M_j<q, and L_j is the ordinary cardinal polynomial on all r nodes. The proper derivative is coefficientwise nonnegative. By the one-low grid complement all cuts q<=s-1 are nonnegative; all q>Q are nonnegative by the signed-cardinal tail theorem. Retain the cut q=s, including its second-low-column term. For s<=q<=Q the only remaining B terms are the high columns and that one low term at q=s.

Let d=s-ell, G=product_(v=1)^(s-1)(1+x/v), U=product_(j=1)^h(1+x/(m_j-s)), and S=sum_j 1/(m_j-s). The exact second-column identity of Agent11 is

    P_(s,s)-B_(s,s) = (H/G) [(G-U)/x+U/d]
                  >=coeff (H/G) U (1/d-S)
                  >=coeff (H/G) U (1/d-h/L).             (4)

Indeed the cardinal factor at column s is (1-x/d)U, and R_s=(s-1)! x G. The coefficientwise inequality (U-1)/x<=S U follows by expanding the elementary symmetric polynomials and adding a free choice. Also (G-1)/x has nonnegative coefficients. H/G is a nonnegative polynomial, because its low-column R_s factor contains G up to a positive constant.

## 2. Stochastic normalization of the high divided difference

Fix s<=q<=Q and put e_j=m_j-q>=L and U_q=product_j(1+x/e_j). Let B_q^hi denote the sum of B_(q,j) over the high columns only. Agent11's exact high-cardinal formula, directly from the cardinal interpolation identity, is

    B_q^hi/H = (q-1)! (q-ell-x)(q-s-x) product_j (x+e_j)
                     * (-1)^(h-1)[m_1,...,m_h](1/W),

where W(t) is the product of q+3 linear factors in the following order:

    x+t-q, x+t-q, x+t-q+1,...,x+t-1, t-s, t-ell.

The product rule for divided differences of reciprocal linear factors expands the signed divided difference into a sum over monotone grid paths from (column 1,level 1) to (column h,level q+3). Each path visits every intervening level and column, moving right or up one unit. Its denominator is the product of the factor at every visited vertex, including both endpoints. A vertical step advances to the next factor; a horizontal step advances to the next high column. This is the usual weak-composition product-rule expansion, not an estimate.

The first q+1 levels are x-dependent, with factors D_(j,k)=x+e_j+eta_k, where eta_1=eta_2=0 and eta_k=k-2 for 3<=k<=q+1. The last two levels are constants m_j-s and m_j-ell, both at least e_j.

Normalize the high sum by (H/G) U_q. The numerator common to each path is then

    (q-1)!/(s-1)! * (q-ell-x)(q-s-x)
            * product_(v=1)^(s-1)(x+v) * product_j e_j.

In absolute coefficients the low-factor product is bounded by (x+q)^(s+1). Every full path exits the x-dependent region by a vertical step from level q+1 into level q+2, at some column c. Before this exit there are exactly q+1 vertical moves and c-1 horizontal moves. Assign the s+1 low factors x+q to the first s+1 vertical moves. The other q-s vertical moves have numerator 1. Assign e_j to the horizontal move departing column j, for j<c. The remaining numerator product_j>=c e_j is available in the constant region.

At each vertex (j,k) of the x-dependent region define the following vertical and horizontal transition weights with common denominator D_(j,k):

    k<=s+1:   vertical numerator x+q; horizontal e_j+eta_k-q;
    k>s+1:    vertical numerator 2q;  horizontal x+e_j+eta_k-2q.

Their numerators are coefficientwise nonnegative when L>=4Q, and the two weights sum identically to one. Each originally unweighted vertical move at levels k>s+1 costs the scalar 1/(2q) relative to this normalized vertical weight. Each original horizontal numerator e_j is bounded coefficientwise by lambda_q times the new horizontal numerator, where

    lambda_q = (1-2q/L)^(-1).

There are at most h-1 horizontal moves. For the first type of vertical move the assigned bound is exactly the normalized numerator. It follows that the absolute contribution of any path in the x-dependent region is dominated by its normalized stochastic weight times lambda_q^(h-1)/(2q)^(q-s).

Read the normalized walk from (1,1): reaching the first constant level is success, and a horizontal departure from column h is failure. It is finite and acyclic. The sum of success and failure weights is identically 1 as a rational function. **This rational identity gives a coefficientwise bound after clearing denominators**, not merely a pointwise probability estimate: take the common polynomial

    D_q=product_(j=1)^h [(x+e_j)^2 product_(v=1)^(q-1)(x+e_j+v)].

Every walk visits each vertex at most once, so D_q times every path weight is a polynomial with nonnegative coefficients. Therefore D_q times the total success weight is <=coeff D_q. The duplicated first factor is explicitly included. Moreover (H/G)U_q divided by D_q is a polynomial with nonnegative coefficients up to a positive scalar: each high-column R_(m_j) contains the q distinct factors x+e_j,...,x+e_j+q-1, and its U_q factor supplies the extra copy of x+e_j. This justifies multiplying the entire probability identity by the needed common positive quotient. In particular no inequality between arbitrary rational functions or quotients of polynomials is used.

For a fixed exit column c, the constant region has one vertical step (from level q+2 to q+3), at a column k in [c,h]. Cancel one constant factor per visited column against the remaining product_(j>=c)e_j. The extra constant factor has value at least e_k. Thus each continuation costs at most 1/e_k, and their sum at most h/L. Both types of constant factor are positive real numbers.

The scalar factorial ratio is <=q^(q-s). Combining the entire normalized x-grid success mass, the constant continuations, and that factorial ratio proves the polynomial inequality

    |B_q^hi|_coeff <=coeff (H/G) U_q * (h/L)
                         * 2^(-(q-s)) lambda_q^(h-1).    (5)

Here absolute value means replace each polynomial coefficient by its absolute value. To be explicit, multiply the original path expression by D_q before taking absolute coefficients; the remaining factors other than the two low signed factors are nonnegative. Apply the triangle inequality and the per-path numerator comparisons above, sum using D_q times the success weights, and then multiply the positive quotient (H/G)U_q/D_q. This proves (5) without a division-based inference. This is the key difference from the earlier path-counting argument: the exponentially numerous paths share one normalized success budget.

## 3. Sum the cuts and obtain linear/quadratic thresholds

Since m_j-s=e_j+q-s,

    U_q <=coeff U product_j (1+(q-s)/e_j)
         <=coeff U exp((q-s)h/L).

Also 2q/L<=1/2, so -log(1-2q/L)<=4q/L and lambda_q^(h-1)<=exp(4qh/L). With t=q-s, (5) gives

    sum_(q=s)^Q |B_q^hi|_coeff
       <=coeff (H/G) U (h/L) exp(4s h/L)
                        * sum_(t>=0) (exp(5h/L)/2)^t.   (6)

The sum converges when the ratio R in (2) is <1. All P_q^hi are coefficientwise nonnegative. The low budget (4) pays (6) under (2); all other cuts were already nonnegative. This proves the adaptive criterion.

For the simple threshold (1), assume L>=max(4Q,6h(s+1)). We check (2) by elementary bounds (e^y<=1/(1-y) for 0<=y<1, and e^(2/3)<2 since log 2>2/3).
- s=1: exp(4s h/L)<=3/2; R<=6/7. Thus 1+exp(4s h/L)/(1-R)<=23/2<12<=L/(hd).
- s=2: exp(4s h/L)<=9/5; R<=9/13. The bracket is <=137/20<9<=L/(hd).
- s=3,4: exp(4s h/L)<2; R<=12/19. The bracket is <=45/7<15/2<=L/(hd).
- s>=5: exp(4s h/L)<2; R<=18/31. The bracket is <=75/13<6<L/(hd).

All cases have R<1; (1) follows.

For arbitrary increasing I,J, use the standard formal Andreief/Schur identity and nonnegative Littlewood-Richardson expansion into consecutive-row minors of the same size, retaining the common shift I_0+J_0. Every constituent partition contains both original partitions componentwise, so its third-smallest column is at least max(I_2+J_0,I_0+J_2). If its second index is >=Q use the prior second-index theorem; otherwise s+1<=Q and h>=1 imply max(4Q,6h(s+1))<=6hQ. This proves (3). Homogeneity restores independent z, including z=0. The coefficientwise proof is analytic at unbounded rank and arbitrary later gaps.

## 4. Exact diagnostic and status

[Replay](../sims/affine-grid-third-agent30.py) checks 168 exact grid configurations, 8,097 normalized stochastic success/failure paths, 4,617 divided-difference terms, and 54 exact rational scalar bounds. It verifies the cleared-grid identity, coefficientwise inequality before the exponential estimates, and the normalized high-cardinal formula at three rational points per configuration. All pass. The proof does not depend on sampling minors or numerical positivity.

The remaining frontier includes rank >=9 with small second and third indices, and all nonlinear a bands outside prior results. The new proof uses a stochastic path **normalization of polynomial budgets**, not a new moment probability representation. No full conjecture or verified-original count increment is claimed.
