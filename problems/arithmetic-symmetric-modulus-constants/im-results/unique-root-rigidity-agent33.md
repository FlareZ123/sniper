# Unique scalar root and complete finite-p extremizer rigidity in dimension two

Agent 33, 2026-12-02. Companion to [the exact formula](exact-two-dimensional-agent33.md) for Zhang Problem 1.17. Analytic; independent review and external priority pending.

For every finite p>1 and m>=2 the exact dimension-two arithmetic symmetric-modulus constant has a **unique** optimizing spectral parameter. The nested maximum reduces to a strictly increasing scalar equation, and every nonzero summand in every extremizing family has rank one. This is stronger than existence of a two-real-rank-one witness.

## The scalar root

Set s=p-1, r=p/(p-1), and for 0<q<1 define
\[
a=q^s,\quad d=1-a,\quad v=qd,\quad k=1+v,\quad
\phi_s(v)=\frac{1-(1+v)^{-s}}{v}
=s\int_0^1(1+tv)^{-s-1}\,dt.
\]
Let
\[
F_s(q)=\frac{a(1+q)}{d}\phi_s(v).
\]
There is a unique q=q_p in (0,1) solving F_s(q)=1. It is analytic and strictly increasing as a function of p. With
\[
y_p=\frac{1-q_p^p}{1+2q_p-q_p^p},\qquad
t_p=\frac{1-q_p^{p-1}}{1+q_p^{p-1}},\qquad
k_p=1+q_p-q_p^p,
\]
the two-dimensional optimum is
\[
\boxed{a_p(m,2)=
\frac{(k_p^p+q_p^p)^{1/p}}{\sqrt{1+2q_p-q_p^p}}
 (1+q_p^p)^{1/r-1/2}.}
\]
In particular a_p(m,2) is real analytic on 1<p<infinity, and all its scalar parameters can be determined by bisection of a monotone function. No numerical uniqueness assumption is needed.

## Proof of the root reduction

In the previous formula put x=(1-y)/(1+y), z=(1-t)/(1+t). The ratio squared at fixed y is
\[
R_p(x)^2=\min_{0\le z\le1}
 \frac{(1+x^p)^{2/p}(1+z^r)^{2/r}}
 {(1+x)(1-x+2xz)}.
\]
For interior y the unique minimizing z is interior. Its first-order equation, equivalently that of the previous inner maximum, is
\[
(1-y)(1-z^r)=2yz^{r-1}.
\]
Putting q=z^{r-1} gives z=q^s and
\[
y=\frac{1-q^p}{1+2q-q^p},\qquad
x=\frac{q}{1+q-q^p}=\frac qk.
\]
The map q->y is strictly decreasing from 1 to 0: y/(1-y)=(1/q-q^{p-1})/2. Hence q parametrizes every interior y exactly once. Substitution in the value formula gives the displayed expression for a_p at its optimum.

At an interior outer maximum differentiation with respect to x (the inner z derivative vanishes) yields
\[
\frac{x^{p-1}}{1+x^p}=
\frac{z+x(2z-1)}{(1+x)(1-x+2xz)},
\qquad
z=\frac{x+x^{p-1}}{1+2x-x^p}.
\]
Substitute x=q/k, z=q^s and multiply the equality by k/q^s after clearing its positive denominator. The resulting equation is
\[
E=k+2q-q^p k^{-s}-k^{1-s}-q^{1-s}=0.
\]
Writing a=q^s and b=k^{-s}, and using k/q=1/q+1-a, simplifies it to
\[
E/q=(1+1/q)(1-b)-\frac{(1-a)^2}{a}.
\]
This is exactly F_s(q)=1. All algebraic manipulations are reversible on (0,1). The previously established strict a_p(m,2)>1 excludes the two outer endpoints (which both have value 1), so at least one such stationary point exists.

## Monotonicity and analyticity

The limits of F_s as q->0 and q->1 are 0 and infinity respectively, since phi_s(v)->s at both ends. In the interior,
\[
\frac{d}{dq}\log\frac{q^s(1+q)}{1-q^s}
=\frac{s}{v}+\frac1{1+q},
\quad v'=1-(1+s)q^s<1,
\quad
0\le-\frac{\phi_s'(v)}{\phi_s(v)}\le \frac{s+1}{1+v}.
\]
The last bound follows by differentiating the positive integral for phi and using t/(1+tv)<=1/(1+v). Moreover
\[
v=q(1-q^s)< s q(-\log q)\le s/e<s.
\]
If v'<=0, the phi term in d log F/dq is nonnegative. If v'>0, the magnitude of the negative term is at most (s+1)/(1+v), strictly less than s/v because v<s. Thus F_s'(q)>0 everywhere. This proves unique stationarity and hence unique global outer maximization, with no endpoint ambiguity.

For fixed q, put u=-log q>0 and w(s)=s log(1+q(1-exp(-us))). The alternative expression
\[
F_s(q)=\frac{1+1/q}{4\sinh^2(su/2)}(1-e^{-w(s)})
\]
shows strict decrease in s. Indeed g(s)=log(1+q(1-exp(-us))) is strictly concave, increasing, and g(0)=0; hence s g'(s)<g(s), so w'>0 and s w'/w<2. The logarithmic derivative of its last factor is w'/(e^w-1)<2/s, while the logarithmic derivative of 4 sinh^2(su/2) is u coth(su/2)>2/s. Thus partial_s F_s<0. Both derivatives are analytic on s>0,0<q<1. The implicit function theorem now gives q_p analytic and q_p'>0. The value expression is analytic as well. This does not claim monotonicity of t_p or y_p separately.

## Every extremizer, not merely a construction

Let T=sum T_i and D=sum S(T_i) for any extremizing family in complex dimension two (m>=2). Normalize ||T||_1=2 and apply common phase and unitary similarity as in the exact formula. Then T has entries h+x+ik_0, b_0, -b_0, h-x-ik_0 with h,x>=0, b_0>=0. Its numerator is N_p(hx). Uniqueness forces hx=y_p>0. At t=t_p>0 the weighted nuclear-norm lower bound in the previous proof is strict unless h=x and k_0=0, since its squared slack is t_p^2((h-x)^2+k_0^2). Equality is necessary for the optimum, so h=x=sqrt(y_p), k_0=0. The trace normalization then forces b_0^2=1-y_p (the nuclear square is 2(2y_p+b_0^2)+2b_0^2). In these coordinates
\[
T=T_{y_p}=\begin{pmatrix}2\sqrt{y_p}&\sqrt{1-y_p}\\-\sqrt{1-y_p}&0\end{pmatrix}.
\]
Equality in Schatten Holder further determines D as the unique positive scalar multiple of P^{r-1}, P=I+t_p diag(1,-1), with tr(PD)=2 f_{y_p}(t_p). The scalar is 2 f_{y_p}(t_p)/N_r(t_p)^r.

In fact the total PSD block W=sum_i [|T_i^*|, T_i; T_i^*, |T_i|] is unique in these normalized coordinates. Let M=P^{1/2} T P^{1/2}=U|M| be the polar decomposition (M invertible). Write
\[
W'=\operatorname{diag}(P^{1/2},P^{1/2})W\operatorname{diag}(P^{1/2},P^{1/2})
=\begin{pmatrix}L'&M\\M^*&R'\end{pmatrix}.
\]
Equality of the weighted nuclear inequality says tr(L'+R')=2||M||_1. The PSD matrix [I,-U;-U*,I] has zero trace product with W', since Re tr(U^*M)=||M||_1. Therefore the range of W' lies in its kernel, the graph of U. Consequently M=UR', L'=UR'U*, R'=|M| and L'=|M*|. This is precisely the weighted polar block used for sharpness, and W has rank two.

Every nonzero summand block W_i is PSD and W_i<=W. If T_i had rank two, its block W_i would have rank two with range the graph of its (unitary) polar factor U_i. Equal ranks and range inclusion would force range W=range W_i. Then W itself would satisfy T=U_i R and L=U_i R U_i*, giving D=S(T) and ratio one, contrary to strictness. Thus **every nonzero T_i has rank one**.

All freedom in the normalized extremizing family can be described explicitly. Factor the unique W=FF* with F=[X;Y] full column rank two. Put K=X*X-Y*Y. It is Hermitian and traceless (balanced W); it is nonzero, because K=0 would make W the ordinary polar block of T (X,Y invertible and X*X=Y*Y implies XY^{-1} unitary), again ratio one. Hence K has two eigenvalues of opposite signs. The extremizing families are exactly
\[
T_i=(X\xi_i)(Y\xi_i)^*,\qquad
\sum_{i=1}^{m}\xi_i\xi_i^*=I_2,\qquad \xi_i^*K\xi_i=0,
\]
allowing zero vectors. Necessity follows by expressing each rank-one block W_i as F xi_i xi_i* F*, using full column rank and trace balance. Conversely the frame identity gives W as their sum, the isotropy gives equal top/bottom norms so each block is exactly the polar block of T_i, and the prescribed optimal ratio follows. The frame description includes real two-summand attainment: in a real eigenbasis for K the two orthonormal vectors (1,1)/sqrt2 and (1,-1)/sqrt2 are isotropic. Common scaling, phase and unitary similarity recover every original-coordinate extremizer.

These arguments finish the finite-exponent dimension-two optimization and equality classification. They do not determine the sharp higher-dimensional constants, and do not increment the complete original-problem count. Independent review remains required.
