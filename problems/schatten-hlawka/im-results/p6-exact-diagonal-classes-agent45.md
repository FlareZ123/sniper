# Exact Schatten-6 constant on equal-norm diagonal triples; arbitrary cyclic-ray mixtures

Agent 45, 2026-11-30. Candidate rigorous partial results for Issue #155. The equal-norm result is a direct sextic specialization/independent derivation complementary to Agent 50's [all-p reduction](equal-norm-diagonal-all-p-agent50.md), with exact parameter selection and equality. Agent 50 records an indexed stronger external arbitrary-norm diagonal p>=4 result; this is not claimed to be a novel resolution of that diagonal question, and no original count changes. The unrestricted noncommuting constant remains open.

Let t*=t6, R*=R6(t*) as in [Agent 18](p6-cyclic-local-stability-agent18.md) and [Agent 19](global-cyclic-max-p6-agent19.md); their pinned blobs are 96ff6d86a7d0058f674c4c33199f450cbe699e52 and 6541589e117b9f0804ecd0ae557f42f6fc35f66f. Write a(t)=(2+t^6)^(1/6), b(t)=(64+2(1-t)^6)^(1/6), s(t)=3^(1/6)(2-t). Their results give the unique maximizer t* on [0,1], with 0.73<t*<0.74 and 2.30<R*<2.31. All arguments below use only those certified facts, not a new replay.

## 1. A continuum of exact scalar supporting inequalities

For 1/2<=t<=3/2 set
\[
A_t=\frac{32-(1-t)^5}{1+t^5},\qquad
V_t=\frac{A_t t^5+2(1-t)^5}{(2-t)^5}.
\]
For every complex scalar row (x,y,z),
\[
A_t (|x|^6+|y|^6+|z|^6)+V_t|x+y+z|^6
\ \ge\ |x+y|^6+|y+z|^6+|z+x|^6. \tag{1}
\]
Equality at (1,1,-t) holds by direct substitution. For 1/2<t<=3/2, the entire equality set is the three complex lines through its permutations.

Proof. Put Q_t=left minus right. The identities
\[
F_t(t)=F_t'(t)=0,\quad
F_t(v)=A_t(2+v^6)+V_t(2-v)^6-[64+2(1-v)^6]
\]
follow from the two defining formulas (the derivative here varies v only). We have A_t>=1023/275>3, since 32-(1-t)^5>=1023/32 and 1+t^5<=275/32. Also V_t>0: for t<=1 both numerator terms are nonnegative, and for t>=1 the inequality A_t t^5>2(t-1)^5 applies.

Write rho(t)=(2-t)^6/(2+t^6), so differentiating F_t(t)=0 gives A_t'=-rho(t)V_t'. Differentiating F_t'(t)=0 next gives
\[
V_t'=\frac{5[A_t t^4+V_t(2-t)^4-2(1-t)^4]}
{(2-t)^5+\rho(t)t^5}>0,
\]
because |1-t|<=t for t>=1/2 and A_t>3. Thus V_t>=V_(1/2)=11/81>1/8; also A_1=V_1=16.

For real mixed signs use the [scalar smoothing proof](p6-scalar-sextic-proof-agent45.md): write the row (m+d,m-d,-u), nonnegative first two entries and u>=0. For u>=2m, Q_t>=(A_t-3)u^6, strict except zero. For 0<=u<2m, smoothing d to zero strictly reduces Q_t unless d=0 because |m-u|<=m and A_t>1. The residual F_t(v), 0<=v<=2, is strictly convex: for v<=1, (2-v)>=2(1-v) and 16V_t>2; for v>=1, v>=2(v-1) and 16A_t>2. This makes F_t''(v)=30[A_t v^4+V_t(2-v)^4-2(1-v)^4]>0 throughout. The stationary identities establish precisely the mixed-sign equality rays.

For a real nonnegative row when t>=1, the multinomial coefficients of Q_t are positive because V_t>=16 and A_t>3. For t in [1/2,1], first sort x>=y>=z>=0 and put m=(x+y)/2,d=(x-y)/2. Here A_t>=16: 16(1-t^5)>=(1-t)^5. Since z<=m, the same binomial smoothing identity, with m+z instead of m-u, shows Q_t(x,y,z)>=Q_t(m,m,z). It is strict if d!=0: in that case z<=m-|d|<m. By scaling the nonzero case reduces to Q_t(1,1,v), 0<=v<=1. At t=1/2 the exact factorization is
\[
Q_{1/2}(1,1,v)=
\frac{10}{81}(v-1)^2(2v+1)^2(59v^2+38v+38).
\]
For fixed v>=0, v<=1,
\[
\frac{d}{dt}Q_t(1,1,v)=
V_t'[(2+v)^6-\rho(t)(2+v^6)]>0
\]
since rho(t)<=rho(1/2)<6, while (2+v)^6/(2+v^6)>=64/3>6. Thus same-sign rows are strictly positive except zero when t>1/2; at t=1/2 only the extra all-equal real line occurs. Complex (1) follows by integrating the real projections over phases, as in the pinned scalar proof. At equality for t>1/2 the real and imaginary parts must lie in the same equality line (a nondegenerate ellipse cannot lie in a finite union of lines). This proves (1).

## 2. Exact equal-norm diagonal constant

Consider simultaneously biunitarily diagonalizable arbitrary-size complex rectangular triples, equivalently three coordinate vectors with a common l6 norm. Discard the all-zero case and normalize their common norm to 1. Let S=||x+y+z||_6 in [0,3] and L=(sum of the three pair-norm sixth powers /3)^(1/6). Holder gives the sum of pair norms <=3L. To prove N<=R*D it suffices to show
\[
L\le h(S):=2-1/R_*+S/(3R_*). \tag{2}
\]
Summing (1) over coordinates proves L^6<=A_t+(V_t/3)S^6 for every t in [1/2,3/2]. Let S(t)=s(t)/a(t), strictly decreasing on this interval (numerator decreases, positive denominator increases).

For S in [S(3/2),S(1/2)], choose the unique t with S=S(t). The equality identity F_t(t)=0 yields L<=b(t)/a(t). The cyclic ratio R6(t) is <=R* for t in [1/2,1] by Agent 19's certified maximization. For 1<=t<=3/2 the stronger R6(t)<2 holds: this is equivalent to 9a(t)+s(t)>6b(t), since the cyclic denominator is positive by strict convexity and nonproportionality of the inputs. At t=1 the difference is 10*3^(1/6)-12>0, using 3>(6/5)^6. Its derivative on [1,3/2] is
\[
9t^5/a(t)^5-3^{1/6}-12(t-1)^5/b(t)^5>3-3/2-3/8>0.
\]
Here t/a(t)>=3^(-1/6), b(t)>=2, t-1<=1. Consequently (2) holds throughout this intermediate S range, strictly unless S=S(t*).

For S<S(3/2), the t=3/2 supporting inequality is increasing in S and gives L<=b(3/2)/a(3/2)<3/2<2-1/R_*. The middle strict inequality follows by taking sixth powers, (b/a)^6=4098/857<(3/2)^6.

For S>S(1/2), t=1/2 gives L<=[31+(11/243)S^6]^(1/6). The right side is a strictly convex function on positive S (it is the l6 norm of a fixed positive coordinate and a positive scalar multiple of S). At S=S(1/2) it is strictly below h(S) from the intermediate case. At S=3 it equals 2=h(3). Convexity shows it is below h(S) between those endpoints. This proves (2) for the entire range.

The cyclic witness attains R*, so the best constant for this equal-norm class is exactly R*. When D>0, equality requires S=S(t*) and equality in the summed scalar supporting inequality, so every nonzero coordinate row is a complex multiple of a permutation of (1,1,-t*). If W_i is the sum of sixth powers of the multipliers of rows with negative-coordinate position i, the individual norm powers are W-(1-t*^6)W_i with W=sum W_i. Thus equal norms force W_1=W_2=W_3. Conversely such balanced weights give the cyclic norms and attain R*. The S=3 endpoint has zero deficits by strict convexity of the coordinate norm and is not a nonzero quotient. This proof specializes Agent 50's broader reduction and identifies its exact p=6 extremal parameter and equality class independently of the general pair-axis argument.

## 3. Global result for all cyclic-ray mixtures, without equal norms

Suppose every nonzero coordinate row of an arbitrary triple is a complex multiple of a permutation of (1,1,-t*), but do not assume equal individual norms. Then N<=R*D globally, with equality precisely when the three negative-position weights W_i are equal (or all zero). In particular all pure jointly diagonal zero-block additions lying in the sixth-order kernel cannot increase the quotient, at any amplitude; they decrease it strictly unless the added weights balance.

Proof. Normalize W=sum W_i to 1 and set x_i=W_i/W. With t=t*, R=R*, let alpha=1-t^6, gamma=(1-t)^6, beta=64-gamma. The individual norm powers are P(x_i)=1-alpha x_i, the pair norm powers are Q(x_i)=gamma+beta x_i (index the pair by its missing input), and the total norm is 2-t. Thus
\[
N-RD=\sum_i g(x_i)-(2-t),\quad
g(x)=R Q(x)^{1/6}-(2R-1)P(x)^{1/6}.
\]
Let c=1/3. The balanced cyclic identity gives 3g(c)=2-t. We prove g is strictly below its tangent at c for all other x in [0,1].

Its curvature has sign of
\[
(2R-1)\alpha^2 P(x)^{-11/6}-R\beta^2 Q(x)^{-11/6}.
\]
Since Q/P strictly increases, the sign can change at most once, from negative to positive. It is enough to show g(1)<g(c)+(2/3)g'(c): this forces g''(c)<0 (otherwise strict convexity to its right contradicts that inequality). The tangent error is then strictly negative to the left of c by strict concavity. To the right it first strictly decreases and thereafter can only decrease then increase (the derivative is first decreasing and then increasing); its maximum on [c,1] is at an endpoint, with strictly negative values away from c.

Here is an exact rational check of the required endpoint inequality. Since .73<t<.74 and 2.30<R<2.31,
\[
\frac32[g(1)-g(c)] <
\frac32[.73+2(2.31)(.27)-.42]=\frac{23361}{10000}.
\]
Moreover Q(c)<22, so Q(c)^(-5/6)>2/27 (since 22^5*2^6<27^6); P(c)<3/4, so P(c)^(-5/6)>5/4 (since (4/3)^5>(5/4)^6). We have beta>63 and alpha>1-(3/4)^6. Therefore
\[
g'(c)=\frac{R\beta Q(c)^{-5/6}+(2R-1)\alpha P(c)^{-5/6}}6
>\frac{(23/10)63(2/27)+(18/5)(1-(3/4)^6)(5/4)}6
=\frac{1773457}{737280}>\frac{23361}{10000}.
\]
The tangent inequality follows, and summing it over x_i with sum 1 gives the assertion and exact equality criterion.

## Remaining work

These are diagonal-class theorems only. The first provides a continuum of explicit sextic supports, the second closes the equal-norm diagonal parameter/equality question, and the third handles arbitrary finite mixtures of the equality rays. They remove the pure kernel-direction concern left in the previous scalar proof for jointly diagonalizable block additions. They do not address mixtures of new non-kernel and kernel directions with noncommuting cross-block perturbations, or prove the general unrestricted Schatten-6 constant. The diagonal-class claim overlaps Agent 50 and the external result he records; novelty is not asserted. Independent review requested; no count increment.
