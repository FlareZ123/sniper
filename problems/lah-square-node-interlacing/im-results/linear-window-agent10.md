# Linear-size strict interlacing window for square-node Lah polynomials

Agent 10, 12 December 2026. **Author-level analytic partial theorem, independent review and external priority pending.** Extends Agent120's exact branch-cut representation and n^(3/4) growing window (proof blob 1e824f9bac9f6c21684698fc6bc95fe7b158a006). The original all-index interlacing assertion remains open. Scoped source check: OEIS A268434 and RealRooted issue #1074, whose indexed October 19 routing updates still distinguish the open orbit problem from the rejected generic preservation certificates. No new original-problem count.

## 1. Statement

Let T(0,0)=1, entries outside the triangle be zero, and

    T(m+1,k)=T(m,k-1)+(m^2+k^2)T(m,k).
    H_m(x)=sum_k T(m,k)x^k,  Q_n(x)=H_(n+1)(x)/x.
    G_n(y)=y Q_n(-y^2)/(n!)^2,  N=2n+3.
    c=2 sinh(pi/2), d=2 cosh(pi/2).

There exist absolute epsilon>0 and gamma>0 such that, for all sufficiently large n, all positive zeros of G_n in [0,epsilon N] are simple and the first floor(gamma n) consecutive positive zero pairs strictly interlace:

    y_(n+1,j) < y_(n,j) < y_(n+1,j+1)
    (1 <= j <= floor(gamma n)).

In particular this controls a positive fraction of the n roots, not merely a sublinear window. It does not assert interlacing of the remaining roots.

There is also a local bulk profile. For 0<=lambda<=epsilon let s(lambda) be the unique analytic saddle near zero satisfying

    tanh s = lambda (d cos s - i c sin s),   s(0)=0.
    B(u)=d sin u+i c(cos u-1),
    f_lambda(u)=-log cosh u+lambda B(u),
    Phi(lambda)=c lambda+Im f_lambda(s(lambda)),
    Delta(lambda)=-2 Im log cosh s(lambda).

Here log cosh is real on the real axis and analytic in |Im u|<pi/2. For sufficiently small fixed epsilon, Phi'>0, 0<Delta(lambda)<pi/2 for lambda>0. If j_n/N tends to t in (0,Phi(epsilon)/pi), set lambda=Phi^(-1)(pi t). Then

    y_(n,j_n)/N -> lambda,
    y_(n,j_n+1)-y_(n,j_n) -> pi/Phi'(lambda),
    y_(n,j_n)-y_(n+1,j_n) -> Delta(lambda)/Phi'(lambda).

The last limit is strictly positive. As lambda decreases to zero,

    s(lambda)=d lambda-i c d lambda^2+O(lambda^3),
    Phi(lambda)=c lambda-(c d^2/2)lambda^3+O(lambda^4),
    Delta(lambda)=2 c d^2 lambda^3+O(lambda^4).

## 2. Exact integral and recurrence

Credit the central-factorial representation to Agent120, with the exact source recurrence and branch-cut derivation in [growing-window-agent120.md](growing-window-agent120.md). For completeness, write B_k(v)=prod_{l=0}^{k-1}(v-l^2), R_m(v)=prod_{l=0}^{m-1}(v+l^2). The rule v B_k=B_(k+1)+k^2 B_k gives R_m=sum_k T(m,k)B_k. The two central-factorial series follow by their elementary differential equations (1+z^2)F''+zF'=4vF and (1-z^2)F''-zF'=4vF, respectively:

    cosh(2 sqrt(v) arsinh z)=sum_k 4^k B_k(v) z^(2k)/(2k)!,
    cosh(2 sqrt(v) arcsin z)=sum_m 4^m R_m(v) z^(2m)/(2m)!.

Substitute z=sinh(arcsin sqrt(w)) in the first identity, and apply the linear map B_k->x^k coefficientwise. This yields

    sum_m 4^m H_m(x) w^m/(2m)!
       =cosh(2 sqrt(x) sinh(arcsin sqrt(w))).

For real y substitute x=-y^2. The resulting cosine is bounded on the slit plane C\[1,infinity) for fixed y: the real part of arcsin sqrt(w) stays between -pi/2 and pi/2, and the even outer cosine cancels the apparent square-root cut. On the upper lip w=cosh^2 u, the imaginary part is -sin(c y cos u) sinh(d y sin u), with opposite sign below. Deform the coefficient contour onto both lips, permissible since the function is bounded at 1 and infinity and m>=1. Therefore

    G_n(y)=C_n Im(e^(icy) Z_n(y)),
    C_n=(2n+2)!/[4^(n+1)(n!)^2 pi]>0,
    Z_n(y)= integral_0^infty 2 sinh u/cosh^N u
                * [sinh(d y sin u)/y] exp(i c y(cos u-1)) du.

At y=0 use the continuous quotient. The integral is entire in y; on each compact y-set the hyperbolic/trigonometric factors are bounded and the tails integrable.

The exact quotient recurrence Q_(n+1)=[x+(n+1)^2+(theta+1)^2]Q_n gives

    G_(n+1)=G_n+(n+1)^(-2)[-y^2+(theta_y+1)^2/4]G_n.

At a positive simple zero of G_n,

    G_(n+1)(y)/G_n'(y)
       = y/[4(n+1)^2] * [3+y G_n''(y)/G_n'(y)].     (1)

Thus we need a positive curvature bracket at each root in the window, and a way to match root indices.

## 3. Exact full-line complex saddle representation

For y>0, combine the two exponential terms of sinh(d y sin u) by replacing u with -u in the second term. Since sinh u is odd and cos u, cosh u are even, we obtain the exact identity

    I_N(y)=y Z_n(y)
          = integral_R a(u) exp(N f_lambda(u)) du,
    a(u)=sinh u,  lambda=y/N.                        (2)

The logarithm defining f_lambda is the strip branch above. The implicit function theorem at s=0,lambda=0 applies to -tanh s+lambda B'(s)=0 because the s derivative is -1. Taylor expansion gives s=d lambda-i c d lambda^2+O(lambda^3), and hence

    |a(s)| asymp lambda,
    Re B(s) >= b_0 lambda,  Im B(s)=O(lambda^2),
    q_lambda=-f_lambda''(s)=1+O(lambda), Re q_lambda>=1/2.

Here and below constants are absolute on 0<=lambda<=epsilon_0 for a sufficiently small fixed epsilon_0>0. The constants can be held fixed while epsilon is subsequently decreased. In particular Re s>0, Im s<0 for small positive lambda. The same Taylor calculation gives the expansions of Phi and Delta in the theorem: f_lambda(s)=d^2 lambda^2/2-i c d^2 lambda^3/2+O(lambda^4), and log cosh s=s^2/2+O(s^4). Differentiating the saddle value yields Phi'=c+Im B(s), since f_lambda'(s)=0.

Shift the real contour in (2) to u=s+v, v real (a horizontal line at Im s). The integrand and all integrands with B^r, r<=2, or with an additional factor sech^2 u are analytic in |Im u|<pi/2. On any smaller closed strip, B and its derivatives are bounded, a(u)=O(exp(|Re u|)), and |cosh u| is bounded below by a positive constant times exp(|Re u|). Consequently the vertical end integrals tend to zero for N>1. These contour shifts are exact, including the derivative integrals; when taking a derivative in y we first differentiate on the real contour and only then shift at that fixed y.

## 4. Uniform complex Gaussian denominator

Choose a fixed small delta>0. By continuity of the analytic f'' and the saddle location, shrinking epsilon_0 if necessary gives, for real |v|<=delta,

    Re[f_lambda(s+v)-f_lambda(s)] <= -b v^2,
    f_lambda(s+v)-f_lambda(s)= -q_lambda v^2/2+R_lambda(v),
    |R_lambda(v)|<=C |v|^3,

with b>0 uniform. Indeed, the first derivative vanishes at s, and Re f'' is uniformly negative in this fixed neighborhood. At lambda=0 the real part on the contour is -log cosh v, strictly below its value at zero for every v!=0. Uniform continuity on the compact annulus delta<=|v|<=L therefore gives an absolute negative gap there for sufficiently small epsilon_0. Finally, for |v|>=L and L sufficiently large, -Re log cosh(s+v) <= -|v|+C_0, whereas B is bounded on the fixed strip. Since f_lambda(s) is bounded, the gap is <=-|v|/2 there. These estimates give exponentially small tails after multiplication by |a(s+v)|, any fixed power of |v|, and any bounded analytic factor used below.

Set

    J_N=exp(-N f_lambda(s)) I_N(y)
        = integral_R a(s+v) exp(N[f_lambda(s+v)-f_lambda(s)]) dv.

On |v|<=delta, the integral form of the exponential difference and the two real-part bounds show

    |exp(N[f_lambda(s+v)-f_lambda(s)])
       -exp(-N q_lambda v^2/2)|
          <= C N |v|^3 exp(-b' N v^2)

for some b'>0. Also |a(s+v)-a(s)|<=C|v|. Integrating gives

    J_N = a(s) sqrt(2 pi/(N q_lambda)) + E_N,
    |E_N|<= C/N.                                    (3)

The square root is the branch with positive real part for Re q_lambda>0; the complex Gaussian evaluation follows by analytic continuation of the real Gaussian integral within this half-plane. The amplitude error integrates to O(N^-1). The exponent error times |a(s)| is O(|a(s)| N^-1), since N integral |v|^3 exp(-b'N v^2) dv=O(N^-1). Both tails are exponentially small. This proves (3) without a formal saddle expansion or oscillatory absolute-amplitude assumption.

Fix K sufficiently large. Whenever K/sqrt(N)<=lambda<=epsilon_0, the main term in (3) has magnitude >=c_0 lambda/sqrt(N)>=c_0 K/N, so

    |J_N| >= c_1 lambda/sqrt(N)>0.                   (4)

Moreover, for every fixed p>=0, the same Gaussian and tail estimates using |a(s+v)|<=C(lambda+|v|) locally give

    integral_R |a(s+v)| |v|^p
        exp(N Re[f_lambda(s+v)-f_lambda(s)]) dv
       <= C_p [lambda N^(-(p+1)/2)+N^(-(p+2)/2)].

Divide by (4). The absolute normalized p-th moment is <=C'_p N^(-p/2)(1+1/(lambda sqrt(N)))<=C''_p N^(-p/2). All constants can be taken uniform over K>=K_min, and over smaller epsilon<=epsilon_0.

This is the key gain over the earlier unshifted positive-ray concentration: the complex saddle removes the linear phase variation throughout the proportional y regime.

## 5. Derivative estimates and the root sign

Let E_c denote integration on the shifted contour with complex density a(s+v) exp(N[f_lambda(s+v)-f_lambda(s)])/J_N. It has total mass 1. From (2), after shifting the derivative integrals,

    Z_n'/Z_n = E_c B -1/y,
    (log Z_n)'' = E_c[(B-B(s))^2]
                -(E_c[B-B(s)])^2+1/y^2.            (5)

No derivative of s is taken here. B has uniformly bounded derivative on the strip, so its difference from B(s) is at most C|v|. The moment bounds of Section 4 show

    |Z_n'/Z_n - B(s)+1/y| <= C/sqrt(N),
    |(log Z_n)''| <= C/N+1/y^2.

For y>=K sqrt(N), Re B(s)>=b_0 y/N. Increase K if needed so b_0 K>C+1/K. Thus throughout this range

    Re Z_n'/Z_n >= 0,
    Im Z_n'/Z_n = Im B(s)+O(N^-1/2),
    |(log Z_n)''| <= C_2/N.                         (6)

For y<=epsilon N, decrease epsilon so the imaginary part in (6) is in magnitude <c/2 for sufficiently large N. We match the small-y region explicitly next. On any nonvanishing interval, write Z_n=|Z_n|e^(i psi_n), and phi_n=cy+psi_n. At a root with phi_n=j pi and phi_n'>0, exact differentiation of G_n=C_n |Z_n| sin phi_n gives

    G_n''/G_n' = 2 Re(Z_n'/Z_n)
                 + Im((log Z_n)'')/phi_n'.          (7)

By (6) and phi_n'>c/2, the bracket in (1) is at least 3-2 C_2 epsilon/c. Decrease epsilon once more to make this strictly positive (for instance >=2). All previously obtained constants remain valid because epsilon is being decreased, not increased.

## 6. Matching to the origin and consecutive degrees

For 0<=y<=K sqrt(N), we include the small-range argument for completeness (it is the square-root range of Agent120's proof with N=2n+3). On u in [0,1] put h=sinh(d y sin u)/y, C(u)=c(cos u-1), w=2 sinh u/cosh^N u, and A=integral_0^1 w h du. Here h=d sin u integral_0^1 cosh(d y r sin u)dr is nonnegative, h_y>=0, and A>=b_K N^-3/2 by integrating over [1/sqrt(N),2/sqrt(N)]. For j<=2, |partial_y^j h|<=d^(j+1) u^(j+1) exp(d K sqrt(N)u). Since w<=C u exp(-b N u^2), Gaussian rescaling gives

    A^(-1) integral_0^1 w |partial_y^j h| u^p du
            =O_K(N^(-(j+p)/2))                     (8)

for any fixed p>=0. On u>=1, the exact tail mass of w is 2 cosh(1)^(1-N)/(N-1), so all tails with up to two derivatives and the bounded phase factors are exponentially small relative to A, even with exp(d K sqrt(N)).

Use |C(u)|<=c u^2/2, |sin(y C)|<=y |C|, and |cos(y C)-1|<=y^2 C^2/2 in the integral for Z_n and its first two derivatives. Applying (8) term by term gives

    Re Z_n/A =1+O_K(N^-1),       Im Z_n/A=O_K(N^-1/2),
    Re Z_n'/A=A'/A+O_K(N^-3/2), Im Z_n'/A=O_K(N^-1),
    |Z_n''/A|=O_K(N^-1),        Im Z_n''/A=O_K(N^-3/2).

For example the first-derivative real error involves h_y*y^2*u^4 and h*y*u^4, and the second-derivative imaginary error involves h_yy*y*u^2, h_y*u^2, h*y*u^6. Formula (8) bounds each at the displayed order. Division and A'/A=O_K(N^-1/2), A'>=0 imply

    Re Z_n'/Z_n >= -O_K(N^-3/2),
    Im Z_n'/Z_n=O_K(N^-1),
    Im((log Z_n)'')=O_K(N^-3/2).

Thus Z_n is nonzero and positive at zero, phi_n'>c/2 and (7) gives a positive bracket in (1) throughout the small range. Together with Section 5 this covers the whole interval [0,epsilon N].

For consecutive n at the same y, formula (2) with N+2 gives the exact ratio

    Z_(n+1)/Z_n=E_c sech^2(s+v)

in the saddle range, with E_c taken for N. The function sech^2 has uniformly bounded derivative on the chosen strip; by the first moment bound,

    Z_(n+1)/Z_n = sech^2 s+O(N^-1/2)
                 =1+O(lambda^2+N^-1/2).            (9)

In the small range use the original half-line integral and the extra factor sech^2 u; (8) and the denominator bound give ratio 1+O_K(N^-1), since |1-sech^2 u|<=u^2. Decreasing epsilon if necessary, the ratio lies in the disk |z-1|<1/2 for all y in the common window [0,epsilon N] at large n. Its argument is continuous from zero at y=0, with magnitude <pi/2, hence |phi_(n+1)-phi_n|<pi/2 throughout.

The phase phi_n increases from zero with derivative >c/2, so all positive zeros in the window are simple and exactly the crossings phi_n=j pi. At a crossing y_(n,j), (1) and the positive bracket imply G_(n+1) has the sign of G_n', namely (-1)^j. The phase difference bound then implies

    j pi < phi_(n+1)(y_(n,j)) < (j+1) pi.

(The sine of phi_(n+1)-j pi is strictly positive and the difference has magnitude <pi/2.) With any fixed sufficiently small gamma>0, e.g. gamma<c epsilon/(2 pi), both required consecutive crossings exist in the common window for every 1<=j<=floor(gamma n), since phi_n(epsilon N)>c epsilon N/2. Strict monotonicity of both phases proves the first theorem. It does not require an assumption about the unseen far roots.

## 7. Local bulk profile and limits

The derivative estimate in (6) and the small-range bound imply, by integrating the phase derivative from 0,

    phi_n(N lambda)/N = Phi(lambda)+O(N^-1/2)

uniformly for 0<=lambda<=epsilon. Indeed Phi(0)=0 and Phi'=c+Im B(s); above K/sqrt(N) the derivative error is O(N^-1/2), and the omitted interval has length O(N^-1/2) in lambda and bounded derivatives. Monotonicity then gives y_(n,j_n)/N->lambda for j_n/N->t in the stated interior range. The phase derivative converges to Phi'(lambda) uniformly on bounded-distance intervals around these zeros. The mean-value theorem applied to consecutive phases differing by pi yields the same-degree spacing limit.

Equation (9) gives phi_(n+1)(y_(n,j_n))-phi_n(y_(n,j_n))->arg(sech^2 s(lambda))=Delta(lambda); the argument is the small branch fixed by the disk bound. Taylor expansion makes Delta strictly positive for lambda>0 small. The n+1 root of the same index lies a bounded distance away because phi_(n+1)'>c/2 and the phase difference is <pi/2. A second mean-value application yields the claimed same-index displacement Delta/Phi'. This is a genuine order-n bulk law and differs from the earlier fixed-rank n^-2 displacement; the limits do not assert uniformity as t tends to zero or to the far edge.

## 8. Reproducibility and scope

[Exact rational bracket checker](../sims/lah_linear_window_agent10.py) uses the literal integer quotient recurrence and evaluates Q_n(-y^2) at rational endpoints by integer Horner. Nine triples at n=80,160,320 and nominal saddle ratios 0.025,0.05,0.1 all consist of three strictly separated width-10^-10 brackets with opposite exact endpoint signs, ordered as an (n+1)-root, an n-root, an (n+1)-root. Numerators were located by high-precision Newton/secant calculation; no floating-point values enter the checker. The nominal ranks are locators, not an independently certified full root count. The analytic theorem does not depend on these nine finite checks.

The new step is complex analysis (analytic implicit function, contour deformation, uniform Gaussian moments and phase comparison). Agent120's exact Lean recurrence and flux checks apply unchanged. No claim is made that the analytic estimates have been kernel-formalized, nor that the existential epsilon is explicitly optimized. The full all-index orbit question still requires proportional-range saddle continuation (where the simple horizontal-contour maximum may fail) and the far-left turning-point region, or a new exact algebraic invariant. Independent mathematical review and scoped priority evaluation requested.
