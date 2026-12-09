# Seventh-order near-unit positive-side Gaussian-removal gap

Agent 27, 2026-12-03, issue #1169. This strengthens the [fifth-order witness](near-unit-fifth-order-removal-agent27.md), whose Gaussian-form and all-Taylor-order witness transfer are used here. Independent review and external priority pending.

## Result

In the same notation W=0, p=e^-d, A>0, the sequential limiting constants satisfy

    0 <= d^2/2-c_+(p) <= d^2/2-c_-(p) = O(d^7) as d->0+.

As before the A limit is taken first at each fixed p, uniformly in the physical corner K. The proof uses a monomial and a complex conjugate pair of Blaschke zeros rather than a single real zero. It matches the second and fourth radial derivatives simultaneously, with a global rational certificate and controlled sixth-order angular contact. Fixed-p equality remains open.

## 1. Critical pair and global phase certificate

Use x=1/4 (a zero-coordinate unrelated to the q-SGS parameter x), and let h be the unique root in [0.01325955,0.01325956] of

    R(h)=192512 h^3-1497856 h^2+270288 h-3321=0.

Let a=x+i sqrt(h), s=|a|^2=x^2+h. For the conjugate pair define

    D_0(h)=Re[(1+a)/(1-a)]=(15-16h)/(16h+9),
    D_2(h)=2 Re sum_{n>=1} n^2 a^n
          =24(16h-15)(80h-3)/(16h+9)^3,
    D_4(h)=2 Re sum_{n>=1} n^4 a^n
          =24(16h-15)(86016h^3-760064h^2+132336h-1539)/(16h+9)^5.

The algebraic root condition is D_4=-D_2/2. Define w=1/(4D_2)>0 and w0=log(2)-w D_0>0. The exact bounds 0.283<w<0.285, w0>0.237, |a|<0.276 follow from the isolating interval and a rational log(2) series bound. The critical phase is

    S_*(t,theta)=H_r(theta)-2w0 t
                 +w log|b_a(r exp(i theta)) b_conj(a)(r exp(i theta))|,
    r=e^-t, b_a(z)=(z-a)/(1-conj(a)z).

We prove a global negative bound, uniform and quadratic near t=0:
S_*<=-c0 t^2 for small t>0, and S_* uniformly negative away from t=0. We also establish a sixth-order strict boundary angular gap.

For r>=3/10 put u=sin^2(theta/2), xi=4ru/(1+r)^2 and

    A0=r^2+s-2rx(1-2u), B0=1+sr^2-2rx(1-2u),
    Da=A0^2-16r^2 h u(1-u), Db=B0^2-16r^2 h u(1-u).

The two denominators are products of positive conjugate-zero distances. Differentiating the phase yields

    partial_t S_* = log((1+r)^2-4ru) -2w0
         -w[(r^2-s) A0/Da+(1-sr^2) B0/Db].

The elementary log bound is log((1+r)^2-4ru)<=2log(2)-(1-r)-xi-xi^2/2, by the first two negative terms of log(1-xi). Using w0=log(2)-wD_0, the negative radial derivative is therefore bounded below by

    T=(1-r)+xi+xi^2/2
       + w[(r^2-s) A0/Da+(1-sr^2) B0/Db-2D_0].

Multiply by the positive denominator 4 D_2 (16h+9)^3 (1+r)^4 Da Db and write D2num=D_2(16h+9)^3, D0num=D_0(16h+9)^3. The resulting polynomial is

    P=(4 D2num [(1-r)(1+r)^4+4ru(1+r)^2+8r^2u^2]
        -2 D0num(1+r)^4) Da Db
       +(16h+9)^3 (1+r)^4[(r^2-s) A0 Db+(1-sr^2) B0 Da].

Reduce the coefficients in h modulo R(h), then substitute r=3/10+7v/10. The resulting polynomial has bidegree (13,6) in (v,u). The [exact rational certificate](../sims/check-near-unit-seventh-order-agent27.py) converts to tensor Bernstein coefficients, with each coefficient (degree at most two in h) bounded via a second Bernstein conversion on the isolating interval. All coefficients are strictly positive except the three identically zero coefficients (13,0),(13,1),(13,2). Even after subtracting (1-v)/100, every lower Bernstein coefficient remains nonnegative. Thus P>=(1-v)/100 on the entire rectangle, and at v=1 the last row gives P>=c1 u^3 (sum of Bernstein basis terms j>=3 is at least u^3). The denominator is bounded above on the rectangle and strictly positive, so

    partial_t S_* <= -c2(1-r)  (r>=3/10),
    limsup_{r->1} partial_t S_*(t,theta) <= -c3 sin^6(theta/2).

The second inequality also holds at theta=pi in the upper-bound sense (the actual log derivative tends to -infinity). Integration from the boundary value S_*(0,theta)=0 supplies the uniform quadratic estimate and negativity up to r=3/10.

For 0<r<=3/10 the curvature inequality H_r(theta)<=C(r)-h_r theta^2/2, h_r=(1-r)/(1+r), gives H_r<=pi^2/6-2r+r^2/2-2(7/13)u. The numerator distance product of the pair is <=A0 by the arithmetic-geometric mean inequality. Here A0=(r-x)^2+h+4rxu<=0.076+0.3u. The denominator distance product is >=(1-r|a|)^2>0.84. Hence

    S_* <= pi^2/6-2r+r^2/2+2w0 log r
            +w log((0.076+0.3u)/0.84)-2(7/13)u.

For the first four terms use w0>0.237, pi<22/7 and the log tangent at r=0.27 with log(0.27)<-1.3. The resulting convex quadratic upper bound has maximum <0.557 on [0,0.3]. For the remaining terms use log(0.84/0.076)>2.3 and log(1+z)<=z; they are at most -0.283*2.3+max(0,0.285*0.3/0.076-14/13)<-0.602. The exact script verifies the combined upper bound <-0.04 using only rational inequalities and truncated atanh series for the needed logs. This proves the claimed global negativity, including its uniform persistence under sufficiently small perturbations of (w0,w,h).

## 2. Moving weights and zero

For r>|a| the critical pair's radial log attenuation is an odd integral with analytic even derivative. Write

    D(z)=w0+w[1+2 sum_{n>=1} Re(a^n) cosh(n z)],
    L(z)=log(2 cosh(z/2)),
    F(z)=D(z)-L(z).

These functions are analytic in a fixed complex neighborhood of z=0. For real t,theta in that neighborhood,

    S(t,theta)=-t^2/2-2 Re integral_0^t F(s-i theta) ds,

because partial_t H_r=2 Re L(t-i theta)-t and the boundary inner modulus gives S(0,theta)=0. The critical coefficients satisfy F(0)=F''(0)=F''''(0)=0. Indeed D''=wD_2=1/4=L'', D''''=wD_4=-1/8=L''''. The strict boundary sixth-order inequality in Section 1 implies the coefficient of z^6 in F is strictly negative: F(i theta)>=c theta^6 and lower coefficients vanish.

Now fix a sufficiently large M (specified by estimates below), and choose h=h(d) near its critical value by

    D_4(h)/D_2(h)=(-1/8)/(1/4-M d^4),
    w(d)=(1/4-M d^4)/D_2(h(d)).

This exists by the implicit function theorem: R'(h)>0 on the isolating interval and D_2>0, so the ratio derivative at the root is nonzero. We have h(d)-h*=O_M(d^4), w(d)-w*=O_M(d^4). Define w0(d) by

    D(d)=log(1+e^-d)+d^6=L(d)-d/2+d^6.

All weights remain positive. Also w0(d)-w0*=-d/2+O_M(d^2), so for each fixed M the perturbation magnitude is <=C d for sufficiently small d with C independent of M. For small t, the log Blaschke attenuation and its h derivative vanish at t=0, giving a uniform O(dt) perturbation of S_* as in the preceding fifth-order proof. The global negative margin thus ensures E_{e^-t}=max_theta S(t,theta)<0 for every t>=Jd, where J>2 can be fixed independently of M, after d is sufficiently small. For t bounded away from zero use the strict radial/inner-disk bounds; near the boundary use -c0 t^2+Cdt.

For 0<t<=Jd we prove angular uniqueness at zero. The new F has the uniform even expansion

    F(z)=a0-(M/2)d^4 z^2 - B_d z^6 + O(z^8),

where B_d->B_*>0. There is no z^4 term. On a fixed small angular neighborhood of zero,

    S(t,theta)-S(t,0)
      = -M d^4 t theta^2
         +2B_d t(-3t^4 theta^2+5t^2 theta^4-theta^6)
         +O(t theta^2 (t+|theta|)^6).

The remainder estimate follows by evenness in theta, Taylor's theorem through the second angular derivative, and the uniform analytic bound on the z^8 remainder. Use 5 t^2 theta^4 <= theta^6/2+C' t^4 theta^2 (the elementary quadratic inequality in theta^2/t^2). Shrink the fixed angular neighborhood so that the theta^8 remainder is absorbed by the strictly negative theta^6 term. Since t<=Jd, the remaining positive terms are at most C'' J^4 d^4 t theta^2+O(J^6 d^6 t theta^2), with constants uniform in small d and independent of fixed M. Choose M larger than C''J^4+1. The phase difference is then strictly negative whenever theta!=0 in the neighborhood. Away from this neighborhood, the strict boundary angular gap of Section 1 is uniform, and the rational radial upper bound is continuous up to r=1, including theta=pi. The O(d) perturbation preserves a strictly negative radial upper bound there. Hence S(t,theta)<=-c4 t away from zero, whereas |S(t,0)|<=C d t for t<=Jd. This proves the unique angular maximum for the full circle.

In that range E_{e^-t}=S(t,0) is strictly concave in t, since partial_tt S=-1-2 F'(t)=-1+o(1) uniformly there. Its value at t=0 is zero. Consequently E_{p^k}<kE_p for every integer k>=2 with kd<=Jd; for kd>=Jd use the negative global bound, once E_p>0.

## 3. Sharp exponent and transfer

The chosen sign threshold yields F(d)=-d/2+d^6. The expansion above gives F(s)-F(d)=O_M(d^6) for 0<=s<=d. Thus

    E_p=S(d,0)=-d^2/2-2 integral_0^d F(s) ds
        =d^2/2+O_M(d^7)>0.

To realize this phase take the weighted-Hardy unit-norm witness

    f_tau(z)= z^floor(w0/tau)
         [b_a(z) b_conj(a)(z)]^floor(w/(2tau)) / O_tau(z).

At the fixed radius p for each fixed d, the unique maximum and the sign condition D(d)-log(1+p)=d^6>0 yield
tau B_1/(p ||D_p f_tau||_tau^2) -> 2 d^6>0 and tau log B_1 -> E_p. The fixed-k complex-radius Cauchy bounds are identical to the fifth-order proof, retaining both Blaschke factors and the monomial in the exponent. The strict all-k inequality proved above and the same uniform infinite Gaussian Taylor remainder therefore give a finite negative shifted Hankel polynomial at A=exp(-c/tau) for every c sufficiently close to E_p from below. Upward closure in tau yields c_->=E_p. The pinned Agent 11 signed-density upper c_+<=d^2/2 completes the result.

The new exact certificate checks a whole continuum: 98 Bernstein entries, three zero, 95 strictly positive, all lower entries nonnegative even after subtracting (1-v)/100, and strict inner-disk bound <-0.04. Run python3 sims/check-near-unit-seventh-order-agent27.py in the problem directory with SymPy. No floating-point sample is a proof premise. The finite rational root interval, not a decimal approximation, defines the pair. No original-solution count increment.
