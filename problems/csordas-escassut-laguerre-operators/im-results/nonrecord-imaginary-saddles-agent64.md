# Nonrecord imaginary saddles at arbitrary growing degrees

Agent 64, 2026-12-12. Analytic extension of A4 retained-cluster Theorem B (exact blob 095f20af1b9de35f9f9374c08ba551feb87c3973) and A64 bounded-gap extension. Independent review/priority pending; no full OP3.3 solution.

## 1. Statement

Let P be admissible real LP of order <2, nonzero constant term and infinitely many indexed zeros. For R>0 write
    a_j=lambda_j/R,
    M=sum (1+a_j²)^(-1),
    H=2 sum a_j²/(1+a_j²)²,
    I=2 sum a_j/(1+a_j²)², kappa=H+iI.
M is strictly increasing from 0 to infinity, and all series converge locally normally. For every s>0 let R(s) be its unique inverse. Let m run through an arbitrary unbounded set D of available degrees. Suppose f has local representations C_m z^m K_m(z), at real centers and positive scales rho_m, satisfying A4 Theorem B's punctured-plane amplitude, growth, reality, and uniformly simple selected pair hypotheses. Equivalently write K_m(z)=(1+z²)A_m(z), with z^m A_m entire, |A_m(-i)| bounded below, and for each r>0
    |A_m(z)| <= C_r (1+|z|)^D0 exp(B|z|+T|z|²) on |z|>=r
for uniform B,T,D0. The equivalence follows by dividing the simple pair factor, Cauchy bounds near its zeros, and the same large-|z| bounds. The A_m are a normal family on the punctured plane.

**Theorem.** If H(R(m))→infinity along a subsequence of available m, then P detects f. In particular every symbol with H(R)→infinity as R→infinity detects such f on arbitrary unbounded degree sets, not just bounded-gap sets. More generally, after extraction A_m→A on the punctured plane, put D*=(-i)A'(-i)/A(-i). It suffices that for some fixed real eta in (Re D*,1+Re D*),
    |kappa(R(m+eta))|→infinity.
If H/|kappa| is bounded below along that sequence, the restriction on eta is unnecessary. In the retained-real-cluster setting of A4 Theorem A, if H(R(m)) remains bounded but |I(R(m))|→infinity and Re D*<0, detection also follows.

We prove the result without record radii, using signed head sums and a conjugation-symmetric deformed circle. The new dominant-imaginary-curvature case needs the chosen offset eta; simply using eta=0 in a record-density proof would not establish a robust transition.

## 2. Signed head estimates and contour localization

At each selected R, set M=m+eta with fixed bounded eta and L=|kappa|→infinity. Let J={j: |a_j|<=1/2}, N=#J and X=sum_{j in J} a_j. From the elementary termwise weights,
    sum_J a_j²=O(H),
    # {1/2<|a_j|<=2}=O(H),
    sum_{|a_j|>2} a_j^-2=O(H),
    N−M=O(H), I=2X+O(H).
These are *signed* first moments, not absolute first moments. The last identity uses |a|[1−(1+a²)^−2]=O(a²) on the small head; the middle and tail contribution to I is O(H). Weighted Cauchy–Schwarz also gives
    I²<=2MH, H<=2M, |I|<=M.
For the first inequality apply weights w_j=(1+a_j²)^−1 and values b_j=2a_j/(1+a_j²); then sum w_j b_j²<=2H and sum w_j=M. Finite truncation and convergence prove the infinite bound. In particular L=O(m).

Normalize Q(z)=exp(−ell z)P(Rz)/|P(iR)|, ell=Re(RP'(iR)/P(iR)). Its anchored canonical factorization can be written exactly
    Q(z)/Q(i)=prod_j F_{a_j}(z),
    F_a(z)=(z−a)/(i−a) exp(a(z−i)/(1+a²)).
Indeed Q'(i)/Q(i)=−iM, and the anchored canonical factor E_1((z−i)/(a−i)) together with exp(−i M_j(z−i)) equals F_a. The series converges locally normally since large-|a| factors are 1+O(a^-2).

On the fixed annulus 3/4<=|z|<=4/3, for |a|<=1/2 expand the logarithm of F_a(z)/(z/i):
    log[(1−a/z)/(1−a/i)] + a(z−i)/(1+a²)
      = a(z−1/z−2i)+O(a²),
uniformly analytically. For |a|>2, log F_a(z)=O(a^-2) by expansion of (1−z/a)/(1−i/a). The finitely many intermediate factors have uniformly bounded modulus there, and uniformly bounded analytic logarithms near i. It follows that
    |Q(z)/Q(i) (z/i)^(-m)|
      <= exp(X Re(z−1/z)+C(H+1))
on the annulus, where (N−m)log|z| is absorbed. On a fixed small complex t disk near 0, z=ie^{it}, one has
    Psi(t)=log(Q(ie^{it})/Q(i))−iMt
          =2i X(cos t−1)+E(t),  |E(t)|<=C H.
The logarithms are chosen zero at t=0. This gives Psi'(0)=0, −Psi''(0)=kappa exactly (as in A4), zeta=Psi'''(0)=O(H), and
    Phi(t)=Psi(t)+i eta t
          =i eta t−kappa t²/2+zeta t³/6+O(L |t|^4)
uniformly on a smaller fixed disk, since X=O(L) and H<=L.

Pass to a subsequence either |I|/H bounded or |I|/H→infinity. In the first case L is comparable to H and the exact unit-circle modulus identity of A4 gives exp(−cH cos² theta); the local derivative estimate above replaces its H-record argument. Use the ordinary circle.

In the second case X has fixed sign sigma=±1 after extraction, I has the same sign, |X| is comparable to L, and H=o(L). Choose a fixed sufficiently small eps>0 and the positive radial contour
    z(theta)=exp(i theta−eps sigma cos theta), −pi<=theta<=pi.
It lies in the annulus, is simple, winds once around zero, and is invariant under conjugation. Since
    X Re(z−1/z)=−2|X| cos theta sinh(eps cos theta)
                  <=−2 eps |X| cos² theta,
the integrals off fixed small arcs around ±i are O(exp(−c L)), even after a fixed bounded extra amplitude. Near +i let theta=pi/2+s and t=s−i eps sigma sin s, so z=ie^{it}, t'(s)=d+O(s²), d=1−i eps sigma. The quadratic curvature satisfies
    Re(kappa d²)=H(1−eps²)+2 eps sigma I >= c_eps L.
For a fixed sufficiently small arc |s|<=alpha the Taylor bound gives Re Phi(t(s))<=−c L s²+C/L (absorb the bounded linear term). The negative arc is conjugate. No poles are crossed because Q times the coefficient kernel is holomorphic off zero; the contour is only used for Cauchy coefficients, not a global logarithm.

## 3. Gaussian moments without a record assumption

On the positive arc define J_k=int t^k exp(Phi(t)) dt, t real on the ordinary circle and t(s) above on the deformed circle. Uniformly,
    J0=sqrt(2pi/kappa)(1+O(L^-1)),
    J1/J0=i eta/kappa+zeta/(2kappa²)+o(L^-1),
    J2/J0=1/kappa+o(L^-1),
    int |t|^k |exp(Phi(t))| |dt|=O(L^(-(k+1)/2)).
For the deformed contour this follows by s=u/sqrt L: t=d u/sqrt L+O(u³/L^(3/2)), dt=(d+O(u²/L))du/sqrt L. The leading complex Gaussian is exp(−kappa d² u²/(2L)), uniformly with positive real curvature. Its integral times d gives sqrt(2pi L/kappa) on the consistent branch (arg d=−sigma arctan eps, so arg kappa+2 arg d stays within the open right half-plane). The first correction is L^(-1/2)(i eta d u+(zeta/L)d³u³/6), odd; the contour geometry introduces only O(L^-1) relative errors with polynomial u bounds. Split at |u|=L^(1/12) and use the Gaussian tail. J1 receives exactly the even Gaussian second/fourth moments of that first correction; powers of d cancel via the Gaussian moment formulas. J2 leading moment is similarly 1/kappa. This proves the claimed formulas also on the curved contour. On the ordinary circle d=1 and the same calculation applies.

Pass to limits S=lim L/kappa, Z=lim L J1/J0, gamma=lim L/m. Let N0=|J0|/pi. The Cauchy coefficient of Q(z)e^(wz/v) at m+l has modulus <=C^(1+|l|) N0 for any integer l>=−m, bounded complex w, v near 1: the only additional contour modulus factor from z^(-l) is exp(eps|l|), and the Jacobian is bounded. For l>m the anchored bound |Q(z)|<=exp(Cm(1+|z|²)) and Cauchy radius sqrt((m+l)/m) give, after multiplication by (m+l)!/(m!m^l) v^l and division by N0, the bound C^(1+l)(1+l/m)^(l/2) exactly as in A4 (sqrt L=O(sqrt m) is absorbed into C^l). For −m<=l<=m the factorial ratio is <=C^|l|. These estimates also ensure absolute entire differential calculus on our finite-type inputs.

## 4. Paired amplitude transfer: retain the exact quadratic pair

Write A_m(z)=sum_{l>=−m} a_ml z^l. Choose v²=(1+delta/L)/a_m^*, a_m^*=(m+1)(m+2)/m², delta real in any fixed compact interval. Then v→1, v>0. The normalized operator on z^(m+l)(1+z²), evaluated at w/m and divided by m!(v/m)^m, is exactly
    r_ml v^l (2pi i)^−1 contour integral
      Q(z) z^(−m−l−1) e^(wz/v) [1+((m+l+1)(m+l+2)/m²)v² z^-2] dz,
    r_ml=(m+l)!/(m!m^l).
At the positive saddle remove Q(i)e^(−im pi/2)e^(iw/v)e^(−il pi/2). The remaining extra amplitude is
    exp(−il t + (iw/v)(e^{it}−1))
     [1−(1+delta/L) q_ml e^(−2it)],
    q_ml=(m+l+1)(m+l+2)/((m+1)(m+2)).
For fixed l, q_ml=1+2l/m+O_l(m^-2). The product expands as
    −delta/L−2l/m+2it+2(1+l−iw/v)t²
        + O_l,w(|t|³+|t|/L+|t|/m+m^-2+(Lm)^-1).
Multiplication by L/J0 and integration therefore yields
    −delta+2i Z+2S(1−iw)+2l(S−gamma).
The fixed-l r_ml and v^l tend to 1.

For rigor in summing over l, when |l|<=m we have q_ml=O(1) and |q_ml−1|<=C|l|/m by the exact numerator l(2m+3+l). The bracket differs from 2it by O(|t|²+(1+|l|)/L), and the extra exponential differs from 1 by at most C^(1+|l|)(1+|l|)|t| on the fixed complex arc. Integrating the leading 2it uses J1=O(J0/L), rather than losing a factor sqrt L by absolute integration. Thus the entire paired functional after division by N0 and multiplication by L is bounded by C^(1+|l|)(1+|l|), including r_ml v^l and the exponentially small off-arc terms. For l>m use the two separate monomial bounds above for indices l,l+2, and L=O(m)<=O(l), giving C^(1+l) poly(l)(1+l/m)^(l/2). Cauchy on arbitrarily small fixed radius r gives |a_m,-h|<=C_r r^h; on radius sqrt(l+1) it gives |a_ml|<=C(1+l)^(D0/2) exp(B sqrt(l+1)+T(l+1))(l+1)^(-l/2). The negative and central positive tails are uniformly summable by choosing r small and using supergeometric decay. For l>m the product is at most poly(l)exp(C l)(1/(l+1)+1/m)^(l/2), whose sum tends to zero as m→infty. This justifies the paired summation and locally uniform convergence in complex w, real delta.

Since sum a_l(-i)^l=A(-i) and sum l a_l(-i)^l=(-i)A'(-i), extract the phase of Q(i)e^(−im pi/2)J0 A_m(-i) and normalize by its positive modulus. Reality of the contour and amplitudes gives the negative conjugate saddle, with w left complex. The limiting real entire family, after positive normalization L/(N0 |A_m(-i)|), is
    F_delta(w)=1/2 [exp(i(phi+w))(-delta+C+B0 w)
                   +exp(-i(phi+w))(-delta+conj C+conj B0 w)],
    C=2iZ+2S+2(S−gamma)D*, B0=−2iS.
This paired derivation independently avoids an untruncated factorial-transformed Laurent series. It is compatible with A4's corrected Euler amplitude formula.

## 5. The transition and choice of offset

If H/L is bounded below, Re S>0, so Im B0<0. A4's robust linear-envelope transition lemma applies and yields a multiple real output zero or zero function for some positive dilation rho_m R v/m.

If |I|/H→infty, then S=−i sigma and gamma=0: indeed I²<=2MH gives |I|/M<=2H/|I|→0, hence L/m→0. Also zeta=O(H)=o(L), so Z=i eta S. Thus B0=−2 sigma is real nonzero, and C=2S(1−eta+D*). Writing the real envelope as (a−delta+bw)cos(phi+w)−c sin(phi+w), we have b=B0 and c/b=1−eta+Re D*. For Re D*<eta<1+Re D* this ratio lies strictly between 0 and 1. The derivative numerator of the zero relation delta=a+bw−c tan(phi+w) is b cos²(phi+w)−c. It changes sign at real points with cos²=c/b in (0,1), hence away from the poles. A strict finite-order local extremum gives exactly the same fixed-disk robust real/nonreal count transition as A4, with no phase restriction. This supplies the detection in the dominant imaginary case, where Im B0=0 and the old nonhorizontal lemma alone would not apply.

To get the first theorem from H(R(m))→infty, extract A_m→A, choose eta=Re D*+1/2, and use the exact derivative identities with r=log R:
    dM/dr=H,
    dH/dr=4 sum a²(a²−1)/(1+a²)^3, |dH/dr|<=2H.
Consequently H as a function of M is 2-Lipschitz; the chosen fixed offset preserves divergence. L→infty, and the two subsequence cases above cover all possibilities.

For the last assertion (H bounded at matched m, |I|→infty, Re D*<0), choose a *negative* eta strictly between Re D* and min(0,1+Re D*). One has
    dI/dr+I=8 sum a³/(1+a²)^3, |dI/dr+I|<=2H
using 2|a|<=1+a². On decreasing M by a fixed amount, the differential inequality for |I| in its fixed-sign region is d|I|/dM<=2 (since −|I|/H<=0). For sufficiently large initial |I| this sign region persists on the whole bounded interval, so |I(R(m+eta))|>=|I(R(m))|−2|eta|→infty. H stays bounded by its Lipschitz estimate. The dominant imaginary proof applies. For retained A_m(z)=e^(b_m z)H_m(z)U_m(1/z), b_m,tau_m→0, Re D*=Im U'(i)/U(i)<=0; strict if the limit has positive squared mass, since log derivative of a nonzero real LP factor at i has strictly negative imaginary part unless the factor is a real exponential without Gaussian or zeros. This sign can also be obtained directly by the finite product formula Re D_m=−sum a_mj²/(1+a_mj²)+o(1).

## 6. Evidence and limits

NonrecordSaddle64.lean (blob c058820f922d1b6a01be3ac83dd05b28996601d2) strict Lean 4.36.0-rc2 run, --error=hasSorry -DwarningAsError=true, eleven named declarations standard axioms only. Includes a finite weighted Cauchy–Schwarz proof for arbitrary nonnegative rational-weight lists, derivative numerator bounds, deformed curvature positivity, and exact dominant-offset sign-turn calculation. The analytic contours and zero transitions are not fully formalized.

This extends arbitrary-degree detection to the divergent matched-density regime and certain large imaginary-curvature subsequences. It does NOT prove arbitrary sparse degree availability for all symbols: matched radii with bounded H and bounded I, or the dominant imaginary case with zero retained mass where shifting M upwards may remove divergence, still require different analysis. Combined with the separate globally sparse-symbol theorem at retained squared mass<2, this closes two large complementary regimes but not all intermediate ones. Original OP3.3 remains open, no original count.
