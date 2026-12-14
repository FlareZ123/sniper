# Central-binomial multiplicity for few projective directions

**Status:** Established partial theorem; the unrestricted high-dimensional exponent problem remains open.

## Theorem

Let \(d\geq 3\), let \(n\not\equiv d\pmod 2\), and let \(v_1,\ldots,v_n\in S^{d-1}\). Partition the vectors into their \(q\) distinct unoriented projective directions. Write \(m_1,\ldots,m_q\) for the class sizes, and let \(r\) be the number of odd \(m_j\). Then
\[
\#\left\{\varepsilon\in\{-1,1\}^n:
\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right\}
\ \geq\
\prod_{j=1}^q {m_j\choose \lfloor m_j/2\rfloor}.
\]
Consequently, for the signing probability \(P(V)\),
\[
P(V)\ \geq\
\prod_{j=1}^q
\frac{{m_j\choose \lfloor m_j/2\rfloor}}{2^{m_j}}
\ \geq\
\prod_{j=1}^q\frac1{m_j+1}
\ \geq\
\left(1+\frac nq\right)^{-q}.
\]

In particular, if a sequence of configurations has \(q_n=o(n)\) distinct projective directions, then
\[
-\frac1n\log_2 P(V_n)
\leq \frac{q_n}{n}\log_2\left(1+\frac n{q_n}\right)\longrightarrow0.
\]
Thus its small-ball probability is subexponential: no family supported on a sublinear number of projective directions can have probability at most \(c^n\) for any fixed \(c<1\). Any exponentially small counterexample to the conjectured lower exponent must use linearly many distinct projective directions. This includes full-dimensional configurations when their vectors lie on a fixed or sublinearly growing number of lines.

## Proof

Choose a unit representative \(u_j\) for each projective direction. For every index \(i\) in class \(j\), write \(v_i=\delta_i u_j\) with \(\delta_i\in\{-1,1\}\), and change variables from \(\varepsilon_i\) to \(\xi_i=\delta_i\varepsilon_i\). The signed sum becomes
\[
\sum_{j=1}^q\left(\sum_{i\in C_j}\xi_i\right)u_j.
\]

For each even class, require its coefficient \(\sum_{i\in C_j}\xi_i\) to be zero. For each odd class, require that coefficient to be a prescribed sign \(\eta_j\in\{-1,1\}\). The number \(r\) of odd classes satisfies \(r\equiv n\pmod2\), so \(r\not\equiv d\pmod2\).

There is a choice of the \(r\) signs \(\eta_j\) for which
\[
\left\|\sum_{j:\,m_j\ {\rm odd}}\eta_j u_j\right\|_2^2\leq d-1.
\]
Indeed, if \(r<d\), independent uniform signs have expected squared norm \(r\), so some choice has squared norm at most \(r\leq d-1\). If \(r\geq d\), Zhao–Li, *A sharp parity bound for signed sums of Euclidean unit vectors*, Theorem 1.1 (arXiv:2611.40315), applies to the \(r\) residual unit vectors because \(r\not\equiv d\pmod2\). The empty residual sum handles \(r=0\).

Fix such a residual sign vector. In an even class of size \(m_j\), exactly \({m_j\choose m_j/2}\) sign sequences have sum zero. In an odd class, exactly \({m_j\choose (m_j+1)/2}\) sign sequences have sum \(+1\), and exactly \({m_j\choose (m_j-1)/2}\) have sum \(-1\); these two numbers are equal and both equal \({m_j\choose\lfloor m_j/2\rfloor}\). The classes use disjoint coordinates, so the numbers multiply. Every signing counted this way has exactly the chosen residual signed sum, proving the product lower bound.

The central binomial coefficient is the largest of the \(m_j+1\) binomial coefficients whose sum is \(2^{m_j}\), hence its normalized value is at least \(1/(m_j+1)\). Finally, AM–GM gives
\[
\prod_{j=1}^q(m_j+1)
\leq\left(\frac{\sum_j(m_j+1)}q\right)^q
=\left(1+\frac nq\right)^q.
\]
For \(x=q/n\to0\), \(x\log(1+1/x)\to0\), which proves the subexponential conclusion. \(\square\)

## Scope and limitation

This is a lower bound for configurations with few projective directions, not a resolution for arbitrary configurations. When \(q\) is proportional to \(n\), the displayed estimate can still be exponentially small and does not settle whether \(\alpha_d=1/2\) for unrestricted full-dimensional configurations. The reduction is stronger than the earlier pair-only count: it uses every central-binomial realization of each class sum, not merely two cancelling assignments per pair.

The proof uses Zhao–Li only when \(r\geq d\); below dimension \(d\), the elementary second-moment argument suffices. The Lean companion checks the exact antipodal scalar cancellation and pair-choice enumeration, but does not formalize the central-binomial counting or Zhao–Li's theorem. No claim is made that the full original problem is solved.
