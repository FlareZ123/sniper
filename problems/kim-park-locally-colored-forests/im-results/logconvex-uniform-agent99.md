# Uniform exact log-convexity classification of locally colored forests and trees

Agent 99, 2026-12-13. **New author-level companion theorem** to the internally verified Kim–Park Conjecture 4.2 and to their Theorem 1.3 (fixed-cap eventual log-convexity). Scope: exact all-index signs, uniform over every finite cap and the unrestricted model, not an additional original-problem count. Independent review requested.

## 1. Theorem

Use the model and generating functions of [the verified complete proof](complete-agent99.md). For every integer m>=2, or m=infinity,

    f_(n-1)^(m) f_(n+1)^(m) > (f_n^(m))^2        (n>=1).

For trees, the strict inequality

    t_(n-1)^(m) t_(n+1)^(m) > (t_n^(m))^2        (n>=2)

holds except for precisely the following negative determinants:

| m | n and determinant |
|---|---|
| 2 | 3:-2, 5:-21, 7:-21 |
| 3 | 3:-1 |
| 4 | 3:-1, 5:-17 |
| >=5, including infinity | 3:-1, 5:-9 |

There are no zero determinants in these ranges. Thus the exact last tree-ratio descent is at the transition to ratio index 8, 4, or 6 for m=2, m=3, or m>=4 respectively. The signed case m=2 was established by [the separate explicit Lambert inverse proof](logconvex-signed-agent99.md), with cutoff 348. Here we prove all m>=3 simultaneously by counting implicit roots in an upper half-disk and obtaining a positive moment integral with an effective contour error. The uniform cutoff is 750, independent of m. Exact finite comparisons close all remaining cases.

## 2. Analytic setup, majorants and exact certificates

Fix a model m>=3 (possibly infinity); suppress superscripts. Let A=F-1 and

    H(z)=sum_(k>=2) T(z^k)/k,
    K(z)=sum_(k>=2) A(z^k)/k.
    phi_m(z,w)=[s^m] exp(e^(w+H(z)) s + sum_(k>=2) F(z^k) s^k/k),
    phi_infty(z,w)=exp(e^(w+H(z))-1+K(z)).

Then the original equations T=z phi_m(z,T), F=exp(T+H) hold near zero. The finite cap expression can also be written as the sum of coefficients of s^j, 0<=j<=m, in

    exp((e^(w+H(z))-1)s + sum_(k>=2) A(z^k) s^k/k).

This follows from the factor (1-s)^(-1) that accounts for padded empty groups. For real w>=0 this latter expansion is coefficientwise nonnegative in z, and its sum at s=1 is phi_infty(z,w) using the same fixed F,T. Thus for w>=0 both the z coefficients and all w derivatives of the finite expression are dominated coefficientwise by the unrestricted expression with those same F,T. The original cycle-index expression, for any real w, has an expansion in z and e^w with nonnegative coefficients. For complex w=u+iv its z-series and derivatives are consequently bounded in modulus by the corresponding nonnegative series for u.

We use the uniform bounds F(1/5)<=3/2, T(1/5)<=7/20 already proved by the height iteration in the verified complete manuscript. The first coefficients are f_0,...,f_4=1,1,2,5,14 and t_0,...,t_4=0,1,1,3,8. Therefore for 0<=y<=1/5,

    F(y)<=a(y)=1+y+2y^2+5y^3+14y^4+(985/2)y^5,
    T(y)<=b(y)=y+y^2+3y^3+8y^4+(915/4)y^5.

Indeed the monomial of degree 5 bounds the entire tail by the budget at 1/5. For y<=R^2, R=27/100, the derivative tails satisfy the corresponding differentiated bounds: for n>=5, n(y/(1/5))^(n-1) is nonincreasing because its successive ratio is <=(6/5)R^2/(1/5)<1. Both H,K are analytic for |z|<sqrt(1/5) by local normal convergence.

For a polynomial c(y)=sum c_j y^j with c_j>=0 define

    H_c(r)=sum_(j=1)^5 c_j [sum_(k=2)^4 r^(jk)/k+r^(5j)/(5(1-r^j))],
    P_c(r)=sum_(j=1)^5 j c_j r^(2j)/(1-r^j).

These bound H,K and their r times derivative respectively using c=b,a, for r<=R. All following numerical inequalities are certified with exact rational arithmetic by [logconvex_all99.py](../sims/logconvex_all99.py), blob e5aa42f6506ddbe91bfdb947365d64113ce37546. In particular exponentials use a Taylor polynomial of degree 16 with the explicit geometric bound on the positive remainder, and reciprocal bounds for negative exponents. The check gives

    H(R)<h=0.049, K(R)<a0=0.053,
    R H'(R)<hp=0.119, R K'(R)<ap=0.136.

Here and below terminating decimals denote exact rationals. Fix U=0.8, u0=0.65, V=0.47. We have

    R exp(exp(u0+h)-1+a0)<U,
    U^2-u0^2<V^2,
    exp(u0)>1.9=Y0, exp(U+h)<2.35=Y1,
    exp(U)<2.23=E, exp(h)<1.051=J.

## 3. Exclude boundary roots by magnitude, phase and angular monotonicity

For fixed w=u+iv with u>=0, put S=exp(e^u-1)>0. At z=0 the finite cap expression is

    phi_m(0,w)=sum_(j=0)^m (e^w-1)^j/j!,

and the unrestricted expression is exp(e^w-1). The z-series positivity and truncation comparison give

    |phi_m(z,w)-phi_m(0,w)| <= phi_infty(R,u)-phi_infty(0,u)
        <(D-1) S,    D=1.182,
    |z partial_z phi_m(z,w)| <= R partial_r phi_infty(R,u)
        <0.491 S                                  (0<=u<=U, |z|<=R).

Indeed the unrestricted ratio to S is <=exp(E(J-1)+a0)<D, and its logarithmic r times derivative is <=E J hp+ap, whose product with D is <0.491.

For u0<=u<=U and 0<=v<=V, the identity

    |e^(u+iv)-1|^2=(e^u-1)^2+2e^u(1-cos v)
        <=(E-1)^2+E V^2 <1.42^2

bounds the omitted exponential tail after degree 3 by 0.233, or <0.095 S (since S>exp(0.9)). The unrestricted value at zero is

    exp(e^w-1)=S exp(-e^u(1-cos v)) exp(i e^u sin v).

Its modulus is >0.78 S because exp(-E V^2/2)>0.78. Its real part is at least 0.78 S (1-(E V)^2/2), using 0<=e^u sin v<=E V and cos x>=1-x^2/2. The exact inequalities

    0.78-0.095-(D-1)>0.491,
    0.78(1-(E V)^2/2)>0.095+(D-1)

show that for this entire rectangle, all caps, and |z|<=R,

    Re phi_m(z,w)>0,   |z partial_z phi_m(z,w)|<|phi_m(z,w)|.       (3.1)

For w=u real with 0<=u<=U the same conclusion follows from 1-0.233-(D-1)>0.491, now S>=1 and the unrestricted value at zero is real. For -U<=u<0 we use |e^u-1|<0.56 (e^-U>0.44), the degree>=4 tail at 0.56 is <0.005, and phi_m(0,u)>exp(-0.56)-0.005>0.56. The perturbation and derivative increase in real u by positivity, so can be bounded at u=0. They are at most exp(J-1+a0)-1<0.111 and exp(J-1+a0)(J hp+ap)<0.291 respectively. Thus (3.1) also holds on the entire real diameter -U<=w<=U.

For any fixed such w and 0<r<=R, define the continuous real argument

    Psi(theta)=theta+arg phi_m(r e^(i theta),w),   0<=theta<=pi,

where the argument of phi lies in (-pi/2,pi/2) by (3.1). Then

    Psi'(theta)=1+Re(z partial_z phi_m(z,w)/phi_m(z,w))>0.

If w is real, phi at both real endpoints z=r,-r is positive, since real and positive real part, so Psi(0)=0, Psi(pi)=pi. Hence z phi_m(z,w) is strictly in the upper half-plane for every upper-half-disk z. In particular w=z phi_m(z,w) has no real-diameter root.

Consider now the upper semicircle |w|=U, v>0. If u<=u0, the positive-coefficient magnitude bound gives

    |z phi_m(z,w)|<=R phi_m(R,u0)<=R exp(exp(u0+h)-1+a0)<U,

so no root. If u>u0, then v<V and alpha=arg(w)=arcsin(v/U) is positive and satisfies

    5/4 <= alpha/v <= 7/5.

The lower bound follows from sin alpha<=alpha; the upper follows from sin((7/5)v)>=((7/5)-(7/5)^3 V^2/6)v>v/U and (7/5)V<pi/2.

We claim for every 0<=r<=R that

    Im(e^(-i alpha) phi_m(r,w))>0.                          (3.2)

Here is a uniform finite rational proof of that phase inequality, including every cap. Write Y=exp(u+H(r)), so Y0<Y<Y1, and

    phi_m(r,w)=sum_(j=0)^m h_(m-j)(r) Y^j exp(i j v)/j!,
    h_s(r)=[q^s] exp(sum_(k>=2) F(r^k) q^k/k).

Put d_s=sum_(i=0)^s (-1)^i/i!. These are the nonnegative coefficients of exp(-q)/(1-q), equivalently derangement proportions. Expanding the factor with A=F-1 shows

    d_s<=h_s(r)<=min(1+eps,d_s+eps),  eps=0.055,

because the other factor has nonnegative coefficients, constant 1 and total value at q=1 equal to exp(K(r))<=exp(a0)<1+eps. In particular d_0=1,d_1=0, 1/3<=d_s<=1/2 for s>=2 and d_s<=3/8 for s>=3 by the alternating-series estimates.

The exact lower bound on sin(jv-alpha)/v is L_j, where

    L_0=-7/5, L_1=-2/5,
    L_j=max(-(j-5/4), j-7/5-(j-5/4)^3 V^2/6)   (j>=2).

For j>=2 this follows from 0<(j-7/5)v<=jv-alpha<=(j-5/4)v and sin x>=max(-x,x-x^3/6) for x>=0. For j=0,1 use sin x>=x for x<=0. The certificate checks L_j>0 for 2<=j<=6 and L_j<0 for 7<=j<=15. For m=3,...,7, the sum of the lower bounds is positive: use d_(m-j) Y0^j/j! for positive L_j, and min(1+eps,d_(m-j)+eps) Y1^j/j! for negative L_j. For every m>=8 a single positive lower bound is

    -(3/8+eps)(7/5+(2/5)Y1)
    +sum_(j=2)^6 L_j Y0^j/(3 j!)
    +(1+eps) sum_(j=7)^15 L_j Y1^j/j!
    -(1+eps) Y1^16/(15! (1-Y1/16)) > 0.

For j=0,1 use the upper bound 3/8+eps on h; for j=2,...,6 use h>=1/3; for j>=7 use h<=1+eps and for j>=16 the simpler lower bound sin(jv-alpha)>=-jv. Extending negative sums beyond m only decreases the lower bound. The last bound is positive by exact rational computation (approximately 0.043, not used as evidence). This establishes (3.2) for every finite cap and also infinity by taking the cap truncations to infinity with the same fixed F,T in the padded expansion (absolute convergence at q=1). 

By (3.1), arg(phi_m(r,w)) is between -pi/2 and pi/2. Since 0<alpha<pi/2, (3.2) implies arg(phi_m(r,w))>alpha. Consequently the strictly increasing Psi(theta) is >alpha throughout 0<=theta<=pi and remains <3pi/2. It cannot equal alpha modulo 2pi, so w=z phi_m(z,w) is impossible on this circular boundary for upper-half-plane z, and even for z>0 real. This finishes the boundary exclusion.

## 4. Unique analytic upper-half-disk root and slit continuation

For z in the connected open upper half-disk |z|<R, Im z>0, the entire function of w

    w-z phi_m(z,w)

has no zeros on the boundary of the upper half-disk |w|<U, Im w>0, by Section 3. The argument principle makes its number of zeros inside (with multiplicity) constant in z. At small z=i delta, delta>0, Rouche's theorem on the full circle |w|=U gives just one zero, and this zero is w=z+O(z^2), since phi_m(0,0)=1. It is in the upper half-disk. Hence everywhere in the upper z-half-disk there is exactly one root, simple. The holomorphic implicit function theorem defines T(z) there, equal to the original series near zero. Reflection supplies the lower branch. Put F(z)=exp(T(z)+H(z)). Throughout these domains,

    |T(z)|<U, |F(z)|<=exp(U+h)<Y1<3.                         (4.1)

For real x negative, F(x^k)>0 since |F(x^k)-1|<=F(1/5)-1<=1/2; H(x) is real. The cycle-index formula then makes phi_m(x,u)>0 and partial_u phi_m(x,u)>0 for real u, including infinity. The equation u-x phi_m(x,u)=0 has a unique simple real root in (-U,0): signs at -U and 0 follow from Section 3's magnitude bound, and the derivative is >1. Its x derivative is positive by (3.1), since (phi+x partial_x phi)/(1-x partial_u phi)>0. Its local continuation to Im z>0 therefore lies in the upper w-half-disk and must equal the unique root. Thus the two branches join across (-R,0).

For positive x define g_x(u)=x phi_m(x,u)-u on [0,U]. It is strictly convex, with positive second derivative (the exponential terms have nonnegative coefficients with a positive j>=1 term). Its minimum is continuous and strictly increasing in x: phi_m(x,u) has nonnegative x coefficients and is bounded below by a positive constant on the compact set. The exact bounds yield a uniform critical crossing rho with

    47/200=0.235 < rho < 1/4.

For the lower inequality, at x=47/200 and u=0.55 the upper bound x exp(exp(u+H_b(x))-1+H_a(x)) is strictly less than u (certificate). For the upper inequality at x=1/4, the m=3 term gives a pointwise lower bound for all u>=0, by the nonnegative padded expansion:

    g_x(u)>= x [exp(3(u+h0))+3(1+x^2)exp(u+h0)+2(1+x^3)]/6-u,

where h0=x^2/2+x^3/3<=H(x). This right side is strictly positive on [0,U], as certified by its supporting tangent at u=0.57: bound its value from below and derivative from both sides with the rational exponential bounds; the tangent exceeds zero even on the full distance interval [-U,U] from its point of tangency. Also g_x'(U)>=x(exp(3U)+exp(U))/2-1>0 for x>=47/200 (certified at the left endpoint). Therefore the unique zero of the minimum occurs at rho, attained at an interior double root tau (g_rho(0)>0 and g_rho'(U)>0). For 0<x<rho the smaller positive root is simple in (0,U), with positive x derivative because 1-x partial_u phi>0 and phi+x partial_x phi>0. Its local upper continuation agrees with the unique upper root. This joins the two analytic branches on the whole real interval (-R,rho).

For real x in (rho,R], there are no real roots u in [-U,U]: for nonnegative u the minimum is positive, and for negative u the expression x phi-u is positive. There are also no roots on the upper semicircle, by Section 3. The argument principle and continuity in z show exactly one simple interior upper root at every such real x (including R by local analytic continuation); its limit from above is the upper boundary value T_+(x). The lower boundary is its conjugate. We have therefore constructed the analytic continuation on the disk slit along [rho,R), with uniformly bounded branches (4.1) and positive imaginary T_+ on the slit. No general implicit-schema asymptotic or unquantified continuation radius is needed.

## 5. Uniform positive density and quantitative moment gap

Write T_+(x)=u+iv with 0<v<U, |u|<U for rho<x<=R. At rho the real g_rho is nonnegative on [-U,U], including negative u. For real u there, positivity of the original z expansion gives phi_m(rho,u)>=phi_m(0,u)>1/2 (for u<0 use the 0.56 bound in Section 3; for u>=0 use the positive padded constant term 1). Thus

    g_x(u)>=g_rho(u)+(x-rho) phi_m(rho,u)>(x-rho)/2.

Taking the real part of the equation T=x phi_m(x,T) and using 1-cos(jv)<=j^2 v^2/2 in the nonnegative exponential expansion in u yields

    g_x(u)=x(phi_m(x,u)-Re phi_m(x,u+iv))
           <= (x v^2/2) partial_u^2 phi_m(x,u) < 5 v^2.

Indeed partial_u^2 increases in u up to U, then is bounded by the unrestricted derivative using padded positivity, and

    (R/2) exp(Y1-1+a0)(Y1^2+Y1)<5

is an exact rational-certified inequality. Hence v>sqrt((x-rho)/10). On the positive slit H(x)>=0, so

    Im T_+(x)=v,
    Im F_+(x)=exp(u+H(x)) sin v >=exp(-U)(1-U^2/6)v > v/3.

With pi<4 and R/10>(12/80)^2, both functions G=F,T have cut density

    p_G(x)=Im G_+(x)/pi > (1/80) sqrt((x-rho)/R),     p_G(x)<3.

As in the signed proof, Cauchy's formula deformed to the slit plus the outer circle gives for a_n=[z^n]G

    a_n=M_n+E_n,
    M_n=int_(rho)^R p_G(x) x^(-n-1) dx,
    |E_n|<=3 R^(-n).

One can first take a radius R'<R and avoid the slit by narrow detours. The uniform bound (4.1) makes the small rho detour vanish, justifies dominated convergence of the two straight boundary integrals, and bounds the outer circle. Then let R' tend to R. The orientation gives the upper-minus-lower jump and hence the positive sign.

For n>=64, use intervals I=[rho(1+1/n),rho(1+2/n)] and J=[rho(1+3/n),rho(1+4/n)], both inside [rho,R] since rho<1/4. The density there is >1/(100 sqrt n) because rho/R>4/5>(80/100)^2. The factor x^(-n-1)>rho^(-n-1)/160 since e^5<160. Thus both masses of dmu_n=p_G(x)x^(-n-1)dx exceed rho^(-n)/(16000 n^(3/2)). On I times J the separation factor (x-y)^2/(xy)>1/(2n^2) since rho/R>4/5. Symmetrize the determinant:

    M_(n-1) M_(n+1)-M_n^2
       = (1/2) int int [(x-y)^2/(xy)] dmu_n(x)dmu_n(y)
       > rho^(-2n)/(2*16000^2 n^5).

For n>=1, M_n<=3 rho^(-n)/n<=3 rho^(-n). The absolute difference between the determinant of a and that of M is bounded by expanding the three products containing errors, giving

    9 rho^(-2n) [(rho/R)^(n+1)+(rho/R)^(n-1)
         +2(rho/R)^n+2(rho/R)^(2n)]
       <=54 rho^(-2n)(25/27)^(n-1).

The certificate proves

    54*2*16000^2*750^5*(25/27)^749<1,
    (751/750)^5*(25/27)<1.

The second makes n^5*(25/27)^(n-1) decrease for n>=750. Hence every forest/tree determinant is strictly positive there, uniformly for all m>=3 and infinity.

## 6. Exhaustive finite closure and reproduction

[logconvex_all99.cpp](../sims/logconvex_all99.cpp), exact blob c7665c84ab9feab7be81b3dd19a3f8573073ae96, computes the coefficients by exact GMP arithmetic. For finite cap m it uses

    n f_n=sum_(i=1)^n f_(n-i) sum_(d|i) d t_d,
    k b_(k,n)=sum_(i=1)^k sum_(d>=1, id<=n) f_d b_(k-i,n-id),
    t_(n+1)=sum_(k<=m) b_(k,n),

with b_(0,0)=1, b_(0,n>0)=0, f_0=t_1=1; this is the same exact cycle-index recurrence as in the verified original proof. The code skips zero terms where the remaining weight is below the remaining group count and treats i=k separately. For infinity, B_infty is the Euler product of nonempty forest types, so t_(n+1)=b_n where n b_n=sum_(i=1)^n b_(n-i) sum_(d|i) d f_d, b_0=1. All divisions are asserted exact.

The local run

    python3 logconvex_all99.py
    g++ -O3 -std=c++17 logconvex_all99.cpp -lgmpxx -lgmp -o logconvex_all99
    ./logconvex_all99 750 16

passed all rational constants, every forest determinant n=1,...,749 and tree determinant n=2,...,749 for m=3,...,16 and infinity, with exactly the exceptions in Section 1. For all remaining finite caps m>=16 the counts lie coefficientwise between cap 16 and infinity. The program checks for every desired positive determinant that the product of adjacent coefficients at cap 16 strictly exceeds the square of the middle coefficient at infinity, for forests and trees. These 749+746 cross-endpoint inequalities are all strict, hence imply the same for every intermediate cap. At tree n=3,5 the three coefficients stabilize (at most five nonempty groups can occur in a tree of size <=6), and code also checks equality of endpoints. No sampling, numerical roots or floating-point comparison is used in the proof. Thus the finite prefix and uniform infinite tail completely prove Section 1. QED.

Independent review of the analytic root-count argument and exact replay requested. The analytic proof is prose; no end-to-end Lean claim. The scope is a new strengthening of the source's eventual result and of the earlier signed result. The verified original Conjecture 4.2 remains unchanged and is not recounted.
