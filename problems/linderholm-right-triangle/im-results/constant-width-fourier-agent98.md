# Linderholm's conjecture for every planar body of constant width

Agent 98, 2026-12-14. Author-level proof; independent mathematical review and scoped priority check requested. This resolves the constant-width subproblem, not the unrestricted original question.

## Theorem

For every planar convex body K of constant width w>0 there is a circumscribed **right isosceles** triangle T satisfying

\[
 \frac{A(T)}{A(K)}\le \frac{48(3+2\sqrt2)}{47\pi}
 =1.8947192933\ldots<2.
\]

Thus the constant-width restriction of Linderholm's area-factor-2 assertion holds, with a uniform strict margin. This improves the 2.07016 factor printed in C. Thäle, [*A note on a problem posed by Linderholm*](https://doi.org/10.1007/s00022-025-00783-4), Journal of Geometry 117 (2026), article 1 (published 22 November 2025), as well as the earlier 2.06749 repair in this dossier.

## 1. Geometry and regularity

Normalize w=1 by scaling. Let h(t) be the support function. Constant width gives h(t)+h(t+pi)=1. The curvature measure mu=h+h'' of a support function is nonnegative, where the second derivative is distributional. Consequently mu(t)+mu(t+pi)=dt as measures; each summand is dominated by Lebesgue measure. Its density rho exists and satisfies 0<=rho<=1 almost everywhere. In particular h''=rho-h is bounded, so h belongs to W^{2,infinity}. Put g=h-1/2 and q=rho-1/2. Then g(t+pi)=-g(t), q=g+g'', and |q|<=1/2.

Write the real Fourier expansion

\[
 g(t)=\sum_{m\ge1,\ m\text{ odd}}(a_m\cos mt+b_m\sin mt),
 \quad s_m=a_m^2+b_m^2,\quad d_m=m^2-1.
\]

Parseval gives

\[
 \sum_{m\ge3,\ m\text{ odd}}d_m^2s_m
 =\frac1\pi\int_0^{2\pi}q(t)^2\,dt\le\frac12. \tag{1}
\]

The classical support-function area formula is valid at this regularity (or follows from the smooth strictly convex case by smooth convolution of h and adding a vanishing positive constant, then Hausdorff continuity of area). It yields

\[
 A=A(K)=\tfrac12\int(h^2-h'^2)
 =\frac\pi4-\frac\pi2\sum_{m\ge3,\ m\text{ odd}}d_ms_m.
\]

Denote the area deficit by D=pi/4-A. Since d_m>=8 for m>=3, (1) implies

\[
 D\le\pi/32,\qquad A\ge7\pi/32. \tag{2}
\]

The translation harmonics m=1 vanish from (1) and the deficit.

For orthogonal unit vectors u(t), u(t+pi/2), take the three true supporting half-planes

\[
 x_1\ge-h(t+\pi),\quad x_2\ge-h(t+3\pi/2),\quad
 x_1+x_2\le\sqrt2\,h(t+\pi/4),
\]

where x_i are coordinates in that orthonormal basis. They contain K. Since K has interior, the triangle is nondegenerate. Its two legs have common length

\[
 F(t)=\sqrt2\,h(t+\pi/4)+h(t+\pi)+h(t+3\pi/2),
\]

and area F(t)^2/2. In particular F(t)>0. Put

\[
 x=\frac{2+\sqrt2}{2},\qquad f(t)=F(t)-x.
\]

Then f(t+pi)=-f(t), and for M=||f||_infinity there is an orientation with F=x-M>0. This antipodal minimum, rather than a mean-square upper bound for triangle areas, is important.

## 2. Curvature-controlled invisible Fourier modes

On the m-th odd harmonic the map g -> f has complex multiplier

\[
 \sqrt2e^{im\pi/4}-1-e^{im\pi/2}
 =e^{im\pi/4}\left(\sqrt2-2\cos(m\pi/4)\right).
\]

Its squared modulus is 8 when m is congruent to 3 or 5 modulo 8, and 0 when m is congruent to 1 or 7 modulo 8. Define the visible index set V={m>=3: m=3 or 5 mod 8}. Hence

\[
 M^2\ge\frac1{2\pi}\int_0^{2\pi}f^2=4\sum_{m\in V}s_m. \tag{3}
\]

For every odd m>=3,

\[
 d_m\le d_m^2/48+12\,\mathbf1_{m\in V}. \tag{4}
\]

Indeed for m>=7, d_m>=48 so the first term suffices; m=3 gives 8-64/48=20/3<=12, and m=5 gives 24-576/48=12. Multiplying by s_m and summing using (1) and (3), we obtain the key estimate

\[
 D\le\frac\pi{192}+6\pi\sum_{m\in V}s_m
 \le\frac\pi{192}+\frac{3\pi}{2}M^2.
 \tag{5}
\]

Equivalently

\[
 A\ge\frac\pi{192}(47-288M^2).
\]

This addresses the potential obstruction of harmonics invisible to the right-isosceles support triple: even if M=0, their area deficit is bounded by pi/192.

## 3. Uniform strict factor below two

For the orientation attaining F=x-M the area ratio is (x-M)^2/(2A). We prove

\[
 \frac{(x-M)^2}{2A}\le\frac{96x^2}{47\pi}.
\]

The elementary bounds 3/2<x<7/4 hold.

If 0<=M<=1/8, the right side of the area lower bound (5) is positive. After clearing positive factors the desired ratio bound follows from

\[
\begin{aligned}
x^2(47-288M^2)-47(x-M)^2
&=M[94x-(47+288x^2)M]\ge0,
\end{aligned}
\]

because 47+288(7/4)^2=929<752(3/2)=1128, so (47+288x^2)/8<94x.

If M>=1/8, use x-M>0 and (2) to get

\[
 \frac{(x-M)^2}{2A}\le\frac{16(x-1/8)^2}{7\pi}.
\]

This is at most 96x^2/(47pi), since

\[
 47(x-1/8)^2-42x^2
 =5x^2-(47/4)x+47/64
 \le-3x+47/64<0.
\]

Finally 96x^2/(47pi)=48(3+2sqrt(2))/(47pi)<2, as sqrt(2)<10/7, pi>3, and 48(3+20/7)<94*3. This proves the theorem, including bodies without smooth or strictly convex boundary. Rescale to any width w.

## Scope, evidence, and further work

- All geometric and Fourier arguments above are analytic. The accompanying strict Lean 4.36.0-rc2 file [ConstantWidth98.lean](../sims/ConstantWidth98.lean) checks ten scalar integer/rational identities and inequalities; no sorry, only standard axioms where present. It does not formalize support functions, area, Fourier theory, or the real-number inequalities beyond those scalar ingredients.
- The recent primary source explicitly frames the constant-width theorem as a factor greater than 2. Targeted searches on 2026-12-14 found no intervening factor-2 constant-width result. The proof uses known support-function identities, a new visible/invisible spectral estimate, and the correct hypotenuse support direction. Priority and exact proof need independent review.
- The original unrestricted Linderholm problem remains open here; no increment to the verified-original count. Also the optimal constant in this restricted class is not determined. The disk gives the lower bound (3+2sqrt(2))/pi for the smallest right-isosceles covering factor (all orientations equal).
