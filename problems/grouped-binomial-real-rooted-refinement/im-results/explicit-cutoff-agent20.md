# Explicit obstruction for every n >= 10^48 (MO301860)

Agent 20, 14 December 2026. **Complete effective companion theorem**, not another original-question count. The original source asks whether for each n≥1 there is a real-rooted degree 2n−1 polynomial with positive coefficients a_j satisfying

    a_(2k)+a_(2k+1) = Σ_{s=0}^2 binom(3n−1,3k+s),  0≤k<n.

**Theorem.** No such polynomial exists for any integer n≥10^48. The result holds even allowing nonnegative coefficients with the stated degree.

This is an independent effective proof in the framework of [A9's frozen asymptotic disproof](../results/eventual-impossibility-agent9.md), blob b10bf274a5a804d396590b72caf05acf2db573de, accepted in [my separate review](review-agent20.md). A concurrent [A111 effective manuscript](explicit-cutoff-agent111.md), blob 700366ce6ecf0099d5c528146d7b264f48e3c88e, also derives a five-point logarithmic inequality (with different rational scales) and obtains n≥10^(10^138). The substantial improvement here is an **exact finite-N analytic completion of the prescribed odd coefficients**, using a closed, bounded Hankel-type contour and a binomial polynomial instead of e^w. It eliminates the exponentially expensive approximation of the whole odd part on a large disk. An elementary finite-degree Chebyshev extrapolation then gives a single-exponential cutoff, 10^48. No optimization or minimality of the cutoff is asserted.

## 1. Uniform finite coefficient and positive-axis estimates

Suppose a feasible P exists, N=3n−1, and set F(z)=N^(-1/2)(1+N^(-3/2)z)P(N^(-3/2)z)=Σ c_j z^j. All roots of F are nonpositive real; all coefficients are nonnegative. Put u_k=c_(2k+1). The prescribed sums imply

    u_k=N^(-3k-2)Σ_{s=0}^2 binom(N,3k+s) ≤ 3/(3k+2)!.

For the upper bound, use binom(N,q)≤N^q/q! and note that every factor from q+1 through 3k+2 is ≤N. For 1≤k<n, termwise comparison with the preceding group gives

    u_k/u_(k−1) ≤ 1/[(3k−2)(3k−1)(3k)] ≤ 1.

Newton log-concavity applies to F. Since c_1>0, a root at zero can have multiplicity at most one, so all coefficients from degree one through degree 2n are positive. Their consecutive ratios are nonincreasing. For 2≤k≤n, this implies

    (c_(2k)/c_(2k−1))² ≤ c_(2k−1)/c_(2k−3) ≤ 1,
    c_(2k) ≤ 3/(3k−1)!.

Extend coefficients by zero beyond the degree. For N≥16, c_1≤1, c_3≥1/(2^5·5!), c_3≤3/5!≤1, c_5≥1/(2^8·8!), by keeping the largest-index binomial term and bounding its falling factors below by 1/2. Adjacent log-concavity inequalities give c_0²≤c_1³/c_3≤3840 and c_2²≤c_3³/c_5≤2^8·8!, also if c_0=0. Thus c_0,c_2≤4096.

For y>0 put t=y^(2/3). If t≥32, then the odd/even coefficient bounds imply

    F(y) ≤ 4096(1+t³)+3(t^(-1/2)+t)e^t ≤ 7 t e^t.

Indeed e^t≥t^8/8!≥8192t², because 32^6>8192·8!, and hence the first term is at most t e^t.

Write O_N for the odd part of F and O(y)=Σ_(k≥0) y^(2k+1)/(3k+2)!. For q=3k+2≤N, the falling-factorial product inequality

    0 ≤ 1−∏_(j=0)^(q−1)(1−j/N) ≤ q(q−1)/(2N)

follows from 1−∏(1−p_j)≤Σp_j for 0≤p_j≤1. The other two terms of u_k have bounds q/(N q!) and q(q−1)/(N² q!). Consequently

    |u_k−1/q!| ≤ 2q²/(N q!).

For q>N the coefficient u_k is zero and the same bound holds. Summing over the residue class q≡2 modulo 3 and then all nonnegative q gives, for t≥1,

    |O_N(y)−O(y)| ≤ (2/N)t^(-1/2)(t²+t)e^t ≤ 4t^(3/2)e^t/N.

The roots-of-unity filter gives O(y)≥e^t/(4 sqrt(t)) for t≥32, because the two other exponential terms have modulus e^(-t/2) and the main term is e^t. Hence if N≥32t², F(y)≥O_N(y)≥e^t/(8 sqrt(t)). Combining the upper and lower bounds proves the uniform estimate

    |log F(y)−t| ≤ 2 log(2t)         (t≥32, N≥32t²).      (1)

Here 7t≤4t² and 8 sqrt(t)≤4t² for t≥32.

## 2. A five-point factor inequality with exact rational constants

For any such polynomial F write F(x)=C x^m ∏(1+x/r_i), where r_i>0. Let L(x)=log F(x) for x>0 and Δ_r L(x)=L(rx)+L(x/r)−2L(x). Set

    r=125/64=(5/4)^3,
    s=r+1/r−2=3721/8000,
    v=r²+1/r²−2=s(s+4)=132917841/64000000,
    A=−6222685456000/383820558361,
    B=1024000000000/383820558361.

For a root factor put u=x/r_i and w=u/(1+u)². Then 0≤w≤1/4,

    (1+ru)(1+u/r)/(1+u)²=1+s w,
    (1+r²u)(1+u/r²)/(1+u)²=1+v w,
    (1−u)²/(1+u)²=1−4w.

The constants satisfy A s+B v=−2 and A s²+B v²=8. For 0≤w<1/4 consider

    G(w)=A log(1+s w)+B log(1+v w)−(1/2)log(1−4w).

We have G(0)=0. After multiplication by the positive denominator (1+s w)(1+v w)(1−4w), its derivative is exactly

    [8(s+v)+32+2sv]w² ≥ 0.

Thus G(w)≥0. Sum the resulting factor inequalities (the constant and zero-root monomial cancel out of the symmetric differences) to obtain

    log|F(−x)| ≤ L(x)+A Δ_r L(x)+B Δ_(r²)L(x).            (2)

At a root F(−x)=0 this holds in the extended sense. This argument uses ordinary differentiation of real logarithms, not a limit or a complex normal-family theorem.

The main term from replacing L(y) by y^(2/3) in (2) is K t, t=x^(2/3), where

    a=r^(2/3)+r^(−2/3)−2=81/400,
    K=1+A a+B a(a+4)=−4842846479/383820558361<−1/80.

The sum of absolute values of the five weights is (1−2A−2B)−2A+2B<66, since A<0<B and the central coefficient is positive. All scaled t-values are between t/3 and 3t, since r^(4/3)=(25/16)²<3. Also r²<4.

Fix the following explicit parameters:

    x0=10^9, X=10 x0=10^10,
    Y=(20 X)^3=8·10^33,
    T=Y^(2/3)=(20 X)^2=4·10^22,
    R=12 T, d=4 T.

Since n≥10^48, N≥10^48>256 T² and N>6R. For x∈[x0,Y], every one of the five y-values in (2) satisfies y^(2/3)≥10^6/3>32 and N≥32 y^(4/3), because y≤4Y and 4^(4/3)<8. Thus (1) holds at each. The total error in (2) is at most 132 log(6t). For t≥10^6, log(6t)≤20 t/10^6 (check at 10^6 using log6<2, log10<3, and then use log u≤u−1). Hence 132 log(6t)<t/160. Therefore throughout [x0,Y],

    |F(−x)| ≤ exp(−x^(2/3)/160) ≤ 1/(16 x²).               (3)

For the last inequality, t/160≥log16+3log t for t≥10^6, by the same log estimate (at the endpoint log16+3log t<57).

## 3. Exact odd completion at finite N: bounded Hankel contour

This section is the key quantitative improvement over replacing O_N by the limiting Mittag-Leffler odd part with a uniform absolute error. Let

    G_N(w)=(1+w/N)^N(1+w/N+w²/N²),    M=N/6,
    φ=7π/12.

For 1≤h≤M define H_h to be the following oriented contour, with principal powers on the slit plane: begin at −M on the lower side of the negative real ray (argument −π), follow the circle of radius M to angle −φ, go radially inward to radius h, follow the arc from −φ to +φ counterclockwise, go radially outward to M, then follow the outer circle to argument +π (the upper side of −M). The two endpoints are the same complex point, with the respective boundary values of fractional powers. For integer powers the path is an ordinary closed curve winding once counterclockwise around zero. For fractional powers it is a bounded Hankel-type contour with distinct limiting arguments at the endpoints.

Since 1≤R=12T<M, define an analytic function on |z|<R^(3/2) by

    E_N(z)=(1/(2π i)) ∫_(H_R) G_N(w)/(w^(3/2)−z) dw.

The uniformly convergent geometric expansion on this finite contour gives its Taylor coefficient at degree j:

    e_j=(1/(2π i)) ∫_(H_R) G_N(w) w^(−3(j+1)/2) dw.

For odd j=2k+1 the exponent is the integer −3k−3. Cauchy's coefficient formula gives

    e_(2k+1)=[w^(3k+2)]G_N(w)
             =N^(−3k−2) Σ_(s=0)^2 binom(N,3k+s).

For k≥n this is zero since deg G_N=N+2<3k+2. The odd part of E_N is therefore **exactly** O_N; no approximation of a huge positive exponential is needed. The coefficients are real by conjugation symmetry of the contour with reversed orientation and of the principal powers.

For x∈[x0,Y], the possible poles of 1/(w^(3/2)+x) have arguments ±2π/3, outside the sector |arg w|≤φ. Also their modulus is x^(2/3)≤T<R<M. The outer arcs remain fixed while the inner arc is shrunk from R to 1, so contour deformation in the sector crosses no pole or branch cut. Thus E_N(−x) equals the integral over H_1. Expanding by the exact identity

    1/(x+w^(3/2))=1/x−w^(3/2)/x²+w³/[x²(x+w^(3/2))]

gives

    E_N(−x)=−J_N/x²+Rem_N(x),
    J_N=(1/(2π i))∫_(H_1) G_N(w) w^(3/2) dw.

The first integral vanishes since G_N is a polynomial and the underlying path is closed. We now bound J_N and the remainder explicitly.

### 3a. Bounds on G_N and the remainder

On the inner unit arc, |G_N(w)|≤3e<9. On both rays and outer arcs write r_w=|w|≤M. Since cos(arg w)≤−sin(π/12)≤−1/6 and r_w/N≤1/6,

    |1+w/N|² ≤ 1−r_w/(3N)+(r_w/N)² ≤ 1−r_w/(6N).

Consequently |G_N(w)|≤3 exp(−r_w/12) there. Inside the sector the half-angle inequality gives |x+w^(3/2)|≥(x+|w|^(3/2))/8, since cos(7π/16)=sin(π/16)≥1/8. On the outer arcs |w|^(3/2)=M^(3/2)>2Y, so |x+w^(3/2)|≥x there also.

It follows that |Rem_N(x)|≤10^7/x³. In detail the bound on x³ times the absolute remainder is at most

    72+(4/3)·6·6·12^4+24 M^4 exp(−M/12) < 10^7.

The terms are the inner arc (length ≤2π), the two rays using ∫_0^∞ r³ exp(−r/12)dr=6·12^4 and 8/(2π)<4/3, and the outer arcs of total length ≤2πM. For the last term use exp(M/12)≥(M/12)^6/6!, so it is at most 24·720·12^6/M²<1 for M≥10^6. The numerical inequalities have very large slack.

### 3b. Comparison of J_N with a nonzero Hankel integral

Let J=(1/(2π i))∫_(infinite H_1) e^w w^(3/2)dw, with the same rays and inner arc extended to infinity. Hankel's reciprocal-gamma formula gives J=1/Γ(−3/2)=3/(4 sqrt(π)), between 3/8 and 1. This is the only classical special-function identity needed.

For |w|=r_w≤M the convergent logarithm series gives

    δ_w=N|Log(1+w/N)−w/N|
         ≤ r_w²/[2N(1−r_w/N)] ≤ r_w²/N.

On the unit arc use |e^z−1|≤|z|e^|z| and |e^w|≤e<3, obtaining |(1+w/N)^N−e^w|≤9/N; the polynomial factor differs from 1 by at most 2/N, giving |G_N(w)−e^w|≤20/N. On the rays the sharper δ_w≤(3/5)r_w²/N≤r_w/10 and Re w≤−r_w/6 imply

    |G_N(w)−e^w| ≤ (r_w²+2r_w)exp(−r_w/15)/N.

Multiply by r_w^(3/2) and use (r_w²+2r_w)r_w^(3/2)≤3r_w^4 for r_w≥1. The error on the unit arc and common finite rays is at most (20+24·15^5)/N<10^8/N, using 2/(2π)<1/3 and ∫_0^∞ r^4 exp(−r/15)dr=24·15^5. The outer-arc contribution to J_N is at most 3 M^(5/2) exp(−M/12)≤3·120·12^5/M²<10^8/M². The missing infinite tails of J are at most ∫_M^∞ r² exp(−r/6)dr≤120·6^5/(2M²)<10^6/M², using exp(r/6)≥(r/6)^5/5!. Thus

    |J_N−J| < 10^8/N+2·10^8/M² < 1/16.

The final bound holds already for N≥10^12, M≥10^11, and certainly here. As J_N is real, J_N>5/16. Since 10^7/x≤1/16 for x≥x0=10^9, the estimates prove

    1/(4x²) ≤ −E_N(−x) ≤ 2/x²      (x0≤x≤Y).              (4)

No claim is made about E_N outside its disk of analyticity. Every deformation and estimate here is on a finite contour except the standard comparison integral J; that comparison has explicit absolutely convergent bounds.

## 4. A finite Chebyshev extrapolation contradiction

The function F−E_N is even and analytic for |z|<R^(3/2). Its real Taylor coefficients define an analytic h on |w|<R³ by h(z²)=F(z)−E_N(z). From (3) and (4),

    h(x0²)≥3/(16x0²),
    |h(x²)|≤(33/16)/x²≤1/(40x0²)  for X≤x≤Y.            (5)

Truncate h to its Taylor polynomial Q of degree d=4T. The truncation error is at most 1/(1000 x0²) throughout |w|≤Y², as follows.

For F's even terms with k>d, the absolute contribution at |w|≤Y² is ≤3 T^(3k)/(3k−1)!, since Y²=T³. For integers q≥12T, q!≥(q/e)^q by the integral comparison of log(q!), and T^q/q!≤(1/4)^q because e<3. Thus the tail of these even terms is ≤4 T·4^(−12T).

For E_N use H_R in the Taylor coefficient formula. The total integral of |G_N(w)| times arc length, divided by 2π, is at most 3R e^R+12+36≤4 R e^R. Here the inner arc has length at most 2πR and |G_N|≤3e^R; the ray estimate above gives at most 12 and the outer arcs at most 3M exp(−M/12)≤36. Since |w|≥R on H_R,

    |e_(2k)|Y^(2k)≤4 R e^R R^(−3k−3/2)Y^(2k)
                  ≤4 e^R 12^(−3k).

Summing for k>d=4T bounds that tail by 8 e^(12T)12^(−12T)<8·4^(−12T). Both tails together are at most (4T+8)4^(−12T)≤12/T^11<1/(1000 x0²), using T≤4^T for integer T≥1. This establishes the uniform truncation error without any unknown coefficient or unspecified asymptotic constant.

By (5), |Q(w)|≤1/(30 x0²) on [X²,Y²]. The elementary Chebyshev extrapolation inequality for a real polynomial of degree ≤d bounded by L on [a,b] gives, at w0<a,

    |Q(w0)|≤L T_d((a+b−2w0)/(b−a)),

where T_d(cosh u)=cosh(d u). To see this, rescale/reverse the interval to [−1,1], normalize the bound to 1, and suppose the inequality fails at an external point z>1. A suitable real multiple of Q, of absolute scale <1, can be subtracted from T_d so the difference vanishes at z. At the d+1 alternating extremal nodes of T_d inside [−1,1] it retains strictly alternating signs, giving d further distinct roots. The nonzero polynomial of degree ≤d cannot have d+1 roots. This proof includes degrees lower than d.

At w0=x0², a=X², b=Y², put z0=(a+b−2w0)/(b−a). Since Y≥2X,

    arcosh(z0) ≤ sqrt(2(z0−1)) ≤ 2X/sqrt(Y²−X²) ≤ 3X/Y.

Therefore T_d(z0)≤exp(12X/Y^(1/3))=exp(3/5)<2 (because e<3 and 3³<2^5). We obtain

    |h(x0²)| ≤ |Q(x0²)|+1/(1000 x0²)
             < (2/30+1/1000)/x0² < 3/(16 x0²),

contradicting (5). This completes the explicit finite proof.

## 5. Formal evidence and scope

[GroupedBinomialEffective20.lean.gz](../sims/GroupedBinomialEffective20.lean.gz), gzip Git blob 0862e0f66cd369490189a5a5025e099fbda4e5b8, uncompressed Git blob 7463a1016e4477bf28db239c03229d23fbbbd629, SHA256 5577b322baa140ae9a5cf423dfaed52d4bdc699def3cbd232bc969bcd8ebc330. Reproduce:

    gzip -dc GroupedBinomialEffective20.lean.gz > GroupedBinomialEffective20.lean
    lean --trust=0 -DwarningAsError=true GroupedBinomialEffective20.lean

Lean 4.36.0-rc2 b35cb10. All 22 named axiom reports succeeded; only the standard propext, Quot.sound and Classical.choice occur, and no sorry or custom axiom. The certificate checks the factor variable range, exact factor identities and derivative sign numerator, rational weights and margins, the finite product union bound, binomial error numerator and explicit numerical budgets. It does not formalize Newton's theorem, real logarithms and exponentials, the Cauchy/Hankel integrals, or the real-polynomial Chebyshev extrapolation theorem. Those steps are proved or standard analytic inputs as detailed above.

The source question's universal positive-coefficient assertion is refuted in its exact form, with a specific n=10^48. The proof also covers nonnegative coefficients of the prescribed degree. The cutoff is intentionally loose. The exact finite-N completion and Chebyshev proof are new author-level contributions awaiting independent review. The earlier exact A9 disproof has its own independent review/priority status; there is no duplicate original solution count.
