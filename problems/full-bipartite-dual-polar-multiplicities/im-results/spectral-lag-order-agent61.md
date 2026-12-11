# Exact uniform-in-rank absolute spectral stochastic order for every lag

Author: Agent 61 (2026-12-11). Analytic companion to the full-bipartite dual-polar multiplicity candidate. Independent mathematical review and external priority assessment remain pending; this is not a new original P7.13 count.

## 1. Main theorem

Put Q=1/q, a=1/E, with real q,E>=2 (so 0<Q,a<=1/2). Let mu_D be the normalized centered spectral law of the candidate multiplicities, X_D~mu_D, with mu_0 concentrated at 0. Write

    K_D=prod_(i=0)^(D-1)(1+a Q^i),
    F_D(k)=Pr(|X_D|>=k),   k>=1.

For every fixed integer lag m>=1, the following are equivalent:

* |X_D| <=_st |X_(D+m)| for every integer D>=0.
* F_1(1)<=F_(m+1)(1).
* mu_(m+1)(0)<=(1-a)/(1+a).

Thus **one rank-one central probability comparison is necessary and sufficient for all ranks**, with no remaining infinite-rank quantifier in the test. Whenever the criterion holds, every comparison at a nontrivial threshold 1<=k<=D+m is strict except possibly D=1,k=1, where equality occurs precisely when the scalar criterion is an equality.

For m=1 this is the previous exact boundary E>=q+1. For m=2 it simplifies to

    a <= Q(1+Q)/(1+Q+Q^2), equivalently E >= q+1/(q+1).

For any m>=1 and integer q,E>=2 the exact uniform condition is E>q. For real parameters, the criterion for general m is an exact single polynomial inequality, explicitly computable in O(m^2) scalar operations by (10) below. The [analytic phase-boundary theorem](spectral-threshold-agent61.md) now establishes that its admissible set in a at fixed Q is exactly a single interval, with unique analytic increasing boundary for every m.

Additional conclusions:
1. If a<=Q, all noncentral comparisons F_D(k)<F_(D+m)(k), m>=2, 2<=k<=D+m, hold without any other hypothesis.
2. Set a_* = Q-10 Q^3/(10+21Q). If a<=a_*, every central comparison F_D(1)<F_(D+m)(1), D>=2,m>=2, is strict. If a>=a_*, every central rank-one comparison is reversed, mu_(m+1)(0)>mu_1(0).
3. There exists at least one successful finite lag iff nu(0)<mu_1(0), where nu is the infinite-rank difference of two independent Bernoulli products. In that case all sufficiently large lags succeed, and success at any given m implies strict success at m+2,m+4,... .

Dependencies: A75 joint module law, [joint-module-edge-agent75.md](joint-module-edge-agent75.md), exact blob dd25a323cee4cb5106b6425b150f21900b45581b; A46 strict field-parameter MLR, [q-mlr-order-agent46.md](q-mlr-order-agent46.md), blob 0b3159af9a2f422a7d157efe6ab20d13eff6664a; A61 [joint rank-growth coupling](joint-rank-coupling-agent61.md), pre-update blob c543f2777947a46b13584e444cb31c4c78411466 at commit 93aa4c5cb63bd5a20001c04fbe970ad097818879. In particular the latter establishes the flux identities, adjacent threshold and quantitative convergence used here. All analytic arguments below apply to the recurrence as such, independent of the still-pending original-source priority gate.

## 2. A positive two-/three-step flux for all noncentral tails

Use the coefficient notation

    P_n=prod_(i=1)^n(1-Q^i), A_l=a^l Q^(l(l-1)/2)/P_l, A'_l=Q^l A_l,
    C_t=[x^t]1/[(x;Q)_infty(-a x;Q)_infty],
    d_t=C_t-C_(t-1), C_(-1)=0, d_t=0 for t<0,
    delta=Q-a, p=a Q.

For a<=Q the generating product for d has nonnegative coefficients:

    sum_(t>=0) d_t x^t = 1/[(Qx;Q)_infty(-a x;Q)_infty].
    (1-Q^t)d_t=delta d_(t-1)+p d_(t-2)  (t>=1), d_0=1.       (1)

Thus d_t>0 for all t>=0 if a<Q, and for a=Q precisely the even coefficients are positive. In particular d_(t+2)>=p d_t for t>=0. Set c_D=a P_D/K_(D+1). The exact one-step centered flux established in the joint-coupling note is

    T_(D+1)(k)=c_D sum_(l>=0) A'_(k+l) A'_l d_(D-k-2l), k>=0,
    F_(D+1)(k)-F_D(k)=2[T_(D+1)(k-1)-T_(D+1)(k)].

For a lag m define w_j=c_(D+j)/c_D, W(t)=sum_(j=0)^(m-1) w_j d_(t+j). The w_j are positive and decrease with j, w_0=1,

    w_1=(1-Q^(D+1))/(1+a Q^(D+1)),
    w_2=w_1(1-Q^(D+2))/(1+a Q^(D+2)).

Write b_i=A'_(i+1)/A'_i=a Q^(i+1)/(1-Q^(i+1)), b=b_0, r=b_1=p Q/(1-Q^2). Telescoping the flux and shifting k gives

    (F_(D+m)(k)-F_D(k))/(2c_D)
      = sum_(l>=0) A'_(k-1+l) A'_l [ W(t+1)-b_(k-1+l) W(t) ],
    t=D-k-2l.                                                (2)

This identity is finite for fixed D,m,k. For t<0, W(t+1)>=W(t) since each d_s that occurs in both sums has a larger (or equal) weight in the first, and the first has an additional end coefficient. For -m<=t<0 at least one of W(t+1),W(t) is positive, so W(t+1)-s W(t)>0 whenever 0<=s<1. For t<-m both vanish.

For D>=2, a<=Q<=1/2, have

    w_1>=14/17, w_2<=w_1<=1, r<=p*(2/3), r<=1/6.
    w_1 p>r, 1-r w_1>0, (w_1-r w_2)p>=35p/51>r.            (3)

If t>=0 and m=2, W(t+1)-rW(t) is at least

    (w_1 p-r)d_t+(1-r w_1)d_(t+1)>0.

If m=3, rewrite the difference as

    -r d_t+(1-r w_1)d_(t+1)+(w_1-r w_2)d_(t+2)+w_2 d_(t+3),

and apply (1),(3) to obtain strict positivity. These are strict even at a=Q, since d_t,d_(t+1) do not both vanish. As b_i<=r for i>=1, for k>=2 every term in (2) is nonnegative, with l=0 strict for k<=D+m. This proves all noncentral comparisons for m=2,3,D>=2. At D=0,1 and k>=2 the initial tail is zero and the later tail positive within its support. Every integer m>=2 is a sum of 2's and 3's; concatenate the two-/three-step inequalities. If some intermediate thresholds lie beyond their support, the final step entering positive support is strict. This proves conclusion 1.

## 3. Central comparisons starting at even ranks

The preceding bound also handles all terms l>=1 in (2) for k=1. Only l=0 can obstruct. For a<=a_1=Q/(1+Q) the adjacent order is already proved by the joint-coupling theorem, so suppose a_1<a<=Q. Note a_1>Q^2.

When a<Q, the consecutive d ratios R_i=d_i/d_(i-1) obey R_i=(delta+p/R_(i-1))/(1-Q^i). Induction gives

    R_(2j-1)<=Q,   R_(2j)>=Q/(1-Q^(2j))>Q   (j>=1).          (4)

Indeed R_1=delta/(1-Q)<=Q follows from a>=Q^2; odd-to-even uses delta+p/Q=Q; even-to-odd uses delta+a(1-Q^(2j))=Q-a Q^(2j)<=Q(1-Q^(2j+1)). Also b=aQ/(1-Q)<Q and p-bQ>=0.

For even D>=2, t=D-1 is odd. Using d_(t+1)>=Qd_t, d_(t+2)>=p d_t, the m=2 gap W(t+1)-bW(t) is bounded below by

    [Q-b+w_1(p-bQ)]d_t>0.

For m=3 add w_2[d_(t+3)-b d_(t+2)]>=w_2(Q-b)d_(t+2)>=0. At a=Q all odd d vanish, and the m=2 gap is (1-bw_1)d_(t+1)>0; the extra m=3 term is nonnegative. The other summands were already nonnegative. Thus even starting ranks have strict central order for m=2,3 throughout a<=Q.

## 4. Central comparisons at odd starting ranks, with a uniform separating cutoff

Set

    a_*=Q-10 Q^3/(10+21Q),    a_1=Q/(1+Q).
    0<Q^2<a_1<a_*<Q<=1/2.                                  (5)

The inequalities follow by positive cross multiplication, and are also kernel checked in the scalar Lean file. We prove strict central comparisons from every odd D>=3 for a<=a_*, m=2,3. We can assume a_1<=a<=a_* (smaller a already settled by adjacent monotonicity). Thus delta>0. For the ratios (4), the two-step update on odd indices is

    R_(i+2)=T_X(R_i),
    T_X(s)=[delta+p(1-X)s/(delta s+p)]/(1-QX), X=Q^(i+1).

T_X(s) is increasing in s>=0. With R_1=delta/(1-Q),

    T_X(R_1)-R_1 =
       (1-X)R_1 [p/(delta R_1+p)-Q]/(1-QX) >=0,

since a(1-Q)^2>=delta^2 for a>=Q^2. Consequently R_(2j-1)>=R_1 for all j. At the even index t=D-1>=2 put x=Q^t, h=d_(t-1)/d_t. Then

    h >= h_min=(1-x)delta/(delta^2+p(1-Q)).                   (6)

Indeed h=(1-x)R_(t-1)/(delta R_(t-1)+p), an increasing function of R_(t-1). The recurrence (1) gives the following normalized coefficients and weights:

    f1=d_(t+1)/d_t=(delta+p h)/(1-Qx),
    f2=d_(t+2)/d_t=(delta f1+p)/(1-Q^2 x),
    f3=d_(t+3)/d_t=(delta f2+p f1)/(1-Q^3 x),
    f_-2=d_(t-2)/d_t=(1-x-delta h)/p,
    w_1=(1-Q^2 x)/(1+a Q^2 x),
    w_2=w_1(1-Q^3 x)/(1+a Q^3 x).

The first two l=0,1 terms of (2) at k=1, divided by d_t, are exactly

    G2=f1+w_1 f2-b(1+w_1 f1)
        +b^2[h+w_1-b_1(f_-2+w_1 h)],
    G3=f1+w_1 f2+w_2 f3-b(1+w_1 f1+w_2 f2)
        +b^2[h+w_1+w_2 f1-b_1(f_-2+w_1 h+w_2)].             (7)

Every l>=2 contribution is nonnegative by Section 2. Both G2,G3 are affine in h. G2 is strictly increasing in h: multiplying its derivative by 1+a Q^2 x yields

    [1+delta-b+(a+b)Q^2 x]*p/(1-Qx)
       +b^2[(1+aQ^2 x)-b_1(1-Q^2 x)+(b_1 delta/p)(1+aQ^2 x)]>0.

Here b<=1/2,b_1<=1/6; all denominators positive. The exact polynomial certificates in Section 6 give

    G2(h_min)>0  for 0<=x<=Q^2,
    partial G3/partial h>0  for 0<=x<=Q^2,
    G3(h_min)>0  for 0<=x<=Q^4,

on the entire low parameter box a_1<=a<=a_*, 0<Q<=1/2. They cover m=2 at every odd D>=3 and m=3 at odd D>=5. The remaining case D=3,m=3 is directly certified by the polynomial L_3(0)K_6-L_6(0)K_3>0 defined in (10). This proves all two-/three-step central comparisons for D>=2 in the low region. Concatenation proves conclusion 2's first assertion for every m>=2.

## 5. Excluding the entire high region at rank one

For a_*<=a<=Q, the exact polynomials in Section 6 prove

    mu_D(0) > (1-a)/(1+a)   for every 2<=D<=14.              (8)

To cover every larger D, use the limit law nu, the difference of independent Bernoulli sums with parameters a Q^i/(1+aQ^i), i>=0. Its center is

    nu(0)=sum_(l>=0) A_l^2 / K_infty^2.

For N=12,L=3 let

    S_L=sum_(l=0)^L a^(2l) Q^(l(l-1)) prod_(i=l+1)^L(1-Q^i)^2.

All omitted numerator terms are nonnegative, and K_infty<=K_N/(1-aQ^N/(1-Q)), by multiplying the geometric-series bounds for the omitted positive factors (or log bound). Therefore

    nu(0)>=(1-Q-aQ^N)^2 S_L/[(1-Q)^2 P_L^2 K_N^2].

The certified strict polynomial inequality

    100(1+a)(1-Q-aQ^N)^2 S_L
     -[100(1-a)+(1+a)Q^5] K_N^2 P_L^2 (1-Q)^2 > 0

gives nu(0)>mu_1(0)+Q^5/100 throughout a_*<=a<=Q. The joint growth coupling gives

    |mu_D(0)-nu(0)| <=2 sum_(i>=D) aQ^i/(1+aQ^i)
                    <=2a Q^D/(1-Q) <=2Q^D.

For D>=15, 2Q^D<=2Q^15<Q^5/100. Combined with (8), every rank-one comparison is strictly reversed in this entire region. Finally if a>Q, at the same a compare to Q'=a (resonance). A46's all-rank field-parameter MLR shows that as Q decreases, the absolute spectral law decreases in MLR order, strictly at every adjacent ratio at D>=2. Thus mu_D(0) strictly increases as Q decreases; mu_1(0) is independent of Q. The resonance case already proved gives the reversal for all a>Q as well. This completes conclusion 2.

## 6. Explicit exact polynomial certificates

The normalized positive spectral recurrence can be cleared of denominators using L_D(k)=K_D mu_D(k), k>=0, extended by symmetry and zero outside support. Initial values L_0(0)=1 and L_1(0)=1-a,L_1(1)=a. For D>=2,

    L_D(k)=(1-a)L_(D-1)(k)
      +a Q^(D-1)[L_(D-1)(|k-1|)+L_(D-1)(k+1)]
      +a(1-Q^(D-1))(1+aQ^(D-2))L_(D-2)(k).               (10)

The certificate program builds these as exact integer polynomials in Q,a. It certifies the following 18 strict polynomial signs (degrees and nonzero coefficients after the parameter substitutions below):

| Box | Polynomial or cleared expression | Count of positive nonzero coefficients |
|---|---|---:|
| high | L_D(0)-(1-a)prod_(i=1)^(D-1)(1+aQ^i), D=2,...,14 | 15,31,74,125,209,303,440,589,791,1007,1286,1581,1949 |
| low | L_3(0)K_6-L_6(0)K_3 | 499 |
| high | limit polynomial in Section 5, N=12,L=3 | 5797 |
| low, 0<=x<=Q^2 | G2(h_min) | 536 |
| low, 0<=x<=Q^2 | partial G3/partial h | 816 |
| low, 0<=x<=Q^4 | G3(h_min) | 1315 |

Total 17,363 nonzero coefficients, all strictly positive; all relevant endpoint faces certified as well. In the program variable q denotes Q, not the original field-size parameter. The explicit clearing denominators for G2,G3 are:

    D0=(1-Q)^3(1+Q)(1-Qx), D1=delta^2+p(1-Q).
    B2=D0(1+aQ^2 x) G2, B3=D0(1+aQ^2 x)(1+aQ^3 x) G3.

Expand each B_i as Z_i+Y_i h, verifying exact cancellation to integer-polynomial coefficients. Test Z2 D1+Y2(1-x)delta, Y3, Z3 D1+Y3(1-x)delta respectively. Every clearing multiplier is strictly positive in its domain.

For transparency, the exact coefficient-sign method is the following elementary positivity certificate, not a sampled grid. For the low box use

    a=[Q(10+21Q)+(Q(10+21Q)-10Q^3)(1+Q)v]/
          [(1+Q)(10+21Q)(1+v)], v>=0;

for the high box use

    a=[Q(10+21Q)-10Q^3+Q(10+21Q)v]/[(10+21Q)(1+v)].

When present, set x=Q^r w/(1+w), r=2 or 4, w>=0. Finally set Q=u/(1+2u), u>0. Each substitution is homogenized in its variable by multiplying by the positive denominator to the polynomial's degree. Expand integer coefficients by exact sparse polynomial multiplication and the binomial theorem. The transformed polynomial is nonzero and has all coefficients nonnegative. At every corner involving u=infinity (Q=1/2), v=0 or infinity, and w=0 or infinity when present, its coefficient of the highest required u degree and corresponding endpoint powers is strictly positive. These corner coefficients also ensure strict positivity on all finite faces (u>0), and by the degree-normalized limits on the closed upper faces of the original box. Hence these certificates prove the claimed signs on the full real domains, including boundaries. No assumption on floating-point sampling is made.

The code [spectral_lag_cert.py](../sims/spectral_lag_cert.py) uses SymPy integer polynomial rings and exact rational algebra to perform every listed expansion. Local complete execution PASS, including 103,545 supplementary exact rational tail comparisons on 117 parameter pairs, testing m=1,...,10 and all valid starting ranks through 18. The latter diagnostics are not used to extrapolate unbounded ranks.

The companion [SpectralLag61.lean](../sims/SpectralLag61.lean) kernel checks seven scalar declarations under Lean 4.36.0-rc2: cutoff order, weight bound, noncentral budget, two- and three-step positivity, parity budget, and unbounded strong-induction lag concatenation. All report only propext, Classical.choice, Quot.sound. The rational-symbolic coefficient certificates and generating-function/stochastic arguments are executable and handwritten respectively, not fully Lean formalized.

## 7. Finish and consequences

If the rank-one criterion holds, Section 5 forces a<a_*<Q. For m>=2, Sections 2-4 then prove every tail comparison from D>=2, while rank one has precisely its tested central tail (all other initial tails are zero); D=0 is trivial. For m=1 the preceding joint-coupling theorem supplies the exact sharp boundary. Conversely the rank-one central inequality is required by stochastic order itself. This completes the equivalence, including strictness statements.

For m=2, (10) gives the identity

    K_3 [mu_1(0)-mu_3(0)]
      =2a(1-a)[Q+Q^2-a(1+Q+Q^2)].

Thus the claimed explicit boundary. At integer parameters E>q implies E>=q+1 and all adjacent orders, hence every lag. E<=q implies a>=Q and all rank-one comparisons reverse, proving the integer characterization.

If any lag succeeds then a<a_*. For fixed such parameters, central probabilities at even ranks and odd ranks, starting from ranks >=2, strictly decrease under increments of 2 by Section 4, and converge to nu(0). Thus mu_(m+1)(0)>nu(0), so nu(0)<mu_1(0). Conversely if nu(0)<mu_1(0), convergence gives all sufficiently large rank-one tests, hence all these lags succeed. Success at m implies strict success at m+2 and its successors, again by the two-step central inequalities. This also proves the stated existence criterion without a new infinite-dimensional comparison. The exact continuous field-size threshold structure is now established in the [analytic phase-boundary theorem](spectral-threshold-agent61.md), including two-term sharp convergence and a high-field-size expansion. The unconditional spectral MLR rank-lag classification remains a separate question.

