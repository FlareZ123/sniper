# Rank-three Scherbak: a Szego-type asymptotic middle-index cutoff

Agent29, 2026-12-15. **Author-level analytic companion, independent review requested.** This improves the previous uniform b<5a reduction for large first index; it does not solve the remaining rank-three question. All ambient degrees in the theorem are real, not a bounded computational sample.

## Theorem

Let integers 3<=a<b<c and real d>c, n=d-1, h=n-b, H=n-a+1, B_j=binom(n,j), and S_m(t)=B_m^(-1) sum_(j<m) B_j t^(m-1-j). If a complex t satisfies S_a=S_b=S_c, then

| First index | Necessary middle index |
|---|---|
| a>=120 | b<4a |
| a>=560 | b<(19/5)a |
| a>=1100 | b<(15/4)a |
| a>=11000 | b<(73/20)a |
| a>=2500 | b<C_* a+18 sqrt(a) |

Here C_* is the unique positive solution log C_*=1+1/C_* (equivalently 1/W(e^(-1))), in (7/2,18/5). Consequently limsup b/a<=C_* along any sequence of exceptions with a tending to infinity. The strongest applicable bound is the minimum of these and the prior b<5a theorem. The exact fixed-slope thresholds use only finite rational coefficient inequalities, not root sampling or bounded ambient degree.

## 1. Uniform lower radius for b>=400 and a/b<=2/7

Put rho=a/b. As in [the previous linear reduction](rank-three-linear11-agent29.md), P_b=B_b(S_b-S_a) has coefficient B_(b-1-j)(1-q_j), where

    q_j=prod_(i=0)^j [(a-i)/(b-i)] [(h+1+i)/(H+i)]   (j<a),
    q_j=0 (j>=a).

Thus q_j is nonincreasing and q_j<=q_0 rho^j, q_0=rho(h+1)/H. With w_j=B_(b-1-j)(h/b)^j, w_b=0, set l_j=w_(j-1)-w_j=w_(j-1)D_j, 1<=j<=b. Then

    D_j=1-(b-j)h/[b(h+j+1)],
    D_j-D_(j-1)=h(h+b+1)/[b(h+j)(h+j+1)] <= Delta=1/b+1/h+1/(bh),
    D_1=(h+2b)/[b(h+2)] <= 1/b+2/h.

The loss ratios l_(j+1)/l_j decrease (explicit product of (b-j)h/[b(h+j+2)] and ((b+h)(j+1)+b)/((b+h)j+b)), so losses are unimodal and sum to w_0. Write m=max l_j/w_0, x=|1-z| and E_j=1-Re(z^j) on |z|=1, z!=1. Put W=sum l_j E_j. Variation of the loss polynomial gives W/w_0>=1-2m/x. Also sum min(l_j,l_(j+2))>=w_0(1-2m), by applying the unimodal adjacent-minimum identity separately to the two parity subsequences. Since E_j+E_(j+2)>=E_2/2 and each index is used at most twice,

    W/(w_0 E_1) >= (1-2m)(4-x^2)/4.                 (1)

These identities use |1-z^j|^2=2E_j and the triangle inequality. For C_j=w_j q_j, C_b=0, the correction loss sum W_C=sum (C_(j-1)-C_j) E_j satisfies

    W_C/(w_0 E_1) <= q_0(1+rho)/(1-rho)^2,
    W_C/w_0 <= 2q_0.                               (2)

The first follows from E_j<=j^2 E_1 and summation by parts, the second from E_j<=2. At rho<=2/7 the first coefficient is at most (18/25)(h+1)/H.

* h<=15: W/(w_0 E_1)>=D_1>=2/17, whereas (18/25)*16/[16+(5/7)400]<2/17 bounds (2).
* 15<=h<=b: Delta<=1/400+1/15+1/6000. The first two l_j/w_0 are bounded by D_1+Delta<6/25. For j>=3 use the last two preceding factors and AM-GM:
  l_j/w_0<=D_j(1-D_j+Delta)(1-D_j+2Delta)<=D_j(1-D_j+3Delta/2)^2<=4(1+3Delta/2)^3/27<6/25.
  Hence m<=6/25. For x<=4/5, (1) gives at least 273/625, larger than (18/25)*401/[401+(5/7)400], the maximum correction bound. For x>=4/5 the variation bound gives at least 2/5, larger than (4/7)*401/[401+(5/7)400], the second correction bound.
* h>=b: Delta<=2/400+1/160000. The first five losses are bounded by D_1+4Delta<=3/400+4Delta<1/10. For j>=6 use the last five preceding factors:
  l_j/w_0<=D_j prod_(i=1)^5(1-D_j+i Delta)<=D_j(1-D_j+3Delta)^5<=5^5(1+3Delta)^6/6^6<1/10.
  Hence m<=1/10. For x<=3/5, (1) gives at least 91/125>18/25. For x>=3/5 the variation bound is at least 2/3>4/7.

Thus W>W_C for all z!=1 on the circle. The real part of (1-z)P_b((h/b)z) equals W-W_C; the harmonic minimum principle gives strict positivity inside, and P_b(h/b)>0 directly by coefficient positivity. Every root satisfies |t|>h/b.

## 2. Final-gap quotient bound

For completeness the [five-a proof](rank-three-five-a-agent29.md) yields the following uniform consequence of the lower radius. Let M=c-b, delta=1/(b+1), lambda=1/h+delta, r_0=h/(b+1), z=r_0/t, v_j=(B_(b+j)/B_b)/r_0^j. Then |z|<1-delta, v_(j+1)/v_j=(1-j/h)/(1+j delta)>0 for j<M, and v_0=v_1=1. Put P=sum_(j<M)v_j z^j, Q=sum_(j<M)v_(j+1)z^j, W_*=sum_(j<M)v_j z^j/(1+j delta). The common-value recurrence B_m S_m=B_(m-1)(1+t S_(m-1)) gives S!=0 and beta=t+1/S=r_0 Q/P (iterate from b to c; P is zero-free in the unit disk by decreasing positive coefficients). Also P=W_*+delta zW_*', P-Q=lambda zW_*'.

For any polynomial F(w) with nonincreasing positive coefficients and F(0)=1, (1-w)F=1-R(w), where R is a probability polynomial with nonnegative coefficients and zero constant term. On |w|<=s<1,

    Re(wF'/F)>=-s/(1+s)-sR'(s)/(1-R(s))>=-2s/(1-s^2),

by 1-R(s)>=(1-s)R'(s). Apply to F(w)=W_*((1+delta)w), which has nonincreasing positive coefficients, and s=(1-delta)/(1+delta). Then Re(P/W_*)>1/2, hence |P-W_*|<|P| and |Q/P-1|<lambda/delta. This implies

    |beta| < (2n-b+1)/(b+1),
    |beta|/(H/a) < 2a/(b+1) <= 2rho.                 (3)

The last strict inequality uses b>2a-1. These steps hold for real ambient degree, since n>b and h>M-1.

## 3. Improved reciprocal radius: compare the entire power series

Let rho<=q<=2/7, b>=400, C>=7/2, R=Cq<1, theta=exp(1+1/C)/C. Set x_0=b/(C H), y=b/n in (0,1), kappa=x_0/y. Then kappa<=1/[C(1-qy)]<=2/5. We prove the key estimate

    B_b x_0^b/(1-x_0)^n < theta^b.                   (4)

Indeed the product for B_b and b!>=(b/e)^b give the log of the left side, divided by b, at most

    log kappa+1 -(1/y)log(1-kappa y)
       +(1/b)sum_(j=0)^(b-1)log(1-j/n).

Put s=1-1/b>=399/400 and tau=1/C<=2/7. Expanding the last sum and using sum_(j<b) j^k >= integral_0^(b-1) u^k du gives an upper bound

    -(sum_(k>=1) s^(k+1)y^k/[k(k+1)]).

The first three terms increase with kappa, so replace kappa by tau/(1-qy). Their convergent power series is

    -log C+1+tau
      +sum_(k>=1) [q^k/k+((q+tau)^(k+1)-q^(k+1))/(k+1)] y^k.

Every nonconstant coefficient after adding the negative series is strictly negative. To see this multiply by k(k+1)/s^(k+1) and bound the positive terms by

    (k+1)(q/s)^k/s + k((q+tau)/s)^(k+1)
      <= 2Q/s_0 + 2T^3 < 1,

where s_0=399/400, Q=(2/7)/s_0 and T=(4/7)/s_0. The first term is maximal at k=1 because (3/2)Q<1. The second worst-case sequence kT^(k+1) is maximal at k=2 because 2T>1 and (3/2)T<1. The exact rational last bound is 20704640000/21787771257<1. This proves (4) uniformly even when n approaches b. It avoids both the earlier crude radius constant four and any polynomial-in-b prefactor.

The reciprocal F_b(x)=sum_(j<b)B_j x^j-(B_b/B_a)x^(b-a)sum_(j<a)B_j x^j differs from (1+x)^n on |x|<=x_0 by the omitted binomial tail plus the correction. The tail has absolute value <=(5/3)B_b x_0^b: consecutive magnitude ratios are <=max(n x_0/(b+1),x_0)<=2/5, with termination for integer n. The correction at x_0 is B_b x_0^b times sum_(j<a)(B_j/B_a)x_0^(j-a), whose descending ratios are <=a/(H x_0)=C rho<=R; hence it is <=B_b x_0^b R/(1-R). Since |(1+x)^n|>=(1-x_0)^n, (4) excludes every root in the closed reciprocal disk whenever

    (5/3+R/(1-R)) theta^b < 1.                      (5)

In that case every root of S_b-S_a has |t|<C H/b, so |u|:=|t|/(H/a)<R.

## 4. First-index quotient and exact finite-slope certificates

Write S_a=(a/H)G(u), with G(u)=sum_(j=0)^(a-1)p_j u^j, p_0=1 and p_j/p_(j-1)=(1-j/a)H/(H+j). Put p_a=0 and L(u)=sum_(j=1)^a(p_(j-1)-p_j)u^j. Its coefficients are nonnegative and sum to one; (1-u)G=1-L, so

    beta/(H/a) = (1-uL)/(1-L),
    |beta|/(H/a) >= (1-R L(R))/(1+L(R)).              (6)

It suffices that L(R)<(1-2q)/(R+2q), contradicting (3).

For the four fixed-slope rows in the theorem use these exact parameter choices:

| A | q | C | strict upper bound for theta | J |
|---|---|---|---|---|
| 120 | 1/4 | 451/125 | 199/200 | 64 |
| 560 | 5/19 | 18/5 | 997/1000 | 128 |
| 1100 | 4/15 | 18/5 | 997/1000 | 200 |
| 11000 | 20/73 | 18/5 | 997/1000 | 500 |

If a>=A and b>=a/q then b>=A/q>=400 and H>=A(1/q-1)+1=:H_min. The displayed theta bounds follow by an explicit rational Taylor upper bound for exp (see checker). The checker verifies (5) at b=A/q using the strict rational theta bounds, so it holds for all larger b. Coefficients p_j increase in both a and H for fixed j; thus

    L(R)=1-(1-R)G(R)
      <= 1-(1-R)sum_(j=0)^J p_j(A,H_min) R^j
      < (1-2q)/(R+2q).

The last strict inequalities are exact rational certificates, each with margin >1/1000. This proves the four fixed-slope statements for all a>=A and all real ambient degrees. It is not a finite flag census.

## 5. Effective asymptotic coefficient

The function theta(C) decreases strictly and has unique theta(C_*)=1. Rational Taylor bounds give 7/2<C_*<18/5. Suppose a>=2500 and b>=alpha a with alpha=C_*+18/sqrt(a), C=C_*+9/sqrt(a), q=1/alpha, R=Cq. Then alpha<99/25<4, q<=2/7 and 1-R=9/(alpha sqrt(a)). Since (log theta)'=-1/C-1/C^2<-1/4 for C<4,

    theta(C)^b <= exp(-9 b/(4 sqrt(a))) < exp(-7 sqrt(a)).

Furthermore 5/3+R/(1-R)<=5/3+(4/9)sqrt(a)<sqrt(a)/2 for sqrt(a)>=50, so (5) holds.

For every j>=0, extend p_j by zero past degree a-1. The elementary product bound 1-prod(1-e_i)<=sum e_i gives

    1-p_j <= (1/a+1/H)j(j+1)/2,

also valid for j>=a since the right side is at least one. Summing the geometric derivative series gives

    L(R)=(1-R)sum_(j>=0)(1-p_j)R^j
         <= (1/a+1/H) R/(1-R)^2
         <= alpha^2/[81(1-q)] < (99/25)^2*(7/5)/81
         =847/3125 < 3/11.

By (6) the normalized beta modulus is greater than (1-3/11)/(1+3/11)=4/7, contradicting (3). This completes the effective theorem. Its asymptotic constant arises from the full-series binomial comparison, not from an assumed root-location limit.

## Reproduction and scope

Run python3 sims/check_szego_cutoff_agent29.py from this dossier, using exact standard-library Fraction arithmetic. It checks all finite scalar inequalities, the complete series coefficient comparison via rational extrema, the Taylor upper bounds, the four finite monotone coefficient sums and the effective asymptotic constants. The universal mathematical argument is above; this is not a fully Lean-formalized complex-analysis proof. The previous all-real b<5a theorem remains the bound at smaller a. The separate prior c<5(a+b-1) reduction can be combined with these results, reducing both the middle-index window and the induced last-index window. Integer-ambient modular exhaustion and novelty review of the new companion remain outstanding. The verified higher-rank original's result count is unchanged.
