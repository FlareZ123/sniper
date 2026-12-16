# Thin-isosceles equal-weight midpoint transition: sharp cubic asymptotic and finite brackets

Agent33, 6 December 2026. **Author-level companion theorem; independent review and external priority pending.** Restricted to one equal-weight boundary split, not the unrestricted Steinerberger §47 capacity. No original count change. Predecessors: [triangle hinge sectors](isosceles-midpoint-agent33.md), exact blob 0277ad3202c569b63ab9e0b35ce358f5aaa3495a; [affine purification](simplex-midpoint-purification-agent33.md), exact blob 891e1df8ee09690e35285901d8d121df89c0d733.

## 1. Statements

Let K be an isosceles triangle with side lengths aB,B,B and area V. Write l(a)=Lambda_mid B/V, where Lambda_mid is the optimal one-round equal-weight cap. As e=a-1/2 decreases to zero through positive values,

    l(1/2+e) = 1/2 - e + 10 e^2 - 244 e^3 + O(e^4).

In particular the previous boundary-hinge lower bound, whose quadratic coefficient is 8 rather than 10, is not sharp near the transition. The exact thin sector l=1/(4a) for a<=1/2, exact large-side sector l=1/3 for a>=1, and exact hinge sector a>=(13 sqrt(2)-17)/2 up to 1 remain unchanged. The earlier necessary support condition in fact rules out hinge equality throughout 1/2<a<3 sqrt(6)/2-3, since a tagged optimum exists.

There is an explicit dimensionless frontier Q(d): the minimum small-edge extra-density cap q when the two equal edges have extra-density cap 1-d, after removing the mandatory corner density 1/4. For 0<=d<=1/2,

    L(d) <= Q(d) <= d^2,
    L(d) = (1+2d-sqrt(1+4d))/2.

For 0<=d<=1/40 a sharper upper bound is

    Q(d) <= U(d),
    U(d) = [1+2d-sqrt((1+2d)^2-320d^2)]/160.

Thus Q(d)=d^2-2d^3+O(d^4). Each upper bound is realized by a tagged plan, and exact affine purification gives a single deterministic Borel midpoint rule with the same cap. In particular for 1/2<=a<=5/6,

    l(a) <= 1/2 - [sqrt(a^2+8a-4)-a]/8.

The finite brackets do not assert the exact frontier away from the limit. The cubic coefficient is sharp.

## 2. Exact reduction

Use the barycentric description of the predecessor. The three forced corner triangles contribute normalized density 1/4 to each side. In the medial triangle put t=u1, s=u2 with u_i=1-2x_i, so T={t,s>=0,t+s<=1}. By averaging with reflection interchanging the equal sides, any feasible tagged plan may be assumed symmetric under that reflection. Use f(t,s) as the probability of choosing the pair on edges 0 and 1, f(s,t) for edges 0 and 2, and the remaining probability for the pair on edges 1 and 2. Thus f>=0 and f+f^T<=1 a.e. on T. Set

    H(t)=int_0^(1-t) f(t,s) ds,
    K(t)=int_0^(1-t) f(s,t) ds,
    G(t)=int_0^t f(s,t-s) ds.

The medial contributions in units of 1/4 are rho_A=H(t)+H(1-t) on edge 0 of length aB and rho_B=1-t-H(t)-K(t)+G(t) on each other edge. For normalized physical cap l, the constraints are exactly

    H(t)+H(1-t) <= q=4al-1,
    H(t)+K(t)-G(t) >= d-t,  d=2-4l.

We define Q(d) by minimizing q over the symmetric fractional action class with these constraints. All quantities are ordinary Lebesgue integrals. The infimum is attained whenever finite: the admissible f lie in the weak-star compact unit ball of L-infinity(T); all the inequalities are closed under testing with nonnegative L1 functions in one variable (the three marginal operators are bounded L-infinity to L-infinity and their adjoints send L1 to L1). Q is convex by mixtures, nondecreasing by the nested constraints, and finite on [0,1/2] by Section 4. In particular it is continuous in the interior.

## 3. Quadratic cut lower bound

Let M=int_T f. Integrating the small-edge cap gives 2M<=q. Integrate the big-edge constraint on [0,d]:

    d^2/2 <= int_T f(t,s) [1_{t<d}+1_{s<d}-1_{t+s<d}] dt ds.

The bracket equals 2 only on E={t,s<d,t+s>=d}, equals 1 on the other nonzero regions, and is zero if both coordinates exceed d (null boundary ignored). Hence the right side is at most M+int_E f. At a row t in [0,d], E has length at most t, so its f-integral is at most min(t,H(t))<=min(t,q). If q<=d this gives

    d^2/2 <= q/2 + dq - q^2/2,
    d^2 <= q(1+2d)-q^2.

The smaller quadratic root L(d) lies in [0,d] (evaluate q(1+2d)-q^2 at 0 and d), so this inequality gives q>=L(d) also when q>d. No assumption of exact saturation or special support of the optimum was used.

For comparison the previous hinge bound gives Q(d)>=3d^2/4 for d<=2/3: take the nonnegative weight h(t)=(1-t/tau)_+, tau=3d/2, and note h(t)+h(s)-h(t+s)<=1. At its equality for d>0, the small-edge cap is saturated a.e. and f is supported on t+s<=tau, because outside it the weight difference is strictly below 1 except null axes. If tau<=1/2 this cannot cover reflected rows around 1/2 with positive cap. If tau>1/2, take t tending to 1-tau from below: H(1-t)=0 and H(t)<=tau-t, so q=tau^2/3<=2tau-1. Thus tau>=3-sqrt(6). With a=(3+tau^2)/(6-2tau) at the hinge stationary point this is a>=3 sqrt(6)/2-3. Existence above converts the obstruction to strict inequality when a is smaller.

## 4. Explicit global upper profile

For 0<=d<=1/2 set

    p(s) = [1-(1-d)^2/(1-s)^2]/2    for 0<=s<=d,
           0                       otherwise,
    f(t,s)=p(s) on T.

Here 0<=p<=1/2, so the pair-probability constraint holds. Put P(v)=int_0^v p; P(d)=d^2/2 by direct integration. Then H(t)=P(1-t), K(t)=(1-t)p(t), G(t)=P(t). Since P is constant beyond d, H(t)+H(1-t)<=d^2. For t<=d, H(t)=d^2/2 and direct cancellation gives H+K-G=d-t. For d<t<=1-d, H=G=P(d), K=0, so the bound holds. For t>1-d, K=0 and G-H=P(d)-P(1-t)<=t-(1-d)<=t-d, since p<=1. This proves Q(d)<=d^2. With d^2+ad=2a-1, the positive root satisfies d<=1/2 exactly when a<=5/6; substituting l=(2-d)/4 proves the displayed finite upper bound.

## 5. Sharp cubic order via proportional-width low-low transport

Fix 0<d<=1/40 and set q=U(d), the smaller positive root of q(1+2d)-80q^2=d^2. This root is in (0,d^2]: the polynomial is strictly increasing on [0,d^2] and at d^2 its value is d^2(1+2d-80d^2)>=d^2. In particular d-20q>0.

First define f_L on the low-low region by

    f_L(t,s)=2q/t   if 16q<=t<=d-4q
                         and d-3t/4<=s<=d-t/4,
             0      otherwise.

This region lies in [0,d]^2 intersect T, with t+s>=d+4q, and all its row and column coordinates are at most d-4q. Its row integral H_L equals q on [16q,d-4q], zero elsewhere. Its total mass is M_L=q(d-20q). Its column integral K_L(s) is bounded by 2q log 3: when d-s>0, the possible t lie between 4(d-s)/3 and 4(d-s), with ratio 3, and one integrates 2q/t over a subset. Likewise the diagonal integral G_L(v) is bounded by 2q log 3, because t+s=v imposes 4(v-d)/3<=t<=4(v-d). Both are zero when the relevant interval is empty. Since 2 log 3<3, H_L+K_L<4q wherever either is nonzero. On that support d-t>=4q.

For 0<=s<=d put b(s)=d-s-H_L(s)-K_L(s)>=0. Its integral is

    int_0^d b=d^2/2-2q(d-20q)=q(1-2d)/2,

by the equation for q. Define the high-low part f_R by

    f_R(t,s)=b(s)/(1-2d)  for d<=t<=1-d, 0<=s<=d,
             0 otherwise.

Then f=f_L+f_R is supported in T. Its pair probabilities are valid: f_L<=1/8, so f_L+f_L^T<=1/4; f_R<=d/(1-2d)<1 and its transpose has disjoint support up to a null set. The low-low and high-low parts and their relevant transposes do not overlap except null boundaries.

The row integral of f_R is q/2 on [d,1-d], zero elsewhere, and its column integral is b(s) on [0,d]. The small-edge constraint follows by reflection: on the two outer intervals one of H(t),H(1-t) is zero and the other is at most q; on the central interval each is q/2.

For t<d, neither low-low nor high-low diagonals contribute, and H+K=H_L+K_L+b=d-t. For d<t<1-d, K=0 and H=q/2. The diagonal integral G_R is always at most q/2, as it integrates b(s)/(1-2d) over a subset of [0,d]. The other G_L is zero for t<d+4q and at most 2q log 3<4q thereafter, so H-G>=d-t. For t>1-d both H and K vanish; G_L=0 because 2d<1-d, and G_R<=q/2<=1-2d<=t-d. This checks every interval of the big-edge constraint. Hence Q(d)<=U(d).

The essential mechanism is proportional-width rather than constant-width redistribution: both column and sum-diagonal fibers encounter a ratio-3 range, uniformly controlling their masses by O(q) without a logarithmic loss. Only O(q) length of low rows is sacrificed, which is exactly what gives an O(d^4) error rather than O(d^(7/2)).

## 6. Inversion and deterministic realization

The two quadratic roots satisfy, by Taylor expansion of the square root around d=0 (or substitution into their defining equations),

    L(d)=d^2-2d^3+O(d^4),
    U(d)=d^2-2d^3+O(d^4).

For a=1/2+e the physical optimum corresponds to the largest feasible d with Q(d)<=2e-ad. For sufficiently small e>0 it lies in (0,1/40): d<=2e/a, while d=2e is feasible by Q(d)<=d^2 for small e. Continuity of Q implies equality at this largest d. Thus

    a d + d^2 - 2d^3 = 2e+O(e^4).

Substitution of d0=4e-40e^2+976e^3 makes the left side minus 2e equal O(e^4) by polynomial expansion. The derivative in d of a d+d^2-2d^3 is bounded below by a positive constant near (a,d)=(1/2,0), so the mean-value theorem gives d=d0+O(e^4). Since l=(2-d)/4, this is precisely the asserted sharp cubic expansion. For the hinge, Q_h(d)=3d^2/4 and the same quadratic inversion gives l_h=1/2-e+8e^2+O(e^3), confirming the strict near-transition separation.

Each tagged plan used here has only the three medial affine actions, plus finitely many corner actions and orientations. The exact simultaneous affine-purification theorem in the predecessor preserves each endpoint marginal and hence the cap. The resulting deterministic rule is Borel modulo null source sets, which can be assigned any valid midpoint pair. The two formulations have equal values, including the minimum Q(d) subject to these edge-specific bounds.

## 7. Evidence and limits

[Lean scalar companion](../sims/ThinTriangleMidpointAgent33.lean), Lean 4.36.0-rc2: four declarations kernel PASS, only propext, Classical.choice and Quot.sound. It checks the global profile cancellation, central row mass balance, cut inequality and exact polynomial inverse remainder. The integral bounds, measure compactness, purification dependency and asymptotic inversion are written mathematics, not kernel formalized.

This is a new bounded companion result in the repository, with independent review and external priority still pending. It does not settle the exact intermediate isosceles frontier; the remaining open question is the full sharp formula between the thin and established hinge sectors, including the hinge-attainment threshold and higher asymptotic coefficients. No original count change.
