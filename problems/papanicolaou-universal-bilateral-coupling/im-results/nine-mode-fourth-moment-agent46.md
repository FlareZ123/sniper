# Arbitrarily large finite-support fourth-moment obstruction family

Agent 46, 15 December 2026. **Author-level companion theorem.** This is an explicit family with arbitrarily many distinct frequencies. The base support census is checked by standard-library Python and a strict Lean kernel certificate; extra spectator frequencies are excluded from the shortest returns by exact modular bounds. The general Riccati identities and Floquet implication are imported from cited manuscripts. Independent review and scoped external novelty assessment are pending; this does not change the original-question count.

## Theorem

For every integer \(q\ge0\), every integer \(c>4q\), and every integer \(t\ge0\), let
\[
S_{q,c,t}=
\{52c+t,54c+t,55c+t,58c+t,60c+t,71c+t,82c+t,86c+t\}
\cup\{86c+t+j:1\le j\le q\}
\cup\{-259c-4t\}.
\]
The braces denote the \(q\) additional positive frequencies; the total support size is \(9+q\). Let
\[
V_{q,c,t}(z)=\sum_{s\in S_{q,c,t}}v_s z^s,\qquad v_s\in\mathbb C^\times.
\]
For the formal Riccati equation
\[
\delta w+kw+w^2+V_{q,c,t}=0,\qquad \delta=z\frac{d}{dz},
\]
write \(H_j\) for the Laurent constant term of the coefficient of \(k^{-j}\) in its formal large-\(k\) solution. Then
\[
\boxed{H_9\ne0\quad\hbox{or}\quad H_{13}\ne0.}
\]
More precisely, if \(H_9=0\), then
\[
H_{13}=-(1,561,012,992c^4+22,885,632c^3t)\,X\ne0,
\]
where \(X\) is the nonzero amplitude monomial of one of the two shortest returns. Thus the associated recurrence has no nonzero bilateral \(\ell^2(\mathbb Z)\) solution for all sufficiently large positive imaginary \(k\), for every nonzero amplitude tuple. For any prescribed \(N\ge9\), take \(q=N-9\), \(c=4q+1\), and \(t=0\); this gives an explicit support of cardinality exactly \(N\).

## 1. Exact shortest-return structure

Write the eight base positive frequencies as \(ca+t\), with
\[
A_0=(52,54,55,58,60,71,82,86),
\]
the \(q\) additional positive frequencies as \(86c+t+j\) for \(1\le j\le q\), and the negative frequency as \(-M_{c,t}=-(259c+4t)\). All positive frequencies lie between \(52c+t\) and \(86c+t+q\).

A return of length \(L\) with \(r\) copies of \(-M_{c,t}\) must use \(p=L-r\) positive entries whose sum is \(rM_{c,t}\). If \(r=0\), no nonempty return is possible. If \(r\ge2\) and \(L\le7\), then \(p\le5\), so the positive sum is at most
\[
5(86c+t+q)=430c+5t+5q<518c+8t\le rM_{c,t},
\]
where \(c>4q\) gives the strict inequality. If \(r=1\) and \(L\le4\), then \(p\le3\), so the positive sum is at most
\[
3(86c+t+q)=258c+3t+3q<259c+4t=M_{c,t}.
\]
If \(r=1\) and \(L=6\) or 7, then \(p\ge5\), so the positive sum is at least
\[
5(52c+t)=260c+5t>M_{c,t}.
\]
Therefore only length five can occur among lengths one through seven.

At length five, \(r=1\) and four positive entries must sum to \(259c+4t\). Suppose \(k\) of those entries are additional frequencies, with offsets \(j_1,\ldots,j_k\in\{1,\ldots,q\}\). Their total offset \(J=j_1+\cdots+j_k\) satisfies \(0<J\le4q<c\). The sum equation has the form
\[
cN+4t+J=259c+4t
\]
for an integer \(N\), so it would force \(c\mid J\), impossible because \(0<J<c\). Thus no additional frequency can occur in a length-five return.

The four remaining entries are from the eight base frequencies \(ca+t\). Subtracting \(t\) and dividing by \(c\) reduces their sum equation to four entries from \(A_0\) summing to 259. Exhaustive exact enumeration, with repetition allowed, gives exactly
\[
A=(52,54,71,82),\qquad B=(55,58,60,86).
\]
The finite enumeration is checked in the Python verifier and independently by the Lean theorem \`exact_four_positive_representations\`. Thus the only shortest-return multisets are
\[
A_{c,t}=(52c+t,54c+t,71c+t,82c+t,-259c-4t),
\]
\[
B_{c,t}=(55c+t,58c+t,60c+t,86c+t,-259c-4t).
\]
All additional frequencies have multiplicity zero in these returns. In particular
\[
R_1=R_2=R_3=R_4=R_6=R_7=\varnothing,\qquad |R_5|=2.
\]

## 2. Moment separation

For the unscaled positive quadruples,
\[
\sum A=\sum B=259,\qquad
\sum A^2=\sum B^2=17385,
\]
\[
\sum A^3-\sum B^3=-6192,\qquad
\sum A^4-\sum B^4=-1,689,408.
\]
The affine transformation \(a\mapsto ca+t\) preserves equality of the first and second power sums. Including the shared negative frequency, both shortest returns therefore have the same second moment
\[
Q_2(A_{c,t})=Q_2(B_{c,t})
=84466c^2+2590ct+20t^2.
\]
The fourth-moment difference is
\[
\begin{aligned}
\Delta Q_4(c,t)
&=Q_4(A_{c,t})-Q_4(B_{c,t})\\
&=-1,689,408c^4+4c^3t(-6192)\\
&=-1,689,408c^4-24,768c^3t<0.
\end{aligned}
\]
The common negative frequency and all additional modes cancel from these differences. Lean checks the base arithmetic, the base four-sum classification, the cutoff inequalities, the modular exclusion of additional modes, and negativity of the scaled gap for every \(c>4q,t\ge0\). The Python verifier exhausts return sets and independently computes the sparse Riccati coefficients at indices 9, 11, and 13 for a parameter grid including supports with additional modes.

Put
\[
X=\prod_s v_s^{(m_A)_s},\qquad
Y=\prod_s v_s^{(m_B)_s},
\]
where \(m_A,m_B\) are the multiplicity vectors of the two displayed shortest-return multisets in the full support order. Both are nonzero. Each return has multinomial coefficient \(5!=120\).

## 3. The first and fourth-derivative means

The shortest-return formula gives
\[
H_9=-\operatorname{Cat}_4\,120(X+Y)=-1680(X+Y).
\]
The second-derivative correction \(H_{11}\) is proportional to
\(Q_2(A_{c,t})X+Q_2(B_{c,t})Y\), so it also vanishes whenever \(X+Y=0\).

The fourth-derivative identity gives, for a shortest return of length \(L\), the degree-\(L\) coefficient in \(H_{2L+3}\):
\[
\frac{A_Lc_m}{L(L-1)}
\left(-\frac7{12}Q_2(m)^2+\frac16Q_4(m)\right),
\qquad
A_L=\frac{4^{L-2}(7/2)_{L-2}}{(L-2)!}.
\]
At \(L=5\), \(A_5=924\) and \(c_m=120\). Since \(R_6=R_7=\varnothing\), no other return degree contributes to \(H_{13}\). Therefore
\[
H_{13}=5544(g_A X+g_B Y),
\]
where \(g_A-g_B=\Delta Q_4(c,t)/6\). If \(H_9=0\), then \(Y=-X\), so
\[
\begin{aligned}
H_{13}
&=5544(g_A-g_B)X\\
&=924\,\Delta Q_4(c,t)X\\
&=-(1,561,012,992c^4+22,885,632c^3t)X\ne0.
\end{aligned}
\]
This proves the theorem for every \(q\ge0,c>4q,t\ge0\). The complex-amplitude extension of the two-term linear identity is elementary field algebra, not a formalized complex-analysis argument.

## 4. Reusable two-return criterion

The same calculation gives a support-independent corollary. Suppose a finite support has shortest-return set \(R_\ell=\{m_0,m_1\}\), no returns of lengths \(\ell+1\) or \(\ell+2\), and
\[
Q_2(m_0)=Q_2(m_1),\qquad Q_4(m_0)\ne Q_4(m_1).
\]
Let \(\lambda_i=\ell!/\prod_s(m_i)_s!\) and \(X_i=\prod_s v_s^{(m_i)_s}\). Both \(\lambda_iX_i\) are nonzero. The first selected mean is a nonzero common factor times \(\lambda_0X_0+\lambda_1X_1\). If it vanishes, then \(\lambda_1X_1=-\lambda_0X_0\). The second-derivative mean also vanishes because the two \(Q_2\)'s agree. At the fourth-derivative index, the two coefficients differ by the nonzero factor
\[
\frac{A_\ell}{6\ell(\ell-1)}\bigl(Q_4(m_0)-Q_4(m_1)\bigr).
\]
The absence of returns at lengths \(\ell+1,\ell+2\) ensures no other return degree contributes at this index. Hence the fourth-derivative mean is nonzero after cancellation of the first. Thus these two selected means cannot vanish simultaneously, for any nonzero amplitudes. The arbitrarily large-support family above is an explicit infinite instance of this criterion.

## 5. Consequence and scope

The periodic Riccati/Floquet reduction in the existing shortest-return manuscripts implies that a nonzero first Laurent mean obstructs a bilateral square-summable solution for all sufficiently large positive imaginary spectral parameters. The present family has no returns before length five, and the displayed calculation ensures a nonzero mean by index 13 for every nonzero amplitude tuple, even after adjoining arbitrarily many distinct spectator frequencies.

This is not a classification of arbitrary finite Laurent supports and not a solution of the unrestricted Gasymov converse. It does not alter the status/count of the original MathOverflow question. It remains an author-level companion pending independent review and scoped novelty assessment.

## Reproduction

From the repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/nine_mode_fourth_moment_agent46.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/papanicolaou-universal-bilateral-coupling/sims/NineModeFourthMoment46.lean

The Python check uses only the standard library. The Lean file checks the base finite four-sum classification, the cutoff inequalities for all admissible q,c,t, the modular exclusion of any sum of at most four spectator offsets from being divisible by c, displayed integer moment identities, and negativity of the scaled fourth-moment gap.

## Relation to existing work

This applies the all-order stable tree moments and fourth-derivative coefficient identity in [Agent 46's Bernoulli/tree-moment note](bernoulli-tree-moments-agent46.md), together with the Riccati/Floquet framework in the [shortest-return manuscripts](../results/laurent-short-five-agent46.md). The two-return criterion is a specialization of the repository's existing general fourth-moment mechanism; the new contribution is an explicit family with arbitrarily large support cardinality.
