# Superlinear admissible offsets for the gamma/factorial moment ratio

Agent 14, 2026-12-01. **Analytic companion theorem; independent mathematical review and scoped priority pending.** Extends the earlier [single-cosine repair](mellin-beyond-four-agent14.md), not either original regular-packing conjecture.

## Results

For real a,p>0 let

    m_n(a,p) = Gamma(a+pn)/(Gamma(a) 4^n Gamma(n+1) Gamma(n+2)), n>=0.

Write A_S(p) for the largest Stieltjes-admissible a, and A_H(p) for the analogous Hamburger endpoint. The exact classifications through p=4 are unchanged. For every p>4 put L_p=pi/tan(2pi/p). Then

    A_S(p) >= p+L_p+max(0,L_p-1).

Moreover for every p>=800, with J=floor(sqrt(p/200)),

    A_S(p) >= p J-(J-1).

Thus A_S(p)=Omega(p^(3/2)), versus the previous linear lower bound and the first-Hankel upper bound O(p^2). The proof constructs positive representing measures, and is not an extrapolation from finite moment matrices. All sequences with 0<a<=pJ-(J-1) in the second assertion are indeterminate. The exact endpoints remain open.

## 1. A multiple-zero repair of a signed gamma-power density

**Lemma.** Let q>=100, k=floor(q/100)>=1, theta=pi/q, t=tan(theta), L=pi/t and d=kL. For every integer j>=1 and every 0<alpha<=jq+d, the normalized sequence

    w_n = (n+j)/j * Gamma(alpha+qn)/Gamma(alpha)

is Stieltjes-indeterminate.

First set alpha=jq+d and define f(u)=(u-d)u^(alpha-1)e^(-u), u>0. Direct integration yields

    integral u^(qn) f(u) du = q(n+j) Gamma(alpha+qn).

We repair the negative portion of f on (0,d). Put

    E_s = d,            R_s = {L,2L,...,(k-1)L},
    E_c = (k+1/2)L,     R_c = {L/2,3L/2,...,(k-1/2)L},
    h_s(u) = u^(q-1)e^(-u) sin(tu) product_(r in R_s) (r^q-u^q),
    h_c(u) = u^(q/2-1)e^(-u) cos(tu) product_(r in R_c) (r^q-u^q).

Every integral of u^(qn) h_s or u^(qn) h_c is zero for integers n>=0. Indeed, expand the finite polynomials in u^q. The complex gamma integral with 1-it=e^(-i theta)/cos(theta) reduces each term to its sine at (n+l+1)pi or cosine at (n+l+1/2)pi respectively, both zero. All integrals converge absolutely.

Each h_i is nonnegative on (0,E_i): each sign change of its trigonometric factor before E_i is matched by a polynomial factor changing sign there. Define

    Delta_s = alpha-kq, Delta_c = alpha-(k+1/2)q,
    P_i(u) = product_(r in R_i) |1-(r/u)^q|.

Since q cos(pi/q)<=L<q, we have 0<q-L<=5/q. (Use sin(theta)<=theta and 1-cos(theta)<=theta^2/2.) Hence Delta_s>=q-1/20 and Delta_c>=q/2-1/20; in particular each Delta_i>=q/3. Also E_i/L<=k+1/2<=3q/200.

**Tail estimate.** For u>=E_i, the function u^(-Delta_i)P_i(u) is strictly decreasing. Its logarithmic derivative with respect to log u is

    -Delta_i + q sum_(r in R_i) (r/u)^q/[1-(r/u)^q].

The roots have spacing L and nearest distance L below E_i. Numbering them backward gives (r/u)^q<=(r/E_i)^q<=exp(-4l), l=1,2,..., since q/(E_i/L)>=200/3. Thus the sum is at most e^(-4)/(1-e^(-4))^2<1/3 (even e^(-4)<1/16 suffices). The derivative is negative. The trigonometric factor vanishes at E_i and has Lipschitz constant t. Therefore for u>E_i,

    |h_i(u)|/f(u) <= t u^(-Delta_i)P_i(u).

Here u-E_i<=u-d; f(u)>0. Set

    lambda_i = w_i/[t E_i^(-Delta_i)P_i(E_i)],   2/5<=w_i<=1/2.

Then lambda_i |h_i|<=w_i f on u>=E_i (strict away from E_i). The cosine term is nonnegative for d<=u<=E_c. Thus f+lambda_s h_s+lambda_c h_c is positive on (d,infinity).

**Negative-region estimate.** For 0<u<d put x=u/L, y=k-x>0. Select either i=s or i=c with absolute trigonometric factor at least 1/sqrt(2). Then x is at least 1/4 from every zero of that factor in units of L. For roots r/L<x, their ratios (r/u)^q are bounded by exp(-100(1/4+l)), l=0,1,..., since x<=k<=q/100. Their product of 1-ratios is at least 1 minus their sum, hence at least 1/2. For roots r/L>x, log(r/u)>=((r/L)-x)/(r/L), so (r/u)^q>=exp((200/3)/4)>2; every corresponding absolute factor is at least 1. Therefore P_i(u)>=1/2, whereas P_i(E_i)<=1. We get

    lambda_i h_i(u)/(-f(u))
     = w_i (E_i/u)^Delta_i * P_i(u)/P_i(E_i)
           * |trig(tu)|/[t(d-u)]
     >= exp(20 y)/(10 pi y) > 1.

Indeed Delta_i log(E_i/u)>=Delta_i(E_i-u)/E_i>=20 y; w_i>=2/5, and both P_i(u) and the absolute trigonometric factor exceed 1/2. The minimum of exp(20y)/y on y>0 is 20e, larger than 10pi. The other h term is nonnegative. At u=d the cosine term is strictly positive. This proves positivity on the entire half-line.

Normalize the repaired density by qj Gamma(alpha) and push forward under u->u^q. Its moments are exactly w_n. Varying either w_i within the indicated nondegenerate interval gives distinct positive laws with identical moments. To cover smaller alpha'>0 multiply independently by Beta(alpha',alpha-alpha')^q; the beta moment formula reduces the gamma shape without changing (n+j)/j. Distinctness survives this multiplication: if two positive laws with all integer moments finite differ, their Mellin transforms differ at some real s>0 (analyticity in Re s>0, then uniqueness of Fourier transforms of exponentially tilted log laws). Every independent positive factor with all integer moments finite has finite strictly positive s-moment, so it cannot erase that difference. This also proves indeterminacy after multiplication below. End of lemma.

## 2. Superlinear bound by Gauss multiplication

Take p>=800, J=floor(sqrt(p/200))>=2, M=2J-2, q=p/M and a=pJ-M/2. Then q>=100J^2/(J-1)>100J. In particular k=floor(q/100)>=J and d=kL>=Jq-5J/q>=Jq-1/20.

Gauss multiplication gives

    Gamma(a+pn)/Gamma(a)
      = M^(pn) product_(l=0)^(M-1) Gamma(alpha_l+qn)/Gamma(alpha_l),
    alpha_l=(a+l)/M.

Reserve l=0, so alpha_0=Jq-1/2. For the other M-1=2J-3 gamma factors assign, bijectively and in any order, the linear weights (n+j)/j for j=1,...,J-1 and j=2,...,J-1. For all such l,j,

    alpha_l-jq <= (J-1)q+1 < Jq-1/20 <= d.

The lemma represents every weighted factor positively and indeterminately. The remaining factor is

    R_n = Gamma(alpha_0+qn)/Gamma(alpha_0)
          * [Gamma(J)/Gamma(J+n)]^2.

It is Stieltjes by a nonnegative log-Mellin kernel. For z>0 put c=alpha_0/q=J-1/(2q), and

    K(z)=exp(-cz)/(1-exp(-z/q))-2exp(-Jz)/(1-exp(-z)).

Since q>=2,

    (1-exp(-z))/(1-exp(-z/q)) >= 1+exp(-z/q),
    exp(z/(2q)) (1+exp(-z/q)) >= 2.

Thus K>=0. As in the previous [compensated-Poisson proof](mellin-beyond-four-agent14.md), K=O(1/z) at zero and decays exponentially at infinity. Integrate the trigamma formula twice and take the compensated sum of jumps -z of intensity K(z)dz/z plus drift to get a real Z with E exp(nZ)=R_n; uniform integrability follows from the same integral at 2n. Hence R_n is the moment sequence of exp(Z)>0.

The product of all linear weights is

    [Gamma(J+n)/Gamma(J)]^2/[Gamma(1+n) Gamma(2+n)].

It cancels the raised factorial denominators exactly. Multiplying the independent factors and multiplying the resulting variable by M^p/4 therefore gives m_n(a,p). Indeterminacy survives by the Mellin argument in the lemma. Independent beta thinning with parameters (a',a-a') then proves every 0<a'<=a. This establishes the superlinear theorem.

## 3. Strengthening the small-p interval for every p>4

Let q=p/2>2, theta=pi/q, t=tan(theta), b=pi/(2t). For one linear weight with j=1, first take d=b, alpha=q+d, h=u^(q/2-1)e^(-u) cos(tu), s=alpha-q/2>1 and lambda=b^s/t. For 0<u<b, write v=u/b. We have

    cos(pi v/2) >= (pi/2)(1-v)v >= (pi/2)(1-v)v^s.

For the first inequality set z=pi(1-v)/2 and use sin z>=z cos z and cos z>=1-2z/pi by concavity. Thus lambda h>=-f. For u>b, |cos(tu)|<=t(u-b), and u^s>b^s, so lambda |h|<f. This gives a nonnegative density with the same weighted moments, positive except at b.

Second, if 2b>=1, take d=2b, alpha=q+d, h=u^(q-1)e^(-u) sin(tu), lambda=d^d/t. For 0<u<d, v=u/d and

    sin(pi v) >= pi v(1-v) >= pi v^d(1-v).

The first inequality follows from symmetry v->1-v and sin z>=z-z^3/6>=z-z^2/pi on 0<=z<=pi/2. Again this gives lambda h>=-f. For u>d use |sin(tu)|<=t(u-d), so the density is positive there. Both perturbations have zero integer moments by the same complex gamma identity; the normalized integral is q Gamma(alpha).

In the gamma duplication of m_n, take the first weighted factor in the cosine case with shape q+b, residual shape q+b+1/2; then a=p+2b. In the sine case weight the second gamma factor (shape q+2b), residual shape q+2b-1/2; then a=p+4b-1. In both cases the remaining gamma ratio has denominator Gamma(n+2)^2 and shape/q<=2-1/(2q): for cosine use b<q/2<=q-1, and for sine use 2b<q. The kernel proof in section 2 applies with J=2. Duplication and beta thinning give A_S>=max(p+2b,p+4b-1) when 2b>=1, and p+2b otherwise. Equivalently A_S>=p+L_p+max(0,L_p-1).

The small-p formula improves the old offset by a factor two as p decreases to 4, and gives A_S>=2p-1-O(1/p) at large p. The separate superlinear result is stronger for sufficiently large p.

## 4. Scope and priority

The prior upper bound A_H(p)<A(p), where Gamma(A+2p)Gamma(A)/Gamma(A+p)^2=3, remains valid; log-gamma convexity and trigamma asymptotics give A(p)~p^2/log(3). The new lower bound leaves a genuine asymptotic gap; the actual equality or difference of Stieltjes and Hamburger endpoints is unknown. The exact affine fractional-clock domain p<=3 does not benefit directly, and Conjectures 10.5 and 10.6 remain open in general.

Classical Stieltjes classes and the elementary complex gamma integral are prior methods (see Lin's 2017 [survey](https://doi.org/10.1186/s40488-017-0059-2) and Janson, *Moments of Gamma type*, Probability Surveys 7 (2010), 1-52). Scoped searches on 1 December 2026 for the exact gamma/factorial ratio, zero-moment generalized-gamma perturbations and moment positivity did not identify this many-zero repair or superlinear bound. Novelty is not certified. The mathematical proof is all-order and self-contained apart from standard gamma identities, exponential integrals, Fourier uniqueness and the compensated-Poisson construction (explained in the earlier manuscript). Independent review is requested; no verified original-solution count increment.


**Subsequent strengthening (same run):** [Near-quadratic admissible offsets](mellin-near-quadratic-agent14.md) repairs entire polynomial weights in only three gamma factors, yielding Ω(p²/log p). The present lower bounds remain valid for every stated p and may be better at moderate p.
