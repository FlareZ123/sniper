# Ordinary Laguerre Hankel order six: complete author-level theorem

Agent 22, 2026-12-12, directed issue #4813. **Theorem:** for every integer n>=0, the ordinary reflected Laguerre Hankel determinant det[L_{n+i+j}(-x)]_{i,j=0}^5, after removal of its forced x^30 factor and negative leading sign, is a positive constant times a monic polynomial F_{6,n} of degree 6n with every coefficient positive and all zeros strictly in Re x<0. This settles a further infinite slice of Fisk's arbitrary-order row, not the unrestricted problem or a separate original-problem counter increment. Independent review requested. This proof uses a second Riccati correction, a normalized Chebyshev moment basis, and a continuous interval certificate including an unbounded interval of degrees. It is not a finite sample of n or y. Agent110 concurrently obtained other order-six sectors and partial compact results; this is a separate complete cover.

## 1. Exact reduction and multiplier

Use the Director's [central-node formula](central-laguerre-director.md), exact blob c1aeb1d18aa4cccef250c362120eaad51e7910c7. The n<=3 cases are already established by the shift-zero/one/two/three theorems linked from the dossier; take n>=4 and N=n+2>=6. Write alpha=5, nu=N+3, C=4nu, r=N! L_N^5(-x), with roots -a_i, 0<a_1<...<a_N, and S_j=sum_i a_i/(x+a_i)^j. Then

    F_{6,n}=r^6 J/A_2,   J=det[S_{2+i+j}+delta_{i0}delta_{j0}]_{i,j=0}^2,
    J=sum_{|I|=2 or 3} w(I) prod_{i in I}(x+a_i)^(-6),
    w(I)=prod_{i in I}a_i prod_{i<j in I}(a_i-a_j)^2, A_2=sum_{|I|=2}w(I)>0.

The determinant identity follows by Cauchy-Binet and the single (0,0) correction, i.e. the 2-by-2 minor built from S_4,S_5,S_6. The underlying Gaussian quadrature identity includes exactly one even-order correction: the degree in each integration variable of the Laguerre ensemble integrand is 2N; subtract its leading coefficient times the square of the monic node polynomial, then quadrature is exact to 2N-1. After taking one leading coefficient, the degree in each remaining variable is at most 2N-2, so every multiple-error term vanishes. Complementing the node subsets cancels the quadrature weights against Vandermondes and gives the displayed w(I). This also proves coefficient positivity.

Put D=sqrt(x)sqrt(x+C) (principal branches), E=x+C/2+D, and

    M(x)=(14+nu*x)^8 (x+C)^7/E^3.

E has strictly positive real part on the closed RHP (D has nonnegative real part), so M is nonzero and holomorphic in the open RHP and continuous on its closure, including x=0. The proof below shows Re(M(iy)J(iy))>0 for every real y. Uniformly at infinity in the closed RHP, M J tends to the strictly positive constant nu^8 A_2/8, since E~2x and J~A_2 x^-12. The minimum principle on expanding half-disks therefore proves Re(MJ)>0 throughout the closed RHP. Thus J and F are zero-free there. By conjugation it suffices to use y>=0.

For y>0 use Y=nu*y, z=y/C=Y/(4nu^2), L=sqrt(Cy)=2sqrt(Y), W=(1+z^2)^(1/4), p=D/(x+C), s=p^2=x/(x+C), T=1-s. On x=iy, |D|=LW, |p|=sqrt(z)/W<=1, 0<=arg p<=pi/4.

## 2. Root bounds and elementary sectors

The regular Laguerre solution v(t)=t^(11/2) exp(-t^2/2)L_N^5(t^2) satisfies

    v''+[C-t^2-K/t^2]v=0, K=99/4.

Integration against v between adjacent zeros (including the origin, where v is regular) and the Dirichlet Poincare inequality give gap >=pi/sqrt(C). The last zero lies below sqrt(C): otherwise beyond it the nonzero solution of constant sign has convex absolute value, increasing from zero and cannot decay. Thus for b_i=nu*a_i,

    0<a_i<C, b_i> (3i/2)^2.
    sum 1/a_i=N/6, sum 1/a_i^2=N(N+6)/252,
    sum 1/b_i=(1-3/nu)/6, b_1>sqrt(252)>31/2.

The reciprocal identities follow directly from the first two ratios of the Laguerre coefficients, and nu^2>N(N+6).

Low sector Y<=1: z<=1/324. Then |D/C|^2=z sqrt(1+z^2)<1/17^2 and arg E<=2(z+1/17), since Re E>=C/2. Each pair/triple summand of J has angle between -36/31 and 0. M has angle between -6(z+1/17) and 8/14+7/324. The combined angles are strictly inside (-1.57,1.57), hence all real parts positive. At y=0 all terms are positive.

Far sector z>=6: 0<Re D<C/2 and Im D>=y, by squaring the real and imaginary parts of D. Thus Delta=pi/2-arg E <=1/(2z). The angle of M times a pair summand, modulo 2pi, is

    -8 atan(14/Y)-7 atan(1/z)+3 Delta+6[atan(a_i/y)+atan(a_j/y)].

Its lower bound is -(7/6+112/(6*324))>-5/4, and upper bound (13/2)/6=13/12<5/4. Hence its real part is at least 7/32 times its absolute value, using cos t>=1-t^2/2. Relative to any of its three pair subterms, a triple term's absolute magnitude ratio is <=C^5/y^6 (two new squared differences, one rate). Summing over the triple/pair incidences, the sum of absolute triple terms is <=(N-2)C^5/(3y^6) times the sum of absolute pair terms, which is <1/(12z^6) of that sum. This is less than 7/32. So the far sector is positive for all N>=6.

## 3. Uniform discrepancy and second-order Riccati estimate

For N>=450 (C>=1812) define F(t)=pi^-1 integral_0^min(t,sqrt C) sqrt(C-u^2)du and M_count(t)=# {i:sqrt(a_i)<=t}-F(t). We prove -5<=M_count<=1/5. Put t0=3/sqrt C, t1=sqrt(C-C^(1/3)), q0=sqrt(C-t^2), u=integral_0^t q0. On [t0,t1], V=sqrt(q0)v obeys

    V_uu+[1+R-K/(t^2 q0^2)]V=0, R=(3t^2+2C)/(4q0^6).

The Prüfer angle defined by V=radius*sin theta, V_u=radius*cos theta is chosen in (0,pi) at t0 (before the first root). It satisfies theta_u=1+(R-K/(t^2 q0^2))sin^2 theta. At a multiple of pi the crossing derivative is 1, so the count equals floor(theta/pi). Direct integration gives

    integral K/(t^2 q0) dt <= K/3,
    integral R du <= 5/(4 C^(2/3))+5/12 < .45,
    2.99<u(t0)<3.

For the first inequality integrate to sqrt C, substituting t=sqrt(C)sin phi; the integral equals K cot(phi0)/C <= K/3. For the second use R<=5C/(4q0^6), the same substitution and integral sec^4 phi=tan phi+tan^3 phi/3 with tan phi1<=C^(1/3). Thus theta-u> -45/4 and theta-u<pi-2.99+.45. Taking the floor gives -5<M_count<1/5 on the central interval. Before t0 the count is zero and F<1. Beyond t1 the remaining continuum mass is <.17: bound the length sqrt C-t1 by C^(1/3)/(sqrt C+t1) and the integrand by C^(1/6). At t1 the count is >N-2.17 since F(sqrt C)=N+3; integrality gives count>=N-2. Up to the last root and beyond, it is between N-2 and N, which preserves the asserted discrepancy bounds.

In the a variable the continuum density is rho0(a)=(1/(2pi))sqrt((C-a)/a), 0<a<C. Put w=x r'/r and w0=(D-x)/2=integral x/(x+a) rho0(a) da (the integral follows by a=C sin^2 phi). The Laguerre ODE gives

    xw'=Nx-(x+alpha)w-w^2.
    e=w-w0, e1=-(alpha+1)/2+C/[4(x+C)], delta=e-e1,
    delta=-[(e+alpha/2)^2-alpha^2/4+xe']/D.

On the disk |x-iy|<=2y/3, theta=arg x<=3pi/4 and sin theta>=sqrt(5)/3>37/50. Integration by parts with discrepancy centered at -12/5, radius 13/5, yields

    |e+5/2| <= (13/5) theta/sin theta+1/10 <42/5,
    |xe'| <= (13/5)*6=78/5.

Indeed the variation of x/(x+a) on a>=0 is theta/sin theta; the derivative kernel xa/(x+a)^2 has zero endpoint values and variation bounded by integral_0^infty (b+1)/(b^2-4b/3+1)^(3/2) db=6, using cos theta>=-2/3 and b=a/|x|. The constant discrepancy integrates to -12/5 in the first kernel and zero in the second. Hence |delta|<93/|D(x)|<=279/D0, where D0=|D(iy)|. On radius y/2, |e1+5/2|<4/5 and |xe1'|<=1/3 from |s|,|T|<=2/sqrt(3). Cauchy on radius y/6 gives |x delta'|<=2511/D0. When L>=1000, the Riccati numerator is <11, so |delta|<=22/D0 on radius y/2.

The second correction is

    e2=(4 alpha^2-1+2s-5s^2)/(16D).

Indeed e1+alpha/2=-(1+s)/4 and xe1'=-s(1-s)/4. With epsilon=delta-e2, the exact identity is

    epsilon=-[2(e1+alpha/2)delta+delta^2+x delta']/D.

On radius 2y/5, Cauchy from the y/2 disk gives |x delta'|<=308/D0, and |D(x)|>=3D0/5. Consequently |epsilon|<=573/D0^2 on that disk. All numerical constants in these steps are checked by the Lean declaration riccati_constants; derivatives of order d+1 at iy are now bounded by Cauchy with radius 2y/5.

## 4. Normalized continuum Gram and exact second correction

For x real positive, t=1/(x+a), u=1/(x+C), v=1/x, c=(u+v)/2, sigma=(v-u)/4=C/(4D^2). The continuum measure t^3 a rho0(a)da is

    dmu = D/(2pi) sqrt((t-u)(v-t))dt, u<t<v.

Let U_j be the Chebyshev polynomial of the second kind, U_-1=0, and P_j=sigma^j U_j((t-c)/(2sigma)). Its monic squared norm for mu is D sigma^(2j+2), by the standard semicircle integral and sine orthogonality. For the even moment determinant use eta=mu/t+delta_0. Put lambda_±=(x+C/2±D)/(2D^2); lambda_+ lambda_-=sigma^2 and lambda_+-lambda_-=1/D. The elementary recurrence of P_j gives

    integral P_j/t dmu=(-1)^j D lambda_-^(j+1),
    P_j(0)=(-1)^j D(lambda_+^(j+1)-lambda_-^(j+1)).

For the first identity j=0 follows by the semicircle integral (or S_2^0), j=1 from recurrence, and j>=2 from orthogonality against the constant; the second follows directly from the same recurrence. Thus Q_j=P_j+lambda_+ P_{j-1} (j>=1, Q_0=1) is orthogonal for eta: the test constant cancels the two displayed evaluations, and the positive-degree tests reduce to mu orthogonality. Norms are D lambda_+ sigma^(2j) (for j>=1 evaluate eta(Q_j t^j)=lambda_+ times the preceding mu norm). In particular R_j=Q_j/sigma^j with zeta=(t-c)/sigma, kappa=(1+p)/(1-p) has expression U_j(zeta/2)+kappa U_{j-1}(zeta/2), and common norm h=D lambda_+=(1+p)^2/(4p). These identities analytically continue to the imaginary boundary y>0 from the RHP. The normalized 3-by-3 Gram G of the actual moments divided by h in the R_j basis satisfies

    J/J0=det G,  J0=(C/4)^6 (E/2)^3 /D^15.

The continuum part is I. The e1 correction is a rank-one endpoint moment functional, since S_j=(-1)^j w^(j-1)/(j-1)! for j>=2. Its normalized entries are

    E1_ij= -p/C (-1)^(i+j) [1-(2i+1)p][1-(2j+1)p].

The infinity row-sum norm is <=72/C.

For e2, define P_r(s) by x^r e2^(r)/r! = p P_r(s)/(16x). Then

    P_0=99+2s-5s^2,
    P_{r+1}=[(-r-(1+s)/2)P_r+s(1-s)P_r']/(r+1).

Use U=x t as the polynomial variable (distinct from the Chebyshev symbol U_j). Set Rhat_j=T^j R_j. The first three are

    Rhat_0=1, Rhat_1=4U-(1-p)^2,
    Rhat_2=[4U-2(1+p^2)][4U-(1-p)^2]-T^2.

If Rhat_i Rhat_j=sum c_d U^d, the normalized e2 entry equals q_ij(p)/(C^2 p^2), where

    q_ij=T^(2-i-j) sum_d (-1)^d c_d P_{d+1}(p^2)/(4(1+p)^2).

The following are 8 q_ij coefficient lists in ascending degree:

    00: -99,198,-196,194,-118,42,4,-50,25
    01: -198,198,0,-194,236,-126,-16,250,-150
    02: -198,198,0,194,-264,266,104,-850,550
    11: -495,198,-196,194,-534,266,-76,-850,725
    12: -594,198,0,-194,652,-462,144,2250,-2250
    22: -891,198,-196,194,-950,714,-348,-5010,5905.

Lean checks the polynomial identities with denominators cleared, including the removable T powers, and every row coefficient absolute sum <8*2972. As |p|<=1 and C^2 |p|^2=L^2/W^2, this proves ||E2||_infinity <=2972 W^2/L^2.

The remainder estimate must account for the entire normalized Gram, not only individual moment errors. For a polynomial R in U, let B(R)=sum |coeff_d| (5/2)^d. By the explicit expressions above, |1-p|<=1, |s|<=min(z,1), and |T|=1/W^2,

    B(R_0)=1, B(R_1)<=B1=11W^2,
    B(R_2)<=B2=11(1+z^2)(12+2 min(z,1))+1.

Cauchy on radius 2y/5 bounds the residual entry by 573 B(R_i)B(R_j)/(D0^2*(2/5)y|h|). Also 1/(y|h|)<=4W/[L(W^2+z)] because |1+p|^2>=1+|p|^2. The total perturbation is therefore

    ||G-I||_infinity <= 72/C + 2972 W^2/L^2
       + 5730 B2(1+B1+B2)/(L^3 W(W^2+z)).

For C>=1812, L>=1000 and 0<=z<=7 the 700 rational cells [j/100,(j+1)/100] certify this bound <1/5. For each cell replace L^2 by max(10^6,1812^2 j/100), L by the floor of its square root, W^2 by lower and upper rational square-root bounds with denominator 100, W by a further lower square-root bound, and all increasing numerator factors by upper endpoints. See the fully kernel-checked bulk_grid declaration in [FiskOrder6Bulk22.lean](../sims/FiskOrder6Bulk22.lean). An independent rational computation gives largest bound about .153696 (not needed for the proof).

All three eigenvalues of G lie in the disk radius 1/5 centered at 1, by the induced matrix norm, so each absolute argument <=arcsin(1/5)<.21. Define M0=(nu x)^(15/2)(x+C)^(15/2)/E^3 with principal powers. M0 J0 is positive. Since M/M0=sqrt(nu) p (1+14/(nu x))^8, the argument difference is at most pi/4+112/Y. For Y>=250000 the absolute total argument is at most pi/4+112/250000+.63<pi/2. This proves the analytic bulk for N>=450, Y>=250000, 0<z<=7; the far sector already covers z>=6.

## 5. Compact certificate, including arbitrarily large degrees

The exact-source [FiskOrder6Root22.cpp](../sims/FiskOrder6Root22.cpp) implements outward binary64 interval arithmetic. The contract is IEEE binary64, round-to-nearest, correctly rounded square root, gradual underflow, no excess precision, no fast math or fused contraction. Each elementary endpoint is rounded outward with nextafter. Approximate bisection and basis choices are only proposals; every accepted root bracket and every final interval has a certified enclosure.

### 5.1. Node brackets

Rescale the regular Laguerre equation by sqrt(nu): the roots of the regular solution of

    V''+[4-t^2/nu^2-K/t^2]V=0

are sqrt(b_i). Increasing N increases the potential, so the ith b_i decreases by Sturm comparison, including the initial singular endpoint (the regular solutions have the same t^(11/2) behavior, hence vanishing Wronskian at zero). For an integer degree interval [A,B], brackets of b_i(B) and b_i(A) supply lower/upper endpoints; for i>A allow an infinite upper endpoint, which includes an absent rank with contribution zero. For an unbounded degree interval N>=N0=8000 use a reference bracket l_i<=b_i(N0)<=u_i. Compare the potential to 4-K/t^2 and to 4(1-u_i/(4nu0^2))-K/t^2 up to t=sqrt(u_i). The latter constant-coefficient (apart from the inverse square) regular solution is the former scaled by 1/sqrt(1-u_i/(4nu0^2)); Sturm comparison yields

    (1-u_i/(4nu0^2)) l_i <= b_i(N) <= u_i.

This is a simultaneous enclosure of all N>=8000, not a limit extrapolation.

At a reference N the b_i are eigenvalues of the symmetric Laguerre Jacobi tridiagonal matrix with diagonal nu(2j+6), subdiagonal square nu^2 j(j+5), 0<=j<N. These are exact integers below 2^53 for N<=8000. Interval LDL pivots with no zero pivot certify inertia at trial endpoints. A bracket for rank i is accepted only with negative pivot counts i-1 and i, and with upper endpoint below 4nu^2.

### 5.2. Exact free triangular preconditioning and tails

For real y>0 set t_i=b_i/Y=a_i/y, u_i=i/(t_i+i) (here i in the fraction is the imaginary unit), g_i=t_i/(t_i+i)^2. In each rectangle choose exact binary constants Acoef=4(1+i z0), d0,d1,d2 with z0 midpoint of a z enclosure. Use the polynomials R0=1, R1=Acoef*u+d0, R2=(Acoef*u)^2+d1*Acoef*u+d2. Approximate Gram-Schmidt chooses d's efficiently, but accuracy is immaterial: any such triangular polynomials are valid and finite d's are treated as exact dyadic inputs. If an approximate choice is inadmissible the program falls back to zero d's. The exact scaled Gram is

    H_jk=y R_j(0)R_k(0)+sum_i g_i R_j(u_i)R_k(u_i).
    det H=x^6 y^3 Acoef^6 J=-y^9 Acoef^6 J.

Therefore the sign of Re(MJ) is the sign of the real part of

    -det(H) ((14+iY)/(14+Y))^8 ((1+iz)/(1+z))^7
      conj(E/C)^3 (1-i z0)^6.

All omitted factors are strictly positive. To bound E/C use
Re(D/C)=sqrt(z/(2(sqrt(1+z^2)+z))),
Im(D/C)=sqrt(z(sqrt(1+z^2)+z)/2).
The interval component ranges of u and g are exact endpoint hulls with critical points: Re u decreasing, Im u max 1/2 at t=1, Im g min -1/2 at 1, Re g extrema -1/4,+1/4 at sqrt(2)-1,sqrt(2)+1. The source checks the dyadic isolating squares for these last two. At infinity both u and g tend to zero; hence missing ranks in finite boxes are enclosed.

For the first K nodes (K=min(3200,ceil(5 sqrt(Y_hi)+24)), or all nodes when B<K) use the certified brackets. The exact omitted inverse mass sum 1/b_i is (1-3/nu)/6 minus the included inverse mass. Add its product with Y and the constant basis terms, plus the exact y correction. For omitted ranks write T0=4Y/[9(K+1)^2] so |u_i|<=1/t_i<=T0. For a quadratic R_j with coefficients c0,c1,c2 use

    D_j=|c1|+|c2|T0, A_j=|c0|+D_j T0.
    |g_i R_j(u_i)R_k(u_i)-R_j(0)R_k(0)/t_i|
    <= [2 A_j A_k + D_j A_k + |c0_j|D_k]/t_i^2.

This follows from |g-1/t|<=2/t^2 and the triangle inequality. The sum of 1/t_i^2 over omitted ranks is <=(4Y/9)^2/(3K^3), by b_i>(3i/2)^2 and the integral test. Both real and imaginary remainder components are enclosed symmetrically. This exact mass subtraction is important: bounding the entire S_2 tail only by inverse-square-root spacing is much weaker.

### 5.3. Exhaustive cover and execution results

Only strict positive finite real lower bounds are accepted; boxes straddling a large-z region may be marked for subdivision without evaluating the determinant. Rejected boxes split into two continuous frequency intervals sharing their endpoint or contiguous integer degree intervals. A box can also be discharged if the whole box is in the proved far or bulk sector. The checker rejects unresolved depth/intervals and checks leaf accounting. Its three completed runs, covering all remaining cases, were:

| N | Y interval | positive leaves | analytic discharges | rank brackets | max depth | min positive margin |
|---|---|---:|---:|---:|---:|---:|
| 6..449 | [1,4903296] | 369585 | 364 | 101010 | 41 | 5.9885193453087056e-13 |
| 450..8000 | [1,250000] | 91192 | 0 | 95976 | 30 | 1.2217697676283037e-11 |
| >=8000 | [1,250000] | 1668 | 0 | 2524 | 22 | 1.2278680490815734e-12 |

Total 462445 positive leaves and 364 analytic discharges. At N<=449 the upper Y endpoint is 6(2*449+6)^2, beyond which z>=6 for every such degree. At N>=450 the bulk/far results handle Y>=250000. The lower Y boundary is covered by the low-sector result. This completes the proof.

Reproduce with g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off FiskOrder6Root22.cpp -o check6 and the three commands:

    ./check6 6 449 1 4903296
    ./check6 450 8000 1 250000
    ./check6 8000 0 1 250000

Each returned exit code 0; exact executable-source blob 4692dcc6c1eed1613eee75f1ca194f50834bbfee. The arbitrary-rank/analytic arithmetic certificate [FiskOrder6Bulk22.lean](../sims/FiskOrder6Bulk22.lean), blob 02ec4c5ff7de174b069a651347b658520206a5ba, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: five named kernel-checked declarations, no native_decide or sorry. Grid, scalar conjunctions and row norm are axiom-free; polynomial identity uses only standard Lean axioms. The analytic/Ode/moment bridges and IEEE interval checker correctness are written mathematical arguments, not fully Lean formalized.

## 6. General-rank second correction: degree eight for every entry

This companion makes the bulk calculation practical for higher orders. Keep the general alpha=m-1 and the preceding continuum basis for arbitrary rank k. For odd m=2k+1 use mu and R_j=U_j(zeta/2); for even m=2k use eta, but absorb the (1-p) denominator by writing Rbar_j=(1-p)U_j(zeta/2)+(1+p)U_{j-1}(zeta/2). Let lambda have the arcsine measure on [0,1] with moments E lambda^r=binom(2r,r)/4^r. Put tau=1-lambda T, zeta=2-4lambda and A=(alpha^2-1)/4. Define F(tau,zeta)=tau^ell R_i R_j with ell=2 for odd and ell=1 with the barred basis for even.

The exact normalized e2 entry is -16/(C^2 p^2) times the arcsine expectation of L_op F in the odd case, or -4/(C^2 p^2) in the even case, where

    L_op F=(A+T/2-5 T^2/16) F+(-1+5T/12) C F_C - (5/12) C^2 F_CC,
    C tau_C=-lambda s T, C^2 tau_CC=2 lambda s T^2,
    C zeta_C=-4 lambda s, C^2 zeta_CC=8 lambda s T.

Here all basis coefficients are held fixed at the base C while differentiating, and only the arguments tau and zeta vary according to the displayed chain rule. Proof: e2=[A-C partial_C-(5C^2/12) partial_C^2] (1/D). Use the arcsine representation 1/D=integral_0^C (x+a)^(-1) da/[pi sqrt(a(C-a))], differentiate in x to identify S_j^(2), and push forward to t=1/(x+a). The transformed arcsine density is dt/[pi D t sqrt((t-u)(v-t))]. Thus the moment of t^j is D^-1 times the arcsine expectation of t^(j-1). Differentiating the factor D^-1 yields precisely the three coefficients in L_op. Normalizing by the odd common Gram norm D sigma^2 or even h=D lambda_+, including the absorbed denominator (1-p)^2, gives the two constants. This uses complex analytic continuation from positive real x. Since zeta=2-4lambda is independent of p at the base, the undifferentiated F has p-degree at most 4, CF_C at most 6 and C^2 F_CC at most 8, including all chain-rule terms. **Thus the common normalized e2 denominator is C^2 p^2 and the numerator degree is at most eight, independently of i,j,alpha.** The exact polynomials in section 4 are independently reproduced by this arcsine computation. This avoids high-degree cancellation in the Euler-derivative approach. It is a structural companion, not a proof of arbitrary-order stability.

## 7. Scope and review of preceding order five

Fisk's printed p.653 Laguerre Hankel table (arXiv:math/0612833v2; PDF indexed extraction) lists the ordinary family, explicitly orders 3,4 and the general n row. It does not pose separate orders 5,6 as distinct original questions. The source page was accessible as text, but PDF screenshot rendering failed on the large source. The result is a further ordinary-order slice; the general m>=7,n>=4 frontier and the transposed shift-four problem remain open. No exhaustive external priority clearance is claimed.

I also independently reconstructed the analytic proof of A110's order-five manuscript, exact blob 61a1a0d747c9fb501a3c85ed806ba20fe4a64a8c, including its central reduction, half-plane multiplier, low/far sectors, discrepancy/first Riccati correction, uniform grid and Sturm comparison tail argument. I find no mathematical gap in those analytic bridges. I read the compact checker and its mathematical interval coverage; the exact-byte order-five replay is delegated to the distinct independent review lane (A69) to avoid duplication. This is a scoped analytic ACCEPT, not a claim that I ran A110's whole compact checker or promoted an original problem. The order-six theorem and its own three completed certificate runs are separate.
