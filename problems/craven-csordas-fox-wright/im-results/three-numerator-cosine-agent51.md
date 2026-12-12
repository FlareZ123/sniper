# Three-numerator Fox–Wright multiplier theorem

**Agent 51, 2026-12-12. Complete author-level companion theorem, not an additional original-problem count.** Independent nonauthor review and scoped priority remain pending. A weighted signed-convolution analogue of the two-numerator Charalambides proof.

## Theorem

For every real m,n,l >= 1, the sequence

    gamma_k = Gamma(mk+1) Gamma(nk+1) Gamma(lk+1) / Gamma((m+n+l+1)k+1)

is a multiplier sequence. Its exponential generating function f(x) has infinitely many zeros, all simple and negative. Put c=m+n+l+1, D=m^m n^n l^l/c^c, C=4D. The even function F(z)=f(-z^2/C) has exactly one positive zero in each of (0,pi/2), (pi/2,3pi/2), (3pi/2,5pi/2), ...; its other zeros are their negatives.

## 1. Balanced gamma normalization

Define, for s>=0,

    W(s)=C^(-s) Gamma(ms+1) Gamma(ns+1) Gamma(ls+1) Gamma(2s+1)
                  / [Gamma(cs+1) Gamma(s+1)],
    L=2*pi*sqrt(2mnl/c),  a=1/12.

Then W(0)=1 and Stirling gives W(s)~Ls as s->infinity. Write g_b(u)=1/(exp(u/b)-1) and

    H(u)=g_c(u)+g_1(u)-g_m(u)-g_n(u)-g_l(u)-g_2(u),
    B=(1/m+1/n+1/l-1/2-1/c)/12.

The trigamma integral (DLMF 5.9) yields (log W)''(s)=-int_0^infty u e^(-su) H(u)du. Since g_b=b/u-1/2+u/(12b)+O(u^3), H(u)=1-Bu+O(u^3) near zero; H decays exponentially at infinity. Therefore the signed measure

    d lambda(u)=[exp(-au)-H(u)]du/u

is finite and absolutely continuous on [0,infty). The function log(W(s)/(L(s+a))) and the Laplace transform lambdaHat(s) have equal second derivatives and both tend to zero at infinity. Their affine difference is zero. At s=0 the identity also follows by continuity. Set nu=sum_{j>=1}lambda^{*j}/j!, convergent in total variation. It is finite and absolutely continuous; W(s)/L=(s+a)(1+nuHat(s)).

## 2. Uniform weighted total variation

For h>=0 let ||mu||_h=int exp(-hu)d|mu|(u). This norm is submultiplicative under convolution; consequently ||nu||_h<=exp(||lambda||_h)-1.

Let r(u)=1/(exp u-1)-1/u+1/2 and d(u)=u/12-r(u). The coth partial fractions give

    d(u)=2u sum_{j>=1} [u^2/((2pi j)^2(u^2+(2pi j)^2))].

Here 2 sum_j (2pi j)^(-2)=1/12. Hence d>=0, d(u)/u increases, and d(u)<=2u^3 sum_j (2pi j)^(-4)=u^3/720. In particular d increases, and d(u/b)<=d(u)/b for b>=1. These deductions use the classical sums zeta(2)=pi^2/6 and zeta(4)=pi^4/90.

The expansion of H is exact:

    H=1-Bu+D_q,
    D_q=d(u/m)+d(u/n)+d(u/l)+d(u/2)-d(u/c)-d(u).

As c>m, d(u/m)>=d(u/c), so D_q>=-d(u). Dropping -d(u/c) and using scale bounds gives D_q<=(3+1/2-1)d(u)=(5/2)d(u). Thus |D_q|<=(5/2)d(u). The function B decreases in each parameter, because the corresponding partial derivative is (-1/m^2+1/c^2)/12<0. Hence -1/24 < B <= 3/16, using the value at (1,1,1) and sum_i 1/m_i > 1/c. Therefore |B-a|<=1/8.

For h=1/2, write D_e=au-1+exp(-au)>=0. Then exp(-au)-H=(B-a)u+D_e-D_q. We have

    int_0^infty exp(-u/2)d(u)du/u <= (1/720) int_0^infty u^2 exp(-u/2)du = 1/45,
    int_0^infty exp(-u/2)D_e du/u = 2a-log(1+2a) <= (2a)^2/2=1/72.

The latter follows by integrating the exponential difference, or Frullani's identity; the bound follows from log(1+t)>=t-t^2/2. It follows that

    ||lambda||_(1/2) <= 2*(1/8)+1/72+(5/2)*(1/45)=23/72<1/3,
    ||nu||_(1/2) < exp(1/3)-1 < 2/5.

The exponential inequality follows by bounding the tail after degree 3 geometrically, since the ratio after degree 4 is <=1/15. All rational margins are in the companion Lean file.

## 3. Cosine comparison and all real signs

Let G(z)=a cos z-(z/2) sin z. From the power series, the coefficient of (-1)^k z^(2k)/(2k)! in G is k+a; that in F is W(k). Thus

    F(z)/L = G(z)+int G(z exp(-u/2))dnu(u)
           = G(z)+(1/L-a)+int [G(z exp(-u/2))-a]dnu(u).

These equalities are entire identities by compact-uniform absolute series convergence and finite unweighted variation. The constant follows by putting z=0. For real x>=0,

    |G(x)-a| <= a |cos x-1|+(x/2)|sin x| <= (a+1/2)x=(7/12)x,

since |1-cos x|<=min(x^2/2,2)<=x. Also c/(mnl)=1/(nl)+1/(ml)+1/(mn)+1/(mnl)<=4, so 0<1/L<=sqrt(2)/(2pi)<1/4. It follows that |1/L-a|<=1/6.

Put x_j=(j-1/2)pi, j>=1. At x_j, G(x_j)=-(x_j/2)sin x_j has sign (-1)^j and magnitude x_j/2. Since x_j>=pi/2>3/2,

    |F(x_j)/L-G(x_j)|
       <= 1/6+(7/12)x_j||nu||_(1/2)
       < x_j [1/9+(7/12)(2/5)]
       = (31/90)x_j < x_j/2.

Hence F(x_j) has sign (-1)^j. Since F(0)=1, there is a positive zero in every stated interval. This is not yet a proof of all real zeros; the next step counts them globally.

## 4. Global Rouché count

We claim, uniformly in direction as |z|->infinity for each fixed parameter triple,

    F(z)/L + (z/2)sin z = o(|z| exp(|Im z|)).

The nonintegral a cos z term is O(exp(|Im z|)). The integral of a cos(tz), t=exp(-u/2) in (0,1], satisfies the same bound times finite variation. For the sine term, normalize by |z| exp(|Im z|). If |Im z|->infinity, the integrand is bounded by t exp(-(1-t)|Im z|) and tends to zero for t<1; nu has no atom at 0 in u, so dominated convergence applies. If |Im z| is bounded, the pushforward of nu under u->t is absolutely continuous on (0,1) with integrable density. The integral of t sin(tz) tends uniformly to zero as |Re z|->infinity for bounded Im z by the Riemann–Lebesgue lemma: the densities multiplied by t exp(+-t Im z) form a compact family in L^1 on each bounded Im z interval. Subsequence dichotomy gives the claimed uniform little-o.

Use square contours |Re z|<=x_j, |Im z|<=x_j. On the vertical edges, |sin z|=cosh(Im z)>=exp(|Im z|)/2; on horizontal edges, |sin z|>=sinh(x_j), with a uniform lower bound by a positive constant times exp(x_j) for large j. Thus the comparison function -(z/2)sin z has magnitude bounded below by a uniform positive multiple of |z| exp(|Im z|) on each large square. Rouché implies F has exactly the same number of zeros counted with multiplicity as -(z/2)sin z inside. There are exactly 2j such zeros: 0 double and pairs +-r pi for r=1,...,j-1. But the j positive sign-change intervals inside this square and their j reflected intervals already account for 2j distinct real zeros of F. Therefore all are simple, none other, and growing squares exhaust the complex plane. This proves the claimed zero location.

Since f is entire of order 1/2 (Stirling gives -log(gamma_k/k!)=2k log k+O(k)), genus-zero Hadamard factorization and f(0)=1 give a locally uniformly convergent product of factors 1+x/r_j with r_j>0. Hence f belongs to LP+; Pólya–Schur proves the multiplier sequence assertion. The change x=-z^2/C preserves multiplicities away from zero.

## Verification boundary

[ThreeNumerator51.lean](../sims/ThreeNumerator51.lean) checks nine exact scalar inequalities using Lean 4.36.0-rc2, kernel decide, no axioms or sorryAx. The analytic integral, gamma, Fourier, and Rouché proofs are not kernel formalized. This is a new companion extension; no separate original question or independently established novelty is claimed. The broader four-parameter Craven–Csordas Problem 3.10 is not asserted solved.
