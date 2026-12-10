# Two-cell middle row in a three-row skew shape (A31)

**Theorem.** Every connected three-row shape with a row of length at most two satisfies the repaired unscaled integer shift cap \(\max(a,h-1)\). The new sector treated here is middle length two, with outer lengths \(p,r\ge3\). All such shapes satisfy the stronger cap \(a-1\). Previous singleton, ribbon and outer-length-two results cover the other sectors. Independent review pending; no additional original count.

## Determinant reductions

Let \(n=p+r\), \(N=n+2\), and adjacent overlaps \(x,y\in\{1,2\}\); width \(a=N-x-y\). The \((1,1)\) case is a ribbon; rotate for \((2,1)\), so only \((1,2)\) and \((2,2)\) remain. Put \(T_k=\prod_{i=0}^{k-1}(t+i)\), \(H_k=T_k/t\), \(m=\min(p,r),M=\max(p,r)\), \(A=a-1\), \(D=N!/(p!2!r!)\). We write
\[
L_j=\prod_{i=o}^{o+j-1}(t+i),\quad U_j=\prod_{i=a-j}^{a-1}(t+i),\quad s=m-o,\quad G=T_MH_o .
\]

### Case I: \(x=1,y=2\)

Here \(a=n-1,o=1\), \(B_1=N!/((p+2)!r!)\), \(B_2=N!/(p!(r+1)!)\), \(C=N\). Grouping the four nonzero Kreweras determinant terms yields
\[
F/G=tL_s P+C U_s(t-1)(t-2)(t+1)
\]
where
\[
P=(D-B_1-B_2)t^2+[D-B_1(p-1)]t+B_1p+B_2.
\]
Indeed the three terms with \(T_pT_r\) have respective factors \(D t(t+1),-B_1(t-1)(t+p),-B_2(t-1)(t+1)\); the remaining positive cycle is \(C T_a(t-1)(t-2)(t+1)\).

Take \(c_j=\binom{a-1}{j}\), \(K=C\), \(J=Kc_s\). Pure balancing gives \(c_sL_s-c_0U_s\) as an allowed integral word sum: replace high shift \(u=a-1-j\) by low shift \(l=o+j\); \(l c_{j+1}=u c_j\), so the coefficient-weighted difference is \((c_{j+1}-c_j)t\) times the common word. Sum all \(s\) steps. Multiplying by \(K\) and the seed \(2t(t+1)(t+3)\) proves that
\[
2Jt(t+1)(t+3)L_s+C U_s(t-1)(t-2)(t+1)
\]
belongs to the monoid, using the base identity
\[
2t(t+1)(t+3)+(t-1)(t-2)(t+1)=(t+1)[(t+1)(t+2)+2t^2].
\]
The remaining \(tL_s\) times quadratic has coefficients
\[
X=D-B_1-B_2-2J,\quad Y=D-B_1(p-1)-8J,\quad Z=B_1p+B_2-6J.
\]

### Case II: \(x=y=2\)

Here \(a=n-2,o=2\), \(B_1=N!/((p+1)!r!)\), \(B_2=N!/(p!(r+1)!)\), \(E=N!/((p+1)!(r+1)!)\), \(C=N(N-1)\). All six determinant terms contribute, but the nonadjacent lower-left entry is one. Grouping by \(T_pT_r\) and \(T_a\) gives
\[
F/G=tL_s P+C U_s(t-1)(t-2)(t/2+1)
\]
with
\[
P=(D-B_1-B_2+E)t^2+(D-2E)t+B_1+B_2+E.
\]
In fact the first group has factors \(D t(t+1),-(B_1+B_2)(t-1)(t+1),E(t-1)^2\); the second group is \(C T_a(t-1)(t-2)(t+1)[(t+1)-t/2]\).

Now \(c_j=\binom a{j+1}\), \(K=\lceil C/c_0\rceil=\lceil C/a\rceil\), \(J=Kc_s\). The same pure balancing relation holds. Use seed \(t(t+2)(t+4)\), allowed for \(A\ge4\), and the base identity
\[
(t-1)(t-2)(t/2+1)+t(t+2)(t+4)=(t+1)^2(t+2)+\tfrac12 t(t+1)(t+2).
\]
Since \(C\) is even and \(Kc_0\ge C\), all multiplicities are nonnegative integers. The residual is \(tL_s\) times the quadratic with
\[
X=D-B_1-B_2+E-J,\quad Y=D-2E-6J,\quad Z=B_1+B_2+E-8J.
\]

## Uniform scalar budgets for \(n\ge20\)

Both cases have \(c_s=\binom{n-2}{m-1}\), so
\(D/c_s=(n+2)(n+1)n(n-1)/(2pr)\).

In Case I, \(J/D=2pr/[(n+1)n(n-1)]\le1/39\), using \(4pr\le n^2\). Also
\[
B_1/D\le1/10,\quad B_2/D\le1/2,\quad (p-1)B_1/D\le1/5,\quad pB_1/D\le3/10.
\]
These follow from \(B_1/D=2/[(p+1)(p+2)],B_2/D=2/(r+1)\), \(p,r\ge3\); the third uses \((p-3)(p-4)\ge0\). Thus \(X\ge D/3,Y\ge D/2,Z\le D\). Nonnegativity of \(Z\) follows even from \(B_2\ge6J\): since \(pr^2\le4n^3/27\) and \(pr\le n^2/4\),
\[
6pr(r+1)\le6(4/27+1/80)n^3<(1-1/400)n^3\le n^3-n.
\]
The exact ratio \(B_2/J=(n^3-n)/(pr(r+1))\) finishes this check.

In Case II,
\[
J/D\le \frac n{2(n-1)}\left[\frac1{n-2}+\frac1{(n+2)(n+1)}\right]
\le\frac{11}{18n}<1/32.
\]
Here \(B_1/D=2/(p+1),B_2/D=2/(r+1),E/D=2/[(p+1)(r+1)]\le1/8\). At least one of \(p,r\) is at least ten, so \(X/D\ge1-1/2-2/11-1/32>1/4\). Also \(Y/D\ge1-1/4-6/32>1/2\), \(Z\le2D\). The harmonic-mean inequality gives \((B_1+B_2)/D\ge8/(n+2)>8J/D\) by the displayed bound. Hence \(Z\ge0\).

In both cases we have \(X\ge D/4,D/2\le Y\le D,0\le Z\le2D\). Since \(A\ge17\) and \(D\ge\binom{n+2}2\ge11A\), the digit allocation \(Z=A^2u+Av+w\), \(0\le v,w<A\), into products \((t+A)^2,(t+A)(t+v),(t+1)(t+w)\) has linear cost at most \(2Z/A+2A-2< D/2\) and word count at most \(Z/A^2+2\). The remaining linear coefficient is allocated by \(t\) times shifts, total leading cost at most \(Y/A+Z/A^2+3<D/4\). Padding with \(t^2\) gives the exact residual certificate. Thus all \(n\ge20\) are covered.

## Exact finite remainder

For \(6\le n<20\) use the identical construction, checking each integer budget directly. Only \(p=r=3\) requires exceptions, supplied as two explicit nonnegative word maps (the \((2,1)\) case is rotation). These maps were found by finite integer search and verified exactly. The checker uses only the standard library and does not invoke a solver.

Run \`python3 TwoMiddle31.py 28\` beside \`SingletonOuterRow31.py\` and \`ThreeRowRibbon31.py\`. Local result: PASS 1104 exact determinant/word identities, 180 direct filling counts, 14337 compressed terms; outer sums 6..28. It independently computes all six determinant terms and enumerates literal weak fillings for small sizes.

The resulting theorem covers every connected three-row shape with at least one row of length at most two, and all three-row ribbons. The full repaired bound outside these and the prior straight/near-chain sectors remains open.
