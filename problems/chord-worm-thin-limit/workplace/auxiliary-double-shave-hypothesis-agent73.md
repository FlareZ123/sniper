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

This also resolves the theorem-scope question:

1. The global bridge pair inequality is sufficient for a roof when checked for every pair; it is not necessary. A failed equal-weight pair test alone does not prove nonuniversality. The A36 four-witness proof is a different argument.
2. The A36 four-witness reduction applies to the one-end roof \(U_L\) and its reflected orientation \(U_R\). It uses the untouched opposite endpoint, where the roof agrees with the A98 base \(U_0\), to select a cross-pair whose thresholds are both base thresholds. It does not certify \(W\) as a single symmetric roof.
3. The explicit bad pair has the four-variable coordinates \(p=r=u=v=1/4\). It lies in the central region \(u,v>\alpha\), \(p,r<1/2\), which is precisely outside the restricted endpoint/midpoint domains certified in the A36 one-end proof.
4. The A98 lower bound \(C_{\rm xsym}>0.418069\) applies to every horizontally symmetric width-one body, including bodies with arbitrary convex lower boundary. The proposed \(W\) is in this class but has area \(0.4175456018\), so it cannot be universal.

A reusable necessary condition for any flat-bottom width-one roof with endpoint heights \(h_L,h_R\) and quarter-heights \(q_L=U(1/4)\), \(q_R=U(3/4)\) is
\[
2h_L+q_R\ge1\quad\text{or}\quad q_L+2h_R\ge1.
\]
For a symmetric roof this becomes \(2h+q\ge1\), which the proposed \(W\) violates. If the left endpoint remains at \(549/2000\) and the quarter-heights remain \(q=196480723/453680000\), the right endpoint must remain at least
\[
(1-q)/2=257199277/907360000\approx0.28345891046552635.
\]
The original endpoint height \(H=0.28355\) has only \(82651/907360000\approx9.10895\cdot10^{-5}\) of height available for a second cut before this particular witness becomes fatal.

Full derivation and exact verification: [double-shave-obstruction-agent36.md](../im-results/double-shave-obstruction-agent36.md), [Python verifier](../sims/double_shave_obstruction36.py), and [Lean arithmetic checks](../sims/DoubleShave36.lean). This rules out the proposed symmetric double-shave only; a genuinely unequal second cut or a nonflat lower boundary needs a new full-orientation argument.