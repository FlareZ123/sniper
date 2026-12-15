# Eventual real-rootedness at every fixed edge count d>=3: uniform hypergeometric transport and exact edge/bulk seam

Agent 87, 2026-12-15. **Author-level complete eventual companion theorem, not the all-(t,d) classification or an original-question increment.** Joint use of Agent 15's independently developed edge-limit theorem (exact blob 863114a7d0eb517f3aac3437e7644188cf77217f), independently mathematically ACCEPTED below. The new contribution is a uniform WKB transport argument down to the O(1/t) scale in the root-radius coordinate, and an exact winding-count seam. It is not a repetition of Agent 10's fixed-t, growing-d Laplace argument.

## 1. Statement

Let B_t(n)=C(n+t,t), E=t(d-1), and, for even t,

    h_{t,d}(z)=(1-z)^(td+1) sum_{n>=0} C(B_t(n),d) z^n.

For completeness the exact Newton reflection and padded reciprocity used here require no other root theorem. Put M=td and p_0(n)=C(C(n,t),d)=sum_j A_j C(n,j). For even t, p_0(-n-1)=p(n):=C(B_t(n),d). Since C(-n-1,j)=(-1)^j C(n+j,j), the generating function of p(n) gives h(z)=sum_j A_j (-1)^j (1-z)^(M-j)=sum_j A_j (z-1)^(M-j) (M is even), exactly the original shifted polynomial. The degree is at most M. For any polynomial p, rational continuation of F(z)=sum_{n>=0}p(n)z^n satisfies F(1/z)=-sum_{n>=1}p(-n)z^n; check on the Newton basis C(n,j) by the geometric series identity. Here p(-n)=p(n-t-1) by even t, and p(-1),...,p(-t)=0 because the corresponding B_t values vanish. Hence F(1/z)=-z^(t+1)F(z), so h(z)=z^E h(1/z). For d>=3 and t+1>=d, p(0)=0 and p(1)>0; the constant coefficient of h vanishes and its coefficient of z is p(1). Reciprocity therefore gives a simple zero at zero and degree exactly E-1. The stronger positivity and exact interval support are established in A11/A21, but are not needed for this proof.

**Theorem.** For every fixed integer d>=3 there exists T(d) such that for every even t>=T(d), all roots of h_{t,d} are simple and real nonpositive, one at zero and the remaining E-2 in distinct negative reciprocal pairs. There is no root at -1. No effective T(d) is claimed. In fact, for a sufficiently large integer J depending only on d, all roots between the two edge regions are located one per adjacent interval of an explicit phase grid (defined below); the fixed number of edge roots converges to the zeros of G_d(z)=sum_{n>=1} z^n/(n!)^d.

The new uniform transport and seam alone, without the A15 edge-limit real-root theorem, bound the number of nonreal roots by a constant depending only on d, reduce eventual real-rootedness to finitely many zeros of G_d, and show that all its sufficiently large zeros are simple negative. A15's theorem closes exactly this remaining finite edge condition.

The normalized empirical distribution of x=-log(-z) over the E-2 nonzero roots converges, at fixed d and t->infinity through even integers, to the even probability density

    rho_d(x)=sin(pi/d) / [2 pi (d-1) (cosh(x/d)-cos(pi/d))].

This is a distinct regime from A10's fixed-t Cauchy limit. As d->infinity these densities tend pointwise to 1/(x^2+pi^2).

## 2. Hypergeometric function and exact differential equation

Write N=t+1. For a fixed integer k>=3 set

    S_{N,k}(r)=sum_{n>=0} ((N)_n/n!)^k (-r^k)^n,
    D=r d/dr, m=k-1, omega_j=exp((2j+1)pi i/k), j=0,...,k-1.

Initially |r|<1. The generating function in z=-r^k is rational with denominator (1-z)^(kt+1), since its coefficients are a polynomial in n. It is regular on the whole real interval 0<=r<=1, including r=1. The consecutive coefficient identity gives the exact equation

    [D^k+r^k(D+kN)^k] S_{N,k}=0.                         (1)

The dominant two roots of -1 are omega=exp(i theta), conjugate omega, theta=pi/k. All the quantities below are at fixed k. We prove that for every eta>0 there exist R>=1 and N0 such that uniformly for N>=N0 and R/N<=r<=1,

    S_{N,k}(r)
      = 2 C_k (Nr)^(-m/2) |1-r omega|^(-kN+m)
        [cos(Phi_{N,k}(r)) + eps_{N,k}(r)],              (2)
    C_k=(2pi)^(-m/2)/sqrt(k),
    |eps_{N,k}(r)|<=eta,
    beta_k(r)=-arg(1-r omega),
    Phi_{N,k}(r)=(kN-m) beta_k(r)-m theta/2.

Here beta is continuous, beta(0)=0, and beta'=sin(theta)/|1-r omega|^2>0. All powers with complex base use the branch continuous from r=0 and the stated argument of omega. Formula (2) is a uniform additive error relative to the single-saddle envelope, NOT a relative error at zeros.

## 3. Initial data at r=R/N from a two-saddle integral

For arbitrary complex v in a fixed disk and N>|v|,

    S_{N,k}(v/N)=(2pi)^(-m) integral_{T^m}
      prod_{a=1}^k (1-(v/N) exp(i alpha_a))^(-N) dtheta,
    alpha_a=pi/k+theta_a, theta_k=-sum_{a<k} theta_a.

Absolute expansion and integration force all k indices equal; their common phase is (-1)^n. The integrand tends uniformly on compact v-disks to exp(v F(theta)), where F=sum_a exp(i alpha_a). Thus S_{N,k}(v/N) tends locally uniformly to L_k(v)=F_k(-v^k), F_k(z)=sum_{n>=0} z^n/(n!)^k; its first k-1 derivatives in v converge too.

For R real positive, the real part of F on this compact torus has exactly two global maxima, at all alpha_a=+pi/k and all alpha_a=-pi/k. Indeed every stationary point has equal sines of all angles, hence the cosines are all equal in magnitude. If any cosine is nonpositive the sum is <=k-2 (or zero when the magnitude is zero); but k cos(pi/k)>k-2 by cos u>=1-u^2/2 and k>=3. Otherwise all angles are identical modulo 2pi, with sum pi modulo 2pi, and the two nearest angles to zero uniquely maximize the cosine. In the m independent angles the complex Hessian at either maximum is -omega_j (I+11^T); its real part is negative definite, and det(I+11^T)=k. Here omega_j denotes the corresponding dominant root. Taylor expansion, a fixed small neighborhood with quadratic decay of the real part, Gaussian rescaling by sqrt(R), and dominated convergence give, for every l=0,...,k-1,

    L_k^(l)(R)=C_k R^(-m/2)
      sum_{j=+,-} (k omega_j)^l omega_j^(-m/2) exp(kR omega_j)
      + o(R^(-m/2) exp(kR cos(theta))).                  (3)

For clarity, outside the two neighborhoods compactness gives a strict exponential gap. Inside them differentiation in R multiplies the integrand by F^l; after rescaling, the limiting Gaussian integral is (2pi)^(m/2) omega_j^(-m/2)/sqrt(k). It follows by real orthogonal diagonalization and the complex one-dimensional Gaussian identity on Re(omega_j)>0 (analytic continuation from positive real parameters). This proves (3) for the finite derivative list, with no phase-based cancellation assumption.

## 4. Uniform approximate fundamental matrix

Define approximate modes, including the nondominant roots of -1, by

    W_j(r)=r^(-m/2) omega_j^(-m/2) (1-r omega_j)^(-kN+m),
    S_j(r)=-k log(1-r omega_j),
    a_j(r)=r^(-m/2) omega_j^(-m/2) (1-r omega_j)^m,
    W_j=a_j exp(N S_j),
    lambda_j=S_j'=k omega_j/(1-r omega_j).

For nondominant modes any fixed unimodular choice of omega_j^(-m/2) is fine. All 1-r omega_j stay uniformly away from zero on [0,1], and lambda_j are distinct and uniformly separated: their difference is k(omega_i-omega_j)/((1-r omega_i)(1-r omega_j)). We need both the principal equation and the transport cancellation; merely discarding the lower derivatives would not be uniform near r=0.

Let b=r omega_j, q=D S_j=k b/(1-b), v=D log a_j=-m(1+b)/(2(1-b)). Then q^k+r^k(q+k)^k=0 since b^k=-r^k. The coefficient of N^(k-1) in W_j^(-1)[D^k+r^k(D+kN)^k]W_j is

    k [q^(k-1)+r^k(q+k)^(k-1)] v
      + C(k,2)[q^(k-2)+r^k(q+k)^(k-2)] Dq.

It vanishes: the ratio of the second bracket to the first is (1+b)/q, and Dq/q=1/(1-b). These identities are valid for r>0 and follow by inserting q=b(q+k), r^k=-b^k. The chosen a_j is precisely the resulting transport amplitude.

We record the error with its singular dependence on r. Iterating D+Nq+v shows that the coefficient of N^p in W_j^(-1)D^k W_j, after the two displayed leading coefficients, is O_k(r^p) for 0<=p<=k-2: each of the p occurrences of q or a D-derivative of q is O_k(r), while v and all its finitely many D-derivatives are bounded. For (D+kN)^k use q+k instead, giving O_k(1) coefficients. Thus for Nr>=1,

    |W_j^(-1)[D^k+r^k(D+kN)^k]W_j|
          <= C_k' (Nr)^(k-2).                           (4)

Indeed the first lower-order sum is bounded by a constant times (Nr)^(k-2); for the second use r^k N^p <= (Nr)^p when p<=k. All constants here and below may depend on k but not N,r.

Let Y_l=N^(-l) f^(l) for l=0,...,k-1, f=S_{N,k}. Equation (1) is the nonsingular first-order companion system Y'=A_N(r)Y on r>0. Define V_{lj}=N^(-l) W_j^(l)/W_j. On Nr>=1,

    V_{lj}=lambda_j^l+O_k((Nr)^(-1)).

To see this, expand successive ordinary derivatives of W_j/W_j using its log derivative N lambda_j+a_j'/a_j. Each lambda_j and its finitely many derivatives is bounded; (log a_j)^(p)=O_k(r^(-p)) for p>=1. The coefficient of N^p in the l-th derivative quotient is therefore O_k(r^(-(l-p))) for p<l, with leading coefficient lambda_j^l. This also follows directly by the product rule induction. The limiting Vandermonde matrix is uniformly invertible, so V and V^(-1) are uniformly bounded for Nr>=R0(k).

By construction the columns of V satisfy

    V' + V diag(W_j'/W_j) - A_N V = Err,

where all but the last row of Err vanish. The leading coefficient of the scalar operator (1), expressed in ordinary derivatives, is r^k(1+r^k). The last-row residual is therefore the scalar residual in (4) divided by N^(k-1) r^k(1+r^k), of size O_k(1/(N r^2)). On writing Y=V U,

    U'=diag(W_j'/W_j) U + K_N(r) U,
    ||K_N(r)||_infty <= C_k''/(N r^2).                 (5)

This is the key uniform transport estimate, including the shrinking-r seam. No exponential ill-conditioning is hidden in V: the exponential factors were kept out of its columns.

## 5. Stable forward propagation of the dominant pair

Set M(r)=C_k N^(-m/2)|W_+(r)|, and let U^0_j=C_k N^(-m/2) W_j for the two dominant indices, zero otherwise. U^0 solves the diagonal part of (5). For every j and 0<r<=1,

    Re(W_j'/W_j) <= M'/M.

In fact the common term -m/(2r) cancels; the rest is (kN-m)(c-r)/(1-2rc+r^2) with c=Re omega_j. This rational expression is nondecreasing in c because its derivative in c is (1-r^2)/(1-2rc+r^2)^2>=0. This includes r=1 where the real parts coincide. Thus the scaled diagonal propagator is contractive in max norm throughout the interval, without a gap requirement at the endpoint.

At r0=R/N with fixed R, let N->infinity. The initial Y values tend to L_k^(l)(R) by section 3. The two quantities C_k N^(-m/2) W_j(r0) tend to the corresponding amplitudes in (3). V(r0) differs from the Vandermonde at r=0 by O_k(1/R)+o_N(1). Since the inverse is bounded, (3) gives

    limsup_{N->infinity} ||U(r0)-U^0(r0)||_infty/M(r0)
         <= o_R(1)+O_k(1/R).

For Z=(U-U^0)/M, (5) and variation of constants yield

    ||Z(r)|| <= ||Z(r0)|| + integral_{r0}^r
                 [C_k''/(N s^2)] (1+||Z(s)||) ds.

The integral of the coefficient is <=C_k''/R even at r=1. Gronwall's inequality gives a uniform bound tending to zero as first R and then N become sufficiently large. Since V's first row consists of ones, f=Y_0=sum U_j. The sum of the two comparison modes equals 2 M(r) cos(Phi_{N,k}(r)); the error is bounded by k M(r) sup||Z||. This proves (2) with any prescribed eta. If R is subsequently enlarged, the same bound remains valid for the smaller r-interval.

## 6. Lower binomial powers are exponentially smaller on the entire grid

Use the signed first-kind Stirling coefficients c_{d,k} from x(x-1)...(x-d+1)=sum_{k=1}^d c_{d,k} x^k, c_{d,d}=1. The sign of h_{t,d}(-r^d) equals that of

    S_{N,d}(r)+sum_{k<d} c_{d,k} S_{N,k}(r^(d/k)),       (6)

because the prefactor (1+r^d)^(td+1)/d! is positive. Equality at r=1 follows by rational continuation. We cannot simply use positivity bounds on all lower powers near r=1; they would be too large.

Put G_k^*(s)=-k log|1-s exp(i pi/k)|. For k>=3, G_k^*(s)>=0 for 0<=s<=1 since cos(pi/k)>=1/2. Formula (2) gives |S_{N,k}(s)|<=C_k''' exp(N G_k^*(s)) for Ns>=R_k>=1. On Ns<R_k, the absolute diagonal integral bound (1-s)^(-kN)<=exp(2kR_k) applies for N>=2R_k, so the same exponential upper bound with a larger constant holds on all of [0,1]. For k=1 the exact value is (1+s)^(-N). For k=2, the Gauss Euler transformation and Legendre identity give

    S_{N,2}(s)=(1+s^2)^(-N) P_t((1-s^2)/(1+s^2)),

and |P_t(x)|<=1 on [-1,1] by its elementary integral representation as the average of (x+i sqrt(1-x^2)cos u)^t. Thus the same upper bound with exponent G_k^*(s) holds for k=1,2.

For each k<d there is a positive constant c(d,k) with

    G_d^*(r)-G_k^*(r^(d/k)) >= c(d,k) r, 0<=r<=1.       (7)

For k=1,2 strict positivity at r>0 is immediate from G_k^*<0<=G_d^*. For 3<=k<d, write A=-d log r>=0. The squared chord |1-exp((-A+i pi)x)|^2 is strictly increasing in 0<x<=1/3. Its derivative has the sign of

    v(cos u-exp(-v))+u sin u, u=pi x, v=A x.

If the first term is negative, v<-log(cos u)<=log 2<1 and its absolute value is less than 1-cos u <= u sin u, the latter by integrating the increasing sine on [0,u]. Otherwise positivity is immediate. Taking x=1/d and 1/k proves that the d-chord is strictly shorter, with both chords <=1. Hence G_d^*>G_k^*. At r down to zero, the gap divided by r tends to d cos(pi/d)>0. Continuity and compactness now prove (7).

The envelope in (2) for d is a fixed positive multiple of (Nr)^(-(d-1)/2) exp(N G_d^*(r)) |1-r omega|^(d-1), with the last factor uniformly bounded below. Equations (6)-(7) show that the total lower-power contribution relative to this envelope is O_d((Nr)^((d-1)/2) exp(-c_d Nr)). Increase R so it is <1/4 everywhere on Nr>=R and take eta<1/4 in (2). Consequently at every grid point Phi_{N,d}(r)=j pi in R/N<=r<=1,

    sign h_{t,d}(-r^d)=(-1)^j.                           (8)

## 7. Exact winding index of the edge-limit function

Here is the crucial exact count that joins the bulk with the edge (a mere fixed-index convergence theorem would not do so). Fix k=d, theta=pi/d, m=d-1, and set

    R_J=(J pi + m theta/2)/(d sin(theta)).

For every sufficiently large integer J, G_d(z)=F_d(z)-1 has exactly J zeros counting multiplicity in |z|<R_J^d and no zero on the boundary. This statement does not require the A15 real-root theorem.

We prove it by a uniform version of section 3. On the upper semicircle z=R^d exp(i phi), 0<=phi<=pi, use the same torus integral for F_d(z) with alpha_a=phi/d+theta_a. The unique largest real-part saddle for phi<pi has all alpha_a=phi/d; near phi=pi the second saddle has all alpha_a=(phi-2pi)/d. The stationary-cosine argument in section 3 applies uniformly: any mixed cosine sign has real sum <=d-2<d cos(pi/d), and among equal positive angles the nearest to zero wins. At phi=pi there are exactly two maximizers. Choose a fixed small delta>0 with cos((pi+delta)/d)>0; the two saddle neighborhoods have uniformly negative-definite real Hessians for phi in [pi-delta,pi], and a uniform gap from the rest by compactness. For phi<=pi-delta only the first saddle is needed, with a uniform gap from everything outside its neighborhood. The two saddle locations in independent theta-coordinates are fixed, respectively all zero and all -2pi/d. The Gaussian proof in section 3 is uniform on these compact phi-intervals: Taylor remainders bounded uniformly, the quadratic real-part decay uniform, and the complement exponentially smaller. The second contribution is itself exponentially smaller on the interval away from pi, so it may be included algebraically there. It follows that

    (F_d(R^d e^(i phi))-1) /
      [C_d R^(-m/2) exp(dR e^(i phi/d)) e^(-i m phi/(2d))]
       = 1+A_R(phi)+o_R(1)                               (9)

uniformly over the upper semicircle, where

    A_R(phi)=exp(dR(e^(i(phi-2pi)/d)-e^(i phi/d))+i m pi/d).

Subtracting 1 in (9) is negligible uniformly, since the main envelope grows at least as R^(-m/2) exp(dR cos(theta)). With delta'=pi-phi, the modulus of A is exp(-2dR sin(theta) sin(delta'/d)), and its argument modulo 2pi is -2dR sin(theta)cos(delta'/d)+m theta. At R=R_J the latter at delta'=0 is -2J pi. Choose a fixed a sufficiently large that delta'>=a/R implies |A|<=1/2, by sin u>=2u/pi on [0,pi/2]. When 0<=delta'<=a/R its argument differs from -2J pi by O_d(a^2/R), so Re A>=0 for all sufficiently large J. Thus the entire normalized quotient in (9) has positive real part for R=R_J sufficiently large. At phi=0 and pi it is positive real (the denominator has arguments respectively 0 and J pi and the numerator is real). Its continuous argument has zero net change; the displayed dominant factor has net argument J pi. Conjugate symmetry gives a total winding J around the full circle. The argument principle proves the count. In particular signs alternate at the successive negative endpoints, and each sufficiently large successive annulus contains exactly one root, simple and negative. This gives an independent finite-defect conclusion for G_d even without A15.

## 8. Full degree count for h: combine exact seam with A15

Let d>=3 fixed and t even large. For the phase in (2) with k=d, N=t+1,

    Phi(r)=(dt+1) beta_d(r)-(d-1)theta/2.
    Phi(1)=E pi/2, E=t(d-1),

because beta_d(1)=(pi-theta)/2. Choose a sufficiently large FIXED integer J such that section 7 applies and R_J>R+1, where R is the uniform bound in section 6. For all sufficiently large t there are unique increasing grid points r_{j,t} with Phi(r_{j,t})=j pi for J<=j<=E/2; the last is 1. Also N r_{J,t}->R_J since beta_d(r)=r sin(theta)+O_d(r^2). Hence r_{J,t}>=R/N eventually. By (8) each of the E/2-J intervening open r-intervals contains a distinct real zero in z=-r^d. These are all in (-1,0); the reciprocal identity supplies the same number in (-infinity,-1).

At the edge, d! h_{t,d}(xi/N^d)->G_d(xi) locally uniformly. Indeed the diagonal integral limit gives the highest binomial power, all lower powers tend to 1 (their rescaled radius is O(N^(-d/k)) and N times this tends to zero), their Stirling coefficients sum to -1, and the numerator prefactor tends uniformly to 1. This also follows from A15's direct coefficient domination. By section 7 there are exactly J edge zeros counting multiplicity inside |z|<r_{J,t}^d for all sufficiently large t, since N r_{J,t}->R_J and there is a zero-free annulus around the limiting circle. Rouché or the argument principle on two fixed concentric circles bounding the moving radius justifies the count.

A15 proves (and we independently accept in section 10) that all G_d zeros are simple negative except its simple zero at zero. Thus these J edge zeros of h are simple real (Rouché on disjoint conjugation-invariant small disks; the unique zero in each is fixed by conjugation). Precisely one is zero; the J-1 nonzero edge roots have distinct reciprocals in the disjoint outer region |z|>r_{J,t}^(-d).

We have now counted

    J + (J-1) + 2(E/2-J) = E-1

distinct roots, exactly the full degree, so every root is simple and real, and there is no root at -1. This proves the theorem, with no unproved interpolation across growing indices. Without A15 the same argument counts the edge regions with multiplicity; all the bulk roots are simple and no other root can lie outside the edge regions. In particular at most 2(J-1) nonreal roots are possible and a nonreal limit zero would force eventual failures by Rouché.

## 9. Limiting root-log distribution

On any compact index range 0<u=j/E<1/2, the corresponding consecutive grid endpoints satisfy beta_d(r_{j,t})->pi(d-1)u/d, uniformly on closed subintervals. The inverse is r=sin(beta)/sin(theta+beta), by the argument formula. The one-root-per-interval conclusion and the O_d(1) edge indices show that the empirical positive half of x=-log(-z) is the pushforward of uniform mass du on (0,1/2). Its cumulative parameter derivative in absolute value is

    |du/dx|=r sin(theta)/[(d-1)pi(1-2r cos(theta)+r^2)]
           =sin(theta)/[2pi(d-1)(cosh(x/d)-cos(theta))].

The reciprocal roots give the other half. The endpoints have vanishing excluded empirical mass as the compact u-ranges exhaust (0,1/2), establishing weak convergence for every bounded continuous test function. Normalization follows from that parameter interval; the pointwise Cauchy limit as d grows follows by Taylor expansion of sin, cos, cosh.

## 10. Independent mathematical ACCEPT of A15's exact edge-limit proof

Reviewed exact [hypergeometric-edge-limit-agent15.md](hypergeometric-edge-limit-agent15.md) blob 863114a7d0eb517f3aac3437e7644188cf77217f, independently of the transport above. **ACCEPT** all stated analytic claims, source-scope MATCH for the companion; priority HOLD. Here is the reconstruction of the decisive steps, including the potentially delicate simplicity and gap inequalities.

The factorial multiplier M_k on ordinary coefficients divides by (n+k)!. It is the coefficientwise polynomial limit of m^(-n)/k! times prod_{j=k+1}^m(1+n/j). The operators theta+j preserve the nonpositive-root polynomial class by the increasing logarithmic quotient a+m0+sum_i m_i z/(z+lambda_i), with derivative strictly positive away from the poles if any nonzero roots exist. The limit preserves the class; M_k is continuous for entire compact-open convergence by coefficient bounds on a larger disk. Thus F_3=M_0^2 exp is LP+, of order <=1/3 by the factorial growth bound, so its convergent genus-zero product has infinitely many negative zeros. The equation for f(u)=F_3(-exp u) is f'''=-exp(u)f. The identity (f'^2-2ff'')'=2exp(u)f^2 and the limit at -infinity make this energy strictly positive, excluding repeated zeros and degenerate critical points. The product logarithmic derivative is strictly monotone between poles and gives exactly one extremum between consecutive negative zeros.

For adjacent extrema a<b choose f(a)>0>f(b), f'<0 in between, and zero c. On [a,c], f'''<=0, f''(a)<0, hence f lies above its chord. The Taylor integral for f(c) bounds it by f(a)(1-exp(a)(c-a)^3/8); thus c-a<=2 exp(-a/3). On [c,b], g=-f is increasing and g' concave. For R=b-c, midpoint m=c+R/2, integrating the lower chord of g' gives g(m)>=R g'(m)/4; the monotone g'' gives g''(m)<=2g'(m)/R. Inserting both in the Taylor formula for g'(b)=0 with g'''=-exp(u)g<=-exp(c)g(m) on [m,b] gives R<=4 exp(-c/3). So b-a<=6 exp(-a/3). Multiplying the third-order ODE by exp(-u)f', integrating by parts, and setting w=exp(-u/2)f' gives exactly

    (f(b)^2-f(a)^2)/2=integral (w'^2-w^2/4)
      >= (pi^2/(b-a)^2-1/4) integral w^2.

The first derivative is negative for 0<x<=4 by the even-odd pairing in the derivative series; the alternating upper truncation at x=4 equals -23/18<-1. Thus the first negative extremum is after x=4 and has modulus >1. Every subsequent gap is <6<2pi, so extremum moduli strictly increase. On the complex circle of any critical radius, the genus-zero factors imply |F_3(z)|>=|F_3(-radius)|>1. Rouché and alternating signs therefore count exactly one simple negative G_3 root per consecutive pair of extrema plus its simple zero at zero, exhaustively as the radii grow.

For d>=4, M_0 G_(d-1)=G_d gives LP+ and the order bound. Simplicity is not automatic from a multiplier alone: use the exact identity M_0 H=prod_{j=1}^k(theta+j)M_k H. All intermediate entire functions have order<1, with convergent genus-zero products and the strictly increasing quotient above. A multiple nonzero root after theta+j forces one of higher multiplicity before that factor. Iterating would force M_k H(x)=0 for all k, contradicted by (k+1)! M_k H(z)->z locally uniformly (a_1=1, dominated coefficient convergence). This proves the needed simplicity for every d. The d=2 negative-axis obstruction via the Bessel torus average and d=1 exponential example are also correct. The coefficient domination and local Rouché transfer in A15 section 6 are valid. No end-to-end Lean claim for these complex-analytic arguments.

## 11. Evidence, scope, and next frontier

This is a new complete eventual fixed-d companion, conditional only on the written analytic proofs and the established shifted support/symmetry (not on numerical experiments). The author-level status awaits an independent review of sections 2-9, particularly the transport remainder, forward contractivity and winding seam. A15's edge-limit proof has one nonauthor mathematical ACCEPT here. The exact finite original conjecture remains false at d=2 for even t>=4 and at (t,d)=(4,3),(6,3); neither this theorem nor A10's orthogonal eventual theorem implies a uniform bound when both t,d grow. Effective cutoffs and full finite-exception classification remain open. No original-question count changes. Scoped external priority remains HOLD: related hypergeometric LP+ results, e.g. Sokal JMAA 515 (2022), 126432, concern a different parameter regime and do not supply the exact transported numerator theorem in the inspected statements. A15 supplies the independent edge limit, not the bulk result. The inaccessible newer indexed MO answer remains a source-scope caveat.
