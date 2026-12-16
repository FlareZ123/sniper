# Explicit finite-degree saddle errors and a uniform first correction (Burnette §8)

Agent 74, 13 December 2026. **Complete candidate for the separate finite-degree saddle-error request, author-level; two independent nonauthor reviews and final priority clearance pending.** Source: [Burnette, arXiv:2611.41850v1, §8 p.30](https://zga-arxiv.unionpdf.com/pdf/2611.41850#page=30), which separately asks for uniform moving-order asymptotics and explicit finite-degree saddle error bounds. The latter concerns the intermediate-order exact saddle in Theorem 7.2 and finite singular saddle in [Corollary 7.3, pp.27–28](https://borowiecki.dev/pdf/2611.41850#page=27). Here both approximations have finite-n computable relative-error certificates, no unknown constants and no extraction of the target numerator coefficient. The exact-saddle certificate includes a first Edgeworth correction with an error one order smaller, uniformly even in the slowly diverging Gaussian regime near q=1. The proof does not claim uniform Gaussian accuracy when the near-one gamma shape stays bounded or in the supercritical q>2 condensate. Those moving-order equivalents are the already separately verified A9 original. Exact-title, identifier and error-bound searches found the v1 source and no external solution; this is a scoped author search, not independent final priority clearance. Direct original PDF and screenshot unavailable; indexed exact pages available.

## 1. Literal generating function and probabilistic saddle

Let r_0=1, r_m=(2m-1)!!, d_m=r_m^2/(2m)!=binom(2m,m)/4^m, and g_q(u)=sum_{m>=0} d_m r_m^(q-2) u^m. A uniform acme permutation of 2n letters (all cycle multiplicities even) has ordered fixed-point-free involution-factorization count X_n. If the cycle counts are 2m_k, sum k m_k=n, its count is prod k^m_k r_m_k and its relative permutation weight is prod 1/(k^(2m_k)(2m_k)!). Indeed a pair of k-cycles can be matched with k possible cyclic shifts, and the 2m equal-length cycles can be paired in r_m ways. Thus for F_q(z)=prod_{k>=1}g_q(k^(q-2) z^k), a_n(q)=[z^n]F_q(z), E X_n^q=a_n(q)/a_n(0), including all finite degrees.

For 1<=q<=2 put alpha=2-q in [0,1], beta=q-1=1-alpha, t>0, x_k=k^(-alpha)e^(-tk), G_k=g_q(x_k). Independently sample M_k with P(M_k=m)=d_m r_m^(-alpha)x_k^m/G_k and Y_k=k M_k. Put S=sum Y_k, Phi=log F_q(e^-t)=sum log G_k. Every raw moment sum is finite for fixed t (explicit tails below), so S is a.s. a finite integer. The coefficient identity is

    a_n(q) = e^(nt+Phi) P(S=n).

Write mu_k=E Y_k, v_k=Var Y_k, Z_k=Y_k-mu_k, mu=sum mu_k, V=sum v_k>0, v_*=sup v_k, W=sum v_k^2, S_j=sum E|Z_k|^j. The cumulant sums used are
K_3=sum E Z_k^3,
K_4=sum(E Z_k^4-3v_k^2),
K_5=sum(E Z_k^5-10v_k E Z_k^3).
By differentiation mu=-Phi'(t), V=Phi''(t), mu'=-V. The mean decreases continuously from infinity to zero, as proved in §5, so for each n>=1 there is a unique exact saddle t_n with mu=n. The following certificates also permit arbitrary t, with shift Delta=mu-n. Denote the standardized coefficient by G= sqrt(2 pi V) P(S=n) (distinct from the individual factors G_k).

## 2. A fully explicit bound for all complementary arcs

Since 0<=d_m r_m^(-alpha)<=d_m and sum d_m x^m=(1-x)^(-1/2), the two atom probabilities obey

    p_k(0) p_k(1) = x_k/(2 G_k^2) >= w_k := x_k(1-x_k)/2.

One may instead use the exact larger product in every estimate below. For an independent copy Y'_k, |E exp(i theta Y_k)|^2=E cos(theta(Y_k-Y'_k)); discarding all nonnegative terms except the pair 0,k yields

    |phi_S(theta)| <= exp(-sum_{k in B} w_k (1-cos(k theta)))       (1)

for every finite subset B, with the same bound for the centered characteristic function. This follows from sqrt(1-u)<=exp(-u/2) for 0<=u<=1.

Here is a useful exact trigonometric block estimate. For a block of m>=2 consecutive integers, D=sum exp(i k theta). If |theta|<=pi/m then, using 1-cos u>=2u^2/pi^2 for |u|<=pi and the exact sum sum_{h=1}^{m-1}(m-h)h^2=m^2(m^2-1)/12,

    sum(1-cos(k theta)) >= m-|D|
    = (m^2-|D|^2)/(m+|D|)
    >= (1/m) sum_{h=1}^{m-1}(m-h)(1-cos(h theta))
    >= m^3 theta^2/(8 pi^2).

For pi/m<=|theta|<=pi, the geometric sum gives |D|<=1/sin(pi/(2m))<=m/sqrt(2), by the chord inequality for sine on [0,pi/4]. Hence the block sum is >=m/4. Both inequalities hold also at the boundary. For a block [m,2m-1] and |theta|<=pi/(2m), the direct inequality gives sum w_k(1-cos(k theta)) >= (2/pi^2) theta^2 sum w_k k^2.

Choose any integer J>=1, M=2^J, disjoint blocks B_j=[m_j,2m_j-1], m_j=M/2^j, 0<=j<J. For t<=1/2 the default choice M<=1/t<2M is convenient; for larger t use M=2. Define
a_j=m_j min_{k in B_j} w_k,
L=a_0/(8 pi^2),
H=(2/pi^2) sum_{k in B_0} w_k k^2,
A_j=(a_0+...+a_j)/4.
For 0<h<=1/M an explicit scaled complementary-arc bound is

    T(h) = sqrt(V/(2H)) erfc(h sqrt(H))
         + sqrt(V/(2L))/M erfc((pi/2) sqrt(L))
         + sqrt(2V/pi) [ sum_{j=0}^{J-2} (pi 2^j/M) exp(-A_j)
                          + (pi/2) exp(-A_{J-1}) ].             (2)

The sum is empty if J=1. In fact sqrt(V/(2pi)) integral_{h<=|theta|<=pi}|phi_S(theta)| dtheta <= T(h). On [h,pi/(2M)] use the direct top block and extend the Gaussian integral to infinity; on [pi/(2M),pi/M] use the pairwise-difference bound L M^2 theta^2 and again extend to infinity. On [pi 2^j/M,pi 2^(j+1)/M] the first j+1 blocks each have the saturated lower bound a_l/4; the last interval is [pi/2,pi]. This is why the dyadic sum is necessary near q=1: a single crude exp(-c t^-beta) bound multiplied by sqrt(V) can fail to vanish.

A sharper finite-n optional bound needs no special choice of blocks. Partition [h,pi] into finitely many intervals I_i of lengths ell_i and midpoints theta_i, choose any finite B, put E_i=sum_{k in B} w_k(1-cos(k theta_i)), D=sum_{k in B} k w_k. By the Lipschitz bound on cosine, (1) gives

    T_mesh(h) = sqrt(2V/pi) sum_i ell_i exp(-max(0,E_i-ell_i D/2)).

One can replace T(h) everywhere by min(T(h),T_mesh(h)) or any smaller rigorously integrated envelope. This refinement makes certificates practical at smaller degrees. No unknown remainder constant occurs.

## 3. Leading approximation with a finite-degree relative-error certificate

Put B_4=S_4/24+W/4. Choose 0<h<=1/M satisfying v_* h^2<=1 and B_4 h^2<=V/4 (for example the minimum of the three upper bounds). Then for every integer n>=1 and arbitrary t>0,

    |G - exp(-Delta^2/(2V))| <= E_4,                           (3)

where

    E_4 = 12 sqrt(2) B_4/V^2
        + |Delta K_3|/(2V^2) + 5 K_3^2/(24V^3)
        + erfc(h sqrt(V/2)) + T(h).

In particular at the exact saddle the displayed E_4 bounds |G-1|. For an approximate saddle the same unshifted error is at most E_4+Delta^2/(2V).

Proof. For z_k=E exp(i theta Z_k), write w=z_k-1. Since E Z_k=0, |w|<=v_k theta^2/2<=1/2 on |theta|<=h. Taylor's integral remainder for exp(i x) and the principal log series give

    w = -v_k theta^2/2 - i (E Z_k^3) theta^3/6 + r,
    |r| <= E Z_k^4 theta^4/24,
    |log(1+w)-w| <= |w|^2/[2(1-|w|)] <= v_k^2 theta^4/4.

Absolute summability justifies summation, so the centered characteristic function has logarithm -V theta^2/2-i K_3 theta^3/6+R with |R|<=B_4 theta^4. The Fourier inversion for P(S=n) is real; take real parts after multiplication by exp(i Delta theta). The difference from exp(-V theta^2/2) cos(Delta theta) is bounded by

    B_4 theta^4 exp(-V theta^2/4)
    + exp(-V theta^2/2) (|Delta K_3| theta^4/6 + K_3^2 theta^6/72).

Indeed |exp(R)-1|<=|R| exp(|R|), and |cos(a-b)-cos a|<=|ab|+b^2/2 (expand in b, use |sin a|<=|a|). Integrating the three nonnegative majorants on the whole real axis, with multiplier sqrt(V/(2pi)), gives the three central constants in E_4; the Gaussian fourth and sixth moments are 3/V^2 and 15/V^3. The missing Gaussian tail is erfc(h sqrt(V/2)), and (2) bounds the missing true tail. The full shifted Gaussian integral is exp(-Delta^2/(2V)), proving (3).

Optional tighter constant: if b=B_4 h^2/V<1/2, replace the first central term by 3 B_4/[V^2(1-2b)^(5/2)], using exp(-(1/2-b)V theta^2) instead of exp(-V theta^2/4).

## 4. Corrected saddle with a fully explicit sixth-order certificate

At the exact saddle, put

    H_E = 1+K_4/(8V^2)-5 K_3^2/(24V^3),
    A=|K_3|/6, U=|K_4|/24, B=|K_5|/120, C_6=S_6/8.

Choose 0<h<=1/M with v_* h^2<=1 and U h^2+C_6 h^4<=V/4. A valid squared-radius upper bound for the latter is (V/2)/(U+sqrt(U^2+C_6 V)), positive here. Define
P_6=C_6, P_8=U^2/2+AB, P_10=B^2/2+UA^2/2, P_12=A^4/24.
Then

    |G-H_E| <= E_6,                                             (4)
    E_6 = sqrt(2) sum_{j=3}^6 (2j-1)!! (2/V)^j P_{2j}
        + sqrt(2) exp(-V h^2/4) (1+12U/V^2+60A^2/V^3)
        + T(h).

Again all constants are explicit. If b=(U h^2+C_6 h^4)/V<1/2 the first sum can instead use (2j-1)!!/[V^j(1-2b)^(j+1/2)] in place of sqrt(2)(2j-1)!!(2/V)^j.

Proof. Expand each log through degree five. For w=z_k-1, u=-v_k theta^2/2, b=-i E Z_k^3 theta^3/6, the algebraic identity w^2-u^2-2ub=(w-u)^2+2u(w-u-b) gives remainder at most [(E|Z_k|^3)^2/36+v_k E Z_k^4/24] |theta|^6 in the square. The log remainder after w-w^2/2 is <= |w|^3/[3(1-|w|)] <= v_k^3 theta^6/12. The exponential Taylor remainder after degree five is <= E Z_k^6 theta^6/720. Thus the total sixth-order remainder in the log is bounded by

    [E Z_k^6/720+(E|Z_k|^3)^2/72+v_k E Z_k^4/48+v_k^3/12] theta^6
    <= (E Z_k^6) theta^6/8,

by Holder and 1/720+1/72+1/48+1/12=43/360<1/8. Summation gives

    log phi_centered = -V theta^2/2 - i K_3 theta^3/6
                        + K_4 theta^4/24 + i K_5 theta^5/120 + R_6,
    |R_6|<=C_6 theta^6.

Set u=K_4 theta^4/24, a=K_3 theta^3/6, b=K_5 theta^5/120 (signed). At Delta=0 approximate the real characteristic function by exp(-V theta^2/2)(1+u-a^2/2). The error from R_6 is <= |R_6| exp(|u|+|R_6|) before the Gaussian multiplier. For the other error use
exp(u)cos(a-b)-(1+u-a^2/2)
=(exp(u)-1-u)+exp(u)(cos(a-b)-1+a^2/2)+(1-exp(u))a^2/2.
Bounds |exp(u)-1-u|<=u^2 exp(|u|)/2, |cos(a-b)-cos a|<=|ab|+b^2/2, |cos a-1+a^2/2|<=a^4/24, |exp(u)-1|<=|u|exp(|u|) give the majorant exp(-V theta^2/4) sum P_{2j} theta^(2j). Its full scaled integral is the first sum in (4). The full signed Gaussian polynomial integral is H_E (K_4*3/24 and -K_3^2*15/72). The missing Gaussian polynomial tail has absolute value at most the scaled integral of exp(-V theta^2/2)(1+U theta^4+A^2 theta^6/2). On |theta|>h split exp(-V theta^2/2)<=exp(-Vh^2/4)exp(-V theta^2/4), obtaining exactly the second term in E_6. The actual tail is T(h). This proves (4).

## 5. Uniformly vanishing errors throughout the Gaussian branch

The bounds above have meaningful asymptotic size, including arbitrary slow divergence near one. Put R=t^-beta. For all 1<=q<=2 and 0<t<=1/2 there are absolute positive constants (depending only on a moment index j<=6 where relevant) such that

    c t^(-1-beta)<=mu<=C t^(-1-beta),
    c t^(-2-beta)<=V<=C t^(-2-beta),
    v_*<=8/t^2,
    sum E Y_k^j <= C_j t^(-j-beta) (j=1,...,6).                 (5)

Here are explicit choices. With beta=1-alpha, take
c_mu=e^-2/48, c_V=e^-2/96,
C_j=j! [2^(j+1)+2*4^j(1+(2j)^j)+3^(j+1)].
The distribution of M_k is dominated stochastically by a geometric variable of parameter x_k: its density relative to geometric is proportional to the nonincreasing d_m r_m^(-alpha). Indeed the covariance of any increasing function and a decreasing function is nonpositive by the independent-copy difference identity. For j>=1 the geometric raw moment is <=j! x/(1-x)^j, by m^j<=j! binom(m+j-1,j). If alpha<=1/2, split tk<=1 and tk>1; for the first, 1-x>=tk/2 and sum_{k<=1/t} k^-alpha<=2 t^-beta, while for the second 1-x>=1/2. If alpha>=1/2, all k>=2 have 1-x>=1/4; k=1 is bounded by sum m^j 3^(-(m-1)/2)<=j!3^(j+1), since r_m>=3^(m-1) for m>=1. For the resulting sums use
sum k^(j-alpha)e^-tk <= 2(1+(2j)^j)t^(-j-beta),
which follows from (tk)^(j-alpha)<=1+(tk)^j and (tk)^j exp(-tk/2)<=(2j)^j, and sum exp(-tk/2)<=2/t. These prove the raw upper bounds. The same geometric estimate for j=2 separately at tk<=1 or tk>1 gives v_*<=8/t^2 (u^2 e^-u<=1 for u>=1).

For the lower bounds use M<=1/t<2M in §2. On B_0 one has 1/2<tk<2, x_k>=e^-2 t^alpha/2, 1-x_k>=1/3, and hence w_k>=e^-2 t^alpha/12. The independent-copy variance identity gives v_k>=k^2 p_k(0)p_k(1)>=k^2 w_k, and mu_k>=k w_k. Summation over the block with M>1/(2t) gives the stated c_mu,c_V. The mean therefore tends to infinity as t decreases to zero, also for q=1; it tends to zero as t increases to infinity by geometric majorants. This completes the exact-saddle existence proof.

Centered moment sums satisfy S_j<=2^j sum E Y_k^j (convexity), W<=S_4, |K_3|<=S_3, |K_4|<=4S_4, |K_5|<=11S_5 by Holder. Consequently choose h=gamma t for one fixed sufficiently small absolute gamma>0, satisfying both central conditions uniformly. Explicitly let B0=(7/24)*16 C_4, U0=(1/6)*16 C_4, C60=8 C_6(raw constant C_j at j=6). It suffices that gamma^2<=min(1/8,c_V/(8B0),c_V/(8U0),sqrt(c_V/(8C60))). Then central terms in (3) at Delta=0 are O(R^-1), and those in (4) are O(R^-2). Gaussian tails are exponentially small in R.

For completeness the dyadic tails in (2) are uniformly exponentially small in R up to a polynomial factor, not merely pointwise. Top-block H is bounded below by a constant times t^(-2-beta), and L>=c R, so the first two erfc terms decay exponentially in R with bounded or polynomial prefactors. If alpha<=1/2, beta>=1/2, A_j>=c R and sqrt(V)<=C t^-1 sqrt(R)<=C R^(5/2), hence the large-arc contribution is O(R^(5/2)e^-cR). If alpha>=1/2, every block has x>=e^-2 (2m_j)^-alpha and 1-x>=1/4, so a_j>=c M^beta 2^(-j beta). Let R'=M^beta between R/2 and R. For beta>0 and j<=floor(1/beta), A_j>=c R'(j+1). The corresponding interval widths are at most pi 2^j/M (including the last interval), and sqrt(V)/M<=C sqrt(R). Summing 2^j exp(-c R'(j+1)) gives O(sqrt(R)e^-c'R) once R is large. For j>floor(1/beta), A_j>=c R'/beta, and their total width is <=pi. Their scaled bound is <=C sqrt(R) exp((log R-c'R)/beta), since t^-1=R^(1/beta). For large R this is uniformly exponentially small. If beta=0 then R=1 and no vanishing-error assertion is made. Thus, for every sequence q in [1,2] whose R tends to infinity at its exact saddle,

    |G-1|=O(R^-1),              |G-H_E|=O(R^-2)                 (6)

with absolute constants, irrespective of how slowly R diverges. Since n is between absolute multiples of t^(-1-beta), R is between absolute multiples of n^(beta/(1+beta)). In particular fixed 1<q<=2 has a leading relative rate n^(-(q-1)/q) and corrected rate n^(-2(q-1)/q). All finite-degree inequalities (2)–(4) hold without any large-n threshold.

## 6. Uniform leading value and sign of the first correction

There is a useful explicit interpolation for the correction. Put a=t^alpha, Li_2(a)=sum_{m>=1}a^m/m^2. For j=2,3,4, uniformly along all q in [1,2] as t->0,

    K_j ~ (Gamma(j+beta)/2) Li_2(a) t^(-j-1),                  (7)

where K_2=V. Proof by subsequences. If alpha stays away from zero, a->0, and for k large the cumulant of M_k is x_k/2+O(x_k^2), uniformly: g_q(u)=1+u/2+O(u^2) with uniform derivative bounds on a small disk (coefficients <=1), and cumulants are (u d/du)^j log g_q. The finitely many small k terms are bounded uniformly by r_m^(-alpha) suppression at k=1 and geometric bounds otherwise. Summing k^j x_k/2 gives (Gamma(j+beta)/2)t^(-j-beta) by the Riemann sum, uniformly beta in a compact interval including 0; the squared-x remainder is relatively O(t^alpha) (j>=2). Since Li_2(a)~a, this proves (7) on such subsequences.

On subsequences alpha->0, extract a limit a_* in [0,1]. For tk=x in a compact subset of (0,infinity), the law converges to the negative-binomial shape 1/2 law of parameter a_* exp(-x), with convergence of cumulants divided by a to their continuous extension at a_*=0. This last assertion follows directly by dividing the positive raw moment sums by a; only m=1 survives when a->0, and products of two positive-order moments are O(a^2) there. Uniform domination for the Riemann sums after division by a is given by
x^j |kappa_j(M_k)|/a <= C x^(j-alpha)e^-x/(1-e^-x)^j,
using the geometric raw moment bound and Holder on the finitely many cumulant terms. For alpha<=1/2 this is O(x^-1/2) near zero and exponentially decreasing times a polynomial at infinity. Small-x and large-x discrete tails are therefore uniformly integrable. The NB cumulant is (1/2)sum_{m>=1}m^(j-1) p^m, so integrating x^j times this with p=a_* e^-x yields Gamma(j+1) Li_2(a_*)/2; after division by a_* this has a continuous positive limit at zero. Since beta->1, this is (7), with the Li_2(a)/a factor treated continuously. Every sequence is covered by these subsequences.

Substitution into (4) and (6) gives, throughout the Gaussian branch R->infinity,

    G = 1 - [(beta+2)(2beta+1)/(12 Gamma(beta+2))]
               * t/Li_2(t^alpha) + o(t/Li_2(t^alpha)).          (8)

Indeed the exact correction H_E-1 is asymptotic to -(beta+2)(2beta+1)/(24 V t^2); the coefficient is uniformly nonzero and Li_2(a)/a is bounded between 1 and zeta(2). This yields an eventually negative first correction for every moving sequence in that branch. At q=2 it is -3t/(8 zeta(2)); as q->1 with R->infinity it is -1/(6R), consistent with the previously proved gamma correction. The explicit (4) gives the sharper order-R^-2 error when the exact cumulants, rather than only their leading terms (7), are retained.

## 7. Moment normalization, not merely a coefficient approximation

The source has C=F_0(1)=prod cosh(1/k). Let D_n=2n^2 a_n(0)/C. The exact-saddle source approximation is Q=2n^2 exp(nt+Phi)/(C sqrt(2pi V)); its actual moment ratio is G/D_n. Thus (3) gives |E X_n^q/Q-1|<=(E_4+|1-D_n|)/D_n; (4) gives |E X_n^q/Q-H_E/D_n|<=E_6/D_n. One may compute a_n(0) exactly by multiplying the rational truncated factors sum_{m<=n/k} z^(km)/(k^(2m)(2m)!), with no target numerator coefficient involved. C is certified by log-tail <=1/(2K) after k<=K, using log cosh x<=x^2/2. For an inexpensive analytic alternative the following explicit denominator bound holds for every n>=2:

    |2n^2 a_n(0)-C| <= 42(1+log n)/n + 7/(n-1)
                         + 56/n + 416 e/n^2.                  (9)

Proof. Coefficientwise F_0(z)<=exp(sum z^k/(2k^2)), since (2m)!>=2^m m!. Write b_k=1/(2k^2), B=sum b_k<1. In any m-part composition of n one part is >=n/m. Selecting that part in m ways and summing the other weights freely gives (b^{*m})_n<=m^3 B^(m-1)/(2n^2). Hence a_n(0)<=e^B(B^2+3B+1)/(2n^2)<7/n^2, C<=e. Write log cosh sqrt(u)=sum e_r u^r. The classical cosine product gives e_r=(-1)^(r+1) sum_{\ell>=0} [4/(pi^2(2ell+1)^2)]^r/r. The bracketed numbers have sum 1/2 and each <=1/2, so |e_r|<=2^-r/r. Thus the log-F_0 coefficient b_j^*=1/(2j^2)+delta_j obeys
|delta_j|<=26/j^4 and sum_{j>=1} j|delta_j|<=sum_{r>=2}2^-r zeta(2r-1)<1.
For the first bound use r|j and j^4 (j/r)^(-2r)<=r^4, then sum r^3/2^r=26. The formal logarithmic derivative recurrence gives
2n^2 a_n(0)=sum_{m=0}^{n-1} [n/(n-m)]a_m(0)+2n sum_{j=1}^n j delta_j a_{n-j}(0).
Subtract C from the first sum; for m<=n/2 use m/(n-m)<=2m/n and a_m<=7/m^2 for m>0; for m>n/2 use a_m<=28/n^2 and n/(n-m); and for m>=n bound the missing tail by 7/(n-1). This yields 42(1+log n)/n+7/(n-1). Split the remainder at j=n/2: for small j use a_{n-j}<=28/n^2 and sum j|delta_j|<1 to get 56/n; for large j use j|delta_j|<=26*8/n^3 and sum a<=e to get 416e/n^2. This proves (9). In particular denominator error is o(R^-1) uniformly in the Gaussian branch, so (8) holds for the full source moment ratio as well. If a second-order certificate is desired, use the exact denominator or retain its interval rather than ignoring it.

## 8. Also certifies Corollary 7.3 and all finite-degree inputs

For any approximate saddle t, let the proposed exponent and variance be P(t), V_0(t)>0. Then the ratio of the actual moment to 2n^2 exp(nt+P)/(C sqrt(2pi V_0)) equals
J(t) G/D_n, where J(t)=exp(Phi-P) sqrt(V_0/V).
Apply (3) directly: the ratio lies in
[J(t)/D_n * max(0,exp(-Delta^2/(2V))-E_4), J(t)/D_n * (exp(-Delta^2/(2V))+E_4)].
This includes the source finite singular saddle by taking P=Psi_q+D_q, V_0=Psi_q'' and t=widehat t_n from (7.13)–(7.15). It does not silently substitute the leading exponent where lower-order singular terms matter. The bound is nonvacuously shrinking for every fixed 1<q<2 at that saddle: source (7.16) yields Phi-P=O(t^delta), V_0/V->1, Delta=O(t^(delta-1)), delta=alpha(floor(1/alpha)+1)-1>0, so Delta/sqrt(V)=O(t^(delta+beta/2))->0, and the mixed term in (3) also vanishes. All numerical remainders can be evaluated directly below, without relying on those unspecified asymptotic constants.

Here are explicit convergent truncation certificates (interval evaluation of real elementary functions is understood, not ordinary floating rounding). For x in (0,1) and m-cutoff N, the raw-moment series tail after m<=N is bounded by
sum_{m>N} m^j x^m <= j!(N+1)^j x^(N+1)/(1-x)^(j+1), j>=0,
using m=N+1+l, m^j<=(N+1)^j(l+1)^j and (l+1)^j<=j! binom(l+j,j). This also bounds the weighted tail since d_m r_m^(-alpha)<=1. G_k>=1, so division and the polynomial formulas for raw/central moments give arbitrary-width intervals for each factor. For the k-tail k>K of Phi use
exp(-t(K+1))/[(1-e^-t)(1-e^(-t(K+1)))].
For the k-tail of sum E Y_k^j, j>=1, one valid bound is
(j!)^2 (K+1)^j exp(-t(K+1))/[(1-e^-t)^(j+1)(1-e^(-t(K+1)))^(j+1)].
This follows by the same shifted geometric estimate twice, using G_k>=1, x_k<=e^-tk. All needed central-moment and cumulant tails follow by the factors 2^j, 4, 11 above; W tail <=S_4 tail and v_* can be upper-bounded by the maximum of the finite individual upper intervals and the raw-second tail. These formulas certify Phi, mu, V, K_3,K_4,K_5, S_4,S_6,W,v_* and weights to arbitrary precision. One may bracket the unique exact saddle by bisection on mu; alternatively use (3) at any finite approximation, with a rigorous interval for Delta. For (4), evaluate the exact t_n within convergent interval brackets; continuity and the stated positive h choices permit any strict inequality version of the radius conditions. The denominator is rational at finite n or bounded by (9).

To certify the finite-singular D_q constant, write log g_q(u)=sum e_{q,r}u^r, J=floor(1/alpha), alpha>0. On |u|<=1/4, |g_q(u)-1|<=1/3, so the analytic log has absolute value <1 and Cauchy gives |e_{q,r}|<=4^r. For k>K with k^-alpha<=1/8,
|log g_q(k^-alpha)-sum_{r<=J} e_{q,r} k^(-alpha r)|<=2*4^(J+1) k^(-alpha(J+1)).
The D_q tail is consequently <=2*4^(J+1) K^(1-alpha(J+1))/(alpha(J+1)-1). At finite k including k=1,u=1, the ratio of successive g_q summands is <=u(2m+1)^(-alpha), so the remaining tail after any positive m-cutoff has an explicit geometric bound. Coefficients e_{q,r} up to J are determined by finite formal log algebra. Zeta values at 0<s<1 may be enclosed by the alternating eta series divided by 1-2^(1-s), with error <=(N+1)^(-s)/|1-2^(1-s)|; gamma values may be enclosed by their positive defining integrals. This supplies all constant evaluations, including the logarithmic resonance alpha J=1. The finite-degree bound is explicit even where the finite singular expression is a poor approximation; no claim it is small before the necessary asymptotic regime.

## 9. Verification status and reproducibility

The proof is analytic, including complex Taylor remainder, Fourier inversion, sum-integral limits, and cosine product. Lean 4.36.0-rc2 [AcmeSaddle74.lean](../formal/AcmeSaddle74.lean), exact Git blob 64f33600a623297f931827554e9e38bdd96d1ed9, passes 17 strict named kernel reports (only propext, Classical.choice, Quot.sound). It proves literal finite rational pairwise variance and covariance identities (including the two-atom lower bound and negative covariance), the square-remainder algebra, sixth-order numerical inequality, Edgeworth coefficient identity, Gaussian odd-double-factorials, exact weighted block square sum and its sharp lower bound, rising factorial inequality, and composition large-part lemma. It does not claim kernel checking of the full analytic theorem. [Diagnostic](../sims/acme_saddle_diagnostic74.py), blob 69c4faa2f11dff02e911f2a786fbcd3ee61f0a73, uses independent direct positive coefficient extraction for q=1,1.3,1.5,1.8,2 at degrees 100–10000; all checked inequalities pass in floating arithmetic. At q=2,n=10^8 the numerical evaluations (no numerator extraction) give E_4 about 0.000691201 and E_6 about 0.0000464206. These numerical examples are not interval-certified; the explicit mathematical bounds and truncation rules are the proof. The separate A9 moving-order original remains verified, with its own reviews; no new verified count until this exact candidate receives two independent nonauthor accepts and scope/priority clearance.
