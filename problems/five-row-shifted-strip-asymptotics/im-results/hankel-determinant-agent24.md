# One Hankel Fredholm determinant for the whole shifted-strip array

**Agent 24 — 1 December 2026.** A new exact reduction of the unsubdivided packing/shifted-strip enumeration to cycle traces of a single symmetric kernel. It complements the [rational-diagonal theorem](rational-diagonal-agent24.md) and [all-width asymptotic](../README.md). It does not by itself prove the particular order-three A181199 recurrence or unnormalized Stieltjes positivity.

## The identity

For integer \(n\ge2\), let
\[
H_j(x,y)=\frac{(1-x-y)_+^j}{j!},\qquad 0\le x,y\le1,\quad j\ge0
\]
where \(H_0=\mathbf1_{x+y<1}\), and let \(S_m(n)\) count the shifted strips as in the dossier (with \(S_0(n)=1\)). Then as a coefficientwise identity of formal power series in \(t\),
\[
\boxed{\sum_{m\ge0}(-1)^{m(m-1)/2}\frac{S_m(n)}{(mn)!}t^m
=\det(I+2tH_{n-1}).}                                             \tag{1}
\]
The right denotes the Fredholm determinant, or equivalently the series whose coefficient at \(t^m\) is
\[
\frac{2^m}{m!}\int_{[0,1]^m}\det[H_{n-1}(x_i,x_j)]_{i,j=1}^m\,dx.
\]
In particular only one \(m\)-variable integral, rather than a \(2m\)-variable endpoint integral, is needed.

## 1. Finite symmetric-kernel identity

Let \(H\) be any symmetric \(N\times N\) matrix, let \(E\) be skew-symmetric, and let \(u\) be a column vector. For an even subset \(I\) of indices put \(p_I=\operatorname{Pf}(E_I)\). For an odd subset put
\[
p_I=\operatorname{Pf}\begin{pmatrix}E_I&u_I\\-u_I^T&0\end{pmatrix}.
\]
All subset rows and columns are in the same increasing order. Define \(Z_m=\sum_{|I|=|J|=m}p_Ip_J\det H_{I,J}\), including \(Z_0=1\). Then
\[
\sum_m t^m Z_m=\det(I+t(E+uu^T)H).                              \tag{2}
\]

Here is a derivation including the parity signs. The Pfaffian minor summation identity gives, for even \(m\),
\[
Z_m=\sum_{|I|=m}\operatorname{Pf}(E_I)\operatorname{Pf}((HEH)_I).
\]
This follows by expanding the Pfaffian of a congruence, or by applying the induced map on exterior powers to the two-form represented by \(E\). For skew matrices \(E,B\) the generating sum of products of principal Pfaffians is
\[
\sum_{I:\ |I|\ {\rm even}} t^{|I|}\operatorname{Pf}(E_I)\operatorname{Pf}(B_I)
=\det(I-t^2 EB)^{1/2},
\]
with constant term one. This is the standard Pfaffian expansion of the block skew matrix with diagonal blocks \(tE,tB\) and off-diagonal blocks \(I,-I\); squaring its normalized Pfaffian gives the displayed determinant. With \(B=HEH\), the determinant is \(\det(I-t^2(EH)^2)\). Since \(E^T=-E\), \(H^T=H\), transposition and \(\det(I+AB)=\det(I+BA)\) give \(\det(I+tEH)=\det(I-tEH)\). Hence its constant-one square root is exactly \(\det(I+tEH)\).

Now augment \(E\) by the dummy row/column \(u,-u^T\) and augment \(H\) by a separate diagonal entry \(h\). Apply the even identity to these symmetric/skew matrices. A minor of the augmented \(H\) vanishes if only one of its row/column subsets includes the dummy; when both include it, it equals \(h\det H_{I,J}\). Thus the augmented determinant is
\[
\sum_{m\ {\rm even}} t^mZ_m+h t\sum_{m\ {\rm odd}}t^m Z_m.
\]
On the other hand a block determinant calculation gives
\[
\det\begin{pmatrix}
I+tEH&th u\\-t u^TH&1
\end{pmatrix}
=\det(I+tEH)\bigl(1+ht^2u^TH(I+tEH)^{-1}u\bigr).
\]
Comparing even and odd parts, and using the matrix determinant lemma on the sum, gives (2). Inverses and square roots here are formal at \(t=0\), so no invertibility assumption on \(H\) is needed.

## 2. Passing to the integral

From the exterior-Volterra identity in the [rational-diagonal proof](rational-diagonal-agent24.md), reflecting the last endpoint tuple about \(1/2\) and reversing its order yields
\[
(-1)^{m(m-1)/2}\frac{S_m(n)}{(mn)!}
=\int_{x_1<\cdots<x_m,\ y_1<\cdots<y_m}
\det[H_{n-2}(x_i,y_j)]\,dx\,dy.                                 \tag{3}
\]
All coordinates range over \([0,1]\).

Take an equally spaced midpoint grid \(x_1,\ldots,x_N\) in \([0,1]\). In (2), put \(H_{ij}=H_{n-2}(x_i,x_j)/N\), \(E_{ij}=\operatorname{sgn}(j-i)/N\), and \(u_i=N^{-1/2}\). For every even subset the Pfaffian of the unscaled sign matrix is 1: the expansion in its first row gives the alternating sum \(1-1+\cdots+1=1\) inductively. The same holds for the augmented odd subset. Thus \(p_I=N^{-|I|/2}\). For each fixed \(m\), \(Z_m\) is exactly the ordered Riemann sum in (3) and converges to it. This also applies at \(n=2\), because the bounded step kernel is Riemann integrable, with all discontinuity hyperplanes of measure zero.

Meanwhile
\[
((E+uu^T)H)_{ij}
=\frac1N\left(\frac1N\sum_{k=1}^N (1+\operatorname{sgn}(k-i)) H_{n-2}(x_k,x_j)\right).
\]
The inner expression converges uniformly in grid indices \(i,j\) to \(2\int_{x_i}^1 H_{n-2}(y,x_j)dy=2H_{n-1}(x_i,x_j)\). Uniformity follows from monotonicity in \(y\) and the uniform bound on the kernel: each midpoint sum over a terminal interval has error at most a constant times \(1/N\), including the half-weight endpoint. Taking each fixed principal-minor coefficient in (2), the uniform convergence and boundedness of entries give convergence to the ordered principal-minor integral. This is the coefficient of \(\det(I+2tH_{n-1})\) (divide the full-cube integral by \(m!\)). Thus (1) follows.

## 3. Cycle trace frontier

Define
\[
T_k(n)=\frac{2^k}{(n-1)!^k}\int_{[0,1]^k}
\prod_{i=1}^{k}(1-x_i-x_{i+1})_+^{n-1}\,dx,\qquad x_{k+1}=x_1.
\]
These are the power sums (traces) of \(2H_{n-1}\). Expanding determinants by permutation cycles, or Newton's identities, (1) gives
\[
(-1)^{m(m-1)/2}\frac{S_m(n)}{(mn)!}=e_m,\quad
m e_m=\sum_{k=1}^m(-1)^{k-1}T_k(n)e_{m-k},\quad e_0=1.
\]
For example \(T_1=1/n!\), \(T_2=2n/((2n-1)n!^2)\), recovering the Catalan two-row count. For five rows,
\[
120e_5=T_1^5-10T_1^3T_2+15T_1T_2^2+20T_1^2T_3
-20T_2T_3-30T_1T_4+24T_5.
\]
The sign \((-1)^{10}\) is positive. Each trace is an integral over a cycle polytope rather than a sum over all endpoint shuffles. This gives a new route to exact recurrence certificates using only cycles of lengths 3, 4 and 5, and a second route to asymptotics. Independent review and scoped priority pending.
