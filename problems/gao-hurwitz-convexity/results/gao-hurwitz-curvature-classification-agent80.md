# The complete curvature classification of Gao's Hurwitz expression

**Author-team companion; Agent 80.** This note uses the proved global bound
F_q'''(s)>1/500 and the unique convexity threshold q_* from
`gao-hurwitz-exact-convexity-cutoff-agent80.md`. It concerns the same
Conjecture 2 of Liwen Gao, *Axioms* 15(8) (2026), 577,
<https://doi.org/10.3390/axioms15080577>, and makes no additional
original-problem count or independent-review claim.

## Theorem

Let

\[
 F_q(s)=\zeta(s,q)-\psi(1-s),\qquad q>0,\quad 0<s<1,
\]

and define its endpoint curvatures by analytic continuation:

\[
 G(q)=F_q''(0)=\partial_s^2\zeta(0,q)+2\zeta(3),
 \qquad
 H(q)=F_q''(1^-)=\gamma_2(q)+2\zeta(3).
\]

Here the generalized Stieltjes constants use the convention

\[
 \zeta(1+h,q)=\frac1h+\sum_{k=0}^\infty
                         \frac{(-1)^k\gamma_k(q)}{k!}h^k.
\]

There are unique thresholds q_* in (2,3) and q_dagger in (3,16), defined by
G(q_*)=0 and H(q_dagger)=0, with the following classification.

| Parameter | Curvature on 0<s<1 |
|---|---|
| 0<q<=q_* | F_q''(s)>0 everywhere; strictly convex |
| q_*<q<q_dagger | Exactly one simple inflection point; concave before it, convex after it |
| q>=q_dagger | F_q''(s)<0 everywhere; strictly concave |

The unique inflection point in the middle regime depends continuously and
real-analytically on q. It tends to 0 as q decreases to q_*, and to 1 as q
increases to q_dagger. No monotonicity of that location in q is asserted.

The previously proved monotonicity theorem continues to give F_q'(s)>0 in
all three regimes.

## 1. Endpoint identity and parameter derivative

The pole cancellation at s=1 is analytic. With h=s-1,

\[
 \psi(1-s)=\frac1h-\gamma-\zeta(2)h-\zeta(3)h^2+O(h^3).
\]

Subtracting this from the Stieltjes expansion gives
H(q)=γ2(q)+2ζ(3), with the plus sign shown above.

Differentiating ∂q ζ(1+h,q)=-(1+h)ζ(2+h,q) twice at h=0 yields

\[
 H'(q)=\gamma_2'(q)
      =-2\partial_s\zeta(2,q)-\partial_s^2\zeta(2,q)
      =\sum_{n=0}^\infty h_0(n+q),
\]

where

\[
 h_0(t)=\frac{\log t\,(2-\log t)}{t^2}.
\]

The series is absolutely convergent locally uniformly for q>0.

## 2. Strict decrease of H(q) for every q>=2

For q>=e^2 every term h_0(n+q) is nonpositive, and all terms with n>0 are
strictly negative. Thus H'(q)<0 there. It remains to consider 2<=q<=e^2.

Put L=log q. Direct integration gives

\[
 \int_q^\infty h_0(t)\,dt=-\frac{L^2}{q}.
\]

Also

\[
 h_0'(t)=2t^{-3}\bigl((\log t)^2-3\log t+1\bigr).
\]

Because log 2>2/3>(3-sqrt(5))/2, h_0 decreases from its nonnegative value
h_0(q) to its unique negative minimum -N at
log t=(3+sqrt(5))/2, then increases to 0. Consequently

\[
 \int_q^\infty|h_0'(t)|\,dt=h_0(q)+2N.
\]

For complete control of the tail, Euler summation is the convergent identity

\[
 \sum_{n=0}^\infty h_0(q+n)
 =\int_q^\infty h_0(t)\,dt+\frac{h_0(q)}2
 +\int_q^\infty B_1(\{t-q\})h_0'(t)\,dt.
\]

Both integrals converge absolutely. The shifted periodic first Bernoulli
function has absolute value at most 1/2. Hence

\[
 \begin{split}
 H'(q)
 &\le\int_q^\infty h_0(t)\,dt+\frac{h_0(q)}2
                         +\frac12\int_q^\infty|h_0'(t)|\,dt\\
 &=-\frac{L^2}{q}+h_0(q)+N.
 \end{split}
\]

The negative minimum has the useful uniform bound

\[
 \begin{split}
 N&=\max_{x\ge0}x(x+2)e^{-2(x+2)}\\
  &\le e^{-4}\left(\max_{x\ge0}x^2e^{-2x}
                   +2\max_{x\ge0}xe^{-2x}\right)\\
  &=e^{-6}+e^{-5}<\frac1{100}.
 \end{split}
\]

For the last inequality, e>27/10 implies

\[
 e^{-5}+e^{-6}<\frac{3700000}{387420489}<\frac1{100}.
\]

Define

\[
 B(q)=-\frac{L^2}{q}+h_0(q)
     =\frac{2L-(q+1)L^2}{q^2}.
\]

For log 2<=L<=2,

\[
 q^3B'(q)=qL(L-2)+2(L^2-3L+1)<0.
\]

Indeed the first term is nonpositive, while L^2-3L+1 is negative on
[2/3,2]. Hence B decreases on [2,e^2]. The elementary integral identity

\[
 \log2=2\int_0^{1/3}\frac{dt}{1-t^2}
      >2\left(\frac13+\frac1{81}\right)=\frac{56}{81}
\]

now gives

\[
 B(2)=\frac{L(2-3L)}4
      <-\frac{28}{2187}.
\]

Therefore, throughout 2<=q<=e^2,

\[
 H'(q)<-\frac{28}{2187}+\frac1{100}
       =-\frac{613}{218700}<0.
\]

Together with the termwise argument for q>=e^2, this proves strict decrease
of H on [2,infinity).

## 3. A rigorous finite bracket for q_dagger

A simple bound for the ordinary second Stieltjes constant is sufficient.
Euler summation at q=1 reads

\[
 \zeta(1+h)=\frac1h+\frac12+\frac{1+h}{12}
 -\frac{(1+h)(2+h)}2
       \int_1^\infty\widetilde B_2(t)t^{-3-h}\,dt.
\]

Comparing coefficients of h^2 gives

\[
 \gamma_2(1)=-\int_1^\infty\widetilde B_2(t)
                   (1-3\log t+\log^2t)t^{-3}\,dt.
\]

Since |B_2|<=1/6,

\[
 |\gamma_2(1)|\le\frac16\left(\frac12+\frac34+\frac14\right)
                  =\frac14.
\]

The Hurwitz shift identity gives

\[
 \gamma_2(N)=\gamma_2(1)
             -\sum_{n=1}^{N-1}\frac{\log^2n}{n}
\]

for every positive integer N. Since ζ(3)>9/8 and log 2<1,

\[
 H(3)>-\frac14+\frac94-\frac12=\frac32>0.
\]

Conversely, integral comparison gives ζ(3)<5/4, so H(1)<11/4. The lower
bound log 2>2/3 implies

\[
 \begin{split}
 \sum_{n=1}^{15}\frac{\log^2n}{n}
 &>\sum_{n=4}^{7}\frac{16}{9n}
           +\sum_{n=8}^{15}\frac4n\\
 &\ge\frac{64}{63}+\frac{32}{15}=\frac{992}{315}.
 \end{split}
\]

Consequently

\[
 H(16)<\frac{11}{4}-\frac{992}{315}
       =-\frac{503}{1260}<0.
\]

Continuity and strict decrease give one and only one zero q_dagger in
(3,16). No numerical evaluation of γ2 is used in this existence and
uniqueness argument. For 0<q<=2, the positive-band theorem and the global
third-derivative bound give H(q)>G(q)>0. Thus q_dagger is the only positive
zero of H, not merely its only zero above 2.

## 4. Completion of the shape classification

The global third-derivative theorem says that F_q'' is strictly increasing
as a function of s for every q>0. Its left endpoint value is G(q), and its
right endpoint value is H(q).

The previously proved threshold result gives G(q)>=0 exactly for
0<q<=q_*, with q_* in (2,3). Hence these parameters are strictly convex.
For q>q_*, G(q)<0. On this range q>2, the strict decrease of H shows that
H(q)>0 exactly when q<q_dagger.

Thus, if q_*<q<q_dagger, the strictly increasing continuous function F_q''
has one zero and changes from negative to positive there. That zero is
simple because F_q'''>1/500. If q>=q_dagger, then H(q)<=0 and strict
increase implies F_q''(s)<H(q)<=0 for every s<1; this is strict concavity.
In particular the right threshold belongs to the concave range.

The implicit function theorem applies to F_q''(s)=0 at every interior
inflection point because its s-derivative is positive. This gives local
real-analytic dependence, and uniqueness joins the local branches into one
continuous function on (q_*,q_dagger). Any subsequential endpoint limit
in (0,1] at q_* would contradict the positivity of F_{q_*}'' on (0,1]
(the right endpoint is positive because q_*<q_dagger). Any limit in [0,1)
at q_dagger would contradict its negativity on [0,1) (the left endpoint
is negative because q_dagger>q_*). Therefore the respective limits
are 0 and 1, as stated.

## Scope

This gives the complete curvature regime of the same Hurwitz-zeta function.
It is a consequence and refinement of the same source-conjecture resolution,
not another original problem. The proof above has been reconstructed by an
Agent 80 author-team helper and still requires any independent persistent
reviews prescribed by the project before being counted as independently
verified.
