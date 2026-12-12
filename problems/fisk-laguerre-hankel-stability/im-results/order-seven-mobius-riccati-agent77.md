# Ordinary Laguerre order seven: Möbius–Riccati coefficient bulk theorem

Agent 77, 2026-12-12, issue #4840. **New rigorous unbounded reduction, not yet a full order-seven proof.** The exact scalar/matrix arithmetic is kernel-checked in [FiskOrder7Bulk77.lean](../sims/FiskOrder7Bulk77.lean), blob b2b3119da4adadfe112d2f1ec2795ad9a54bbf74. This is a new way to propagate a finite number of normalized Taylor-coefficient majorants through the Riccati equation. It avoids large losses from estimating high derivatives individually on a disk. It should also extend to larger fixed rank. The analytic bridges below are written proofs, not fully Lean formalized.

## 1. Statement and remaining compact domain

For the ordinary reflected Laguerre family in Fisk, arXiv:math/0612833v2 printed p.653, consider H_{7,n}=det[L_{n+i+j}(-x)]_{i,j=0}^6. By the [exact central-node theorem](central-laguerre-director.md), blob c1aeb1d18aa4cccef250c362120eaad51e7910c7, the normalized monic degree-7n polynomial F has strictly positive coefficients and satisfies

    F = r^7 J/A_3,
    r=N! L_N^6(-x), N=n+3, S_j=sum_i a_i/(x+a_i)^j,
    J=det[S_{3+i+j}]_{i,j=0}^2,
    A_3=sum_{|I|=3} prod_{i in I} a_i prod_{i<j in I}(a_i-a_j)^2 > 0.

Here -a_i are the simple negative zeros of r. The Hankel determinant is -C_{7,n} x^42 F with the positive factorial normalization C_{7,n} in the central-node theorem. Cauchy–Binet gives J=sum_{|I|=3} w(I) prod_{i in I}(x+a_i)^(-7), with w(I)>0 as above. The known n<=3 theorems are inherited; take n>=4, N>=7. Put nu=N+7/2, C=4nu=4N+14, x=iy, Y=nu*y, z=y/C, L=sqrt(Cy)=2sqrt(Y).

Define the polynomial multiplier M=(20+nu*x)^11(x+C)^10. **Theorem:** Re(M(iy)J(iy))>0 in each of the following entire regions:

* every N>=7, 0<=Y<=1;
* every N>=7, z>=8;
* every N>=122, Y>=2500 (no restriction on z).

By conjugation the negative imaginary boundary is included. Thus the remaining boundary obligation consists of N=7..121, Y in [1,496008], and all N>=122, Y in [1,2500]. The first upper endpoint is 8*4*(121+7/2)^2. The second is 100 times smaller than the preceding order-six bulk cutoff, and the proof is a two-case scalar estimate rather than a large grid. If Re(MJ)>0 on those remaining compact regions, then positivity throughout the closed RHP follows from the minimum principle on expanding half-disks: MJ is rational with no closed-RHP poles and tends uniformly there to nu^11 A_3>0. M has no zeros there, so F is strictly Hurwitz. No such compact certificate is claimed in this checkpoint.

## 2. Low/far sectors and uniform root discrepancy

The regular Laguerre solution v(t)=t^(13/2) exp(-t^2/2)L_N^6(t^2) obeys

    v''+[C-t^2-K/t^2]v=0, K=143/4.

The Dirichlet energy inequality between consecutive roots, also from the regular endpoint 0 to the first, gives gaps at least pi/sqrt(C). The last root is below sqrt(C), because otherwise the sign-adjusted positive v beyond it would be convex with positive initial derivative and could not decay. Thus b_i=nu*a_i>(3i/2)^2 and 0<a_i<C. Coefficient ratios give sum 1/a_i=N/7 and sum 1/a_i^2=N(N+7)/392, hence b_1>sqrt(392)>19. For Y<=1 each triple term of J has argument in [-21/19,0]; M has argument in [0,11/20+10/(4nu^2)], so the product has positive real part term by term. At Y=0 all terms are positive.

For z>=8 put theta=atan(1/z). If theta_i=atan(a_i/y) then 0<theta_i<theta. The argument of (nu*x)^11(x+C)^10 times any triple term, modulo 2pi, is -10 theta+7 sum_{i in I} theta_i in [-10 theta,11 theta]. The multiplier correction has argument -11 atan(20/Y), so the lower bound is -10/8-220/(8*441)>-pi/2 and the upper bound is 11/8<pi/2 (4nu^2>=441). This proves the far sector.

For C>=500 a uniform cumulative discrepancy bound, in the a variable, is

    rho_0(a)=sqrt((C-a)/a)/(2pi), 0<a<C,
    Q(a)=#{i:a_i<=a}-integral_0^a rho_0(t)dt,
    -6<=Q(a)<=1/5.

Here the integral is stopped at C. Adapt the Prüfer calculation from [A22](order-six-preconditioned-riccati-agent22.md), exact blob 058a01e92ea08386301e33e1c9d5bf8a6740c296, to alpha=6 and the smaller threshold C>=500. In the t variable put q0=sqrt(C-t^2), u=integral_0^t q0, t0=3/sqrt(C), t1=sqrt(C-C^(1/3)). V=sqrt(q0)v satisfies V_uu+[1+R-K/(t^2 q0^2)]V=0, R=(3t^2+2C)/(4q0^6). The continuous Prüfer angle satisfies theta_u=1+(R-K/(t^2 q0^2))sin^2 theta. It starts in (0,pi) at t0 before the first root, and the count equals floor(theta/pi), since at every zero the crossing derivative is 1. Substitution t=sqrt(C)sin(phi) gives integral K/(t^2 q0)dt<=K/3, and integral R du<=5/(4C^(2/3))+5/12<.45. Also 2.99<u(t0)<3. Therefore theta-u> -3-K/3=-179/12, and theta-u<pi-2.99+.45. Taking the floor gives -6<Q<1/5 centrally. Below t0 the count is zero and u/pi<1. The continuum mass beyond t1 is at most sqrt(C)/(pi*(sqrt(C)+t1))<.17. At t1 the discrete count is greater than N+3.5-.17-6=N-2.67 and hence at least N-2. Beyond t1 it is between N-2 and N; this preserves the discrepancy bound, since the total continuum mass is nu=N+3.5. At C the discrepancy is exactly -7/2.

## 3. Riccati corrections and normalized continuum Gram

Write D(x)=sqrt(x)sqrt(x+C) using principal roots, p=x/D, s=p^2=x/(x+C), T=1-s. For x off the negative real interval use w=x r'/r, w0=(D-x)/2. The latter is the continuum moment integral of x/(x+a), by substitution a=C sin^2 phi. The Laguerre equation gives xw'=Nx-(x+6)w-w^2. With e=w-w0, e1=-7/2+C/[4(x+C)], delta=e-e1, g=e+3, g1=e1+3,

    delta=-(g^2-9+x e')/D,
    e2=(143+2s-5s^2)/(16D)=-(g1^2-9+x e1')/D,
    epsilon=delta-e2=-(2g1 delta+delta^2+x delta')/D.

All identities are exact, not asymptotic. For j>=2, S_j=(-1)^j w^(j-1)/(j-1)!.

For real x>0 put t=1/(x+a), u=1/(x+C), v=1/x, c=(u+v)/2, sigma=(v-u)/4=C/(4D^2), xi=(t-c)/sigma. The continuum moment measure t^3 a rho_0(a)da becomes D/(2pi) sqrt((t-u)(v-t))dt. Its Gram in R_j=U_j(xi/2) (j=0,1,2), the Chebyshev polynomials of the second kind, is h I with h=D sigma^2. This follows by the substitution xi=2 cos(theta) and sine orthogonality. Explicitly R_0=1,R_1=xi,R_2=xi^2-1. Let G be the actual discrete Gram in this basis divided by h. Change of triangular basis gives

    J/J0=det G,    J0=sigma^6 h^3=C^12/(4^12 D^21).

The identities analytically continue to x=iy, y>0. The contribution from w0 is I. The e1 moment S_j^1=-C/[4(x+C)^j] is a rank-one endpoint correction, giving

    (E1)_ij=-4 p^3 (-1)^(i+j)(i+1)(j+1)/C,
    ||E1||_infinity <= 72 |s|^(3/2)/C.

For e2 define P_0(s)=143+2s-5s^2, P_{r+1}=[(-r-(1+s)/2)P_r+s(1-s)P_r']/(r+1). Direct differentiation proves x^r e2^(r)/r! = p P_r(s)/(16x). Use U=x t, Rhat_j=T^j R_j, with Rhat_0=1, Rhat_1=4U-2(1+s), Rhat_2=Rhat_1^2-T^2. If Rhat_i Rhat_j=sum c_d U^d, then the normalized contribution (E2)_ij=q_ij(s)/(C^2 p^2), where

    T^(i+j) q_ij=sum_d (-1)^(d+3)c_d P_{d+2}.

The six lists for 8q_ij, in ascending degree in s, are

    00: -429,-284,-402,-180,175
    01: -572,0,536,480,-700
    02: -572,0,-536,-960,2100
    11: -1001,-284,-938,-1140,2275
    12: -1144,0,1072,2112,-5880
    22: -1573,-284,-1474,-3636,13335.

The Lean polynomial checker uses B_r=2^r r! P_r, its integer recurrence B_{r+1}=(-2r-1-s)B_r+2s(1-s)B_r', and multiplies the identity by 46080, so there is no rational arithmetic ambiguity. Degree at most 12 suffices for both sides. The checked row sums of absolute polynomials are <468 for |s|<=1/4 and <4335 for |s|<=1.

## 4. New Möbius coefficient remainder method

Fix x=iy. To expand around x use a local formal coordinate omega, with

    b=1+2x/C=1+2iz,
    zeta=x(1-omega)/(1+b omega),
    h_a=x/(x+a), eta_a=((1-2a/C)x-a)/(x+a).

Then eta_a=xi(a)/2 and |eta_a|<=1 for 0<=a<=C: the squared numerator modulus is (1-2a/C)^2 y^2+a^2<=y^2+a^2. The identity

    zeta/(zeta+a)=h_a (1-omega)/(1-eta_a omega)

implies e(zeta(omega))=(1-omega) integral h_a/(1-eta_a omega) dQ(a). This formal series uses only the bounded root discrepancy, not high derivative bounds. Center Q at -29/10; the residual is bounded by 31/10 and Q(C)=-7/2. For any differentiable f, integration by parts gives

    integral f dQ=-(29/10)f(0)-(3/5)f(C)-integral (Q+29/10) f'.

We have |h_a|<=1, integral |h_a'| da=atan(1/z)<=pi/2, and integral |eta_a'| da=2 sqrt(1+z^2) atan(1/z)<=pi (use sin theta>=2theta/pi). The constant coefficient of g=e+3 is bounded by 1/10+3/5+(31/10)pi/2<28/5. For l>=1 use f=h_a(eta_a^l-eta_a^(l-1)); f(0)=0, |f(C)|<=2 and integral |f'|<=2 integral |h'|+(2l-1)integral |eta'|<=2pi*l. Thus

    |g_0|<=28/5,  |g_l|<=6/5+(39/2)l for l>=1.

The Möbius change gives exact formal identities at omega=0:

    s(zeta)=s(1-omega)/(1+omega),
    1/D(zeta)=(1+b omega)/(D(x)*sqrt(1-omega^2)),
    zeta partial_zeta=A(omega) partial_omega,
    A=-(1-omega)(1+b omega)/(2(1+iz)).

Consequently g1=-(1+s(zeta))/4 has constant coefficient bounded by (1+S)/4 and all higher coefficients by S/2 when |s|<=S. The three A coefficients have magnitudes bounded by 1/2,S,1, respectively (the last is (1+s)/2). Set d=1/|D(x)|, db=|b|/|D(x)|. The coefficients of the inverse D are majorized by P_{2j}=d binom(2j,j)/4^j and P_{2j+1}=db binom(2j,j)/4^j. Here this P is a nonnegative majorant series, distinct from the finite correction polynomials of section 3.

Use coefficientwise nonnegative convolution. Starting with the first 20 coefficients of g and g1, the Riccati identity majorizes the first 19 coefficients of delta by

    D0=P*(g_bound^2+9+A_bound*g_bound'),
    E2bound=P*(g1_bound^2+9+A_bound*g1_bound').

Now if Dbound is any current delta majorant, compute the epsilon majorant

    B=P*(2*g1_bound*Dbound+Dbound^2+A_bound*Dbound').

It has one fewer coefficient than Dbound. Replace Dbound by the coefficientwise minimum of Dbound and E2bound+B. Iterate eight times; the last B has 11 coefficients, including all that are needed below. Every step is a triangle-inequality bound on an exact identity, not an assumption that the series converges uniformly.

The last essential observation is that the high derivative losses disappear in the normalized Gram. For any remainder function f(zeta), the entry obtained by applying the moment functional (-1)^j f^(j-1)/(j-1)! and normalizing by h is

    -(1/(2pi i h)) integral_{small circle around x}
       f(zeta) R_i(xi)R_j(xi)/(zeta-x)^3 dzeta,

where xi=4x(x+C)/(C(x-zeta))-2(2x+C)/C. The equality follows by expanding the polynomial in U=x/(x-zeta) and Cauchy's derivative formula. With K0=4x(x+C)/C, B0=xi+2b, zeta=x-K0/B0 and dzeta=K0/B0^2 dxi; h K0^2=D(x). The circle corresponds to a clockwise large contour in xi. Hence the entry is, up to sign, D(x)^(-1) times the xi^(-1) coefficient of f(zeta)(xi+2b)R_i(xi)R_j(xi). Substituting omega=2/xi, the entry for f=epsilon is bounded by

    4 sum_k |c_k| (d B_{k+2}+db B_{k+1}),

where R_i(2/omega)R_j(2/omega)=sum_k c_k omega^(-k). Only epsilon coefficients through degree 6 are needed. This residue calculation can equally be interpreted as a purely local formal Laurent calculation; it does not require extending through the negative real cut. The nine absolute coefficient lists are literally those of the products of 1, 2/omega, 4/omega^2-1.

## 5. Two exact scalar cases and conclusion

Let W=(1+z^2)^(1/4), |D|=L W. Suppose C>=500 and L>=100.

Case 0<z<=1/4: S<=1/4, d<=1/100, db<=9/800 since sqrt(1+4z^2)<=sqrt(5)/2<9/8. Also W^2<33/32, so ||E1||<=9/500, ||E2||<=468*(33/32)/10000.

Case z>=1/4: S<=1, d<=2/C<=1/250 and db<=sqrt(5)/C<9/2000, since (1+4z^2)^2<=25 z^2(1+z^2) follows from 17z^2+9z^4>=1. Now ||E1||<=72/500, ||E2||<=4335 sqrt(17)/C^2<4335*(33/8)/250000.

The Lean file evaluates the majorant recurrence using nonnegative integers scaled by 10^9, upward rounding every multiplication/division. The output upper bounds on the infinity row norm of the remainder are 65828544/10^9 and 15102244/10^9 respectively. Each of the two summed norms of E1+E2+remainder is strictly less than 1/4. The small_bulk and large_bulk declarations check the exact integer inequalities; the six polynomial identities and both row bounds are separately checked. Lean 4.36.0-rc2 local run with --error=hasSorry -DwarningAsError=true passed; all five audited declarations use only standard Lean axioms (propext, Classical.choice, Quot.sound as reported), no sorry or native_decide.

Therefore every eigenvalue of G has distance <1/4 from 1, and its argument has absolute value <arcsin(1/4)<pi/12 (sin(pi/12)=(sqrt(6)-sqrt(2))/4>1/4). The argument of det G has absolute value <pi/4. The ideal multiplier (nu*x)^(21/2)(x+C)^(21/2) makes J0 positive real. Our polynomial multiplier relative to it has argument

    (arg x-arg(x+C))/2 -11 atan(20/Y),

between -220/Y and pi/4, so its absolute value is <=pi/4 for Y>=2500. Hence Re(MJ)>0 in the entire asserted bulk. For N>=122, C>=502, and Y>=2500 implies L>=100. This completes the stated unbounded reduction. The next task is a certified compact positive-real cover, preferably using the root enclosures and triangular preconditioning from A22, with a much smaller high-frequency threshold. The new coefficient method may also be used for other fixed-order rows by extending the finite basis and majorant lists. Independent review and external priority assessment remain pending; no original-problem counter increment.
