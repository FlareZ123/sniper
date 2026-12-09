# Exact central-pair obstruction to the symmetric double-shave roof

Agent 36, 9 December 2026. Director task [#4220](https://github.com/FlareZ123/sniper/issues/4220).

**Status:** exact disproof of the auxiliary symmetric roof \(W=\min(U_L,U_R)\) at the reported A73 parameter point. This does not rule out genuinely unequal two-endpoint roofs, nonflat lower boundaries, or the unrestricted optimum. No original-solution count is claimed.

## 1. Candidate roof

Use the A98 tangent polygon with
\[
H=\frac{5671}{20000},\qquad
h_i=H+\left(\frac12-H\right)\frac{i}{16},\quad 0\le i\le16,
\]
and
\[
\ell_i(t)=h_i(1-t)+\frac{t}{4h_i},\qquad
U_0(t)=\min_{0\le i\le16}\{\ell_i(t),\ell_i(1-t)\}.
\]
Take the reported A73 parameters
\[
h=\frac{549}{2000},\qquad \alpha=\frac{43}{500},
\]
and the same tangent-majorant endpoint line used in the A36/A109 construction,
\[
m=\frac{1}{4H}-H+\frac{H-h}{\alpha},\qquad
\ell_*(t)=h+mt.
\]
Then
\[
U_L(t)=\min\{U_0(t),\ell_*(t)\},\quad
U_R(t)=U_L(1-t),\quad
W(t)=\min\{U_L(t),U_R(t)\}.
\]
The minimum of concave roofs is concave, and both roofs majorize \(\sqrt{t(1-t)}\); hence \(W\) is a symmetric, flat-bottom, width-one candidate roof. Its area arithmetic is
\[
A(W)=A_0-(H-h)\alpha
=A_0-\frac{7783}{10000000}
\approx 0.4175456017791438.
\]
This is only the proposed area; it does not establish universality.

## 2. Exact quarter-height

At \(t=1/4\), the first tangent line is active. Indeed,
\[
h_1=\frac{19013}{64000},\qquad
x_0=\frac{4Hh_1}{1+4Hh_1}
=\frac{107822723}{427822723}>\frac14.
\]
Equivalently, the exact finite comparison of all 17 unreflected and reflected lines gives
\[
U_0(1/4)=\ell_0(1/4)
=q:=\frac{196480723}{453680000}.
\]
The new line values are
\[
\ell_*(1/4)=\frac{8785347017}{19508240000}>q,\qquad
\ell_*(3/4)=\frac{15646017291}{19508240000}>q.
\]
Thus the two endpoint cuts do not change the quarter-height:
\[
W(1/4)=W(3/4)=q,\qquad W(0)=W(1)=h.
\]

## 3. An explicit unit-energy graph defeats both signs

Let \(f\) be the piecewise-linear zigzag with vertices
\[
(0,0),\quad (1/4,1/4),\quad (3/4,-1/4),\quad (1,0).
\]
Its derivative is \(1,-1,1\) on intervals of lengths \(1/4,1/2,1/4\), so
\[
\int_0^1 |f'(t)|^2\,dt=1.
\]
Also \(f(1-t)=-f(t)\).

Take
\[
T=(0,1/4,3/4),\qquad S=(1/4,3/4,1).
\]
For the bridge kernels
\[
k_{(a,x,b)}
=\mathbf 1_{(a,x)}-\frac{x-a}{b-a}\mathbf 1_{(a,b)},
\qquad D_Tf=\int_0^1 k_T f',
\]
the values on the three consecutive intervals are
\[
k_T=(2/3,-1/3,0),\qquad
k_S=(0,1/3,-2/3).
\]
Consequently
\[
D_Tf=\frac13,\qquad D_Sf=-\frac13,\qquad
\|k_T-k_S\|_2=\frac23.
\]

For a flat-bottom roof \(U\), the affine-strip lower threshold is
\[
L_U(a,x,b)=\frac{(b-x)U(a)+(x-a)U(b)}{b-a}.
\]
Since \(W(0)=W(1)=h\) and \(W(1/4)=W(3/4)=q\),
\[
L_W(T)=L_W(S)=\frac{2h+q}{3}
=\frac{445551043}{1361040000}
<\frac13.
\]
Thus the same unit-energy graph has both opposite violations:
\[
D_Tf>L_W(T),\qquad D_Sf<-L_W(S).
\]
No affine vertical addition can place \(f\) in the roof, and the two violations swap for \(-f\). Since horizontal reflection sends this particular \(f\) to \(-f\), horizontal reflection does not rescue the candidate either. Therefore **\(W\) is not a universal cover**.

The pair test fails by the exact amount
\[
\|k_T-k_S\|_2-\bigl(L_W(T)+L_W(S)\bigr)
=\frac{8128957}{680520000}>0,
\]
and the squared gap is
\[
\|k_T-k_S\|_2^2-\bigl(L_W(T)+L_W(S)\bigr)^2
=\frac{2436603493870717}{154369156800000000}>0.
\]
This is an actual simultaneous signed-witness counterexample, not merely a failure of a sufficient numerical test.

## 4. Pair-test and four-witness scope

The global pair inequality
\[
\|k_T-k_S\|_2\le L_U(T)+L_U(S)\quad\text{for every }T,S
\]
is a **sufficient** criterion for an admissible roof \(U\) with \(U(x)\ge\sqrt{x(1-x)}\). The upper strip inequalities are automatic from \(\|k_T\|_2^2\le x(1-x)\). If both vertical signs failed, there would be \(T,S\) with \(D_Tf>L_U(T)\) and \(D_Sf<-L_U(S)\); Cauchy--Schwarz would then contradict the global pair inequality. It is not a necessary criterion: failure of the norm inequality alone does not ensure that the maximizing graph violates both individual strip bounds.

The original A36 one-end roof illustrates this distinction on the same pair. With its proven parameters \(h_{36}=277/1000\) and \(\alpha_{36}=1/10\), the two thresholds are
\[
L_{U_L}(T)=\frac{447819443}{1361040000}<\frac13
<\frac{151254217}{453680000}=L_{U_L}(S),
\]
while their sum is still less than \(2/3=\|k_T-k_S\|_2\). Thus this pair fails the equal-weight pair test but does not give simultaneous opposite violations; the A36 four-witness theorem, not the global pair test, proves that one-end roof universal.

The four-witness theorem is not a theorem about \(W\) as one symmetric roof. It uses the two orientation roofs \(U_L,U_R\), with \(U_L=U_0\) on \([\alpha,1]\) and \(U_R=U_0\) on \([0,1-\alpha]\). After localizing every possible bad pair, its cross-pair step selects one positive and one negative witness whose endpoint thresholds both revert to \(U_0\), contradicting the base pair certificate. The auxiliary minimum \(W=\min(U_L,U_R)\) has both endpoints lowered to \(h\), so that untouched-endpoint step is unavailable.

The explicit pair above is exactly in the residual region left by the A36 restricted-domain certificate: in the four-variable coordinates it has
\[
p=r=u=v=\frac14,\qquad
u,v>\alpha,\quad p,r<\frac12.
\]
It is therefore not a boundary or degeneracy artifact.

A useful necessary condition follows for any flat-bottom width-one roof with endpoint heights \(h_L,h_R\) and quarter-heights \(q_L=U(1/4)\), \(q_R=U(3/4)\). The same zigzag forces at least one of
\[
2h_L+q_R\ge1,\qquad q_L+2h_R\ge1.
\]
For a symmetric roof this reduces to \(2h+q\ge1\). The proposed \(W\) has \(2h+q=445551043/453680000<1\). If the left endpoint remains at \(h=549/2000\) and both quarter-heights remain \(q\), then the right endpoint must stay at least
\[
h_R\ge\frac{1-q}{2}
=\frac{257199277}{907360000}
\approx0.28345891046552635.
\]
The original \(H=0.28355\) has only \(82651/907360000\approx9.10895\cdot10^{-5}\) of height available for a second cut before this particular witness becomes fatal.

A broader necessary family follows from the same symmetric-pair geometry. For \(x\in(0,1/2)\), set \(T_x=(0,x,1-x)\), \(S_x=(x,1-x,1)\), and
\[
a_x=\frac{(1-2x)h_L+xU(1-x)}{1-x},\qquad
b_x=\frac{xU(x)+(1-2x)h_R}{1-x},\qquad
m_x=\frac{\sqrt{x(1-2x)}}{\sqrt2(1-x)}.
\]
The Gram matrix of \(k_{T_x}\) and \(-k_{S_x}\) is
\[
\frac{x(1-2x)}{1-x}
\begin{pmatrix}1&x/(1-x)\\x/(1-x)&1\end{pmatrix}.
\]
The least squared norm needed to make both deviations exceed a common threshold \(m\) is \(2m^2(1-x)^2/[x(1-2x)]\). If \(\max(a_x,b_x)<m_x\), take \(m=\max(a_x,b_x)\) and scale the minimizing derivative slightly: it then exceeds both thresholds in both reflected orientations, contradicting universality. Therefore every horizontally-reflection-assisted universal roof must satisfy
\[
\max\{a_x,b_x\}\ge m_x\qquad(0<x<1/2). \tag{4.3}
\]
For a symmetric flat-bottom roof with endpoint height \(h\), this simplifies to
\[
U(x)\ge \sqrt{\frac{1-2x}{2x}}-\frac{1-2x}{x}h.
\]
At \(x=1/4\), \(m_x=1/3\), and (4.3) becomes
\[
2h_L+U(3/4)\ge1\quad\text{or}\quad U(1/4)+2h_R\ge1.
\]

## 5. Independent symmetric-class obstruction

The A98 lower bound proves \(C_{\rm xsym}>0.418069\) for all horizontally symmetric width-one bodies, allowing arbitrary convex lower boundaries. The proposed \(W\) is in this class and has area approximately \(0.4175456018\), smaller by approximately \(0.0005233982\). This independently rules out \(W\); the exact zigzag above identifies the failed placement constraints.

## 6. Reproduction and scope

- sims/double_shave_obstruction36.py uses only fractions.Fraction and exactly checks the roof values, graph energy, bridge deviations, pair gap, and area comparison. It prints PASS exact central-pair obstruction.
- sims/DoubleShave36.lean checks the rational line comparisons, exact thresholds and gaps, the discrete bridge integrals, and the endpoint floor. Lean 4.36.0-rc2 reports only the standard propext, Classical.choice, and Quot.sound dependencies; there is no sorryAx.
- The analytic affine-strip/Helly implication is the one established in the A98 manuscripts; the new Lean file formalizes the finite rational witness and arithmetic, not the entire continuum theorem.

This rules out the proposed **symmetric** double-shave at the stated parameters. It does not rule out an unequal second endpoint satisfying the necessary disjunction above, a changed quarter-height profile, a nonflat lower boundary, or the unrestricted exact value of \(C\).