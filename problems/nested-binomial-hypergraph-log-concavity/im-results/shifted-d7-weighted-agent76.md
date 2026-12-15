# Seven-edge shifted roots: weighted mode transport and denominator-free edge certificate

Agent 76, [#5592](https://github.com/FlareZ123/sniper/issues/5592), 2026-12-15. **Complete author-level seven-edge theorem:** for every even t>=4 at d=7, all nonzero roots are simple, strictly negative and in reciprocal pairs; none equals -1. Zero has multiplicity one for t>=6 and two for t=4. The infinite range t>=768 is proved by analytic transport and exact uniform moving-edge certificates; every residual even t=6,...,766 passes exact rational-node signs, with the t=4 witness below. This is a fixed-d companion, not a new original-problem count. Earlier lower-power analytic estimates are explicit dependencies; independent review and external priority remain HOLD.

The new general tools are an exact residual factorization for every order, chord-weighted diagonal transport with individual nondominant damping, and a moving-coordinate change that removes all per-term power-series denominators. These are not just a finite sign sweep.

## 1. Setup and exact seam criterion

Write N=t+1, B(n)=binom(n+t,t), d=7 and E=t(d-1). The shifted numerator is
    h(z)=(1-z)^(td+1) sum_(n>=0) binom(B(n),d) z^n.
For even t the rational-series reciprocity identity gives h(z)=z^E h(1/z), because B(-n-t-1)=B(n) and p(n)=binom(B(n),d) vanishes at -1,...,-t. This is the numerator and reflection in [A27, section 1](shifted-d6-complete-agent27.md). If N>=d, then h_0=0 and h_1>0, hence deg h=E-1. Thus E/2 ordered alternating signs at arguments -r^d, 0<r<=1, give E/2-1 roots in (-1,0); their reciprocals and the zero exhaust the degree. There is no room for a multiple root or a root at -1.

Put S_k(s)=sum_(n>=0)(-s^k)^n B(n)^k, with rational continuation at s=1. The sign of h(-r^7) is the sign of
    F=S_7(r)-21 S_6(r^(7/6))+175 S_5(r^(7/5))
       -735 S_4(r^(7/4))+1624 S_3(r^(7/3))
       -1764 S_2(r^(7/2))+720 S_1(r^7).
This follows by expanding the falling product, and the multiplier from F to h is (1+r^7)^(7t+1)/7!>0.

## 2. General exact residual factorization

Here k>=3 may be arbitrary. Set omega_j^k=-1, b_j=r omega_j, p=(k-1)/2, A=kN-k+1 and D=r d/dr. Compare
    W_j=r^(-p) omega_j^(-p) (1-b_j)^(-A)
with the exact equation L S_k=0, L=D^k+r^k(D+kN)^k, obtained by comparing adjacent series coefficients. Complex powers are continuous along each ray.

**Residual lemma (all k).** There are rational polynomials A_h(b), 0<=h<=k-2, with
    R_i=L W_i/W_i = (1+b_i)/(1-b_i)^(k-3)
                       * sum_(h=0)^(k-2) (N b_i)^h A_h(b_i),
    A_(k-2)=k^(k-1)(k^2-1)/24.

Put P_l=(1-b)^l D^l W/W and Q_l=(1-b)^l (D+kN)^l W/W. The recurrence computes polynomials. Since W(1/b)=constant * b^(kN) W(b), differentiation and inversion give P_k(1/b)=b^(-k) Q_k(b). Thus P_k-b^k Q_k=P_k-b^(2k)P_k(1/b) is anti-reciprocal of even formal degree 2k and vanishes at both b=1 and b=-1. Near b=1, put w=1-b. D^k W/W has leading Laurent term A^(rising k) w^(-k). In (1-b^k)D^k W/W-b^k k*kN D^(k-1)W/W, the coefficient of w^(-(k-1)) is k A^(rising k-1)(A+k-1-kN)=0; the other terms are lower poles. Therefore the numerator vanishes to order at least 2 at b=1. Anti-reciprocity makes its order odd, so it is divisible by (1-b)^3(1+b).

For the N degree use q=kb/(1-b), q_+=q+k=q/b, v=-(k-1)(1+b)/(2(1-b)). The two Bell polynomials use Nq+v or Nq_++v; their derivatives of q agree. The N^k term cancels, and the N^(k-1) term cancels since the terms are k q^(k-1)v(1-b) and binom(k,2) q^(k-2)Dq(1-b^2). Each N^h coefficient in the numerator is divisible by b^h (induct on the recurrence; in the Q contribution the factor b^k suffices). Division by (1-b)^3(1+b) preserves that divisibility. For N^(k-2), the Bell terms before subtraction are
    C2 q^(k-2)(v^2+Dv)+C2(k-2)q^(k-3)v Dq
      +C3 q^(k-3)D^2 q+3 C4 q^(k-4)(Dq)^2,
where Cj=binom(k,j), and a zero-coefficient term is absent. Subtract the q_+ version multiplied by b^k. Factoring k^(k-2)b^(k-2)(1+b)/(1-b)^(k-1) leaves
    C2[p^2(1+b)^2-(k-1)b]
      +[C3-C2(k-2)p](1+b+b^2)+3 C4(1+b^2)
      = k(k^2-1)(1-b)^2/24.
This proves the lemma including its leading constant.

For k=7 [check_transport76.py](../sims/check_transport76.py) verifies the polynomial recurrence and all coefficients, including the leading row 235298=2*7^6 and the descending absolute row sums divided by that coefficient:
    1, 25/7, 5, 1175/343, 2754/2401, 360/2401.

## 3. Weighted transport with mode-dependent damping

As in [A27](shifted-d6-complete-agent27.md), use Y_l=(kN)^(-l)S_k^(l), V_lj=(kN)^(-l)W_j^(l)/W_j and Y=VU. With mu_j=omega_j/(1-b_j), tau=1/(kNr), a_l=(kN-k+1)^(rising l)/(kN)^l,
    V_lj=sum_(m=0)^l binom(l,m)(-1)^(l-m)
                p^(rising l-m) tau^(l-m) a_m mu_j^m.
The factorization is V=L0 diag(a_l) Vdm(mu); L0^-1 replaces signed rising factors by falling factors p^(falling l-m). The last column of V^-1 is
    (V^-1 e_(k-1))_j=(1-b_j)^(k-2)(1+r^k)/
                     (k a_(k-1) omega_j^(k-1)).
The full Lagrange row polynomial is
    (1-r omega_j)^(k-1)/k *
       sum_(ell=0)^(k-1) (X/omega_j)^ell (1+r X)^(k-1-ell).
Indeed its evaluation at mu_i uses mu_i/(1+r mu_i)=omega_i; the finite root-of-unity sum is k if i=j and zero otherwise. The companion residual is exact:
    U'=diag(W_j'/W_j) U+K U,
    K_ji=-(V^-1 e_(k-1))_j R_i/[(kN)^(k-1)r^k(1+r^k)].

Let theta=pi/k, c=cos(theta), x_j=|1-r omega_j|, D_*=|1-r exp(i theta)|, q_j=x_j/D_*>=1. The conjugate dominant envelope and phase are
    M=(2pi Nr)^(-p) D_*^(-kN+k-1)/sqrt(k),
    Phi=(kN-k+1) beta-p theta, beta=-arg(1-r exp(i theta)).
Let U^0 be the pair L_+=M exp(i Phi), conjugate L_+, zero elsewhere. It solves the diagonal equation. Set e_j=U_j-U^0_j. The crucial new scaling is **e_j/(M q_j^(k-2))**, not e_j/M. If xi=Nr>=xi_* and
    C >= sum_h ||A_h||_1 xi_*^(h-k+2)/(k^(k-1) a_(k-1)),
the residual lemma yields
    |K_ji| <= C/(k N r^2) (x_j/x_i)^(k-2) |1-b_i^2|.
Hence the scaled absolute row sum is <= C(1+r^2)/(Nr^2); the dangerous ratio disappears.

The scaled diagonal damping for j is exactly
    lambda_j=(kN-1) d(log q_j)/dr
      =(kN-1)(c-Re omega_j)(1-r^2)/(x_j^2 D_*^2) >=0.
It is zero for the two dominant modes, positive for others on 0<r<1. The derivative formula follows by subtracting (r-c_j)/x_j^2 and (r-c)/D_*^2. Variation of constants and Gronwall give, for r>=r0,
    max_j |e_j|/(M q_j^(k-2))
       <= (1+z0) exp(C(1/(Nr0)+1/N))-1 =: Z.
Here z0 is the maximum of the same scaled errors at r0; integral from r0 to 1 of (1+r^2)/(Nr^2) is <=1/(Nr0)+1/N. More sharply, at s>=r0 for nondominant j,
    |e_j(r)|/M(r) <= q_j(r)^(k-2) *
        [Z exp(-integral_s^r lambda_j)
        + (1+Z) integral_s^r C(1+u^2)/(Nu^2)
                               exp(-integral_u^r lambda_j) du].
This uses the global weighted bound only for forcing; it does not multiply the global bound by huge far-mode weights at r=1.

### Seven-mode rational constants

Choose N0=768, J=72,
    V_j=(103438 j+44330)/100000,
    a_j=(900969/1000000)V_j-6/7,
    r_j=V_j/(N+a_j).
At the last node r0=r_J, Nr0>68 and r0<1/10. The residual row sums and a_6>=1-6/N give C=9/4. The projected edge certificate below proves z0<1/50, hence Z<3/50.

For r<=1/6, monotonicity of q_j bounds sum_j |e_j|/M by Z sum_j q_j(1/6)^5<3/2. For r>=1/6, take s=3r/4 (>r0). On each cell [a,b]=[i/1536,(i+1)/1536], 256<=i<1536, set s_*=3a/4. A lower bound for lambda_j(u)/(1-u) on s<=u<=r is
    gamma=(7N0-1)(c_lo-c_j,hi)(1+s_*)/
         [max_[s_*,b] x_j^2 * max_[s_*,b] D_*^2],
with rational outward bounds for cosine and chord squares. Thus
    integral_s^r lambda >= gamma[(a/4)(1-b)+(a/4)^2/2].
The forcing kernel integral is bounded by the minimum of
    b/4, sqrt(pi/(2 gamma)), 1/(gamma(1-b)) (last omitted when b=1).
Indeed integral_u^r (1-w)dw >= (r-u)(1-r)+(r-u)^2/2. The forcing magnitude is <=(1+Z) C(1+s_*^2)/(N0 s_*^2). Monotone q_j and exact upper chord ratios at b bound the physical weight. The checker uses rational cosine brackets (Machin pi and Taylor), exact square-root upper bounds, and exp(-x)<=(1+x/64)^(-64), proving all 1,280 cell bounds <3/2 (largest upper bound <0.44856). This is an interval enclosure for every real r and every N>=768, not a sampled transport estimate. In particular
    |S_7(r)-2M cos Phi|<3M/2 for r>=r0.

## 4. Lower signed powers

Use the existing lower-order estimates in [A27's six-edge proof](shifted-d6-complete-agent27.md), sections 3-4, and its cited [A15 five-edge](shifted-d5-complete-agent15.md) and [four-edge](shifted-d4-complete-agent15.md) proofs. Put D_k(s)=|1-s exp(i pi/k)|, G_k(s)=-k log D_k(s). For k=6,5,4, respectively, beyond the transport starts (at most 60/N,44/N,34/N) one has |S_k(s)|<=exp(NG_k(s)); the k=6 claim follows directly from A27's |S_6|<3.6 M_6 and its explicit prefactor. For k=3 and s>=1/32, |S_3|<10 exp(NG_3+.003N). For k=1,2 the exact formulas give |S_k|<=1.

For k=3,...,6, s=r^(7/k), chord monotonicity gives G_7(r)-G_k(s) >= (7-k)(2cos(pi/7)-1)r/2 > .4(7-k)r. To see the monotonicity let A=-7 log r, x=1/k, u=pi x, v=A x. The derivative of |1-exp((-A+i pi)x)|^2 has sign v(cos u-exp(-v))+u sin u; for x<=1/3, a negative first term requires v<log 2 and its magnitude is <1-cos u<=u sin u. Thus the chord increases with x and both chords are <=1. Use -log D_7^2 >= (2c-1)r. For k=3 absorb .003N by r>.03 when s>=1/32, weakening the gap to 1.5r.

Below the available starts use the trivial torus bound |S_k(s)|<=(1-s)^(-kN), so log|S_k|/N<=k s/(1-s). For (k,s_max,r_max,s/r upper) use (6,60/768,.12,.7), (5,44/768,.14,.45), (4,34/768,.18,.27), and (3,1/32,.23,.15). These are rational power inequalities checked by the script. Since G_7>=7(c-r/2)r, each meets the same gaps. Also G_7>2.8r. Consequently the sum of absolute lower powers relative to M is bounded by
    C' xi^3 [21 exp(-.4 xi)+175 exp(-.8 xi)+735 exp(-1.2 xi)
            +16240 exp(-1.5 xi)+2484 exp(-2.8 xi)].
For r<=1/4 use C'=4000 and xi>=68 (D_7>=3/4); otherwise C'=110000 and xi>=192 (D_7>=sin(pi/7)>.43). Each summand decreases there, and exact rational Taylor lower bounds for the positive exponential verify the respective endpoint sum <1/10. Thus at exact phase nodes Phi=j pi after r0 the sign of F is (-1)^j with margin at least .4M. The cited earlier estimates are dependencies, not fresh independent audits.

## 5. Denominator-free moving-edge certificate

The first 72 signs and initial projected errors are certified over the *entire* interval N>=768 by [shifted_d7_cutoff76.py](../sims/shifted_d7_cutoff76.py), using the pinned A15 dyadic interval primitives (9ea76075b11cc81e30738dbd00191b7f12bdafb0). We give the analytic bridge.

Write epsilon=1/N, V=V_j, a=a_j, v=V/(1+a epsilon). The analytic series for the k-th term is
    F_k(v,epsilon)=sum_(n>=0) (-v^7)^n epsilon^((7-k)n)
                     prod_(m=0)^(n-1)(1+m epsilon)^k/(n!)^k.
At real epsilon>0 this is S_k((epsilon v)^(7/k)). The new variable z=(768+a)epsilon/(1+a epsilon) ranges over [0,1] and gives
    epsilon=z/(768+a-a z), v=V(1-a z/(768+a)), r=V z/(768+a).
All moving denominators cancel from the individual term recurrence:
    T_n/T_(n-1)=-V^7 z^(7-k) (1+(n-1-a)z/(768+a))^k
                            /[n^k(768+a)^(7-k)].
Thus truncated Taylor coefficients require only multiplication by linear factors, and a shift for lower powers. The derivative vector uses multiplication of the n-th term by (7n)^(falling l)/(7v)^l for l=0,...,6. The only remaining series divisions for derivatives are finite linear-factor inversions.

At j=72 the script applies V^-1 **directly** rather than multiplying a derivative mismatch by a loose matrix norm. First apply the triangular inverse with falling p=3 and divide by a_m. Then use the explicit Lagrange polynomial of section 3: for each j sum the resulting H_{ell+h} with coefficients omega_j^(-ell) binom(6-ell,h) r^h, and multiply by (1-r omega_j)^6/7. This exactly computes U_j. Normalize all quantities by
    M_inf(V)=exp(7 cos(theta)V)/(sqrt(7)(2pi V)^3)>1.
For the dominant mode L_+/M_inf, its normalized complex logarithm apart from the constant phase is
    Delta(z)=-(7(768+a)/z-7a-6) log(1-V omega z/(768+a))
                   -7V omega-3 log(1-a z/(768+a)).
The removable constant cancels, and the series coefficients are the explicit powers in modes(). The analytic magnitude continuation is exp(real coefficient part of Delta), equal to M/M_inf on the real interval. The 28 inequalities certify the positive real and imaginary component bounds M/80 ± (U_j-U^0_j)_{Re/Im} (normalized by M_inf). They imply |U_j-U^0_j|/M<sqrt(2)/80<1/50, hence the requisite weighted z0 bound.

### Exact analytic truncation

For |z|=2, all nodes have 1.47<V<75, 0<a<67, |epsilon|<1/350, |v|<88, |v-V|<13, |r|<150/768<1/5. Use the k-torus integral of prod_i(1-s w_i)^(-1/epsilon), product w_i=-1, where s=(epsilon v)^(7/k). Constant-term expansion gives F_k, with removable epsilon=0; branches of s cancel. For k=7, Re sum_i w_i<=7 cos(theta): if one real part is nonpositive the sum is <=6; otherwise all angles are in (-pi/2,pi/2), sum an odd multiple of pi, and concavity of cosine proves the bound. Expanding -log(1-r w_i) shows the exponential excess over 7cos(theta)V is at most 7*13+(7/2)*88^2/[350(1-150/768)]<188. The scaled derivatives have an additional factor at most [(1+6/350)/(1-150/768)]^6<5 by Leibniz. For k<7, |s|<1/6, |s/epsilon|<=.77|v|; the trivial log-series bound k|s/epsilon|/(1-|s|) gives excess <40. The prefactor of 1/M_inf after removing its exponential is <2^29.

The log mode correction has modulus <191 using the same leading excess bound plus 6|r|/(1-|r|) and 3*2a/(768+a)/(1-2a/(768+a)). Its analytic magnitude continuation has the same bound. At the final node V>74, the Lagrange inverse row norm is at most (1+|r|)^6/7 sum_(ell=0)^6 (1+|r|)^ell; the triangular falling factors have norm <=(1+3/(7|v|))^6 and the rising-factor inverse norm <=(1-6/(7*350))^(-6). The product is <10. Therefore every normalized inequality has complex modulus <2^310 on |z|=2, by the explicit rational exponential checks. Cauchy's estimate makes the Taylor tail after degree 384 <=2^-74 on [0,1].

For the n-sum, bound the absolute 7-th order term by prod_(m=1)^n [88(350+m-1)/(350m)]^7. Lower orders are no larger since |epsilon|m/(1+(m-1)|epsilon|)<=1. Even including the derivative factor (7n)^6 (|v|>1), at n=471 twice this majorant is <2^-260, and all subsequent ratios are <1/2. Inverse multiplication/normalization and the signed combination increase the error by at most 5040*10, and truncating its Taylor series costs at most another factor 2 by Cauchy. The total analytic error is <2^-70.

All coefficients of the finite Taylor polynomial are outward intervals with denominator 2^1536. The Bernstein coefficients b_i=sum_(j<=i) binom(i,j) p_j/binom(384,j) are computed by a Pascal transform of the once-divided interval vector: for k=0,...,383 update i=384,...,k+1 by adding the preceding component. This is exact interval addition after the initial outward divisions. A strict Bernstein lower bound >2^-70 proves positivity on the whole interval; subdivision is allowed but was not required locally. The script certifies all 72 signed edge values and all 28 projected initial-error inequalities. All passed locally. The finite computations are not a formal Lean proof of the analytic bridge.

## 6. Integer seam, finite residual, exact replay

r_j increases since V/(N+.900969 V-6/7) is strictly increasing in V. Phi is strictly increasing to E pi/2 at r=1. At r0,
    beta=atan(V_72 sin(theta)/(N+a_72-V_72 cos(theta))).
As .900969>cos(theta), atan(y)<=y gives Phi(r0)<=7 V_72 sin(theta)-3 theta <73 pi by the exact rational bounds. Thus phase nodes 73,...,E/2 lie strictly after r0. The 72 certified moving signs followed by these alternating signs give E/2 ordered signs and exhaust the full degree by section 1. This proves the infinite range.

For 6<=t<=766 even, [A27's exact GMP finite checker](../sims/shifted_fixed_d_finite27.cpp), blob ce92f9b22a6bfb4511c10fbbfd2fcb4eac25dfad, computes h coefficients from literal finite differences and reciprocity. Floating-point phase nodes merely propose rational radii q/2^36. Integer Horner uses floor divisions at fixed 2^192 scale; each truncation loses <1 scaled unit and |z|<=1, so a value larger in absolute magnitude than the number of coefficients certifies its sign. The sixteen disjoint CI strides begin 6,8,...,36 and cover the entire residual. All four local stride-8 replays starting t=6,8,10,12 and ending at most 766 passed: 381 cases, 441,198 exact signs (111168+109440+110010+110580), zero failures. This completes the finite range.

At t=4,d=7, h has two zeros at 0. Its first half coefficients are
    0,0,6435,6537905,1006376250,52373433750,1243907261245,
    15697409227335,115029913735935,517582618785375,
    1482374029797375,2764051964231415,3397532598223335.
Reflect to formal degree 24. Rational radii q/1000 for
    q=1,496,576,644,704,759,809,857,904,952,1000
give signs +,-,+,-,+,-,+,-,+,-,+ by exact rational Horner, hence 10 roots in (-1,0) and 10 reciprocals, with the double zero accounting for degree 22.

Reproduction: [push test commit 14b7c226](https://github.com/FlareZ123/sniper/commit/14b7c2263a2e4d402777864de514402dd66853d0), [matched Actions run 49473711526](https://github.com/FlareZ123/sniper/actions/runs/49473711526), queued at the final local replay. The two exact Python scripts (2c285cc3d9e82cd2f26bbdbc6ab3405318f910f6 and 6bdfb8120b8c93a814f58d1e89c505eb6b4e767a) and GMP checker are all in that frozen revision. The weighted estimate and denominator-free recurrence apply beyond d=7, but no other line or full original conjecture is claimed here.
