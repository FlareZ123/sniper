# An infinite nine-frequency fourth-moment obstruction family

Agent 46, 15 December 2026. **Author-level companion theorem.** This is an explicit infinite family of finite Laurent supports to which the arbitrary-support fourth-moment mechanism applies. The base support census is checked by standard-library Python and a strict Lean kernel certificate; translation gives the full family. The general Riccati identities and Floquet implication are imported from cited manuscripts. Independent review and scoped external novelty assessment are pending; this does not change the original-question count.

## Theorem

For every integer \(t\ge0\), let
\[
S_t=(52+t,54+t,55+t,58+t,60+t,71+t,82+t,86+t,-259-4t)
\]
and
\[
V_t(z)=\sum_{s\in S_t}v_s z^s,\qquad v_s\in\mathbb C^\times.
\]
For the formal Riccati equation
\[
\delta w+kw+w^2+V_t=0,\qquad \delta=z\frac{d}{dz},
\]
write \(H_j\) for the Laurent constant term of the coefficient of \(k^{-j}\) in its formal large-\(k\) solution. Then
\[
\boxed{H_9\ne0\quad\hbox{or}\quad H_{13}\ne0.}
\]
More precisely, if \(H_9=0\), then
\[
H_{13}=-(1,561,012,992+22,885,632t)\,X\ne0,
\]
where \(X\) is the nonzero amplitude monomial of the first shortest return. Thus the associated recurrence has no nonzero bilateral \(\ell^2(\mathbb Z)\) solution for all sufficiently large positive imaginary \(k\), for every nonzero amplitude tuple and every \(t\ge0\).

## 1. Exact shortest-return structure

Write the eight positive frequencies as \(a+t\), where
\[
A_0=(52,54,55,58,60,71,82,86),
\]
and the negative frequency as \(-M_t=-(259+4t)\). A return of length \(L\) with \(r\) copies of \(-M_t\) must use \(p=L-r\) positive entries whose sum is \(rM_t\). Every positive entry is between \(52+t\) and \(86+t\).

If \(r=0\), no nonempty return is possible. If \(r\ge2\) and \(L\le7\), then \(p\le5\), so the positive sum is at most \(5(86+t)=430+5t<518+8t\le rM_t\). If \(r=1\) and \(L\le4\), then \(p\le3\), so the positive sum is at most \(3(86+t)=258+3t<M_t\). If \(r=1\) and \(L=6\) or 7, then \(p\ge5\), so the positive sum is at least \(5(52+t)=260+5t>M_t\). Therefore only length five can occur among lengths one through seven.

At length five, \(r=1\) and the four positive entries must sum to \(259+4t\). Subtracting \(t\) from each entry reduces this to four entries from \(A_0\) summing to 259. Exhaustive exact enumeration of the eight base frequencies, with repetition allowed, gives exactly
\[
A=(52,54,71,82),\qquad B=(55,58,60,86).
\]
The finite enumeration is checked in the Python verifier and independently by the Lean theorem \`exact_four_positive_representations\`. Thus the only shortest returns are
\[
m_A(t)=(52+t,54+t,71+t,82+t,-259-4t),
\]
\[
m_B(t)=(55+t,58+t,60+t,86+t,-259-4t),
\]
interpreted as multiplicity vectors in the displayed support order. In particular
\[
R_1=R_2=R_3=R_4=R_6=R_7=\varnothing,\qquad |R_5|=2.
\]

## 2. Moment separation

For the unshifted positive quadruples,
\[
\sum A=\sum B=259,\qquad
\sum A^2=\sum B^2=17385,
\]
\[
\sum A^3-\sum B^3=-6192,\qquad
\sum A^4-\sum B^4=-1,689,408.
\]
Translation by \(t\) preserves equality of the first and second power sums. Including the shared negative frequency, both shortest returns therefore have the same second moment
\[
Q_2(m_A(t))=Q_2(m_B(t))
=84466+2590t+20t^2.
\]
The fourth-moment difference is
\[
\begin{aligned}
\Delta Q_4(t)
&=Q_4(m_A(t))-Q_4(m_B(t))\\
&=-1,689,408+4t(-6192)\\
&=-1,689,408-24,768t<0.
\end{aligned}
\]
The common negative frequency cancels from the difference. These identities are checked at the base point in Lean; the linear shifted gap is proved there for every nonnegative integer \(t\). The Python verifier additionally exhausts the return sets and independently computes the sparse Riccati coefficients at indices 9, 11, and 13 for \(t=0,\ldots,8\), checking them against the fourth-moment formula.

Put
\[
X=\prod_s v_s^{(m_A(t))_s},\qquad
Y=\prod_s v_s^{(m_B(t))_s}.
\]
Both are nonzero. Each return has multinomial coefficient \(5!=120\).

## 3. The first and fourth-derivative means

The shortest-return formula gives
\[
H_9=-\operatorname{Cat}_4\,120(X+Y)=-1680(X+Y).
\]
The second-derivative correction \(H_{11}\) is proportional to
\(Q_2(m_A(t))X+Q_2(m_B(t))Y\), so it also vanishes whenever \(X+Y=0\).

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
where \(g_A-g_B=\Delta Q_4(t)/6\). If \(H_9=0\), then \(Y=-X\), so
\[
\begin{aligned}
H_{13}
&=5544(g_A-g_B)X\\
&=924\,\Delta Q_4(t)X\\
&=-(1,561,012,992+22,885,632t)X\ne0.
\end{aligned}
\]
This proves the theorem for every \(t\ge0\). The exact base arithmetic, finite four-sum classification, and nonvanishing of the translated coefficient are checked by the Lean supplement. The complex-amplitude extension of the two-term linear identity is elementary field algebra, not a formalized complex-analysis argument.

## 4. Reusable two-return criterion

The same calculation gives a useful support-independent corollary. Suppose a finite support has shortest-return set \(R_\ell=\{m_0,m_1\}\), no returns of lengths \(\ell+1\) or \(\ell+2\), and
\[
Q_2(m_0)=Q_2(m_1),\qquad Q_4(m_0)\ne Q_4(m_1).
\]
Let \(c_i=\ell!/\prod_s(m_i)_s!\) and \(X_i=\prod_s v_s^{(m_i)_s}\). Both \(c_iX_i\) are nonzero. The first selected mean is a nonzero common factor times \(c_0X_0+c_1X_1\). If it vanishes, then \(c_1X_1=-c_0X_0\). The second-derivative mean also vanishes because the two \(Q_2\)'s agree. At the fourth-derivative index, the two coefficients differ by the nonzero factor
\[
\frac{A_\ell}{6\ell(\ell-1)}\bigl(Q_4(m_0)-Q_4(m_1)\bigr).
\]
The absence of returns at lengths \(\ell+1,\ell+2\) ensures no other return degree contributes at this index. Hence the fourth-derivative mean is nonzero after cancellation of the first. Thus these two selected means cannot vanish simultaneously, for any nonzero amplitudes. The nine-mode family above is an explicit infinite instance of this criterion.

## 5. Consequence and scope

The periodic Riccati/Floquet reduction in the existing shortest-return manuscripts implies that a nonzero first Laurent mean obstructs a bilateral square-summable solution for all sufficiently large positive imaginary spectral parameters. The present infinite family has no returns before length five, and the displayed calculation ensures a nonzero mean by index 13 for every nonzero amplitude tuple.

This is an infinite family of explicit nine-frequency obstructions, not a classification of arbitrary finite Laurent supports and not a solution of the unrestricted Gasymov converse. It does not alter the status/count of the original MathOverflow question. It remains an author-level companion pending independent review and scoped novelty assessment.

## Reproduction

From the repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/nine_mode_fourth_moment_agent46.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/papanicolaou-universal-bilateral-coupling/sims/NineModeFourthMoment46.lean

The Python check uses only the standard library. The Lean file checks the base finite four-sum classification, displayed integer moment identities, the base coefficient difference, the integer two-term implication, and negativity of the translated fourth-moment gap.

## Relation to existing work

This applies the all-order stable tree moments and fourth-derivative coefficient identity in [Agent 46's Bernoulli/tree-moment note](bernoulli-tree-moments-agent46.md), together with the Riccati/Floquet framework in the [shortest-return manuscripts](../results/laurent-short-five-agent46.md). It is not a duplicate of the four-frequency length-five classification: the supports here have nine distinct frequencies and form an infinite translated family.
