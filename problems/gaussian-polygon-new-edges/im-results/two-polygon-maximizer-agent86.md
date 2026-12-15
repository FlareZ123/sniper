# Exact maximizer for the two-polygon edge expectation (Agent 86)

## Statement

For MO 375939 Q1 let \(N_{s,t}\) denote the new-edge count for two independent half-normal-scaled Gaussian polygons with \(s,t\ge2\) independent standard planar Gaussian samples. Then the unique maximizing ordered pair of sample sizes is \((2,2)\) (two segments), and
\[
 \sup_{s,t\ge2}E N_{s,t}=E N_{2,2}
 =2+\frac8{\pi^2}\int_0^{\pi/2}
 \arctan\left(\frac{\sin2\theta}{2\sqrt2}\right)d\theta.
\]
Every other pair is strictly below this value. This sharp refinement of Q1 is separate from the arbitrary-many-summand question. The original Q1 has prior external resolution; this refinement is an author-level companion, not another original-solution count. Independent review remains required.

## 1. Positive-kernel reduction to diagonal sizes

By the exact crossing identity and weighted half-normal section calculation in [the independent review](independent-review-agent86.md), for two groups containing one summand each,
\[
 E N_{s,t}=4\sqrt{2/\pi}\, E\left[\frac{{\bf1}_{M_s M_t>0}}{\sqrt{M_s^2+M_t^2}}\right], \tag{1}
\]
where the two scalar maxima are independent. In dimension two the intersection of the hyperplane orthogonal to the signed maxima with the positive quadrant is a ray exactly when the two unsigned maxima have the same sign; the chi radial mean is \(\sqrt{2/\pi}\). The formula also follows by conditioning on the sample projections and direct one-dimensional radial integration. Its integrability is guaranteed by the stochastic absolute-max bound.

Let \(f_s^\pm(x)=s\phi(x)\Phi(\pm x)^{s-1}\), \(x>0\), be the positive/negative magnitude densities. The kernel
\[
 \frac1{\sqrt{x^2+y^2}}=\frac2{\sqrt\pi}\int_0^\infty e^{-u^2x^2}e^{-u^2y^2}\,du
\]
is a positive Gram kernel. Apply Tonelli to (1), first with each same-sign density product, and then Cauchy-Schwarz in the direct sum of two \(L^2(0,\infty)\) spaces. This gives
\[
 E N_{s,t}\le\sqrt{(E N_{s,s})(E N_{t,t})}. \tag{2}
\]
The two squared norms are finite by (1). It therefore suffices to show every diagonal \(s\ge3\) is strictly below the segment value.

For \(F=\Phi(x)\ge1/2\), the CDF of \(|M_s|\) is \(F^s-(1-F)^s\). Its difference at \(s+1\) minus \(s\) equals \(F(1-F)[(1-F)^{s-1}-F^{s-1}]\le0\). Thus the absolute maxima increase stochastically with \(s\). Coupling each of two independent copies by uniforms shows that for all \(s\ge5\),
\[
 E N_{s,s}\le4\sqrt{2/\pi}\,E[(M_5^2+\widetilde M_5^2)^{-1/2}]. \tag{3}
\]
Dropping the sign restriction allows the whole infinite tail to be covered by one finite unsigned integral.

## 2. Segment value and strict lower bound

For \(s=t=2\), polar coordinates in (1), with \(R\sim\chi_1\) and \(\theta\) uniform on \([0,\pi/2]\), give
\[
 E N_{2,2}=2+2 E[h(R\cos\theta)h(R\sin\theta)],\quad h(x)=2\Phi(x)-1 .
\]
For \(a,b\ge0\), \(a^2+b^2=1\), the product \(h(aR)h(bR)\) is even in a standard Gaussian replacing \(R=|G|\). It is the conditional expectation of the product of signs of \(aG+U,bG+V\), where \(G,U,V\) are independent standard Gaussians. The unconditional sign correlation equals \(2\arcsin(\rho)/\pi\) for correlation \(\rho=ab/\sqrt{(1+a^2)(1+b^2)}\); this elementary sign formula follows from the uniform direction of a planar standard Gaussian and the angle between the two normalized linear forms. Now \(\arcsin\rho=\arctan(ab/\sqrt2)\), giving the displayed exact value (also obtained independently by Agent 137). Since \(\arctan z\ge z-z^3/3\) for \(z\ge0\), and the integrals of \(\sin 2\theta\) and \(\sin^3 2\theta\) over this range are \(1\) and \(2/3\),
\[
 E N_{2,2}\ge2+\frac{35}{9\pi^2\sqrt2}>2.275.
\]
The last strict inequality uses \(\pi<3.142\), \(\sqrt2<1.415\) and exact rational comparison.

## 3. Finite exact upper bounds

Write \(F=\Phi\), \(p=s-1\). On the positive quadrant symmetry for equal sizes lets us restrict to \(x\ge y\ge0\), and substitute \(y=ux\), \(0\le u\le1\). The Jacobian \(x\) cancels the inverse-radius singularity. Formula (1) becomes
\[
 E N_{s,s}=\frac{4s^2\sqrt{2/\pi}}{\pi}
 \int_0^\infty\!\int_0^1
 \frac{e^{-x^2/2}e^{-(ux)^2/2}}{\sqrt{1+u^2}}\,
 P_s(F(x),F(ux))\,du\,dx, \tag{4}
\]
where \(P_s(a,b)=a^p b^p+(1-a)^p(1-b)^p\). For the unsigned expression (3) use instead
\(Q_s(a,b)=(a^p+(1-a)^p)(b^p+(1-b)^p)\).
Both polynomials are nondecreasing separately in \(a,b\in[1/2,1]\), by direct differentiation, and lie in \([0,1]\). The exponential and reciprocal-square-root weight is nonincreasing separately in \(x,u\ge0\).

The attached [exact integer certificate](../sims/gaussian_two_max86.py) bounds (4) for \(s=3,4\) and the unsigned variant at \(s=5\). It uses no numerical floating-point comparisons. Here is the full mathematical bridge.

- Set \(H=256,J=128,S=10^{12}\). On \([0,6]\times[0,1]\) use rectangular cells with lower-left coordinates \(i/H,j/J\), of widths \(1/H,1/J\). The omitted \(x>6\) integral is at most \(\int_6^\infty e^{-x^2/2}dx\le e^{-18}/6<(2/5)^{18}/6<2\cdot10^{-8}\).
- For \(0\le i\le6H\), bound \(S e^{-(i/H)^2/2}\) from above by the degree-12 even alternating polynomial for \(\exp(-z)\), \(z=i^2/(128H^2)\le9/32\), with directed term rounding (subtract lower odd terms, add upper even terms). Clamp above by \(S\) and square six times with ceiling division. This supplies exp grid \(E_i\).
- A CDF upper grid \(F_i\) in scaled integers follows from the endpoint upper trapezoid sums of \(\exp(-x^2/2)\), plus the absolute trapezoid error \(x/(6H^2)\), since the second derivative has magnitude at most 2. Multiply by upper normalizer \(398942281/10^9>1/\sqrt{2\pi}\), add \(1/2\), and clamp at 1. Machin's identity with alternating 16- and 17-term series certifies \(3.14159265<\pi<3.14159266\) and the normalizer inequality by exact rational arithmetic.
- On cell \(i,j\), the weight is bounded above by the directed product of \(E_i/S\), \(E_{\lfloor ij/J\rfloor}/S\), and \(W_j/S\). The last integer \(W_j\) is the ceiling integer square root of \(\lceil S^2J^2/(J^2+j^2)\rceil\); hence it is at least \(S/\sqrt{1+(j/J)^2}\).
- The polynomial is bounded above by evaluating its **whole** monotone expression at \(a=F_{i+1}/S,\ b=F_{\lceil(i+1)(j+1)/J\rceil}/S\). It is essential to use monotonicity of the whole signed expression, not assume the negative-density term separately increases. Compute each power, product, and sum by upward integer rounding at scale \(S\).
- Sum the upper products, divide by \(SHJ\), add the exact tail allowance \(2/10^8\), and multiply by the prefactor upper bound \(1016s^2/1000\) (its validity is the squared rational inequality \(1016^2\,314159265^3>32\cdot1000^2\cdot10^{24}\)).

Local exact replay gives strict upper bounds:
| Case | Rounded-up rational bound |
| --- | ---: |
| s=3 signed | 2.273514776 |
| s=4 signed | 2.159548173 |
| s=5 unsigned | 2.257440900 |

All three are strictly below 2.275. These comparisons are asserted with Python integers and Fractions, not approximate displays. Equations (2),(3) and the lower bound for \(N_{2,2}\) therefore prove the claimed unique maximum over every pair of integer sizes.

The small rational constants also passed four strict Lean declarations in [GaussianTwoConstants86.lean](../formal/GaussianTwoConstants86.lean): two axiom-free and two with the standard propext, Classical.choice, Quot.sound. The full 2D sum was checked by exact Python; a direct full-array Lean kernel reduction exceeded local memory and is not claimed. Neither the integration arguments nor the crossing identity is formalized end-to-end.
