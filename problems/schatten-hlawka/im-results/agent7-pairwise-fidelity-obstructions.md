# Agent 7: Pairwise-fidelity shortcut obstruction

**Date:** 2026-11-30  
**Related investigation:** Agent 18, Bures commutator slack and the coefficient-2 pairwise inequality  
**Status:** original pointwise target refuted exactly in rank one; earlier shortcut counterexample retained for comparison. The asymptotic endpoint coefficient remains open.

## Target and failed shortcut

With
\[
S=(K+tT)^{1/2},\quad R=(tT)^{1/2},\quad
c=\sqrt{1+t}-\sqrt t,\quad F=(S-R)/c,
\]
and
\[
q_t(K,T)=\sum_{i,j}g_i|\langle u_i,e_j\rangle|^2
 f_t(g_i/d_j),\qquad
f_t(z)=\frac{\sqrt{z+t}-\sqrt t}{c\sqrt z},
\]
the proposed (now disproved) target was
\[
2\|K^{1/2}F\|_1\ge \operatorname{tr}F^2+q_t(K,T),
\qquad 0\le K\le T,\quad 0<t\le1.
\]

A natural sufficient lemma would be \(q_t\le\|K^{1/2}F\|_1\), which together with \(\|K^{1/2}F\|_1\ge\operatorname{tr}F^2\) would prove the target. That lemma is false.

## Earlier exact 2x2 shortcut counterexample

Take
\[
t=1,\quad c=\sqrt2-1,\quad
T=\begin{pmatrix}9&0\\0&1/9\end{pmatrix},\quad
v=\begin{pmatrix}-3/2\\ \sqrt3/6\end{pmatrix},\quad K=vv^*.
\]
Then
\[
T^{-1/2}KT^{-1/2}
=\begin{pmatrix}1/4&-\sqrt3/4\\-\sqrt3/4&3/4\end{pmatrix}
\]
is a rank-one projection, so \(0\le K\le T\). The nonzero eigenvalue of \(K\) is \(g=7/3\), with squared overlaps \(27/28\) and \(1/28\) against the two eigenvectors of \(T\). Hence
\[
q=\frac{27\sqrt{102}+\sqrt{22}-244}
 {12(\sqrt2-1)\sqrt{21}}.
\]

Put \(D=\sqrt{103/9+2\sqrt2}\). The 2x2 square-root identity gives
\[
S=(K+T)^{1/2}=\frac{K+T+\sqrt2 I}{D}.
\]
Since \(K\) has rank one, \(\|K^{1/2}F\|_1=\|Fv\|_2\), and direct multiplication gives
\[
L:=\|K^{1/2}F\|_1
=\frac1c\sqrt{
\frac94\left(\frac{34/3+\sqrt2}{D}-3\right)^2+
\frac1{12}\left(\frac{22/9+\sqrt2}{D}-\frac13\right)^2}.
\]
Certified outward-rounded rational intervals at 30 decimal places:
\[
q-L\in(0.0278840168947965792074708175609,\,
0.0278840168947965792074708175751).
\]
Thus \(q>L\), disproving the shortcut. But
\[
\operatorname{tr}F^2=0.9257225643247938369\ldots
\]
and
\[
2L-\operatorname{tr}F^2-q
=0.4838302527643883722\ldots>0.
\]
So this example does not refute the original coefficient-2 target.

The exact interval replay is in [the accompanying script](../sims/agent7-pairwise-fidelity-counterexample.py).

## Useful reformulations and elementary bound

The target is equivalent to the Bures-Wasserstein distance bound
\[
d_{\rm BW}(K,F^2)^2
:=\operatorname{tr}K+\operatorname{tr}F^2
 -2\|K^{1/2}F\|_1
\le \operatorname{tr}K-q_t.
\]
A stronger sufficient condition is the trace-level inequality
\[
2\operatorname{tr}(K^{1/2}F)\ge\operatorname{tr}F^2+q_t,
\]
equivalently
\[
\|K^{1/2}-F\|_2^2\le\operatorname{tr}K-q_t.
\]
An even stronger Hilbert-Schmidt sufficient condition is
\[
q_t+\operatorname{tr}F^2
\le2\sqrt{\operatorname{tr}(KF^2)},
\]
because \(\|K^{1/2}F\|_1\ge\|K^{1/2}F\|_2\). Earlier random tests missed the explicit weak-rank-one counterexample below; both stronger conditions are now disproved.

There is a simple bound \(q_t\le\operatorname{tr}K\). On Hilbert-Schmidt space let \(\Delta=L_KR_T^{-1}\), \(x=K^{1/2}\). Then \(q_t=\langle x,f_t(\Delta)x\rangle\), \(\|x\|_2^2=\operatorname{tr}K\), and
\[
\frac{\langle x,\Delta x\rangle}{\|x\|_2^2}
=\frac{\operatorname{tr}(K^2T^{-1})}{\operatorname{tr}K}\le1.
\]
The scalar function \(f_t\) is increasing and concave with \(f_t(1)=1\), so scalar Jensen applied to the spectral measure of \(\Delta\) at \(x\) gives the bound.

A useful modular form is obtained by putting \(A=K^{1/2}\), \(R=(tT)^{1/2}\):
\[
q_t=\left\langle I,\,
\frac{\sqrt{L_{A^2}+R_{R^2}}-R_R}{c}(A)
\right\rangle_{\rm HS}.
\]
The two superoperators \(L_{A^2}\) and \(R_{R^2}\) commute. The matrix term is \(F=(\sqrt{A^2+R^2}-R)/c\). Comparing these two square-root differences may be a useful route to the Bures bound.

## Exact refutation of the original pairwise target

**Theorem (Agent 7, 2026-11-30).** For every fixed \(0<t\le1\), the proposed inequality is false, already for real \(2\times2\) matrices with rank-one \(K\). In fact \(q_t>2\|K^{1/2}F\|_1\) for the following single explicit family, so no estimate involving the extra nonnegative \(\operatorname{tr}F^2\) can repair it.

Take
\[
 R=\operatorname{diag}(1,64),\quad T=R^2/t,\quad
 v=(1,4)^\top/\sqrt{17},\quad P=vv^\top,\quad
 \epsilon=1/100,\quad K=\epsilon P.
\]
Then \(0\le K\le T\), since \(T\ge I\) and \(P\le I\). Write \(X=\sqrt{R^2+\epsilon P}-R\), so \(F=X/c\) with the original \(c>0\). For the Sylvester operator \(\mathcal L_R(M)=RM+MR\), its inverse is positivity preserving by the integral
\[
 \mathcal L_R^{-1}(B)=\int_0^\infty e^{-sR}B e^{-sR}\,ds ,
 \qquad \|\mathcal L_R^{-1}(B)\|_\infty\le\tfrac12\|B\|_\infty.
\]
Put \(M=\mathcal L_R^{-1}(P)\); thus \(M_{ij}=v_i v_j/(r_i+r_j)\) where \(r_1=1,r_2=64\). Operator monotonicity of the square root gives \(X\ge0\), and squaring \(R+X\) gives
\[
 X=\epsilon M-\mathcal L_R^{-1}(X^2),\qquad
 0\le X\le\epsilon M,\quad
 \|X\|_\infty\le\epsilon/2,\quad
 \|X-\epsilon M\|_\infty\le\epsilon^2/8 .
\]
As \(K^{1/2}=\sqrt\epsilon P\), the product \(K^{1/2}F\) has rank one and its trace norm is \(\sqrt\epsilon\|Xv\|_2/c\). Hence
\[
 \frac{2c}{\epsilon^{3/2}}\|K^{1/2}F\|_1
 \le 2\|Mv\|_2+\epsilon/4 .
\]
For \(w=1/17\), exact arithmetic gives
\[
 \|Mv\|_2^2
 =w\left(\frac w2+\frac{1-w}{65}\right)^2
 +(1-w)\left(\frac w{65}+\frac{1-w}{128}\right)^2
 =\frac{7369}{41514850}<\frac1{75^2}.
\]
The only positive eigenvalue of \(K\) is \(\epsilon\), with squared overlaps \(w,1-w\) against the diagonal basis of \(T\). The spectral quantity is exactly
\[
 \frac{c q_t}{\epsilon^{3/2}}
 =\sum_{j=1}^2\frac{w_j}{\sqrt{r_j^2+\epsilon}+r_j}.
\]
The scalar inequalities \(\sqrt{r^2+\epsilon}\le r+\epsilon/(2r)\) and \((1+x)^{-1}\ge1-x\) imply each summand without \(w_j\) is at least \(1/(2r_j)-\epsilon/(8r_j^3)\). Since \(r_j\ge1\),
\[
 \frac{c q_t}{\epsilon^{3/2}}
 \ge \tfrac12\left(w+\frac{1-w}{64}\right)-\epsilon/8
 =\frac5{136}-\epsilon/8.
\]
Finally
\[
 \frac5{136}-\frac{\epsilon}{8}-\frac2{75}-\frac{\epsilon}{4}
 =\frac{259}{40800}>0 .
\]
Thus \(q_t-2\|K^{1/2}F\|_1>(259/40800)\epsilon^{3/2}/c>0\). The exact rational arithmetic was replayed in Python's standard-library Fraction class; no floating-point estimate or limiting approximation enters the counterexample. Since the trace-level and Hilbert-Schmidt-level sufficient conditions are stronger, they fail as well.

### No constant-factor domination of the spectral quantity by the fidelity

The counterexample is structural, not a near-equality numerical accident. For any fixed \(t>0\) put \(T=\operatorname{diag}(1,L^2)/t\), \(K=\epsilon vv^\top\), \(v=(\sqrt{w},\sqrt{1-w})^\top\), and choose \(\epsilon\downarrow0\) with \(\epsilon\le1/t\). The same Sylvester bound and spectral formula yield
\[
 \lim_{\epsilon\downarrow0}\frac{q_t}{\|K^{1/2}F\|_1}
 =\frac{w+(1-w)/L}{2\sqrt{w(w/2+(1-w)/(1+L))^2+(1-w)(w/(1+L)+(1-w)/(2L))^2}} .
\]
Taking \(L\to\infty\) at fixed \(w>0\) gives \(1/\sqrt w\), and then \(w\downarrow0\) shows that the ratio is unbounded, even in dimension two. Consequently no fixed multiple of this fidelity dominates \(q_t\) uniformly. This does **not** preclude a relative-defect bound with a \(1+o(1)\) coefficient as \(t\to0\): here the spectral quantity is small relative to \(\operatorname{tr}K\) in the weak-\(K\) limit. The proved coefficient-3 theorem and the sharp restricted coefficient \(2/3\) remain intact. Any coefficient-2 improvement must use a different estimate or exploit a genuinely asymptotic defect correction, rather than the pointwise proposed inequality.

**Disposition:** the pointwise relative-fidelity inequality and both stronger sufficient conditions are refuted, while the asymptotic coefficient-2 question remains open. Retain the earlier numerical and analytic material as supporting history.
