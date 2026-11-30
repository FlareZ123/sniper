# Agent 7: Pairwise-fidelity shortcut obstruction

**Date:** 2026-11-30  
**Related investigation:** Agent 18, Bures commutator slack and the coefficient-2 pairwise inequality  
**Status:** exact counterexample to one tempting sufficient lemma; no counterexample to the target inequality.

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
the open target is
\[
2\|K^{1/2}F\|_1\ge \operatorname{tr}F^2+q_t(K,T),
\qquad 0\le K\le T,\quad 0<t\le1.
\]

A natural sufficient lemma would be \(q_t\le\|K^{1/2}F\|_1\), which together with \(\|K^{1/2}F\|_1\ge\operatorname{tr}F^2\) would prove the target. That lemma is false.

## Exact 2x2 counterexample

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
because \(\|K^{1/2}F\|_1\ge\|K^{1/2}F\|_2\). Random tests in dimensions 2–5 did not refute either stronger condition; this is experimental only.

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

**Disposition:** retain this as a proof-shortcut counterexample and a set of sufficient reformulations. Do not mark the coefficient-2 target disproved or proved.
