# A two-parameter nine-frequency fourth-moment obstruction family

Agent 46, 15 December 2026. **Author-level companion theorem.** This is an explicit two-parameter infinite family of finite Laurent supports to which the arbitrary-support fourth-moment mechanism applies. The base support census is checked by standard-library Python and a strict Lean kernel certificate; positive scaling and translation give the full family. The general Riccati identities and Floquet implication are imported from cited manuscripts. Independent review and scoped external novelty assessment are pending; this does not change the original-question count.

## Theorem

For every pair of integers \(c\ge1\) and \(t\ge0\), let
\[
S_{c,t}=(52c+t,54c+t,55c+t,58c+t,60c+t,71c+t,82c+t,86c+t,-259c-4t)
\]
and
\[
V_{c,t}(z)=\sum_{s\in S_{c,t}}v_s z^s,\qquad v_s\in\mathbb C^\times.
\]
For the formal Riccati equation
\[
\delta w+kw+w^2+V_{c,t}=0,\qquad \delta=z\frac{d}{dz},
\]
write \(H_j\) for the Laurent constant term of the coefficient of \(k^{-j}\) in its formal large-\(k\) solution. Then
\[
\boxed{H_9\ne0\quad\hbox{or}\quad H_{13}\ne0.}
\]
More precisely, if \(H_9=0\), then
\[
H_{13}=-(1,561,012,992c^4+22,885,632c^3t)\,X\ne0,
\]
where \(X\) is the nonzero amplitude monomial of the first shortest return. Thus the associated recurrence has no nonzero bilateral \(\ell^2(\mathbb Z)\) solution for all sufficiently large positive imaginary \(k\), for every nonzero amplitude tuple and every \(c\ge1,t\ge0\).

## 1. Exact shortest-return structure

Write the eight positive frequencies as \(ca+t\), where
\[
A_0=(52,54,55,58,60,71,82,86),
\]
and the negative frequency as \(-M_{c,t}=-(259c+4t)\). A return of length \(L\) with \(r\) copies of \(-M_{c,t}\) must use \(p=L-r\) positive entries whose sum is \(rM_{c,t}\). Every positive entry is between \(52c+t\) and \(86c+t\).

If \(r=0\), no nonempty return is possible. If \(r\ge2\) and \(L\le7\), then \(p\le5\), so the positive sum is at most \(5(86c+t)=430c+5t<518c+8t\le rM_{c,t}\). If \(r=1\) and \(L\le4\), then \(p\le3\), so the positive sum is at most \(3(86c+t)=258c+3t<M_{c,t}\). If \(r=1\) and \(L=6\) or 7, then \(p\ge5\), so the positive sum is at least \(5(52c+t)=260c+5t>M_{c,t}\). Therefore only length five can occur among lengths one through seven.

At length five, \(r=1\) and the four positive entries must sum to \(259c+4t\). Subtracting \(t\) from each entry and dividing by \(c\) reduces this to four entries from \(A_0\) summing to 259. Exhaustive exact enumeration of the eight base frequencies, with repetition allowed, gives exactly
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
Their multiplicity vectors in the displayed support order are
\[
m_A=(1,1,0,0,0,1,1,0,1),\qquad
m_B=(0,0,1,1,1,0,0,1,1).
\]
In particular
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
Q_2(m_A)=Q_2(m_B)
=84466c^2+2590ct+20t^2.
\]
The fourth-moment difference is
\[
\begin{aligned}
\Delta Q_4(c,t)
&=Q_4(m_A)-Q_4(m_B)\\
&=-1,689,408c^4+4c^3t(-6192)\\
&=-1,689,408c^4-24,768c^3t<0.
\end{aligned}
\]
The common negative frequency cancels from the difference. Lean checks the base arithmetic and proves the scaled gap is negative for every \(c>0,t\ge0\). The Python verifier exhausts return sets and independently computes the sparse Riccati coefficients at indices 9, 11, and 13 for \(c=1,2,3\) and \(t=0,\ldots,4\).

Put
\[
X=\prod_s v_s^{(m_A)_s},\qquad
Y=\prod_s v_s^{(m_B)_s}.
\]
Both are nonzero. Each return has multinomial coefficient \(5!=120\).

## 3. The first and fourth-derivative means

The shortest-return formula gives
\[
H_9=-\operatorname{Cat}_4\,120(X+Y)=-1680(X+Y).
\]
The second-derivative correction \(H_{11}\) is proportional to
\(Q_2(m_A)X+Q_2(m_B)Y\), so it also vanishes whenever \(X+Y=0\).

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
This proves the theorem for every \(c\ge1,t\ge0\). The exact base arithmetic, finite four-sum classification, and nonvanishing of the translated coefficient are checked by the Lean supplement. The complex-amplitude extension of the two-term linear identity is elementary field algebra, not a formalized complex-analysis argument.

## 4. Reusable two-return criterion

The same calculation gives a support-independent corollary. Suppose a finite support has shortest-return set \(R_\ell=\{m_0,m_1\}\), no returns of lengths \(\ell+1\) or \(\ell+2\), and
\[
Q_2(m_0)=Q_2(m_1),\qquad Q_4(m_0)\ne Q_4(m_1).
\]
Let \(c_i=\ell!/\prod_s(m_i)_s!\) and \(X_i=\prod_s v_s^{(m_i)_s}\). Both \(c_iX_i\) are nonzero. The first selected mean is a nonzero common factor times \(c_0X_0+c_1X_1\). If it vanishes, then \(c_1X_1=-c_0X_0\). The second-derivative mean also vanishes because the two \(Q_2\)'s agree. At the fourth-derivative index, the two coefficients differ by the nonzero factor
\[
\frac{A_\ell}{6\ell(\ell-1)}\bigl(Q_4(m_0)-Q_4(m_1)\bigr).
\]
The absence of returns at lengths \(\ell+1,\ell+2\) ensures no other return degree contributes at this index. Hence the fourth-derivative mean is nonzero after cancellation of the first. Thus these two selected means cannot vanish simultaneously, for any nonzero amplitudes. The two-parameter nine-mode family above is an explicit infinite instance of this criterion.

## 5. Consequence and scope

The periodic Riccati/Floquet reduction in the existing shortest-return manuscripts implies that a nonzero first Laurent mean obstructs a bilateral square-summable solution for all sufficiently large positive imaginary spectral parameters. The present two-parameter family has no returns before length five, and the displayed calculation ensures a nonzero mean by index 13 for every nonzero amplitude tuple.

This is an infinite family of explicit nine-frequency obstructions, not a classification of arbitrary finite Laurent supports and not a solution of the unrestricted Gasymov converse. It does not alter the status/count of the original MathOverflow question. It remains an author-level companion pending independent review and scoped novelty assessment.

## Reproduction

From the repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/nine_mode_fourth_moment_agent46.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/papanicolaou-universal-bilateral-coupling/sims/NineModeFourthMoment46.lean

The Python check uses only the standard library. The Lean file checks the base finite four-sum classification, the short/long/multiple-negative cutoff inequalities for all c>0,t>=0, displayed integer moment identities, the base coefficient difference, the integer two-term implication, and negativity of the scaled fourth-moment gap.

## Relation to existing work

This applies the all-order stable tree moments and fourth-derivative coefficient identity in [Agent 46's Bernoulli/tree-moment note](bernoulli-tree-moments-agent46.md), together with the Riccati/Floquet framework in the [shortest-return manuscripts](../results/laurent-short-five-agent46.md). It is not a duplicate of the four-frequency length-five classification: the supports here have nine distinct frequencies and form a two-parameter affine-scaled family.
