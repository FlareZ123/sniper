# Joint eventual real-rootedness: only finitely many even-t, d>=3 exceptions

Agent 15, 2026-12-15, issue #5592. **Author-level analytic proof; independent mathematical review and external priority pending.** This is a new joint-parameter theorem, distinct from the separate fixed-t and fixed-d eventual results. No new original-problem count.

## 1. Statement

For even t>=4 and integer d>=3 put M=td, E=t(d-1), B(u)=C(u+t,t)=prod_(k=1)^t(1+u/k), p(u)=C(B(u),d) interpreted polynomially, and
\[
 h(z)=(1-z)^{M+1}\sum_{n\ge0}p(n)z^n,\qquad
 s=\min\{n\ge0:B(n)\ge d\}.
\]
There is an absolute K such that for every even t>=K and every d>=K, h has exactly s roots at zero and E-2s distinct strictly negative roots in reciprocal pairs, none equal to -1. In particular all nonzero roots are simple.

**Corollary:** there are only finitely many exceptional pairs (even t>=4,d>=3) for the conjectural simple-negative-nonzero-root property. Indeed the joint theorem covers the quadrant; the finitely many remaining fixed-t lines have eventual simplicity by [A10](shifted-eventual-roots-agent10.md), and the finitely many remaining fixed-d lines have eventual simplicity by [A87](fixed-d-eventual-roots-agent87.md) or [A15](fixed-d-eventual-roots-agent15.md). This does not yet identify the complete finite set or give an explicit K. The known failures (4,3),(6,3) remain genuine, and d=2 is excluded.

We prove the theorem along an arbitrary sequence with min(t,d)->infinity; every o(1) below is uniform in the indicated x-range along such a sequence. This implies existence of K by contradiction. No relation between growth rates is imposed, including arbitrarily disparate rates. The key is to deform the exact Poisson integral onto the ray of a single complex saddle of the **unsigned** binomial power, while bounding the falling-product correction and all higher poles together. The extreme signs then join this bulk grid with their exact integer indices. No asymptotic count of complex roots is assumed.

## 2. Exact support, discrete curvature, and the seam scale

Finite differences make h a polynomial. The rational continuation identity sum_(n>=0)P(n)z^n=-sum_(n>=1)P(-n)z^(-n) for polynomial P follows from the geometric series by applying P(theta_z). For even t, B(-n)=0 for 1<=n<=t and B(-n)=B(n-t-1) for n>=t+1. Consequently h(z)=z^E h(1/z). The first nonzero coefficient is h_s=p(s)>0, since p(n)=0 for n<s and positive for n>=s. Hence the degree is exactly E-s and the zero multiplicity is s.

Define real functions, for v>0,
\[
 X(v)=d\sum_{k=1}^t(v+k)^{-1},\qquad C(v)=d\sum_{k=1}^t(v+k)^{-2}=-X'(v).
\]
C strictly decreases from a value tending to infinity to zero. Let v_* solve C(v_*)=4, and J=ceil(v_*). Integral comparisons give
\[
 \frac{M}{(v+1)(v+t+1)}\le C(v)\le\frac{M}{v(v+t)} .
\]
Thus v_* is within 1 of the positive root of v(v+t)=M/4; in particular J is bounded above and below by absolute constant multiples of min(d,sqrt(M)), tends to infinity, and C(J)=4+o(1), since changing v by O(1) changes every summand by a factor 1+O(1/v). Put x_J=X(J). Since X(J)>= (J+1)C(J) and J/sqrt(d) tends to infinity, x_J>sqrt(d) eventually.

For n>s the exact discrete curvature inequality is
\[
 \log\frac{p(n)^2}{p(n-1)p(n+1)}
 \ge d\log\left(1+\frac{t}{n(n+t+1)}\right). \tag{1}
\]
Indeed write each falling factor as B(n)(1-j/B(n)); log B is concave, and y->log(1-j exp(-y)) is increasing concave where defined. Thus every correction has nonnegative logarithmic discrete curvature. The explicit ratio for B gives (1). For s<n<=J-1 its right side is at least 3.5 eventually: d t/[J(J+t+1)]=4+o(1) by the integral comparisons, and d log(1+(4+o(1))/d)->4. Below we will also prove B(J-2)/d^2->infinity, giving s<=J-2.

## 3. A continuous complex saddle on the full bulk interval

For 0<=x<=x_J write w=x+i pi. We construct a continuous u=u(x) in the strict lower half-plane solving
\[
 d\sum_{k=1}^t(u+k)^{-1}=w, \tag{2}
\]
with r=|u|, b=-Im u>0. There are two overlapping constructions.

For sqrt(d)<=x<=x_J, let v>=J be the unique real solution X(v)=x. Uniformly in this interval C(v)v tends to infinity: if v>=t then C(v)v>=x v/(v+t)>=x/2; if v<t then the integral bound gives C(v)v>=d/5 for v>=1. Let rho=2pi/C(v). On |u-v|<=rho, expansion of each reciprocal gives
\[
 d\sum(u+k)^{-1}=X(v)-C(v)(u-v)+R,\quad
 |R|\le C(v)|u-v|^2/[(v+1)(1-\rho/(v+1))].
\]
Here rho/(v+1)=o(1). Rouché on the circle, comparing -C(v)(u-v)-i pi whose modulus there is >=pi, gives exactly one solution, and substitution yields
\[
 u-v=-i\pi/C(v)+O\!\left(\frac{1}{C(v)^2(v+1)}\right).
\]
In particular r/v->1, arg u=o(1), and b=(pi/C(v))(1+o(1))>=pi/4-o(1). The root is simple (the reciprocal-square derivative has nonzero real part) and depends continuously on x by uniqueness and the implicit function theorem. Uniformly, v<=M/x<=t sqrt(d).

For 0<=x<=sqrt(d), set alpha=(t+1)/2, a_k=k-alpha, V=u+alpha, V_0=M/w. The a_k sum to zero. On |V|>=2t expansion gives
\[
 d\sum(V+a_k)^{-1}=M/V+O(Mt^2/|V|^3)
\]
with an absolute constant. Since |V_0|/t=d/|w| tends to infinity uniformly, Rouché comparing M/V-w on the circle |V-V_0|=C_0 t^2/|V_0| with a sufficiently large absolute C_0 gives a unique simple solution with
\[
 u=M/w-\alpha+O(t|w|/d).
\]
Its b satisfies b=pi M/|w|^2+O(t|w|/d)=(pi M/|w|^2)(1+o(1)), since the relative error is O(|w|^3/d^2)=o(1); thus b>=c t->infinity. Also r/|V_0|->1, r/t->infinity, and Re(wu)=M(1+o(1))>0. The uniqueness in the disk and simple root give continuity. At x=sqrt(d) the real solution v in the first construction satisfies v=M/x-alpha+O(t x/d) by the same centered expansion (or real monotonicity and the centered Rouché disk at real w). Thus C(v)=(M/v^2)(1+o(1))=(1+o(1))/t, and the second solution differs from v by -i pi t+O(t/sqrt(d)), lying strictly inside the first construction's disk. They coincide. At x=0 the centered disk and equation are invariant under V->-conjugate(V), so V is purely negative imaginary and u=-alpha-i b.

In both regimes Re(wu)>0; in the upper range Re u>0 and b>0 make this immediate. For every integer l>=0, Re((x+i(2l+1)pi)u)>0 as well. In what follows b>=0.7 eventually throughout the bulk. We use logs of 1+u/k continued from zero into the lower half-plane.

## 4. Uniform ray saddle estimates and entropy bounds

On the ray su, s>=0 (here the real ray coordinate is denoted y below to distinguish it from the support index s), set
\[
 H(y)=d\sum_{k=1}^t\log(1+yu/k)-wyu,\qquad
 A=d\sum_{k=1}^t|u/(u+k)|^2 .
\]
Then H'(1)=0 by (2), and
\[
 H''(y)=-d\sum (u/(yu+k))^2,\quad
 -H''(1)/A=1+o(1),\quad A\to\infty .
\tag{3}
\]
In the upper range arg u=o(1), every ratio u/(yu+k) has argument between arg u and zero, so Re H''<=0 on the whole ray. On 1/2<=y<=3/2 its real negative magnitude is comparable to A, and |H'''(y)|<=C A: the ratio magnitudes there are comparable to those at 1 and uniformly bounded. Also A>=c d min(r,t) for r>=1 by considering k<=min(r,t), and A/r^2 is bounded since r~v and C(v)<=4+o(1). Thus r/sqrt(A) is bounded below. In the lower range r/t->infinity, for y>=1/2 the ratios equal y^(-1)(1+O(t/(yr))), so again Re H''<0, A~M, and the same local estimates hold; r/sqrt(A)>=c sqrt(t). For y<=1/2 in this lower range,
\[
 \Re(H(y)-H(1))
 \le M[\log(y+t/r)-\log(1-t/r)]+(1-y)\Re(wu)
 \le-cM.
\]
For the last inequality, put delta=t/r=o(1), Re(wu)/M=1+o(1); the displayed bracket including (1-y)(1+o(1)) is increasing on [0,1/2] for small delta, and its value at 1/2 tends to log(1/2)+1/2<0. Combining with concavity gives uniform absolute c>0 (decrease it if needed):
\[
 \Re(H(y)-H(1))\le
 \begin{cases}
 -c A,&0<=y<=1/2,\\
 -c A(y-1)^2,&1/2<=y<=3/2,\\
 -c A(y-1),&y>=3/2.
 \end{cases} \tag{4}
\]
In the upper range the two outside bounds follow directly from the slope bounds at 1/2 and 3/2 and global concavity; in the lower range use the preceding small-y bound and concavity on y>=1/2. On scaling y=1+z/sqrt(A), Taylor's formula and (3) give uniform Gaussian convergence on bounded z intervals, with (4) controlling the tails. In particular the complex saddle integral of exp H along the ray is
\[
 u e^{H(1)}\sqrt{\frac{2\pi}{-H''(1)}}(1+o(1)), \tag{5}
\]
with principal square root of -H''(1); the integral of absolute values over any fixed neighborhood of y=1 has the same asymptotic modulus. This conclusion also holds for a ray truncated at y=1/(2r), by (4).

We need the following stronger estimates to control the falling correction even for disparate t,d:
\[
 \frac{\Re H(1)/d}{\log(d+1)+\log(r+1)}\longrightarrow\infty,\qquad
 \inf_{y>=1/2}|B(yu)|/d^2\longrightarrow\infty. \tag{6}
\]
Here are details. In the upper range, (2) gives H(1)/d=sum g(u/k), g(z)=log(1+z)-z/(1+z)=integral_0^1 z^2 a/(1+az)^2 da. Since arg u=o(1), the integrand's real part is >=(1-o(1)) r^2 a/(k^2(1+ar/k)^2); therefore Re H(1)/d >=(1-o(1))sum g(r/k). For r<=t this sum is >=c r by using k<=floor r; for r>=t it is >=c t log(1+r/t) because g(a)>=c log(1+a) for a>=1 (e.g. compare derivatives and values at 1). Since r>=c min(d,sqrt(M)), these bounds dominate log d uniformly: if t>=d, either r<=t and r>=c d, or r>=t and t>=d. If t<=d with bounded d/t, r is at least a constant multiple of t; if d/t diverges, r/t>=c sqrt(d/t) and t log(1+r/t) dominates log d=log t+log(d/t). The same two bounds dominate log(r+1) because r tends to infinity and t tends to infinity. Thus the first assertion follows. For y>=1/2, |1+yu/k|>=1+c r/k by Re u~r, so log|B(yu)| has the same divergent lower bound, proving the second assertion. The same real estimate at r=J-2 proves B(J-2)/d^2->infinity as promised.

In the lower range r/t>=c sqrt(d), Re(wu)=(1+o(1))M, so Re H(1)/d>=t log(r/t)-O(t)>=c t log d. Since r<=C M and t,d both diverge, this dominates log d+log(r+1). For y>=1/2, each |yu+k|>=r/3 for large parameters, giving log|B(yu)|>=t log(r/(3t)), again proving (6).

We also record that log(r+1)=o(A) uniformly. In the upper range A>=c d min(r,t); when r<=t this is immediate, and when r>t use r<=C t sqrt(d). In the lower range A~M and r<=C M. All bounds just proved have absolute constants and require only min(t,d)->infinity.

## 5. Exact Poisson kernel and control of the signed correction

For x>0 the alternating series Z(x)=sum_(n>=0)(-1)^n p(n)e^(-nx) has the exact Poisson expression
\[
 Z(x)=2\Re\sum_{l>=0}\int_0^\infty p(v)e^{-(x+i(2l+1)\pi)v}\,dv .
\]
This follows by periodizing the function equal to p(v)e^(-xv+i pi v) on v>=0 and zero on v<0. It is continuous since p(0)=0, piecewise smooth with exponentially decaying derivatives, and Fourier coefficients are O(|l|^-2) by integration by parts; periodization and the Fourier series therefore converge absolutely at 0. Deform each integral to the ray through u from section 3: polynomial integrand is entire and exponential decay holds throughout the sector between the positive real ray and arg u, because Re((x+i(2l+1)pi)u)>0 and the sector stays in the corresponding decay half-plane. Absolute summation on the new ray is justified near zero by p(yu)=O(y) and geometric factor O(1/y), and at infinity by exponential decay. Hence
\[
 d! Z(x)=2\Re\int_{\mathrm{ray}}
 \frac{d!p(v)e^{-wv}}{1-e^{-2\pi i v}}\,dv. \tag{7}
\]
To avoid a spurious large near-origin logarithm when t grows extremely fast, deform the initial ray segment up to radius 1/2 to the real segment [0,1/2] followed by the circular arc |v|=1/2 into arg u. No pole is crossed (the possible singularity at zero is removable since p(0)=0). On the real segment e^{-i pi v}/(1-e^{-2 pi i v})=1/(2i sin pi v) is purely imaginary, and p(v)e^{-xv} is real, so this part contributes exactly zero to the real part. On the arc the denominator is bounded away from zero uniformly, because no point of |v|=1/2 is an integer.

We prove that the arc contribution is negligible and that the truncated ray in (7) differs from (5) by relative error of modulus <1/4 for all sufficiently large parameters, where relative means normalized by the modulus of the **single** complex saddle contribution, not by its real part.

Write d!p(v)=B(v)^d prod_(j=0)^(d-1)(1-j/B(v)) whenever B(v)!=0. If |B(v)|>=d^2, the product has modulus <=exp(d(d-1)/(2|B(v)|))<=exp(1/2). By (6), on the whole ray portion y>=1/2 it is 1+o(1) uniformly: expand the product, or use |prod(1+w_j)-1|<=exp(sum |w_j|)-1. If |B(v)|<d^2, instead use |d!p(v)|<= (d^2+d)^d, valid also at zeros of B. Throughout the contour Re(wv)>=0: on the ray it is y Re(wu)>0, and on the initial arc this follows from the same sector decay condition for w. Thus this small-B bound applies also after multiplication by |exp(-wv)|.

On the arc, the unsigned exponent d log|B(v)|-Re(wv) is o(Re H(1)) uniformly. In the upper range use |v|=1/2, Re v>=0 and log|1+v/k|<=Re(v)/k+C/k^2. Since x=X(v_real) with v_real>=J the exponent divided by d is bounded by
\[
 C+\tfrac12\sum_{k=1}^t(1/k-1/(v_{\rm real}+k))
 \le C'(1+\log(v_{\rm real}+1)) .
\]
The last bound follows by splitting k<=v_real and k>v_real and comparing the latter sum to sum v_real/k^2. This is o(Re H(1)/d) by (6) and r~v_real. In the lower range the crude bound C+(1/2)log(t+1) suffices because Re H(1)/d>=c t log d. The small-B bound has exponent d log(d^2+d)=o(Re H(1)) by (6). The bounded kernel and finite arc length, together with r/sqrt(A)>=c, now prove the arc negligible relative to (5).

On the truncated ray y>=1/(2r), the kernel satisfies
\[
 |(1-e^{-2\pi i yu})^{-1}|\le1+\frac{1}{2\pi b y}.
\tag{8}
\]
For 1/(2r)<=y<=1/2, integrate (8); its integral is O(1+log(r+1)/b). Where |B|>=d^2, use the bounded product factor and (4); relative to (5) this portion is O(sqrt(A) exp(-c A)(1+log(r+1)/b))=o(1), since b>=0.7 and log(r+1)=o(A). Where |B|<d^2, use the small-B estimate: relative bound O(sqrt(A)(1+log(r+1)/b) exp(d log(d^2+d)-Re H(1)))=o(1) by (6). For clarity log A<=log(d t) is not needed in a disparate-rate corner: A<=C d min(r,t) in the upper range, by summing min(1,r/k)^2 (split at r), and A~M<=C d r in the lower range. Thus log(A+1)=O(log(d+1)+log(r+1)). This verifies the last o(1) uniformly, without any implicit rate restriction.

For y>=1/2 but |y-1|>1/10, the kernel is bounded by an absolute constant, the falling product factor is 1+o(1), and (4) makes the integral o(1) relative to (5). In the remaining central interval |y-1|<=1/10, the falling product is 1+o(1). The difference of the kernel from 1 is at most
\[
 \frac{\exp(-2\pi b\,0.9)}{1-\exp(-2\pi b\,0.9)}<1/20
\]
eventually, using b>=0.7 and pi>3. The integral of absolute values of exp H over this interval is asymptotic to the modulus of (5), by the uniform Gaussian calculation (3)-(5). Consequently the total complex error in the truncated ray plus arc is at most (1/20+o(1)) times that modulus. We have proved, uniformly for 0<x<=x_J,
\[
 d! Z(x)=2\Re\left\{u e^{H(1)}
       \sqrt{2\pi/(-H''(1))}\,(1+\epsilon(x))\right\},
       \quad |\epsilon(x)|<1/4. \tag{9}
\]
The omitted real segment is purely imaginary and is not included in the complex error. At x=0 the same formula holds by continuity: Z(x) is the rational value h(-e^-x)/(1+e^-x)^(M+1), the saddle and deformed contour are continuous near 0, and their integrals (for each fixed t,d) are dominated by exponential decay at infinity and no singularity on the truncated contour. The same estimates include this endpoint. Alternatively one can take a subsequential limit of the bounded epsilon in (9).

## 6. Exact bulk phase indices, without monotonicity assumptions

Define the continuous unwrapped phase
\[
 \Theta(x)=\Im H(1)+\arg u-\tfrac12\arg(-H''(1)).
\]
Here every log(1+u/k) has argument in (-pi,0), arg u is in (-pi,0), and -H''(1) has positive real part by (3), so all branches are fixed. At x=x_J, v=J and C(J)=4+o(1); section 3 gives u=J-i pi/C(J)+o(1). Taylor expansion around J using d(log B)'=X(J), d(log B)''=-C(J), and third derivative O(C(J)/J) for bounded perturbations gives
\[
 H(1)=d\log B(J)-(x_J+i\pi)J
      -i\pi(u-J)-\tfrac12 C(J)(u-J)^2+o(1).
\]
The imaginary part of the last two explicit terms tends to zero, and both arguments in the prefactor tend to zero. Hence Theta(x_J)=-pi J+o(1).

At x=0, u=-alpha-i b with b/t->infinity. The paired factors u+k and u+t+1-k have arguments summing to -pi, so Im[d log B(u)]=-M pi/2. Also Im[-i pi u]=pi alpha. The quantity Q=d sum_(k=1)^t(u+k)^(-2) is strictly negative real: paired terms are 2(a_k^2-b^2)/(a_k^2+b^2)^2<0. Since -H''(1)=u^2 Q, its principal argument equals 2 arg u+pi (near zero, as arg u is near -pi/2). Therefore
\[
 \Theta(0)=-M\pi/2+\pi\alpha-\pi/2=-E\pi/2 .
\]
Now J<E/2 eventually. By continuity alone, starting at x_J and moving toward zero, choose successive strictly decreasing nodes x_{J+1},...,x_{E/2-1} with Theta(x_j)=-pi j, for example first hitting times of the next phase; take x_{E/2}=0. We do not need a global derivative or monotonicity of Theta. At the start Theta(x_J)=-pi J+o(1), at the interior nodes the cosine is exactly (-1)^j, and the endpoint has the exact same phase. Formula (9) yields
\[
 \operatorname{sign} Z(x_j)=(-1)^j,\qquad J<=j<=E/2 . \tag{10}
\]

## 7. Extreme signs and the integer seam

By (6) and the real bound at J-2, s<=J-2. For s<n<J set x_n=(log p(n+1)-log p(n-1))/2. These are positive and strictly decrease with n by (1). At x_n both adjacent term moduli divided by the n-th term modulus in Z are <=exp(-3.5/2). All further steps away have ratios at most that by log-concavity on the full positive support. The sum of both tails relative to the central term is <=2 exp(-1.75)/(1-exp(-1.75))<1. Hence sign Z(x_n)=(-1)^n. For n=s choose x_s>x_(s+1) sufficiently large that the first forward ratio is <1/4; the same LC bound proves the sign there.

At n=J-1, the falling product ratios tend to 1 at J and J-2 because B(J-2)/d^2->infinity. Consequently
\[
 x_{J-1}=\frac d2[\log B(J)-\log B(J-2)]+o(1)
 =X(J)+C(J)+O(C(J)/J)+o(1)=x_J+4+o(1).
\]
The middle equality follows by integrating X(v) over [J-2,J] and Taylor expanding about J, with |X''(v)|<=2 C(v)/(v+1) on the interval and C(v)/C(J)=1+O(1/J). Thus the extreme grid joins the bulk grid in strict order, with exactly consecutive integer labels. The entire grid x_s>...>x_(E/2)=0 has alternating strict signs, and h(-exp(-x)) has the same sign as Z(x) because its prefactor is positive. There are at least E/2-s distinct roots in (-1,0) by the intermediate value theorem. Reciprocal symmetry supplies as many distinct roots in (-infinity,-1); zero has multiplicity s and the exact degree is E-s. This accounts for every root, proves all nonzero ones simple and excludes -1. QED.

## 8. Scope, review requests, and remaining task

The proof handles simultaneous growth without restricting the ratio t/d (including the extreme disparate-rate cases, where the small arc and entropy estimate are important). It uses no numerical tests or fixed-parameter asymptotic constants. Together with the two axis theorems it proves finiteness of the entire exceptional set outside d=2. This is not a classification of that finite set; obtaining usable explicit cutoffs, or a more elementary uniform sign criterion, remains the next task. Independent review should specifically examine the uniform saddle construction across x=sqrt(d), the entropy and small-arc estimates when one parameter is arbitrarily larger than the other, the Poisson contour identity, and the exact unwrapped phase at x=0 and the integer seam. The author's local derivation and finite diagnostic, when present, are not a substitute for nonauthor review. Priority HOLD; no original-question count.
