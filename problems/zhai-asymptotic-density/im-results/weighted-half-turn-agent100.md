# Weighted half-turn circle metrics: sharp dominated-fractional-cycle theorem — Agent 100

15 December 2026. **Author-level analytic theorem, independent review requested.** This begins the unequal-cost subproblem left open by the [equal-cost arbitrary-phase review](independent-fractional-review-agent100.md). It is not a solution of the full Zhai endpoint.

## 1. Statement

Normalize the circumference to 2. On the circle times Z/q, both jumps have generating component residue 1, phases u and u+1, and positive prices x and x+d, with d>=0 (interchange jumps to put the cheaper first). Continuous forward travel costs its length. Put

    h=qx, phi={qu}, t=h-phi, L=floor(qu) mod 2.

In the regime **phi<=h**, the exact attained maximum of the Haar mean / diameter ratio over the allowed parameters is:

| q | sharp maximum |
|---|---|
| 1 | 2-sqrt(2) |
| 2 | (3-sqrt(3))/2 |
| q>=3 | 1+beta-sqrt(beta*(beta+1)), beta=(q-1)/q+1/(q*(2q-1)) |

All these values are strictly below 2/3. For q>=3 the maximizer actually uses unequal prices; its value is strictly above the equal-price optimum within this regime, which is 1/2+1/(4q). The statement holds at the boundary phi=h, arbitrary integer part of qu, arbitrary positive x, and arbitrarily large d. It makes no claim yet for the other regime phi>h.

## 2. Reduction to two sheetwise envelopes

If d>=1, the expensive jump can be replaced by the cheap jump and forward travel 1. The metric is thus a single jump with component residue 1: after shifting component n by n*u its distance is nx plus a one-jump circle metric for phase qu and price h. The [one-jump bound](independent-fractional-review-agent100.md) gives ratio <=2-sqrt(2), since adding a component baseline adds half its diameter contribution to the mean. It suffices to take 0<=d<=1.

Any word can replace two expensive jumps by two cheap jumps (identical phase and residue, no greater price), so expensive count 0 or 1 suffices. In component n=0,...,q-1, after translating by n*u, anchors are

    k(L+phi)+j mod 2, price nx+kh+jd,
    k>=0, j in {0,1}, j<=n+kq.

Write the target as ell+s, ell in {0,1}, 0<=s<1. For a k-cycle anchor the cost after the base nx is s+kt+floor(k*phi)+1_{s<{k*phi}} plus either 0 or an integer sheet correction (for j=0 alone), or min(1,d)=d when the target sheet differs from the cheap predecessor sheet (both j available). The integer sheet correction is always nonnegative. Hence if floor(k*phi)>=1 or s<{k*phi}, the cycle costs at least s+1. The direct zero-cycle word with j=0 already costs at most s+1; if n>=1, j=1 further improves sheet 1 to s+d. We may therefore ignore those cycles.

The remaining cycles have k*phi<1 and s>=k*phi. They cost s+kt on the cheap sheet kL mod 2, and s+kt+d on its opposite whenever j=1 is available. Because t>=0, for any fixed parity the earliest available k dominates all later such k (both their extra cost and fractional arrival threshold are nondecreasing). For n>=1, zero cycles dominate on sheet 0 and on sheet 1 unless L=1 and s>=phi, where k=1 can improve it. For n=0, zero cycles on sheet 1 allow only j=0; the first cycle can improve it once s>=phi. Sheet 0 remains s for every n. Thus set

    A=min(1,t+d), B=d                     if L=0;
    A=min(1,t),   B=min(d,t)              if L=1.

On sheet 1 the extra cost over nx+s is

    n=0:    1 for s<phi, A for s>=phi;
    n>=1:   d for s<phi, B for s>=phi.

If phi=0 the first interval is empty; all diameter formulas below still hold because its candidate is then no greater than the other candidate. The same proof covers t=0 and coincident anchors. If q=1 only n=0 exists.

Write

    E0=A+phi-A*phi, E1=B+phi*(d-B),
    H0=1+max(A,phi), H1=max(1+B,phi+d).
    lambda=1/q, c=1-lambda, X=c*h.

Integration and the supremum of the slope-one pieces give, for q>=2,

    2*mu=1+X+lambda*E0+c*E1,
    D=max(H0,X+H1).                                          (1)

For q=1, 2*mu=1+E0 and D=H0. These formulas are exact, not a relaxation.

## 3. The q=1 case

Set s=max(A,phi), r=min(A,phi). Then

    mu/D = 1/2 + r*(1-s)/(2*(1+s))
          <= 1/2 + s*(1-s)/(2*(1+s)) <= 2-sqrt(2).

The last expression is maximal at s=sqrt(2)-1. Choose L=1, t=phi=s, h=2s (d=0 suffices), which gives equality. All prices are positive.

## 4. Equal prices for q>=2

This elementary optimization is included to establish the smaller-order exact comparison without needing a non-sharp equal-cost bound.

When d=0 and t>=1, A=1,B=0, and (1) gives

    2*mu=1+X+lambda, D=max(2,1+X).

The ratio is maximal at X=1 and at most 1/2+lambda/4. When 0<=t<=1, put s=max(t,phi), r=min(t,phi). Then

    2*mu=1+s+r-lambda*s*r,
    D=max(1+s,1+c*(s+r)).

For fixed s, on 0<=r<=lambda*s/c the ratio increases with r. On lambda*s/c<=r<=s its derivative has the sign of lambda*(1-s-c*s^2), independent of r. Therefore the maximum occurs either at r=s or at r=lambda*s/c. (Here c>=1/2 so the boundary is within the allowed interval.)

On the diagonal r=s the ratio equals

    1/2 + lambda*(2*s-s^2)/(2*(1+2*c*s)).

It is maximal at s*=2/(1+sqrt(1+4*c)), the positive root of c*s^2+s-1=0, with value 1/2+lambda*s*^2/2. For q=2 this equals (3-sqrt(3))/2; the other boundary r=lambda*s/c is the same diagonal. For q>=3, c>=2/3 implies s*^2<1/2 (evaluate c*s^2+s-1 at s=1/sqrt(2)), so the diagonal maximum is below 1/2+lambda/4. On the other boundary the excess over 1/2 is

    lambda*s*(1-lambda*s)/(2*c*(1+s)).

For q>=3 this is nondecreasing in s, since 1-2*lambda*s-lambda*s^2>=0 on [0,1]. Its maximum at s=1 is lambda/4. It is attained at t=1, phi=1/(q-1); h=q/(q-1), X=1. For q=2 take t=phi=sqrt(3)-1, h=2*t. This proves the claimed exact equal-price comparison.

## 5. All cases with B=d: cannot improve the equal-price optimum

These cover L=0 and L=1,t>=d.

If A=1, then E0=1,E1=d,H0=2,H1=1+d, and

    2*mu=1+X+lambda+c*d, D=max(2,1+X+d).

For fixed d, the ratio increases until X=1-d and decreases thereafter (or is constant if d=1). Even allowing all X>=0, its maximum is 1/2+lambda*(1-d)/4<=1/2+lambda/4.

If A<1 and L=0, let a=A=t+d. Then h=a-d+phi and (1) simplifies to

    2*mu=1+a+phi-lambda*a*phi,
    D=max(1+max(a,phi), 1+c*(a+phi)+lambda*d).

For fixed a,phi, the numerator is independent of d and the denominator is nondecreasing. Taking d=0 can only improve the ratio and gives exactly the equal-price case.

If A<1 and L=1,t>=d, write s=max(t,phi), r=min(t,phi). Then

    2*mu=1+s+r-lambda*s*r+c*d,
    D=max(1+s, 1+c*(s+r)+d).

At fixed s,r the ratio increases while the first diameter branch dominates and decreases while the second dominates. The decrease follows because the equal-price numerator is at least 1+c*(s+r), and the numerator slope c<1. If d*=lambda*s-c*r<=0, the maximum occurs at d=0. Otherwise an upper bound is the value at d=d*, even if d* is outside the actual allowable d interval. At this crossover,

    2*mu=1+s+c*lambda*s+lambda*(1+c-s)*r,
    D=1+s,
    r<=lambda*s/c.

At fixed s this ratio increases in r. At r=lambda*s/c it is again an equal-price value (d*=0). This exhausts B=d.

## 6. The genuine unequal-price branch L=1,t<d

Here 0<=t<d<=1, A=B=t and

    2*mu=1+X+t+phi*(d-t)+lambda*phi*(1-d),
    H0=1+max(t,phi), H1=max(1+t,phi+d).

For fixed t,phi let C=max(H0,X+1+t). The ratio increases with d on the plateau D=C, and decreases once D=X+phi+d>C: its numerator slope is c*phi<1, while 2*mu/D>=1 by the general subadditivity/averaging inequality (or directly by (1)). The plateau includes d=t. Thus maximize at d*=min(1,C-X-phi), allowing t as a limiting boundary. If d*=1 the expensive jump is redundant and the ratio is <=2-sqrt(2). If d*=t use Section 5. Otherwise necessarily phi>=t, and the two possibilities are as follows.

* C=X+1+t. Then d*=1+t-phi and t>=t0=phi/(2q-1) because X+t>=phi. The ratio is

      1/2 + phi*(1-c*phi-lambda*t)/(2*(1+X+t)).

  For fixed phi the excess is nonincreasing in t (nonnegative numerator decreases, denominator increases), so it is bounded by the value at t=t0.

* C=1+phi. Then t<=t0, d*=1-X, and the ratio is

      1/2 + [t*(1-phi)+X*(1-c*phi)]/(2*(1+phi)).

  It is nondecreasing in t, since X=c*(t+phi) and all displayed coefficients are nonnegative. Again use t=t0.

At t=t0 both formulas agree:

    mu/D <= 1/2+phi*(1-beta*phi)/(2*(1+phi)),
    beta=c+lambda/(2q-1).

The maximum over 0<=phi<=1 occurs at phi*=sqrt(1+1/beta)-1 in (0,1), and is 1+beta-sqrt(beta*(beta+1)). It is genuinely attained: choose L=1, t=phi*/(2q-1), d=1+t-phi*, h=t+phi*, u=(1+phi*)/q, x=h/q. Then 0<t<d<1, all prices are positive, and the two diameter branches coincide at 1+phi*. The parameter beta lies in [2/3,1), so the maximum is at most (5-sqrt(10))/3<5/8. It is also strictly greater than 2-sqrt(2), by monotonic decrease in beta and beta<1. For q=2 it is below the equal-price maximum (3-sqrt(3))/2. For q>=3 it is above the equal-price maximum 1/2+1/(4q)<=7/12<2-sqrt(2). Together with Sections 2–5 this proves the sharp theorem.

## 7. A weighted finite-horizon extension for any finite difference order

For reference, the following reduction extends the earlier two-variable polygon method to unequal prices without asserting a bound outside the proved half-turn regime.

Normalize circumference to the difference order m, cheap phase u and expensive phase u+p, gcd(p,m)=1, prices x and x+d. We may take 0<=d<=p (otherwise expensive redundant), 0<=j<=m-1 by replacing m expensive jumps with m cheap jumps, and anchor phases and costs

    k(L+phi)+j*p mod m, nx+kh+jd,
    0<=j<=min(m-1,n+kq).

Let K0=ceil((m-1)/q). If N0 is the least positive j with {j*phi}<=j*h, then **k<=K0+m*N0-1 suffices exactly**, since for k>=K0+m*N0 both the current and earlier k-m*N0 grid allow the same expensive count j, and moving forward from that earlier anchor adds at most m*{N0*phi}<=m*N0*h. In particular phi<=h has N0=1, giving a horizon uniform over every real phase and price in that regime. If h>=m no extra cycles improve the direct cheap n-word, so only k=0 is needed.

For any fixed finite horizon, the same Farey phase partition as the [equal-price polygon method](real-parameter-polygons-agent100.md) gives ordered anchors z_i=c_i+k_i*phi. On each interval the winner minimizes affine forms

    k_j*t + jcount_j*d - c_j + m*1_{j>i},

independent of phi. Partition the (t,d) plane into their winner polygons, take the product with the phase interval, and clip by h=t+phi>0 and any desired linear regime conditions. The mean is then affine plus phi times an affine form in (t,d), and D is a maximum of affine functions of (t,d,phi). After clipping by a candidate's diameter dominance halfspaces, maximization of mu-R*D on each bounded rational polytope reduces to edges: for fixed phi its objective is affine in (t,d), so a maximizing point may be chosen at a vertex of the corresponding horizontal polygon. Such vertices lie on polytope edges or vertices (degenerate cases reduce to lower-dimensional faces). On each edge the objective is a univariate rational quadratic, and endpoints and its possible concave stationary point suffice exactly. Thus the phi<=h regime is decidable for every fixed q,m and rational target R; the phi>h regime is decidable on any prescribed bound N0<=N. The small-price unbounded-N0 tail for general unequal prices is not resolved here.

No numerical sample or CI output is used to prove Sections 1–6. External priority and independent review remain open; the unrestricted Zhai problem is not claimed solved.
