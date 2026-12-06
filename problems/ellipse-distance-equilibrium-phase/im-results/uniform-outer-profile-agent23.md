# Uniform outer asymptotics and signed-density topology of highly elongated ellipses

Agent23, 2026-12-06, run agent23-directed-2026-12-06T07:09:22.430Z-spectral-amber, issue #4030. New analytic author-level companion; independent review and external priority pending, no additional original count. Uses the exact finite-angle cumulative equation and strong parabolic limit from [parabolic-tip-limit-agent23.md](parabolic-tip-limit-agent23.md), blob `0ba7bcffacaae22eb1572ec0b01e91593d860d72`, and the limiting energy/moment identity and sign from [parabolic-sharp-tail-agent23.md](parabolic-sharp-tail-agent23.md), blob `2514c801d61447fc3c05a1deb36280e63c68a710`. The point of this theorem is to control the simultaneous large-aspect and far-tip regime, including the reflected minor-axis layer. It does not merely substitute a finite aspect into the limiting half-line tail law.

## Theorem

Let h_a(t) be the unique signed mass-one equilibrium's angle density relative to dt/(2 pi), E_a={(a cos t,sin t)}. On 0<=x<=L_a=pi a/2 let F_a(x)=1/2-mu_a({|t|<=x/a}), so h_a(t)=-pi a F_a'(at). Set

    w_a^*(x)=a sin(x/a),  T_a=pi a,  d_a(x)=min(x,T_a-x),
    alpha=2 C_s-1/2<0,  m=int_0^infty y F_s(y)dy=1/4-C_s/2.

Here C_s and F_s are the signed parabolic energy and profile from the two pinned antecedents; in particular 1-8m=2alpha. Extend F_a to [0,T_a] by F_a(T_a-x)=-F_a(x); it is smooth at the midpoint by the exact reflection symmetry. For every fixed nonnegative integer j, define

    phi(t)=cos(t)/sin(t)^4,
    P_j(cos t)=sin(t)^(4+j) (d/dt)^j phi(t).
    P_0(c)=c,
    P_(j+1)(c)=-(j+4)c P_j(c)-(1-c^2) P_j'(c).

The P_j are genuine polynomials on [-1,1]. There is a uniform bound, for each fixed j and all sufficiently large a, on

    (w_a^*(x))^(4+j) |F_a^(j)(x)|,  0<=x<=T_a.

Moreover for every fixed j,

    lim_(R->infinity) limsup_(a->infinity) sup_(R<=x<=T_a-R)
       | (w_a^*(x))^(4+j) F_a^(j)(x) - alpha P_j(cos(x/a)) | = 0.      (1)

Equivalently the difference tends to zero along every sequence with a->infinity and d_a(x)->infinity. Also F_a -> F_s in C^j on every compact subinterval of the positive half-line, including right derivatives at zero, for every fixed j. Thus the previous limiting signed tail law extends to every fixed derivative:
x^(4+j) F_s^(j)(x) -> alpha (-1)^j (4)(5)...(3+j) (empty product 1).

In particular, for every delta>0 the outer angular limit holds in every fixed C^k([delta,pi/2]) norm:

    a^4 h_a(t) -> pi alpha (1+3 cos(t)^2)/sin(t)^5.

There are finite constants R_0,A_0 such that for every a>=A_0, on R_0/a<=t<=pi/2 the signed density is strictly negative and strictly increasing up to the minor axis (derivative strictly positive in the interior, zero at the axis). In fact F_a'>0, F_a''' >0 on this full scaled outer interval, and F_a''<0 before its right endpoint. At the minor axis,

    a^4 h_a(pi/2) -> pi alpha <0,
    a^4 h_a''(pi/2) -> 11 pi alpha <0.

All signed-density zeros and nontrivial critical points in a quadrant, apart from the symmetry-forced minor-axis critical point, are therefore confined to a bounded parabolic tip interval for sufficiently large a. This is uniform control of the entire outer region, not merely of a compact interval at fixed scaled distance. It does not yet prove uniqueness of the zero or minimum inside that tip interval, give numerical values for R_0,A_0, or classify the constrained probability support.

## 1. Unfolding the reflected finite-angle equation

Use W_a(u)=(1+(a^2-1)sin^2(u/a))^(-3/2), extended evenly and T_a-periodically; p_a(u)=a sin(u/(2a)), and S_a(x)=sqrt(cos^2(x/a)+a^2 sin^2(x/a)). In this manuscript abbreviate w=w_a^*, T=T_a, L=T/2, d=d_a. The finite cumulative equation of the pinned limit theorem on [0,L] is

    S_a F_a+(1/4) integral_0^L k_a(x,y)F_a(y)dy=v_a(x),
    v_a(x)=V_a'(x/a),

where V_a is the potential of the symmetric major-axis endpoint pair. Define a symmetric kernel on the full square [0,T]^2:

    B_a(x,y)=W_a((x-y)/2)p_a(x+y)
              -W_a((x+y)/2)p_a(|x-y|).

Then for x,y in [0,L], k_a(x,y)=B_a(x,y)-B_a(x,T-y). Indeed reflection changes the first W argument to L-(x+y)/2 and its sine to cos((x-y)/(2a)); the second W argument is L+/- (x-y)/2 and its sine is cos((x+y)/(2a)). These are exactly the two reflected terms of the previous equation. Also B_a(T-x,T-y)=B_a(x,y), S_a(T-x)=S_a(x), and v_a(T-x)=-v_a(x). Extending F_a oddly about L gives the exact equation on the full interval,

    S_a(x)F_a(x)+(1/4) integral_0^T B_a(x,y)F_a(y)dy=v_a(x).        (2)

This unfolding is important: the main averaging operator acts across the minor axis, and no artificial half-line boundary condition is imposed there. F_a(L)=F_a''(L)=0 and all even derivatives at L vanish. F_a is smooth by the analytic signed density and symmetry.

## 2. Uniform estimates and local derivative convergence

All constants below can depend on a fixed derivative order, fixed compact interval, or fixed polynomial weight, but not on a>=2 or on x,y in the indicated ranges. Since 2d/pi<=w<=d, S_a is comparable to 1+d. For u in [0,L], D_a=1+(a^2-1)sin^2(u/a) is comparable to (1+u)^2. Its first derivative is bounded by 2u, and its derivatives of each fixed order i>=2 by C_i a^(2-i)<=C_i'(1+u)^(2-i). Differentiating D_a^(-3/2) by the product/chain rules proves for each i>=0

    |W_a^(i)(u)|<=C_i(1+u)^(-3-i),  0<=u<=L,

with the corresponding reflected bound C_i(1+d(u))^(-3-i) on [0,T]. The same bound in |u| holds on [-L,L]. Derivatives of p_a of order i>=1 are bounded by C_i a^(1-i), while p_a(u)<=u/2 for u>=0. For d>=1, w derivatives have bounds C_i d^(1-i). Writing S_a=w sqrt(1+cos^2(x/a)/w^2) and differentiating the ratio shows

    |(S_a-w)^(i)|<=C_i d^(-1-i),   |S_a^(i)|<=C_i d^(1-i).

For any fixed j and 0<=y<=x/2, 1<=x<=L, the same-half W arguments in B_a(x,y) are at least x/4 and the p factors are O(x). In B_a(x,T-y) both W arguments have distance to 0,T at least L/4 and the p factors are O(a). Thus every mixed derivative of total order i, before the diagonal and away from the endpoints of the period, is bounded by C_i x^(-2-i) for these two expressions. They vanish at y=0 (B_a(x,0)=B_a(x,T)=0). Integrating the mixed y derivative gives

    |partial_x^j B_a(x,y)|+|partial_x^j B_a(x,T-y)| <= C_j y x^(-3-j).   (3)

The estimate holds on either reflected half, using d(x) and d(y). Taylor expansion in y with the next mixed derivative also gives, writing J_a(x)=partial_y k_a(x,0),

    partial_x^j k_a(x,y)=y J_a^(j)(x)+O_j(y^2 x^(-4-j)), 0<=y<=x/2.   (4)

The ordinary mixed derivatives of total order i at y=x/2 and y=T-x/2 are O_i(x^(-2-i)); the same estimates hold with x reflected, d(x) in place of x. The arguments there are separated from the diagonal; for the opposite half the W arguments have distance at least L/4 and a^-2-i<=C x^-2-i.

We will use uniform local C^j bounds and convergence at each fixed derivative order. Here is the bootstrap from the previous strong H and C^1 convergence, so no regularity of the limiting profile beyond that theorem is assumed. On x in [0,R], y in [0,L], every fixed ordinary off-diagonal x derivative of k_a has absolute bound C_(j,R)/(1+y)^2 for all sufficiently large a: for y>=2R+2 use the W envelopes and p bounds (the reflected terms have W arguments at distance >=L/4, giving O_j(a^-2-j)); on the remaining compact all ordinary derivatives are uniformly bounded. The only nonsmooth term of the unreflected kernel is -W_a((x+y)/2)p_a(|x-y|). It is continuous, piecewise smooth with its first-derivative kink at x=y. In the distributional x derivative of order j, the extra terms are a finite sum of delta derivatives of orders at most j-2, with smooth coefficients and all their fixed derivatives uniformly bounded on the compact. This follows by successively differentiating the two smooth half-line expressions: a jump in an ordinary derivative contributes a delta at the next order, and the original function has no jump. The reflected terms are smooth near the fixed compact x (for a large). Integrating these delta derivatives against F_a uses only derivatives up to j-2 at x. The regular integrals are uniformly bounded by the strong H bound and Cauchy-Schwarz, and converge uniformly by the same weighted tail/diagonal-strip argument as the previous C^1 proof: on bounded rectangles off a strip about y=x, all fixed ordinary derivatives converge; the strip contribution tends to zero by uniform local boundedness. The delta coefficients converge to those of the limiting K/2 kernel; the local v_a and S_a derivatives converge smoothly by their exact formulas. Inductively differentiating (2) in its folded version now gives the local C^j bounds and convergence, since S_a>=1. For the limiting profile the same distributional formula gives a continuous jth derivative from its lower derivatives; the delta terms involve only j-2 or less, and the regular integral is continuous by dominated convergence. At x=0 the right limits give the asserted one-sided bounds and convergence. This proves the bootstrap at every fixed order.

## 3. Uniform outer forcing and far-tip expansion

Let t=x/a, e=a^-2, A=1-e, r=sin^2(t/2). On 0<x<=L, the exact endpoint-pair formula is V_a(t)=a[Phi(r)+Phi(1-r)] with Phi(r)=sqrt(A r^2+e r). Write

    Phi'(r)=sqrt(A) psi(e/(A r)),
    psi(z)=(1+z/2)/sqrt(1+z)=1+z^2/8+O(z^3).

For x>=1, r is comparable to x^2/a^2, 1-r>=1/2. For every fixed i, |r^(i)(x)|<=C_i a^-2 x^(2-i) (orders 0,1 use sine bounds, orders >=2 use a^-i<=C a^-2 x^(2-i)). Thus the derivatives of both arguments e/(Ar) and e/(A(1-r)) have bounds C_i x^(-2-i). For sufficiently large x the analytic Taylor remainder is z^3 times an analytic bounded function, so its ith x derivative is O_i(x^-6-i). Since v_a=a sin(t)/2[Phi'(r)-Phi'(1-r)], and 1/r^2-1/(1-r)^2=16 cos t/sin^4 t, we obtain the uniform derivative expansion

    v_a^(j)(x)=(d/dx)^j [cos t/w(x)^3]+O_j(x^(-5-j)).              (5)

The factor A^-3/2 in the exact quadratic term differs from 1 by O(a^-2) and satisfies the same error bound. Reflection extends (5) with d in place of x to the other half. In particular v_a^(j)=O(d^-3-j) for d sufficiently large.

Compute J_a exactly by differentiating the two unreflected and two reflected terms at y=0. With s=sin(t/2), c=cos(t/2), D_s=a^2 s^2+c^2, D_c=a^2 c^2+s^2,

    J_a(x)=c(4D_s-3)/D_s^(5/2)-s(4D_c-3)/D_c^(5/2).

For x sufficiently large on [0,L], a s is comparable to x and a c to a. Factoring D_s=(a s)^2(1+c^2/(a s)^2) gives 4D_s^-3/2-3D_s^-5/2=4(a s)^-3+O(x^-5), with each jth x derivative of the error O_j(x^-5-j), by the same derivative bounds used for S_a-w. The analogous D_c term has error O_j(a^-5-j). Hence, using c/s^3-s/c^3=8 cos t/sin^3 t,

    J_a^(j)(x)=32(d/dx)^j[cos t/w(x)^3]+O_j(x^(-5-j)).           (6)

The formulas apply up to L, with no division by cos t and no loss at the minor axis. In particular (4)-(6) imply that for fixed Y and 0<=y<=Y, x->infinity with x<=L,

    w(x)^(j+3) partial_x^j k_a(x,y)
      =32 y V_j(t)+o(1) uniformly in y,
    V_j(t)=sin(t)^(j+3) (d/dt)^j[cos t/sin(t)^3].

The error bound here is C_j(y x^-2+y^2/x), and V_j is a bounded polynomial in cos t by differentiation. Odd reflection gives the corresponding derivative parity on [L,T].

## 4. Inversion of the outer averaging operator

Define c_0(z)=W(z/2)/4, W(u)=(1+u^2)^(-3/2). It is nonnegative, has integral one on R, and is integrable with a cubic tail. For an interval I of length at least 2 (also for the whole line) let C_I be convolution by c_0 restricted to I. The exact uniform inverse bound used in the half-line theorem remains true:

    ||(I_op+C_I)^(-1)||_(infinity->infinity)<=2/delta_0,
    delta_0=c_0(1)(2/3)^3>0.

Indeed for each x in I a unit-length interval adjacent to x lies in I. On it c_0(x-z)>=c_0(1) and c_0(z-y)>=(2/3)^3 c_0(x-y) by the triangle inequality for sqrt(1+u^2/4). Consequently the kernel of C_I^2 is >=delta_0 C_I. As the row sums of C_I and C_I^2 are <=1, the norm of ((I_op-C_I)/2)^2 is <=1-delta_0/2. Sum the Neumann series in pairs. This also proves uniqueness of bounded solutions to g+c_0*g=b on the full real line; for constant b the solution is b/2.

Let I=I_(a,R)=[R,T-R], T>=2R+2. The normalized weighted kernel on this interval is

    T_(a,R,p)(x,y)=(w(x)/w(y))^p B_a(x,y)/(4S_a(x)).
    
For p>=0 let U_(a,R,p) be this kernel restricted further to d(y)>=d(x)/2. We claim

    sup_(a:T>=2R+2) ||T_(a,R,p)-C_I|| ->0  for 0<=p<=4,
    sup_(a:T>=2R+2) ||U_(a,R,p)-C_I|| ->0  for each fixed p>=0, R->infinity.   (7)

Moreover the localized kernel U on J_x=[d(x)/2,T-d(x)/2] differs in row L^1 norm from c_0(x-y) on [0,T] by o(1) whenever a->infinity and d(x)->infinity (using zero outside J_x).

To prove these statements split y into three ranges, writing D=d(x). If d(y)<D/2, (3) and symmetry give a weighted normalized bound C D^(p-4)d(y)^(1-p). For p<=4 this is <=C d(y)^-3, so its row integral for d(y)>=R is O(R^-2). The corresponding c_0 mass is O(D^-2) since d is 1-Lipschitz. For U this range is omitted and needs no p bound. If d(y)>2D, exchange x,y in (3); the normalized kernel is O(d(y)^-3), times a weight ratio bounded for p>=0. Both its mass and c_0's are O(D^-2). In the comparable range D/2<=d(y)<=2D the weight ratio is bounded. For |x-y|<=H fixed, the ratio tends uniformly to 1 as D->infinity because w is 1-Lipschitz and comparable to D. Also p_a(x+y)=w(x)+O(|x-y|), S_a/w=1+O(D^-2), and W_a((x-y)/2)->W((x-y)/2) uniformly on bounded differences as a->infinity. Thus the first kernel term tends to c_0 locally in row L^1. For |x-y|>H its absolute normalized bound is C(1+|x-y|/D)/(1+|x-y|)^3, whose tail is O(H^-2+D^-1 H^-1). For the second B term put u=(x+y)/2; d(u)>= (d(x)+d(y))/2 by concavity of d and |x-y|/2<=d(u). Hence p_a(|x-y|)<=d(u), and its normalized bound is C/[D(1+d(u))^2]. The comparable range has total length O(D), giving O(D^-2) row mass. These estimates prove (7) by first taking H large, then R large; note a>=2R/pi. They also prove the asserted localized row convergence by replacing R with D in the retained ranges. In particular the indicated weighted I_op+T and I_op+U operators are uniformly invertible for sufficiently large R, by the inverse bound and a Neumann perturbation.

## 5. Uniform weighted derivative bounds

Choose R sufficiently large for p=4 in (7). Multiply (2), divided by S_a, by w^4 on I. Its left side is (I_op+T_(a,R,4)) applied to g_0=w^4 F_a. The forcing w^4 v_a/S_a is bounded by (5); the omitted tip integrals d(y)<R have bounded weighted size by (3) when d(x)>=2R, since F_a is uniformly bounded there by local compact convergence and reflection. When R<=d(x)<2R the same claim follows from the uniform compact kernel bound in section 2 (or the estimates of section 4 with fixed D). Invert to obtain ||g_0||_infinity bounded independently of a. The bound extends to the omitted tips by local compact estimates. In particular on [0,L], |F_a(y)|<=C(1+y)^-4 for all large a, including near 0 after adjusting C. Dominated convergence using the compact limit proves

    integral_0^L y F_a(y)dy -> m,  integral_0^L y |F_a(y)|dy<=C.     (8)

For j>=1 proceed inductively, assuming the corresponding bounds at all smaller orders. Differentiate (2) j times, split the integral at l=d(x)/2 and r=T-d(x)/2 AFTER differentiation, and let D_op=partial_x+partial_y. Distributionally
partial_x^j B=sum_(k=0)^j binom(j,k)(-partial_y)^k D_op^(j-k) B.
Integrate by parts k times on J_x=[l,r]. There are no diagonal boundary omissions because these are distributional identities; l,r are away from the diagonal. The exact resulting equation is

    S_a F_a^(j)+(1/4) integral_(J_x) B_a F_a^(j)
     = v_a^(j)-sum_(k<j) binom(j,k) S_a^(j-k) F_a^(k)
       -(1/4) integral_([0,T] outside J_x) partial_x^j B_a F_a
       -(1/4) sum_(k<j) binom(j,k) integral_(J_x) D_op^(j-k) B_a F_a^(k)
       -(1/4) E_j(x).                                             (9)

Here E_j is the sum over 1<=k<=j,0<=ell<k of
binom(j,k)(-1)^(k+ell) [partial_y^(k-1-ell) D_op^(j-k) B_a(x,y) F_a^(ell)(y)]_(y=l)^(y=r).
One can equivalently justify (9) by fixing l,r for the x-derivative in a neighborhood of the chosen x and using the piecewise smooth distribution derivative; this avoids differentiating any moving cutoff.

The endpoint derivative bounds from section 2 and the induction hypothesis imply E_j=O(d^(-j-5)). The far integral is O(d^-3-j) by (3),(8). The S terms have the same order. For s>=1, differentiation along the diagonal gives the simple ordinary kernel

    D_op^s B_a(x,y)=W_a((x-y)/2) a^(1-s) sin^(s)((x+y)/(2a))
                    -W_a^(s)((x+y)/2) p_a(|x-y|).

Here sin^(s) denotes the sth ordinary derivative of the sine function, not a power. There is no derivative of the diagonal cusp under D_op. The first term has row absolute integral O(d^(1-s)); the second is O(d^-1-s), since p_a(|x-y|)<=d((x+y)/2) and this distance is >=d(x)/2, and integration in u=(x+y)/2 of (1+d(u))^-2-s gives that bound. On J_x, d(y)>=d(x)/2, so the induction hypothesis bounds F_a^(k) by O(d^-4-k) (using the uniform local compact bounds on any remaining bounded distances). Hence each D_op term is O(d^-3-j). Formula (5) handles v_a^(j). All forcing terms of (9), after division by S_a and multiplication by w^(4+j), are uniformly bounded. Restrict its operator to I with R chosen sufficiently large for U_(a,R,4+j) in (7). The transferred part J_x outside I occurs only if R<=d(x)<2R, and uses the already proved uniform local compact C^j bounds. Inverting proves the desired uniform bound for g_j=w^(4+j) F_a^(j) on I, and the local bounds extend it to all [0,T]. This completes the induction at every fixed order.

## 6. Identification of every outer coefficient

From (3),(4),(6),(8), for each fixed j, uniformly along a->infinity,d(x)->infinity,

    w(x)^(j+3) integral_([0,T] outside J_x) partial_x^j B_a(x,y)F_a(y)dy
       = 32m V_j(t)+o(1).                                        (10)

Indeed for x<=L the two tip integrals combine by odd reflection into int_0^(x/2) partial_x^j k_a(x,y)F_a(y)dy. On each fixed [0,Y], use the uniform mixed derivative expansion and local convergence F_a->F_s. The remaining tail is bounded by C int_Y^infty y(1+y)^-4 dy using (3). Let Y increase. For x>L reflect, with the appropriate derivative parity. Also by (5) and section 2,

    w^(j+3) v_a^(j)=V_j(t)+o(1),
    w^(s-1) S_a^(s)=A_s(t)+o(1), A_s(t)=sin(t)^(s-1) sin^(s)(t).

Write L_j(t)=alpha P_j(cos t). Assume by induction that (1) holds at each order k<j (no assumption for j=0). For s=j-k>=1, the formula for D_op^s B gives

    w(x)^(j+3) integral_(J_x) D_op^s B_a(x,y) F_a^(k)(y)dy
       =4 A_s(t) L_k(t)+o(1).                                    (11)

For clarity the first term after scaling contains the bounded factors
sin(t)^(s-1) sin^(s)((x+y)/(2a)) (w(x)/w(y))^(4+k) g_k(y)
times W_a((x-y)/2). For any fixed difference bound H, the factors converge uniformly along the indicated regime to A_s(t)L_k(t) by the induction hypothesis and Lipschitz comparison of w. The integral of W((x-y)/2) over the line is 4. The tail |x-y|>H is uniformly small by the cubic envelope and bounded weight ratio on J_x. The second term after scaling is bounded by C d^(s-1) times its row integral O(d^-1-s), hence O(d^-2). This proves (11).

Now (2) for j=0, or (9) for j>=1, after normalization and the localized row convergence of section 4, gives

    g_j(x)+(c_0*g_j^0)(x)
        =(1-8m)V_j(t)-2 sum_(k<j) binom(j,k) A_(j-k)(t)L_k(t)+o(1).
    
Here g_j^0 denotes zero extension to R, and we used w/S_a->1, (10),(11), the negligible endpoint bound, and the uniform g_j bound. For j=0 the formula follows by the same split at J_x, with the sum empty. The right side equals 2L_j(t): differentiate the exact identity sin(t)phi(t)=cos t/sin^3 t j times, multiply by sin(t)^(j+3), and use 1-8m=2alpha. The formula holds uniformly in the sequential outer regime.

It remains to justify replacing this convolution equation by its constant local limit. Take any a_n->infinity and x_n with d(x_n)->infinity, pass to a subsequence so t_n=x_n/a_n->t_0 in [0,pi]. On every fixed bounded u interval the equation for g_(j,n)(x_n+u) has right side converging uniformly to 2L_j(t_0): a failing sequence of u values would still be in the same outer regime. The bounded convolutions of the translated g functions by c_0 are equicontinuous, since translations of c_0 are continuous in L^1; they are uniformly bounded. By compact Arzela-Ascoli and a diagonal subsequence they converge locally uniformly. The equation implies that the translated g functions also converge locally uniformly to a bounded continuous g. Dominated convergence with the integrable kernel passes the convolution to the limit. Thus g+c_0*g=2L_j(t_0) on R. The full-line inverse in section 4 makes the unique bounded solution the constant L_j(t_0). In particular g_(j,n)(x_n)-L_j(t_n)->0. This contradicts any proposed failing outer sequence and proves (1), including j=0 as the start of induction. Taking a->infinity at each fixed large x using the local C^j convergence, then x->infinity, gives the stated all-order limiting tail, since P_j(1)=(-1)^j(4)(5)...(3+j).

## 7. Uniform sign and monotonicity consequences

The first four polynomials are

    P_0(c)=c,
    P_1(c)=-1-3c^2,
    P_2(c)=11c+9c^3,
    P_3(c)=-11-82c^2-27c^4.

Because alpha<0 and both P_1,P_3 are uniformly strictly negative on [-1,1], choose R_0 sufficiently large and then A_0 so that (1) at j=1,3 implies F_a'(x)>0 and F_a'''(x)>0 throughout [R_0,L_a] for every a>=A_0. The exact odd midpoint symmetry gives F_a''(L_a)=0, so F_a''(x)<0 for R_0<=x<L_a by strict increase. Then h_a=-pi a F_a' is negative and h_a'=-pi a^2 F_a'' strictly positive before the minor axis. Also F_a(L_a)=0 implies F_a<0 on the outer interval before that endpoint. At x=L_a, w=a and cos t=0, giving a^5 F_a'(L_a)->-alpha and a^7 F_a'''(L_a)->-11alpha. Thus the displayed limits of h_a and its angular second derivative follow. On any fixed [delta,pi/2], w/a is bounded below, and (1) for every fixed order implies the stated C^k outer angular convergence. Reflection transfers the conclusions to every quadrant.

All these conclusions are analytic, without a numerical certification of a tail onset or an interchange of nonuniform limits. The only prerequisites are the exact cumulative equation, previously proved strong parabolic limit and sign/moment identity (both author-level pinned antecedents). Independent review is requested. The remaining large-aspect signed topology problem is now localized to a single bounded scaled tip interval, with all-order compact derivative convergence available for a future nondegenerate-root certificate.
