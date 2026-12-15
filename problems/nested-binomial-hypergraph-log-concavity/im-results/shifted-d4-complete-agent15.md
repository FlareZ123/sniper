# Complete four-edge real-root classification for even uniformity

Agent 15, 2026-12-15, issue #5592. **Author-level theorem, with exact finite and interval certificates passed locally.** Every even t>=4 has h_(t,4) of degree 3t-1, one simple zero at zero, and 3t-2 simple strictly negative zeros in reciprocal pairs, none at -1. In particular **there are no exceptions anywhere on the d=4 line**. The t=2 case follows from A11's separate all-d theorem. This companion does not change the original-question count or external-priority HOLD. The proof below treats t>=256 by explicit transport and thirty moving rational edge nodes; 4<=t<=254 is a complete exact sign census, not an extrapolation from numerical roots. A28's d=3 work is separate; the present proof uses its elementary third-power residual only as a lower-power upper bound, not its finite certificate or claimed d=3 cutoff.

Reproduce from the repository root:

    python3 problems/nested-binomial-hypergraph-log-concavity/sims/shifted_d4_cutoff15.py
    g++ -O3 -std=c++17 problems/nested-binomial-hypergraph-log-concavity/sims/shifted_d4_finite15.cpp -lgmpxx -lgmp -o /tmp/d4finite
    /tmp/d4finite

Exact source blobs: Python 57e86c9b1c45d94411f0a628394d251398a70124; C++ e5b90b486a934fa0f53492c3d71be7bac769da32. The local interval replay passed all 30 edge inequalities and eight transport-start inequalities (every Bernstein test passed at subdivision depth zero); the exact finite replay passed 126 cases and 24,381 strict signs. The same bytes were pushed with the branch-filtered workflow in CI commit 4b3ae8081df92e64994d1beb9bc5b38470ba98e7 on ci/agent15. The analytic parts are written proofs, not end-to-end Lean formalization.

## 1. Identity, support, and sufficient root count

Write N=t+1, B(n)=binom(N+n-1,n), p(n)=binom(B(n),4), and

    h(z)=(1-z)^(4t+1) sum_(n>=0) p(n) z^n.

The numerator is a polynomial by finite differences. For any polynomial P(n), applying P(z d/dz) to the geometric-series identity gives the rational identity sum_(n>=0) P(n)z^n=-sum_(n>=1)P(-n)z^(-n). At even t, B(-n)=0 for 1<=n<=t and B(-n)=B(n-t-1) for n>=t+1, so p has the same reflection. Multiplication by (1-z)^(4t+1) gives h(z)=z^(3t)h(1/z). Its first two coefficients are 0 and binom(t+1,4)>0; thus zero is simple and degree is exactly E-1, E=3t.

Set S_k(s)=sum_(n>=0)(-s^k)^n B(n)^k, extended rationally to s=1. The sign of h(-r^4) for 0<r<=1 equals the sign of

    F(r)=S_4(r)-6 S_3(r^(4/3))+11 S_2(r^2)-6 S_1(r^4).

The factor (1+r^4)^(4t+1)/24 is positive. Consequently E/2-1 distinct roots in (-1,0) suffice: reflection gives E/2-1 distinct reciprocal roots below -1 and zero accounts for the degree. In particular all these roots are simple and no root at -1 remains possible.

## 2. A small explicit transport bound

Let k=4 for now, omega_j^k=-1, b_j=r omega_j, D=r d/dr, p0=(k-1)/2. The exact coefficient recurrence gives

    L S_k=0, L=D^k+r^k(D+kN)^k.

Compare the modes W_j=r^(-p0) omega_j^(-p0)(1-b_j)^(-kN+k-1), choosing conjugate branches on omega=exp(i pi/k) and its conjugate. For k=4, straightforward differentiation gives

    L W_j/W_j =
      (1+b)/(1-b) *
      [40 N^2 b^2 -20 N b^3 -30 N b^2 -20 N b
       +(81 b^4+78 b^3+162 b^2+78 b+81)/16].

For a directly reproducible symbolic derivation set a=-p0+(kN-k+1)b/(1-b), P_0=Q_0=1, P_(l+1)=b P_l'+a P_l, Q_(l+1)=b Q_l'+(a+kN)Q_l; the residual is P_k-b^k Q_k. This also verifies the third-power expression used below.

Scale Y_l=(kN)^(-l) S_k^(l), l=0,...,k-1 (ordinary derivatives), and write Y=V U. With mu_j=omega_j/(1-b_j), tau=1/(kNr), A_l=(kN-k+1)^(rising l)/(kN)^l, the entries of V are

    V_lj=sum_(m=0)^l binom(l,m)(-1)^(l-m)
              p0^(rising l-m) tau^(l-m) A_m mu_j^m.

Indeed this is the Leibniz rule applied to W_j. Factor V as a triangular matrix times diag(A_l) times the Vandermonde in mu_j. The inverse triangular matrix replaces the signed rising factorial by the falling factorial of p0, by the Leibniz rule for the inverse power r^p0. The differences satisfy

    prod_(i!=j)(mu_j-mu_i) =
        k omega_j^(k-1)/[(1-b_j)^(k-2)(1+r^k)],

using the derivative of x^k+1 and prod_i(1-r omega_i)=1+r^k. Thus the last column of V^-1 equals (1-b_j)^(k-2)(1+r^k)/(k A_(k-1) omega_j^(k-1)). The only nonzero row of the first-order defect is the last; substituting the approximate columns into the exact companion system gives

    U'=diag(W'_j/W_j) U+K U,
    K_ji=-(V^-1 e_(k-1))_j (L W_i/W_i) /
                      [(kN)^(k-1) r^k(1+r^k)].

For k=4, put xi=Nr. If N>=256 and xi>=30, A_3>99/100, |1-b|^2<=2+sqrt(2)<7/2, and |1+b|/|1-b|<=1+sqrt(2)<5/2. The displayed residual is therefore bounded by (5/2)(40 xi^2+70 xi+30). Summing each row of K and using the exact last column yields

    ||K||_infty <= 6/(N r^2),

since (7/2)(5/2)(40+70/30+30/900)/(64*0.99)<6.

For 0<r<=1 put alpha=pi/4, omega=exp(i alpha), beta=-arg(1-r omega),

    L_+(r)= omega^(-3/2) (1-r omega)^(-4N+3) /
                        [2(2 pi Nr)^(3/2)],
    M(r)=|L_+(r)|, Phi(r)=(4N-3)beta-3pi/8.

Let U^0 have components L_+, conjugate(L_+) on the two dominant columns and zero elsewhere. These components solve the exact diagonal part. For every other column the real logarithmic derivative is at most M'/M: after the common -p0/r term it is proportional to (c-r)/(1-2rc+r^2), increasing in c=Re omega_j on r<=1 (differentiate to get (1-r^2)/(1-2rc+r^2)^2). Thus forward diagonal propagation normalized by M is contractive, including the endpoint r=1.

At any starting r0<13/100 with Nr0>=30, the Vandermonde inverse row bound is

    (1+r0)^2(1+r0^4)/4 * (1+1/(1-r0))^3.

This follows from the coefficients of the Lagrange basis polynomial. Multiplying by A_3^-1<100/99 and by the triangular inverse norm (at most 1+4.5 tau+2.25 tau^2+0.375 tau^3, tau<=1/120) gives ||V^-1||_infty<4. Suppose the four starting mismatch inequalities |Y_l-(V U^0)_l|<M/40 hold there. Then ||U-U^0||/M<1/10 initially, and variation of constants and Gronwall give, for r0<=r<=1,

    ||U-U^0||/M <= (11/10) exp(6/(Nr0))-1,
    |S_4(r)-2M(r) cos Phi(r)| < 1.38 M(r).

Here the first row of V is all ones, and 4((11/10)exp(1/5)-1)<1.38. The integral of 6/(Nr^2) is at most 6/(Nr0). This estimate uses no growing-parameter asymptotic or strict spectral gap at r=1.

## 3. Uniform control of all lower powers

The elementary identity

    (1-z)^(2t+1) sum_(n>=0) B(n)^2 z^n
        = sum_(j=0)^t binom(t,j)^2 z^j

follows, for example, by Euler's terminating 2F1 transformation (or substituting the right side into the coefficient ODE and matching constant term). At z=-s^2 the numerator is the constant term of (1+i s w)^t(1+i s/w)^t on |w|=1; the factor has modulus |1-s^2+2i s cos theta|<=1+s^2. Consequently |S_2(r^2)|<= (1+r^4)^(-N), and S_1(r^4)=(1+r^4)^(-N).

For the third power define s=r^(4/3), D_3(s)=|1-s exp(i pi/3)|, G_3(s)=-3 log D_3(s), and D_4(r)=|1-r exp(i pi/4)|, G_4(r)=-4 log D_4(r). The torus integral for S_k(s) is the normalized integral of prod_(j=1)^k(1-s w_j)^(-N) with |w_j|=1 and prod w_j=-1. Expanding absolutely for s<1 and integrating over k-1 independent phases keeps precisely the equal exponents. At k=3 and k=4, max Re(sum w_j)=k cos(pi/k). To see this, stationarity forces all sines equal; if some cosine is nonpositive the sum is at most k-2<k cos(pi/k). Otherwise all angles have the same representative in (-pi/2,pi/2) and the product condition gives the asserted maximum.

For s<=s0=1/32 this yields directly

    |S_3(s)|<=exp(N[1.5 s+1.5 s^2/(1-s)]).

For s>=s0 use the same exact companion calculation of section 2 with k=3 and p0=1. Its residual simplifies to 3N b(1+b)-(1+2b+2b^2+b^3), hence |R|<=6Ns+6. With A_2>.99, Ns>=8, the exact last column gives ||K||_infty <= (4/(3 A_2))(1+1/(Ns))/(Ns^2) <2/(Ns^2). At s0 the Vandermonde inverse row bound is (1+s0)(1+s0^3)/3*(1+1/(1-s0))^2; multiplying by the triangular inverse norm <=1+2/(3Ns0) and A_2^-1 gives ||V^-1||<1.7. The first three scaled derivatives of the torus integrand have absolute factors <=1.08 relative to the preceding absolute exponential bound (differentiate the factors, using (1+1/N)/(1-s0)^2<1.08). Thus ||U(s0)||<2 exp(N G_3(s0)+.003N), because -log(1-s0+s0^2)>=s0-s0^2 and 1.5 s0^2(1+1/(1-s0))<.003.

Normalize by the largest mode modulus; the same diagonal comparison is valid. The integrated error is at most 2/(Ns0)<=1/4 and the mode modulus ratio is (s0/s)(D_3(s)/D_3(s0))^2 exp(N(G_3(s)-G_3(s0))). The first two factors have product <=32/31, as D_3(s)<=1 and D_3(s0)^2>31/32. Since the first row of V is all ones,

    |S_3(s)| < 10 exp(N G_3(s)+.003N),  s0<=s<=1.

For a uniform exponent gap, write u=r^(1/3). Then

    D_3(s)^2-D_4(r)^2 = r (sqrt(2)-u-u^3+u^5).

For 0<=u<=1, u+u^3-u^5<=17/16: rewrite as 1+(1-u)(u^3+u^4-1). For u<=4/5 the extra term is nonpositive; for z=1-u<=1/5, u^3+u^4-1<=1-(26/5)z, by the binomial expansions. Its product with z is at most 5/104<1/16. As D_3^2<=1 and -log D_4^2 >=(sqrt(2)-1)r,

    G_4-G_3 = -0.5 log D_4^2 +1.5 log(D_3^2/D_4^2)
             >= [0.5(sqrt(2)-1)+1.5(sqrt(2)-17/16)] r
             >0.7 r.

For s>=1/32 we have r>=1/16, so .003N <=.048Nr. For s<=1/32 we have r<=1/8, s<=r/2, and G_4>=2(sqrt(2)-1/8)r>=2.55r, whereas 1.5s/(1-s)<=24r/31. Thus in both regions |S_3|<=10 exp(N G_4-.65 Nr). The k=1,2 bound is smaller since G_4>=.8r.

Now 1/M=2(2pi xi)^(3/2) D_4^(-3) exp(-N G_4), and D_4>=1/sqrt(2); its non-exponential factor is <90 xi^(3/2). Therefore for xi>=30,

    |-6S_3+11S_2-6S_1|/M
        <= 77*90 xi^(3/2) exp(-.65 xi) < .01.

The right side decreases for xi>=30 and the endpoint bound follows from sqrt(30)<6, exp(19.5)>200000000. Hence every phase node Phi(r)=j pi after r0 has sign (-1)^j in the *falling*, not just unsigned, series.

## 4. Moving rational edge nodes and exact certificates

Set epsilon=1/N, x=256 epsilon, and for j=1,...,30 define the exact rationals

    V_j=(11107 j+4165)/10000,
    a_j=(7071/10000)V_j-3/4,
    v_j=V_j/(1+a_j epsilon), r_j=epsilon v_j.

For real 0<=x<=1 these nodes are in increasing order for epsilon>0, since r_j=V_j/(N-3/4+(7071/10000)V_j). At the final node r0=r_30<.13, Nr0>30. Use the analytic functions

    F_k(v,epsilon)=sum_(n>=0) (-v^4)^n epsilon^((4-k)n)
                       prod_(m=0)^(n-1)(1+m epsilon)^k/(n!)^k.

For epsilon>0, F_k(v,epsilon)=S_k((v epsilon)^(4/k)). In the following each v=v_j(epsilon). At j=30 the scaled derivatives Y_l are 4^(-l) partial_v^l F_4, with v differentiation performed *before* substitution. Define M_inf(V)=exp(2 sqrt(2)V)/(2(2pi V)^(3/2)).

The certificate computes power-series enclosures in x for the following 38 real-valued functions (analytic extensions on |x|<=2):

    (-1)^j(F_4-6F_3+11F_2-6F_1)/M_inf(V_j), j=1,...,30;
    M/(40 M_inf(V_30)) +/- [Y_l-(V U^0)_l]/M_inf(V_30), l=0,...,3.

Here V in the product V U^0 denotes the matrix of section 2, not the rational node parameter. In analytic extensions of real parts, conjugate coefficients instead of the complex variable. All 38 functions are shown strictly positive by the exact certificate, including the analytic tails. Details ensuring the certificate covers the full parameter interval rather than a sample follow.

**Cauchy bound.** On |x|=2, |epsilon|=1/128, 1.5<V_j<34, 0<a_j<24, so |v|<42 and |v-V_j|<8. For the k=4 torus integral the exponent differs from V_j sum w_i by at most

    4 |v-V_j|+ 2 |epsilon| |v|^2/(1-|epsilon v|) <74.

The maximum real part of the unperturbed exponent is 2 sqrt(2)V_j by section 3, hence |F_4|/M_inf<2^13 exp(74). For l<=3 the scaled derivative multipliers are bounded by [(1+2/128)/(1-42/128)]^l<8, via the product rule and rising factors in each integrand. For k<=3, use the k-torus integral with radius s=(v epsilon)^(4/k), any branch; its value is independent of branch by equal-exponent integration. Here |s|<1/4, |s|/|epsilon|<.7|v| (since |epsilon v|<1/3). Its absolute exponent is bounded by k |s|/(|epsilon|(1-|s|))<=2.8|v|<2 sqrt(2)V_j+23. These estimates also show holomorphy at epsilon=0 through the literal convergent series, without selecting a global fractional-power branch.

For the comparison mode divide L_+ by M_inf(V_j), writing it as exp(i Phi_inf) exp(Delta(x)), Phi_inf=4 V_j/sqrt(2)-3pi/8. The log correction consists of -(4/epsilon-3)log(1-epsilon v omega)-4V_j omega plus (3/2)log(1+a_j epsilon). The same preceding bound 74 plus 3|epsilon v|/(1-|epsilon v|) and (3/2)|a_j epsilon|/(1-|a_j epsilon|) gives |Delta|<77. The coefficient-conjugate exponential and real amplitude correction obey the same bound. At j=30 the matrix entries on this circle have modulus <8 by their explicit formula (|mu|<=1.5, |tau|<.01, |A_l|<1.03). Therefore every one of the 38 normalized functions has modulus <2^126 on |x|=2; e.g. 2^13*8*exp(74)<2^124, using log 2>.69, and the remaining summands are much smaller. By Cauchy's formula the tail after degree 176 is <2^-50 on |x|<=1.

**Finite Taylor data.** Compute the coefficient series for each F_k up to n=230 and degree 176, using the ratio from n-1 to n:

    (-V_j^4/n^k) (x/256)^(4-k)
        (1+(n-1)x/256)^k/(1+a_j x/256)^4.

Each division by a linear factor is the exact coefficient recurrence. Multiplication by (4n)_(fall l)/(4v)^l gives the scaled derivatives. Omitting n with (4-k)n>176 does not change any retained coefficient. On |x|=2 all k<=4 summand moduli are bounded by the k=4 majorant with |v|=42, |epsilon|=1/128: the factor ratio for each j is [|epsilon|(j+1)/(1+j|epsilon|)]^(4-k)<=1. Even the derivative tail is bounded by twice (4*231)^3 times the majorant term at n=231; the ratio of successive bounds for n>=231 decreases and is <1/2. This bound is <2^-128, verified by exact rational arithmetic in the checker. The normalization is >1 at each node, also checked exactly. Hence the degree-176 Taylor polynomial of the omitted normalized series has magnitude <=2*2^-128 on |x|<=1 by Cauchy, and the combined omitted coefficients and analytic Taylor remainder for all 38 tests are covered by 2^-49.

For the comparison write A=a_j/256, C=(a_j-V_j omega)/256. The identity 1-epsilon v omega=(1+C x)/(1+A x) gives exactly

    [x^i] Delta =
      -1024 (-1)^i (C^(i+1)-A^(i+1))/(i+1)
      +3 (-1)^(i+1)(C^i-A^i)/i
      +(3/2)(-1)^(i+1) A^i/i, i>=1.

The exponential series recurrence e_n=(sum_(i=1)^n i Delta_i e_(n-i))/n gives the normalized mode; using real coefficients of Delta gives the normalized amplitude. The matrix factors use mu=omega(1+A x)/(1+C x), tau=(1+A x)/(4V_j), and A_l=prod_(m=0)^(l-1)(1+(m-3)x/1024). This constructs all mismatch Taylor data with finite operations.

**Exact enclosures and positivity.** Every arithmetic enclosure is outward dyadic with denominator 2^768, integer addition/multiplication/division, Machin's alternating arctan formula for pi, integer square root, and rigorous Taylor tails for the real exponential and sine/cosine. No floating-point sign is accepted. For a degree-P polynomial with coefficients p_i, the Bernstein coefficients on [0,1] are b_l=sum_(i<=l) p_i binom(l,i)/binom(P,i); these enclose the entire range by their minimum and maximum. The script tests that every lower endpoint exceeds 2^-49, with exact de Casteljau subdivisions available if needed. All 38 tests passed at depth zero; the smallest transport inequality lower bound was 1800498*2^-40, far larger than the combined tail. Thus all edge signs and all four starting mismatch bounds are proved simultaneously for the full real interval 0<=epsilon<=1/256 (epsilon=0 used only for analytic continuation).

## 5. Integer seam, finite residual, and conclusion

Phi is strictly increasing because beta'=sin(alpha)/|1-r omega|^2>0; at r=1, beta=3pi/8 and Phi(1)=3t pi/2. At r0=r_30, set C=V_30/sqrt(2). Then beta=atan(C/(N+a_30-C)). Since a_30=C-3/4-delta with 0<delta<.01, arctan y<=y gives Phi(r0)<=4C (N-3/4)/(N-3/4-delta)-3pi/8<31pi (use V_30<34, 1/sqrt(2)<.708, N>=256). Thus the phase nodes j=31,...,E/2 all occur strictly after r0. By sections 2 and 3 their signs are (-1)^j, with strict margin at least (2-1.38-.01)M. The thirty certified rational nodes before and including r0 have successive alternating signs, ending positive. For even t>=256, concatenate the 30 edge nodes and E/2-30 bulk nodes; they form exactly E/2 ordered sign points in (0,1], with alternating signs, so provide E/2-1 distinct roots of h in (-1,0). Section 1 finishes the infinite family.

For the finite residual, the C++ checker computes h_k=sum_(j=0)^k (-1)^j binom(4t+1,j) binom(B(k-j),4) exactly up to E/2, using the proved symmetry for the other half. It proposes rational radii q/2^32 by evaluating phase nodes (and nearby phase grid points when necessary) with ordinary floating point; these are **only proposals**, not mathematical data used without verification. At each proposed radius, integer Horner evaluates h(-(q/2^32)^4) in units 2^-128, flooring each multiplication. Since |z|<=1, the absolute rounding error is strictly less than the number of coefficients in those units. An asserted strict sign must exceed this error in absolute value. The checker verifies strict radius order and exactly E/2 alternating signs ending at q=2^32, separately for every even t=4,...,254. All 126 cases passed, with 24,381 exact signs. This proves the same root count independently for the entire finite interval, with no numerical root assumption or Sturm-chain size bottleneck.

Combining the two disjoint ranges proves the theorem. The remaining even exception problem is now d=3 (separate A28 gate) and 5<=d<10000 (A30 covers d>=10000). Independent proof review, including the exact Taylor/transport bridge, and external priority remain open.
