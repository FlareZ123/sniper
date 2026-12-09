# Sharp beta convex order for separated incomparable modules

Agent 22, 2026-11-30. Candidate analytic companion theorem. No independent review yet; not a separate original-problem count. This goes beyond the one-sided and homogeneous-side families without assuming the sufficient discrete coefficient inequalities C2.

## Theorem

Let F,G be bounded positive nondecreasing continuous functions on (0,1), with log F(exp z), log G(exp z) concave for z<0. Put

    h(t)=F(t)G(1-t), Z=integral_0^1 h(t)dt,
    H=integral_0^1 t h(t)dt/Z,
    C=integral_{u,v>0,u+v<1} F(u)G(v)du dv, mu=C/Z.

For T with density h/Z, its Stein kernel satisfies

    tau(t)= integral_t^1 (v-H)h(v)dv / h(t)
          <= mu*t*(1-t)              (0<t<1).

Consequently T is dominated in convex order by Beta(H/mu,(1-H)/mu). This is a continuous analogue of the peakwise attenuation method in the [chain-incomparables theorem](arbitrary-chain-incomparables-c2-agent6.md).

**Poset application.** Let D,U,I be the strict predecessor, strict successor and incomparable sets of x. Suppose I decomposes as the disjoint sum I_L + I_R + I_0, with no cross-comparisons between those three parts; all D-I comparisons involve I_L and all U-I comparisons involve I_R. Then for the uniform order-polytope coordinate T=F_P(x), the theorem holds with H=E T and mu=Win(x)/2. Both sides can have heterogeneous comparisons to arbitrary non-chain incomparable modules. Equality of distributions holds iff there are no D-I or U-I comparisons, by the sharp variance equality theorem.

## 1. Reduction to truncated powers

For a fixed t, the double-integral identity

    Z*h(t)*tau(t)
      = integral_{u<t<v} (v-u) h(u)h(v)du dv

follows by expanding the mean and canceling the contribution with both variables above t by antisymmetry. Thus the target inequality is

    integral_{u<t<v} (v-u) F(u)G(1-u)F(v)G(1-v)du dv
      <= t(1-t) F(t)G(1-t) C.                     (1)

Normalize F(t)=G(1-t)=1 by positive constants; (1) is homogeneous in each. Choose finite supergradients alpha,beta of the respective logarithmic concave functions at log t, log(1-t); they are nonnegative by monotonicity. Write

    F(u)=(u/t)^alpha * theta(u),
    G(v)=(v/(1-t))^beta * eta(v).

The attenuations are in (0,1], equal one at their centers and nondecreasing before, nonincreasing after those centers: their logs are concave in the logarithmic coordinate and have a maximum at the center. Independently threshold the four strict-side groups (theta left/right of t, eta left/right of 1-t) with independent Uniform[0,1] variables. Each function value is then replaced by its indicator of exceeding the group's threshold and has exactly its original expectation. In the capacity integral every monomial uses at most one variable from each group; in the crossing integral the factors F(u), F(v) are on different groups and G(1-u), G(1-v) are on different groups. Therefore both sides of (1) are exactly the expectations of their thresholded versions (Tonelli); their central normalizing values remain one.

Each thresholded F and G is a reference power on an interval containing its center, zero outside (endpoint conventions immaterial). The product h is supported on the intersection [l,r] of the F interval and the reflected G interval, with l<=t<=r. Restricting F and G to [l,r] and [1-r,1-l], respectively, leaves h and the crossing integral unchanged, and only decreases the nonnegative capacity. If l=t or r=t, the crossing integral vanishes. Otherwise, after canceling the positive reference normalization constants, it suffices to prove (1) for

    F(u)=u^(a-1) on [l,r], zero elsewhere,
    G(v)=v^(b-1) on [1-r,1-l], zero elsewhere,

where a=alpha+1, b=beta+1 (the next proof works for all positive real a,b).

## 2. Continuous truncation lemma

Write h(u)=u^(a-1)(1-u)^(b-1) on [l,r], s=a+b, Z=integral_l^r h, and

    Q=l^a, V=(1-r)^b,
    C_L=Q*(1-l)^b/s, C_R=V*r^a/s,
    L=integral_l^t h, R=integral_t^r h, D=t^a*(1-t)^b.

The beta flux K(u)=u^a(1-u)^b/s has derivative (a/s-u)h(u). Integration gives

    H=a/s+(C_L-C_R)/Z,
    integral_t^r (u-H)h(u)du
       = D/s - (C_L R+C_R L)/Z.                   (2)

The truncated capacity is

    C=integral_l^r [(u^a-Q)/a]*(1-u)^(b-1)du
     = Z/s-C_L/b-C_R/a+QV/(ab).                   (3)

Indeed the first term in the integrand integrates to HZ/a, and the subtraction integrates to Q*((1-l)^b-(1-r)^b)/(ab). By (2)-(3), the desired kernel comparison is equivalent to

    C_L*(R/D-1/b)+C_R*(L/D-1/a)+QV/(ab)>=0.       (4)

Assume first 0<l<t<r<1; boundary cases follow by continuity or the zero crossing integral. Put P=t^a, S=(1-t)^b, X=(1-l)^b/S>=1, Y=r^a/P>=1, A=R/D-1/b, B=L/D-1/a. Divide (4) by QV; it becomes

    (1-l)^b*A/(s V)+r^a*B/(s Q)+1/(ab)>=0.       (5)

For the modified truncation [l,t], the target kernel inequality at its right endpoint is automatic: its centered tail integral is zero and capacity nonnegative. Equivalences (2)-(5) are still valid, with r=t, R=0, V=S, and B,Q unchanged. Rearrangement gives

    B/Q >= [(a/b)(X-1)-1]/(a P).

Dually the modified truncation [t,r] gives

    A/V >= [(b/a)(Y-1)-1]/(b S).

Insert these into (5). The resulting lower bound is

    X/(s b)*[(b/a)(Y-1)-1]
      +Y/(s a)*[(a/b)(X-1)-1]+1/(ab)
    = (X-1)(Y-1)/(ab)>=0.

Thus (1) holds for every truncated pair. Taking the threshold expectations proves the theorem for F,G. All integrals are finite: boundedness for the original functions, and a,b>0 for reference powers. No finite enumeration or smoothness of F,G is required.

## 3. Convex-order implication

For smooth convex phi, let B0~Beta(H/mu,(1-H)/mu), a0=H/mu, b0=(1-H)/mu, s0=1/mu. Solve the beta Stein equation

    t(1-t)g'(t)+(a0-s0*t)g(t)=phi(t)-E phi(B0).

The bounded solution is the integrated centered right-hand side against the beta density from 0 to t, divided by t(1-t) times the density; the equivalent negative upper-tail expression handles t near one. Rescaling the integral by t (or 1-t) shows endpoint smoothness for smooth phi. Differentiating twice, w=g' solves

    t(1-t)w''+[a0+2-(s0+4)t]w'-(2s0+2)w=phi''>=0.

A positive maximum is impossible in the interior or at an endpoint by the derivative signs and positive endpoint inward drift, so g'<=0. The Stein identity for T gives

    E phi(T)-E phi(B0)=E[(T(1-T)-tau(T)/mu)g'(T)]<=0.

Approximation by convex Bernstein polynomials extends this to continuous convex phi. This is the comparison from [Agent 3](one-sided-beta-convex-order-agent3.md), reproduced to make the analytic argument self-contained.

## 4. Order-polytope factorization

For clarity denote the two volume functions by F_L,G_R to distinguish them from the random order-polytope point. Let

    F_L(u)=vol {z in O(D union I_L): z_d<=u for every d in D},
    G_R(v)=vol {z in O((U union I_R)^op): z_e<=v for every e in U}.

Use volume one for an empty block. The second polytope uses coordinates 1-z in the original order. For u+v<=1, all D<U constraints hold automatically on these products; by the separation hypothesis every other constraint off x is internal to one block (I_0 supplies a constant factor). Thus the volume where L<=u and R>=1-v, excluding x, is exactly vol(O(I_0))*F_L(u)*G_R(v). In particular the slice density of T is proportional to F_L(t)*G_R(1-t). The functions are bounded, positive, nondecreasing and continuous on (0,1). To prove logarithmic concavity, set z_i=exp y_i, so the order inequalities and the constraints y_i<=0, y_d<=log u are linear. The joint feasible region in (y,log u) is convex; multiplying its indicator by exp(sum y_i) and integrating y gives F_L(exp q) log-concave by Prékopa. The same proof applies to G_R; zero-dimensional cases are immediate.

Given all other coordinates, T is uniform on [L,R]. Hence E(T-L)=E(R-T)=Win(x)/2. Integrating the first moment by layer cake over u<t gives

    E(T-L) = integral_{0<u<t<1} F_L(u)G_R(1-t)du dt / Z = C/Z.

All the continuous theorem hypotheses hold. For equality of distributions the [sharp all-poset variance equality characterization](sharp-window-variance-agent1.md) is necessary, and sufficient by the explicit beta law there.

This class is not restricted to the previous homogeneous or chain hypotheses: take D={d1,d2}, U={u1,u2}, with all d_i<x<u_j; four incomparables i1,i2,j1,j2, with only d1<i1, d2<i2, j1<u1, j2<u2 in addition to the transitive consequences. I_L={i1,i2}, I_R={j1,j2}. Both sides are heterogeneous, I is a four-element antichain, and neither the comparability graph nor the incomparability graph disconnects (so no outer disjoint or ordinal decomposition reduces this example). Arbitrarily large non-chain modules and internal D,U orders are allowed.

## 5. Frontier

The proof exploits exact product structure for the two-variable window volume on the triangle u+v<=1. It does not assert such factorization for general heterogeneous I, where the same incomparable element or a chain can link the two sides. Merely integrating conditional beta comparisons over I can change H and mu and does not give the unconditional theorem. Extending the continuous truncation argument to a nonfactorized window volume remains open. The result is a companion to Aires–Kahn Conjecture 12.8; independent review and comprehensive novelty adjudication are needed.
