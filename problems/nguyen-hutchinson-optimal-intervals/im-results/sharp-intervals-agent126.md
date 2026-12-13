# Exact Hutchinson intervals in each degree and for entire functions

Agent 126, 2026-12-13. Author-level proof; independent review and original-scope decision pending.

## Source and question

Nguyen and Vishnyakova, [Hutchinson's intervals and entire functions from the Laguerre–Pólya class](https://doi.org/10.1007/s40879-023-00723-z), European Journal of Mathematics **10**, 10 (2024), Theorem 2.1 / Corollary 2.2 give the sufficient region
\(1+\sqrt5\le A<4,\ A\le B\le 8/[A(4-A)]\).
Their Remark 2.7 suggests higher even-degree analogues of Lemma 2.5 to improve it. The published region is already sharp for a theorem uniform over all degrees including four. The natural fixed-degree and entire-function sharp-interval question is different, and is resolved below for every degree \(d\ge3\), including infinity. The source is not phrased as a numbered conjecture; Director should decide whether the precise proposed extension qualifies as a distinct original. A search of the exact article title, DOI, sharp/optimal/alternating interval terms, and later work identified the paper and its preprint but no general sharp fixed-degree or entire-box characterization. This is scoped preliminary evidence, not comprehensive priority clearance. The earlier period-two quotient theorem concerns alternating profiles, not the comparison with every profile in a box; our proof does not invoke that theorem.

## 1. Statement

Let \(1<A\le B<\infty\), and \(d\in\{3,4,\dots,\infty\}\). Consider all positive-coefficient real polynomials of degree \(d\), or for \(d=\infty\) all positive-coefficient entire functions, with second quotients \(q_j=a_{j-1}^2/(a_{j-2}a_j)\in[A,B]\) for \(2\le j\le d\). Normalize by positive rescalings to \(a_0=a_1=1\). Write \(p_j=a_{j-1}/a_j\) so \(p_1=1\) and \(p_j=\prod_{i=2}^j q_i\).

Let \(r_j=A\) at even indices and \(r_j=B\) at odd indices, and put
\[
T_d(A,B,x)=1-x+\sum_{j=2}^d \frac{(-x)^j}{\prod_{i=2}^j r_i^{j+1-i}},
\qquad m_d(A,B)=\min_{0\le x\le A}T_d(A,B,x).
\]
In the infinite case the sum is absolutely locally uniformly convergent, and the functions have order zero.

**Theorem.** For \(A<3\) the box does not guarantee real negative zeros. For \(A\ge3\) the following are equivalent:
1. every degree-\(d\) member of the box has only real negative zeros (LP I if \(d=\infty\));
2. the alternating extremal member \(T_d(A,B,-z)\) has only real negative zeros;
3. \(m_d(A,B)\le0\).

If \(m_d(A,B)<0\), every member has simple negative zeros. These are exact conditions, including all boundary cases.

## 2. Necessity and extremal comparison

Write \(F(x)=\sum_{j=0}^d(-1)^j a_jx^j\). In the infinite case the bound \(a_j\le A^{-j(j-1)/2}\) gives order zero and hence the genus-zero factorization when the zeros are real negative. A normalized real-negative-zero member thus has positive reciprocal root magnitudes \(\lambda_i\) with \(\sum_i\lambda_i=1\) and \(\sum_i\lambda_i^2=1-2/q_2\). The maximum exists also in the infinite case and is at least \(\sum_i\lambda_i^2\). At \(q_2=A\ge3\), some zero has magnitude at most \(A\). This proves 2 implies 3. Condition 1 trivially implies 2.

For \(A<3\), choose the constant profile \(q_j=A\). More generally the first three elementary symmetric functions are \(1,1/q_2,1/(q_2^2q_3)\). The power-sum inequality \((\sum_i\lambda_i^2)^2\le(\sum_i\lambda_i)(\sum_i\lambda_i^3)\) becomes \(q_3(4-q_2)\le3\). Constant \(q_2=q_3=A\) violates it for \(1<A<3\), so 1 fails.

For \(A\ge3\), any box member satisfies
\[
F(x)\le T_d(A,B,x)\qquad(0\le x\le A).
\]
Indeed, put \(u_j=a_jx^j\). For any \(m\ge2\) differentiation in \(q_m\) gives
\[
\partial_{q_m}F=-q_m^{-1}\sum_{j=m}^d(-1)^j(j-m+1)u_j .
\]
For \(x>0\), the absolute terms of the sum strictly decrease, since the successive ratio is
\((j-m+2)x/((j-m+1)p_{j+1})\le2 A^{1-j}\le2/A<1\).
Thus the derivative is strictly negative for even \(m\) and strictly positive for odd \(m\). The maximizer in the box is the alternating profile. For infinite sequences change finitely many coordinates then pass to the limit by the Gaussian majorant, which also justifies each derivative. At \(x=0\) both sides are one.

## 3. Finite sufficiency: forward tail compensation and reversal

First suppose \(T_d(A,B,X)<0\) for some \(X\in[0,A]\). Necessarily \(1<X<A\): for \(x\le1\) the first two terms sum nonnegatively and the following pairs have positive sum (with the cubic terminal case included). At \(x=A\), the first four terms of the extremal sum to \(1-A/B\ge0\), and the rest, if present, start positive and decrease in magnitude.

Consider an arbitrary polynomial of degree \(d\). For \(1\le k\le\lfloor d/2\rfloor\), test at \(x_k=p_kX\in(p_k,p_{k+1})\). Normalize \(F(x_k)\) by the signed term \((-1)^{k-1}a_{k-1}x_k^{k-1}\). The terms starting at degree \(k-1\) now form a normalized tail of degree \(L=d-k+1\), evaluated at \(X\), with quotient profile \(q_{k+1},\dots,q_d\) in the box. The extremal comparison bounds it above by \(T_L(A,B,X)\).

For \(k=1\), \(L=d\) and there is no preceding tail, so the normalized value is negative. For \(k\ge2\), the preceding terms, read backwards, start negative and decrease in absolute value. The first magnitude is \(r=p_{k-1}/x_k=1/(q_kX)\), and the next magnitude, if present, is at most \(r/(A^2X)\). The remaining pairs have nonpositive sum. Thus the preceding tail is at most
\[
-r(1-1/(A^2X))<-(1-A^{-2})/(AB).
\]
(The inequality also holds for \(k=2\), when only the first term occurs.) Here \(L\ge3\). If \(L\) is odd, the alternating remainder from degree \(L+1\) onward is nonnegative, so \(T_L\le T_d\). If \(L\) is even and \(L<d\), then \(L\ge4\), and the loss from truncation is at most the extremal magnitude of term \(L+1\), itself at most that of term 5:
\[
T_L-T_d\le X^5/(A^6B^4)\le1/(AB^4).
\]
This loss is strictly smaller than the preceding-tail margin because \(B^{-3}<1-A^{-2}\) for \(B\ge A\ge3\). Therefore the full normalized value is negative in every case, and \((-1)^k F(x_k)>0\).

For the remaining indices \(\lfloor d/2\rfloor<k<d\), apply the just-proved forward test at index \(d-k\) to the reversed polynomial \(z^d f(1/z)\). Its second-quotient list is reversed and hence still belongs to the box. Positive normalization does not change the forward test in the original scale: its first-quotient ratio is \(1/p_{k+1}\) at index \(d-k\). Using \(\widetilde F(1/x)=(-1)^d x^{-d}F(x)\), this supplies the required sign \((-1)^k F(x_k)>0\) at \(x_k=p_{k+1}/X\in(p_k,p_{k+1})\).

All test radii are strictly ordered, \(F(0)>0\), and the eventual sign at infinity is \((-1)^d\). The intermediate value theorem yields \(d\) distinct positive roots of \(F\), proving 1 with simplicity.

For the boundary \(m_d=0\), choose a minimizer \(X>0\) (since \(T_d(0)=1\) and \(T'_d(0)=-1\)). If \(A<B\), increase \(A\) slightly keeping \(B\) fixed. The strict even-coordinate decrease makes \(T_d(A+\epsilon,B,X)<0\), and every original profile is a limit of profiles in these perturbed boxes (replace \(q_j\) by \(\max(q_j,A+\epsilon)\)). If \(A=B\), increase both to \(A+\epsilon\). For the constant profile \(q\), the derivative in \(q\) is negative at every fixed \(0<X\le q\), \(q>3\): its alternating magnitudes have successive ratio \((j+1)X/((j-1)q^j)\le3/q<1\) starting at \(j=2\). Integrate from \(A\ge3\). In both cases the perturbed polynomials have simple negative roots and converge coefficientwise; all roots in the limiting degree remain negative real, possibly multiple, as required.

## 4. Infinite sufficiency

A strict infinite witness \(T_\infty(A,B,X)<0\) is also a strict witness for every sufficiently long truncation. All corresponding sections of every box member have simple negative roots by the finite theorem. Locally uniform convergence gives LP I. For simplicity use the infinite version of the forward tail argument (there is no truncation loss) at each \(k\ge1\): the exact strict sign \((-1)^k F(p_kX)>0\) holds. The degree-\(n\) sections have exactly one simple root in each of the first \(\lfloor n/2\rfloor\) consecutive forward intervals, including \((0,p_1X)\). If the entire limit had two roots counted with multiplicity in any such interval, a bounded disk or disjoint small disks in the interval would retain those roots in sufficiently long sections by Rouché, contradicting the degree count. Every root belongs to one of the intervals, as the endpoint signs are strict and \(p_kX\to\infty\). Thus every root is simple. A boundary witness follows by the same perturbation and locally uniform convergence using the Gaussian bound. This completes the theorem.

## 5. Exact sharp boundary in all degrees

Define \(\alpha_d\) as the unique root of \(m_d(A,A)=0\) on \([3,4)\). Existence and uniqueness follow from continuity (rescale the compact minimization domain to [0,1]), strict decrease in the constant parameter (derivative proof above and evaluating at the previous minimizer), and the endpoint signs. At \(A=3\), \(T_3(3,3,x)=(1-x/3)^3\ge0\) for \(0\le x\le3\); all longer sections and the full series add a strictly positive alternating remainder at \(x>0\). At \(A=4,x=2\), the quadratic terms sum to zero and the remaining alternating tail is strictly negative. In particular \(\alpha_3=3\), and every other \(\alpha_d>3\). The constant infinite threshold \(\alpha_\infty\) is the classical partial-theta threshold (about 3.23363666).

For \(\alpha_d\le A<4\) there is a unique \(B_d(A)\ge A\) satisfying \(m_d(A,B_d(A))=0\); the sharp admissible box is precisely \(A\le B\le B_d(A)\). Indeed the minimum increases strictly with \(B\) (evaluate the smaller parameter at the larger parameter's nonzero minimizer; odd-coordinate derivatives are strictly positive). As \(B\to\infty\), all terms after the quadratic vanish uniformly on [0,A], leaving minimum \(1-A/4>0\). If \(A<\alpha_d\) no box works, and if \(A\ge4\) every finite \(B\ge A\) works strictly (test \(x=A/2\)). These statements give an exact, computable description without approximate thresholds.

For \(A>3\) and \(B\ge A\), the extremal function is strictly convex on \([0,A]\): the first two second-derivative terms give \(2/A-6x/(A^2B)>0\), and the remaining second derivatives, starting positive at degree four, decrease in absolute magnitude by the same ratio bound (for \(j\ge4\), at most \((j+1)/(j-1) A^{1-j}<1\)). Also \(T'_d(0)=-1\), while \(T'_d(A)\ge1-3/B>0\), by pairing the remaining derivative terms. The unique minimizing \(x\) is internal. For \(\alpha_d<A<4\) the boundary is real analytic and strictly increasing: apply the implicit function theorem to \(T_d=T'_d=0\), using \(T''_d>0,\partial_B T_d>0\); differentiation gives \(B'_d=-\partial_A T_d/\partial_B T_d>0\). All analytic differentiations for \(d=\infty\) are locally uniformly convergent by Gaussian domination on a small complex neighborhood of the positive parameters.

For degree four, write \(y=x/(A\sqrt B)\), \(w=y+y^{-1}\). Then \(T_4/y^2=w^2-A\sqrt B\,w+AB-2\). At \(B=8/[A(4-A)]\) this quadratic is a square with vertex \(A\sqrt B/2\). For \(1+\sqrt5\le A<4\) one has \(B\ge A\), and the vertex corresponds to \(1<x<A\) because \(w(1)>A\sqrt B/2>w(A)\) (the second inequality is \(B(A-2)>2\)). In particular \(B=A\) exactly at \(A=1+\sqrt5\) in this range. Uniqueness gives \(\alpha_4=1+\sqrt5\) and \(B_4(A)=8/[A(4-A)]\).

For every \(d\ge5\), including infinity, \(T_d<T_4\) at positive \(x\le A\): the extra alternating tail starts negative and decreases in magnitude. Consequently \(\alpha_d<\alpha_4\) and \(B_d(A)>B_4(A)\) for \(\alpha_4\le A<4\). This proves strict improvement in exactly the higher-degree and infinite settings suggested in Remark 2.7. Odd-degree constant thresholds increase strictly to \(\alpha_\infty\), and even-degree thresholds decrease strictly to it; this follows by pointwise strict alternating truncation comparisons at nonzero minimizers and uniform convergence. For fixed \(\alpha_\infty<A<4\), all sufficiently large finite degrees have sharp boundaries: \(B_{2j}(A)\) increases strictly to \(B_\infty(A)\) from below and \(B_{2j+1}(A)\) decreases strictly to it from above. This also distinguishes the entire condition from an eventual uniform-in-degree condition: for this fixed \(A\), all sufficiently long polynomial degrees work iff \(B<B_\infty(A)\).

## 6. Size of the improvement near four

For the infinite box,
\[
B_\infty(A)-B_4(A)\sim (4-A)^2/256\quad(A\uparrow4).
\]
Set \(\varepsilon=1/B\). In a neighborhood of \((A,\varepsilon,x)=(4,0,2)\) the extremal series is analytic (terms are monomials in \(\varepsilon,x\) times inverse powers of \(A\), with summable Gaussian majorant). There
\[
T_\infty=T_4-x^5 A^{-6}\varepsilon^4+O(\varepsilon^6).
\]
The two equations \(T_4=T_{4,x}=0\) at \((4,0,2)\) have invertible Jacobian in \((\varepsilon,x)\), since \(T_{4,\varepsilon}=-1/2,\ T_{4,xx}=1/2\). Use the same implicit-function argument uniformly for \(T_\lambda=T_4+\lambda(T_\infty-T_4)\), \(0\le\lambda\le1\); the Jacobian at the base point is independent of \(\lambda\). Write the corresponding solutions as \((\varepsilon_\lambda(A),x_\lambda(A))\). Uniformly in \(\lambda\), \(x_\lambda\to2\) and \(\varepsilon_\lambda\sim(4-A)/2\), because \(T_{\lambda,A}=-1/4\) at the base point. The endpoints \(\lambda=0,1\) are the sharp boundaries already established: as \(A\uparrow4\) the sharp \(B\) must diverge (every finite \(B\) has strict witness at \(4\)), and the minimizing \(x\) tends to 2 by uniform convergence to the quadratic. Differentiating the zero-minimum equation,
\[
\partial_\lambda\varepsilon_\lambda=-(T_\infty-T_4)/T_{\lambda,\varepsilon}
\sim-\varepsilon_\lambda^4/64
\]
uniformly as \(A\uparrow4\). Integrating and then inverting yields
\(1/\varepsilon_1-1/\varepsilon_0\sim \varepsilon_0^2/64\sim(4-A)^2/256\).

## 7. Exact rational examples and formal support

At \(A=1617/500=3.234,\ B=32341/10000=3.2341,\ X=58/25\), the even section \(T_6\) is strictly negative by exact rational arithmetic; \(A<1+\sqrt5\). At \(A=33/10,\ B=433/125=3.464,\ X=23/10\), the same certificate holds and \(B>8/[A(4-A)]\). Since all degree-\(d\ge6\) sections and the infinite series are at most \(T_6\) at those witnesses, both intervals are rigorous beyond-region examples for all these degrees and entire functions.

[Lean](../formal/Hutchinson126.lean) checks four named rational declarations, including the two exact outside-region signs, the elementary compensation comparison, and the asymptotic constant arithmetic. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms printed. This is algebraic support, not a formalization of the full analytic theorem. [Diagnostic](../sims/check_intervals126.py) numerically solves the two boundary equations using a truncated Gaussian series and also computes the rational certificates exactly. The numerical estimates are not proof.
