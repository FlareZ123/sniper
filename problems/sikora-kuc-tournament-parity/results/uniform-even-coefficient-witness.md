# Uniform negative even-coefficient witness

## Theorem

For every \(0<\varepsilon\le C<\infty\), there exist explicit constants \(N=N(C,\varepsilon)\in\mathbb N\) and \(\eta=\eta(C,\varepsilon)>0\) such that, for all real \(a,b\) satisfying
\[
|a|,|b|\le C,\qquad \max(|a|,|b|)\ge\varepsilon,
\]
there is an integer \(1\le m\le N\) for which
\[
E_m(a,b):=(1+a^2)^m\cos(2m\arctan a)
 +(1+b^2)^m\sin(2m\arctan b)\le-\eta.
\]
Equivalently, for
\[
F_0(t)=\cosh(t)\cos(at)+\sinh(t)\sin(bt),
\]
at least one of its first \(N\) nonconstant even Taylor coefficients is strictly negative, uniformly bounded away from zero after multiplication by \((2m)!\):
\[
(2m)![t^{2m}]F_0(t)=E_m(a,b).
\]
In particular, if every even Taylor coefficient of \(F_0\) is nonnegative, then \(a=b=0\). The coefficient identity follows directly by expanding
\[
(2m)![t^{2m}]\cosh(t)\cos(at)=\operatorname{Re}(1+ia)^{2m},\qquad
(2m)![t^{2m}]\sinh(t)\sin(bt)=\operatorname{Im}(1+ib)^{2m}.
\]

## Explicit constants

Put
\[
\theta_-=2\arctan\varepsilon,\qquad
\theta_+=2\arctan C<\pi,\qquad
\gamma=\frac{\pi-\theta_+}{4},\qquad
M_0=\left\lceil\frac{2\pi}{\theta_-}\right\rceil+1.
\]
The intervals
\[
I_c=(\pi/2+\gamma,3\pi/2-\gamma),\quad
I_+=(3\pi/4+\gamma,7\pi/4-\gamma),\quad
I_-=(\pi/4+\gamma,5\pi/4-\gamma)
\]
all have length \((\pi+\theta_+)/2>\theta_+\). On \(I_c\), \(\cos x\le-\sin\gamma\); on \(I_\pm\), \(\cos x\pm\sin x\le-\sqrt2\sin\gamma\). The intervals \((\pi+\gamma,2\pi-\gamma)\) and \((\gamma,\pi-\gamma)\) similarly give \(\sin x\le-\sin\gamma\) and \(-\sin x\le-\sin\gamma\).

**Rotation hitting fact.** If \(\theta\in[\theta_-,\theta_+]\), then from any starting phase \(x\), some \(x+j\theta\pmod{2\pi}\), \(0\le j\le M_0\), lies in any one of these intervals. Indeed, choose a translate of the target interval with left endpoint \(\alpha\in[x,x+2\pi)\), and let \(j=\lfloor(\alpha-x)/\theta\rfloor+1\). Then \(x+j\theta\in(\alpha,\alpha+\theta]\), which lies inside the interval because its length exceeds \(\theta_+\ge\theta\); moreover \(j\le\lfloor2\pi/\theta_-\rfloor+1\le M_0\).

Choose \(q_0<1\) sufficiently close to \(1\) that
\[
1-q_0^{2M_0}
+\frac{2M_0(1+C^2)}{\varepsilon}(1-q_0^2)
\le \frac{\sqrt2\sin\gamma}{2},
\qquad
\frac{(1+C^2)(1-q_0^2)}{\varepsilon}<\frac{\varepsilon}{2}.
\]
Such a choice exists because both left sides tend to zero as \(q_0\uparrow1\). Next choose \(L\ge1\) with \(q_0^{2L}\le\sin\gamma/2\), and set
\[
N=L+M_0,\qquad \eta=\frac{\sin\gamma}{2}.
\]

## Proof

Write \(r_a=\sqrt{1+a^2}\), \(r_b=\sqrt{1+b^2}\), \(\theta_a=2\arctan a\), and \(\theta_b=2\arctan b\).

First suppose \(r_a\ge r_b\), and put \(q=r_b/r_a\) and \(\theta=|\theta_a|\ge\theta_-\).

If \(q\le q_0\), use the rotation hitting fact from starting phase \(L\theta\) to find \(m=L+j\), \(0\le j\le M_0\), with \(\cos(m\theta)\le-\sin\gamma\). Then
\[
\frac{E_m(a,b)}{r_a^{2m}}
=\cos(m\theta_a)+q^{2m}\sin(m\theta_b)
\le-\sin\gamma+q_0^{2L}
\le-\frac{\sin\gamma}{2}.
\]

If \(q>q_0\), set \(x=|a|\), \(y=|b|\). Since \(x\ge\varepsilon\),
\[
x^2-y^2=r_a^2-r_b^2
=r_a^2(1-q^2)
\le(1+C^2)(1-q_0^2),
\]
and hence
\[
|x-y|\le\frac{(1+C^2)(1-q_0^2)}{\varepsilon},
\qquad
|2\arctan x-2\arctan y|
\le\frac{2(1+C^2)(1-q_0^2)}{\varepsilon}.
\]
The second condition on \(q_0\) ensures \(b\ne0\). By the rotation hitting fact, choose \(1\le m\le M_0\) with
\[
\cos(m\theta)+\operatorname{sgn}(b)\sin(m\theta)
\le-\sqrt2\sin\gamma,
\]
using \(I_+\) or \(I_-\). Replacing this equal-radius expression by the actual normalized expression changes it by at most
\[
1-q_0^{2M_0}
+\frac{2M_0(1+C^2)}{\varepsilon}(1-q_0^2)
\le\frac{\sqrt2\sin\gamma}{2}.
\]
Therefore \(E_m(a,b)/r_a^{2m}\le-\sqrt2\sin\gamma/2\).

Now suppose \(r_b>r_a\), and put \(q=r_a/r_b\), \(\theta=|\theta_b|\ge\theta_-\). If \(q\le q_0\), use the rotation hitting fact from starting phase \(L\theta\) to hit the negative-sine interval corresponding to the sign of \(b\). This gives \(m=L+j\le N\) with \(\sin(m\theta_b)\le-\sin\gamma\), while the normalized cosine term has magnitude at most \(q_0^{2L}\). Thus \(E_m(a,b)/r_b^{2m}\le-\sin\gamma/2\).

If \(q>q_0\), the same magnitude and angle estimates apply with \(x=|b|\), \(y=|a|\). Choose \(m\le M_0\) with
\[
\cos(m\theta)+\operatorname{sgn}(b)\sin(m\theta)
\le-\sqrt2\sin\gamma.
\]
The normalized expression \(E_m(a,b)/r_b^{2m}\) differs from this by at most the same perturbation bound, so it is at most \(-\sqrt2\sin\gamma/2\).

In every case \(m\le N\), and \(r_a,r_b\ge1\), whence
\[
E_m(a,b)\le-\frac{\sin\gamma}{2}=-\eta.
\]
This proves the theorem. Finally, if all even Taylor coefficients of \(F_0\) are nonnegative, the theorem excludes every pair with \(\max(|a|,|b|)\ge\varepsilon\) for every \(\varepsilon>0\); therefore \(a=b=0\). \(\square\)

## Status and scope

This is a self-contained coefficient-sign theorem proved in this investigation; its novelty relative to the existing literature has not yet been assessed, and it has not yet received independent review. It does not by itself solve Conjecture 9.1. Its role in the larger argument is to force the phase parameters into a neighborhood of the origin once the finite-sample coefficient-recovery identity is established.
