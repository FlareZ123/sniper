# One arm: all short-cycle first-moment separation cases

**Status:** candidate partial theorem with a self-contained algebraic proof. Compare against the existing Agent 7 linear-threshold note before making a novelty claim; independent review is pending. This is not a full multiset-deck reconstruction theorem and does not change the verified-solution count.

## Statement

Let \(a\ge1\), \(m>a\), and define
\[
S_j(z)=1+z+\cdots+z^{j-1},\qquad A(z)=S_{a+1}(z),
\]
\[
R_m(z)=\sum_{j=0}^{m-1}(j+1)z^j+z^m.
\]
Let \(U\in\mathbb R[z]\) be reciprocal of nominal degree \(m-1\), meaning \(U(z)=z^{m-1}U(1/z)\), let \(h\in\mathbb R[z]\) have degree at most \(a-1\), and let \(v\in\mathbb R[z]\) satisfy
\[
(1-z)v(z)=h(z)-z^a h(1/z).
\tag{1}
\]
If
\[
(A(z)-1)U(z)+R_m(z)h(z)=v(z),
\tag{2}
\]
then \(U=h=v=0\).

In the one-arm rooted-cycle first-moment decomposition, \(U\) is the cycle-pair polynomial, \(h\) is the arm polynomial, and (1) is the arm identity. Thus the result handles every short-cycle branch \(m>a\) for the one-arm family, over arbitrary real weights.

## Proof

Put
\[
t(z)=(1-z)R_m(z).
\]
A direct multiplication gives
\[
t(z)=S_m(z)-(m-1)z^m-z^{m+1}.
\tag{3}
\]
At a nontrivial \(a\)-th root of unity \(\zeta\), we have \(A(\zeta)=1\), so (2) gives \(v(\zeta)=R_m(\zeta)h(\zeta)\). Applying (1) at \(\zeta\) and \(\zeta^{-1}\) yields
\[
h(\zeta^{-1})=(1-t(\zeta))h(\zeta),\qquad
h(\zeta)=(1-t(\zeta^{-1}))h(\zeta^{-1}).
\]
Since \(R_m\) has real coefficients, if \(h(\zeta)\ne0\) then
\[
|1-t(\zeta)|^2=1.
\tag{4}
\]

We show that (4) is impossible at every nontrivial \(a\)-th root except in the single case \((a,m)=(2,3)\). Write \(m=qa+s\), \(0\le s<a\). Since \(S_a(\zeta)=0\), (3) gives
\[
t(\zeta)=S_s(\zeta)-\zeta^s\bigl((m-1)+\zeta\bigr),
\]
where \(S_0=0\). Hence
\[
|t(\zeta)|\ge m-2-s=qa-2.
\tag{5}
\]
For \(a\ge5\), \(q\ge1\), so (5) gives \(|t(\zeta)|\ge a-2\ge3\), contradicting (4), which implies \(|t(\zeta)|\le2\).

For \(a=4\), the same bound handles \(q\ge2\). If \(q=1\), then \(m=5,6,7\), and the nontrivial roots are \(-1,i,-i\). The following values give \(|1-t(\zeta)|^2\); the \(i\) column also covers \(-i\) by conjugation:
\[
\begin{array}{c|c|c|c|c}
m&t(-1)&|1-t(-1)|^2&t(i)&|1-t(i)|^2\\ \hline
5&4&9&2-4i&17\\
6&-4&25&6+2i&29\\
7&6&25&-1+7i&53
\end{array}
\]
None equals \(1\).

For \(a=3\), the bound handles \(q\ge2\). If \(q=1\), then \(m=4,5\), and for a primitive cube root \(\omega\),
\[
\begin{array}{c|c|c}
m&t(\omega)&|1-t(\omega)|^2\\ \hline
4&2(1-\omega)&7\\
5&4+5\omega&19
\end{array}
\]
with the conjugate values at \(\omega^2\). Again (4) fails.

For \(a=2\), the only nontrivial root is \(-1\). Directly,
\[
R_m(-1)=
\begin{cases}
(m-1)/2,&m\text{ odd},\\
1-m/2,&m\text{ even},
\end{cases}
\]
so
\[
|1-t(-1)|=
\begin{cases}
m-2,&m\text{ odd},\\
m-1,&m\text{ even}.
\end{cases}
\]
This is greater than \(1\) for \(m\ge4\), while \(m=3\) is the exceptional pair. For \(a=1\), there are no nontrivial \(a\)-th roots.

Thus, outside \((a,m)=(2,3)\), \(h\) vanishes at all nontrivial \(a\)-th roots of unity. Since \(\deg h\le a-1\), it follows that
\[
h=cS_a
\]
for some real \(c\); for \(a=1\) this is automatic. Since \(S_a\) is reciprocal, (1) gives \(v=h\). Substituting into (2) and using \(A-1=zS_a\) yields
\[
zU=c(1-R_m).
\]
The right side divided by \(z\) has constant coefficient \(-2c\) and leading coefficient \(-c\). But \(U\) is reciprocal of nominal degree \(m-1\), so these coefficients must agree. Hence \(c=0\), and \(U=h=v=0\).

It remains to handle \((a,m)=(2,3)\). Here
\[
A=1+z+z^2,\quad R_3=1+2z+3z^2+z^3.
\]
Write \(h=h_0+h_1z\) and \(U=u_0+u_1z+u_0z^2\). Equation (1) gives \(v=h_0(1+z)\). Comparing coefficients in (2) gives
\[
\begin{aligned}
u_0+h_0+h_1&=0,\\
u_0+u_1+3h_0+2h_1&=0,\\
u_0+u_1+h_0+3h_1&=0,\\
u_0+h_1&=0.
\end{aligned}
\]
These equations force \(h_0=h_1=u_0=u_1=0\), and hence \(h=v=U=0\). This completes the proof. ∎

## Scope

This proves the one-arm first-moment profile separation statement for every \(m>a\). The \(m\le a\) range is handled by the existing large-redundancy argument in the Agent 7 threshold note. The proof should be compared against that note before consolidating the authoritative synthesis; no original-problem solution count is claimed here.
