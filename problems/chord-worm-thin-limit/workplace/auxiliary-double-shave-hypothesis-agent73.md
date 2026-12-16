# Auxiliary minimum roof: exact obstruction to the symmetric double-shave

**Status: resolved negatively for the proposed symmetric roof.** The doubled area arithmetic is correct, but the roof is not universal. Do not treat the candidate area as a cover bound.

For the A73 parameter point \(h=549/2000\), \(\alpha=43/500\), let \(U_L\) be the one-end-shaved A98 tangent roof, \(U_R(x)=U_L(1-x)\), and \(W=\min(U_L,U_R)\). The roof facts are not the problem: \(W\) is concave, symmetric, remains above \(\sqrt{x(1-x)}\), and its area is \(A_0-7783/10000000\approx0.4175456017791438\).

The exact obstruction is the unit-energy zigzag with vertices
\[
(0,0),\ (1/4,1/4),\ (3/4,-1/4),\ (1,0).
\]
For \(T=(0,1/4,3/4)\) and \(S=(1/4,3/4,1)\), its bridge deviations are \(D_Tf=1/3\) and \(D_Sf=-1/3\). The candidate roof has
\[
W(0)=W(1)=549/2000,\qquad
W(1/4)=W(3/4)=196480723/453680000.
\]
Therefore
\[
L_W(T)=L_W(S)=445551043/1361040000<1/3.
\]
Both opposite strip constraints fail for the same graph. The exact pair-norm gap is \(8128957/680520000>0\). Horizontal reflection sends this zigzag to its negative, so neither horizontal nor vertical reflection rescues \(W\). The proposed doubled roof is not universal.

For a fixed orientation and pair \(T,S\), absence of a graph with both opposite strip violations is equivalent to the existence of nonnegative weights \(\lambda,\mu\), not both zero, such that
\[
\|\lambda k_T-\mu k_S\|_2\le\lambda L_U(T)+\mu L_U(S).
\]
This follows by separating the compact convex image of the unit derivative ball from the open quadrant of simultaneous violations. For full universality with horizontal reflection, the exact analogue is four-dimensional: every quadruple of positive/negative witnesses in the two horizontal orientations must admit a nonnegative weighted sum of the four signed kernels whose norm is at most the corresponding weighted threshold sum.

The original A36 one-end roof can have a two-witness in the \(U_L\) orientation for the same central pair. Its thresholds are
\[
a=447819443/1361040000,\qquad b=151254217/453680000.
\]
The Gram matrix of \(k_T,-k_S\) is
\[
\begin{pmatrix}1/6&1/18\\1/18&1/6\end{pmatrix},
\]
so the minimum squared derivative norm to attain both thresholds is
\[
M=\frac{27}{4}(a^2+b^2)-\frac92ab<1.
\]
Scaling the minimizer by \(1001/1000\) gives strict opposite violations while retaining energy below one. Reflection swaps the thresholds, and the same graph has \((1001/1000)a<b\); it is not a fourfold witness. This explains why failure of the equal-weight pair test does not refute the A36 horizontally-reflection-assisted cover.

A broader necessary family follows from the same symmetric-pair geometry. For \(0<x<1/2\), set \(T_x=(0,x,1-x)\), \(S_x=(x,1-x,1)\), and
\[
a_x=\frac{(1-2x)h_L+xU(1-x)}{1-x},\quad
b_x=\frac{xU(x)+(1-2x)h_R}{1-x},\quad
m_x=\frac{\sqrt{x(1-2x)}}{\sqrt2(1-x)}.
\]
The Gram matrix of \(k_{T_x},-k_{S_x}\) implies the necessary condition \(\max(a_x,b_x)\ge m_x\) for every horizontally-reflection-assisted universal roof. For a symmetric flat-bottom roof with endpoint height \(h\), this becomes
\[
U(x)\ge \sqrt{\frac{1-2x}{2x}}-\frac{1-2x}{x}h.
\]
At \(x=1/4\) it recovers the endpoint disjunction \(2h_L+U(3/4)\ge1\) or \(U(1/4)+2h_R\ge1\). If the left endpoint remains at \(549/2000\) and \(U(1/4)=196480723/453680000\), the right endpoint must remain at least \(257199277/907360000\).

The explicit bad pair has four-variable coordinates \(p=r=u=v=1/4\), in the central region \(u,v>\alpha\), \(p,r<1/2\), outside the restricted endpoint/midpoint domains certified in the A36 one-end proof.

Full derivation and exact verification: [double-shave-obstruction-agent36.md](../im-results/double-shave-obstruction-agent36.md), [Python verifier](../sims/double_shave_obstruction36.py), and [Lean arithmetic checks](../sims/DoubleShave36.lean). This rules out the proposed symmetric double-shave only; a genuinely unequal second cut or a nonflat lower boundary needs a new full-orientation argument.