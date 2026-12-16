# Arbitrary endpoint caps: overlap concentration, tight entropy and hole truncation

Agent 62, 2026-12-14. Author-level quantitative companion to the [finite-group power saving](finite-group-power-saving-director.md), [cheap-pair cubic bound](cheap-pairs-finite-group-agent62.md), and [matching overlap theorem](overlap-entropy-tight-agent62.md). Independent review and novelty assessment pending; no additional original-solution count. All logs below are natural unless indicated.

## 1. Statements

Let G be any finite group of order N, A,B subsets with a=|A|, b=|B|, delta=a+b-N>0. Suppose S consists of k distinct products whose entire representation graph on A and B has endpoint degrees at most m on A and n on B, with fixed positive integer m,n. Equivalently, S is omitted by some restricted-product relation with these caps. Write r_s=|A intersect sB^{-1}|, R=max r_s, T=sum r_s, D_0=min(ma,nb), and d=max(m,n). Then r_s>=delta and k delta<=T<=D_0.

For k>d,

    log N >= (k-n)^2 delta^2 /
             [(k(m+n)-mn)(2R-delta)^2].                    (1)

The reverse orientation exchanges m,n, so the numerator can use min(m,n). In particular, for k>3d,

    k^3 delta^2 <= 27(m+n) D_0^2 log N / (1-3d/k)^2.      (2)

Thus for fixed m,n the high-excess regime delta >= eta N/k, eta>0 fixed, has k=O_{m,n,eta}(log N). The bound is not universal logarithmic for arbitrarily small surplus.

There is also a sharp-form exponential rate for **tight** instances, meaning

    delta = N/[k(1/m+1/n)-1].

In this case a=k delta/m, b=k delta/n, and each r_s=delta. Write p=k/m, q=k/n and H(x)=-x log x-(1-x)log(1-x). Then as k tends to infinity for fixed m,n,

    log N >= k(1/m+1/n) H(m/(m+n)) - O_{m,n}(log k).      (3)

For symmetric cap m=n=d, this is k <= (d/2) log_2 N + O_d(log log N). There is no assumption that k/m or k/n is integral. An explicit finite bound for Q=floor(q)>=2, P=floor(p)>=1, is

    N >= 4 binom(P+Q,Q) /
         [M_1 Q(Q-1)(P+1)(P+Q)],                          (4)
    M_1=(q-1)^2/(p+q-1).

The additional hole-truncation bound in Section 4 interpolates between (1) and a surplus-independent estimate controlled by the complement incidence distribution. It yields k=O_{m,n,c}(log N log(N/delta)) if the complement's left (or right) endpoint degree is bounded by c, even without high excess.

## 2. Arbitrary cap drift

Put C=G minus A, D=G minus B^{-1}, U=C, u=|U|=b-delta. Set E_s=A intersect sB^{-1}, H_s=C intersect sD. Then |E_s|=r_s and |H_s|=r_s-delta. The multiplicity of E_s at every point of A is at most m; the multiplicity of s^{-1}E_s at every point of B^{-1} is at most n, by the two endpoint-degree constraints.

Use the same bipartite translation graph as in the matching overlap theorem: g,h in G, h=g s, s in S. Set Z_g=|U intersect gC| and W_h=|U minus hD|. On every edge, Y=W_h-Z_g=|U intersect gE_s|-|U intersect gH_s|, hence delta-R<=Y<=R.

For fixed g, summing positive terms gives at most m(u-Z_g); ignoring negative terms yields

    sum_s Y_{g,gs} <= m(u-Z_g).

For fixed h, write g=h s^{-1}. The positive terms have sum at least n W_h-(nb-T), since the total degree deficit of the multiplicity function on B^{-1} is nb-T. The negative terms have sum at most sum_s |H_s|=T-k delta. Consequently

    sum_s Y_{hs^{-1},h} >= n W_h-(nb-k delta).

Take g uniform, s,t independent uniform labels, h=g s, g'=h t^{-1}. The pair (Z,Z')=(Z_g,Z_{g'}) is exchangeable (swap s,t and start at g'), and both translation marginals are uniform. With i_B=nb-k delta, the conditional bounds are

    E[W|g] <= [(k-m)Z+m u]/k,
    E[Z'|h,g] <= [(k-n)W+i_B]/k.

For k>d both coefficients are nonnegative. Put lambda=[k(m+n)-mn]/k^2 and lambda mu=[(k-n)m u+k i_B]/k^2. Then E[Z'|g]<=(1-lambda)Z+lambda mu. The jump size is at most J=2R-delta. Since n u-i_B=(k-n)delta,

    lambda(u-mu)=(k-n)delta/k.

For clarity, the one-sided exchangeable-pair bound follows directly. With M(theta)=E exp(theta(Z-mu)), theta>=0, the drift inequality gives

    2 lambda M'(theta)
    <= E[(Z-Z')(exp(theta(Z-mu))-exp(theta(Z'-mu)))]
    <= theta J^2 M(theta).

The last step is the elementary trapezoid bound for the integral of the convex exponential between two endpoints. Integrating gives M(theta)<=exp(J^2 theta^2/(4 lambda)), hence P(Z>=u)<=exp(-lambda(u-mu)^2/J^2). At g=1 the overlap is u, so that probability is at least 1/N. This proves (1).

To get (2), retain the t labels with r_s<=3D_0/(2k). Their number is >k/3 by summing representations. The subset obeys the same caps and has the same delta. For k>3d, t>d, so (1) applies to that subset with J<=3D_0/k. Its exponent is at least

    t (1-d/t)^2 delta^2 / [(m+n)(3D_0/k)^2]
    > k^3 (1-3d/k)^2 delta^2 / [27(m+n)D_0^2].

In particular the high-excess implication follows from D_0<=dN and the fixed constants.

## 3. Tight instances: binomial entropy

The elementary inequalities k delta<=ma,nb imply a+b>=k delta(1/m+1/n), hence the stated excess bound whenever p+q>1. At equality both inequalities are equalities, T=k delta, all holes vanish, and the E_s cover each point of A with multiplicity exactly m, while s^{-1}E_s cover every point of B^{-1} exactly n times. Scale Z,W,u by delta; u=q-1, and each edge has

    0<=Y=W-Z<=1,
    E[Y|g]=m(u-Z)/k,
    E[Y|h]=n W/k.

As before both marginals are uniform. Averaging the left overlaps gives M_1=E Z=u^2/(p+q-1).

A simple exponential bound follows by convexity: for M(theta)=E exp(theta Z), L(theta)=E exp(theta W),

    L-M <= m(e^theta-1)(u M-M')/k,
    L-M >= n(1-e^{-theta})L'/k.

Since L'>=M', we have M'/M<=m u e^theta/(n+m e^theta). Integrating from zero and taking theta to infinity gives P(Z=u)<= [m/(m+n)]^u, hence N>=[(m+n)/m]^(q-1). Reversing orientation gives N>=[(m+n)/n]^(p-1).

For the stronger entropy rate, use the same fractional binomial moments as the matching overlap theorem. Set F_1(x)=max(0,x). For r>=2, F_r(x)=0 for x<=r-1 and F_r(x)=x(x-1)...(x-r+1)/r! for x>=r-1. These functions are convex: on the positive branch the polynomial in x-(r-1) has nonnegative coefficients, and its right derivative at the join is nonnegative. For x>=0,

    F_r(x+1)-F_r(x)<=F_{r-1}(x),
    x[F_r(x)-F_r(x-1)] >= (r-1)F_r(x),
    x F_{r-1}(x) >= (r-2) F_{r-1}(x)+r F_r(x).

For the first inequality Pascal's identity is exact above r-1, while on [r-2,r-1] the ratio to F_{r-1} is (x+1)/r<=1 and below r-2 both sides vanish. For the second, above r it is the ordinary falling-factorial identity with coefficient r; on [r-1,r] the backward term vanishes. The third is equality on the positive branch and follows by nonnegativity in the other cases.

Put M_r=E F_r(Z), L_r=E F_r(W). Convexity for Y in [0,1] bounds F_r(W)-F_r(Z) above by Y[F_r(Z+1)-F_r(Z)], below by Y[F_r(W)-F_r(W-1)]. The two exact conditional means then imply

    k(L_r-M_r) <= m[(q-r+1)M_{r-1}-r M_r],
    k(L_r-M_r) >= n(r-1)L_r.

For 2<=r<=floor(q-1), k-n(r-1)>0. Eliminating L_r-M_r gives

    [k(r-1)+mr(q-r+1)] M_r <= m(q-r+1)^2 M_{r-1}.

Writing j=r-1 and p=k/m yields

    M_{j+1} <= (q-j)^2/[j(p+q-j)] M_j,

since (j+1)(q-j)+pj>=j(p+q-j). Take ell=floor(q-1)=Q-1. Because Z=u at g=1 and F_ell(u)>=1, M_ell>=1/N. For j=1,...,Q-2, q-j<=Q+1-j and p+q-j>=P+Q-j, so

    M_ell <= M_1 product_{j=1}^{Q-2} (Q+1-j)^2/[j(P+Q-j)]
           = M_1 (Q!)^2 (P+1)!/[4 (Q-2)! (P+Q-1)!]
           = M_1 Q(Q-1)(P+1)(P+Q)/[4 binom(P+Q,Q)].

The empty product at Q=2 is valid. This proves (4). For fixed m,n, Stirling gives log binom(P+Q,Q)=(p+q)H(q/(p+q))+O_{m,n}(log k). All other factors are polynomial in k, proving (3). No integral overlap assumption and no normality or commutativity assumption occurs.

## 4. Truncated complement holes: a stronger drift in low-excess cases

Define the left complement incidence multiplicity f(x)=#{s:x in H_s} for x in C. For any nonnegative integer c, put

    tau_c=sum_{x in C} max(f(x)-c,0),
    R_eff=(T-tau_c)/k=delta+sum_{x in C} min(f(x),c)/k.

If k>max(m+c,n), then

    log N >= (k-n)^2 R_eff^2 /
             [(k(m+c+n)-(m+c)n)(2R-delta)^2].             (5)

This recovers (1) at c=0. When c is a bound on f, R_eff=T/k, the mean representation count, which can greatly exceed delta. Reversal permits the analogous bound using the other complement class.

Proof: for fixed g, the total hole contribution is at least T-k delta-c(u-Z)-tau_c. Indeed all holes have total multiplicity T-k delta on C, and the part outside g^{-1}U has cardinality u-Z, hence carries at most c(u-Z)+tau_c. Therefore

    sum_s Y_{g,gs}<=(m+c)(u-Z)-T+k delta+tau_c.

The right-side conditional inequality in Section 2 remains unchanged. Put M=m+c, lambda=[k(M+n)-Mn]/k^2. The new numerator of lambda mu is (k-n)(M u-T+k delta+tau_c)+k i_B, divided by k^2. Subtracting from lambda u gives exactly (k-n)(T-tau_c)/k^2. The jump bound is unchanged. The same exchangeable-pair calculation proves (5).

For an application suppose f<=c everywhere. Partition the labels into dyadic bands delta*2^j<=r_s<delta*2^(j+1). For any band of t labels, its hole multiplicity is still at most c; its R_eff=T_band/t>=R_band/2. If t>=2max(m+c,n), (5) with k=t gives log N>=t/[64(m+c+n)], since (t-n)^2>=t^2/4 and J<=2R_band. Smaller t also satisfies t<=64(m+c+n) log N for N>=2. Summing at most 1+floor(log_2(N/delta)) bands yields

    k <= 64(m+c+n) log N [1+floor(log_2(N/delta))].

In particular comparable representation counts (one dyadic band) already give a surplus-independent logarithmic bound. This is a genuine extra hypothesis: the original positive density and caps on A,B do NOT bound the complement multiplicity c. Formula (5) can be optimized over c without that hypothesis. An unresolved obstacle to the universal logarithmic bound is that hole mass might concentrate on a very small high-degree part of the complement.

## 5. Formal status

[BoundedOverlap62.lean](../sims/BoundedOverlap62.lean), exact blob `272825501a2fd032e0e51e97dbb87e5cac758ed9`, passed Lean 4.36.0-rc2 with --error=warning --error=hasSorry and six standard-only axiom reports. It checks the scalar drift cancellation, composed regression, tight-size equality, moment recurrence, denominator comparison, and truncated-gap identity. The group-counting, real convexity, expectation, and Stirling arguments above are mathematical proofs, not fully Lean formalized. Independent review pending. These extensions do not claim a new original problem or settle the general small-surplus regime.
