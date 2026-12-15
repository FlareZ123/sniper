# Uniform uniqueness of positive-root transitions for \(1<\alpha\le8/5\)

Agent 114, 2026-12-15. An author-level analytic companion, extending [the fixed-index endpoint theorem](positive-root-transition-agent114.md) and [the eventual large-index theorem](large-positive-root-transitions-agent114.md). Not counted as another original problem. The algebra and concrete rational inequalities are kernel-checked in the accompanying Lean file; the analytic argument below is not a full Lean formalization.

## Theorem

For every integer \(m\ge1\) and every \(1<\alpha\le8/5\), there is exactly one \(s_m(\alpha)\in(0,\alpha-1)\) with the following behavior of \(E_{\alpha,-2m+s}\) for \(0<s<1\):
* two distinct simple positive real zeros if \(s<s_m(\alpha)\);
* exactly one positive real zero of exact order two if \(s=s_m(\alpha)\);
* no positive real zeros if \(s>s_m(\alpha)\).

The transition and its double-root location are real analytic in \(\alpha\) locally, and the collision is a nondegenerate square-root fold. The case \(m=1\) was already established for all \(1<\alpha<2\) by coefficient normalization; here we handle **every** \(m\ge2\) in the stated uniform range without any asymptotic or numerical sign assumption.

## 1. Signed-cut maximum and exact derivative

Set \(p=2m\ge4,\ h=\alpha-1,\ A=\sin(\pi s), B=\sin(\pi(h-s))\). For \(0<s<h\), let
\[
 r=B/A,\quad u_0=r^{1/\alpha},\quad D(u)=1-2\cos(\pi\alpha)u^\alpha+u^{2\alpha},
 \quad w(u)=u^{\alpha-s}/D(u).
\]
The signed-cut representation, derived in the preceding manuscript, gives
\[
 F(p,s,t)=1-\alpha e^{-t}t^{-p+s-1} E_{\alpha,-p+s}(t^\alpha)
 =\frac{\alpha A e^{-t}}{\pi}\int_0^\infty u^p e^{-tu}w(u)(r-u^\alpha)\,du.
\]
We use the integral as a differentiable extension in real \(p\). There is a unique maximum at \(t=t_*>0\) with \(F_{tt}<0\); its value \(M>0\). This follows from the one-sign-change argument and endpoint limits proved previously. \(M>1\), \(M=1\), \(M<1\) give the two-simple, one-double, and zero-positive-root cases, respectively. If \(s\ge h\), the cut density is strictly positive in the normalized Mittag-Leffler function and there are no positive roots.

At the maximum put \(K=\alpha A e^{-t_*}/\pi,\ W=u^p e^{-t_*u}w(u),\ Z=\int W\), and use the normalized density \(W/Z\) for expectations. Set
\[
 v=u/u_0,\quad \mu=\mathbb E_W v^\alpha,\quad Q=\mathbb E_W[(v^\alpha-1)\log v],\quad
 L=-r'/r=\pi\sin(\pi h)/(AB).
\]
Since \(M=KrZ(1-\mu)>0\), \(0<\mu<1\). The envelope identities (differentiate at the stationary point) give
\[
 M_p=(\log u_0)M-KrZQ,\qquad M_s=(A'/A)M-LKrZ-M_p.
\]
Combining \(A'/A=B'/B+L\) yields the important exact identity
\[
 \boxed{ M_s=(B'/B-\log u_0)M+KrZ(Q-L\mu). } \tag{1}
\]
It suffices to show both displayed contributions are nonpositive and the second strictly negative wherever a level-one crossing can occur.

## 2. Uniform gamma comparisons

Write \(x=u^\alpha,\ c=\cos(\pi\alpha)\). The logarithmic derivative of \(D\) is
\[
 \delta=uD'/D=\alpha\left(1+\frac{x^2-1}{x^2-2cx+1}\right).
\]
For \(c\le0\), the fraction has absolute value at most one. For \(c\ge0\), put \(S=\sin(\pi h)>0\); the exact identity
\[
 (x^2-2cx+1)^2-(1-c^2)(x^2-1)^2=(c(x^2+1)-2x)^2
\]
shows that the fraction has absolute value at most \(1/S\). Consequently
\[
 -s-d\le uw'/w\le -s+d,\qquad
 d=\begin{cases}\alpha&1<\alpha\le3/2,\\ \alpha/S&3/2\le\alpha\le8/5.\end{cases} \tag{2}
\]
Let \(a_\pm=p+1-s\pm d,\ T=t_*u_0\). In the ranges used below \(a_->1\). The density \(W/Z\) lies between the gamma distributions of shape \(a_-\) and \(a_+\), both at rate \(t_*\), in stochastic order. Indeed its density ratio to the lower gamma has nonnegative logarithmic derivative by (2), and to the upper gamma has nonpositive derivative. For any increasing integrable test function, comparison of expectations follows from the sign of the covariance with this monotone density ratio (equivalently integrate the product of differences on two independent copies). The same comparison holds for the density tilted by \(u^\alpha\), with both shapes increased by \(\alpha\).

The stationary equation is \(\mathbb E_{(u+1)W}u^\alpha=u_0^\alpha\). For \(b=(u+1)w\), integration by parts gives
\[
 t_*\mathbb E_{(u+1)W}u^q
 =\mathbb E_{(u+1)W}\left[(p+q+ub'/b)u^{q-1}\right].
\]
The boundary terms vanish by the power at zero and the exponential at infinity. Apply (2), \(0<u/(u+1)<1\), and Jensen/Hölder with \(q=1,\alpha\). We obtain
\[
 a_-\le T\le p+1+\alpha-s+d=a_++\alpha. \tag{3}
\]
For a gamma variable of shape \(a>1\) and rate \(t_*\), Jensen applied to the variable and its reciprocal gives
\(\log((a-1)/t_*)\le\mathbb E\log u\le\log(a/t_*)\);
here \(\mathbb E(1/u)=t_* /(a-1)\) follows from the gamma recurrence. The stochastic comparisons and Jensen on \(u^\alpha\) thus imply
\[
 \mu\ge(a_-/T)^\alpha,\quad
 \mathbb E_W\log v\ge\log((a_--1)/T),\quad
 \mathbb E_{Wv^\alpha}\log v\le\log((a_++\alpha)/T).
\]
The last expectation uses the normalized tilted density. In particular, if \(R\ge(a_++\alpha)/a_-\) and \(R_2\ge(a_++\alpha)/(a_--1)\), then
\[
 \frac Q\mu=\mathbb E_{Wv^\alpha}\log v-\frac1\mu\mathbb E_W\log v
 \le \log R+R^\alpha\log R_2. \tag{4}
\]
The bound remains valid if \(\mathbb E_W\log v\) is positive. We will use constant rational upper bounds for the ratios. For \(p\ge4\), \((p+b)/(p-a)\le(4+b)/(4-a)\) whenever \(a,b\) are the positive constants appearing below; cross-multiplication proves this directly.

## 3. First uniform range \(1<\alpha\le3/2\)

Here \(D\ge1\). If \(u_0\le1\), drop the negative part of the integral defining \(M\), use \(Ar=B\le1\) and \(e^{-t_*(u+1)}\le1\). Then
\[
 M\le\frac{\alpha}{\pi}\int_0^{u_0}u^{p+\alpha-s}\,du<1.
\]
On \(u_0>1\), \(r>1\) implies \(s<h/2\le1/4\). Thus (2)–(3) give \(a_-\ge p-3/4\), \(T,a_++\alpha\le p+4\). Take
\[
 R=\frac{32}{13}<5/2,\qquad R_2=\frac{32}{9}.
\]
We have \(\log R<1,\ R^\alpha<4,\ \log R_2<13/10\). For the last strict inequality use the degree-four exponential Taylor lower bound at \(13/10\); for the power use \((5/2)^3<16\). Hence (4) gives \(Q/\mu<31/5=6.2\). On the other hand
\[
 AB\le\sin^2(\pi h/2),\quad L\ge2\pi\cot(\pi h/2)\ge2\pi>31/5.
\]
The product bound follows by the cosine difference formula. Also \(B'/B=-\pi\cot(\pi(h-s))\le0<\log u_0\). By (1), \(M_s<0\) throughout \(u_0>1\).

## 4. Second uniform range \(3/2\le\alpha\le8/5\)

Here \(h\in[1/2,3/5]\), \(S=\sin(\pi h)>19/20\), \(-11/35<\cos(\pi h)\le0\), \(d=\alpha/S\le32/19\), and \(D\ge S^2\). The sine bound follows from \(\cos(\pi/10)\ge1-(\pi/10)^2/2\) and \(\pi<22/7\); the cosine bound from \(\sin(\pi/10)\le\pi/10\). In particular (3) gives \(T\ge p-4/3\).

**All crossings have \(u_0>2\).** Drop the negative part, use \(Ar=B\le1\), substitute \(u=u_0 v\), and use \(\log v-v\le-1\) for \(0<v\le1\):
\[
 M\le\frac{8/5}{\pi S^2}u_0^{p+\alpha-s+1}e^{-p+4/3-(p-4/3)/u_0}
 \int_0^1 v^{\alpha-s}\,dv.
\]
The integral is at most \(1/2\), because \(s<h=\alpha-1\). For \(u_0\le2\) the right-hand side is at most
\[
 \frac{8/5}{2\pi S^2}\,2^{p+13/5}\exp(-3p/2+2)<1.
\]
Indeed the bound decreases with \(p\) (use \(\log2<1<3/2\)), and at \(p=4\) is less than
\((8/5)/(6(9/10)^2)\cdot128/50=1024/1215\), using \(\pi>3,\ S>9/10,\ e^4>50\) (Taylor sum through degree seven).

For \(u_0>2\), put \(c_h=\cos(\pi h)\). Then \(r=u_0^\alpha>14/5\) and
\[
 \cot(\pi s)=(r+c_h)/S>0,\quad
 s<\frac{1}{\pi(r+c_h)}
 <\frac1{(31/10)(14/5-11/35)}<2/15.
\]
Therefore \(a_-\ge p-5/6\) and \(a_++\alpha\le p+13/3\). Use
\[
 R=\frac{50}{19},\qquad R_2=\frac{50}{13}.
\]
The strict inequalities \(\log R<1,\ \log R_2<27/20,\ R^{8/5}<5\) follow respectively from \(e>8/3\), the Taylor sum through degree five at \(27/20\), and \((50/19)^8<5^5\). Equation (4) yields \(Q/\mu<1+5(27/20)=31/4\). Meanwhile
\[
 L=\frac{\pi}{S}\left(r+2c_h+1/r\right)
 >\frac{31}{10}\left(\frac{14}{5}-\frac{22}{35}+\frac5{14}\right)>31/4;
\]
we used monotonicity of \(r+1/r\) for \(r>1\).

It remains to show \(B'/B<\log u_0\). For \(u_0\ge3\),
\[
 B'/B\le\pi\tan(\pi/10)<21/20<\log3\le\log u_0.
\]
The tangent bound follows by \(\sin x\le x,\ \cos x\ge1-x^2/2,\ \pi<22/7\). For the log bound, \(e<11/4\) by the Taylor series with geometric tail, and \(e^{1/20}\le20/19\), so \(e^{21/20}<3\). If \(2<u_0<3\), then \(r<3^{8/5}<29/5\), by the integer-power comparison. Thus \(\tan(\pi s)=S/(r+c_h)>19/116>\tan(\pi/20)\), the last comparison following from the same rational tangent bound \(\tan(\pi/20)<4/25\). This gives \(s>1/20,\ h-s<11/20\), whence
\[
 B'/B<\pi\tan(\pi/20)<88/175<2/3<\log2<\log u_0.
\]
The strict lower bound \(\log2>2/3\) follows by integrating the strictly convex reciprocal over \([1,2]\) and applying Jensen. We have proved \(M_s<0\) on the entire region \(u_0>2\), again by (1).

## 5. Conclusion and formal verification boundary

In each range \(s\mapsto u_0(s)\) decreases continuously from infinity to zero. For small positive \(s\), \(M>1\): at \(s=0\) the constant coefficient vanishes, and \(1/\Gamma(\alpha-2m)<0\) is the linear coefficient, giving a fixed small positive negative-value witness that persists by continuity. The preceding strict upper bound \(M<1\) holds throughout the complementary region \(u_0\le1\) or \(u_0\le2\). Continuity and strict decrease on the preceding interval prove a single level-one crossing and exactly the asserted classification. At it \(F_s=M_s<0,\ F_{tt}<0\); the analytic implicit-function theorem gives the nondegenerate fold. The estimates are strict, so local analyticity also holds at \(\alpha=8/5\). This completes the stated uniform theorem for every \(m\).

`UniformTransition114.lean` checks the denominator square, exact envelope derivative decomposition, monotone ratio comparison, and all 21 named rational arithmetic statements (24 declarations total), using Lean 4.36.0-rc2 with `--trust=0` and warnings as errors; `#print axioms` reports only propext, Classical.choice, Quot.sound. No sorry or unproved custom axiom. Gamma stochastic comparison, differentiation, integrals, analytic root classification, and transcendental inequalities are justified in prose, not kernel-certified as a whole. Earlier parameter-strip and endpoint results in the Mittag-Leffler literature are credited; no independent novelty review or additional original count is asserted for this companion.
