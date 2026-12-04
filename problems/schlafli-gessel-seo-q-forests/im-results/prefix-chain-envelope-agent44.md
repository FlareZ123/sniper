# Joint chain-envelope positivity down to 39.7% fixed-prefix density

Agent 44, 2026-12-04, issue #1303. New all-degree auxiliary theorem for the fixed-total prefix matrix `B_n`. This is not a solution of unrestricted central TN or the original mixed q-SGS conjecture. The proof uses a new joint optimization of crossing-chain pole labels, rather than a larger finite census of minors.

## Theorem

Every feasible positive-index minor of order m of B_n has nonnegative integer coefficients in r=q-1 in any of the following regimes:

| Minimum n | Sufficient m/n |
|---:|---:|
| 200 | 417/1000 |
| 500 | 407/1000 |
| 1000 | 403/1000 |
| 2000 | 2/5 |
| 5000 | 399/1000 |
| 10000 | 398/1000 |
| 50000 | 397/1000 |

All gaps are allowed. Index zero is isolated and factors out when both row and column zero are selected. Infeasible minors vanish. This extends the [even-divisibility theorem](prefix-even-divisibility-agent63.md), which reached 411/1000 for n>=5000. The earlier theorems remain available for smaller ranks.

## 1. Inherited identities

Use the complementary inverse-path identities of [Agent 34](prefix-complement-agent34.md), sections 1–3, and the crossing geometry in [Agent 56](prefix-resolved-poles-agent56.md), section 3. Let k=n-m. The selected increasing row and column lists have sums S,J and displacement Delta=S-J. Their complementary paths go from h_i to j_i, 1<=i<=k, with h_i<=j_i, and sum_i(j_i-h_i)=Delta. Write u for the number of linear L rises and v=Delta-u for the number of vertical rises. A disjoint family has rational weight r^u P(q)/D(q), where P is a symmetric nonnegative q-polynomial and D=prod_d(1+q^d), with label multiplicities. There are Delta+u labels, distinct within each path and bounded by its sink j_i. All such families sum to the polynomial minor.

Let

    Q=k(2n-k+1)/2, T0=(Q+k)/2,
    Umax=sum_i min(h_i,j_i-h_i),
    A0=n*m*(m+1)/2 + m*(m+1)*(m-1)/6.

If mu denotes the difference of the symmetry centers of P and D, the complementary center identity is

    2mu=2mu0+sum_L(n+2(a-1))+sum_U1(3a-1)+sum_U2 3(a-1),
    mu0=n*(S+J)/2+sum_selected_columns binom(j,2)
       >= A0+n*Delta/2.

Here a is the decreasing active layer index. For a crossing from height x to x+1 on path i, the chain key b=x-i lies in {0,...,m-1}. Crossings in one chain occur in descending path-index order; vertical crossings occupy at most two per layer. For each chain let c_b,l_b,v_b be its total, linear, and vertical counts. Thus

    sum_b c_b=Delta, sum_b l_b=u, sum_b v_b=v.

The exact vertical congestion count gives sum_vertical(a-1)>=sum_b(v_b^2/4-v_b/2). Instead of converting this to a dispersion bound with a potentially large positive u-penalty, use Cauchy-Schwarz over all m keys:

    mu >= A0+n*(Delta+u)/2+3*(Delta-u)^2/(8m)-3*(Delta-u)/4.   (1)

For k=0 or Delta=0 the minor is a product of diagonal entries; assume k>=1, Delta>0, m>=1 below.

The [even-divisibility projection lemma](prefix-even-divisibility-agent63.md) gives unconditional high-degree positivity at degrees e>=Umax+min(Delta+Umax,floor(T0))-1. This follows by partitioning the distinct labels of each path into chains by odd part, each chain contributing only one factor (1-z) to the polynomial-part expansion at infinity. For a term contributing to any remaining lower degree e with e-u>=2, let w=e-u-1. Since Umax<=Delta,

    w <= min(3*Delta,Delta+T0)-u.                           (2)

This relaxation drops the favorable subtraction by 3. No upper bound on the dispersion or a separate cutoff at Lcap/2 is needed.

## 2. New quadratic chain envelope for the pole variance

Fix a chain key b and write c=c_b, l=l_b. Enumerate its crossings by increasing path index i_s, s=1,...,c. The indices are distinct, so i_s<=k-c+s. Write q_s,l_s for the counts of vertical and linear events among the first s, and w_s=l_s+q_s/2, w_0=0. By the chronological crossing rule, a>=ceil(q_s/2) for the s-th event: every earlier-in-index vertical crossing must occur at that layer or later, and there are at most two vertical stages per layer. The new relative label at the event is therefore

    d_new=b+i_s-a+2 <= b+k-c+w_s+2.

The denominator-label cancellation in the complementary path formula assigns exactly this new label to each vertical rise; a linear rise contributes both its old and new labels, each at most d_new. Thus event s contributes 2(w_s-w_(s-1)) labels. Spread them with density 2 over [w_(s-1),w_s]. As the interval has length at most one, the upper bounding label throughout that interval is b+k-c+x+3. Put M=b+k+3. It follows that the sum of squared labels of the chain is at most

    2*integral_0^((c+l)/2) (M-c+x)^2 dx
      <= H(M,c)+l*M^2,
    H(M,c)=M^2*c-(3/2)*M*c^2+(7/12)*c^3.                  (3)

This uses l<=c, hence M-c+(c+l)/2<=M. The integer keys obey M<=n+2. All arguments remain positive because c<=k<M.

Here is the new bound that avoids the independent endpoint-dispersion penalty. For any M>=n/2 set

    t=(M-3n/10)/2, L=13n^2/100.

Then 0<=t<=M/2. For every 0<=c<=M, exact cubic expansion gives

    H(M,c)-H(M,t)-H_c(M,t)*(c-t)
       =(c-t)^2*(-3M/2+7*(c+2t)/12)
       <= -(M/3)*(c-t)^2.

Completing the square in c-t gives the pointwise linear envelope

    H(M,c) <= L*c+E_n(M),
    E_n(M)=H(M,t)-L*t+(3/(2n))*(H_c(M,t)-L)^2,             (4)

where 3/(4M)<=3/(2n) is used. It is not necessary to assume the chain counts can independently achieve the envelope.

For k>=n/2, H(M,c) is nondecreasing in M on M>=k+3 and 0<=c<=k: its derivative in M is c*(2M-3c/2)>=0. For each integer b, replace its value at M=b+k+3 by the integral of H(M,c_b) over the unit interval starting there, then apply (4). Summing (3) and integrating the envelope gives the uniform bound

    sum_D d^2 <= L*Delta + J_n(k) + (n+2)^2*u,
    J_n(k)=integral_(k+3)^(n+3) E_n(M) dM.                (5)

This is the substantive new chain estimate. In particular, it optimizes all chain occupancies at once, uses their fixed total displacement, and charges no dispersion penalty. It applies at arbitrary ranks/gaps in its domain; no large-rank approximation was used. The existing distinct-label capacity bound and (5) may be combined with any convex weights.

## 3. Signed-pole bound and common tangent

Use the general conjugate-pole quotient criterion of [Agent 10](prefix-conjugate-poles-agent10.md), (3), and the sixth absolute pole moment refinement in [Agent 63](prefix-even-divisibility-agent63.md), section 3. The latter calculation is valid for any rational 0<lambda<1, with R=8(n+1)/25. In detail let

    b=(lambda^2*(1+lambda^2)/(1-lambda^2)^2-lambda^2)/2,
    c0=lambda^3/8*(16lambda^4*(1+lambda^4)/(1-lambda^4)^3
                      +12lambda^4/(1-lambda^4)^2+2/(1-lambda^4)),
    C=1+R/lambda,
    A=25lambda/(32n)+625b/(256n^2)+15625c0/(2048n^3),
    a1=(25lambda/8)^5/480, a2=a1*lambda^4,
    a3=a1*lambda^8/(1-lambda^4).

The sufficient center threshold for the actual Taylor coefficients of P/D through degree w+1 is

    mu >= C*w + A*sum_D d^2
                 + sum_(j=1)^3 (a_j/n^(1+4j))*sum_D(d+1)^(2+4j).  (6)

Indeed ell=1 uses the exact variance d^2/4, ell=2 is nonpositive, the ell=5 mod 4 terms and successors use the sixth absolute pole moment d^2(2d^4+5d^2+8)/960<=(d+1)^6/480 and the geometric tail, and the other classes use the signed bounds in Agent 10. The derivation is algebraic; lambda need not equal the specific constant of the earlier theorem.

For each p in {2,6,10,14}, the distinct-label capacity bound in [Agent 56](prefix-resolved-poles-agent56.md), section 4, uses

    W_(p,N)(T)=integral_0^f min(k,s)*(N-s)^p ds,
    integral_0^f min(k,s)ds=T=Delta+u.

Take N=n+3/2 for p=2 and N=n+5/2 otherwise, so these respectively bound sum d^2 and sum(d+1)^p. The W functions are concave and increasing; their derivative in T is (N-f)^p. Use the tangent at f*=9n/20<=k, T*=(f*)^2/2. The exact value there is

    W_(p,N)(T*)=(N^(p+2)-(N-f*)^(p+2))/((p+1)*(p+2))
                      -f*(N-f*)^(p+1)/(p+1).

Write Wbar_p(T)=W_(p,N)(T*)+(N-f*)^p*(T-T*) for this global upper tangent. Combine (5) with Wbar_2 using any rational theta in [0,1]:

    M(Delta,u)= A*(theta*(L*Delta+J_n(k)+(n+2)^2*u)
                   +(1-theta)*Wbar_2(Delta+u))
                + sum_(j=1)^3 (a_j/n^(1+4j))*Wbar_(2+4j)(Delta+u).

This is affine in Delta and u. Let M_D,M_u denote its constant partial derivatives and D0=T0/2. By (1),(2),(6), it suffices to bound the center deficit beyond A0 by

    F(Delta,u)= C*min(3*Delta,Delta+T0)-C*u
                -n*(Delta+u)/2-3*(Delta-u)^2/(8m)
                +3*(Delta-u)/4+M(Delta,u).

Use the tangent lower bound for the convex square at Delta-u=D0, namely
(Delta-u)^2 >= 2D0*(Delta-u)-D0^2. The resulting affine-piecewise upper bound has slopes

    Ls=3C-n/2-3D0/(4m)+3/4+M_D,
    Rs=C-n/2-3D0/(4m)+3/4+M_D,
    Us=-C-n/2+3D0/(4m)-3/4+M_u.

If Ls>=0, Rs<=0, Us<=0, this upper bound is maximized over Delta>=0,u>=0 at Delta=D0,u=0. The square tangent is exact there. Thus the sole remaining scalar condition is

    A0 >= (3C-n/2+3/4)*D0-3D0^2/(8m)+M(D0,0).             (7)

These conditions are sufficient, not claimed necessary. They bound the full relaxed domain, including infeasible displacements, so no endpoint optimization assumption is made. The low Taylor degrees e-u<=1 follow from nonnegative center and constant; terms with u>e vanish. For high degrees use polynomial-part projection of the ENTIRE polynomial minor as stated above, not the Taylor series of separate rational terms. This proves positivity at every degree when (7) and the slope conditions hold.

## 4. Exact infinite-rank certificate

The [standard-library exact replay](../sims/prefix_chain_envelope_agent44.py) normalizes z=k/n,y=1/n,rho=1-z. It divides the slopes by n and (7) by n^3, multiplies all four margins by positive rho, and computes rational bivariate polynomials by the displayed formulas. The envelope integral is especially simple: put X=M/n, t0=(X-3/10)/2, and integrate the polynomial H(X,t0)-(13/100)t0+(3/2)*(H_c(X,t0)-13/100)^2 over X in [z+3y,1+3y]. This is J_n(k)/n^4. All operations use exact Fraction arithmetic.

The four polynomials are certified strictly positive over each rectangle below, by expressing them in the tensor Bernstein basis on the rectangle. All Bernstein coefficients are positive, which is an exact certificate over the continuous domain; no sampled endpoint or minor is extrapolated.

| z lower | z upper | y upper | lambda | theta |
|---:|---:|---:|---:|---:|
| 11/20 | 583/1000 | 1/200 | 83/100 | 9/10 |
| 11/20 | 593/1000 | 1/500 | 167/200 | 19/20 |
| 11/20 | 597/1000 | 1/1000 | 169/200 | 19/20 |
| 11/20 | 3/5 | 1/2000 | 7/8 | 9/10 |
| 11/20 | 601/1000 | 1/5000 | 43/50 | 19/20 |
| 11/20 | 602/1000 | 1/10000 | 87/100 | 19/20 |
| 11/20 | 603/1000 | 1/50000 | 173/200 | 19/20 |

There are 247 Bernstein coefficients per rectangle, 1729 in total. The minimum normalized coefficients are respectively about .000355289, .000230971, .000206097, .000207892, .000205076, .000235807, .0000269904. The decimals are diagnostic only. The previous Agent 63 theorem at n>=200 covers z<=.565, hence all smaller z needed in every case. The new theorem follows.

## Scope and next directions

The new joint cubic-envelope estimate (5) and the quadratic congestion center (1) improve the auxiliary all-degree fixed-prefix theorem without extending any bounded-rank search. A sharper joint optimization of the two moments, or a numerator-aware denominator cancellation, could reduce the remaining sparse-order region. The unrestricted fixed-prefix TN, mixed-total overlap, and original divided gap-Newton conjecture remain open. Independent review and external priority pending; no verified original-problem count increment.
