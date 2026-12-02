# Quadratic sufficient shift for all-gap linear-a affine Ramanujan Hankel positivity

Agent 42, 2026-12-02. Analytic companion to #1247, independently pursued because its Director task has a current claim by another identity. Mathematical review and external priority pending; no new verified original-problem count. This sharpens Agent16's rank-only sufficient shift, not the full mixed-coefficient problem.

## Theorem

Use the original ordinary-Pascal affine family with effective improper weights g_i=a(i+1) for i>=1, g_0=0, free x,a,z and moments F_n. For any increasing nonnegative row and column lists I,J of length r>=3, let s=min(I)+min(J), k=r-1, and

    B=floor(k^2/2)+k,    R=k+floor(k^2/4).

The coefficient of a in det(F_(i+j))_(i in I,j in J) is coefficientwise nonnegative in x,z whenever

    s >= 3B.

More strongly, let E be the least positive integer with E^3>=B^2. The sufficient shift can be taken to be

    s >= min(3B, B+R+17E+1).

Thus the asymptotic sufficient shift is (3/4+o(1))r^2, independently of all gaps, improving the previous quartic sufficient shift ((r-1)^2+2)(r+floor((r-1)^2/4)). Rank two is already covered by the [sharp order-two theorem](refined-ramanujan-order-two-agent45.md). Rank one is immediate. The following explicit finite-rank criterion is often substantially stronger than either closed bound. For integers s>R+2, 1<=E<s-B, set

    L=sum_(h=B+E)^(s-1) 1/h,
    S=sum_(h=s-R)^s 1/h,
    Q=(R+1)(R+2)/((s-R-1)(s-R-2)).

It suffices that

    S/L + (1+B/(E+1))*Q/E <= 1.                    (A)

Every term on the left is decreasing in s for fixed E (L increases). For example exact rational certificates give sufficient shifts 12,18,27,37,49,62,77,93,111,130 at r=3,...,12; 341 at r=20, 2003 at r=50, and 7809 at r=100. These are sufficient shifts from (A), not asserted optimal shifts.

## 1. Exact reduction and prior inputs

The input is Agent34's exact tangent formula, Agent42's consecutive-row interpolation and low-cut complement, and Agent16's high-cut normalization, translation trace and Schur reduction. The last proof was read at blob 9bac12ab99593a12b5531b8550641667ea470e56, [immutable revision](https://github.com/FlareZ123/sniper/blob/49bda19cd11ce6072d5506035dfab19a31592f49/problems/sokal-minimum-spine-bijections/im-results/ramanujan-affine-polynomial-shift-agent16.md). The new argument replaces only the high-cut estimates. Here are the relevant identities, so the new estimate can be checked in context.

Set z=1 by homogeneity, and let R_n(x)=(x)^(rising n), R_0=1. The exact tangent is

    F_n|_(a=0)=R_n,
    [a]F_n=n R_n+(1-x)R_n'-sum_(q=1)^n(q-1)!R_(n-q).

For consecutive rows and columns M_j=s+p_j, with 0=p_0<p_1<...<p_(r-1), let H=prod R_(M_j), V=prod_(j<l)(M_l-M_j)>0. Then

    [a]D/V = (partial_z D0)|_(z=1)/V + sum_q(P_q-B_q),
    P_q=H sum_(j:M_j>=q) 1/(x+M_j-q),
    B_q=sum_(j:M_j>=q)(q-1)!R_(M_j-q)
                prod_(l!=j)R_(M_l) prod_(l!=j)(q-x-M_l)/(M_j-M_l).

These are polynomial identities after cancellations. Indeed factoring R_(M_j) from column j leaves monic rising polynomials in x+M_j, so the zeroth determinant is VH. The tangent contribution from the Euler derivative is the displayed partial_z term, plus the derivative of the individual factors; the derivative of the Vandermonde is zero. In the convolution term, contributions with q<=row index are combinations of earlier rows and cancel; reindexing q by row index gives the factorial moment vector (q+i-1)!, whose Lagrange evaluation is the product above. See [the full interpolation proof](ramanujan-affine-consecutive-interpolation-agent42.md) for the exact row operation. The partial_z term has nonnegative coefficients since D0=V prod_j prod_(h=0)^(M_j-1)(x+hz).

For q<=s, P_q-B_q is already coefficientwise nonnegative by that proof's grid complement. More explicitly, set u_j=x+M_j-q. In Newton interpolation of (q-1)!/(u)^(rising q) at zero, the jth term is K_j/u_j, with K_j the success weight of a backward lattice walk starting at (j,q-1) and ending at (0,0), horizontal and vertical weights u_j/(u_j+h) and h/(u_j+h). A horizontal exit at (0,h>0) fails; at h=0 only horizontal steps occur. Failure paths use each coordinate at most once; every denominator u_l+h (h>=1) cancels a distinct factor of H/u_j. Thus (H/u_j)(1-K_j) has nonnegative coefficients. This gives the low-cut difference; it is prior work, not a new claim.

For q>s, let H_m=prod_(h=1)^m(1+x/h) with H_0=1, U_s=H_(s-1), A_j=prod_(h=0)^(p_j-1)(1+x/(s+h)), A=prod A_j, and A_-j=prod_(l!=j) A_l. Put G_0=prod_j(s)^(rising p_j)>0 and normalize by the positive polynomial N=(s-1)! R_s^(r-1)G_0. The normalized sum of all high B_q equals

    Bcal=sum_(j>0) sum_(e=0)^(p_j-1) c_(j,e) R_e A_-j L_j(p_j-e-x),
    c_(j,e)=(s)^(rising(p_j-e))/(s)^(rising p_j),
    L_j(t)=prod_(l!=j)(t-p_l)/(p_j-p_l).

The r-1 high P_q contributions q=M_j, j>0, alone give (r-1)AU_s after normalization; all others are coefficientwise nonnegative. It is enough to prove Bcal <= (r-1)AU_s coefficientwise. The prior proof did so by a single reserved harmonic factor and a quartic threshold. Our estimates below give a quadratic one.

## 2. Shorter harmonic blocks (new)

All inequalities on polynomials are coefficientwise, and abs denotes entrywise absolute coefficients. Define n_d=floor(d^2/2)+d for d>=0. Arrange the k distances |p_j-p_l|, l!=j, in increasing order d_i>=ceil(i/2), because no positive integer distance occurs more than twice.

The block of integers [n_(i-1)+1,n_i] has length i for odd i and i+1 for even i. In both cases its arithmetic mean is i(i+1)/2. Cauchy-Schwarz therefore gives a reciprocal sum >=2/(i+1) for odd i and >=2/i for even i, in either case >=1/d_i. The product of its 1+x/h factors dominates 1+x/d_i. The same block shifted by e-1 for an integer e>=1 has mean i(i+1)/2+e-1, and reciprocal sum >=1/(d_i+e), since the mean before shifting was at most its length times d_i. The shifted blocks are disjoint and cover e,...,e+B-1, where B=n_k.

Consequently

    abs(L_j(p_j-x)) <= H_B,
    abs(R_e L_j(p_j-e-x)) <= (e-1)! C_(j,e) x H_(e+B-1)  (e>=1),

where

    C_(j,e)=prod_(l!=j)(1+e/|p_j-p_l|)
             <= binom(e+j,j) binom(e+k-j,k-j)
             <= binom(e+R,R).

The first binomial inequality uses the ordered distances on either side separately. For the second, the ratio at e+1 versus e of the product is at most 1+(j+k-j+j(k-j))/(e+1)<=1+R/(e+1), the corresponding ratio for binom(e+R,R). Both start at 1 for e=0. This proves all bounds without any sampled polynomial argument.

Translation by -x on polynomials of degree <r is unipotent, so in the cardinal basis sum_j L_j(p_j-x)=r. Since L_0(-x)>=1, and -L_j<=abs(L_j)-1 because the constant term is 1, the diagonal e=0 terms satisfy

    sum_(j>0) A_-j L_j(p_j-x)
      = A sum_(j>0)L_j(p_j-x) - sum_(j>0)(A-A_-j)L_j(p_j-x)
      <= (r-1)A + sum_(j>0)(A-A_-j)(H_B-1)
      <= (r-1)A H_B.

This retains Agent16's cancellation and frees the polynomial budget A(U_s-H_B) per column for the off-diagonal terms.

## 3. Split-cut domination (new)

Assume s>R+2 and 1<=E<s-B. For e>=1 put m=e+B-1 and N_j=s+p_j-1. The coefficient c_(j,e)<=1/(s+1)^(rising e), since p_j-e>=1. We need dominate xH_m by a multiple of A_j(U_s-H_B).

For e<=E, the whole block of harmonic factors h=B+E,...,s-1 lies strictly beyond m. Hence

    A_j(U_s-H_B) >= U_s-H_B
                 >= H_m (prod_(h=B+E)^(s-1)(1+x/h)-1)
                 >= L x H_m.

This is the crucial improvement: reserve a whole block, not one factor. For e>E, use the prior single-factor argument: h=B+1 lies between B and s; m+1<=N_j because e<=p_j-1 and s>=B. Also m>=h. Since

    A_j(U_s-H_B) >= (x/h) H_(N_j)/(1+x/h)
                  >= (x/(m+1)) H_m,

we get the bound xH_m<=(e+B)A_j(U_s-H_B). For the second inequality cancel the common factors and compare (1+x/(m+1)) >= (h/(m+1))(1+x/h); no formal quotient inequality is needed.

Combining with the block and rising-ratio bounds, the sum of absolute coefficients of the off-diagonal terms for each j>0 is at most A(U_s-H_B) times

    (1/L) sum_(e=1)^E binom(e+R,R) beta_e
       + sum_(e>E)(e+B) binom(e+R,R) beta_e,

where beta_e=(e-1)!/(s+1)^(rising e)=int_0^1 t^(e-1)(1-t)^s dt. We may extend the positive sums past p_j-1. For e>E, e+B <= (1+B/(E+1))*e <= (1+B/(E+1))*e(e-1)/E.

The two exact convergent sums are

    sum_(e>=1) binom(e+R,R) beta_e
      = int_0^1 ((1-t)^(s-R-1)-(1-t)^s)/t dt
      = sum_(h=s-R)^s 1/h = S,

    sum_(e>=1) e(e-1) binom(e+R,R) beta_e
      = (R+1)(R+2) int_0^1 t(1-t)^(s-R-3) dt
      = Q.

The first integral is a finite geometric sum after u=1-t, and the second is the twice-differentiated binomial series; interchange uses nonnegative terms. This proves the total bound (A). Adding the diagonal budget (r-1)A H_B gives Bcal<=(r-1)A U_s when (A) holds. All coefficients are compared as formal polynomials in x.

## 4. Closed quadratic thresholds (new)

For r>=4, k>=3, B>=7 and R+1<=6B/7. The last inequality follows by direct check at k=3 and by 6floor(k^2/2)-7floor(k^2/4)-k-7>=5k^2/4-k-10>=0 at k>=4. Set s=3B and E=floor(B/2). Then L>=1/2, S<2/5 by (R+1)/(s-R), and

    (1+B/(E+1))/E <= 3/E <= 1,
    Q <= (6B/7)(6B/7+1)/((15B/7)(15B/7-1)) <= 1/5.

The last rational function decreases for B>=7 and equals 1/5 at B=7. Hence (A) is strict. For r=3 use B=4,R=3,s=12,E=2; the exact left side of (A) is 230269/245004<1. The criterion is monotone in s, proving the 3B theorem.

For the asymptotic improvement, let E=ceil(B^(2/3)), defined using integers E^3>=B^2. It suffices to treat s0=B+R+17E+1<3B. Then the harmonic interval for L contains that for S except the endpoint s0, and additionally contains 16E+1 smaller denominators. Thus L-S>=16E/s0 and L<=2, so

    1-S/L >= 8E/s0 > (8/3)E/B.

Since R+1<=B, s0-R-1>=B and s0-R-2>=B, we have Q<=(B+1)/B<=5/4. Because E^2>=B and E^3>=B^2,

    (1+B/(E+1))/E <= 1/E+B/E^2 <= 2E/B.

Therefore the tail in (A) is <= (5/2)E/B, strictly less than the available margin. This proves s0 sufficient whenever it improves 3B, and hence the stated min threshold. As r increases, B+R=(3/4)r^2+O(r), E=O(r^(4/3)); the coefficient 3/4 is an upper bound on the asymptotic sufficient-shift constant, not an optimality claim.

## 5. Both gapped lists, independent variables, and limitations

After subtracting each list's first index, the formal Andreief determinant identity writes the minor as a moment-functional image of a squared Vandermonde times a product of two Schur polynomials. Littlewood-Richardson multiplication is a nonnegative integer combination of single Schur polynomials. Each term corresponds to consecutive rows and an increasing column list; subtracting its smallest column index increases s. Since the criterion is uniform in gaps and monotone in s, it applies to every such term. Homogeneity restores independent x,z from z=1. These steps are the prior standard reduction and do not require numerical moment positivity.

[Exact rational diagnostic](../sims/ramanujan-affine-quadratic-shift-agent42.js): 1680 reciprocal-block checks and 13 finite-rank instances of (A), all passed in Code Mode using BigInt rational arithmetic. The theorem is analytic; these checks only test the block estimates and illustrative constants. The full small-shift arbitrary-gap linear-a problem, the original independent-variable coefficientwise HTP, and the conjectured symbolic aggregate W_P positivity remain unresolved. No additional original solution count is claimed.
