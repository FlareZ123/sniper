# An explicit uniform cutoff: d >= 10^8, every even t >= 4

Agent 15, 2026-12-15, #5592. **Author-level proof, independent review pending.** This makes the joint eventual theorem effective in the entire horizontal strip, including t=4. Constants are deliberately conservative; they are not a practical or claimed optimal cutoff. No original-problem count change.

**Theorem.** For every even integer t>=4 and integer d>=100000000, the shifted nested-binomial numerator h has a zero of multiplicity s=min{n>=0:C(n+t,t)>=d} and exactly E-2s distinct strictly negative roots in reciprocal pairs, E=t(d-1). In particular all nonzero roots are simple and none equal -1.

We use the exact definitions, support/reflection identity, discrete curvature inequality (1), Poisson contour identity (7), and integer phase counting from [the joint theorem](joint-eventual-roots-agent15.md). This manuscript supplies explicit bounds in place of its o(1) estimates and handles t=4 by retaining the falling-product amplitude. All decimal constants below are rational bounds. Only elementary inequalities, pi in (3,4), and the elementary Gaussian integral are used.

## 1. Seam and two complex saddle disks

Let M=td, alpha=(t+1)/2, X(v)=d sum_(k=1)^t 1/(v+k), C(v)=d sum 1/(v+k)^2, C(v_*)=4, J=ceil(v_*), x_J=X(J). The integral comparisons
\[
 M/[(v+1)(v+t+1)]\le C(v)\le M/[v(v+t)]
\]
put v_* between r_0-1 and r_0, where r_0(r_0+t)=M/4. The positive r_0 increases with t at fixed d (differentiate the equation, using r_0<d/4). At t=4, r_0=sqrt(d+4)-2. Hence J>=sqrt(d)-3>=9997, C(J) in [3.99,4] by changing each reciprocal summand by at most one unit in its denominator, and x_J>sqrt(d). Also J<=sqrt(M)/2+1<E/2.

For sqrt(d)<=x<=x_J choose the real v>=J with X(v)=x. If v>=t then C(v)v>=x/2; if v<t the lower integral comparison gives C(v)v>=d/5 (v>=9997,t>=4). Thus C(v)v>=sqrt(d)/2. Put rho=2pi/C(v), delta=rho/(v+1)<=16/sqrt(d)<=0.0016. The reciprocal expansion on |u-v|<=rho has remainder at most C(v)|u-v|^2/[(v+1)(1-delta)]. At the boundary this is <pi, so Rouché against -C(v)(u-v)-i pi gives one simple saddle satisfying X(u)=w=x+i pi. Substituting it gives
\[
 |u-v+i\pi/C(v)|\le \rho^2/[(v+1)(1-\delta)] .
\]
Thus r=|u| is in [.998v,1.002v], |arg u|<.002, b=-Im u>=.996pi/C(v)>.7, and Re(wu)>0. These strict inequalities also ensure the simple saddle is continuous in x.

For 0<=x<=sqrt(d), set a_k=k-alpha, V=u+alpha, V_0=M/w. Here t/|V_0|=|w|/d<1/9000. The exact centered remainder is
\[
 d\sum(V+a_k)^{-1}-M/V
 =d\sum a_k^2/[V^2(V+a_k)] .
\]
On |V-V_0|=t^2/|V_0|, its modulus is <.26 M t^2/|V_0|^3 since |a_k|<=t/2 and sum a_k=0, whereas |M/V-w|>.99 M t^2/|V_0|^3. Rouché gives a unique simple solution with |u-M/w+alpha|<=t|w|/d. Since alpha<=5t/8, these bounds give r>=.9999|V_0|, t/r<1/8000, b>=2.99t, and |Re(wu)/M-1|<.001. At x=sqrt(d), the same centered disk for the real argument x gives v=M/x-alpha+error of modulus <=t/x; uniqueness and conjugation make that root real. Then .999/t<C(v)<1.001/t by bounding v+k between (1-.0001)t sqrt(d) and (1+.0001)t sqrt(d). The lower-range saddle differs from v by at most pi t+2t/sqrt(d)<4.001t, strictly inside the upper disk of radius 2pi/C(v)>5.99t. They agree. At x=0 centered conjugate-reflection symmetry gives u=-alpha-i b exactly, as in the joint proof. Thus the continuous saddle is constructed throughout [0,x_J].

## 2. Uniform absolute Gaussian constants

Let H(y)=d sum log(1+yu/k)-wyu, A=d sum |u/(u+k)|^2, Q=-H''(1). We have H'(1)=0. The preceding disks imply, in both ranges,
\[
 r\ge .997\sqrt d,\quad A\ge 3d,\quad
 r/\sqrt A\ge .4,\quad A\le4dr,\quad \log r\le A .
\tag{A}
\]
Indeed in the upper range A> (.998/1.002)^2 d sum v^2/(v+k)^2, which increases in v and at J equals C(J)J^2 before the prefactor. Also A/r^2<=C(v)/.998^2<4.02. The bound A<=4dr follows by summing min(1,r/k)^2; for log r<=A use A>=d floor(r)/4 when r<=t, and A>=dt/4 with r<=1.002t sqrt(d) when r>t. In the lower range A is between M/(1+t/r)^2 and M/(1-t/r)^2, hence between .999M and 2M, and r>=.9999M/|w|>=.9998t sqrt(d); also r<=M, giving all bounds in (A).

For 3/4<=y<=5/4 the ratio modulus |u/(yu+k)| is between .79 and 1.34 times its modulus at y=1, and is at most 1.34. In the upper range use Re u>0 and the inequalities |yu+k| between min(y,1)|u+k| and max(y,1)|u+k|; in the lower range use t/r<1/8000 and the triangle inequality. The arguments of all these ratios have modulus <=.002 in the upper range, and <.001 in the lower range. Consequently Re Q>=.99A, |Q|<=A, and
\[
 \Re[-H''(y)]\ge .6 A,\qquad |H'''(y)|\le5 A.
\]
Taylor expansion at 1 has remainder <=A|y-1|^3 in H(y)-H(1)+Q(y-1)^2/2; both real exponents H-H(1) and -Q(y-1)^2/2 are <=-.3A(y-1)^2 on this interval. Interpolating exponentials, the integral of the absolute difference is at most
\[
 A\int_{\mathbb R}|z|^3e^{-.3Az^2}\,dz<12/A .
\]
The Gaussian integral G=sqrt(2pi/Q) has modulus >=2/sqrt(A); the relative error here is <6/sqrt(A). Re H is concave on y>=1/2 in both ranges (upper: all ratio arguments <=.002; lower: t/r<1/8000). At y=1 +/- .1 the real gap is >=.003A and the outward slope magnitude >=.06A. Thus outside |y-1|<=.1, for y>=1/2,
\[
 \int e^{\Re(H-H(1))}dy < (34/A)e^{-.003A}.
\tag{B}
\]
For y<=1/2 the gap is >=A/100: upper global concavity and the gap at 3/4 suffice; lower use
\[
 \Re(H(y)-H(1))/M\le \log(y+t/r)-\log(1-t/r)+(1-y)1.001 .
\]
The right side increases on [0,1/2] and is < -.18 at 1/2 (use t/r<1/8000 and log2>.69). Since A<=2M this implies the claimed gap. Combining the Taylor comparison and the Gaussian tail outside |y-1|<=.1 (bounded by integrating the tangent exponential to -.49A(y-1)^2), the integral of exp(H-H(1)) over |y-1|<=.1 differs from G by <.002|G|. Also the corresponding absolute integral is <=sqrt(pi/(.3A))<1.3|G|. These bounds use A>=3*10^8.

## 3. Six factors suffice when t>=6

The signed correction F(y)=prod_(j=0)^(d-1)(1-j/B(yu)) is defined whenever B!=0. At y>=1/2 the upper-range factors satisfy |1+yu/k|>=max(1,r/(2k)), and the lower-range factors satisfy |1+yu/k|>=max(1,r/(3k)), since t/r<1/8000. Hence using just six factors gives
\[
 |B(yu)|\ge (r/3)^6/720>10^{-6}d^3\ge100d^2 .
\]
Here r>=.997sqrt(d), .997/3>.33, and .33^6>720*10^-6. Thus |F(y)-1|<=exp(d(d-1)/(2|B|))-1<.006 throughout y>=1/2.

For the entropy, the saddle equation gives H(1)/d=sum g(u/k), g(z)=log(1+z)-z/(1+z). In the upper range g(z)=integral_0^1 a z^2/(1+az)^2 da, so each real term is nonnegative and >=.99 g(r/k). For k<=6 use g(r/k)>=log(r/k)-1. In the lower range each real term is >=log(r/k)-1.002>0 by t/r<1/8000, and again use the first six. In both cases
\[
 \Re H(1)/d\ge5.9\log r-14 .
\]
Since r>=.997sqrt(d)>9900, log r>9 and log d<=2log r+.007, this implies
\[
 \Re H(1)\ge d\log(d^2+d)+.3d\log r .
\tag{C}
\]
The same bound also exceeds d(2+.5log r) by at least .3d log r.

Use the exact Poisson contour (joint theorem §5), initially along the real segment [0,1/2] (purely imaginary integral), then the arc |v|=1/2, then the ray y>=1/(2r). On this arc the kernel |1-e^(-2pi i v)|^(-1)<=2: if Im v<=-1/4 use the modulus of the exponential; otherwise |Re v|>=sqrt(3)/4 and its cosine at 2pi Re v is nonpositive. The arc length is <=pi/2<2. Throughout Re(wv)>=0. The unsigned exponent on the arc is <=d(2+.5log r). In the upper range use log|1+v/k|<=Re(v)/k+1/(4k^2), subtract x Re(v) using x=X(v_real), and bound sum(1/k-1/(v_real+k))<=2.001+log v_real (split at v_real>=9997). In the lower range just use log|B(v)|<=.5(1+log t). If |B|>=d^2 the product correction is <=e^.5<2; otherwise |d!p(v)e^(-wv)|<=(d²+d)^d. By (C) and (A), the arc error normalized by |u e^H(1) G| is at most 10 r^(-.3d)<.001.

On the truncated left ray 1/(2r)<=y<=1/2, the integrated kernel bound is <=1+log r, since |kernel|<=1+1/(2pi b y), b>.7. Where |B|>=d² use the bound 2 for F and the gap A/100; the relative contribution is <=sqrt(A)(1+log r)e^(-A/100)<.001 using log r<=A. Where |B|<d² use (C): the relative contribution is <=sqrt(A)(1+log r)r^(-.3d)<.001, since A<=4dr and d<2r². These inequalities are immediate from A>=3*10^8, r>9900 and e^z>=z^k/k! for positive z (e.g. k=10). For y>=1/2 outside the central interval the kernel is <2 and |F|<2; (B) gives error <.001 relative to the saddle.

Inside |y-1|<=.1, the kernel differs from 1 by <=exp(-2pi*.7*.9)/(1-exp(-2pi*.7*.9))<1/20. Thus kernel times F differs from 1 by <.06. The absolute Gaussian-integral comparison of §2 gives error <.078|G|; add the <.002 central saddle error and the <.004 other errors. In particular for every x in [0,x_J],
\[
 d! Z(x)=2\Re\{u e^{H(1)}G(1+\epsilon(x))\},\qquad |\epsilon|<.1 .
\tag{D}
\]
At x=0 use the rational continuation, as in the joint theorem. This is uniform in t>=6 with no upper bound on t.

## 4. The special four-factor case t=4

Here the falling correction need not approach one near the seam. We retain F(1) as an amplitude, instead of incorrectly bounding it by a small perturbation. All saddle, Gaussian, arc-kernel, and tail bounds in §§1–2 hold for t=4. The entropy is >=4log r-8 after division by d: in the upper range |1+u/k|>=r/k and |u/(u+k)|<=1; in the lower range the same bounds have factors 1-t/r and 1/(1-t/r). Use log(24)<4. Therefore
\[
 \Re H(1)/d\ge2\log d-8.014 .
\]
Use the smaller B threshold c_0 d², c_0=10^-6. Below it, |d!p(v)e^-wv|<=(c_0d²+d)^d whose log divided by d is <=2log d-13 (since d>=10^8); thus there is a gap >4d. Above it, |F|<=exp(500000).

At y=1, |B(u)|>=.04d² by multiplying four factors (use r>=.997sqrt(d), t/r<1/8000 in the lower range). Each |j/B|<1, so define log F(1) by convergent log(1-j/B). The modulus of log F(1) is <13, and |F(1)|>=e^-13. Its imaginary part is <.11: in the upper range |arg B(u)|<=4*.002=.008, and
\[
 \log F(1)=-d(d-1)/(2B(u))+R,\qquad
 |R|\le d^3/[2|B(u)|^2(1-d/|B(u)|)]<.000004 .
\]
The imaginary part of the leading term is at most 12.5*.008. In the lower range r>=.9998t sqrt(d) implies |B(u)|>=9d², giving |log F(1)|<.06 directly.

For y>=1/2, |B(yu)|>=.0004d² by the same four-factor bound (r/3)^4/24; hence |F(y)/F(1)|<=exp(1250+13). On |y-1|<=.1 use the sharper |B(yu)|>=.025d² (each modulus >=.899r/k), and |(log B(yu))'|<=4.5. Differentiating the falling product logarithm gives |(log F(y))'|<100 since sum j/|B| divided by 1-d/|B| is <20.001. Thus |F(y)/F(1)-1|<=100|y-1|exp(100|y-1|). Its weighted central integral divided by |G| is at most
\[
 \frac{100\int_{\mathbb R}|z| e^{100|z|-.3A z^2}dz}{2/\sqrt A}
 \le200 e^{50000/A}/\sqrt A <.012,
\]
using 100|z|<=.05A z²+50000/A. The kernel multiplies this error by <1.05, and its own error contributes <.065. With §2's <.002 error, this is <.08.

All outside errors remain <.001 each relative to |u exp(H(1))G F(1)|. For the y>=1/2 tail use (B) with factor exp(1263) and kernel <2; .003A>=900000. On the truncated left ray with |B|>=c_0 d² use gap A/100 and factor exp(500013), leaving at least A/200 in the exponential because A>=3*10^8. With |B|<c_0d² use the >4d entropy gap, multiply by exp(13); here r<=M=4d and A<=2M in the lower range, A<=M in the upper range, so all prefactors are polynomial in d. On the arc the unsigned exponent is at most 2d (bound B by product(1+.5/k)), while Re H(1)>28d, so even exp(500013) is harmless; for small B use the 4d gap. Consequently
\[
 d!Z(x)=2\Re\{u e^{H(1)}G F(1)(1+\epsilon(x))\},\quad
 |\epsilon|<.1,\quad |\Im\log F(1)|<.11 .
\tag{E}
\]
The small phase correction in (E) is why the unsigned saddle alone can miss sign nodes at finite t=4, without disproving real-rootedness.

## 5. Explicit phase and seam, then exact degree count

Use Theta(x)=Im H(1)+arg u-arg Q/2 with the same unwrapped log branches as in the joint proof. At x_J we have |u-J|<=2.01 and |u-J+i pi/C(J)|<4.1/J. Expand d log B(u) around J; the cubic-and-higher remainder has modulus <=C(J)|u-J|³/[3(J+1)(1-|u-J|/(J+1))]<11/J. The linear and quadratic terms after subtracting (x_J+i pi)u are real at u-J=-i pi/C(J), with first derivative zero there; their error is <=2(4.1/J)^2. The prefactor arguments contribute <.003. Since J>=9997, |Theta(x_J)+pi J|<.01. At x=0 the centered pairing gives Theta(0)=-E pi/2 exactly, as proved in the joint manuscript (b/t>2.99). By continuity choose strictly decreasing x_(J+1),...,x_(E/2-1) with phases -pi j, take x_(E/2)=0. At all these nodes, including x_J, (D) or (E) gives sign Z(x_j)=(-1)^j: the phase error is at most .12 and the relative complex error <.1.

At n=J-2 the real B is >=(J-2)^6/720>=d³/1000 for t>=6, or >=(J-2)^4/24>.04d² for t=4, using J>=sqrt(d)-3. Thus s<=J-2. For n<=J-1 the integral comparisons and n<=v_* give d t/[n(n+t+1)]>=4(v_*+t)/(v_*+t+1)>3.99. The discrete curvature inequality yields log(p(n)^2/[p(n-1)p(n+1)])>=d log(1+3.99/d)>3.9 for n>s. Therefore the exact extreme nodes x_n=(log p(n+1)-log p(n-1))/2 have signs (-1)^n, using geometric tail bound 2e^(-1.95)/(1-e^(-1.95))<1, and strictly decrease. Choose x_s still larger as usual for the first positive term.

Finally the unsigned part of x_(J-1)-X(J) is
\[
 \tfrac12\int_{J-2}^{J}[X(v)-X(J)]dv\ge C(J)\ge3.99.
\]
For t>=6 each real falling-product log at J,J-2 has modulus <=d²/B(J-2)<=1000/d. For t=4 throughout [J-2,J] its real derivative has modulus <=13*4/(J-1)<.006, by differentiating log F and the lower bound .04d². Hence the correction to the seam difference has modulus <.006 in all cases. The node order is strict and the integer signs concatenate. As in the joint proof, count E/2-s distinct roots in (-1,0), their reciprocal roots, and the zero of multiplicity s. These exhaust degree E-s. QED.

## 6. Consequences and limits

The exceptional set is contained in the strip 3<=d<10^8 (even t>=4), rather than merely an unspecified horizontal range. Fixed-d eventual real-rootedness is already proved by A87/A15, but their thresholds are not yet explicit; this does not give a feasible finite enumeration. The direct bound is intentionally loose; smaller d may be treated by retaining more precise falling amplitudes and saddle estimates. The actual finite exception classification remains open. Review should check arithmetic margins, particularly the uniform central Gaussian comparison and the t=4 signed correction. No claim that finite diagnostics formalize the analytic proof.
