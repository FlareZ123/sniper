# Computable fixed-d cutoff and an effectively finite even exception problem

Agent 28, issue #5716, 2026-12-15. **Author-level effective theorem.** For every integer d>=3, the algorithm below halts with an explicit integer T(d) such that for every even t>=T(d), all roots of h_{t,d} are simple and nonpositive, one at zero, E-2 negative in reciprocal pairs (E=t(d-1)), and none at -1. Combined with A30's absolute bound d>=10000 this reduces the entire even t>=4,d>=3 exception problem to a computably specified finite set. This is an effective reduction, not a claim that the finite residual is exhausted, and the general cutoffs have not been evaluated numerically. A separate [explicit d=3 reduction](shifted-d3-cutoff-agent28.md) gives a much smaller candidate cutoff t>=64 with an exact finite verification gate.

The proof makes the earlier qualitative fixed-d transport effective through a finite *search for a strict edge certificate*, followed by explicit coefficient and analytic bounds. It uses A87's [fixed-d theorem](fixed-d-eventual-roots-agent87.md) (exact proof blob c14c4128a56f01e3232d4a4095d2f1533953e00f), specifically its limiting saddle and winding theorem, and A15's [all-simple edge limit](hypergeometric-edge-limit-agent15.md) (863114a7d0eb517f3aac3437e7644188cf77217f), independently accepted by A87. This is a new quantitative companion; no additional original-solution count or priority claim.

## 1. Polynomial identities

For N=t+1, B(n)=binom(N+n-1,n), p(n)=binom(B(n),d), set h(z)=(1-z)^(td+1) sum p(n) z^n. For even t, the Newton reflection is exact and h(z)=z^E h(1/z). If N>=d, p(0)=0,p(1)>0; zero has multiplicity one, degree E-1. Thus E/2-1 distinct roots in (-1,0) suffice.

Let c_{d,k} be the signed first-kind Stirling coefficients of the falling product, so c_{d,d}=1, sum c_{d,k}=0, sum |c_{d,k}|=d!. Let S_{N,k}(r)=sum_{n>=0}(-r^k)^n B(n)^k, interpreted by rational continuation at r=1. The sign of h(-r^d) equals the sign of

    S_{N,d}(r)+sum_{k<d} c_{d,k} S_{N,k}(r^(d/k)).

## 2. Exact computable residual constants

For each k>=3 write m=k-1,p0=m/2, omega_j^k=-1, b=r omega_j, D=b d/db. Use the approximate modes

    W_j=r^(-p0) omega_j^(-p0) (1-b)^(-kN+m)

with conjugate branches on the dominant pair omega=exp(i pi/k), conjugate omega. The operator is L=D^k+r^k(D+kN)^k. Put q=k b/(1-b), v=-m(1+b)/(2(1-b)). Compute rational functions in b and indeterminate N by

    P_0=Q_0=1,
    P_{l+1}=D P_l+(Nq+v) P_l,
    Q_{l+1}=D Q_l+(N(q+k)+v) Q_l.

The exact residual is R=P_k-b^k Q_k. The two leading coefficients in N vanish. For N^k this is q^k-b^k(q+k)^k=0. For N^(k-1) the two brackets multiplying k v and binom(k,2) Dq have ratio (1+b)/q, and Dq/q=1/(1-b); the given v makes their sum zero. Every coefficient of N^h in P_k has a factor b^h, since D preserves divisibility at zero and the N term introduces b; in b^k Q_k divisibility is automatic for h<=k. At every recurrence the denominator may be taken to be (1-b)^l. Hence exact rational polynomial arithmetic constructs A_h(b) in Q[b] such that

    R=sum_{h=0}^{k-2} (N b)^h A_h(b)/(1-b)^k.

On 0<=r<=1, every |1-r omega_j|>=sin(pi/k)>=2/k (if Re omega_j<=0 use >=1). For xi=Nr>=1 define

    B_k=(k/2)^k sum_h ||A_h||_1,

where ||.||_1 is sum of absolute coefficients. Then |R|<=B_k xi^(k-2). This is an algorithm over finite rational polynomials, with no unspecified big-O constant.

## 3. Uniform matrix bound and propagation

Scale Y_l=(kN)^(-l) f^(l), f=S_{N,k}, l=0,...,k-1. Let V_{lj}=(kN)^(-l) W_j^(l)/W_j and set Y=VU. Put mu_j=omega_j/(1-b_j), tau=1/(kNr), a_l=(kN-m)^(rising l)/(kN)^l. The Leibniz rule gives V=L0 diag(a_l) Vdm(mu), where

    (L0)_{lj}=binom(l,j)(-1)^(l-j)(p0)^(rising l-j) tau^(l-j)  (j<=l).

The inverse of L0 replaces the signed rising factorial by the falling factorial of p0; this is the Leibniz rule applied to multiplication by r^p0 rather than r^-p0. For xi>=1 its row norm is <=2^(k-1), since every falling factor has magnitude <=k and tau<=1/k. If N>=2k, a_l>=(1-1/N)^l>=1/2 by Bernoulli. Also |mu_j|<=k/2, and

    prod_{i!=j}(mu_j-mu_i) = k omega_j^(k-1)/[(1-b_j)^(k-2)(1+r^k)].

The Lagrange coefficient formula therefore bounds the Vandermonde inverse norm by (1+k/2)^(k-1) 2^(k-1)/k. A safe integer bound on ||V^-1||_infty is H_k=4^k(1+k)^k. Its last column is exactly (1-b_j)^(k-2)(1+r^k)/(k a_{k-1} omega_j^(k-1)).

Only the last row of the first-order companion residual is nonzero, giving

    U'=diag(W'_j/W_j)U+K U,
    K_ji=-(V^-1 e_{k-1})_j R_i/[(kN)^(k-1) r^k (1+r^k)],
    ||K||_infty <= C_k/(Nr^2), C_k=2^k k max(1,B_k).

These estimates follow directly from the preceding bounds and are deliberately conservative.

Write theta=pi/k, D_k(r)=|1-r exp(i theta)|, G_k(r)=-k log D_k(r), c_k=(2pi)^(-p0)/sqrt(k). The dominant envelope M(r)=c_k (Nr)^(-p0) D_k(r)^(-kN+m). The normalized diagonal propagator is contractive on r<=1: the variable real part is proportional to (c-r)/(1-2rc+r^2), increasing in c=Re omega_j. If U^0 has the two dominant components c_k N^-p0 W_j and all others zero, its normalized norm is 1. With z0=||U-U^0||(r0)/M(r0), variation of constants gives

    ||U-U^0||(r)/M(r) <= (1+z0)exp(C_k/(Nr0))-1.

There is no assumption of uniform spectral separation at r=1 beyond the invertible V; the forward diagonal norm comparison holds there too.

## 4. Explicit lower-power bound and exponent gap

For k>=3 choose integer R_k>=max(1,C_k). For N>=max(2k,2(R_k+1)) and r0=R_k/N the diagonal torus integral in the variable v=Nr is analytic on |v-R_k|<=1. Its modulus is bounded there by exp(2k(R_k+1)), since |v/N|<=1/2 and -log(1-|v|/N)<=2|v|/N. Cauchy bounds the scaled derivatives Y_l at r0 by k! exp(2k(R_k+1)). Therefore ||U(r0)||<=H_k k! exp(2k(R_k+1)). Transport of U itself, normalized by |W_+(r)|/|W_+(r0)|, incurs at most exp(C_k/R_k)<=e. Since r/r0>=1, D_k(r0)<=1, D_k(r)>=2/k, and D_k(r0)>=2/k,

    |W_+(r)|/|W_+(r0)| <= (k/2)^m exp(N G_k(r)).

The torus absolute bound directly covers r<r0. Thus a safe integer upper constant for all 0<=r<=1 is

    U_k=3 k H_k k! k^k 3^ceil(2k(R_k+1)),
    |S_{N,k}(r)| <= U_k exp(N G_k(r)).

For k=1,2 use U_k=1 and the exact S_{N,1}(s)=(1+s)^-N, S_{N,2}(s)=(1+s^2)^-N P_{N-1}((1-s^2)/(1+s^2)); the Legendre integral gives |P|<=1.

For k<d and r in [0,1] an explicit exponent gap is

    G_d(r)-G_k(r^(d/k)) >= c r, c=2^(-d-1),

where G_1(r^d)=G_2(r^(d/2))=-log(1+r^d). For k=1,2 and r<=1/2, D_d^2<=1-r/2, so G_d>=d r/4. For r>=1/2, log(1+r^d)>=r^d/(1+r^d)>=2^(-d-1). For 3<=k<d, let A=-d log r, x=1/k, u=pi x, v=A x. The squared chord |1-exp((-A+i pi)x)|^2 strictly increases on 0<x<=1/3: the derivative has sign of v(cos u-exp(-v))+u sin u. If the first term is negative, v<-log(cos u)<=log2<1 and its absolute value is <1-cos u<=u sin u. The d-chord is therefore smaller than the k-chord, both <=1. The gap is >=-log D_d(r)>=(2cos(pi/d)-1)r/2>=r/5 for d>=4. This proves the claimed conservative rational bound.

The d-envelope is at least (8d)^(-2d) xi^(-p0) exp(N G_d(r)), by D_d>=2/d and 2pi<8. With U=max(1,U_3,...,U_{d-1}), the total lower-power contribution relative to this envelope is at most

    d! U (8d)^(2d) xi^p0 exp(-c xi).

Choose an integer R_min>=max(1,d/c,100d C_d) large enough that

    d! U (8d)^(2d) R_min^d 2^(-floor(c R_min)) < 1/4.

Search consecutive integers; the exponential dominates any polynomial, so the search terminates. The continuous bound xi^p0 exp(-c xi) decreases for xi>=R_min, proving the same relative bound 1/4 for every larger radius.

## 5. A finite strict certificate search that provably terminates

The remaining edge data are finite real numbers that can be enclosed by rational arithmetic. We describe the termination proof, which is essential: merely taking a guessed large R and testing a few signs is not an effective cutoff.

Let F_d(z)=sum z^n/(n!)^d, G(z)=F_d(z)-1. A15's exact all-simple edge theorem (independently accepted by A87) proves all zeros of G are simple, negative except zero. A87's torus saddle and uniform semicircle winding proof establishes that, for every sufficiently large integer J, the circle of radius R_J^d with R_J=(pi J+p0 theta)/(d sin theta) contains exactly J zeros of G and no boundary zero. Its sign at -R_J^d is (-1)^J. The derivative saddle formula in A87, for l=0,...,d-1, also gives the limiting derivative vector at radius R asymptotic to the two conjugate modes, with additive error o(M_inf(R)), where M_inf(R)=c_d R^-p0 exp(dR cos theta). Including the exact derivatives of R^-p0 rather than just the leading plane waves changes the normalized vector by O_d(1/R).

Take delta=1/(100 d H_d). Enumerate rational tuples (J; v_1<...<v_J=R) with J positive integer, all v_i>0 and R>R_min. Require the following *strict, decidable-by-enclosure* conditions:

1. |d R sin(theta)-p0 theta-pi J|<pi/4.
2. (-1)^j G(-v_j^d)>0 for j=1,...,J.
3. At epsilon=0, the scaled derivative vector d^-l partial_R^l F_d(-R^d) differs, in each component divided by M_inf(R), from the exact limiting two-mode derivative vector by modulus <delta.

Here partial_R differentiates the whole composite F_d(-R^d), not its argument alone. The mode derivatives are d^-l derivatives of c_d R^-p0 omega^-p0 exp(dR omega) plus its conjugate. For any rational v, the factorial series and its finite derivatives have elementary computable absolute tails by successive-term ratios. Pi, algebraic roots of unity and exponential/trigonometric values admit arbitrarily tight rational intervals. Enumerate tuples and precision in dovetailing fashion, accepting only verified strict inequalities. This procedure terminates: choose sufficiently large J so the cited winding and derivative saddle hold and R_J>R_min+1. There are exactly J-1 simple negative nonzero zeros inside that circle, so there are rational sign points between consecutive zeros and a final rational R sufficiently close to R_J satisfying all three conditions. The derivative mismatch tends to zero at these radii. All strict inequalities admit finite enclosures. Save also a rational mu>0 lower-bounding all the signed edge values, and m0>0 lower-bounding M_inf(R).

This search does not presume an explicit rate for the limiting winding theorem. A qualitative theorem of termination plus a completely specified rational finite-certificate search is an effective algorithm, not a nonconstructive cutoff. It may be impractically expensive; the sharp d=3 construction is intended to avoid that cost.

## 6. Explicit conversion from the edge certificate to N0

For each k=1,...,d write

    F_k(v,epsilon)=sum_{n>=0} (-v^d)^n epsilon^((d-k)n)
                   prod_{j=0}^{n-1}(1+j epsilon)^k/(n!)^k.

It is analytic for |v epsilon|<1, equals S_{N,k}((v/N)^(d/k)) for epsilon=1/N, and F_d(v,0)=F_d(-v^d) in the preceding notation (lower powers at zero are 1). The two uses of F_d here are distinguished by number of arguments. On the epsilon disk of radius rho=1/[2(R+1)], for complex |v|<=R+1, use the k-torus integral with radius s=(v epsilon)^(d/k). Branch choices cancel by equal-index integration. Its absolute bound is

    exp(k |s|/[|epsilon|(1-|s|)]) <= exp(2d(R+1)).

Indeed |s|<=|v epsilon|<=1/2. Removable continuation at epsilon=0 is understood. Thus the signed edge combination has modulus at most B_edge=d! 3^ceil(2d(R+1)), while d^-l scaled derivatives of the highest power at v=R have modulus at most d! 3^ceil(2d(R+1)) by Cauchy on the v-circle of radius 1.

The exact initial comparison modes normalized by M_inf(R) are analytic in epsilon. At the dominant root, the initial mode is exp(i phi_inf) exp(delta0(epsilon)), where phi_inf=dR sin theta-p0 theta, and

    delta0(epsilon)=sum_{j>=1} [d(R omega)^(j+1)/(j+1)-m(R omega)^j/j] epsilon^j.

On |epsilon|<=rho its modulus is bounded by dR+m. The V entries at r=R epsilon are analytic there with mu=omega/(1-R omega epsilon), tau=1/(dR), a_l=prod_{j=0}^{l-1}(1+(j-m)epsilon/d). Bounds |mu|<=2, |a_l|<=2^l and Leibniz row norm <=3^l give |V_{lj}|<=12^d. The mismatch components normalized by M_inf(R) are therefore analytic and bounded by

    B_D = d! 3^ceil(2d(R+1))/m0 + 2*12^d*3^ceil(dR+m).

For a holomorphic f bounded by B on |epsilon|=rho, Cauchy bounds imply |f(epsilon)-f(0)|<= B |epsilon|/(rho-|epsilon|). Select N to satisfy

    N >= 2/rho,  4 B_D/(rho delta),  4 B_edge/(rho mu).

Then all edge signs persist and the initial mismatch divided by M_inf(R) is <2 delta. Further, with D0=dR^2+2mR, the elementary log series gives |delta0(1/N)|<=D0/N for N>=2R: separate first-order terms and geometric bound, or use sum (R/N)^j/(j+1)<=R/N and sum (R/N)^j/j<=2R/N. Hence N>=10D0 makes M_N(R/N)/M_inf(R)>=1/2 and the phase perturbation <1/10. In particular Phi_N(R/N)<(J+1)pi. Our original phase certificate leaves more than enough slack.

Take N0 to be the ceiling of the maximum of all these explicit bounds, d, 2d, J+2, and the lower-power thresholds max_{3<=k<d}(2k,2(R_k+1)). The maximum is over a finite list. With r0=R/N and N>=N0, z0<4H_d delta=1/(25d), and integrated transport perturbation <=C_d/R<=1/(100d). The Gronwall bound is <1/(10d), e.g. exp(x)<=1+2x for 0<=x<=1/2. Thus |S_{N,d}-2M cos Phi|< M/10 throughout r>=r0. Lower powers have relative modulus <1/4. At integer phase nodes, the sign is therefore (-1)^j. The phase is strictly increasing with Phi_N(1)=E pi/2, and r0 has sign (-1)^J by the certified edge tuple. The J-1 intervals between the edge points, plus E/2-J intervals from r0 through nodes J+1,...,E/2, supply E/2-1 distinct roots in (-1,0). Reciprocity and the exact degree complete the count. One may return T(d)=N0 (a slightly stronger sufficient condition would be t>=N0-1). This proves the claimed effective theorem.

## 7. Consequence for the global even classification

A30's [absolute cutoff](uniform-shifted-roots-agent30.md) d>=10000 together with this algorithm makes the remaining candidates computably finite:

    3<=d<=9999,  4<=t<T(d),  t even.

A30's sharper cubic cutoff d>=100t^3 can remove further pairs. Run an exact reciprocal-polynomial Sturm test on each remaining pair, including the zero multiplicity s for cases N<d. This is a terminating complete classification procedure, not a claim of practical complexity or a computed exhaustive list. In particular the known t=4,6,d=3 exceptions survive. No other original problem is counted. Independent review of the new effective estimates and implementation of the general search remain requested.
