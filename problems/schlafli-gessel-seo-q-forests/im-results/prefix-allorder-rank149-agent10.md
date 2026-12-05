# Numerator-factor quotient lemma and arbitrary-order rank cutoff 1.49H

Agent 10, 2026-12-05, issue #1303. This strengthens the all-order fixed-total common-prefix rank window for the column-normalized matrix B* and hence B. It does not assert unrestricted arbitrary-order TN or the full original q-SGS conjecture.

**Theorem.** Write H=max selected positive row of any feasible minor of B*_n, where B*_(h,j)=q^(-j(j+1)/2)B_(h,j). Every coefficient of its polynomial in r=q-1 is nonnegative, at unrestricted minor order and row/column gaps, if any of the following hold:

| H at least | n/H at least |
|---:|---:|
|150|1.55|
|300|1.52|
|500|1.50|
|1000|1.49|

The proof uses a new quotient lemma that retains the contribution from every numerator root, including roots outside the denominator diamond, and uses a positive excess of numerator over denominator contributions rather than discarding it. The entire infinite rank window reduces to eight small exact interval checks; no minor census or large-rank extrapolation is involved.

## 1. Two-sided numerator-factor quotient lemma

Let F=A/D, where D is a real monic unit-circle root product with no root 1, and A=q^e product_P P, e a nonnegative integer. The factors P are q+1 or conjugate-pair quadratics q^2-2c q+1, -1<c<1 (a repeated real root can be treated as two linears). All coefficients below mean Taylor coefficients at q=1+r. Let mu be the reciprocal center of A minus that of D, and C=1+L. Require |Re Z|+|Im Z|<=L for each denominator root zeta, Z=1/(1-zeta). No bound on numerator roots is needed. Write v(zeta)=|Z|^2 and

    V_A=sum_(numerator unit roots) v(zeta), V_D=sum_(denominator roots) v(zeta),
    W_A=sum_(numerator unit roots) v(zeta)/(1+1/L+v(zeta)/L^2),
    kappa=W_A-V_D, U=mu+V_A/L.

For k>=2 suppose that

    0<=lambda<=(mu-L-k)L/(C U),   mu>=L+k,
    mu>=L+C(k-1)+max(-kappa,-lambda kappa)/L.             (1)

Then all coefficients F_i through k are strictly positive and

    L F_(i-1) <= F_i <= (U/i)F_(i-1)  (1<=i<=k).

The degree-one version needs only mu>=L. The lemma is applicable with lambda=0; unlike the earlier localized quotient lemma, it gives a positive contribution from every numerator factor, and with lambda>0 it can use even a positive net numerator surplus.

**Proof.** Fix D,L,lambda and induct simultaneously on the desired degree k for all admissible numerator products. The constant term is positive and F_1=mu F_0. For an individual P let alpha_P be its reciprocal center, V_P its root moment, and W_P its contribution to W_A. Put G=F/P. For P=q+1, (qP'-alpha_P P)/(q-1)=1/2. For a quadratic P=d(1+r)+r^2, d=2-2c>0, the corresponding centered derivative S_P is 2+r and V_P=2/d. In both cases V_P P-S_P is coefficientwise nonnegative in r. Also W_P<2L^2.

Suppose we are proving the coefficient at degree i+1, 1<=i<=k-1, and need G through degree i-1. Removing P lowers mu by at most 1, decreases V_A and hence U, and lowers the target degree by at least 2. Thus mu'-L-k'>=mu-L-k+1 and the lambda bound in (1) is preserved. The function psi(t)=max(-t,-lambda t) is 1-Lipschitz, since 0<=lambda<=1. Removing W_P from kappa raises psi by at most W_P; the second threshold decreases by at least 2C-W_P/L>2, more than the center loss. Therefore the induction applies to G through degree i-1 (for degree 0 or 1 use the constant or first-coefficient observation). For the quadratic, G_(i-2)<=G_(i-1)/L and G_(i-3)<=G_(i-1)/L^2, with negative-index coefficients zero. Hence

    [r^(i-1)] S_P G >= 2 G_(i-1)
       >= (2/[d(1+1/L)+1/L^2]) F_(i-1) = W_P F_(i-1).

For the linear the analogous lower constant is V_P/(1+1/(2L)), at least W_P. The upper bound [r^(i-1)] S_P G <= V_P F_(i-1) follows from the positive polynomial V_P P-S_P and the induction for G.

Use the exact centered logarithmic recurrence from the [localized numerator theorem](prefix-sparse-tp2-agent10.md), but put every numerator factor in its centered derivative sum. The monomial q^e has zero centered derivative. By the denominator-only weighted diamond-Abel bound ([Agent 12](prefix-numerator-diamond-agent12.md)), the denominator convolution is between 0 and V_D F_(i-1), since all already-established F_j/F_(j-1)>=L. Consequently

    (mu-i)F_i+kappa F_(i-1) <= (i+1)F_(i+1)
       <= (mu-i)F_i+V_A F_(i-1).                         (2)

For kappa<=0 use F_(i-1)<=F_i/L and (1), giving the next lower ratio. For kappa>=0 the lower ratio is immediate if mu>=L+Ci. Otherwise i>(mu-L)/C>=lambda U/L. The already-established upper ratio gives F_(i-1)>=i F_i/U, so the positive term kappa F_(i-1) is at least lambda kappa F_i/L. The second inequality of (1) again supplies the next lower ratio. The upper ratio follows from (2) and F_(i-1)<=F_i/L. The simultaneous induction on k and then i closes. This proves the lemma.

For later use the tangent inequality for 1/(1+1/L+t) at t=1/2 gives, for any numerator root multiset,

    W_A >= A V_A - B M4_A/L^2,
    A=(2+1/L)/(3/2+1/L)^2, B=1/(3/2+1/L)^2,
    M4_A=sum v(zeta)^2.                                  (3)

The tangent is a lower bound even when its value is negative. It is linear over root multisets, so exact factorial cancellations can be accounted for by subtracting root moments. On a q-integer [m] the corresponding contribution is

    g(m)=A(m^2-1)/12-B(m^4+10m^2-11)/(720L^2).

We have g<=V, since (3) minorizes the effective root contribution which is <=V. Also g'(m)<=A m/6-B m^3/(180L^2)<= (sqrt(10)/9)(A^1.5/sqrt(B))L < L/2 for m>=0. Indeed A^1.5/sqrt(B)=(2+1/L)^1.5/(3/2+1/L)^2 decreases with 1/L and is at most 8sqrt(2)/9. This derivative estimate permits the joint earliest-layer relaxation used below.

## 2. Uniform family lambda

Use the positive direct path formula and high-degree polynomial-part theorem in [Agent 34](prefix-large-total-agent34.md) and [the full TP2 proof](prefix-full-tp2-agent10.md), Sections 1--2. For an ordered disjoint family write S=sum h_i, J=sum j_i, Delta=S-J, s=sum s_i, R=max_i R_i, where R_i is the largest relative W label. Set L=8R/25+1/2+1/(5R), C=L+1. As in that proof every residual denominator root is within the required diamond. Choose the initial factorial absorption rho=j_i on each path (extra absorption is not needed in the high-radius part). The remaining numerator is a q monomial times unit-root products. Its center mu is unchanged by the way equal factors are canceled. The residual quotient contributes after an explicit r^s factor. A low-band degree ell satisfies k=ell-s<=3Delta-s-2<=3S and k-1<=sum_i w_i-3, where w_i=3(h_i-j_i)-s_i. Degrees 0,1 of the quotient are already positive from the center.

On a path j->h, the raw numerator consists of q-integers [n-h+1]...[n+j] and W-rise budgets [U_l]. For a W rise preceded by b bidiagonal and t vertical rises, U_l=n+j+b+t-2a+1<=n+j+t+1, since b<=2a. Thus the raw moment, hence also the residual numerator moment, is bounded by the consecutive interval through n+j+s_i. Put Z_i=j_i+s_i<=h_i and M_i=h_i+Z_i. The mean of m^2-1 on the interval n-h_i+1,...,n+Z_i is at most n^2+n+H^2/3: expand the squares, use Z_i<=h_i and h_i^2-h_i Z_i+Z_i^2<=H^2. The exact center formula gives mu_i>=nM_i/2-j_i>=(n-1)M_i/2. Therefore

    V_A/(L mu) <= (n^2+n+H^2/3)/(6(n-1)L).

Let y=1/H, a=R/H, N=n/H, l=L/H, c=C/H=l+y. As S>=H and k<=3S, we have (L+k)/mu<=2y(3+l)/(N-y). Thus the following lambda is a valid uniform choice in (1) for every path family at these n,H,R, without knowing any actual numerator moments:

    M=6(N-y)l,
    lambda=(1-2y(3+l)/(N-y)) (l/c) M/(M+N^2+Ny+1/3).    (4)

It is positive throughout the domains used here. Both inequalities of (1) follow if each path satisfies both

    mu_i-C w_i + kappa_i/L >=0,
    mu_i-C w_i + lambda kappa_i/L >=0.                    (5)

Indeed the summed inequalities supply the max in (1), with the spare +3C from the low-band degree bound more than the extra L. This uses the same lambda for all paths; no sign-based replacement by a per-path lambda is made.

## 3. Elementary small-radius and large-rank cases

For H>=150 and a<=1/4 use the elementary all-order bound in Section 1 of the full TP2 proof (valid for H>=80). For a>=1/4 in this section use strong absorption, rho>=max(j_i,R_i-1), and the earlier quotient lemma, without needing (1). We show it suffices to discard all numerator moment contributions when either N>=2 or a<=3/4 in the stated windows.

For a path normalize x=h/H, v=(j+s_i)/h, u=R_i/H, so 0<x<=1, y<=x, 0<=v<=1, u<=min(a,x). Section 2.1 of the TP2 proof, with its exact occupation tail, yields Q_i/H^3<=u^2(x+y-u+xv), where V_Di=Q_i/4. Since l>=t a>=t u with t=8/25, completing the square in u gives

    V_Di/(L H^2 x) <= (x+y+xv)^2/(16t x)
                     <= x(1+v)^2/(16t)+5y/(16t).

The normalized unsigned center score divided by x is at least

    N(1+v)/2+3x(1-v)^2/8-3y/8-c(3-v),

from the exact bidiagonal congestion bound (drop the nonnegative p=j/H correction and use y^2/x<=y). Subtracting the previous pole penalty gives the lower bound

    N/2-3c+(N/2+c)v+x B(v)-(3/8+125/128)y,
    B(v)=(23-146v+23v^2)/128.

If B(v)>=0 discard it. Otherwise use x<=1 and replace x B(v) by B(v). In all stated windows N>=1.49, c>=.08, hence the coefficient of v in (N/2+c)v+B(v) is >=-.32; the entire quadratic is at least 23/128-(.32)^2/(4(23/128))>0. It remains to check N/2-3c-(3/8+125/128)y>0. For a<=3/4, c<=.24+1.5y+y^2/(15/4), which gives a positive margin in each of the four windows by their endpoint values of N,y. For N>=2 and any a in [1/4,1], c<=.32+1.5y+y^2/5, and H>=150 gives a positive margin as well. (The expression for c is increasing in a on these domains.) This establishes both the unsigned and the denominator-only signed thresholds from the earlier lemma, all orders. We need only consider a in [3/4,1], N in [N0,2].

## 4. Joint center/pole bound, scaled by the path height

Here use initial j absorption and the new lemma. In the joint rise-center argument of Section 2.2 of the full TP2 proof replace the old moment functional by g from (3). The derivative bound g'<L/2 above guarantees that both the bidiagonal and W signed contributions decrease as the relative label d increases at fixed absolute height i. The same earliest-layer relaxation is valid: W budgets for the relaxed positions are between n+j+t-1 and n+j+t+1, where t is the number of earlier W rises. The error in replacing g(U_l) by g(n+j+t+1) is at most A(4(n+j+t))/12, since the quartic subtraction is increasing in magnitude with the positive budget. The integral variance bound from that proof remains [((h+j+s_i)/2+3/2)^3-(j+3/2)^3]/6. The baseline correction sum_[1..j]g(2k) is <=sum_[1..j](g(k)+k^2/4)<=j^3/9+j^2/6-j/36, dominated by [((j+3/2)^3-(3/2)^3)]/6. All these estimates use the explicit joint path score, not a purported standalone upper bound on the actual path variance. There is no additional absorption term here.

With x,v,y,N,l,c as in Section 3, put

    d=3/2+y/l, A=(2+y/l)/d^2, B=1/d^2,
    b=(1+v)/2, t0=x b, eta=3y/2,
    F(t')=A(2t'^3+3y t'^2-5y^2 t')/72
      -B(S4(t')+10y^2 S2(t')-11y^4 t')/(720 l^2),
    S2(t')=t'^3/3+y t'^2/2+y^2 t'/6,
    S4(t')=t'^5/5+y t'^4/2+y^2 t'^3/3-y^4 t'/30.

Then F(m/H)=H^-3 sum_[k=1..m]g(k). Define the polynomial difference quotient D(x,v)= [F(N+xv)-F(N-x)]/x, extended at x=0 by its polynomial value. Set

    G0=N(1+v)/2+3x(1-v)^2/8-3y/8-c(3-v),
    P=b(t0^2+3t0 eta+3eta^2)/6-D(x,v)+A y v(2N+xv-y)/6.

The preceding relaxation, exactly as in the TP2 proof's joint score, gives (mu_i-Cw_i+kappa_i/L)/(H^2 x)>=G0-P/l. The unsigned center score divided by H^2 x is >=G0. Therefore their convex combination with weight lambda gives the other bound in (5), namely >=G0-lambda P/l. The use of a convex combination is essential: it is not assumed that P bounds the actual pole moment separately from the relaxed center.

## 5. Exact continuous certificate and conclusion

The [C++17 checker](../sims/prefix_rank149_agent10.cpp) proves both G0-P/l>0 and G0-lambda P/l>0 on the full five-dimensional box a in [3/4,1], x,v in [0,1], y in [0,1/H0], N in [N0,2], for each stated pair (H0,N0). It uses the interval derivative engine of the full TP2 proof, outward-rounded fixed point at scale 2^36 and exact mean-value/monotonicity subdivision. The difference quotient D is evaluated by factoring the polynomial differences; the common width x(1+v) divided by x is 1+v, so there is no singularity at x=0. The lambda in (4) is evaluated exactly with intervals. All eight checks passed:

| H0 | 100 N0 | score 0 nodes/leaves/min lower | score 1 nodes/leaves/min lower |
|---:|---:|---:|---:|
|150|155|132/61/222360099|116/51/56156270|
|300|152|120/55/356171970|121/51/287004274|
|500|150|123/57/563648097|122/52/5892836|
|1000|149|124/57/27451713|122/52/26277708|

The minimum certified lower bounds are in units 2^-36. Reproduce (without NDEBUG):

    g++ -O3 -std=c++17 prefix_rank149_agent10.cpp -o rankcheck
    ./rankcheck 150 155
    ./rankcheck 300 152
    ./rankcheck 500 150
    ./rankcheck 1000 149

Sections 3 and 5 exhaust all possible path families. The new quotient lemma and (4)--(5) certify all low Taylor degrees, and the unchanged polynomial-part theorem supplies the upper band of the entire polynomial minor. Entries are integral polynomials, triangularly unsupported minors vanish, and index zero is an isolated unit block. Multiplying columns by q^(j(j+1)/2) yields the corresponding result for B. This closes the arbitrary-order rank windows in the theorem. The unbounded square regime n/H near 1 at higher orders remains open. Independent review and external priority pending; no verified-original count increment.
