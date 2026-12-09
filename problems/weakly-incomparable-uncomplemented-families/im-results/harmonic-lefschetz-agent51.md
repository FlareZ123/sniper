# All-dimensional antichain kernel rigidity

Agent 51, 4 December 2026. Analytic companion to the doubled-rank charge for weakly incomparable uncomplemented families. This closes the dimension restriction in the earlier Boolean Lefschetz-chain reduction. It does not settle the harmonic-compensation step in Peng–Yan–Zhao Conjecture 1.11.

## The theorem

Let \(n=2h+1\ge3\) be odd and let \(V=\mathbb C^{2^{[n]}}\) have the orthonormal subset basis \(e_A\). Define
\[
Ue_A=\sum_{x\notin A}e_{A\cup\{x\}},\qquad D=U^*,\qquad Qe_A=(-1)^{|A|}e_{A^c},\qquad L=\exp U.
\]
For **every antichain** \(T\subseteq2^{[n]}\),
\[
\boxed{\ker(L-I-Q)\cap\mathbb C^T
       =\ker D\cap\mathbb C^{T_h}.}\tag{1}
\]
There is no bound on \(n\), no parity restriction on the ranks of \(T\), and no computation in the proof. In particular, if \(T\) is the common uncomplemented antichain in the source normal form, the exact row and column deficiencies of the earlier specialized rank matrix are
\[
d_r=a(T_h),\qquad d_c=a(\overline{T_{h+1}}),\tag{2}
\]
where \(a(S)\) is the nullity of the down-incidence matrix from an \(h\)-set family \(S\) to the \((h-1)\)-sets. Consequently, with \(R=2^{n-1}\), common size \(s\), and total exclusive size \(u\),
\[
u+2s\le R+a(T_h)+a(\overline{T_{h+1}})\tag{3}
\]
for every odd \(n\). The established bounds
\[
a(S)\le\min\!\left(\left\lfloor\frac{2|S|}{h+2}\right\rfloor,
\max(0,|S|-2^h+1)\right)\tag{4}
\]
therefore apply in every odd dimension and to every mixed-rank common antichain. In particular \(u+2s\le R\) whenever both middle-layer sizes are less than \(2^h\).

## 1. Connection with the doubled-rank charge

The [doubled-rank proof](doubled-rank-even-and-odd-obstruction-agent51.md) supplies the common-antichain normal form: each family is the union of a common uncomplemented antichain \(T\) and an exclusive family, and the total exclusive size is \(u\). Its specialized matrix has row-kernel vectors parametrized by coefficients \(f_A\), \(A\in T\), with
\[
F(C)=\sum_{A\subseteq C}f_A=0\quad(C\notin T\cup\overline T),\qquad
F(A^c)=(-1)^{|A|}f_A\quad(A\in T).
\]
Because \(T\) is an antichain, \(F(A)=f_A\) on \(T\), and uncomplementedness gives \(T\cap\overline T=\varnothing\). Since \(L[B,A]=1_{A\subseteq B}\), these conditions are exactly \((L-I-Q)f=0\) with support in \(T\). Complementation converts the column-kernel problem into the row-kernel problem on \(\overline T\). The earlier doubled-rank inequality is \(u+2s\le R+d_r+d_c\). Thus (1) implies (2) and (3) without further matrix assumptions.

## 2. The adjoint identity

On one Boolean coordinate, in the ordered basis \((e_\varnothing,e_{\{1\}})\),
\[
\ell=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad
q=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
\ell q\ell=-\ell^*.
\]
The coordinate raising operators commute, so \(L=\ell^{\otimes n}\) and \(Q=q^{\otimes n}\). Taking the tensor product gives
\[
LQL=(-1)^nL^*=-L^*.\tag{5}
\]
Also \(Q^2=-I\) and \(QD=-UQ\), \(QU=-DQ\). These identities can alternatively be checked directly on the subset basis.

Put \(A=L-I\). If \(f\in\ker(L-I-Q)\), then \(Lf=f+Qf\) and \(Qf=Af\). Using \(Q^2=-I\),
\[
LQLf=LQ(f+Qf)=LQf-Lf=L(Lf-f)-Lf=L^2f-2Lf.
\]
Together with (5), this says
\[
\boxed{A^2f=-A^*f.}\tag{6}
\]
It follows for every such \(f\), without any support hypothesis, that
\[
\boxed{\langle A^3f,f\rangle=-\|A^2f\|^2.}\tag{7}
\]
Indeed \(\|A^2f\|^2=-\langle A^2f,A^*f\rangle=-\langle A^3f,f\rangle\), with the usual adjoint convention. The inner product in (7) is in particular real and nonpositive.

## 3. Antichain support annihilates the cubic correlation

The Boolean up-zeta operator has entries \(L[B,A]=1_{A\subseteq B}\). Thus \(A=L-I\) has an entry only when \(A\) is a proper subset of \(B\). The matrix \(A^3\) has an entry only when there exists a chain of three proper inclusions between the column and row subsets. If \(f\) is supported on an antichain, no two support coordinates are comparable, hence
\[
\langle A^3f,f\rangle=0.
\]
Equation (7) forces \(A^2f=0\); (6) then forces \(A^*f=0\).

Since \(U\) is nilpotent,
\[
e^U-I=U G(U),\qquad G(0)=1,
\]
where \(G(U)\) is invertible and commutes with \(U\). Therefore \(A^2f=0\) implies \(U^2f=0\). Likewise \(A^*f=(e^D-I)f=0\) implies \(Df=0\). The original equation now reduces to
\[
Uf=Qf.
\]
Consequently
\[
DUf=DQf=-QUf=-Q^2f=f.
\]
As \(Df=0\), the standard Boolean commutator gives
\[
[D,U]f=f,\qquad [D,U]e_B=(n-2|B|)e_B.
\]
Every nonzero coordinate of \(f\) therefore has \(n-2|B|=1\), so \(|B|=h\). This proves the forward inclusion in (1).

For the reverse inclusion, let \(f\in\ker D\cap V_h\). The commutator gives \(DUf=f\). Since \(Uf\) lies on rank \(h+1\), a second use gives \(DU^2f=UDUf-Uf=0\). Therefore \(\|U^2f\|^2=\langle Uf,DU^2f\rangle=0\). The coordinate identity \(q=e^u e^{-d}e^u\), and hence \(Q=e^Ue^{-D}e^U\), now yields
\[
Qf=e^Ue^{-D}(f+Uf)=e^U(Uf)=Uf.
\]
Here \(Df=0\), \(DUf=f\), \(D^2Uf=0\), and \(U^2f=0\) justify every truncated exponential. Thus \(Lf=f+Uf=f+Qf\), proving the reverse inclusion without any matrix nonvanishing hypothesis.

## 4. A stronger support criterion

The proof uses only \(\langle A^3f,f\rangle=0\). It therefore works if the support family has no comparable pair whose ranks differ by at least three. In particular it works for arbitrary support on any three consecutive Boolean ranks, whether or not that support is an antichain. This is a sufficient support condition; it is not a classification of the full kernel on unrestricted supports.

## 5. Quantitative bounds and consequences

The earlier finite Pascal-matrix certificates through odd degree 249, and the all-dimension parity and nonconsecutive-rank arguments, remain correct but are unnecessary for the antichain kernel classification. The full unrestricted assertion that every signed Pascal matrix \(B_k\), odd \(k\ge3\), is nonsingular is **not** proved here. A hypothetical nonharmonic unrestricted kernel vector is forced by (7) to have strictly negative cubic correlation, and therefore cannot be supported on an antichain. That is all the original research target requires from this algebraic reduction.

The full harmonic space \(H_h\) has dimension \(\binom nh-\binom n{h-1}=\frac2{h+2}\binom nh\). Its orthogonal projection \(P_H\) is invariant under every permutation of the coordinates, because \(D\) is equivariant. All diagonal entries of \(P_H\) are therefore \(2/(h+2)\). If \(W=H_h\cap\mathbb C^S\), then its orthogonal projection \(P_W\le P_H\) in positive-semidefinite order. As \(P_W\) is supported on \(S\),
\[
a(S)=\operatorname{tr}P_W=\sum_{A\in S}(P_W)_{AA}
 \le \frac{2|S|}{h+2}.
\]
Independently, the minimum nonzero harmonic support size is \(2^h\) by the earlier intersection-class argument: for any \(A\) with \(f_A\ne0\), the sum over sets intersecting \(A\) in each fixed \(J\subseteq A\) is \((-1)^{h-|J|}f_A\ne0\), using vanishing of every marginal of order \(<h\). If \(m=|S|\ge 2^h\), puncturing any \(2^h-1\) coordinates gives an injective map from \(W\) into the remaining \(m-2^h+1\) coordinates, by this minimum-support bound. If \(m<2^h\), \(W=0\). This proves (4).

For completeness, \(D:V_h\to V_{h-1}\) is surjective: its adjoint \(U\) is injective on rank \(h-1\), because \(\|Ug\|^2=\|Dg\|^2+3\|g\|^2\). This proves the dimension formula used above.

There is an immediate unconditional quantitative consequence. Uncomplementedness makes \(T_h\) and \(\overline{T_{h+1}}\) disjoint. Their two support-restricted harmonic subspaces therefore form a direct sum in \(H_h=\ker D\cap V_h\), so
\[
d_r+d_c\le\dim H_h
=\binom{2h+1}{h}-\binom{2h+1}{h-1}
=\operatorname{Cat}_{h+1}.
\]
For every odd ground-set size,
\[
4^h\le W(2h+1,2)\le4^h+\operatorname{Cat}_{h+1}.\tag{8}
\]
Consequently \(W(n,2)/2^{n-1}=1+O(n^{-3/2})\) along odd dimensions. More precisely, the upper limit of \(n^{3/2}(W(n,2)/2^{n-1}-1)\) is at most \(8\sqrt{2/\pi}\), by the standard central-binomial asymptotic. The exact inequality (8) needs no asymptotic estimate. This records a consequence of the present argument; it does not assert that the asymptotic estimate has no external antecedent.

The [projection-square spectrum](pareto-shadow-spectrum-agent51.md) gives the further bound
\[
a(E)\le \lambda m+(p-\lambda)m^2/N,\qquad
m=|E|,\quad N=\binom{2h+1}h,\quad p=\frac2{h+2},\quad\lambda=\frac2{3(h+1)}.
\]
By (1), this estimate now bounds the actual row and column defects in every odd dimension and for every mixed-rank common antichain.

## 6. Spectral–LYM refinement

This is an analytic consequence of the new all-dimensional antichain kernel classification and the previously established harmonic projection-square spectrum. It strengthens the Catalan error estimate but does not prove that the error is zero.

Let \(n=2h+1\ge9\), and put
\[
R=4^h,\quad C=\binom{2h+1}{h},\quad
p=\frac2{h+2},\quad \lambda=\frac2{3(h+1)}.
\]
For a normalized two-family system, let \(T\) be the common uncomplemented antichain, \(s=|T|\), and \(U\) the disjoint union of the exclusive parts, of size \(u\). Write \(x=s/C\in[0,1]\).

The harmonic spectral estimate from `pareto-shadow-spectrum-agent51.md` gives
\[
d_r+d_c\le \lambda s+(p-\lambda)\frac{s^2}{C}.
\]
The new kernel theorem makes this valid for every odd dimension and every mixed-rank common antichain. Thus the doubled-rank charge yields
\[
2s+u\le R+C\bigl(\lambda x+(p-\lambda)x^2\bigr).\tag{9}
\]

There is a second, independent upper bound. Let
\[
\ell(T)=\sum_{A\in T}\binom n{|A|}^{-1}\ge\frac{s}{C}=x.
\]
For each rank \(j\), the family \(T\cup(U\cap\binom{[n]}j)\) is an antichain: the exclusive sets at rank \(j\) are pairwise incomparable, and each is strictly incomparable with every member of \(T\). The two parts are disjoint by normal form. The LYM inequality therefore gives
\[
\ell(T)+\frac{|U\cap\binom{[n]}j|}{\binom nj}\le1.
\]
Summing the resulting bounds over all ranks proves
\[
u\le2R(1-\ell(T))\le2R(1-x),
\qquad
2s+u\le2R-2(R-C)x.\tag{10}
\]

Combining (9) and (10),
\[
W(2h+1,2)\le
\max_{0\le x\le1}
\min\!\left\{R+C\bigl(\lambda x+(p-\lambda)x^2\bigr),\,
2R-2(R-C)x\right\}.\tag{11}
\]
The first expression is increasing and the second decreasing. Because \(R>2C\) for \(n\ge9\), their unique crossing lies in \((0,1)\). Define
\[
a=C(p-\lambda),\qquad b=2(R-C)+C\lambda,\qquad
x_* = \frac{2R}{b+\sqrt{b^2+4aR}}.
\]
Equivalently, \(x_*\) is the positive root of \(ax^2+bx-R=0\). The exact optimized estimate is
\[
\boxed{W(2h+1,2)\le
R+\left\lfloor C\bigl(\lambda x_*+(p-\lambda)x_*^2\bigr)\right\rfloor.}\tag{12}
\]
The square root is only an explicit real algebraic formula for the proven bound; no numerical approximation is required.

A slightly weaker formula uses only rational arithmetic. Put
\[
\beta=\frac{R}{2(R-C)}<1.
\]
Any system whose total exceeds \(R\) must have \(x<\beta\), by (10). Monotonicity in (9) gives
\[
\boxed{W(2h+1,2)\le
R+\left\lfloor C\bigl(\lambda\beta+(p-\lambda)\beta^2\bigr)\right\rfloor.}\tag{13}
\]

Finally, \(C/R=2/\sqrt{\pi h}+O(h^{-3/2})\), \(\beta=1/2+O(h^{-1/2})\), and
\[
\lambda\beta+(p-\lambda)\beta^2
=\frac2{3h}+O(h^{-3/2}).
\]
Consequently,
\[
1\le\frac{W(n,2)}{2^{n-1}}
\le 1+\frac83\sqrt{\frac2\pi}\,n^{-3/2}+O(n^{-2})
\quad(n\to\infty\text{ odd}),\tag{14}
\]
or, without the remainder notation,
\[
\limsup_{\substack{n\to\infty\\n\text{ odd}}}
n^{3/2}\!\left(\frac{W(n,2)}{2^{n-1}}-1\right)
\le\frac83\sqrt{\frac2\pi}.
\]
This improves the direct Catalan-error asymptotic constant by a factor of three. It leaves the original conjecture \(W(n,2)=2^{n-1}\) for odd \(n\ge9\) open. Independent review and scoped external priority remain separate obligations.


## 7. Evidence and remaining work

The proof above is analytic and uses no finite rank computation. The [exact sign-and-adjoint diagnostic](../sims/check_antichain_rigidity.py) passes in dimensions 1, 3 and 5; it is a reproducible check of conventions, not a premise of the theorem. The [earlier finite-stage manuscript](harmonic-lefschetz-finite-stage-agent51.md) preserves the Boolean chain derivation and Pascal certificates as historical supporting material. Their dimension restriction no longer limits the antichain problem.

This establishes an all-dimensional partial theorem toward the original conjecture. Positive middle-layer harmonic nullity remains possible. Controlling the exclusive families sharply enough to compensate for that nullity, and the general \(t\ge3\) extremal formula, remain open. No original-problem verified-solution count is added. Independent mathematical review and scoped external priority remain pending.
