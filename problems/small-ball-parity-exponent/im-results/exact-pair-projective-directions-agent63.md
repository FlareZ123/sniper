# Central-binomial multiplicity for projective direction classes

**Status:** Established partial theorem; the unrestricted high-dimensional exponent problem remains open.

## Theorem

Let \(d\geq 3\), let \(n\not\equiv d\pmod 2\), and let \(v_1,\ldots,v_n\in S^{d-1}\). Partition the vectors into their \(q\) distinct unoriented projective directions, with class sizes \(m_1,\ldots,m_q\). Let \(r\) be the number of odd class sizes and \(s\) the number of singleton classes. Then
\[
\#\left\{\varepsilon\in\{-1,1\}^n:
\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right\}
\ \geq\
c_r\prod_{j=1}^q {m_j\choose \lfloor m_j/2\rfloor},
\qquad
c_r=\begin{cases}1&r=0,\\2&r>0.\end{cases}
\]
Thus the signing probability \(P(V)\) satisfies
\[
P(V)\geq c_r\prod_{j=1}^q
\frac{{m_j\choose \lfloor m_j/2\rfloor}}{2^{m_j}}
\geq c_r\prod_{j=1}^q\frac1{m_j+1}
\geq c_r\left(1+\frac nq\right)^{-q}.
\]
In addition, the central-binomial factors obey
\[
P(V)\geq c_r\,2^{-(n+s)/2}.
\]

The consequences are distinct and useful:

1. If \(q=o(n)\), then \(P(V)=2^{-o(n)}\): configurations supported on a sublinear number of projective directions cannot have exponentially small small-ball probability.
2. If \(s=o(n)\), then \(P(V)\geq 2^{-n/2-o(n)}\): any family with only sublinearly many singleton projective directions cannot beat the conjectured exponential rate \(1/2\), even if \(q\) itself is linear in \(n\).
3. If there are no singleton classes, then \(P(V)\geq 2^{-n/2}\). The bound is attained in exponential order by paired-direction constructions.
4. If \(s=O(1)\), then \(P(V)\geq 2^{-n/2-O(1)}\). The Sorkin planar construction padded by \(d-2\) orthogonal singleton vectors has \(s=d-1\) and gives the matching upper bound \(2^{-n/2+O_d(1)}\); hence the restricted infimum over configurations with bounded singleton count has exact exponential rate \(1/2\).

In particular, any counterexample to the conjectured lower exponent must have linearly many singleton projective directions. This includes full-dimensional configurations; the theorem does not require the vectors to span a proper subspace.

## Proof

Choose a unit representative \(u_j\) for each projective direction. For every index \(i\) in class \(C_j\), write \(v_i=\delta_i u_j\) with \(\delta_i\in\{-1,1\}\), and change variables to \(\xi_i=\delta_i\varepsilon_i\). The signed sum becomes
\[
\sum_{j=1}^q\left(\sum_{i\in C_j}\xi_i\right)u_j.
\]

For each even class, target coefficient zero. For each odd class, target coefficient a sign \(\eta_j\in\{-1,1\}\). The number \(r\) of odd classes satisfies \(r\equiv n\pmod2\), hence \(r\not\equiv d\pmod2\). There is a choice of the \(r\) signs with
\[
\left\|\sum_{j:\,m_j\ {\rm odd}}\eta_j u_j\right\|_2^2\leq d-1.
\]
If \(r<d\), independent uniform signs have expected squared norm \(r\), so some choice has squared norm at most \(r\leq d-1\). If \(r\geq d\), Zhao–Li, *A sharp parity bound for signed sums of Euclidean unit vectors*, Theorem 1.1 (arXiv:2611.40315), applies because \(r\not\equiv d\pmod2\). The empty residual sum handles \(r=0\).

Fix one such residual sign vector. In an even class of size \(m_j\), exactly \({m_j\choose m_j/2}\) sign sequences have sum zero. In an odd class, exactly \({m_j\choose (m_j+1)/2}\) sign sequences have sum \(+1\), and exactly \({m_j\choose (m_j-1)/2}\) have sum \(-1\); these equal \({m_j\choose\lfloor m_j/2\rfloor}\). The class coordinates are disjoint, so their multiplicities multiply. If \(r>0\), the globally negated residual sign vector is distinct and gives a second disjoint family of the same size. This proves the exact product count with factor \(c_r\).

The central binomial coefficient is the largest of the \(m_j+1\) binomial coefficients summing to \(2^{m_j}\), so its normalized value is at least \(1/(m_j+1)\). This gives the \(q\)-dependent product and, by AM–GM, the bound \(c_r(1+n/q)^{-q}\).

For the singleton refinement, the normalized central coefficient is exactly \(1/2\) when \(m=1\), and for every \(m\geq2\) it is at least \(2^{-m/2}\). To see the latter, if \(m=2k\), then
\[
{2k\choose k}=\prod_{i=1}^k\frac{k+i}{i}\geq2^k.
\]
If \(m=2k+1\geq3\), then
\[
{2k+1\choose k}={2k\choose k}\frac{2k+1}{k+1}
\geq2^k\cdot\frac32\geq2^{k+1/2}.
\]
Multiplying the \(s\) singleton factors \(2^{-1}\) and the remaining factors \(2^{-m_j/2}\) gives \(P(V)\geq c_r2^{-s-(n-s)/2}=c_r2^{-(n+s)/2}\). Finally, if \(q=o(n)\), then
\[
\frac qn\log_2\left(1+\frac nq\right)\longrightarrow0,
\]
which yields the subexponential conclusion. \(\square\)

## Scope and limitation

This theorem is a structural lower bound, not a resolution for arbitrary configurations. When there are linearly many singleton projective directions, the displayed estimates can still be exponentially small and do not settle whether \(\alpha_d=1/2\) for unrestricted full-dimensional configurations. The reduction is stronger than the earlier pair-only count: it uses every central-binomial realization of each class sum and the antipodal residual family when \(r>0\).

The proof uses Zhao–Li only when r is at least d; below dimension d, the elementary second-moment argument suffices. Prior-art comparison: Zhao–Li §1.1 explicitly compresses disjoint even groups and notes that either sign of a group sum lifts to an original signing. The present contribution specializes that lifting idea to exact projective-direction classes and counts the full central-binomial fibers, yielding probability bounds not stated in their paper. This is a direct corollary of their parity theorem, not a new improvement of that theorem; novelty against the wider reverse Littlewood–Offord literature remains subject to independent review. The Lean companion checks scalar antipodal cancellation and pair-choice enumeration, but does not formalize central-binomial counting or Zhao–Li's theorem. No claim is made that the full original problem is solved.
