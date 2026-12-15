# Complete six-edge shifted-root classification (Agent 27)

**Theorem.** For d=6 and every even t>=4, every nonzero root of h is simple, strictly negative, paired by reciprocation, and not -1. At t>=6 there is exactly one zero root and 5t-2 nonzero roots; at t=4 zero has multiplicity 2. Thus d=6 contributes no exception. Author-level companion result, not an original-problem count; independent review and external priority remain open.

Exact certificate replay: [push commit 91a2c32](https://github.com/FlareZ123/sniper/commit/91a2c32a834a6831b068811a3eefa82f964ee419), [CI 49458938860](https://github.com/FlareZ123/sniper/actions/runs/49458938860) (queued at writing). All 56 moving-edge signs, 12 start inequalities, and 253 finite cases (163185 exact signs) passed locally. This extends A15's four-/five-edge transport by a new exact Mobius-Fourier inverse and a paired-chord integral.

## 1. Numerator and root count

For N=t+1, B(n)=binom(n+t,t), set h(z)=(1-z)^(td+1) sum_(n>=0) binom(B(n),d)z^n. For even t, the rational-series inversion identity applied to the polynomial p(n)=binom(B(n),d), with p(-n-t-1)=p(n) and p(-1)=...=p(-t)=0, yields h(z)=z^E h(1/z), E=t(d-1). This is the shifted numerator of MO 468413 (see the [four-edge proof](shifted-d4-complete-agent15.md)). For d=6,t>=6, h_0=0 and h_1=binom(t+1,6)>0, hence deg h=E-1. It is enough to exhibit E/2 ordered sign nodes r in (0,1] with alternating signs of h(-r^6). Then E/2-1 roots are in (-1,0); their inverses and the simple zero exhaust the degree.

Put S_k(s)=sum_(n>=0)(-s^k)^n B(n)^k, with rational continuation at s=1. The sign of h(-r^6) equals the sign of

    F=S_6(r)-15S_5(r^(6/5))+85S_4(r^(3/2))
      -225S_3(r^2)+274S_2(r^3)-120S_1(r^6).

The positive factor between them is (1+r^6)^(6t+1)/720.

## 2. Exact transport and improved inverse

Write k for the order, D=r*d/dr, omega_j^k=-1, b_j=r omega_j, p=(k-1)/2. The exact equation is L S_k=0, L=D^k+r^k(D+kN)^k. Compare W_j=r^(-p) omega_j^(-p)(1-b_j)^(-kN+k-1), with conjugate branches on exp(+-i*pi/k). Let Y_l=(kN)^(-l)S_k^(l), V_lj=(kN)^(-l)W_j^(l)/W_j (ordinary derivatives) and Y=VU. For mu_j=omega_j/(1-b_j), tau=1/(kNr), A_l=(kN-k+1)^(rising l)/(kN)^l, the entries are

    V_lj=sum_(m=0)^l binom(l,m)(-1)^(l-m)
                p^(rising l-m) tau^(l-m) A_m mu_j^m.

Thus V=L0 diag(A_l) Vdm(mu). The inverse triangular factor uses the falling factorial p^(falling l-m) instead of (-1)^(l-m) p^(rising l-m), by Leibniz applied to the reciprocal power r^p. The last column of V^-1 is exactly

    (V^-1 e_(k-1))_j=(1-b_j)^(k-2)(1+r^k)/(k A_(k-1) omega_j^(k-1)),

using prod_(i!=j)(mu_j-mu_i)=k omega_j^(k-1)/[(1-b_j)^(k-2)(1+r^k)]. The exact first-order companion residual gives

    U'=diag(W_j'/W_j) U+K U,
    K_ji=-(V^-1 e_(k-1))_j R_i/[(kN)^(k-1)r^k(1+r^k)],
    R_i=L W_i/W_i.

**Mobius-Fourier inverse lemma (all k).** The Lagrange polynomial whose coefficients form row j of Vdm(mu)^-1 is

    L_j(X)=(1-r omega_j)^(k-1)/k *
           sum_(ell=0)^(k-1) (X/omega_j)^ell (1+r X)^(k-1-ell).

Indeed mu_i/(1+r mu_i)=omega_i; the finite Fourier sum is k if i=j and zero otherwise, and the prefactor cancels at i=j. The row absolute sum is therefore at most (1+r)^(k-1)/k * sum_(ell=0)^(k-1)(1+r)^ell. This replaces the exponentially loose generic Lagrange product bound near r=0. For k=6, r0<1/9, xi0=Nr0>53, N>=512, the inverse triangular norm is bounded by (1+5/(12 xi0))^5 and A_5>=1-5/N. The exact rational product of bounds is <13/5.

Use the dominant mode

    L_+(r)=omega^(-p)(1-r omega)^(-kN+k-1)/[sqrt(k)(2 pi Nr)^p],
    M=|L_+|, Phi=(kN-k+1) beta-p*pi/k, beta=-arg(1-r omega),

where omega=exp(i*pi/k). Let U0 have dominant entries L_+, conjugate(L_+) and zero others. For 0<r<=1, every real diagonal derivative is <=M'/M since (c-r)/(1-2cr+r^2) increases with c=Re omega_j. Hence the forward diagonal propagator is contractive after division by M. If ||U-U0||_inf/M<=z0 initially, variation of constants and Gronwall give

    |S_k(r)-2M cos Phi|/M <= k[(1+z0)exp(integral_(r0)^r ||K||_inf)-1].

This remains valid at r=1 by continuation.

## 3. Six-edge exact residual and integrated bound

For k=6, b=b_i, direct differentiation gives R_i=(1+b)P(N,b)/[64(1-b)^3], where P is tabulated as N^a b^a times the ascending b-coefficients:

    a=4:  725760
    a=3: -483840, -1209600, -483840
    a=2:  255024, 457632, 973728, 457632, 255024
    a=1: -89376,-114408,-224112,-293328,-224112,-114408,-89376
    a=0:  15625,11980,27615,23960,43240,23960,27615,11980,15625

The identity is independently checked by exact bivariate integer polynomial recurrence in the replay. Initialize P0=Q0=1 and iterate

    P_(l+1)=2b(1-b)P_l'+[2lb-5+(12N-5)b]P_l,
    Q_(l+1)=2b(1-b)Q_l'+[2lb-5+12N-5b]Q_l.

Then P6-b^6 Q6=(1+b)(1-b)^3 P(N,b); denominators before cancellation are 2^6(1-b)^6.

For xi=Nr>=53,N>=512, the row absolute coefficient sums divided by 725760 are (1,3,119/36,19/12,5/18) in descending N powers. Dividing their xi^(-i) sum by A5 yields <107/100. Since 725760/(64*6^5)=35/24,

    ||K||_inf <= (35/24)(107/100) f(r)/(Nr^2),

where f=(max_j |1-b_j|^4) * avg_i (|1+b_i|/|1-b_i|^3). For order six the conjugate angle pairs are pi/6,pi/2,5pi/6. Set A=sqrt(1-sqrt(3)r+r^2), B=sqrt(1+r^2), C=sqrt(1+sqrt(3)r+r^2). The exact pairing gives f=(C^5/A^3+C^4/B^2+CA)/3, CA<=1.

For 0<=r<=1/8, f<=(1+r)^5/(1-r)^3<=1+14r (convex function, check endpoints). For 1/8<=r<=1, the exact 128-cell upper Riemann sum in the script bounds integral f(r)/r^2 by 50: for cell [a,b] use 1+b^2+q b for upper C^2, q=173205081/10^8; for lower A^2 use 1+b^2-q b on the decreasing side (2b<=173205080/10^8), 1+a^2-q a on the increasing side (2a>=q), and 1/4 on the crossover cell. Use lower B^2=1+a^2, CA<=1, outward integer square-root enclosures, and integrate 1/r^2 exactly as 1/a-1/b. Since r0<1/9 and xi0>53,

    integral ||K|| <= (35/24)(107/100)
                      [1/53+42/N+14 log(N/424)/N] < .18.

Here log(N/424)/N<=1/(424 e)<3/(8*424). The twelve certified starting inequalities below give |Y_l-(VU0)_l|<M/50 for l=0,...,5. The inverse lemma yields z0<13/250, and Gronwall gives

    |S_6-2M cos Phi|/M < 6[(1+13/250)exp(.18)-1] < 1.6.

## 4. Control of all lower powers

Define D_k(s)=|1-s exp(i*pi/k)|, G_k(s)=-k log D_k(s). At N>=512, the [five-edge proof](shifted-d5-complete-agent15.md) gives |S_5(s)|<3.15 M_5(s)<=exp(NG_5(s)) beyond its start between 40/N and 44/N (M_5/exp(NG_5)=D_5^4/[sqrt(5)(2pi Ns)^2]); the four-edge proof gives the analogous bound beyond its start between 30/N and 34/N. The four-edge proof also gives |S_3(s)|<10 exp(NG_3(s)+.003N) for s>=1/32 and |S_3(s)|<=exp(1.5 Ns/(1-s)) below 1/32. The exact quadratic and linear bounds give |S_2(s)|,|S_1(s)|<=1.

For k=3,4,5 and s=r^(6/k), the squared chord D_k(s)^2 increases when k decreases. Indeed, writing A0=-6 log r, x=1/k,u=pi x,v=A0 x, the derivative of |1-exp((-A0+i*pi)x)|^2 has sign v(cos u-exp(-v))+u sin u. For x<=1/3, if the first term is negative then v<log 2<1 and its absolute value is <=1-cos u<=u sin u. Thus G6-Gk >= (6-k)(sqrt(3)-1)r/2, using -log D6^2 >= (sqrt(3)-1)r. This is >.7r for k=4 and >1.098r for k=3. For k=5 sharpen: u=r^(1/5), c5=cos(pi/5),

    D5^2-D6^2=r[sqrt(3)-2c5 u-u^5(1-u^2)].

The sum 2c5 u+u^5(1-u^2) is <=1.64: rewrite as 2c5+(1-u)(u^5(1+u)-2c5); the bracket is nonpositive on u<=.95, and otherwise bound 1-u<=.05, 2c5 in (1.618,1.619). As both squared chords are <=1, the log difference is >= their difference. Hence G6-G5 >= [.5(sqrt(3)-1)+2.5(sqrt(3)-1.64)]r > .59r.

For s below the transported starts use the torus integral with product of the k unit phases equal to -1. Its absolute bound is log|S_k(s)|/N <= k cos(pi/k) s + k s^2/(2(1-s)). The real-phase maximum follows from stationarity of sum Re(w_j); if one cosine is nonpositive the sum is <=k-2, otherwise all equal angles give max k cos(pi/k). Expand -log(1-sw) to obtain the tail. For k=5 below 44/N, s<.086,r<.14,s/r<.7, giving the upper bound 3.1r; for k=4 below 34/N, s<.067,r<.17,s/r<.41, giving <1.3r. For k=3 below 1/32, r<.18,s/r=r, giving <.28r. In each small-radius regime G6>=3(sqrt(3)-r)r exceeds these bounds by the required gaps. For k=3 above 1/32, subtracting .003/r<.02 still gives gap >1r. Finally G6>=3(sqrt(3)-1)r>2.1r for k=1,2.

For xi>=53, sin(pi/6)=1/2 implies 1/M<8000 xi^(5/2) exp(-NG6). Thus the relative sum of all lower signed powers is bounded by

    8000 xi^(5/2)[15 exp(-.59xi)+85 exp(-.7xi)+2250 exp(-xi)+394 exp(-2.1xi)] < .01.

Each term decreases on xi>=53, and the script checks the bound at 53 using xi^3 in place of xi^(5/2). At all exact phase nodes after r0 the sign is therefore (-1)^j with margin at least .39M.

## 5. Exact moving-edge certificate, including analytic tail

Let epsilon=1/N, x=512 epsilon, and for j=1,...,56 set

    V_j=(104720 j+43633)/100000,
    a_j=(866025/10^6)V_j-5/6,
    v_j=V_j/(1+a_j epsilon), r_j=epsilon v_j.

For real epsilon>0 the nodes increase strictly. At j=56,r0=r_56<1/9 and Nr0>53. The analytic function for the k-th term is

    F_k(v,epsilon)=sum_(n>=0) (-v^6)^n epsilon^((6-k)n)
                    prod_(m=0)^(n-1)(1+m epsilon)^k/(n!)^k.

At positive epsilon this is S_k((epsilon v)^(6/k)). The derivatives for k=6 of order l are the scaled derivatives 6^(-l) partial_v^l F6 at v=v_j. The start comparison (VU0)_l is expressed by the exact companion formula of section 2. Normalize each inequality by M_inf(V)=exp(6 cos(pi/6)V)/[sqrt(6)(2pi V)^(5/2)]>1, a positive constant for each node.

The exact finite Taylor computation uses x-degree384, n<=400 and 1600-bit dyadic outward interval coefficients. On |x|=2, |epsilon|=1/256; 1.47<V<60,0<a<52,|v|<76,|v-V|<16,|epsilon v|<.3. The torus integral with exponent -1/epsilon is analytic at epsilon=0 by the series. For k=6 its unperturbed maximum exponent is 6 cos(pi/6)V and the logarithmic perturbation is at most 6*16+3*76^2/(256(1-76/256))<193. The scaled derivatives l<=5 contribute at most [(260/256)/(1-76/256)]^5<7 (Leibniz, rising factorials divided by N^l). The normalizing reciprocal prefactor sqrt(6)(2pi V)^(5/2)<2^24. For k<=5, |s|=|epsilon v|^(6/k)<.24 and |s/epsilon|<.8|v|; absolute torus exponent k|s/epsilon|/(1-|s|) is less than 6 cos(pi/6)V+85. This gives bounds for all signed series.

The normalized dominant mode is exp(i[6V sin(pi/6)-5pi/12]) times exp(Delta), with

    Delta=-(6/epsilon-5) log(1-epsilon v omega)-6V omega
             +(5/2)log(1+a epsilon).

Its analytic logarithm obeys |Delta|<196 from the preceding 193 bound, 5*.3/(1-.3), and (5/2)(52/256)/(1-52/256). The conjugate branch and the analytic magnitude continuation (real coefficient part of Delta) have the same bound. At the final node, |mu|<1/(1-.3), |tau|<1.204/(6*59), and |A_m|<=(1+5/(6*256))^m. The companion expression therefore has |V_lj|<10 for l<=5: use rising factors <=6.5 per factor and sum the binomial theorem; the result is <10. The two comparison terms are bounded by 20 exp(196).

Consequently each normalized signed edge or start inequality has absolute value <2^320 on |x|=2 (checked by exact rational exponential bounds). Cauchy's estimate makes the tail after x-degree384 at most 2^-64 on [0,1]. For the infinite n-sum, the majorant for k=6 at n is prod_(m=1)^n [76(256+m-1)/(256m)]^6; lower k terms are no larger since |epsilon|m/(1+(m-1)|epsilon|)<=1. Even after multiplying by (6n)^5 for derivatives (|6v|>1), the ratio beyond n=401 is <1/2 and twice the n=401 majorant times (6*401)^5 is <2^-350. The finite Taylor truncation of the omitted n-sum contributes at most twice this uniform bound (times 720 for the signed falling sum). Thus 2^-62 suffices for the total Taylor error.

The [exact Python checker](../sims/shifted_d6_cutoff27.py), using the pinned [A15 dyadic interval primitives](../sims/shifted_d5_cutoff15.py) (blob 9ea76075b11cc81e30738dbd00191b7f12bdafb0), computes every coefficient by rational/outward dyadic arithmetic and converts the Taylor polynomial to the degree-384 Bernstein basis on [0,1]. Positivity of every Bernstein lower bound above 2^-62 (subdividing if necessary) proves each inequality throughout the entire interval, not just sampled N. Its 56 edge signs are (-1)^j; at j=56 it also certifies |Y_l-(VU0)_l|<M/50 for all six derivatives. All 68 inequalities passed locally; the last mismatch's Bernstein lower margin exceeds 14*2^-40. The checker also verifies the symbolic residual and numerical inequalities of sections 2--4.

## 6. Exact phase seam and finite residual

Phi is strictly increasing on (0,1] and Phi(1)=5t*pi/2. At r0,beta=atan(V_56 sin(pi/6)/(N+a_56-V_56 cos(pi/6))). The denominator is >=N-5/6-.001. Since atan y<=y, the exact bound 3 V_56/[1-(5/6+.001)/512] < (57+5/12) pi gives Phi(r0)<57pi. Thus the phase nodes 57,...,E/2 lie strictly after r0. Sections 3--5 certify the ordered sequence of exactly E/2 alternating signs for every even t>=512. Section 1 completes the infinite range.

For t=6,8,...,510, [exact GMP finite checker](../sims/shifted_fixed_d_finite27.cpp) forms the first half of h by the exact finite-difference formula and uses reflection. It proposes increasing rational radii q/2^36 (floating point only proposes, never decides a sign), evaluates h(-(q/2^36)^6) by integer Horner at fixed 2^192 scale, and certifies the sign when absolute integer value exceeds the number of coefficients. Each floor step loses <1 scaled unit and |z|<=1, so that threshold rigorously bounds total error. The four disjoint strides (starts 6,8,10,12; upper 510; stride8) passed all 253 cases and 163185 signs locally. The CI workflow replays exactly these disjoint ranges.

For t=4,d=6 the earlier complete t=4 line applies; independently h has coefficients

    (0,0,5005,1498035,92038485,2122693650,23373708435,
    138864949300,477025757285,986294937705,1253713459075,
    986294937705,477025757285,138864949300,23373708435,
    2122693650,92038485,1498035,5005,0,0).

At rational radii q/1000 for q=(1,406,543,640,716,781,844,905,968), direct exact evaluation of h(-r^6) gives +,-,+,-,+,-,+,-,+. This provides 8 roots in (-1,0), and reflection plus the double zero accounts for degree18. Thus the six-edge line is complete.

## Scope

All analytic inequalities are explicitly bounded and all computer decisions use exact rational or integer arithmetic. This is not a Lean formalization or independent mathematical review. It builds on the frozen A15 four-/five-edge results and leaves their own review obligations unchanged. The conjectured remaining even-t classification now has only d=7,...,255 lines (using the existing d>=256 uniform result and t=4 theorem); none are declared solved by extrapolation.
