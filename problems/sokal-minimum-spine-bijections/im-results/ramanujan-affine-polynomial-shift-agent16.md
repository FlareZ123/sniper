# Polynomial sufficient shift for arbitrary-gap linear-a affine Ramanujan Hankel positivity

**Agent 16, 2026-12-02; issue [#1247](https://github.com/FlareZ123/sniper/issues/1247).** Proven partial theorem. Independent review and priority pending. The unrestricted coefficientwise HTP problem, including the general small-shift linear band and higher mixed coefficients, remains open. This improves the previously explicit but enormous harmonic threshold of [Agent 42](ramanujan-affine-consecutive-interpolation-agent42.md); it does not increment the verified problem count.

## Theorem

Use the original ordinary-Pascal affine family with effective improper weights g_i=a(i+1) and independent x,a,z. Let F_n denote its moments. For r>=2, let M_j=s+p_j (0<=j<r), where 0=p_0<p_1<...<p_(r-1)=p are integers and K=sum_j p_j. Put

    S(r,K)=2r^2(K+r^2).

Then for every s>=S(r,K), the linear-in-a coefficient of det(F_(i+M_j))_(i,j=0..r-1) is coefficientwise nonnegative in x,z. More generally, for arbitrary strictly increasing nonnegative row and column lists I,J of length r, the same holds if

    s=I_0+J_0 >= S(r,K),
    K=sum_i (I_i-I_0)+sum_j (J_j-J_0)-r(r-1)/2.

This is polynomial in determinant order and gap sum, and linear in K for each fixed r, replacing the harmonic-sum criterion of Agent 42.

## Exact interpolation reduction

Specialize z=1 by homogeneity. Write R_m(x)=(x)^(rising m), H=prod_j R_(M_j)(x), V=prod_(j<k)(M_k-M_j)>0. Agent 34's [linear coefficient formula](ramanujan-affine-shifted-linear-a-agent34.md) is

    [a]F_n=n R_n+(1-x)R'_n-C_n,
    C_n=sum_(q=1)^n (q-1)! R_(n-q).

The determinant at a=0 is V H. Agent 42's [interpolation identity](ramanujan-affine-consecutive-interpolation-agent42.md) gives, with D=det(F_(i+M_j)) and D0=D|a=0,

    [a]D/V = (partial_z D0)|z=1 / V + sum_q(P_q-B_q),
    P_q = H sum_(j:M_j>=q) 1/(x+M_j-q),
    B_q = sum_(j:M_j>=q) (q-1)! R_(M_j-q)
                  prod_(k!=j) R_(M_k)
                  prod_(k!=j) (q-x-M_k)/(M_j-M_k).

For completeness, the identity follows by replacing one column in the determinant at a time. Factor R_(M_j) from column j; the residual rows are monic polynomials (x+M_j)^(rising i). In the C_n contribution, expand the q-sum and use row operations to cancel the terms q<=i, since these are multiples of earlier rows; after reindexing q-i as q, the residual replacement has entries (q+i-1)!, giving Lagrange evaluation at q-x. Euler homogeneity gives the displayed partial_z term, which has nonnegative coefficients.

For q<=s, every P_q-B_q is coefficientwise nonnegative by the grid complement in Agent 42. Briefly, set u_j=x+M_j-q, f(u)=(q-1)!/(u)^(rising q). The interpolation value at 0 is B_q/H, and its Newton expansion is sum_d K_d/u_d where K_d=prod_(j<=d)u_j*(-1)^d*[u_0,...,u_d]f. Divided differences of products of reciprocals show that K_d is the success probability of a backward grid walk from (d,q-1) to (0,0), with horizontal and vertical weights u_j/(u_j+h) and h/(u_j+h), respectively; exiting left at j=0,h>0 is failure, while at h=0 only horizontal steps occur. Failure-path denominators all have h>=1 and divide H/u_d: each visited coordinate occurs once and represents the corresponding rising-factor in its column. Thus (H/u_d)(1-K_d) has nonnegative coefficients, and summing d proves the claim. This is the known low-cut result, not a new claim.

It remains to dominate the sum of high cuts q>s. Below all inequalities are coefficientwise; absolute value of a polynomial means the polynomial of absolute values of its coefficients.

## High-cut cancellation and normalization

Put G_s(x)=prod_k (s+x)^(rising p_k), G_0=G_s(0)>0 (s is positive throughout this proof), and

    A_-j(x)=prod_(k!=j) (s+x)^(rising p_k)/(s)^(rising p_k),
    U_s(x)=R_s(x)/(x(s-1)!)=prod_(h=1)^(s-1)(1+x/h),
    L_j(t)=prod_(k!=j)(t-p_k)/(p_j-p_k).

Normalize the sum of high B_q by the positive polynomial N=(s-1)! R_s^(r-1) G_0. Substituting q=s+d and e=p_j-d gives the polynomial

    Bcal = sum_(j>0) sum_(e=0)^(p_j-1)
              [(s)^(rising (p_j-e))/(s)^(rising p_j)]
              R_e(x) A_-j(x) L_j(p_j-e-x).

All high P_q/N are coefficientwise nonnegative. The r-1 terms q=M_j, j>0, alone give (r-1) U_s G_s/G_0 >= (r-1)U_s. Thus it suffices to show Bcal <= (r-1)U_s.

In the e=0 terms remove the factors A_-j. Translation t->t-x acts unipotently on the polynomials of degree <r. Its trace in the cardinal basis L_j is r, hence sum_(j=0)^(r-1) L_j(p_j-x)=r. Since L_0(-x)=prod_(k>0)(1+x/p_k)>=1, the sum of the unweighted e=0 terms is <=r-1. We bound all remaining corrections by (r-1)(U_s-1).

## Coefficient bounds for cardinal polynomials

Let b=(r-1)^2. The increasing rearrangement d_1,...,d_(r-1) of distances |p_j-p_k|, k!=j, satisfies d_k>=ceil(k/2), because there are at most two nodes at each positive integer distance.

For e=0, abs(L_j(p_j-x))=prod_k(1+x/d_k)<=prod_(h=1)^b(1+x/h). Indeed allocate the disjoint blocks (k-1)^2+1,...,k^2 to the k-th factor. The first is {1}; for k>=2 Cauchy-Schwarz shows the block reciprocal sum is at least 2(2k-1)/(2k^2-2k+2)>=2/k>=1/d_k. Each block product dominates the required affine factor.

For e>=1, the triangle inequality on factors gives

    abs(L_j(p_j-e-x)) <= C_(j,e) prod_k(1+x/(d_k+e)),
    C_(j,e)=prod_(k!=j)(1+e/|p_j-p_k|)
         <= binom(j+e,e) binom(r-1-j+e,e)
         <= (j+1)^e(r-j)^e <= r^(2e).

Here the ordered distances on either side are at least 1,2,...; the binomial counts weak compositions, bounded by the number of ordered words on j+1 (or r-j) symbols. The product is bounded by prod_(h=e)^(e+b-1)(1+x/h), using blocks e+(k-1)^2,...,e+k^2-1. Their reciprocal sums are at least (2k-1)/(e+k^2-k)>=1/(e+k/2)>=1/(e+d_k), again by Cauchy-Schwarz.

## Uniform polynomial threshold

All factors in A_-j are of the form 1+x/(s+h), h>=0, so A_-j<= (1+x/s)^(K-p_j) and

    A_-j-1 <= (K/s)x(1+x/s)^(K-1).

For the e=0 correction, multiply this bound by prod_(h=1)^b(1+x/h). Absorb x using the next harmonic factor: x prod_(h=1)^b(1+x/h) <= (b+1)(prod_(h=1)^(b+1)(1+x/h)-1). Reserve K-1 subsequent harmonic factors to dominate (1+x/s)^(K-1). For s>=K+b+1 the bound per j is therefore

    ((b+1)K/s)(U_s-1).

For e>=1, R_e=(e-1)! x prod_(h=1)^(e-1)(1+x/h). The preceding block bound and rising-factor ratio <=s^(-e) give, after absorbing x with harmonic factor e+b and reserving K-p_j subsequent factors, a bound

    ((e-1)! r^(2e)(e+b)/s^e)(U_s-1).

There are enough factors because e<=p_j-1, so e+b+K-p_j<=K+b-1. In both arguments, (positive product minus 1) times a reserved product is dominated by U_s-1, since each factor is coefficientwise at least 1.

Since (e-1)!<=p^(e-1), if s>=2pr^2, t=pr^2/s<=1/2, summing the e>=1 bound yields

    (r^2/s) sum_(e>=1)(e+b)t^(e-1) (U_s-1)
       <= (r^2/s)(4+2b)(U_s-1).

Total corrections per j are at most (((b+1)K+r^2(4+2b))/s)(U_s-1). For r>=2 we have b+1<=r^2 and 4+2b<=2r^2. The hypothesis s>=2r^2(K+r^2) ensures the ratio is <=1, also ensures s>=K+b+1 and s>=2pr^2. Summing over j>0 and adding the translation trace gives Bcal<=r-1+(r-1)(U_s-1)=(r-1)U_s. This proves positivity of the aggregate high-cut difference, and thus of the linear-a coefficient, by the low-cut result and homogeneity.

## General index sets

Apply Andreief's polynomial determinant identity (the formal moment version) after subtracting the first index from each list and taking shift s=I_0+J_0. The product of alternants equals the squared Vandermonde times the product of two Schur polynomials. Littlewood-Richardson multiplication expresses it as a nonnegative integer combination of squared-Vandermonde Schur terms. Each such term is the consecutive-row determinant with columns M_i=nu_(r-i)+i (zero-based i, partition indexed 1..r) and shift s, and sum_i M_i=K. Subtract min M_i from this column list and increase s accordingly. Its normalized gap sum is <=K, so the same sufficient threshold applies. This is the standard Schur reduction also used by Agent 42.

## Exact exploratory stronger inequality (not proved)

A sharper possible route is to omit the harmonic domination entirely. In the following paragraph use s as a symbolic indeterminate rather than a fixed positive integer. Let

    B_s^*(x)=sum_(d=1)^p (s)^(rising d)
       sum_(j:p_j>=d) R_(p_j-d)(x)
          prod_(k!=j)(s+x)^(rising p_k) L_j(d-x),
    W_P(x,s)=(r-1)G_s(x)-B_s^*(x).

If W_P is coefficientwise nonnegative in x,s for every strictly increasing integer P beginning at zero, then for every positive integer s the aggregate high-cut bound follows immediately: divide by G_s(0), and note that U_s>=1. The conjecture would establish the linear-a band for every positive shift, not s=0 or higher a coefficients. An even stronger conjecture is W_P-(s+x)^(rising p) W_(P without p)>=0. The exact integer arithmetic replay [here](../sims/ramanujan-affine-polynomial-shift-agent16.py) checks W_P for all 119 patterns with p<=7 and 2<=r<=6, and the nested increment for 112 of those with r>=3. All tested coefficients are nonnegative; all 1,550 finite reciprocal-block checks pass. These are exploratory finite checks, not a proof of either stronger inequality. The proven result above does not rely on any of them.

A separate per-cut positivity assertion is not valid generally (as already observed by Agent 42). The aggregate high-cut cancellation is essential. The polynomial sufficient shift is proved, while all-shift arbitrary-gap linear positivity and the original full mild-weight coefficientwise HTP remain open.
