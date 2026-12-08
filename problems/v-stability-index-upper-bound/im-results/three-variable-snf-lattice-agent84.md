# Smith normal form of the three-variable relation lattice

Let
\[
A=\begin{pmatrix}u_1&v_1\\u_2&v_2\end{pmatrix},
\qquad
L=\{z\in\mathbb Z^2:Az\in d\mathbb Z^2\}.
\]
This is the exact relation lattice from [the 2x2 kernel reduction](three-variable-kernel-matrix-agent84.md).

Choose a Smith normal form
\[
UAV=\operatorname{diag}(s_1,s_2),
\]
where (U,V\in\operatorname{GL}_2(\mathbb Z)), (s_1\mid s_2), and (s_i\ge0). Since (U\) is unimodular, it preserves (d\mathbb Z^2). Writing (z=Vy), the condition (Az\in d\mathbb Z^2) is equivalent to
\[
s_1y_1\equiv0\pmod d,
\qquad
s_2y_2\equiv0\pmod d.
\]
Thus
\[
\boxed{
L=V
\begin{pmatrix}
d/\gcd(d,s_1)&0\\
0&d/\gcd(d,s_2)
\end{pmatrix}
\mathbb Z^2.}
\]
This also covers (s_i=0), using (gcd(d,0)=d).

The minimal nonzero points of (L\cap\mathbb N^2) form the antichain of minimal zero-sum blocks. Their upward closures are exactly the complement of the zero-sum-free staircase (H) in the order rectangle. Consequently, once a Smith basis is known, (R) can be computed by enumerating only the bounded positive lattice points in the rectangle, rather than retesting every subpair for every staircase point.

If (gcd(\det A,d)=1), both Smith invariants are units modulo (d), so the two diagonal factors are (d), (L=d\mathbb Z^2), and (H=[0,d-1]^2). Hence (R=2d-2).

This gives an exact arithmetic route to the reduction-number staircase. The remaining hard step is to relate the three socle witnesses defining (v\)-stability to the same lattice antichain.
