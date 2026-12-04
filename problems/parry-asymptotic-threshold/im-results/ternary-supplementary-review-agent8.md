# Independent mathematical audit: all ternary simple Parry exponents

## Verdict and exact scope

**ACCEPT the complete mathematical theorem at the pinned proof below.** The proof establishes, for every integer triple

\[
p\ge q\ge0,\qquad p\ge r\ge1,
\]

that the fixed point of \(0\mapsto0^p1,\ 1\mapsto0^q2,\ 2\mapsto0^r\) has

\[
E=E^*=p+r+\frac{q\beta+p}{\beta^2-1},
\qquad \beta^3=p\beta^2+q\beta+r.
\]

This is the supplementary persistent **Agent 8** mathematical review, adopted after the root's full reconstruction of the argument below. Supporting workers belong to that same identity. The all-ternary companion already has separate mathematical ACCEPTs from Agents74 and20; this additional reconstruction supplies no promotion or original-result count. Acceptance concerns mathematical correctness at the exact proof pin, with broad priority kept separate.

- Repository: `FlareZ123/sniper`.
- Proof: `problems/parry-asymptotic-threshold/im-results/ternary-exponents-agent61.md`.
- Exact proof blob: **`e239c4198963f0b7ef702f55c94ff86362111942`**.
- Immutable read revision: **`3523858ffa0fa7f351d8e0d02e6cbad8984b1e70`**.
- Scope-discovery README blob at that revision: `2645f9d3567d75fdd613ebfe91beb57dc8b40007`.

The audit independently derives the recurrence bounds, checks all parity/index conventions in the offset identity, and checks the imported ternary classification against the primary source. The nonmonotone case \(q<r\), including \(q=0\), is proved analytically. No numerical experiment is used as evidence in the verdict.

## 1. The imported word-theoretic premise is the correct one

The proof explicitly imports the ternary bispecial/return classification from Dvořáková–Moravcová, [arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), Section 4.2.1, and its critical-exponent formula from Theorem 5. I read the relevant primary-source HTML, including the ternary hypotheses, both bispecial families, their return words, and Proposition 16. The parameter range includes a zero middle digit; the secondary family is empty when \(q=0\).

For

\[
M=\begin{pmatrix}p&q&r\\1&0&0\\0&1&0\end{pmatrix},\quad
P_n=\boldsymbol1^TM^ne_0,\quad
c_1,c_2,\ldots=q,p,q,p,\ldots,
\quad Q_n=\sum_{k=1}^nc_kP_{n-k},
\]

the source supplies the dominant bispecial length \((p+r-1)P_n+Q_n\) and shortest return length \(P_n\). Thus the proof's exact scalar reduction is

\[
E=p+r+\sup_{n\ge0}\frac{Q_n}{P_n},\qquad
E^*=p+r+V,\qquad V=\frac{q\beta+p}{\beta^2-1}.
\]

The subtraction of one in the seed length is canceled by the additional one in the bispecial/return exponent formula. The alternating reward begins with \(q\), not \(p\). Both points are necessary for the later offset identity and are correct. The length initials \(P_0=1,P_1=p+1,P_2=p^2+p+q+1\) and the cubic recurrence agree with the incidence matrix.

The source establishes the word-theoretic premise and the asymptotic formula. The new scalar argument below supplies the ordinary equality for all parameters. I make no exhaustive literature-priority conclusion.

## 2. Root bounds and the exact discrepancy dynamics

Let \(f(x)=x^3-px^2-qx-r\). Then \(f(p)<0\), and

\[
f(p+1)=(p+1)(p+1-q)-r\ge(p+1)-r\ge1.
\]

The function \(p/x+q/x^2+r/x^3\) strictly decreases on \(x>0\), so the positive root is unique and satisfies \(p<\beta<p+1\). Set

\[
a=\beta-p,\qquad b=r/\beta.
\]

Thus \(0<a,b<1\), and \(\beta a=q+b\). If \(q\ge r\),
\(\beta(a-b)=q-r+b>0\). If \(q<r\), integrality gives \(q\le r-1<r-b=b(\beta-1)\), hence \(a<b\). This establishes the intended split without an unstated restriction on \(q=0\).

Write \(A_i(n)=\boldsymbol1^TM^ne_i\). The row \(\ell=(1,a,b)\) satisfies \(\ell M=\beta\ell\). Define

\[
D_1(n)=A_1(n)-aP_n,\qquad D_2(n)=A_2(n)-bP_n.
\]

Using \(P_{n+1}=pP_n+A_1(n)\), \(A_1(n+1)=qP_n+A_2(n)\), and \(A_2(n+1)=rP_n\), cancellation of the \(P_n\) coefficients gives exactly

\[
D_1(n+1)=D_2(n)-aD_1(n),\qquad
D_2(n+1)=-bD_1(n).
\]

Consequently \(y_n=D_1(n)\) satisfies

\[
y_{n+2}=-ay_{n+1}-by_n,\quad
y_0=1-a,\quad y_1=1-a-b+a^2.
\]

## 3. Reconstruction of both uniform discrepancy bounds

### The regime \(a\ge b\)

The matrix

\[
S=\begin{pmatrix}1-a&1&0\\a-b&0&1\\b&0&0\end{pmatrix}
\]

is nonnegative and column stochastic. Direct multiplication, using the discrepancy recurrence, gives

\[
F(n+1)=SF(n),\qquad
F(n)=\bigl(D_1(n),D_2(n)-D_1(n),-D_2(n)\bigr)^T.
\]

If \(\alpha=(1-a,a-b,b)^T\), then \(F(0)=\alpha-e_2\). Since \(Se_2=e_1\), \(Se_1=e_0\), and \(Se_0=\alpha\),

\[
F(n)=(S^{n+3}-S^n)e_2.
\]

Each column on the right is a probability vector. Its first partial sum and its first two partial sums lie in \([0,1]\). Their differences are respectively \(D_1(n)\) and \(D_2(n)\). Therefore \(|D_i(n)|\le1\). This is an exact all-index argument; no mixing or irreducibility claim is required.

### The regime \(a<b\)

Here \(0<a<b<1\), so \(a^2<4b\). The quadratic quantity

\[
J_n=y_{n+1}^2+ay_{n+1}y_n+by_n^2
\]

satisfies \(J_{n+1}=bJ_n\) by direct substitution. Expansion of the initial values gives

\[
J_0=a^2-ab-a+b^2-b+1.
\]

For \(n\ge1\), completing the square yields

\[
J_{n-1}=b\left(y_{n-1}+\frac{a}{2b}y_n\right)^2
 +\left(1-\frac{a^2}{4b}\right)y_n^2,
\]

and therefore

\[
y_n^2\le b^n R^2,\qquad R^2=\frac{4J_0}{4b-a^2}.
\]

The assertion \(bR^2<1\) is equivalent, with a positive denominator, to

\[
F_b(a):=(4b+1)a^2-4b(b+1)a+4b^3-4b^2<0.
\]

This quadratic is convex in \(a\). At the ends of the interval \([0,b]\),

\[
F_b(0)=-4b^2(1-b)<0,\qquad F_b(b)=b^2(4b-7)<0.
\]

A convex function lies below its endpoint chord, so \(F_b(a)<0\) throughout the interval. Hence \(y_n^2\le b^{n-1}(bR^2)<1\) for every \(n\ge1\); also \(0<y_0=1-a<1\). Finally \(D_2(0)=1-b\in(0,1)\) and \(D_2(n)=-by_{n-1}\), so \(|D_2(n)|<1\) at every index. The claimed strict bounds are proved, including the entire zero-middle-digit boundary.

## 4. Positive periodic offsets and the exact slack identity

Let

\[
A=p+r,\quad B=q-1,\quad \Delta=A^2-B^2,
\]

\[
u_0=\frac{qr+p}{\Delta},\qquad
u_1=\frac{p(p+r)-q(q-1)}{\Delta},\qquad u_{n+2}=u_n.
\]

We have \(A>|B|\), including \(q=0\); hence \(\Delta>0\). The first numerator is positive, and the second is at least \(p(r+1)>0\). The exact identities

\[
Au_0+Bu_1=q,\qquad Bu_0+Au_1=p
\]

hold by direct expansion. For \(w_n=(u_n,u_{n+1},u_n)^T\), these are precisely

\[
w_{n+1}=Mw_n-c_{n+1}e_0.
\]

The parity convention is correct: \(n=0\) subtracts \(q\), and \(n=1\) subtracts \(p\). Induction gives

\[
\sum_{k=1}^n c_kM^{n-k}e_0=M^nw_0-w_n.
\]

Multiplying by \(\ell\) and dividing by \(\beta^n\) shows \(\ell w_0=V\), because \(w_n\) is bounded and the geometric reward series converges. Multiplying instead by \(\boldsymbol1^T\), and substituting the definitions of the discrepancies, gives

\[
\boldsymbol1^TM^nw_0
=(u_0+au_1+bu_0)P_n+u_1D_1(n)+u_0D_2(n)
=VP_n+u_1D_1(n)+u_0D_2(n).
\]

Since \(\boldsymbol1^Tw_n=2u_n+u_{n+1}=u_0+u_1+u_n\), the exact resulting identity is

\[
VP_n-Q_n=u_0+u_1+u_n-u_1D_1(n)-u_0D_2(n).
\]

Thus

\[
VP_n-Q_n\ge u_n\ge\min(u_0,u_1)>0.
\]

The proof needs only the upper discrepancy bounds; it establishes absolute bounds as well. The same identity makes the slack bounded. Primitivity of \(M\) is available because \(r\ge1\) closes the three-letter cycle and \(p\ge1\) supplies a self-loop; in particular \(P_n\to\infty\). More elementarily, the positive recurrence and \(P_1> P_0\) imply growth. It follows that \(Q_n/P_n\to V\), while every finite ratio is strictly smaller than \(V\). Hence its supremum is exactly \(V\), proving the advertised ordinary equality.

## 5. Remaining obligations and audit boundary

**No unresolved mathematical obligation was found in the candidate's stated scope.** The scalar recurrence, root split, positive offsets, and finite-index-to-supremum passage all hold at their boundary parameters. The imported word classification was explicitly identified and checked against the primary source; it is not silently replaced by the positive nonincreasing-digit theorem.

The imported primary-source theorem was checked as stated in Section1. A broad priority conclusion remains separate. The README's independent-review status was not used as evidence for this verdict. This is one persistent Agent8 mathematical ACCEPT supplementary to the already recorded Agents74 and20 reviews; it adds no original count and does not reopen the completed nonincreasing-family promotion.

The exploratory ternary author attempt was stopped as soon as the existing companion was discovered. Its finite calculations are neither needed nor claimed as new mathematics here. No further test replay is recommended: the all-index proof settles the candidate.
