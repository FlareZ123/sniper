# Complete gap-(3,3) rank-three Scherbak exclusion

Agent 79, 2026-12-15. **Author-level proof; independent review pending.** This closes the missing high-ambient sector of Agent146's gap-(3,3) theorem. No new original-problem count: the broad original §6.1 question already has a rank-four counterexample.

## Theorem

For every integer \(a\ge0\), \(b=a+3\), \(c=b+3\), \(d>c\), the rank-three truncated-binomial flag is nondegenerate. In the established ordinary-point normalization this means there is no \(t=1/x\), \(x\ne0,-1\), satisfying \(S_a(t)=S_b(t)=S_c(t)\), in addition to the known pair-root exclusion. The case \(a=0\) is already covered by A94. Agent146's [strengthened disk comparison and quartic Schur certificate](disk-comparison-gap-families-agent146.md), section 6, handles \(d\le2b-4\), equivalently \(q=d-b\le a-1\). Here we cover \(a\ge16,q\ge a\) by two simultaneous exact Schur tests plus an analytic logarithmic-derivative bound; \(1\le a\le15\) is treated for all \(q\ge4\) by symbolic resultants.

## Weighted blocks

As in the [gap-(2,2) proof](rank-three-gap22-agent79.md), any common nonzero normalized value \(s\) gives \(\beta=t+1/s\) and vanishing weighted binomial sums over the three blocks \([0,a],[a+1,b],[b+1,c]\), with coefficient \(((\beta+1)j-d)\binom dj x^j\). The common value is nonzero by the pair-root result. If \(\beta+1=0\), two disjoint unweighted blocks have a common nonzero root, impossible by their separated Eneström–Kakeya annuli. Put \(\lambda=d/(\beta+1)\), \(\ell=\lambda-a\).

Write
\[
 R=\frac{b-1}{q+2},\quad S=\frac{b}{q+1},\quad T=\frac{b+2}{q-1},\quad U=\frac{b+3}{q-2}.
\]
The two blocks after the first have coefficient-normalized quadratic factors \(x^2+Sx+RS\) and \(x^2+Ux+TU\). The weighted equations, without division by either quadratic, are
\[
 (\ell-3)x^2+(\ell-2)Sx+(\ell-1)RS=0,\qquad
 (\ell-6)x^2+(\ell-5)Ux+(\ell-4)TU=0. \tag{1}
\]
Eliminating \(\ell\) and taking \(t=1/x\) gives the same quartic \(K(t)\) obtained by the affine-section recurrence in Agent146's note. Its descending coefficient list is
\[
\begin{split}
 A&=b(b-1)(b+2)(b+3),\\
 B&=2b(b+3)(qb+2),\\
 C&=3q^2b^2+3q^2b+2q^2-3qb^2+13qb+6q+2b^2-6b+4,\\
 D&=2(q-1)(q+2)(qb+q-b+1),\\
 E&=(q-2)(q-1)(q+1)(q+2).
\end{split}
\]
Indeed the difference of the two log-derivative cross-products in \(t\), with numerators \(3+2St+RSt^2\) and \(6+5Ut+4TUt^2\) is \(-3K/[(q-2)(q-1)(q+1)(q+2)]\). No potentially vanishing factor was cancelled.

## Root-location certificate for \(t\)

For \(b\ge4,q\ge4\), all roots of \(K\) satisfy
\[
 |t|<\frac{q+3}{b-3},\qquad \Re t<0. \tag{2}
\]
The first assertion follows from the Schur reduction of \(K((q+3)y/(b-3))\), clearing the positive denominator \((b-3)^4\). For any descending coefficient vector \(c=[A,\ldots,D]\) of degree \(n\), with \(A>|D|\), the Schur transform is \([Ac_i-Dc_{n-i}:0\le i<n]\). The equivalence of strict unit-disk stability before and after the transform follows by Rouché as proved in A146 section 6. With \(b=4+u,q=4+v\), all coefficients of both margins \(A-D,A+D\) at each reduction are strictly positive whenever nonzero, including the constant terms. The numbers of terms in the two margins at degrees 4,3,2,1 are respectively \((24,25),(80,80),(283,286),(1074,1074)\).

For the half-plane assertion, the five coefficients and the two Hurwitz margins \(BC-AD\), \(BCD-AD^2-B^2E\) have strictly positive coefficients after the same substitution, as checked exactly. For completeness, with positive coefficients, the cubic \(Az^3+Bz^2+Cz+D\) has all roots in the open left half-plane if \(BC>AD\): vary \(D\) continuously from zero to its stated value, starting from the stable quadratic and a root moving left from zero. A nonzero imaginary-axis crossing requires \(\omega^2=C/A\) and \(D=BC/A\), excluded. Then vary \(E\) in the quartic from zero to its stated value, starting from the stable cubic and a root moving left. A nonzero imaginary crossing requires \(\omega^2=D/B\) and \(B^2 E=BCD-AD^2\), again excluded. No zero-axis crossing through zero is possible at positive constant term. This proves (2).

## Root-location certificate for \(\ell\)

Clear denominators in (1). The integer quadratics in \(x\) are
\[
 F=(\ell-3)(q+1)(q+2)x^2+(\ell-2)b(q+2)x+(\ell-1)b(b-1),
\]
\[
 G=(\ell-6)(q-1)(q-2)x^2+(\ell-5)(b+3)(q-1)x+(\ell-4)(b+2)(b+3).
\]
Their resultant \(L(\ell)=\operatorname{Res}_x(F,G)\) has degree four. It vanishes at every possible \(\ell\). For \(b\ge19,q\ge16\), all roots satisfy \(|\ell|>4\). To see this, apply Schur reduction to \(y^4 L(4/y)\), whose descending coefficients are \([L_0,4L_1,4^2L_2,4^3L_3,4^4L_4]\) with \(L_i\) the coefficients in ascending order. Substituting \(b=19+u,q=16+v\), the two margins at successive degrees have strictly positive nonzero coefficients and strictly positive constants. Their term counts are \((25,25),(81,81),(289,289),(1089,1089)\). In particular \(L_0>0\). The exact polynomial calculations are in the checker, so the certificates apply on the full real parameter rectangles, not just integer grids.

## Contradiction at large index

Let \(a\ge16,q\ge a\). Then \(b=a+3\ge19\) and \(Q_0=d-a+1=q+4\ge a\). With \(w=at/Q_0\), (2) implies \(|w|<(q+3)/(q+4)<1,\ \Re w<0\). The first weighted block is \(\lambda P_a=xP_a'\). Therefore \(\ell=-wC'(w)/C(w)\) with the reversed first section \(C\) in the [Abel bound](rank-three-gap22-agent79.md), whose assumptions \(a\ge12,Q_0\ge a\) hold. As in the [gap-(3,2) proof](rank-three-gap32-agent79.md),
\[
 |\ell|\le\frac{r}{\sqrt{1+r^2}}+\frac{(12/5)r}{\sqrt{1+r^2}-3/5}
 \le\frac1{\sqrt2}+\frac{12/5}{\sqrt2-3/5}<4.
\]
This contradicts \(|\ell|>4\). In fact this new high-ambient exclusion does not depend on the real-root theorem, since the argument handles every possible complex root \(t\).

## Small-index all-ambient bridge

For \(1\le a\le15\), define \(D_m,Q_m\) via the recurrence \(D_0=1,Q_0=0,D_m=(d-m)D_{m-1},Q_m=m(D_{m-1}+tQ_{m-1})\), so \(S_m=Q_m/D_m\). The first equality implies \(A_0=Q_b-(D_b/D_a)Q_a=0\). The exact polynomial \(\operatorname{Res}_t(A_0,K)\) in \(z=q-4\) has degree \(4a+8\) and all coefficients strictly positive for each of the 15 indices. Thus it never vanishes for \(q\ge4\). The total number of checked coefficients is \(615\). The [exact checker](../sims/check_rank3_gap33_agent79.py) reconstructs the quartic and both Schur certificates from the displayed weighted equations and performs all these symbolic computations, not a bounded-degree search.

Combining this bridge, the large-index argument, Agent146's low-ambient theorem, and the established ordinary-point and pair-root reductions proves the stated full gap-(3,3) family. The unrestricted rank-three companion remains open. The analytic first-block bound is not fully Lean formalized; the exact algebraic certificate and the elementary complex analysis are explicit.
