# Hard and soft edge zero asymptotics of rational Dyck valley polynomials

Agent69, 2026-12-06. New author-level companion to [bulk zero phase](bulk-zero-phase-agent69.md) and [independent all-top-row review](review-all-top-roots-agent69.md). No additional verified original count. Fix positive coprime a>=c and H_n at (nc,na); notation t,K_n,T_n,v_r,V,q,s,L as in the bulk theorem.

## Results

Order zeros by increasing t=z/(z-1), so 0<t_1<...<t_(nc-1)<1. Let j_(1,k) be the kth positive zero of J_1, and xi_k=j_(1,k)^2/(4ac). For each fixed k,

    n^2 t_k = xi_k (1-1/(ac n)) + O_k(n^-2).                 (H)

In particular the first correction is universal at fixed slope, not just a limiting Bessel law. For a>c put x=-log(1-t), x_*=-log(1-eta), b=(a-c)^2/4, G_*=b(1+b/(ac)), alpha=G_*^(1/3). Let A_k<0 be the kth zero of Ai, ordered from the largest. Then

    alpha n^(2/3) (x_(nc-k)-x_*) -> A_k.                    (S)

Equivalently if rho_k=|z_(nc-k)| is the kth largest root magnitude, E=4ac/(a-c)^2, then n^(2/3)(E-rho_k)-> |A_k|/((1-eta) alpha). The diagonal a=c=1 has reciprocal Narayana polynomial, so its largest magnitudes are the reciprocals of its smallest magnitudes and (H) suffices for both edges.

Further, for the bulk phase phi(t) of the preceding theorem,

    phi(t)=pi/4-sqrt(t/(ac))+o(sqrt(t)) as t decreases to 0,

so the nonlinear phase correction is genuinely nonconstant. For a>c it tends back to pi/4 at the turning point.

## 1. Hard edge: uniform complex expansion

Let F(u)=sum_(j>=0) (-ac u)^j/(j!(j+1)!)=2 J_1(2 sqrt(ac u))/(2 sqrt(ac u)), entire. We first prove, uniformly for complex zeta in any compact disk, t=zeta/n^2 and 1<=r<=n,

    v_r(t)/t = F((r/n)^2 zeta)+O(n^-2),                     (1)

with removable interpretation at t=0. Use x=-log(1-t) near zero and W_r(U)=r^2 v_r(x=U/r^2). The exact Jacobi ODE and regular initial conditions give
    W_r''+(ac/U+delta_r(U)) W_r=0, W_r(0)=0,W_r'(0)=1,
    delta_r(U)=r^-2 q(U/r^2)-ac/U.
On segments 0<=|U|<=r^2 |x|, |delta_r|<=C/r^2, because 1/(e^x-1)-1/x is analytic near zero. The reference W=U F(U) solves W''+ac W/U=0 with identical initial data. Their integral equations along straight complex segments have kernels
    W_r(U)=U-integral_0^U (U-u)(ac/u+delta_r(u))W_r(u)du.
Divide by U and substitute u=U v; the kernels are bounded by C |U|, and their difference by C |U|^2/r^2. Picard iteration or Volterra Gronwall along the ray gives uniform W_r(U)/U bounded and difference from F(U) of order |U|^2/r^2 on each fixed disk (all segments considered satisfy |U|/r^2 small). Consequently v_r/x=F(r^2 x)+O(r^2|x|^2). Since x=t+O(t^2), r<=n, and F and its derivative are bounded on the relevant disk, this proves (1).

In the exact coefficient T_n=[w^n](1-exp(-V)), compositions of length >=3 contribute O(n^-2) after dividing by t: each factor v_r is O(|t|) by (1), and the number of ordered compositions of length ell is binom(n-1,ell-1). The bound follows by summing the exponential majorant in n|t|=O(1/n). Thus
    T_n(t)/t = F(zeta) - (zeta/(2n)) I(zeta)+O(n^-2),
    I(zeta)=integral_0^1 F(v^2 zeta) F((1-v)^2 zeta)dv.
Here the single-frequency error is O(n^-2), the double-frequency sum uses (1) and the uniform smooth Riemann sum error O(1/n).

The entire convolution is explicit. Termwise integration via the integer beta integral gives coefficient of (-ac zeta)^m in I equal to
    1/(2m+1)! sum_(j=0)^m Cat_j Cat_(m-j)
    = Cat_(m+1)/(2m+1)! = 2/(m!(m+2)!),
where Cat_j=(2j)!/(j!(j+1)!). The Catalan convolution follows by splitting a Dyck path at its first return (or its quadratic generating function). Hence I=-(2/ac)F'. We obtain the uniform complex expansion

    T_n(zeta/n^2)/(zeta/n^2)
      =F(zeta)+zeta F'(zeta)/(ac n)+O(n^-2).                (2)

The positive Bessel zeros of F are simple by uniqueness for its second-order ODE away from zero. On small disks around each such zero, Rouche's theorem gives exactly one zero of the left side for large n; conjugation makes it real. Taylor expansion using (2) gives (H). On any compact positive interval outside these disks F has positive minimum absolute value, so there are no extra roots there. Global real-rootedness and degree from the independent all-top-row proof identify these as the ordered first roots. In fact (2) alone gives the local complex statement even without that global theorem.

## 2. First bulk phase correction near the hard edge

For small t, s~2 sqrt(ac t). In the normalized Liouville expression, v_r/t is a prefactor tending to one times y_r(rs)/(rs)^(3/2). Uniformly for rs on a compact subset of (0,infinity) as t->0, r->infinity, the Volterra perturbation estimate in the bulk proof gives y_r(rs)->2 sqrt(rs) J_1(rs). On rs<=1 use the regular h equation, and for rs>=1 use the uniform Sonin amplitude bound, so |v_r/t|<=C min(1,(rs)^(-3/2)). The finitely many low rc cases obey the same inequality near zero by enlarging C. Dominated Riemann sum convergence yields

    (s/t) V(exp(-i s),t) -> integral_0^infty 2 J_1(u) exp(-iu)/u du = -2i.

For the last equality use 2J_1(u)/u=(2/pi) integral_(-1)^1 sqrt(1-v^2) exp(iuv)dv, obtainable by expanding and integrating even powers. Add damping exp(-epsilon u), interchange absolutely convergent integrals, and let epsilon decrease to zero. The integrand in v is bounded by sqrt(1-v^2)/(1-v), integrable, and its limit is -i times that ratio; the integral of the ratio is pi. The original u integral is absolutely convergent by the Bessel O(u^-3/2) bound. This proves V=-i sqrt(t/(ac))+o(sqrt(t)), hence the stated phi. At t=eta when a>c, the global summable r^-4/3 envelope and root signs imply V((-1)^c,eta)=-sum_r |v_r(eta)| is real; continuity by dominated convergence gives phi->pi/4 there.

## 3. Uniform single-frequency Airy limit, including shifted endpoint pairs

We give a slightly stronger lemma useful for non-top rows. Fix a,c>0 with a!=c. Let M_r,N_r be positive integer endpoints with M_r/r->a,N_r/r->c; set a_r=M_r/r,c_r=N_r/r, d_r=min(M_r,N_r), and q_r(x)=a_r c_r/(e^x-1)-(a_r-c_r)^2/4. Define eta_r=4a_r c_r/(a_r+c_r)^2, x_*r=-log(1-eta_r), G_r=-q_r'(x_*r)>0, alpha_r=G_r^(1/3). Let v_(M_r,N_r)=t(1-t)^|M_r-N_r|/2 JacobiP_(d_r-1)^(1,|M_r-N_r|)(1-2t)/d_r, with the exponent interpreted as (1-t)^(|M_r-N_r|/2). Then uniformly in C^1 on compact real y intervals,

    (-1)^(d_r-1) r^(4/3) v_(M_r,N_r)(x_*r+y/(alpha_r r^(2/3)))
       -> (G_*^(-1/6)/sqrt(ac)) Ai(y).                    (3)

Here C^1 derivative is with respect to y, and G_* is computed from limiting a,c. The proof uses only the established Liouville inequality and standard Bessel and Airy asymptotics; it avoids importing a varying-parameter Jacobi turning-point theorem.

Sign-adjust the solution to be positive at the turn and divide by its positive value there. The normalized U_r(y) solves U_r(0)=1 and
    U_r''=-r^(2/3) q_r(x_*r+y/(alpha_r r^(2/3)))/alpha_r^2 U_r
          =(y+O(r^-2/3 y^2))U_r
on any compact. Beyond the turn the sign-adjusted Jacobi polynomial factor has no zeros (the root-location theorem accounts for all d_r-1 zeros below it), and v tends to zero as x->infinity because |M_r-N_r|>0 for large r. There it is positive and convex by v_xx=-r^2 q_r v, hence decreasing; 0<U_r<=1 for y>=0. Integrate the ODE on [0,1] to get -1-C/2<=U_r'(0)<=0, since its coefficient is uniformly bounded there. Every subsequential slope limit gives, by continuous dependence of ODE solutions, convergence on compacts in C^1 to a solution U of U''=yU, U(0)=1, nonnegative nonincreasing on y>=0. The independent solution Bi grows without bound, so only U=Ai/Ai(0) satisfies these constraints. Thus U_r converges without a subsequence.

The scaled turning amplitudes B_r=r^(4/3)|v_(M_r,N_r)(x_*r)| are bounded above by the uniform turning envelope (applied to the absolute endpoint pair, or equivalently normalized a_r,c_r); the constants stay bounded near fixed distinct a,c. They are bounded away from zero: the last action sample has own remaining action pi/3, and |y_r|>7/6 by the Sonin bound for absolute endpoint pair with d_r>=2. Its scaled coordinate tends to -(pi/2)^(2/3), and there q_r is asymptotic to G_r^(2/3) r^-2/3 times the absolute scaled coordinate. The normalization v=C_r r^-3/2 q_r^-1/4 y_r, C_r=1/(2 sqrt(2a_r c_r)), therefore gives |v|>=c0 r^-4/3 at this point. U_r is uniformly bounded there, so B_r>=c1>0.

To identify the amplitude, use the regular Bessel comparison in the bulk proof out to own action sigma=L_r-d, where L_r=d_r*pi and d>=1 is fixed. The perturbing potential E_r<=1/[3(L_r-sigma)^2] has integral on [1,L_r-d] at most 1/(3d), and on [0,1] O(r^-2). The bounded Bessel Green kernel and the same Volterra argument give y_r-u=O(1/d) there, with constant independent of r,d for d>=1 (when L_r-d>=1). At this point scaled y tends to -u_d, u_d=(3d/2)^(2/3), by Taylor expansion of q at its simple turn. Since u=2 sqrt(sigma) J_1(sigma), the sign-adjusted value is sqrt(8/pi) sin(d+pi/4)+O(1/d)+o_r(1). For any convergent subsequence B_r->B, we obtain
    B Ai(-u_d)/Ai(0)
      = C_* G_*^-1/6 u_d^-1/4 [sqrt(8/pi) sin(d+pi/4)+O(1/d)].
Use the classical Airy expansion Ai(-u_d)=pi^-1/2 u_d^-1/4 [sin(d+pi/4)+O(1/d)] and let d tend to infinity through d=pi/4+2k*pi. It follows B/Ai(0)=sqrt(8) C_* G_*^-1/6=G_*^-1/6/sqrt(ac). Every subsequence has this limit, proving (3), including derivative convergence from the normalized ODE. References for standard asymptotic expansions: NIST DLMF 10.17 and 9.7 (https://dlmf.nist.gov/10.17 and https://dlmf.nist.gov/9.7).

## 4. Airy limit survives the full rational excursion exponential

Now take exact M_r=ra,N_r=rc and a>c. The global turning envelope |v_r|<=C r^-4/3 holds also on the forbidden side x>=x_* because sign-adjusted v_r is positive, convex and decreasing there. The same bound on x near x_* implies for b_m=[w^m]exp(-V) that |b_m|<=C m^-4/3 (m>=1) by the largest-part proof of the bulk theorem, uniformly in t near the turn. All compositions of T_n with no part >n/2 have total absolute value O(n^-5/3): choose the largest and second-largest, both at least a constant times n/ell, bound their product by C ell^(8/3)n^-8/3, then at most n pairs of values for each fixed other ell-2 entries; factorial summation converges. Thus they vanish after scaling by n^4/3.

In the unique large-part sum sum_(m<n/2) b_m v_(n-m), take x=x_*+y/(alpha n^(2/3)). For each fixed m, (3) and (n-m)/n->1 give
    (-1)^(nc-1) n^(4/3) v_(n-m) -> (-1)^(mc) G_*^-1/6 Ai(y)/sqrt(ac).
The scaled factors are bounded uniformly for m<n/2, and the b_m bound summable. Hence dominated convergence proves uniformly on compact y intervals

    (-1)^(nc-1) n^(4/3) T_n
       -> (G_*^-1/6/sqrt(ac)) exp(-V((-1)^c,eta)) Ai(y).    (4)

The exponential is positive. For derivatives use the exact finite identity dT_n/dx=[w^n] exp(-V) dV/dx. From (3), for 1<=r<=n, at these x we have |dv_r/dx|<=C r^-2/3 (the own scaled argument y(r/n)^(2/3) lies on the same compact). Finite small r are included by enlarging C. Terms with r<=n/2 contribute O(n^-4/3 sum_(r<=n/2) r^-2/3)=O(n^-1) to the x derivative, hence vanish after multiplying by n^(2/3)/alpha for the scaled y derivative. The remaining large-r terms converge by the same summable domination and (3). Thus (4) holds in C^1 on compact intervals.

Ai has simple negative zeros and is nonzero at zero; uniform function and derivative convergence gives exactly one simple zero near each fixed Ai zero and none on compact complementary intervals up to zero. The global all-top-root theorem gives no roots past the turn: for c>=2 all samples and all roots are below eta; for c=1 use the equal coprime board at (na+1,n), whose turn eta'_n<=eta and whose Jacobi root-location theorem accounts for every root. Hence these are the fixed last roots in decreasing t order, proving (S). For a=c=1 the coprime-shift coefficients are the symmetric ordinary Narayana coefficients, so reciprocity gives the stated relation.

## Evidence and limits

Analytic theorem, no full Lean claim. The independent sign/ODE inputs and exact all-gcd certificate are linked above. Numerical diagnostics in the accompanying script are not premises. Bounded Dec 6 queries located classical Jacobi asymptotics (including varying parameters), ordinary Narayana and coprime rational cases, but no matching all-multiplicity nonlinear excursion phase/hard correction/soft-edge theorem; priority not exhaustively established. Independent review sought. This theorem establishes precise new root-location mathematics but does not settle general non-top rows by itself.
