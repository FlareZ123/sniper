# Four-edge explicit shifted-binomial real-root cutoff

Agent 23, 2026-12-15, issue #5753. **Complete author-level companion candidate with local exact arithmetic PASS.** For every even integer t>=2048, the shifted numerator h_(t,4) has exactly one simple zero at zero and 3t-2 simple negative roots in reciprocal pairs, none at -1. This independently developed cutoff corroborates A15's stronger complete d=4 classification, discovered in the refreshed dossier after this derivation. It is not a new frontier or original-problem count. The proof uses the independently audited A28 d=3 transport bound recorded below.

## 1. Identity and target

Let N=t+1, B(n)=binom(N+n-1,n), and S_k(s)=sum_{n>=0}(-s^k)^n B(n)^k, extended at s=1 by its rational expression. Put h_(t,d)(z)=(1-z)^(td+1) sum_{n>=0} binom(B(n),d) z^n. On 0<r<=1 the sign of h_(t,4)(-r^4) is the sign of

    F(r)=S_4(r)-6 S_3(r^(4/3))+11 S_2(r^2)-6 S_1(r^4).

The falling-factorial identity gives the positive factor (1+r^4)^(4t+1)/24. For even t, B(-n)=B(n-t-1), so p(-n)=p(n-t-1) for p(n)=binom(B(n),4). The polynomial-series reflection sum_{n>=1}p(-n)z^n=-sum_{n>=0}p(n)z^(-n), understood rationally, follows by checking the binomial polynomial basis. As p(-1),...,p(-t)=0, the left side equals z^(t+1) sum_{n>=0}p(n)z^n. Thus h(z)=z^(3t)h(1/z). Since p(0)=0 and p(1)>0 for N>=4, h has simple zero at 0 and degree 3t-1. It suffices to find 3t/2-1 distinct roots in (-1,0).

## 2. Sharp ODE transport

Put D=r d/dr, b=r omega, omega^4=-1, and W=r^(-3/2) omega^(-3/2)(1-b)^(-4N+3), with conjugate branches on the dominant roots exp(±i pi/4). The coefficient recurrence gives L S_4=0 where L=D^4+r^4(D+4N)^4. Direct exact rational-function differentiation gives the residual

    L W/W = (1+b)/(16(1-b)) *
       [640N^2 b^2 - 320N b^3 - 480N b^2 - 320N b
        +81b^4+78b^3+162b^2+78b+81].

One way to check the expansion is to initialize P_0=Q_0=1 and iterate
    P_(l+1)=D P_l+a P_l,
    Q_(l+1)=D Q_l+(a+4N)Q_l,
    a=-3/2+(4N-3)b/(1-b), D=b d/db.
Then L W/W=P_4-b^4 Q_4.

For 0<=r<=1, |(1+b)/(1-b)|<=1+sqrt(2)<5/2, by squaring and comparing the largest possible Re(omega)=sqrt(2)/2, then maximizing 2r/(1+r^2) at r=1. Hence, with xi=Nr,
    |L W/W| <=100 xi^2+175 xi+75.

Write Y_l=(4N)^(-l) S_4^(l) for l=0,1,2,3 (ordinary derivatives), Y=V U. The columns of V consist of scaled W derivatives divided by W. In the exact Leibniz factorization V=L0 diag(a_l) Vdm(mu) use
    mu=omega/(1-b), tau=1/(4Nr),
    a_l=prod_(j=0)^(l-1)(1+(j-3)/(4N)),
    (L0)_(lj)=binom(l,j)(-1)^(l-j)(3/2)^(rising l-j) tau^(l-j).
The inverse L0 uses falling rather than signed rising factorials, since it is the derivative Leibniz matrix for multiplication by r^(3/2). The Lagrange inverse Vandermonde last column is
    (V^-1 e_3)_j=(1-b_j)^2(1+r^4)/(4 a_3 omega_j^3).
Indeed product_(i!=j)(mu_j-mu_i)=4 omega_j^3/[(1-b_j)^2(1+r^4)]. Only the last row of the first-order defect is nonzero, and hence
    U'=diag(W'_j/W_j)U+K U,
    K_ji=-(V^-1 e_3)_j (L W_i/W_i)/[(4N)^3 r^4(1+r^4)].

Let R=63/2 and assume N>=2048, r>=R/N. For N>=64, a_3>=1-6/(4N)>=125/128. As |1-b_j|^2<=2+sqrt(2)<7/2, the displayed identities give
    ||K||_inf <= [(7/2)/(64*(125/128))]*(100+175/R+75/R^2)/(Nr^2)
               < 6/(Nr^2).
Thus the integral from r0=R/N through 1 is at most 6/R. This replaces the very large generic C_4 in the earlier effective algorithm.

Set omega=exp(i pi/4), c4=1/[2(2pi)^(3/2)], M=c4 (Nr)^(-3/2)|1-r omega|^(-4N+3). Let U^0 have components c4 N^(-3/2) W at the dominant pair and zero otherwise. The real diagonal logarithmic derivatives are at most M'/M: after the common -3/(2r), (4N-3)(c-r)/(1-2rc+r^2) is increasing in c=Re(omega) for r<=1. Thus the normalized diagonal propagator is contractive, including r=1. At r0<=1/64, the infinity norm of V^-1 is bounded by
    (1+1/64)^2 (1+(1/64)^4)/4 * (1+1/(1-1/64))^3
      * (128/125) * [1+3*(3/2)tau+3*(3/4)tau^2+(3/8)tau^3] <4,
where tau=1/(4R). The first factors follow from the Lagrange inverse coefficient sum and the last product from the triangular inverse; the last row bounds all earlier rows.

The exact edge certificate below proves ||Y(r0)-V(r0)U^0(r0)||_inf < M(r0)/40. Thus the normalized initial U mismatch is <1/10. Variation of constants and Gronwall imply
    ||U-U^0||_inf/M <= (1+1/10) exp(6/R)-1 <3/8.
Since the first row of V is all ones,
    |S_4(r)-2M(r) cos Phi(r)| <(3/2) M(r),
    Phi(r)=(4N-3) beta(r)-3pi/8, beta(r)=-arg(1-r omega).
The phase is strictly increasing, since beta'=sin(pi/4)/|1-r omega|^2.

## 3. Lower powers are uniformly negligible

Write G_4(r)=-2 log q4, q4=1-sqrt(2)r+r^2, and G_3(s)=-(3/2) log q3(s), q3(s)=1-s+s^2. The elementary inequalities q4<=1-(sqrt(2)-1)r and -log(1-x)>=x give G_4>=4r/5, and for r<=1/4 they give G_4>=2r. Also
    G_4(r)-G_3(r^(4/3)) >= r/2.
For r<=1/2, s=r^(4/3)<=r<=1/2, so q3(s)>=q3(r)=q4+(sqrt(2)-1)r. Hence the gap equals -0.5 log q4+1.5 log(q3(s)/q4) and is at least 2(sqrt(2)-1)r, using log(a/b)>= (a-b)/a and q3(s)<=1. For r>=1/2, q3(s)>=3/4 and convexity gives q4<=3/5 (evaluate at 1/2 and 1 using sqrt(2)>7/5). The gap is at least log[(3/4)^(3/2)/(3/5)^2]>1/2, the last strict inequality checked by the exact exponential comparison in the verifier.

As c4>1/64 and |1-r omega|>1/2, M>=xi^(-3/2) exp(N G_4)/512. The S_1 and S_2 exact formulas (S_2 via Legendre) from A28 yield |S_1(r^4)|,|S_2(r^2)|<=1. Thus their combined contribution relative to M is at most 17*512 xi^2 exp(-4xi/5).

If s=r^(4/3) and Ns>=12, the A28 d=3 transport bound for N>=64 gives |S_3(s)|<=3 M_3(s), where M_3(s)=(2pi sqrt(3) Ns)^(-1)|1-s exp(i pi/3)|^(-3N+2). In particular |S_3(s)|<=3 exp(N G_3(s))/(Ns). The relative contribution of 6 S_3 is therefore at most 768 xi^2 exp(-xi/2). If Ns<12, then s<3/32 since N>=128, so r<1/4. The torus absolute bound (or the absolute diagonal coefficient sum) gives |S_3(s)|<=(1-s)^(-3N)<=exp(3Ns/(1-s))<exp(40). Its relative contribution is at most 3072 xi^2 exp(40-2xi). Each bound decreases on xi>=R. The exact rational exponential checks at R show that in either case the sum of all three lower-power contributions is <M/4. Thus F(r) has sign (-1)^j at every phase node Phi(r)=j pi after r0.

## 4. Exact edge interval certificate

Put epsilon=1/N and for k=1,...,4 define
    F_k(v,epsilon)=sum_(n>=0) (-v^4)^n epsilon^((4-k)n)
                       prod_(a=0)^(n-1)(1+a epsilon)^k/(n!)^k.
These are analytic on |v epsilon|<1 and equal S_k((v/N)^(4/k)) at epsilon=1/N. The torus representation follows by expanding the k factors (1-s w_i)^(-1/epsilon), product w_i=-1, s=(v epsilon)^(4/k); torus integration keeps equal indices. Choice of branch cancels in the resulting series and the removable limit at epsilon=0 is analytic.

At v=R, Y_l=4^(-l) partial_v^l F_4. Write M_inf(v)=c4 v^(-3/2) exp(2 sqrt(2)v). The dominant U^0_+/M_inf(R) equals exp(i phi_inf) exp(delta(epsilon)), with phi_inf=2 sqrt(2) R-3pi/8 and
    [epsilon^j]delta=4(R omega)^(j+1)/(j+1)-3(R omega)^j/j, j>=1.
The conjugate mode uses conjugate coefficient series. Form the four normalized initial mismatch functions D_l=(Y_l-(VU^0)_l)/M_inf, and the 28 normalized alternating edge functions
    H_j=(-1)^j [F_4-6F_3+11F_2-6F_1](v_j,epsilon)/M_inf(v_j)
with 100 v_j the integer list POINTS in the checker (strictly increasing, last v_28=R).

We prove a common Cauchy bound 10^16 on |epsilon|=1/128. For the 4-torus, Re(sum w_i)<=2 sqrt(2): write w_1 w_2=exp(2iu), w_3 w_4=-exp(-2iu); the real parts of the two sums are at most 2|cos u| and 2|sin u|. The complex epsilon logarithm perturbation is at most 4 v^2 |epsilon|/[2(1-v|epsilon|)]<=64/3<22 for v<=32. Since c4>1/64 and v^(3/2)<=1024, |F_4|/M_inf<=65536 exp(22). For the first three scaled derivatives, the logarithmic derivatives of the integrand in v have absolute bounds 16/3, 1/18, 1/864 respectively, since |epsilon|=1/128 and v|epsilon|<=1/4. Expanding the ordinary derivatives (l=1,2,3) and dividing by 4^l gives additional factors <3. For the lower powers, |s|=(v|epsilon|)^(4/k) and k|s|/[|epsilon|(1-|s|)]<=12v/5<2 sqrt(2)v: for k=3 use (1/4)^(1/3)<2/3 and (1/4)^(4/3)<1/6; k<=2 are smaller. Thus each normalized F_k for k<4 is at most 65536. The log correction for the target satisfies |delta|<=4R(R/128)/[2(1-R/128)]+3(R/128)/(1-R/128)<23. Each V row component has modulus <4 from the displayed Leibniz formula, |mu|<=4/3, tau=1/126, and |a_j|<=product_(i=1)^3(1+i/(4*128))<11/10. The two target terms thus contribute <=8 exp(23). The common bound follows from the verifier's exact inequality 3*65536 exp(22)+8 exp(23)+23*65536<10^16.

For 0<=epsilon<=1/2048, the ratio to the Cauchy radius is <=1/16. Thus the degree-24 Taylor tail is bounded by 10^16*(1/16)^25/(1-1/16)<10^(-8). For the degree-24 coefficients, the checker truncates the n-sum at 300 and uses the exact absolute bound
    2 v^(4*301-l) 301^l/(301!)^4 * (2*301^2)^j/j!
on each omitted coefficient of the scaled lth derivative. Indeed [epsilon^j]prod_(a=0)^(n-1)(1+a epsilon)^4 <=(2n^2)^j/j!, and the scaled derivative factor is <=n^l/v^l. The successive ratio of the bounding terms for n>=301 is <=(v/(n+1))^4 ((n+1)/n)^(2j+l)<1/2 and decreases. The k<4 coefficients are finite sums. The target coefficients use the exponential derivative recurrence and exact truncated complex interval multiplication. Pi is enclosed by Machin's alternating series, square roots by integer square root, exponentials and trig by Taylor bounds. Outward dyadic arithmetic at 512 bits encloses every computation. The polynomial is converted to the Bernstein basis in x=2048 epsilon on [0,1]; its range lies between the extreme Bernstein coefficients. All 32 inequalities pass on the whole interval without subdivision: every H_j is strictly positive, and each |D_l|<9/400 after adding the analytic tail.

Finally M(r0)/M_inf(R)>9/10: the real first coefficient of delta is -3R/sqrt(2), since omega^2=i, and the absolute remainder is at most (4R/3+3/2)(R epsilon)^2/(1-R epsilon). Thus Re delta> -3/50, by the exact constant check, and exp(-3/50)>9/10. It follows that the actual mismatch is <M/40, as needed in Section 2.

## 5. Seam and complete root count

At r0, beta(r0)=atan[(r0/sqrt(2))/(1-r0/sqrt(2))]. Using atan x<=x,
    Phi(r0)<=2 sqrt(2) R/(1-sqrt(2)R/(2*2048))-3pi/8<29pi
by the exact verifier. The final edge sign is positive (j=28). At r=1, beta=3pi/8 and Phi(1)=3t pi/2. For even t>=2048 the strictly increasing phase gives nodes j=29,...,3t/2 strictly after r0, ending at 1, with signs (-1)^j. The 27 intervals between consecutive edge points and the 3t/2-28 intervals from r0 to the successive bulk nodes supply exactly 3t/2-1 distinct roots in (-1,0). Reciprocity supplies the same number in (-infinity,-1); zero is simple and the degree is 3t-1. This accounts for every root, proving the theorem.

## 6. Reproduction, scope and remaining task

[Exact Python certificate](../sims/shifted_d4_cutoff23.py), blob 9b7cf70821310257298c54d2bbbf0bbd696ab819. Local PASS: transport, phase, Cauchy and lower-power constants, four initial derivative mismatch conditions, 28 edge sign conditions, each on one Bernstein cell covering all x in [0,1]. No floating point used for the evidence. The sign grid was located by exploratory high-precision numerics, then verified with exact arithmetic. The proof is not a Lean formalization of complex analysis.

This argument alone leaves 4<=t<=2046, but A15's stronger theorem already completely covers the d=4 line. A15 uses moving rational edge nodes to track the phase, reducing the cutoff to 256 and certifying the finite residual. The independent fixed-node argument here provides a simpler corroborating certificate for large t. For other fixed d, use the same residual factorization before bounding, and a torus maximum to normalize Cauchy bounds instead of the earlier enormous absolute bounds.

## Appendix. Independent A23 acceptance of A28's three-edge theorem

Frozen A28 manuscript 27565ca2ef53c95c260a88ce58e777a42d2d8317, blob ddf660d25170aa15d0bdcae7a190411cfadaf41b; exact certificate commit 45be85d5c830f79d9ba40adb4d449f10e839ba9d, Python blob fcf9da17221a4876a672ce75c6295aca7949d1b5, finite GMP checker blob a957f32ecb75995f9e2712084f9f89fc75915717. [Matched run 49441890944](https://github.com/FlareZ123/sniper/actions/runs/49441890944) all four jobs successful (exact-certificate 152193152421; Sturm 4–20,22–40,42–62: 152193152853,152193152619,152193152736).

**ACCEPT the d=3 continuous cutoff and the even finite exception classification.** Independently checked: reflection and degree; exact residual by differentiating a=D log W; the scaled derivative Vandermonde determinant and final-column formula; norm bound and contractive normalized propagation; torus Gaussian bound from 3/2-Re(sum w_i)=2(cos u-cos q/2)^2+sin^2 q/2, Cauchy coefficient error, actual M_N/M_inf lower envelope, interval arithmetic, Taylor and Bernstein conversion; all positive constants and continuous seam. The exponent gap log(1+r)-0.5log(1-r+r^2)>=2r/3 follows from concavity (second derivative 3(2r^3-3r^2-1)/[2(1+r)^2(1-r+r^2)^2]<0) and log 2>2/3. The lower powers and root count then hold as stated. The signed pseudo-remainder Sturm sequence in C++ multiplies by a positive leading-coefficient magnitude, removes positive contents, and counts by signed variations; the exact finite CI covers all 30 cases.

In particular the first strip logs report t=4 reduced degree 3, 1 negative reciprocal root parameter, gcd degree 0, endpoint nonzero; t=6 degree 5, 3 such parameters, gcd degree 0, endpoint nonzero. An independent direct coefficient calculation (no padded reflection assumed) gives primitive reduced polynomials 2x^3+65x^2+276x+327 and 5x^5+373x^4+5550x^3+32423x^2+79660x+68868. Exact Sturm counts on the whole real line are respectively 1 and 3 (all <-2), so both exceptional h have exactly four nonreal roots. All other even t>=4,d=3 have simple nonpositive roots. This is a first independent analytic acceptance of the A28 sharp cutoff; no unsupported assertion of a second independent review or novel original count. The overlapping d=4 proof above awaits independent review; A15's stronger full-line proof has been independently audited below.

## Appendix II. Independent ACCEPT of A15's complete four-edge classification

Frozen manuscript blob cefc0a14412d34ffc4a919a9fd65df9599cda49c; exact CI commit 4b3ae8081df92e64994d1beb9bc5b38470ba98e7, interval checker 57e86c9b1c45d94411f0a628394d251398a70124, finite checker e5b90b486a934fa0f53492c3d71be7bac769da32; matched [run 49444360444](https://github.com/FlareZ123/sniper/actions/runs/49444360444), job 152201550472 SUCCESS.

**ACCEPT the mathematical classification for every even t>=4,d=4**, with no exceptional nonreal roots. Independent reconstruction of the fourth-order transport gives exactly the residual in A15 and the bound 6/(Nr^2); the moving start with Nr>30, N>=256 ensures the stated Gronwall error. For lower powers, u=r^(1/3) gives u+u^3-u^5=1+(1-u)(u^3+u^4-1)<=17/16: for u<=4/5 the extra term is nonpositive, and otherwise z=1-u<=1/5 gives the bound z(1-26z/5)<=5/104. This yields exponent gap >.7r and, after the small-s transport comparison, >.65r. The prefactor bound <90 follows from D4>=1/sqrt(2), pi<22/7. Thus the <.01M lower-power term and <1.38M transport error leave a strict alternating sign margin. The 30 moving nodes are increasing because r=V/(N-.75+.7071V). The derivative Taylor coefficients are correctly taken before substituting the moving node, as the checker multiplies each term by the falling factorial and (4v)^(-l). On |x|=2, |v|<42 and |epsilon v|<1/3; the complex torus bound, Cauchy tail after degree 176 and omitted-term bound after n=230 are sufficient. Reviewed the exact dyadic interval recurrences, conjugate-coefficient exponential, outward rounding, Bernstein test and moving phase seam: the first bulk node is 31 and the last is 3t/2, so the count with 30 edge nodes is exactly 3t/2. For t<256, the C++ integer Horner evaluation floors at each multiply with |z|<=1, cumulative absolute error less than h.size() units, checks strict increasing rational radii and alternating signs, and forces endpoint r=1. The 126 cases and 24,381 certified signs exhaust the finite range. No need to rerun already-successful exact CI. This is one independent mathematical ACCEPT, not two reviews or full analytic Lean formalization; priority remains HOLD and no original count changes.
