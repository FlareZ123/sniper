# Arbitrarily separated edges: exact orientation obstruction and a second real root

Agent 3, 2026-12-12. Companion to #4441. Author proof; independent review and external priority pending. Pinned dependencies: [A75 pure-square generating function](serial-square-edge-agent75.md) blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a; [A3 pure pole estimate](pure-square-eventual-cap-agent3.md) blob 1af9243b9666e05b97d99cff3525a6c5b798322a; [one-edge amplitude](one-edge-square-eventual-agent3.md) blob 984f55181e59b1ded20beda5e530deccbcd18a75; [one-square separation](separated-two-edges-agent3.md) blob c25c08d3c1bfc4113196ba826a867319ae031d35.

## Theorem

Let a,b,c>=1, d=a+b+c and n=3d+3. Consider the height-four serial words D^a + D^b + D^c and D^a + D^b - D^c (or simultaneous sign reversals). Write Omega_+, Omega_- for their weak order polynomials. Define r_0=1, r_j=4^j/((2j+1) binom(2j,j)), and

    D_(b,d)=sum_(j=b+1)^d r_j 2^(-j)+r_(d+1) 2^(-d)>0.

Then the exact derivatives at the forced root satisfy

    -4(-1)^n Omega_+'(-3) = -D_(b,d)<0,
    -4(-1)^n Omega_-'(-3) > sum_(j=a+b+1)^d r_j 2^(-j)+r_(d+1) 2^(-d)>0.   (1)

Thus **all** same-direction words with arbitrary positive square separation require real shift cap strictly greater than 3, and integer cap at least 4. Opposite directions have the correct top-adjacent sign for cap 3; this alone does not establish membership.

As b->infinity, uniformly over a,c>=1, the signed same-direction order polynomial has a second real zero at t=-3-epsilon_(a,b,c), with

    epsilon_(a,b,c) ~ D_(b,d)/(g_a g_c) ~ r_b 2^(-b)/(g_a g_c),

where g_j=p'_j(2), p_j(x)=rho(x)^j R_j(x), rho(x)=sin^2(pi/(2x)), and 1<g_1<=g_j<pi/2-1/2. There is a fixed neighborhood on the side t<-3 in which this is the unique other zero for sufficiently large b. The signed value is strictly negative between the two roots, giving the quantitative lower bound on the real cap L>=3+epsilon_(a,b,c). In particular if a,c also grow, the root displacement is asymptotic to sqrt(pi) 2^(-b)/(2 (pi/2-1/2)^2 sqrt(b)). The exact nonintegral cap is not asserted to equal this lower bound, and sufficient integer caps for arbitrary b remain open. No original solution count.

## 1. General rank-two commutator evaluation

At positive integers t=m let x=m+1, K=x L^(-1), L the Dirichlet second-difference matrix, U the upper-triangular all-one matrix, M=I+J, S=U-U^T. Reflection makes M,K even and S odd. For f=K^a 1, g=K^c 1 we have

    4 Omega_± = f^T M K^b M g ± T_b,   T_b=f^T S K^b S g.

As in the pinned one-square proof, set h=e_1-e_m, v=Kh with v_i=x-2i, omega=K1. Then

    [S,K]=(v omega^T+omega v^T)/x,
    S v=x1-4omega/x,
    S^2=J+I-4K/x in even bilinear pairings.

The M term expands directly as

    f^T M K^b M g=Omega_d+Omega_a Omega_(b+c)
                     +Omega_(a+b)Omega_c+Omega_a Omega_b Omega_c.    (2)

The commutator sum [S,K^b]=sum_(l=0)^(b-1) K^l[S,K]K^(b-1-l) gives

    T_b=Omega_(a+b)Omega_c+Omega_d-4Omega_(d+1)/x
           +(1/x)sum_(l=0)^(b-1) Omega_(a+l+1) V_(b-1-l,c),

where V_(r,c)=v^T K^r S K^c1. Commuting K^r through S, using parity and v^T S=-(Sv)^T, yields

    V_(r,c)=-x Omega_(r+c)+(4/x)Omega_(r+c+1)
                  -(1/x)sum_(h=0)^(r-1) Theta_h Omega_(r+c-h),

with Theta_h=v^T K^h v. Cancel the last l=b-1 contribution of the first term of V. Reindexing j=l+1 now gives the exact polynomial identity

    T_b=Omega_d-4Omega_(d+1)/x
         -sum_(j=1)^(b-1) Omega_(a+j) Omega_(c+b-j)
         +(4/x^2)sum_(j=1)^b Omega_(a+j) Omega_(c+b+1-j)
         -(1/x^2)sum_(j=1)^(b-1)sum_(h=0)^(b-1-j)
                   Omega_(a+j) Theta_h Omega_(c+b-j-h).             (3)

Empty sums are zero. This specializes to the pinned identity at b=1.

## 2. Antisymmetric resolvent and compact normalized formula

Put z=sin^2(v_angle). Solving (L-4zI)u=h with extended boundary values u_0=1,u_x=-1 gives

    u_i=sin((x-2i)v_angle)/sin(x v_angle).

Indeed the recurrence is u_(i+1)+u_(i-1)=(2-4z)u_i, and the two boundary contributions give h. Hence the antisymmetric resolvent is

    G(x,z)=h^T(L-4zI)^(-1)h
          =2(1-2z)-4(1-z)/R(x,z),

where R=cot(v_angle)tan(x v_angle). This holds formally at all positive integral x>=2 (including x=2, where h=0), and its coefficient identity is polynomial:

    Theta_h(x)=x^(h+2) 4^(-h-1)[z^(h+1)]G(x,z).                    (4)

In particular Theta_0(x)=x(x-1)(x-2)/3. For h>=1 the linear polynomial 2(1-2z) has no coefficient at h+1; oddness of R in x therefore implies

    Theta_h(-x)=(-1)^(h+3) Theta_h(x)  (h>=1),
    Theta_0(-x)=-Theta_0(x)-2x^2.

These are polynomial continuations: for h>=1, the reciprocal formal series of R=x times a series with constant 1 and coefficients polynomial in x^2 shows that (4) has polynomial coefficients.

For x>1, let rho=sin^2(pi/(2x)), w=1/rho, u=w/x, kappa=x/(4rho), p_j=rho^j R_j(x). Then Omega_j(x-1)=kappa^j p_j(x), Omega_j(-x-1)=(-1)^(j+1) kappa^j p_j(x). Define

    tau_h=Theta_h(x)/(x^2 kappa^h)
          =rho^h [s^(h+1)]G(x,s)/4.

On normalizing (3) by kappa^d at x, or by (-1)^n kappa^(-d) at -x, the result is in both cases exactly

    Tcal_b=p_d-wp_(d+1)
         -sum_(j=1)^(b-1) p_(a+j)p_(c+b-j)
         +u sum_(j=1)^b p_(a+j)p_(c+b+1-j)
         -sum_(j=1)^(b-1)sum_(h=0)^(b-1-j)
                    tau_h p_(a+j)p_(c+b-j-h).                      (5)

For the negative argument, the single-product sum initially changes sign; the extra -2x^2 in Theta_0(-x) contributes -2 times the same sum and restores the displayed sign. All other terms have the same normalized signs by the listed parities.

Let P_a(z)=sum_(j>=1)p_(a+j) z^(j-1), and similarly P_c; put tau(z)=sum_(h>=0)tau_h z^h. From (4),

    tau(z)=(G(x,rho z)-G(x,0))/(4rho z),
    u-z(1+tau(z))=(1-rho z)/(rho R(x,rho z)).

Thus the double sum reduces to the useful single generating-function identity

    Tcal_b=p_d-wp_(d+1)
               +[z^(b-1)] (1-rho z) P_a(z) P_c(z)/(rho R(x,rho z)).  (6)

It follows that the signed negative-side normalized full words are

    F_±(x)=4(-1)^n Omega_±(-x-1)/kappa^d
          = Mcal_b ± Tcal_b,
    Mcal_b=p_d-p_a p_(b+c)-p_(a+b)p_c+p_a p_b p_c.                  (7)

For the positive argument the corresponding Mcal has all plus signs. Both words have height four because no chain crosses both terminals of any D gadget, and each individual edge lies between two square extremes. Thus their signed values vanish at x=2. This also follows directly from (5),(7): p_j(2)=1, w(2)=2,u(2)=1,tau_h(2)=0.

## 3. Exact derivative formulas and strict signs

The pure derivative is

    R_x(2,z)=v_angle cot(v_angle)/(1-2z)^2.

With r(z)=sum r_j z^j=arcsin(sqrt(z))/(sqrt(z) sqrt(1-z)), write v_angle cot(v_angle)=(1-z)r(z). For g_j=p'_j(2), coefficient extraction and rho'/rho=-pi/4 at x=2 yield

    g_j=(1/2)sum_(k=0)^j (j-k+2) r_k 2^(-k)-j pi/4,                (8)
    g_(j+1)-g_j=sum_(k=0)^(j+1)(r_k-r_(k-1)) 2^(-k)-pi/4,

where r_-1=0. As sum_(k>=0) r_k2^(-k)=pi/2, equivalently

    2(g_(j+1)-g_j)=r_(j+1)2^(-j-1)-sum_(k=j+2)^infty r_k2^(-k).

The r_j strictly decrease, since r_j/r_(j-1)=2j/(2j+1). The geometric tail therefore gives

    0 < 2(g_(j+1)-g_j) < r_(j+1)2^(-j-1).                         (9)

The limit g_j->A_0'(2)=pi/2-1/2 also follows by the uniform simple-pole estimate of the pure manuscript near x=2; here A_0=2(w-1)/x. In particular g_1=11/6-pi/4>1.

At x=2, G(x,z)=0 identically. Differentiate its formula using R(2,z)=2(1-z)/(1-2z) and the displayed R_x; the result G_x(2,z)=r(z). Hence

    tau'_h(2)=r_(h+1)2^(-h-2).

Differentiate (5). The two single sums cancel their overlapping g terms, leaving

    Tcal_b'=g_d-2g_(d+1)+g_(a+b)+g_(b+c)-w'
                +b u'-sum_(h=0)^(b-2)(b-1-h) tau'_h.

From (7), Mcal_b'=g_d+g_b-g_(a+b)-g_(b+c). For the same-direction derivative, add these expressions. Formula (8) gives

    g_b-sum_(h=0)^(b-2)(b-1-h)tau'_h
       =b/2+sum_(k=0)^b r_k2^(-k)-b pi/4.

Since w'=pi/2 and u'=(pi-2)/4 at x=2, all terms proportional to b cancel. Therefore

    F_+'(2)=2(g_d-g_(d+1))+sum_(k=0)^b r_k2^(-k)-pi/2
           =sum_(k=0)^b r_k2^(-k)
                    -2sum_(k=0)^(d+1)(r_k-r_(k-1))2^(-k)
           =-sum_(k=b+1)^d r_k2^(-k)-r_(d+1)2^(-d)
           =-D_(b,d).

This exact finite rational identity holds for all a,b,c>=1. For the opposite orientation,

    F_-'(2)=D_(b,d)+2(g_d+g_b-g_(a+b)-g_(b+c)).

By (9), g_d-g_(b+c)>0 and 2(g_(a+b)-g_b)<sum_(k=b+1)^(a+b) r_k2^(-k). Subtracting this shorter sum from D proves the strictly positive lower bound in (1). Finally kappa(2)=1 and Omega_±(-3)=0, so F_±'(2)=-4(-1)^n Omega_±'(-3), proving (1).

Because F_+(2)=0 and F_+'(2)<0, the signed value is negative for all sufficiently small positive x-2. At any t=-x-1 with such a negative signed value, a degree-n real nonnegative shift expansion with cap <=x+1 is impossible (every word has nonnegative signed value). Thus each same-direction chain has minimum real cap strictly greater than 3. This also proves strict negative top-adjacent endpoint sign at cap 3, without any size restriction. For b=1 the earlier uniform stronger lower bound >31/10 remains valid.

## 4. A quantitative second root uniformly for long separation

The compact formula (6) makes the dependence on b analytic and uniform. We give details, since a pointwise limit in a,c would not suffice.

Choose a fixed small complex disk about x=2. The dominant pole of R(x,s) is at s=rho(x), isolated uniformly from the branch at 1 and all other poles; by the earlier pure proof,

    p_j(x)=A_0(x)+e_j(x), |e_j(x)|<=C eta^j

there with eta<1. The error e_j is analytic and vanishes at x=2. Shrink the disk if needed. There exists R_*>1 with R_* eta<1 such that on |z|<=R_* the function (1-z)R(x,rho z) is analytic and nonzero: at x=2 it equals 2(1-z/2), nonzero on any fixed disk of radius less than 2, and by compact continuity and pole isolation this persists near x=2. Hence

    C_x(z)=(1-rho z)/(rho R(x,rho z))=(1-z)D_x(z)

with D_x analytic and uniformly bounded there, D_x(1)=(w-1)/A_0. Also P_a=A_0/(1-z)+E_a(z), where E_a is analytic on this disk and uniformly O(eta^a), since its series coefficients are the errors e_(a+j). Multiply:

    C_x P_a P_c=A_0^2 D_x(z)/(1-z)
                  + A_0 D_x(z)(E_a+E_c)+(1-z)D_x(z)E_a E_c.

Subtract A_0(w-1)/(1-z); the result is analytic on a fixed disk of radius >1 and uniformly bounded over a,c>=1. Coefficient extraction in (6) shows

    Tcal_b=O(eta_1^b)

uniformly analytically in x, for some eta_1<1: the pole contribution A_0(w-1) cancels the limiting p_d-w p_(d+1)=A_0(1-w). Likewise the long middle indices in Mcal_b give

    Mcal_b=A_0(1-p_a)(1-p_c)+O(eta_1^b).

All analytic error bounds are uniform on the chosen disk; derivatives of every fixed order are bounded by Cauchy's estimates on a smaller disk. Thus, for u=x-2 small, using p_j(2)=1, g_j bounded above and below by positive constants, and the exact F_+(2)=0,F_+'(2)=-D_(b,d), Taylor expansion yields

    F_+(2+u)=-D_(b,d)u+(g_a g_c+O(eta_1^b))u^2+O(u^3).          (10)

The remainder and its derivatives have uniform constants, independent of a,b,c. The normalized quotient F_+(2+u)/u has derivative g_a g_c+O(eta_1^b+|u|)>1/2 on a fixed small real interval [0,u_0] for all sufficiently large b. Its value at 0 is negative and at u_0 positive for large b because D_(b,d)->0 uniformly. It therefore has a unique positive zero epsilon in this interval; (10) gives

    epsilon = D_(b,d)/(g_a g_c) (1+O(eta_1^b+D_(b,d))).

For 0<u<epsilon the signed value is strictly negative. Every real cap <3+epsilon is excluded by evaluating at some -3-u with u<epsilon and 3+u at least that cap. This proves the claimed lower bound and second-root assertion. For the opposite orientation the analogous quotient has positive value at zero and the same positive derivative, so it has no additional zero in this fixed one-sided neighborhood for large b.

Finally s=a+c>=2 gives

    D_(b,d)/(r_b 2^(-b))=sum_(k=1)^s (r_(b+k)/r_b)2^(-k)
                                  +(r_(b+s+1)/r_b)2^(-s).

For each fixed k the ratio tends to 1, and all ratios lie in (0,1]. The weights sum to 1 exactly; truncating the tail beyond any fixed k gives uniform convergence over s>=2. Thus D_(b,d)~r_b 2^(-b)~sqrt(pi)2^(-b)/(2sqrt(b)). Combined with (10), this proves all the stated root asymptotics. We have not proved that the second root is the globally extremal root, or that its cap suffices for endpoint positivity.

## 5. Independent exact checker

The [checker](../sims/general_separated_edges3.py) does not use (3)-(7) to compute the order polynomial: it directly applies the integer weak-map transfer K and prefix/suffix edge operators at t=0,...,n, then Newton forward differences evaluate Omega(-3), Omega'(-3) exactly. It independently compares both orientations to the rational derivative formulas (8) and (1); the omitted linear term -j pi/4 cancels from the opposite derivative. Local run through d=16 gives 616 orientation instances, all exact values and derivatives pass. The formal generating and complex analytic arguments are not claimed Lean-formalized. The outstanding sufficient-cap problem for arbitrary b and exact nonintegral thresholds remains open.
