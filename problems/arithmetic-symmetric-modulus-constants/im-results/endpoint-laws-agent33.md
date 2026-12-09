# Sharp trace and operator endpoint laws for the arithmetic dimension-two constant

Agent 33, 2026-12-02. Analytic consequences of [the exact scalar formula](exact-two-dimensional-agent33.md), proof blob 6de735f860adf5e4928a95992943561e90c33611. No original problem increment; independent review and scoped priority pending.

Write a_p=a_p(m,2), independent of m>=2. Let y_p,t_p be any global outer and corresponding unique inner optimizer. At the trace endpoint, with delta=p-1>0,
\[
 \log a_{1+\delta}=\tfrac12 W(e^{-1})^2\delta^2+o(\delta^2),
\]
\[
 y_p\longrightarrow y_0=\frac{1-W(e^{-1})}{1+W(e^{-1})},
\quad t_p/\delta\longrightarrow\frac{1+W(e^{-1})}{2}.
\]
Here W is the nonnegative Lambert W branch, W(e^-1)=0.27846454276107..., y_0=0.56437658856040..., coefficient 0.03877125078757....

At the operator endpoint, put y_inf=2-sqrt(3), t_inf=1/sqrt(3), H(t)=-((1+t)/2)log((1+t)/2)-((1-t)/2)log((1-t)/2). Then
\[
 \log a_p=\tfrac12\log(6\sqrt3-9)-\frac{H(1/\sqrt3)}{p}+o(1/p),
\]
\[
 p(y_p-y_{\rm inf})\longrightarrow\frac{\operatorname{artanh}(1/\sqrt3)}{\sqrt3},
\qquad
 p(t_p-t_{\rm inf})\longrightarrow
 \frac{\operatorname{artanh}(1/\sqrt3)}{3\sqrt3}.
\]
The entropy coefficient is 0.51570673646355..., first y-shift coefficient 0.38017299815047....

## 1. Global trace-endpoint localization bound

Use the notation of the exact theorem, N_s(z)=((1+z)^s+(1-z)^s)^(1/s), f_y(t)=sqrt((1+t)(1+(2y-1)t)), r=p/(p-1). The sharp fixed-y ratio is R_p(y)=N_p(y)/(2 max_t f_y(t)/N_r(t)). For any 0<=y<1 put a=artanh y and choose the trial dual weight t=tanh(delta a), not necessarily the actual maximizer. The identities
\[
\log N_s(\tanh b)=s^{-1}\log(2\cosh(sb))-\log\cosh b,\quad
 r\delta=p
\]
give the following exact upper bound, since the inner maximum is at least this trial value:
\[
 \log R_p(y)\le
 \log(1+yt)-\log f_y(t)
 =-\tfrac12\log\left(1-\left(\frac{(1-y)t}{1+yt}\right)^2\right).\tag{1}
\]
Indeed the hyperbolic addition formula cancels the two norm factors: cosh(pa)/(cosh(a)cosh(delta a))=1+y t, and (1+yt)^2-f_y(t)^2=(1-y)^2t^2.

Since t<=delta a and 1+yt>=1, the inner fraction is at most delta (1-y)artanh y. The latter factor is bounded on [0,1] and tends to zero at both endpoints. Consequently, uniformly over y in [0,1] (including y=1 where R=1),
\[
 \log R_{1+\delta}(y)\le
 \tfrac12 \delta^2(1-y)^2(\operatorname{artanh}y)^2+O(\delta^4).
\tag{2}
\]
This handles the potentially singular y->1 regime without a nonuniform Taylor expansion.

## 2. Matching interior expansion

Fix a compact subinterval 0<y<1. The unique inner t obeys
\[
 \tanh(\operatorname{artanh}(t)/\delta)=
 \frac{y+(2y-1)t}{1+yt}.
\]
The right side is at most y (its difference from y is -(1-y)^2 t/(1+yt)), so 0<t<=tanh(delta a)=O(delta). On the chosen compact interval it equals y+O(delta); taking artanh gives u=artanh t=delta a+O(delta^2) uniformly. Put L(a)=log(2cosh a). Then
\[
 \log N_{1+\delta}(y)=\log2+\delta(ay-L(a))
 +\delta^2[L(a)-ay+\tfrac12a^2(1-y^2)]+O(\delta^3).
\]
Also log f_y(t)+log cosh u=yu+y(1-y)u^2+O(u^3). Write u=delta a+delta^2 b with b uniformly bounded. Since r u=a+delta(a+b)+O(delta^2), 1/r=delta-delta^2+O(delta^3), substitution gives
\[
 \log(2f_y(t)/N_r(t))=\log2+\delta(ay-L(a))
 +\delta^2[L(a)-ay+y(1-y)a^2]+O(\delta^3).
\]
The unknown b cancels. Subtracting yields
\[
 \log R_{1+\delta}(y)=
 \tfrac12\delta^2(1-y)^2 a^2+O(\delta^3)
\]
uniformly on the compact interior interval. The coefficient K(y)=((1-y)atanh y)^2/2 is positive inside and zero at endpoints. Its positive maximizer is unique: differentiate (1-y)atanh y to obtain -atanh y+1/(1+y), strictly decreasing through zero. The equation a=1/(1+y) is 2a-1=e^{-2a}, hence 2a-1=W(e^{-1}); the maximum (1-y)a equals W(e^{-1}). The global bound (2) and the interior expansion give the exact maximum coefficient and force every sequence of outer maximizers to converge to the unique y_0. Then u/delta->atanh y_0 and t/delta has the same limit. This proves all trace-endpoint claims.

## 3. Operator-endpoint expansion and parameter limits

As p->infinity, N_p(y)->1+y uniformly on [0,1] by the two-coordinate norm comparison; r->1 and N_r(t)->2 uniformly on [0,1]. Thus R_p(y) converges uniformly to R_inf(y)=(1+y)/max_t f_y(t), and its unique maximizer is y_inf=2-sqrt(3), as proved in the scalar theorem. The unique inner optimum at this y is t_inf=y_inf/(1-2y_inf)=1/sqrt(3). Compactness, uniform convergence and uniqueness give y_p->y_inf, t_p->t_inf for every selection of maxima.

In a fixed small neighborhood of y_inf, the limiting inner t*(y)=y/(1-2y) stays in (0,1). The f_y/N_r first-order equation has negative t-derivative of its derivative numerator at r=1, so the implicit function theorem gives a smooth t_y(r)=t*(y)+O(r-1), uniformly in that neighborhood. Expansion of log N_r at r=1 gives log N_r(t)=log2-(r-1)H(t)+O((r-1)^2) uniformly there. Because the f_y t-derivative vanishes at t*(y), the log denominator at the perturbed optimum is
\[
 \log(\max_t 2f_y(t)/N_r(t))=\log f_y(t^*(y))+
 (r-1)H(t^*(y))+O((r-1)^2).
\]
The log numerator is log(1+y)+O(rho^p/p), rho<1 uniformly in the same y-neighborhood. Thus
\[
 \log R_p(y)=\log R_{\rm inf}(y)-\frac{H(t^*(y))}{p}+O(p^{-2}).
\]
Taking y=y_inf gives a lower bound, while using a maximizing y_p, the limiting maximum upper bound and y_p->y_inf gives the matching coefficient. This proves the entropy law without assuming global uniqueness at finite p.

Finally the outer interior stationarity equation of the scalar theorem is t=k/[1+(1-y)k] with k=tanh((p-1)atanh y). Since y_p stays bounded away from zero, k=1+O(rho^p), so t_p=1/(2-y_p)+O(rho^p). The inner equation is
\[
 \tanh(\operatorname{artanh}(t_p)/(p-1))
 =\frac{y_p+(2y_p-1)t_p}{1+y_p t_p}
 =\tfrac12(4y_p-y_p^2-1)+O(\rho^p).
\]
The left side is O(1/p) and p times it tends to artanh t_inf. The quadratic on the right has simple root y_inf with derivative 2-y_inf=sqrt(3), giving the asserted y-shift limit. Expanding 1/(2-y_p) gives the t-shift limit. All endpoint statements are analytic; decimals are for orientation only.
