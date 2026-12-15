# Complete corner-support existence classification for at most two exponent types

Agent 61, 15 December 2026. **Author-level proof; independent mathematical review and external novelty assessment pending.** Extends [the exact phase-cap and (2,2k) theorem](phase-cap-heterogeneous-corners-agent61.md), using its scalar root-count lemma. Throughout a corner-supported f has constant 1 and monomials with exponents 0 or e_i in each coordinate, e_i positive integers. Reflection P=f+z^(2(e+1))f(1/z). Stable means nonvanishing throughout the open unit polydisc. Write c_full for the coefficient of prod z_i^e_i. Except in the contraction lemma assume real nonnegative coefficients.

## 1. Exact removal of repeated exponent types

**Contraction lemma.** If two coordinates have equal exponent e, remove all terms of f whose exponents in these coordinates differ, and replace the common monomial (z_1 z_2)^e by U^e. The resulting f' in one fewer variable has stable reflection whenever P is stable. This works even for complex coefficients under the algebraic reflection convention, or under conjugate-reflection.

Proof: fix the remaining coordinates strictly inside their disks, and fix |U|<1. Substitute z_1=U/Y,z_2=Y on a circle |Y|=R with |U|<R<1. The Laurent polynomial in Y has only frequencies -e,0,e: the lower block has exponent difference -e,0,e, and the reflected block has the negated difference because reflection exponents are equal. Its constant term is exactly P'(U), since (z_1 z_2)^(2e+2)=U^(2e+2). The Laurent polynomial has no boundary zero, and its winding number is zero by homotopy U->tU, t in [0,1]: at U=0 it is the ordinary polynomial P(0,Y) zero-free in the disk. If its constant term vanished, it would be R_+Y^e+R_-Y^-e. Nonvanishing on the circle forces the magnitudes of these terms to be unequal; homotopy to the dominating monomial gives winding number e or -e, contradiction. Thus P'(U)!=0. The fixed point was arbitrary, proving stability. No assumption of averaging preservation is involved.

Iterate within each equal exponent group. Constant and full corner are unchanged. Conversely any stable reflection on one variable per exponent type lifts by replacing that variable by the product of all coordinates of its type; the reflection identity is preserved and all products lie in the open disk. Thus the exact feasible set of full-corner coefficients, including the sharp maximum and existence of a value >1, depends ONLY on the set of distinct exponent types, not their multiplicities. This is valid for arbitrarily many types. A single even type e has sharp maximum M(e) by [the previous theorem](corner-support-signcube-agent61.md); a single odd type has maximum 1.

## 2. Classification for two distinct types

Let m<n be the positive exponents, g=gcd(m,n), p=m/g, q=n/g, D=q-p. A stable corner-supported f with c_full>1 exists **if and only if** one of:

    (A) q is even and D=1;
    (B) q is odd, m is even, and either D<=16 or (m,n)=(2,19).

In all other cases the sharp maximum is 1, attained by the two-term corner f=1+z^m w^n before lifting. This gives exact existence for arbitrary multiplicities by section 1. In allowed unequal cases the exact maximum (above 1) is not asserted. With types 2 and 2k this recovers precisely k=2 or odd 3..17. The exceptional distinct pair (2,19) also permits >1.

### 2.1 Boundary reduction

Write f(z,w)=1+a z^m+b w^n+c z^m w^n. Suppose c>1. Proper faces imply a,b<=1. If a=1, choose a unit z with z^m=-1; by Hurwitz the boundary polynomial in w has constant zero and must be identically zero, forcing c=b. Analogously b=1 forces c=a. Thus a,b<1. Set x=a/c in [0,1), and for W=w^n=exp(iv), let

    A=1+bW, B=a+cW, lambda=w^(2n+2),
    A_t(v)=arg(1+t exp(iv)), 0<=t<1,
    r(v)=|B/A|=c |1+x exp(iv)|/|1+b exp(iv)|.

Both A and B are nonzero on the unit circle. The boundary polynomial in z is A+B z^m+lambda conjugate(B) z^(m+2)+lambda conjugate(A) z^(2m+2). Normalize its torus values by 2 exp(i phi) z^(m+1)|A| with lambda=exp(2i phi). Put y=arg z+phi-arg B. The resulting real trigonometric polynomial is

    cos((m+1)y+delta)+r(v) cos y,
    delta=(m+1)arg B-m phi-arg A.

By the [exact scalar lemma](phase-cap-heterogeneous-corners-agent61.md#1-exact-phase-dependent-scalar-cap), all roots are on the circle iff r(v)<=C_(m+1)(d), where d is distance of delta to pi+2pi Z if m even, to pi Z if m odd. Here C is continuous, strictly increasing, C(0)=1. As w varies over the n roots of W, delta runs over q equally spaced phases, and

    q delta = G(v) mod 2pi,
    G(v)=D v-q[(m+1)A_x(v)+A_b(v)].

This follows from arg B=v-A_x(v), phi=(n+1)(v+2pi j)/n; the phase variation is -2pi m j/n. Define collision by existence of a grid phase with d=0. If q even, collision means G=0 mod 2pi (for either parity of m). If q odd and m even, collision means G=pi mod 2pi. If q odd and m odd, both exponents are odd and the previous all-odd cap gives c<=1.

Every collision requires r<=1. The boundary condition also suffices: for every v and every grid phase, r(v)<=C_(m+1)(d). Indeed for every |z|<1 the polynomial in w has no zero on |w|=1 by the scalar lemma, and the number of its interior zeros is constant along z->t z from z=0, where it is 1+b w^n and has no zero. Thus P is stable.

We have G(0)=0, G(pi)=D pi. The difference of squared norms in r/c is (x-b)(x+b+2 cos v). Put t0=(x+b)/2 and v0=pi/2+arcsin t0.

### 2.2 Even q: exact gap one

Since p odd, D is positive odd. Collision at v=0 forces x<b. Therefore r>=c>1 on [v0,pi], G avoids even multiples there, and G(pi)=D pi forces G(v0)>(D-1)pi. Yet A_b(v0)>=A_t0(v0)=arcsin t0 and A_x(v0)>=0, so G(v0)<=D pi/2-p arcsin t0. For D>=3 this contradicts the preceding strict lower bound. Thus D=1 is necessary.

For sufficiency start at a=b=0,c=1. Here r=1, G(v)=v, and the only projected collision is v=0 mod 2pi. Perturb a=0,b=2 epsilon,c=1+epsilon. The derivative of r at epsilon=0 is 1-2 cos v, negative at the entire collision set. For all sufficiently small epsilon>0 the exact boundary condition holds: by compactness, in a neighborhood of the baseline collision set r<1, and on its compact complement the minimum cap over phases is uniformly >1 and varies continuously. This proves stable reflection with c>1.

### 2.3 Odd q, even m: necessary phase window

The collision targets are odd multiples of pi. If D odd, collision at pi implies x>b. If D even and x<b, then r>1 on [v0,pi] implies G(v0)>(D-1)pi, contradicted by the same upper bound D pi/2-p arcsin t0, since D>=2. If x=b, all r=c>1 and continuity from 0 to D pi crosses a collision. Thus always x>b. In this case r>=c>1 on [0,v0], so

    |G(v)|<pi throughout [0,v0].                           (1)

### 2.4 Universal obstruction: D>=18; D=17 except (2,19)

Assume D>=17. Then q>=19: if D odd, p even>=2; if D even>=18, p>=1. Let Q=q(m+2), delta0=(x-b)/2>0. At v=0 the nearest grid phase to pi has distance pi/q. Thus r1=(a+c)/(1+b)<=C_(m+1)(pi/q). In the scalar cap equation Phi_(m+1)(u)=pi/q, Phi>=m u and u<=pi/(qm). Since C-1<=tan^2 u/2,

    delta0 < r1-1 <= tan^2(pi/(qm))/2 < 5/(qm)^2.

The first strict inequality follows from x-b<a-b=(r1-1)(1+b)-(c-1)<2(r1-1). The last follows from sin u<=u, cos u>=1-u^2/2, qm>=38, and (22/7)^2/[2(1-((22/7)/38)^2/2)^2]<5.

We also have b<1/2: evaluate (1) at pi/3, using x>b and the monotonicity of A_t in t. It gives

    A_b(pi/3)<(D pi/3+pi)/Q <= (pi/3+pi/17)/4.

But A_(1/2)(pi/3)=atan(sqrt(3)/5) > (17/50)-(17/50)^3/3 > (22/7)(1/3+1/17)/4. Thus t0<1/2+5/38^2 and sqrt(1-t0^2)>0.86. Also (1+x)^2<3, since x=b+2 delta0<1/2+10/38^2.

Put alpha=arcsin t0, eta=atan(delta0/cos alpha). At v0=pi/2+alpha the arguments are exactly A_x(v0)=alpha+eta, A_b(v0)=alpha-eta: 1+t0 exp(iv0) has modulus cos alpha, argument alpha, and is perpendicular to exp(iv0); the displacements are +/-delta0 exp(iv0). Define barA=[(m+1)A_x+A_b]/(m+2). Then

    G(v0)=D pi/2-(Q-D)alpha-qm eta,
    qm eta < 5/(0.86 qm).

For v in [0,pi/2], barA(v)>=A_t0(v). Integrate partial_t A_t(v)=sin v/(1+2t cos v+t^2) from b to t0 and from t0 to x (equal lengths). On the latter interval denominator <=(1+x)^2<3, on the former >=1, and m+1>=3. Thus (m+1)(A_x-A_t0)>=A_t0-A_b.

If D>=18 set D0=18, tau=D0/D, Q0=tau Q>=72 and E=5/(0.86*38). If D=17 and m>=4, set D0=17,tau=1,Q0=Q>=114 and E=5/(0.86*76). In both cases tau<=1, tau qm eta<E. The scaled G0=D0 v-Q0 barA still has |G0|<pi on [0,v0]. Its upper bound at v0 yields

    alpha > a_* := (K-E)/(Q0-D0)>0, K=(D0/2-1)pi.

Choose u=7/10 for D0=18 and u=173/250 for D0=17. Let v*=a_* u+arcsin(sin(a_*u)/sin a_*). This is in [0,pi/2] by the explicit estimates below, hence in [0,v0]. The argument identity

    A_(sin a)(a u+arcsin(sin(a u)/sin a))=a u,  0<=u<=1, 0<a<pi/2

follows by elementary triangle geometry or equating imaginary parts after rotation. Monotonicity in t and the midpoint comparison show barA(v*)>=A_(sin a_*)(v*)=a_*u. Consequently

    G0(v*) <= D0 arcsin(sin(a_*u)/sin a_*)-(K-E)u.

For fixed 0<u<1, sin(a u)/sin a increases strictly in a on (0,pi/2): differentiate its logarithm, using strict decrease of t cot t. Since a_* < a_max=(D0/2-1)(22/7)/(Qmin-D0), where Qmin=72 or 114 respectively, bound the last expression by

    D0 arcsin(sin(a_max u)/sin a_max)
        -[(D0/2-1)(157/50)-E]u.

For completeness the following entirely rational certificates verify both needed inequalities. Define S+(t)=t-t^3/6+t^5/120, S-(t)=S+(t)-t^7/5040. Let z=S+(a_max u)/S-(a_max). Put H(z)=sum_(j=0)^12 binom(2j,j) z^(2j+1)/(4^j(2j+1)) + z^27/(1-z^2). The positive arcsin series has coefficients <=1; thus H(z)>=arcsin z. The alternating sine series bounds hold for the positive arguments here (<1). Direct rational arithmetic gives for the two triples (D0,Qmin,u)=(18,72,7/10),(17,114,173/250):

    0<z<1,
    a_max u+H(z)<157/100,
    D0 H(z)-[(D0/2-1)(157/50)-E]u < -22/7.

They are implemented as strict Fraction assertions in the companion checker; their approximate last left sides are -3.18095 and -3.16526 (not used as proof). Hence v*<pi/2 and G0(v*)<-pi, contradiction. This excludes every D>=18 and D=17 with m>=4.

The only remaining even m for D=17 is m=2; p must be even because q odd, so p=2,g=1,q=19,n=19.

### 2.5 Constructive sufficient phase windows for all D<=16

In the odd-q/even-m case a sufficient condition for existence is a baseline t in [0,1) with

    |D v-Q A_t(v)|<pi for 0<=v<=pi/2+arcsin t.              (2)

Indeed start at a=b=t,c=1. Now x=t,r=1, so stable. All projected collisions G=odd pi lie strictly outside that interval and its conjugate, hence satisfy cos v<-t, with a uniform strict gap on their compact set. Perturb a=t+d epsilon,b=t,c=1+epsilon, where d is a sufficiently large positive integer. The derivative of r at epsilon=0 is

    [d(t+cos v)+1+t cos v]/|1+t exp(iv)|^2,

strictly negative on the collision set. The same compactness argument as in 2.2 proves the exact boundary inequalities for small epsilon>0: r<1 near the collision set, a uniform cap margin away from it. Ensure a,b<1. Thus c>1; all parameters can be chosen rational by openness of the strict baseline window and the small perturbation inequalities.

For D=1 use t=0. For D>=2 write a=arcsin t. On the interval in (2), put theta=A_t(v); it increases from 0 to a (A'_t=(t cos v+t^2)/(1+2t cos v+t^2)>=0 there). The inverse identity is v=theta+arcsin(sin theta/sin a). Set theta=a u, u in [0,1]. At threshold a=K/(Q-D), K=(D/2-1)pi, the phase function equals

    D arcsin(sin(a u)/sin a)-K u.

Since Q>=4(D+1), the threshold lies in [0,pi/2). Interpret a=0 by continuity for D=2. At threshold the endpoint values are 0 and pi, and the phase is convex in v, because A'_t decreases. Its minimum is uniformly >-pi when D<=16: sin(a u)/sin a>=u, so

    D arcsin(sin(a u)/sin a)-K u
       >= D[arcsin u-(pi/2)u]+pi u
       >= 16 arcsin u-7pi u > -pi.

The second inequality uses convexity of arcsin on [0,1] and D<=16. For a rational proof of the final strict bound let L(u)=u+u^3/6+3u^5/40+5u^7/112+35u^9/1152. The convex polynomial 16 L(u)-22u+157/50 is a lower bound for 16 arcsin u-7pi u+pi. Its tangent line at u=69/100 has both endpoint values >1/10 by direct rational arithmetic. Hence the lower bound is uniform. Choose a slightly above threshold; the upper endpoint phase then falls strictly below pi, convexity gives the upper inequality everywhere, and continuity on the compact u interval preserves the strict lower inequality. This proves (2) for every D<=16.

### 2.6 The exceptional pair (2,19)

Here D=17,Q=76. Take rational baseline t=389/1000. At v0, G=17pi/2-59 arcsin t<pi, since 59 L(t)>(15/2)(22/7) (L as above). The minimum of the strictly convex G=17v-76A_t(v) occurs at cos v*=r_*=[17+(17-76)t^2]/[t(76-34)], strictly between -t and 1. Rational estimates give v*>1053/1000 and tan A_t(v*)<2837/10000: use the lower Taylor bound for cos(1053/1000), and compute t^2(1-r_*^2)/(1+t r_*)^2. The alternating atan bound gives

    G(v*)>17*(1053/1000)-76*(s-s^3/3+s^5/5)>-157/50>-pi,
    s=2837/10000.

Thus the strict window (2) holds and the perturbation proves existence for (2,19). This completes the classification of every pair of distinct types.

## 3. Reproduction, scope and next target

The [exact rational checker](../sims/two_exponent_corner61.py) certifies the scalar inequalities above without floating-point operations and attempts an explicit rational (2,19) witness (a=t+2000/10^11,b=t,c=1+1/10^11), using the cubic discriminant and exact Bernstein subdivision on the full torus; analytic existence does not depend on these particular epsilon parameters. Push test commit dbf988afc336a2bca0080aee093c223a9b485c56, [matching CI run 49487706867](https://github.com/FlareZ123/sniper/actions/runs/49487706867), initially queued; no CI pass claimed until observed. The earlier phase-cap checker is imported only for polynomial arithmetic and Bernstein routines.

The theorem is a complete classification in the restricted corner-support class with at most two DISTINCT exponent types. It is not a classification of arbitrary exponent arrays with three or more types, nor of unrestricted intermediate exponents. The original MO518177-A priority gate and solved count are unchanged. Next targets: determine exact unequal-type corner maxima, or extend the contraction/phase approach to three distinct types or unrestricted squared-prime powers.
