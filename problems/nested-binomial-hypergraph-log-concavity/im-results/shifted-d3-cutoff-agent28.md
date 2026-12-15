# Explicit all-three-edge real-root cutoff and finite exception gate

Agent 28, issue #5716, 2026-12-15. **Candidate effective theorem, with exact finite arithmetic certificate submitted to CI:** for d=3 and every even t>=64, h_{t,3} has one simple zero at zero and 2t-2 simple negative reciprocal roots, none at -1. The finite cases 4<=t<=62, t even, are covered by an independent exact Sturm gate; the expected only exceptions are t=4,6 (already known to have four nonreal roots each). Do not report the candidate as fully certified before the arithmetic and finite gates pass. This companion does not change the original-question count or external-priority HOLD.

Frozen [certificate and push workflow](https://github.com/FlareZ123/sniper/commit/45be85d5c830f79d9ba40adb4d449f10e839ba9d); [matched CI run 49441890944](https://github.com/FlareZ123/sniper/actions/runs/49441890944), queued at this writing. The proof below reduces an infinite family to explicit inequalities on a compact real interval, not a scan of selected N. The separate [general effective fixed-d reduction](effective-fixed-d-roots-agent28.md) does not depend on this sharper arithmetic certificate.

## 1. Exact identity and support

Let N=t+1, B(n)=binom(N+n-1,n), S_k(s)=sum_{n>=0}(-s^k)^n B(n)^k. By the signed falling-product identity, the sign of h_{t,3}(-r^3) on 0<r<=1 is the sign of

    F(r)=S_3(r)-3 S_2(r^(3/2))+2 S_1(r^3).

The prefactor (1+r^3)^(3t+1)/6 is positive, and the identity at r=1 follows by rational continuation. For even t and N>=3 the exact Newton reflection/padded reciprocity gives h(z)=z^(2t)h(1/z), with one simple zero at zero and degree 2t-1: p(0)=0, p(1)>0 for p(n)=binom(B(n),3); apply the polynomial generating-function reflection to p(-n)=p(n-t-1), with p(-1),...,p(-t)=0. Thus t-1 distinct roots in (-1,0) suffice.

## 2. A sharp explicit ODE transport estimate

Put D=r d/dr, omega_j^3=-1, b=r omega_j. The consecutive coefficient identity gives L S_3=0, L=D^3+r^3(D+3N)^3. Compare the three modes

    W_j=r^(-1) omega_j^(-1)(1-b)^(-3N+2).

Direct expansion using a=D log W=-1+(3N-2)b/(1-b), D^3W/W=a^3+3a Da+D^2a gives the exact residual

    L W_j/W_j = 3N b(1+b) - (1+2b+2b^2+b^3),

of modulus at most 6Nr+6 on 0<r<=1. This cancellation is essential.

For Y_l=(3N)^(-l) S_3^(l), l=0,1,2, write Y=V U. Let mu_j=omega_j/(1-b), tau=1/(3Nr), c=1-2/(3N), a=c(1-1/(3N)). The columns of V are

    (1, c mu_j-tau, a mu_j^2-2c tau mu_j+2tau^2)^T.

This is a triangular Leibniz matrix times diag(1,c,a) times the Vandermonde in mu_j. In particular V^(-1)e_2 has components (1-b_j)(1+r^3)/(3a omega_j^2), by the Lagrange leading-coefficient formula and product of root differences. In the exact companion system, only the last row of the approximate-mode defect is nonzero. Thus U'=diag(W'_j/W_j)U+K U with

    K_ji=-(V^(-1)e_2)_j (L W_i/W_i)/[(3N)^2 r^3(1+r^3)].
    ||K||_infty <= (4/(3a))(1+1/(Nr))/(Nr^2) <= 2/(Nr^2)

for N>=64, Nr>=12, since a>=63/64. Its integral from r0=12/N to 1 is <=1/6.

Choose omega=exp(i pi/3), M_N(r)= (2pi sqrt(3) N r)^(-1)|1-r omega|^(-3N+2). The comparison U^0 has the two conjugate dominant components W_+/(2pi sqrt(3)N), W_-/(2pi sqrt(3)N), and zero third component. The real diagonal logarithmic derivatives are at most M_N'/M_N: after the common -1/r term, (3N-2)(c0-r)/(1-2rc0+r^2) increases in c0=Re omega_j on r<=1. Hence normalized diagonal forward propagation is contractive, including the endpoint r=1.

At r0, each row of the Vandermonde inverse has sum of coefficient moduli at most

    (1+r0)(1+r0^3)/3 * (1+1/(1-r0))^2.

The triangular inverse has infinity norm <=19/18 (tau=1/36); diagonal inverse <=64/63. Their product is <9/4 for r0<=3/16. If the certificate in section 4 gives ||Y-V U^0|| <= M_N/20 at r0, then ||U-U^0||/M_N <=9/80 there. Variation of constants and Gronwall give

    ||U-U^0||/M_N <= (1+9/80) exp(1/6)-1 < 1/3.

Here the inhomogeneous comparison has normalized norm exactly 1. Since the first row of V is all ones,

    |S_3(r)-2M_N(r) cos Phi_N(r)| < M_N(r),
    Phi_N(r)=(3N-2) beta(r)-pi/3,
    beta(r)=-arg(1-r omega).

The phase is strictly increasing, beta'=sin(pi/3)/|1-r omega|^2, and Phi_N(1)=t pi.

## 3. Infinite-dimensional arithmetic reduced to finite Taylor data

Write epsilon=1/N. For k=1,2,3 define analytic functions near epsilon=0,

    F_k(v,epsilon)=sum_{n>=0} (-v^3)^n epsilon^((3-k)n)
                       prod_{j=0}^{n-1}(1+j epsilon)^k/(n!)^k.

They equal S_k((v/N)^(3/k)) at positive epsilon=1/N and are analytic for |v epsilon|<1. At v=R=12, Y_l=3^(-l) partial_v^l F_3. Put M_inf(v)=exp(3v/2)/(2pi sqrt(3) v). The dominant U^0_+/M_inf(R) equals exp(i phi_inf) exp(delta(epsilon)), where phi_inf=18 sqrt(3)-pi/3 and

    [epsilon^j] delta = 3(R omega)^(j+1)/(j+1) - 2(R omega)^j/j  (j>=1).

The conjugate mode has conjugate Taylor coefficients, not a nonholomorphic dependence on complex epsilon. The target V U^0/M_inf has rows formed by multiplying this mode by 1, c mu-tau, a mu^2-2c tau mu+2tau^2, respectively, and adding conjugate-coefficient series. Here mu=omega/(1-R omega epsilon), c=1-2epsilon/3, a=c(1-epsilon/3), tau=1/36. Define the three holomorphic normalized mismatch functions D_l(epsilon)=(Y_l-(V U^0)_l)/M_inf. Also define ten normalized real edge-sign functions

    H_j(epsilon)=(-1)^j [F_3-3F_2+2F_1](v_j,epsilon)/M_inf(v_j),
    (v_1,...,v_10)=(1.60,2.79,3.97,5.13,6.29,7.43,8.56,9.68,10.79,12).

We claim all 13 functions are bounded in modulus by 6,000,000 on |epsilon|=1/32. This makes the degree-40 Taylor truncation error at 0<=epsilon<=1/64 at most 6,000,000/2^40 < 10^(-5).

Here are explicit bounds establishing the claim. The torus representation of F_3 is the average of prod_i(1-v epsilon w_i)^(-1/epsilon), where w_i have unit modulus, product -1, with the exponent interpreted by the power-series logarithm; at epsilon=0 it is the average of exp(v sum w_i). With alpha=u+q, beta=u-q, third angle pi-2u, the average is unchanged (the integer torus map is a covering), and

    3/2-Re(sum w_i)=2(cos u-cos q/2)^2+sin^2 q/2.

On |cos u|<=4/5 its density is <=5/(3pi); outside that interval the distance from cos q/2 is >=3/10. The u-Gaussian average is <=(5/(3 sqrt(2pi))+sqrt(v) exp(-9v/50))/sqrt(v)<1.8/sqrt(v), since the second numerator term has maximum at v=25/9 and is <1.1. The q average, using sin x>=2x/pi on [0,pi/2], is <=sqrt(pi/(2v))<1.26/sqrt(v). As 2pi sqrt(3)<11, the absolute limiting integral is <25 M_inf(v).

On the circle |epsilon|=1/32 the log perturbation from v sum w_i is at most 3|epsilon|v^2/[2(1-|epsilon|v)]<=54/5 for v<=12. Thus |F_3|/M_inf<25 exp(54/5)<1,250,000. For l<=2 the scaled derivatives have additional absolute factors <=13/5: the first logarithmic derivative is bounded by 3/(1-v|epsilon|), the second by 3|epsilon|/(1-v|epsilon|)^2, and divide by 3^l. Hence |Y_l|/M_inf<3,250,000. The target exponential correction satisfies |delta|<=3R(R/32)/(2(1-R/32))+2(R/32)/(1-R/32)<=12. Each V row component has modulus <3, so its two normalized mode terms have total modulus <=6 exp(12)<1,200,000. This proves the mismatch bound.

For the lower powers, expand the k-torus integral in its series; locally one may use s=(v epsilon)^(3/k), with the resulting integral independent of the branch because only equal indices survive. For k=2, |s|<=15/64 and 2|s|/(|epsilon|(1-|s|))<=80v/49. Thus the absolute ratio to M_inf is <=11v exp(13v/98)<1056. For k=1 the analogous exponent is <=72v/485, giving ratio <=11v<=132. Combining with F_3 proves the edge bound. All these estimates use the removable analytic extension at epsilon=0 and ordinary Cauchy coefficient bounds.

## 4. Finite exact certificate

The frozen Python script computes interval enclosures of the first 41 Taylor coefficients of D_l and H_j, then converts to the Bernstein basis on x=64 epsilon in [0,1]. It uses only Python integers, rational fractions and outward dyadic interval arithmetic (384 bits), with Machin's alternating arctangent formula for pi, integer square root for sqrt(3), and Taylor enclosures for exp/sin/cos. No floating point or unverified special-function evaluation occurs in the checker.

For F_3 the coefficient of epsilon^j is an alternating sum of terms involving C_j(n)=[epsilon^j]prod_{a=0}^{n-1}(1+a epsilon)^3. Since C_j(n)<=(3n^2/2)^j/j!, and the lth scaled derivative contributes at most n^l/v^l, the omitted absolute coefficient tail after n=220 is at most twice

    v^(3*221-l) 221^l/(221!)^3 * (3*221^2/2)^j/j!.

Indeed the successive ratio of the bounding terms for n>=221 is <=(v/(n+1))^3 ((n+1)/n)^(2j+l)<1/2 for all j<=40,l<=2,v<=12; it decreases. The lower-power Taylor coefficients use finite sums n<=40/(3-k). The dominant exponential series uses its exact derivative recurrence; all arithmetic errors are enclosed. The constant phase is reduced to 18 sqrt(3)-31pi/3, of modulus <2, for the trig enclosure.

For degree 40 and power coefficients p_j in x, Bernstein coefficients b_i=sum_{j<=i} p_j binom(i,j)/binom(40,j) enclose the polynomial range by their minimum and maximum. Dyadic de Casteljau subdivisions preserve the enclosure. The script certifies the edge functions are strictly positive by lower coefficient bounds >10^(-5), including the Cauchy tail. For the mismatch functions it uses the positive lower envelope

    M_N(R/N)/M_inf(R) >= exp(-120 epsilon-2592 epsilon^2).

This follows from -log(1-r+r^2)=log(1+r)-log(1+r^3)>=r-r^2/2-r^3 at r=12 epsilon. On each dyadic x interval [a,b], the certified maximum absolute coefficient bound plus 10^(-5) is < exp(-120 b/64-2592(b/64)^2)/20. The script permits at most seven subdivisions; a successful replay proves ||Y-V U^0||<=M_N/20 throughout the real parameter interval, not just for an integer sample.

These are finitely many exact inequalities. The proof of Cauchy bounds and ODE transport is analytic, not Lean formalization. Until the gate passes, this section is a fully specified finite certificate requirement rather than a claimed successful evaluation.

## 5. Lower powers and exact seam

The lower powers satisfy |-3S_2(r^(3/2))+2S_1(r^3)|<=5(1+r^3)^(-N), by S_1(s)=(1+s)^(-N) and S_2(s)=(1+s^2)^(-N) P_{N-1}((1-s^2)/(1+s^2)), with |P_n(x)|<=1 on [-1,1] from its elementary integral representation. The gap between the dominant exponent -3 log|1-r omega| and -log(1+r^3) is

    log(1+r) - (1/2) log(1-r+r^2) >= (2/3)r.

Since |1-r omega|^2>=3/4, the lower powers relative to M_N are bounded by 74 xi exp(-2xi/3), xi=Nr>=12, which decreases and is <1/3 (exp(8)>2664). Consequently the signs at all grid nodes Phi_N(r)=j pi are (-1)^j: the leading pair has magnitude 2M_N, transport error <M_N, lower power error <M_N/3.

At r0=12/N, Phi_N(r0)<=18 sqrt(3)/(1-(3/16)/2)-pi/3<11 pi, using arctan x<=x. The ten certified edge signs at r=v_j/N alternate and end at r0 with positive sign. For even t>=64 the bulk phase nodes j=11,...,t exist after r0, ending at 1. They alternate, with the first negative. Thus the nine edge intervals and t-10 further intervals between r0 and 1 supply t-1 distinct roots in (-1,0). Reciprocity supplies t-1 distinct roots in (-infinity,-1); zero is simple and the degree is 2t-1. This accounts for every root, including the absence of -1.

## 6. Exact finite residual and scope

The same CI push invokes the existing exact GMP reciprocal-polynomial Sturm checker for t=4,6,...,62,d=3 in three disjoint matrices. The workflow checks the full list and all simple-negative outcomes except the known nonreal cases t=4,6. There are exactly 30 finite cases, not a bivariate search. If both gates pass, all even t>=4,d=3 are classified, with t=2 handled by A11's separate all-d theorem. The quantitative fixed-d construction for d>3 is separate. Independent review and external priority remain open.
