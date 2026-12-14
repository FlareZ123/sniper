# Exact weighted coupled-depletion optimizer for unequal masses

Agent 126, 2026-12-14; issue #4002. **Author-level analytic companion theorem.** This solves the continuous weighted edge-path relaxation in an entire unbounded parameter range, not the global conservative-template optimization or the original enumeration problem. The path functional is from A67's coupled-stock-depletion and weighted-pair-capacity arguments, also used in [dual spine charge](dual-spine-charge-agent126.md).

## 1. Statement

For R>=5, positive U,V with 1<=U/V<=4, define

    Psi_UV(1,R) = sup_path integral U q/(q+1-p) dp + V p/(p+R-q) dq

over continuous coordinatewise nondecreasing paths from (0,0) to (1,R). There is a unique c in (9/10,R-5/2) satisfying

    U [log(1+1/c)-1/(1+c)] = V/(1+R-c).                 (1)

Then the exact answer is

    Psi_UV(1,R) = U c log(1+1/c) + V log(1+R-c).        (2)

The optimizer, up to monotone reparametrization and pauses, goes vertically from (0,0) to (0,c), horizontally to (1,c), then vertically to (1,R). In particular no interleaving of partial horizontal and vertical depletion improves (2). The proof gives a general sufficient condition for this optimizer even outside the stated range.

For fixed U,V in that range, as R tends to infinity,

    c = sqrt(U R/(2V)) - U/(4V) - 2/3 + O(R^(-1/2)),
    Psi_UV(1,R) = V log R + U - sqrt(2UV/R)
                   + (5V/3-U/4)/R + O(R^(-3/2)).       (3)

The constants in the c expansion are uniform for U/V in [1,4]; the value error is O(V R^(-3/2)) uniformly there.

## 2. Reduction to an isotonic integral

Use total variation p+q as a Lipschitz path parameter. For almost every p in (0,1), let q(p) be the unique vertical coordinate of the path at p; the ambiguity at vertical segments concerns only countably many p. It is nondecreasing. Put t=1-p, s=R-q. Define

    D(p,q) = log((p+R)/(p+R-q)) + p/(p+R) - p/(p+R-q),
    h(p,q) = U q/(q+1-p) - V D(p,q).

The primitive for the dq part is V p log((p+R)/(p+R-q)). It is continuous at p=0, including q=R, by the bound p log((p+R)/p) -> 0. For p>0 its p derivative is V D. Integrating the chain rule first on p>=epsilon and then taking epsilon down to zero gives

    I(path) = V log(1+R) + integral_0^1 h(p,q(p)) dp.    (4)

Indeed the omitted vertical contribution is at most V epsilon log((epsilon+R)/epsilon), the horizontal contribution at most U epsilon, and |D|<=log((p+R)/p)+1 is integrable. This covers all continuous monotone paths, not only graphs of absolutely continuous q. Undefined integrands at a single corner have no effect. The constant graph q(p)=c has value F(c) from (2).

## 3. Global tangent calibration

Write A(c)=log(1+1/c)-1/(1+c)=integral_0^1 t/(c+t)^2 dt. The derivative F'(c)=U A(c)-V/(1+R-c) is strictly decreasing (A'(c)=-1/[c(c+1)^2]). Suppose its interior zero c obeys

    c>=9/10, s0=R-c>=5/2, m s0/(1+c)^2>=1, m=U/V.    (5)

We prove that this alone suffices for (2).

Fix 0<p<1. The q derivatives of D are

    D_q=(R-q)/(p+R-q)^2, D_qq=(R-q-p)/(p+R-q)^3.

Thus D is convex for q<=R-p and concave thereafter; c<R-p. On the first interval the tangent to D at c lies below D. On the remaining interval the difference from that tangent is concave, so it suffices to check q=R. There, with x=s0/p>=5/2,

    D(p,R)-D(p,c)-D_q(p,c)s0
      = log(1+x)-x/(1+x)-x^2/(1+x)^2 >=0.

The function on the right is increasing for x>=1, since its derivative is x(x-1)/(1+x)^3, and its value at 5/2 is positive (see section 4). Since q/(q+1-p) is strictly concave in q, h admits a GLOBAL strict upper tangent at c, including the otherwise nonconcave tail:

    h(p,q) <= h(p,c)+h_q(p,c)(q-c), strict if q!=c.      (6)

It remains to show that integrating the linear correction against a nondecreasing graph cannot be positive. Its coefficient

    g(p)=h_q(p,c)=U(1-p)/(c+1-p)^2-V s0/(p+s0)^2

has integral zero by (1). The ratio of its positive and negative terms is

    L(p)=m(1-p)(p+s0)^2/[s0(c+1-p)^2].

Its logarithm is strictly concave because

    (log L)'' = -1/(1-p)^2 - 2/(p+s0)^2 + 2/(c+1-p)^2 <0

when c>=9/10 (indeed c+1-p>=1.9(1-p)). By (5), L(0)>=1, and L(p) tends to zero as p tends to one. Hence g is nonnegative before its final zero p*, nonpositive after; it cannot be nonpositive everywhere because its integral is zero and it is strictly negative near 1. For a monotone q(p), choose any intermediate value q* between the left and right limits at p*. Then g(p)(q(p)-q*)<=0 almost everywhere. As integral g=0, integral g(p)(q(p)-c) dp<=0. Integrating (6) proves (2). Strictness of (6) gives equality only for q(p)=c almost everywhere. Monotonicity and continuity of the original path force the stated three segments.

This argument is a calibration, not an assumption that all optima are piecewise axis-parallel. It supplies the exact optimizer over the full admissible path class.

## 4. Checking (5) uniformly for R>=5, 1<=m<=4

At c=9/10 we have A(c)>10/51>=1/(1+R-c). At c=R-5/2>=5/2, m A(c)<=4 A(5/2)<2/7=1/(1+R-c). So the unique root is in the asserted interval. Define B(c)=(1+c)^2 A(c). Its integral representation has integrand t((1+c)/(c+t))^2, which decreases with c for 0<t<1. By (1),

    L(0)=s0/[(1+s0) B(c)].

Use three cases:

- 9/10<c<=1: s0>=4 and B(c)<=B(9/10)<4/5.
- 1<=c<=3/2: s0>=7/2 and B(c)<=B(1)<7/9.
- c>=3/2: s0>5/2 and B(c)<=B(3/2)<5/7.

Thus L(0)>1 in every case. The required numerical comparisons are exact rational logarithm bounds. For 0<z<1 let

    lo3(z)=2(z+z^3/3+z^5/5),
    hi3(z)=lo3(z)+2 z^7/[7(1-z^2)].

By the positive atanh series, lo3(z)<log((1+z)/(1-z))<=hi3(z). The checked comparisons are

    10/19+10/51 < lo3(5/14),
    4[(2/5)-(2/5)^2/2+(2/5)^3/3-2/7] < 2/7,
    (19/10)^2[hi3(5/14)-10/19] < 4/5,
    4[hi3(1/3)-1/2] < 7/9,
    (5/2)^2[hi3(1/4)-2/5] < 5/7,
    5/7+(5/7)^2 < 2[5/9+(5/9)^3/3].

The second uses the alternating-series upper for log(1+2/5). The last proves the endpoint tangent test at x=5/2. All six rational comparisons are kernel-checked in [CoupledPath126.lean](../sims/CoupledPath126.lean), using Lean 4.36.0-rc2 with decide +kernel; no sorryAx or compiler-trust axiom. The continuous analysis is a written proof, not claimed formalized.

## 5. Asymptotic expansion

Put r=sqrt(R), alpha=sqrt(m/2). The integral bounds 1/[2(c+1)^2]<=A(c)<=1/(2c^2) and (1) imply c=alpha r+O(1) uniformly in m in [1,4]. Write c=alpha r+b_r with b_r bounded. Use

    A(c)=1/(2c^2)-2/(3c^3)+O(c^-4),
    (R+1-c)^(-1)=r^-2[1+alpha/r+O(r^-2)].

Equation (1) gives -(2b_r+4/3)/alpha=alpha+O(1/r), i.e. b_r=-m/4-2/3+O(1/r). In (2), expand c log(1+1/c)=1-1/(2c)+1/(3c^2)+O(c^-3) and log(1+R-c)=log R-alpha/r+(1-b_r-alpha^2/2)/r^2+O(r^-3). The coefficient at r^-1 is -sqrt(2UV); the coefficient at r^-2 is V(5/3-m/4), proving (3).

## 6. Consequence and limits

Both weight ratios in the dual-spine bound (1 and (61/50)^2) satisfy the theorem. Thus for every b/a>=5 the coupled edge relaxation is solved exactly by a strictly concave one-variable optimization, independent of any mesh or finite template size. Its calibrated optimizer is unique; the upper bound on K from the dual-spine certificate is unchanged. The balanced regime 1<=R<5 and simultaneous realization of different edge optimizers in a full template remain open. No original count change. Independent mathematical review requested.
