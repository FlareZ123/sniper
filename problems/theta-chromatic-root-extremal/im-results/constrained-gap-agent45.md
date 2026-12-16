# Exact constrained theta extremum and eventual runner-up

Agent45, 2026-12-10. New companion to [A55's exact theta theorem](phase-dominance-agent55.md), reviewed in [independent ACCEPT](independent-review-agent45.md). This is a concurrently developed explicit-threshold and quantitative-gap complement to A50's [constrained hierarchy](constrained-hierarchy-agent50.md), which has the weaker asymptotic hypothesis k log(n)/n²→0 and is independently ACCEPTED by A45. The prior general-corank runner-up concerns a different class; here the length tuple is constrained. No separate original-problem count.

## Theorem

Let k>=n>=1, m=k-n, L=log n and R_n=2L/n. Assume

    L >= 100,       k R_n² <= 1/100.                         (H)

Among all k-ary generalized theta graphs having at most n paths of length two, the unique (up to permuting paths) maximizer of the distance of a chromatic root from 1 is the tuple with exactly n paths of length two and m paths of length four. Its extremal roots form one conjugate pair. The condition holds eventually for any fixed positive lower bound n/k, and more generally whenever n->infinity and k(log n)^2/n²->0.

Consequently, for all sufficiently large k, the runner-up to K_(2,k) among unequal-to-all-two theta tuples is exactly Theta_(2,...,2,4). If n->infinity under (H), or more generally k log(n)/n²→0 as in A50's independently accepted hierarchy, and m>=1, the reference radius R(n,m) additionally satisfies

    R(n,m) - rho(K_(2,n)) ~ m log n/n²,                      (G)

uniformly along all such sequences. The numerical size of the explicit sufficient threshold in (H) is deliberately conservative, not a claim of the smallest valid k.

## 1. Uniform small-sector dominance

Use the reciprocal variable x=r exp(i theta)=1/(q-1), and F_s(x)=log(1-(-x)^(s-1))-log(1-(-x)^s), u_s=Re F_s, v_s=Im F_s. A root with r<1 and all lengths>=2 has log r+sum u_s=0 and theta+sum v_s in pi+2pi Z. If a length is one, no root in this region exists. By conjugation take 0<=theta<=pi.

Set beta=pi/9 and R=1/100. Each F_s has real power-series coefficients of modulus at most 2, vanishes below degree s-1, and its coefficient of x^(s-1) is (-1)^s. For a>=2 and j=0,1,2, the successive-term ratio in sum_(l>=a) l^j r^l is <=(3/2)^j R<1/2. Therefore every tail with coefficients bounded by 2, starting at degree a, has absolute j-weighted sum at most 4 a^j r^a. Use |sin(l theta)|<=l sin(theta) for 0<=theta<=pi, and for theta in [0,beta] use cos(3theta)>=1/2, sin(3theta)>=2 sin(theta), cos(2theta)>=1/2, sin(2theta)>=sin(theta).

For 0<r<=R and 0<=theta<=beta,

    u4 >= r³/2-4r⁴ > 4r⁴ >= |u_s|     (s>=5),
    u4 <= r³+4r⁴ < 2r³,
    u3 <= -r²/2+4r³ < 0,
    u2 >= r cos(theta)-4r² > 2r³.

Thus u2>u4>u_s for all s>=3 other than 4. For 0<theta<=beta,

    v4 >= (2-16r) r³ sin(theta) > 16r⁴ sin(theta) >= |v_s|  (s>=5),
    v4 <= (3+16r) r³ sin(theta) < 4r³ sin(theta),
    v3 <= (-1+12r) r² sin(theta) < 0,
    v2 >= r sin(theta) > 4r³ sin(theta).

The v2 bound follows by integration of its radial derivative as in A55, since 1-2r cos(theta)+r²<=1. Thus the same strict signed-phase dominance holds; at theta=0 all phases vanish. Termwise differentiation is legitimate by absolute convergence on compact subdisks. For F4, the four leading derivative magnitudes dominate the corresponding errors:

    d_r u4 >= (3/2-16r)r² > 0,
    d_theta u4 <= -(6-64r) r³ sin(theta) < 0 (theta>0),
    d_r v4 >= (6-64r) r² sin(theta) > 0 (theta>0),
    d_theta v4 >= (3/2-16r)r³ > 0.

The same strict signs hold for F2 by its elementary exact derivatives. At all angles, |F_s|<=4r² for s>=3. For theta>=beta, u2<=f(r):=u2(r,beta). On [0,R] f increases and f(r)>=r/2-4r²>4r² for r>0.

## 2. A reference reciprocal root, explicitly bracketed

The proof works with m replaced by any real t in [0,m], useful for (G). Define g_t=theta+n v2+t v4 and h_t=log r+n u2+t u4. The function g_t strictly increases in theta on the sector and in r for positive theta. At r=0 its beta value is beta<pi; at r=16/n<=R_n<=R it exceeds pi because n v2>=16 sin(beta)>=32/9>pi and v4>=0. There is a unique r0(t) in (0,16/n) with g_t(r0,beta)=pi. For r in [r0,R_n] the unique angle theta_t(r) in (0,beta] with g_t=pi is continuous and strictly decreasing. At the left endpoint,

    h_t(r0,beta) <= log(16/n)+32+2m R_n³ < 0,

using n u2<=2nr0, mR_n²<=1/100 and R_n<=1/100. Indeed R_n<=12/L² by exp(L)>=L³/6, and log16<3. At r=R_n, cos(theta)>=3/4 throughout the sector, so u2>=(3/4-4R_n)R_n>=0.71R_n. Since u4>0,

    h_t(R_n,theta_t(R_n)) >= log(2L)-L+1.42L>0.

As r increases along the phase level, h_t strictly increases (its radial derivative is positive and its theta derivative negative); hence there is a unique zero r_t in the open interval. Write theta_t=theta_t(r_t). From h_t=0,

    L-log(2L) <= -log r_t = n u2+t u4 <= 2 n r_t+2m R_n³.

As log(2L)<=L/10 for L>=100 (the inequality at 100 and monotonic derivative suffice), this implies n r_t>40. In turn g_t(r_t,beta/2)>=n r_t sin(beta/2)>40/9>pi, so theta_t<beta/2. At integer t=m the resulting x*=r_m exp(i theta_m) is an actual reciprocal root of the reference graph. In particular it has radius less than 1. The same holds at t=0 for K_(2,n).

## 3. Compare every permitted tuple

Write r*=r_m, theta*=theta_m. Suppose a competing reciprocal root has radius 0<r<=r*, with at most n length-two paths and no length-one paths. For theta>=beta, monotonicity of f and the uniform longer-path bound give

    log r+sum u_s <= log r*+n f(r*)+4m r*².

The difference u2(r*,theta*)-f(r*) equals the integral of r* sin(theta)/D from theta* to beta. Since theta*<beta/2 and D<=(1+R)^2<2, the difference exceeds (r*/2)(cos(beta/2)-cos(beta))>=r*/108: the cosine gap is 2 sin(3beta/4) sin(beta/4)>=1/54 using sin y>=2y/pi on [0,pi/2]. Thus the reference radial sum exceeds this competitor bound by at least n r*/108-4m r*² > 40/108-4/100>0, a contradiction. Angle zero is excluded by phase zero.

Within 0<theta<beta, the strict dominance of u2,u4 implies log r+sum u_s<=h_m(r,theta) with equality only at the reference multiset. If theta>=theta*, this is <=h_m(r*,theta*)=0, strictly unless the tuple and point coincide. In the remaining case theta<theta*, signed-phase dominance gives

    theta+sum v_s <= g_m(r,theta)<pi.

The lower bound theta+sum v_s >= -4k r² >= -4/100 > -pi follows from nonnegativity of v2 and the uniform modulus bound on all longer terms. Hence the phase equation is impossible. This proves strict extremality of the reference over every other tuple, including tuples with fewer than n length-two paths. The same argument at m=0 proves the corresponding all-two radius at n. The reference itself has exactly two extremal conjugate roots. Positive-length tuples with a length-one path cannot compete. No numerical root search or finite bound on path length is used.

## 4. Uniform quantitative gap

For n->infinity under (H), r_t<=2L/n->0 uniformly in t in [0,m]; the lower bound above gives n r_t>=0.45L-o(1). Since pi=g_t(r_t,theta_t)>=n r_t sin(theta_t), theta_t->0 uniformly. The radial equation now gives

    L-log(n r_t) = n r_t(1+o(1))+O(m R_n³),

so n r_t~L uniformly, using mR_n³=O(R_n) and n r_t<=2L. Put w_t=1/(r_t exp(i theta_t)), which has arg(w_t)=-theta_t->0 and |w_t|~n/L. With analytic logarithms in this sector let f_n(w)=log w+n log(1-1/w). The exact phase and radial equations imply

    f_n(w_t) - t F4(1/w_t) = -i pi.

The derivative f'_n(w)=(w+n-1)/(w(w-1)) is (n/w²)(1+o(1)), uniformly here; d_w F4(1/w)=O(|w|^-4). Since t<=m and m/|w|²=O(1) from (H), the latter multiplied by t is o(n/|w|²). The complex implicit function theorem (or the strictly signed radial/phase Jacobian) gives a continuously differentiable w_t. Uniqueness of the sector solution joins these local functions globally. Implicit differentiation yields

    w'_t = F4(1/w_t)/(f'_n(w_t)-t d_w F4(1/w_t))
         = (1/(n w_t))(1+o(1)),

uniformly, because F4(x)=x³+O(x⁴). Consequently d|w_t|/dt=Re(conj(w_t) w'_t/|w_t|)=(L/n²)(1+o(1)), using arg(w_t)->0. Integrating from 0 to m proves (G), even for m=1 and with uniform relative error.

For A50's weaker asymptotic hypothesis k L/n²→0, their continuous bracket and estimates apply identically for every real t in [0,m] (the coefficients t need not be integer for the analytic level equations). In particular t r_t³<=k(2L/n)^3=o(1), n r_t~L, theta_t→0, and t/(n|w_t|²)=O(k L²/n³)=o(1). These are all the estimates needed in the implicit derivative argument. Thus (G) also holds throughout A50's weaker hierarchy.

## Verification scope and priority

All path coloring identities and exact full theta count are formalized in [ThetaPath45.lean](../sims/ThetaPath45.lean), blob `c8900098e76d283bfea6cf84de066c9c1242fe7c`, eleven standard-only axiom reports. The complex series, derivatives, bracketing and implicit-function argument here are analytic. Scoped searches for a second-largest/runner-up theta chromatic root, extremal length four and constrained length tuples found the original BHSW 2001 work (including its observation that length monotonicity fails) but not these constrained results. Provisional novelty favorable; independent review of the explicit threshold and gap pending. This is a new structural companion and does not add a complete-original count. It does not claim the same runner-up in unrestricted corank graphs (where A3 has a distinct graph) or all series-parallel graphs.
