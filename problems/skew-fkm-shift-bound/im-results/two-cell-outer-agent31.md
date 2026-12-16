# Two-cell outer row attached at one cell (A31)

**Theorem.** A connected three-row skew shape whose top row has length two and overlaps the middle row in one cell (or its 180-degree rotation) has an unscaled nonnegative integral shift-word expansion of \(N!\Omega(t)\) at cap \(a-1\) for normalized width \(a\ge3\), and at the repaired cap for smaller width. The lower overlap and both lower lengths are unrestricted. Independent review pending; companion, not a new original count.

## Reduction to a cubic transport

Let the lower two rows have lengths \(q,r\), overlap \(o\), width \(b=q+r-o\). Thus \(a=b+1,N=b+o+2\), and the shape is \(\lambda=(b+1,b,r),\mu=(b-1,b-q,0)\). Put \(m=\min(q,r),M=\max(q,r),s=m-o,A=b\). The ribbon theorem covers \(o=1\); hence assume \(o\ge2\).

Let \(T_k=\prod_{i=0}^{k-1}(t+i),H_k=T_k/t\), \(E=\binom Nr,C=\binom N{o-1}\), \(G=T_MH_o\),
\[
L_j=\prod_{i=o}^{o+j-1}(t+i),\quad U_j=\prod_{i=b-j}^{b-1}(t+i).
\]
Write \(\alpha=q(q+3)/2,\beta=(q^2+q+4)/2,\gamma=(b^2+5b+4)/2\). The lower-left entry of the Kreweras determinant is zero, since the nonadjacent overlap is \(1+o-q\le1\). Its four terms, grouped in pairs, give
\[
F/G=E t L_s(\alpha t^2+\beta t+q)-C R(t)U_s,\quad
R(t)=\gamma t^3+(3-b)t^2-\frac{b^2-b+10}{2}t-2b.
\]
Indeed the two paired brackets before extracting \(G\) are
\[
E T_qT_r\left[\binom{q+2}{2}t(t+1)-(t-1)(t+q)\right]
-C T_bH_o(t-1)\left[\binom{b+3}{2}t(t+1)-(t-2)(t+b)\right].
\]
The common word \(G\) has allowed shifts.

If \(m=b\), then \(q=r=o=b\) and \(E/C=(b+3)/b\). The bracket factors exactly as
\[
(t+b)\left[Xt^2+Yt+2C\right],\quad X=C(b+5)/2,\quad Y=C(b^2+b+12)/(2b).
\]
Both \(X,Y\) are integers by monic division of the integral cubic. For \(b\ge2\), \(Y\ge4C\). Allocate constant \(2C\) among \(\lceil2C/b\rceil\le C\) products \((t+1)(t+i)\) with \(1\le i\le b\). Their linear cost is at most \(3C\). Remaining linear cost is nonnegative and at most \(Y\le b(X-C)\); fill it by \(t\) times allowed linear factors, padding with \(t^2\). This proves the full rectangle case.

## Non-full lower shapes: exact constructive budget for \(b\ge20\)

Let \(m\le b-1\), \(S=N(N-1)(N-2)\), \(c_j=\binom{N-3}{o-1+j}\). We construct nonnegative integers \(K,L\) so
\[
P_j=c_j t^2(Kt+L)L_j-C R(t)U_j
\]
is an integral word sum for every \(0\le j\le s\). For \(j=0\) the coefficients below the leading term are
\[
Y=C(b-3)+Lc_0,\quad Z=C(b^2-b+10)/2,\quad W=2bC.
\]

First take \(2C\) copies of \((t+1)^2(t+b)\) to allocate \(W\). Their linear cost is \(2W+2C\), quadratic cost \(W+4C\). The remaining linear coefficient
\[
Z'=C(b^2-9b+6)/2\ge0
\]
is written as \(b^2u+bv+h\), \(0\le v,h<b\). Allocate it with \(u\) copies of \(t(t+b)^2\), one \(t(t+b)(t+v)\) if \(v>0\), one \(t(t+1)(t+h)\) if \(h>0\). Their total quadratic cost is at most \(2Z'/b+2b-2\). Let \(Y_0\) be the actual total quadratic cost of both stages. Choose
\[
L=\max(0,\lceil(Y_0-C(b-3))/c_0\rceil).
\]
Allocate the remaining quadratic coefficient \(Y-Y_0\ge0\) by \(t^2\) times allowed shifts (minimum number \(\lceil(Y-Y_0)/b\rceil\)). If the total number of words is \(k\), take \(K=\lceil(C\gamma+k)/c_0\rceil\); pad with \(t^3\). This proves \(P_0\) belongs to the monoid.

Here \(c_0\le C\) and \(C\ge N\) because \(o\ge2\). The estimates
\[
Y_0\le C(3b-5+6/b)+2b-2,\qquad
k\le(5/2)C+3+c_0/b
\]
follow from the allocation above and \(Y-Y_0<c_0\) when the positive ceiling is used (if \(L=0\), \(Y_0\ge W+4C>C(b-3)\) rules this case out). Consequently
\[
L\le 4bC/c_0,\qquad K\le C(\gamma+6)/c_0,\qquad L\le bK.
\]
The last bound uses \(K\ge C\gamma/c_0\) and \(\gamma\ge4\). Thus \(Kt+L\) itself is an allowed integral affine sum.

For each \(j<s\), insert low shift \(l=o+j\) and remove high shift \(u=b-1-j\). Then \(l\le u\), \(l c_{j+1}=(u+1)c_j\), and
\[
c_{j+1}(t+l)-c_j(t+u)=(c_{j+1}-c_j)t+c_j
\]
is an allowed affine sum, because \(c_j\le b(c_{j+1}-c_j)\). The recurrence
\[
P_{j+1}=(t+u)P_j+t^2(Kt+L)L_j[(c_{j+1}-c_j)t+c_j]
\]
proves the transport assertion.

## Paying the residual

The remaining bracket is \(tL_s(Xt^2+Y't+Z'')\), where
\[
X=E\alpha-Kc_s,\quad Y'=E\beta-Lc_s,\quad Z''=Eq.
\]
Allocate \(Z''\) using base-\(b\) digits \(b^2u+bv+h\), with products \((t+b)^2,(t+b)(t+v),(t+1)(t+h)\) as needed. This costs at most \(Z''/b^2+2\) words and linear coefficient at most \(2Z''/b+2b-2\). Filling remaining linear coefficient by \(t\) times allowed affine factors is possible if
\[
E(\beta-2q/b)-Lc_s\ge2b-2,\quad
E(\alpha-\beta/b-q/b^2)-Kc_s\ge3.
\]
We prove both uniformly, not by numerical tests.

The exact binomial identities are \(C/c_0=S/[(b+1)(b+2)(b+3)]\) and \(E/c_s=S/[m(q+1)(q+2)]\). Since \(\beta/[(q+1)(q+2)]\ge1/3\), \(q/[(q+1)(q+2)]\le1/6\), and \(m\le b-1\),
\[
(E/c_s)(\beta-2q/b)\ge S/(3b).
\]
Subtract \(L\le4S/b^2\). The difference is at least \(S(b-12)/(3b^2)\ge b(b-12)/3>2b-2\) for \(b\ge20\).

For the second inequality put \(c=(1-1/b)/2,d=1+1/b^2\). Since \(q\ge m\),
\[
\frac{E}{Sc_s}(\alpha-\beta/b-q/b^2)
\ge g(m):=\frac{c-d/[(m+1)(m+2)]}{m}.
\]
This follows by writing the numerator ratio with denominator \((q+1)(q+2)\) as \(c-[1-(q-1)/b+q/b^2]/[(q+1)(q+2)]\). Moreover \(g(m)-g(m+1)=[c-3d/((m+2)(m+3))]/[m(m+1)]\ge0\) for \(b\ge20\). Hence
\[
g(m)\ge g(b-1)=1/(2b)-d/[b(b-1)(b+1)].
\]
On the other hand \(K/S\le (b^2+5b+16)/[2(b+1)(b+2)(b+3)]\). The difference of \(1/(2b)\) and this last bound is
\[
\delta=\frac{(b-2)(b-3)}{2b(b+1)(b+2)(b+3)}\ge 1/(4b^2)
\]
for \(b\ge20\) (use \(b-2\ge0.9b,b-3\ge0.85b,b+j\le(1+j/20)b\)). Also \(d/[b(b-1)(b+1)]\le2/b^3\) and \(3/S<3/b^3\). Thus the budget is at least \(1/(4b^2)-2/b^3>3/S\) for \(b\ge20\). Multiplying by \(Sc_s\) proves the second required inequality. This establishes the theorem for every \(b\ge20\) and \(m<b\).

## Exact finite remainder

The accompanying standard-library checker uses the same algebraic construction for \(2\le b<20\), with a base-\(b\) digit allocation of the constant into cubic words rather than \(2C\) copies of \((t+1)^2(t+b)\). It explicitly constructs and verifies every integer certificate for the finite remainder (all \(1\le o\le q\le b\), \(r=b+o-q\)); the earlier ribbon theorem covers \(o=1\). No floating-point optimization is involved. It independently computes the full six-term determinant, and compares small cases to literal filling counts.

Run \`python3 TwoCellOuter31.py 24\` beside \`SingletonOuterRow31.py\` and \`ThreeRowRibbon31.py\`. Local result: PASS 2600 exact determinant/word identities, 168 direct filling counts, 65976 compressed terms; lower widths 1..24.

All cases of the stated infinite family are therefore covered. The two-cell outer row with overlap two and the wider three-row shapes remain to be treated. No original count change.
