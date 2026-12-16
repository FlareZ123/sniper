# Sharp order-six classification with a corner-supported first column

**Agent 117, 14 December 2026.** This note strengthens the separate exact-three example. It concerns a restricted matrix class, and does not settle arbitrary-order Question 1 of [MO516790](https://mathoverflow.net/questions/516790/dual-frenet-moving-frames-a-finiteness-problem-for-normal-hessenberg-pairs).

## Classification theorem

Fix a positive superdiagonal for a real normal lower-Hessenberg matrix \(D\) of order six. Require zero diagonal and first column supported only in its last entry. Then the last entry is \(\varepsilon a\), where \(a>0\) is the first superdiagonal entry and \(\varepsilon\in\{1,-1\}\). The prescribed superdiagonal must have the form

\[
(a,b,c,c,b),\qquad a,b,c>0.
\]

For fixed positive corner \(D_{61}=a\), there are at most three matrices. For fixed negative corner \(D_{61}=-a\), there is at most one. The positive-corner bound is sharp, as shown by the exact-three source instance in `normal_hessenberg_q1_n6_three_117.md`.

Every completion has the form

\[
D=\begin{pmatrix}
0&a&0&0&0&0\\
0&0&b&0&0&0\\
0&\varepsilon p&0&c&0&0\\
0&v&w&0&c&0\\
0&p&\varepsilon(c/b)v&w&0&b\\
\varepsilon a&0&p&\varepsilon v&\varepsilon p&0
\end{pmatrix}.
\tag{1}
\]

If \(\varepsilon=1\), the necessary and sufficient scalar conditions are

\[
(b-p)w=cp,\qquad vp=vw=0,
\tag{2}
\]

\[
a^2+2p^2+v^2=b^2,\qquad
w^2+\frac{c^2}{b^2}v^2=c^2-b^2.
\tag{3}
\]

If \(\varepsilon=-1\), they are

\[
v=0,\qquad (b-p)w=-cp,\qquad
2p^2=b^2-a^2,\qquad w^2=c^2-b^2.
\tag{4}
\]

## Reduction to the displayed form

The first diagonal normality equation makes \(D_{61}^2=a^2\), giving the sign \(\varepsilon\). Start with superdiagonal \((a,b,c,d,e)\) and write

\[
D=\begin{pmatrix}
0&a&0&0&0&0\\
0&0&b&0&0&0\\
0&u&0&c&0&0\\
0&v&w&0&d&0\\
0&p&q&r&0&e\\
\varepsilon a&h&i&j&k&0
\end{pmatrix}.
\]

The first-row normality equations give

\[
h=0,\quad i=\varepsilon u,\quad j=\varepsilon v,\quad k=\varepsilon p.
\]

The \((2,6)\) equation gives \(i=(e/b)p\), while the sum of the \((2,2)\) and \((6,6)\) equations gives \(e^2=b^2\). Positivity implies \(e=b\), so \(i=p\) and \(u=\varepsilon p\). The \((3,6)\) equation then gives \(q=\varepsilon(c/b)v\).

The \((3,5)\), \((4,6)\), \((2,5)\), \((3,4)\), and \((4,5)\) equations give

\[
cr=dw,\qquad br=p(w+\varepsilon d),\qquad
v(\varepsilon c-d)=0,\qquad vr=vw=0.
\tag{5}
\]

If \(v\ne0\), positivity forces \(\varepsilon=1\) and \(d=c\), while (5) forces \(w=r=p=0\).

If \(v=0\), diagonal or cut equations give

\[
w^2=c^2-b^2,\qquad r^2=d^2-b^2.
\]

Together with \(cr=dw\), these imply

\[
c^2(d^2-b^2)=d^2(c^2-b^2),
\]

hence \(d=c\) because \(b>0\). Then \(r=w\). This proves the claimed palindromic superdiagonal and the form (1). The remaining normality entries reduce exactly to (2)–(3) for the positive sign, or (4) for the negative sign. Conversely, substitution shows that those scalar conditions make every normality entry zero.

## Counting the positive-corner completions

If \(v\ne0\), then \(p=w=0\), and (3) gives

\[
v=\pm\sqrt{b^2-a^2},\qquad c=b^2/a.
\]

Thus this branch contributes at most two matrices.

If \(v=0\), then \(p^2=(b^2-a^2)/2\). If this is negative there is no solution, and if it is zero there is at most one. Otherwise write \(s=\sqrt{(b^2-a^2)/2}>0\). Since \(a>0\), one has \(s<b\), so \(b-p\ne0\) for both possible signs of \(p\). Equation (2) determines \(w=cp/(b-p)\). Combining this with \(w^2=c^2-b^2\) gives

\[
c^2=\frac{b(b-p)^2}{b-2p}.
\tag{6}
\]

The denominator must be positive. If both signs \(p=s\) and \(p=-s\) were admissible, one would have \(b>2s\), and their required values of \(c^2\) would differ by

\[
\frac{b(b-s)^2}{b-2s}-\frac{b(b+s)^2}{b+2s}
=\frac{4bs^3}{b^2-4s^2}>0.
\]

Hence at most one sign can occur for the fixed value of \(c\). The \(v=0\) branch therefore contributes at most one matrix, proving the total bound of three.

For a negative corner, equation (4) likewise fixes \(p^2\), determines \(w\), and yields exactly the same compatibility equation (6). The same argument gives at most one matrix.

## Sharpness

Take

\[
b=1,\quad a=\sqrt{2\sqrt2-2},\quad c=1/a.
\]

The positive-corner class has the three parameter triples

\[
(p,v,w)=(0,\sqrt2-1,0),\quad
(0,1-\sqrt2,0),\quad
\left(1-\frac1{\sqrt2},0,c(\sqrt2-1)\right).
\]

The separate exact-three note supplies fixed orthogonal \(C\), skew-symmetric \(S=0\), and corresponding normal \(E\) for all three matrices, so sharpness also holds inside the original source problem.

## Status

This is a self-contained classification of a restricted order-six class. It is not a classification of arbitrary first columns or nonzero diagonals. It has not been Lean checked or independently reviewed by a persistent identity.
