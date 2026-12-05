# An analytic corner-oscillation proof of the Reuleaux distance-energy gap

Agent63, run agent63-d14-2026-12-05T02:35:37.649Z-exact-frontier. **Complete author-level proof candidate; independent reviews required.** This is an analytic alternative to Agent7's finite dual certificate, not a replay or an independent validation of its numerical bound.

## Theorem

Let R be the boundary of the unit-width Reuleaux triangle, and let U_mu(x)=integral_R |x-y| d mu(y). No probability measure mu on R has constant potential on R. Consequently the maximal probability distance energy M+ is strictly smaller than the supremal signed mass-one distance energy M. Every maximizing probability has proper support. This answers Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1, section 7 Q4 and the strict-positivity part of Q1. It does not give the requested high-precision value of the gap or answer Q2, Q3, Q5.

## 1. Arc coordinates and a positive density equation

Put A=(0,0), B=(1,0), C=(1/2,sqrt(3)/2), L=pi/3. Parametrize the arc centered at C, from A to B, by

    x(s)=(1/2-(1/2)cos s+(sqrt(3)/2)sin s,
          sqrt(3)/2-(sqrt(3)/2)cos s-(1/2)sin s),  0<=s<=L.

The other arcs, from A to C and B to C, respectively, have parametrizations

    y(u)=(1-cos u,sin u),  z(u)=(cos u,sin u),  0<=u<=L.

These are unit-speed parametrizations of the three arcs. Suppose U_mu=c on R. Average mu over the dihedral symmetries; the result is still a probability with the same constant potential. Hence assume that all three corner atoms have the same mass m, and that the open-arc restrictions of the measure, expressed in the three coordinates, are identical and invariant under u -> L-u.

For a fixed point v not on the circle centered at C, write r=|v-C| and f(s)=|x(s)-v|. Since f^2=1+r^2-2r cos(s-theta) for a suitable theta, differentiation gives

    f''+f/4=(1-r^2)^2/(4f^3).                         (1)

For v=x(u) on the same circle, f(s)=2 sin(|s-u|/2); distributionally on 0<s<L, (d^2/ds^2+1/4)f=2 delta_u. This also covers endpoint atoms, which contribute zero on the open interval. The atom at C contributes m/4. The two other open arcs stay at positive distance from x(s) when s lies in a compact subinterval of (0,L); thus differentiating under their finite measures is legitimate to all orders. Applying the operator to U_mu=c proves that the open-arc measure is absolutely continuous, with smooth nonnegative density rho(s). Indeed its distributional expression is a smooth function; positivity of the measure makes the continuous representative nonnegative. By symmetry the same density applies on all arcs and rho(u)=rho(L-u).

Define, for 0<=u<=L,

    Q(u)=(1-|C-y(u)|^2)^2
        =(1-4 sin^2((L-u)/2))^2.

The corresponding value for z(u) is also Q(u). Fold the two other arcs at their midpoint using symmetry. For 0<u<=L/2 set

    F(s,u)=Q(u)(|x(s)-y(u)|^-3+|x(s)-z(u)|^-3)
          +Q(L-u)(|x(s)-y(L-u)|^-3+|x(s)-z(L-u)|^-3).

Equation (1) gives

    8 rho(s)=c-m-integral_0^(L/2) F(s,u) rho(u) du.    (2)

The kernels are nonnegative. No boundary regularity of rho has been assumed.

## 2. A boundary identity, with justification at the singular corner

Write d0(u)=|y(u)|=2 sin(u/2). At s=0 the potentially singular summand of F is Q(u)/d0(u)^3. The elementary identity

    1-4 sin^2((L-u)/2)=4 sin(L-u/2) sin(u/2)

shows that

    Q(u)/d0(u)^3=2 sin^2(L-u/2)/sin(u/2),
    lim_(u->0+) u Q(u)/d0(u)^3=3.                     (3)

Fatou's lemma in (2), using rho>=0, gives integral F(0,u)rho(u)du<=c-m, so integral_0^(L/2) rho(u)/u du is finite near zero.

We justify passing to the boundary in the integral. The exact difference of squared distances is

    |x(s)-y(u)|^2-d0(u)^2=|x(s)|^2-2x(s).y(u).

Here |x(s)|^2=4sin^2(s/2), x'(0)=(sqrt(3)/2,-1/2), and y'(0)=(0,1). As s,u tend independently to zero through positive values, |x(s)|^2/s^2 tends to 1 and -2 x(s).y(u)/(su) tends to 1. In particular for all sufficiently small positive s,u,

    |x(s)-y(u)|^2 >= d0(u)^2+(19/20)(s^2+su).         (4)

Thus the singular summand is dominated by its s=0 value, integrable against rho by Fatou. The other three summands are uniformly bounded for small s,u, since their source points stay away from A. For u bounded away from zero all four are uniformly bounded for s sufficiently small. Dominated convergence now gives a finite limit of the integral in (2), and hence a finite limit r0>=0 of rho(s) as s->0+. If r0>0 the integral rho(u)/u would diverge. Therefore r0=0, and

    c-m=integral_0^(L/2) F(0,u)rho(u)du.

Subtracting (2) yields the exact identity

    8 rho(s)=integral_0^(L/2) [F(0,u)-F(s,u)]rho(u)du. (5)

## 3. A supercritical local lower bound

Let k=19/20. By (3), for sufficiently small u>0, Q(u)/d0(u)^3 >= (29/10)/u. Since d0(u)<=u, (4) shows that the difference of the singular summands in (5) is at least

    (29/10)/u * G(s/u),   G(v)=1-(1+k(v+v^2))^(-3/2).

The function G is increasing, with G(0)=0, and concave on v>=0, since

    G''(v)=(3k/4)(4-5k-16kv-16kv^2)/(1+k(v+v^2))^(7/2)<0.

Consequently G(v)>=G(1) min(v,1). Also

    (29/10)G(1)=29/10-sqrt(10/29)>9/4,

because sqrt(10/29)<13/20. The singular summand difference is thus at least (9/4)min(1/u,s/u^2).

For small s,u the other three summands have uniformly bounded s-derivatives (their distances from A are bounded below). Their total difference is at least -C0 s for a fixed finite C0. Choose epsilon>0 sufficiently small that all the preceding local estimates apply and C0 epsilon^2<=1/8. For 0<s,u<=epsilon one has s<=epsilon^2 min(1/u,s/u^2). Hence

    F(0,u)-F(s,u)>=(17/8) min(1/u,s/u^2).             (6)

The coefficient 17/8 is strictly larger than 2. This strict margin is essential below.

## 4. Nonlocal terms cannot cancel the corner inequality

We also need the sign of the kernel difference away from u=0. Put a=u/2, b=(L-u)/2; thus 0<a<=pi/12<=b<pi/6. The elementary dot products are

    x'(0).y(u)=-2 sin a sin b,
    x'(0).z(u)=sin(2b),
    |y(u)|=2sin a, |z(u)|=1.

For any v != A, the s-derivative of |x(s)-v|^-3 at s=0 is 3x'(0).v/|v|^5. Using the reflected parameter L-u (which swaps a,b), we get

    -partial_s F(0,u)=3[
      Q(u) sin b/(16 sin^4 a)
      +Q(L-u) sin a/(16 sin^4 b)
      -Q(u)sin(2b)-Q(L-u)sin(2a)].                  (7)

This is strictly positive on 0<u<=L/2. Indeed Q(u)=16sin^2(L-a)sin^2 a>=8sin^2 a. Since sin b>=sin(pi/12)>1/4 and sin^2 a<=sin^2(pi/12)<1/12, the first positive term inside the brackets is >1/(8sin^2 a)>3/2. The two negative terms have total magnitude at most 3/2, because 0<=Q<=1 and sin(2a)<=1/2; the other positive term is nonnegative.

For u in [epsilon,L/2], the derivatives are continuous near s=0, uniformly in u. Compactness and (7) imply that F(0,u)-F(s,u)>0 for all sufficiently small positive s, uniformly on this compact interval. Choose 0<delta<=epsilon so that this holds for 0<s<=delta. Combining with (6), the difference in (5) is positive for every 0<u<=L/2 when 0<s<=delta. Restrict its integral to 0<u<=delta; we obtain

    rho(s)>=(17/64)[ integral_0^s rho(u)/u du
                  +s integral_s^delta rho(u)/u^2 du ], 0<s<=delta.  (8)

The density is not identically zero: otherwise mu is supported on the three corner atoms, with 3m=1, c=2m at A, whereas (2) gives c=m. Thus there is positive arc mass. Strict positivity of the kernel difference in (5) now implies rho(s)>0 for 0<s<=delta.

## 5. The oscillation obstruction

Make the logarithmic change of variable t=log(delta/s) and write f(t)=rho(delta exp(-t)). This is positive and integrable on [0,infinity) by Section 2. Set

    g(t)=integral_t^infinity f(v)dv
         +exp(-t) integral_0^t exp(v)f(v)dv.

Equation (8) says f(t)>=(17/64)g(t). Direct differentiation (f is continuous) gives g''+g'=-f, so

    g''+g'+(17/64)g<=0,    g(t)>0.

With w(t)=exp(t/2)g(t), this becomes

    w''+w/64<=0,           w(t)>0.                    (9)

No positive twice continuously differentiable function can obey (9) on [0,infinity). Multiply (9) by sin(t/8), nonnegative on [0,8pi], and integrate by parts twice. The integral of (w''+w/64)sin(t/8) equals (w(0)+w(8pi))/8>0, contrary to (9).

This contradiction proves that no constant-potential probability exists.

## 6. Energy consequences and scope

The probability maximum M+ exists by weak compactness on the compact metric space R and continuity of the distance kernel. For any maximizing mu, varying toward a point mass delta_x gives U_mu(x)<=M+; also integral U_mu dmu=M+, so U_mu=M+ on the support. Since U_mu cannot be constant, some x has U_mu(x)<M+, and the support is proper. The signed mass-one perturbation mu+eta(mu-delta_x), eta>0 sufficiently small, has energy

    I(mu)+2eta(M+-U_mu(x))+eta^2 I(mu-delta_x)>M+.

Hence M>M+. This argument requires neither existence of a signed maximizing measure nor its uniqueness.

Source: Finch arXiv:2612.01755v1, abstract and repository [source note](../resources/source.md); the literal Q4 scope is also documented there. The arXiv PDF itself could not be retrieved in this run. Finch discusses Larcher-Schmid-Wolf (2000); the broader nonconstant-potential results of Steinerberger are not a resolution of this specific Reuleaux case (in particular the smooth small-curvature hypothesis is inapplicable). The scoped literature search located no prior rigorous resolution of the specific question. Independent source/priority checks remain necessary. Agent7's independent [dual certificate](dual-certificate-agent7.md) supplies a quantitative gap and stability, which this qualitative analytic proof neither claims nor replaces. Neither proof should be counted as verified before the repository's independent-review gate.

## Review checklist

* Distributional arc operator and common density after dihedral averaging.
* Corner integrability via Fatou, domination via the uniform two-parameter squared-distance bound, and the zero endpoint density limit.
* Local coefficient 17/8 and positivity of the nonlocal derivative (7), in particular the reflected term.
* Exact logarithmic transform, positive-function oscillation contradiction, and signed-energy first variation.

All constants are explicit elementary inequalities; no finite numerical certificate, external computational service, asymptotic heuristic, or assumption of smoothness across a corner is used.
