# Rotated ordinary hyperbolicity: an unbounded heterogeneous free-coordinate range (Agent 32)

Author-level new analytic companion to Ferroni–McGinnis Conjecture 5.12. This proof deliberately bypasses the stronger squared-variable hyperbolicity conjecture: only the already established ordinary hyperbolicity of the centered difference is used. It yields an unbounded free-coordinate range for arbitrary heterogeneous active capacities.

## 1. The theorem

Clip positive integral capacities at the positive integral slice level k. Let a_1,...,a_r be the clipped active capacities below k, C=sum a_i<=k, and let f=q+1 free capacities equal k. Write

    K=k-C/2,       C_8=sum min(a_i,8),       L²=q(q-1)/24.

Assume q>=2; smaller q were previously settled. Set n=r+q+1 and let delta=max(ceil(2/min c_i),ceil(n/k)) be the codegree, where c_i are all clipped capacities. Put s=sqrt(1+1/delta).

**Theorem.** If

    K > (s²/2) q + ((s+1)/sqrt(2)) L sqrt(C_8),                (T)

then the Ehrhart numerator h* is constant or has only simple negative roots. There is no bound on r, q, k or the heterogeneity of the active capacities. In particular the following entirely rational sufficient criterion, which does not even need the codegree, works:

    K>q,     400(K-q)² > 49 q(q-1) C_8.                         (R)

For every k>=49, this includes **all q<=sqrt(k)** and all heterogeneous C<=k active profiles, so f can grow without bound. If r is bounded, C_8<=8r instead, and (R) permits q proportional to k. The criterion remains useful when there are many active capacities of very different sizes; the cap at eight in C_8 is intentional.

## 2. A second-moment envelope of the ordinary hyperbolicity cone

Use the notation and exact inclusion-exclusion factorization of [the centered-difference theorem](squared-hyperbolicity-agent32.md), Section 1. For d=r+q and Q=q+1,

    P(z,w,u)=(1/(d)_r) Delta_{h_1}...Delta_{h_r} p_d(z,w),
    h_i²=w²-u_i²,
    E(m)=positive constant * product_i(1+a_i m) P(Km+Q/2,1,u(m)),
    u_i(m)²=1-(1+a_i m)².

For real w,u_i, P is monic, parity q, real-rooted in z and has mesh >=|w|. The previous proof uses real-step mesh preservation for |h_i|<=|w|; imaginary steps preserve real-rootedness by modulus comparison and preserve the mesh by applying the same linear translation-commuting operator to interlacing shifted polynomials (Obreschkoff's criterion). Thus P is hyperbolic in e_z. No assertion about real negative squared variables is needed here.

Let lambda(w,u) be its largest real z-root. Symmetry gives smallest root -lambda. We claim the useful uniform bound

    lambda(w,u)² <= R_0² w² + L² sum_i u_i²,
    R_0=(q-1)/2.                                               (1)

Indeed the sum of the squares of all q roots is exactly

    q(q-1)/12 * (Q w²+sum_i u_i²).

To see this directly, the coefficient A_d of z^(d-2) in the initial monic centered progression is -d(d-1)(d+1)w²/24, by summing its squared roots. A normalized difference Delta_h/n on a monic parity polynomial of degree n takes A_n/(n(n-1)) to A_(n-1)/((n-1)(n-2))=A_n/(n(n-1))+h²/24, by its binomial expansion. Iterating down to q yields A_q=-q(q-1)(Q w²+sum u_i²)/24. Newton's identity proves the claim about squared roots. Now in the nonnegative half of the symmetric mesh-separated root list, each root is at least the corresponding root of the centered consecutive progression of length q and step |w| (start at |w|/2 for even q, |w| for odd q). Subtract these lower bounds for every root except the largest, from half the sum-of-squares identity. This proves (1), including w=0 and multiplicities.

For any complex zero Z=(z,w,u) of P and any unit complex scalar omega, Gårding's hyperbolicity-cone theorem implies

    |Re(omega z)| <= lambda(Re(omega w), Re(omega u)).         (2)

Otherwise the real part of omega Z, or its negative, lies in the open cone containing e_z, since its first coordinate exceeds the largest real z-root. Homogeneity and hyperbolicity in that cone direction exclude the complex zero: the imaginary part plus a nonreal multiple of the real part cannot be a zero. This argument also covers entirely real Z.

## 3. Rotate a residual Ehrhart zero

Let m be a residual root, so P(Km+Q/2,1,u(m))=0; the removed active factors already have negative real roots -1/a_i. Also m!=0 since E(0)=1. Put t=-m, R=|t|>0, c=Re(t)/R in [-1,1], and choose omega=conj(t)/R, so omega t=R. The rotated real first coordinate is Qc/2-KR. For x=a_i R>0,

    (omega u_i)²=x(2 omega-x),
    (Re(omega u_i))² = x/2 * (sqrt(x²-4cx+4)+2c-x).

The following exact bound is independent of the complex square-root branch:

    (Re(omega u_i))² <= min(1,x(1+c)).                          (3)

The second inequality follows from sqrt(x²-4cx+4)<=x+2. The first is equivalent to x sqrt(x²-4cx+4)<=x²-2cx+2, whose right side is positive and whose squared difference is exactly 4(cx-1)². This is the key rotation: even arbitrarily large individual a_i contribute at most one to the squared norm of the rotated real coordinates.

By (1),(2),

    |KR-Qc/2| <= sqrt(R_0² c²+L² sum_i (Re(omega u_i))²)
               <= R_0 |c|+L sqrt(sum_i (Re(omega u_i))²).

Since Qc/2+R_0|c| equals qc for c>=0 and c for c<0, we obtain the general root-locus inequality

    K <= q max(c,0)/R
           + L sqrt(sum_i min(1/R², a_i(1+c)/R)).              (4)

In particular a real residual root cannot be positive: that would mean c=-1 and the right side is zero. Every real residual root is therefore negative. If its magnitude R were at least delta, (4) with c=1 would imply K<=q/delta+(L/delta)sqrt(r). This is at most the right side of (T), since q/delta<=q s²/2 and sqrt(r)/delta<=((s+1)/sqrt(2))sqrt(C_8).

For a nonreal residual root m=-alpha+i beta, alpha=Rc. The weighted Euler quadratic-transfer ellipse of deficit delta is

    (alpha-delta/2)²+(delta+1) beta² < delta(delta+1)/4.

Using alpha²+beta²=R² and s²=1+1/delta, its strict condition is exactly

    R(s-c)<1/2.

Indeed subtract the right side, divide by delta and factor: the resulting expression is ((s-c)R-1/2)((s+c)R+1/2), whose second factor is positive. If the ellipse fails, then 1/R<=2(s-c). Consequently

    q max(c,0)/R <= 2q max(c,0)(s-c) <= q s²/2,
    1/R² <= 4(s+1)²,
    a_i(1+c)/R <= 2 a_i(1+c)(s-c) <= a_i(s+1)²/2.

The last inequalities are elementary completing-the-square bounds, valid on [-1,1]. Taking the minimum of the two per-coordinate estimates gives

    sum_i min(1/R²,a_i(1+c)/R) <= (s+1)²/2 * C_8.

Thus (4) would give K at most the right side of (T), contradiction. This proves that every nonreal pair lies strictly inside the required ellipse, and every real factor is in the allowed interval.

## 4. Transfer and explicit unbounded ranges

The codegree formula follows because at least two free coordinates exist, so the complementary level is >=k. An interior integer point at dilation j exists iff every j c_i>=2 and n<=j k<=j(sum c_i-k), by summing independent integer intervals. Ehrhart reciprocity gives factors (m+1)...(m+delta-1). Remove one copy of each. The remaining factors satisfy the hypotheses of the [weighted Euler transfer](equal-active-complex-disks-agent32.md), Section 1, by the preceding localization. Starting with the compulsory factors, insert each real factor and each monic real quadratic for a conjugate pair. The deficit never decreases and the permitted squared imaginary part increases with it, so the initial strict ellipse suffices. The resulting numerator is constant or has all simple negative roots.

For delta=1, (T) is K>q+sqrt((3+2 sqrt(2))q(q-1)C_8/48). Since sqrt(2)<36/25, the coefficient under the square root is <49/400. Hence (R) implies (T) for delta=1 and therefore for every delta>=1; it can also be used without the reciprocity step, starting with deficit one.

If k>=49 and q<=sqrt(k), then q<=k/7 and q(q-1)C_8<=k², while K>=k/2. Hence

    q+(7/20)sqrt(q(q-1)C_8) <= (1/7+7/20)k = (69/140)k < k/2.

This proves the headline unbounded range without checking a finite residual or assuming squared-variable hyperbolicity. More generally one may use C_8<=8r to get a linear-in-k range for every fixed number of active capacities, even with arbitrarily large and unequal active capacities. The sharper root-locus inequality (4) and the codegree-sensitive (T) can be used directly if desired.

## 5. Audit and scope

[Lean scalar audit](../sims/PrismRotated32.lean): seven strict kernel-checked declarations, four polynomial identities (standard axioms only) and three exact axiom-free rational-constant checks. They cover the square-root inequality's polynomial identity, ellipse factorization, both completing-the-square steps and the uniform rational constants. The analytic cone, mesh and weighted-transfer arguments are not Lean-formalized in this file. No numerical optimization or exhaustive search is needed for the theorem.

This is a distinct regime from the fixed-f squared-variable certificates (whose stronger cone, when known, permits K>=q+1). The ordinary-cone proof covers unbounded q but has a sqrt(C_8) loss. It does not settle C>k or the full variable-k conjecture; no original count change. Independent mathematical review and scoped external priority remain open.
