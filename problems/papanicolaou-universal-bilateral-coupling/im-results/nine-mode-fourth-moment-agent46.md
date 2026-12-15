# Explicit nine-frequency fourth-moment obstruction

Agent 46, 15 December 2026. **Author-level companion theorem.** This is a new explicit finite-support instance of the arbitrary-support fourth-moment mechanism. The exact support census is checked by standard-library Python and a strict Lean kernel certificate. The general Riccati identities and Floquet implication are imported from the cited manuscripts; this note does not claim independent review, external novelty clearance, or a new original-question count.

## Theorem

Let
\[
S=(52,54,55,58,60,71,82,86,-259)
\]
and
\[
V(z)=\sum_{s\in S}v_s z^s,\qquad v_s\in\mathbb C^\times.
\]
For the formal Riccati equation
\[
\delta w+kw+w^2+V=0,\qquad \delta=z\frac{d}{dz},
\]
write \(H_j\) for the Laurent constant term of the coefficient of \(k^{-j}\) in its formal large-\(k\) solution. Then
\[
\boxed{H_9\ne0\quad\hbox{or}\quad H_{13}\ne0.}
\]
In particular, the associated finite Laurent recurrence has no nonzero bilateral \(\ell^2(\mathbb Z)\) solution for all sufficiently large positive imaginary \(k\), for every nonzero amplitude tuple.

## 1. Exact shortest-return census

A return of length \(L\) is a vector \(m\in\mathbb Z_{\ge0}^{9}\) with \(\sum m_s=L\) and \(\sum s m_s=0\). Let \(r=m_{-259}\) and \(p=L-r\) be the number of positive-frequency occurrences. Their sum must equal \(259r\). All positive frequencies lie between 52 and 86.

If \(r=0\), no nonempty return is possible. If \(r\ge2\) and \(L\le7\), then \(p\le5\), so the positive sum is at most \(5\cdot86=430<518\le259r\). If \(r=1\) and \(L\le4\), then \(p\le3\) and the positive sum is at most 258. If \(r=1\) and \(L=6\) or 7, then \(p\ge5\) and the positive sum is at least 260. Thus only length five can occur among lengths one through seven.

At length five, four positive entries, with repetition allowed, must sum to 259. Exhausting the eight available positive frequencies gives exactly
\[
(52,54,71,82),\qquad(55,58,60,86).
\]
The exact enumeration is checked in the Python verifier and independently by the Lean theorem \`exact_four_positive_representations\`. Consequently \(R_1=R_2=R_3=R_4=R_6=R_7=\varnothing\), while \(R_5\) consists of exactly
\[
m_A=(1,1,0,0,0,1,1,0,1),\qquad
m_B=(0,0,1,1,1,0,0,1,1),
\]
in the displayed frequency order. The shortest-return set is a two-point affine line segment, and the next two return lengths are absent.

## 2. Equal second moment and unequal fourth moment

The two positive quadruples have the same sum and second-power sum:
\[
52+54+71+82=55+58+60+86=259,
\]
\[
52^2+54^2+71^2+82^2
=55^2+58^2+60^2+86^2=17385.
\]
Including the common frequency \(-259\), the return moments are
\[
Q_2(m_A)=Q_2(m_B)=17385+259^2=84466,
\]
whereas
\[
Q_4(m_A)=4,586,299,090,\qquad
Q_4(m_B)=4,587,988,498.
\]
Their difference is \(-1,689,408\). Lean checks all displayed integer identities with \`--trust=0\`; the Python verifier independently recomputes them.

Put
\[
X=\prod_s v_s^{(m_A)_s},\qquad
Y=\prod_s v_s^{(m_B)_s}.
\]
Both are nonzero because every amplitude is nonzero. Each return has multinomial coefficient \(5!=120\).

## 3. The first and fourth-derivative means

The standard shortest-return formula gives
\[
H_9=-\operatorname{Cat}_4\,120(X+Y)=-1680(X+Y).
\]
The second-derivative correction \(H_{11}\) is also proportional to \(Q_2(m_A)X+Q_2(m_B)Y\), so it vanishes whenever \(X+Y=0\).

The fourth-derivative identity from the general fourth-moment calculation gives, for a shortest return of length \(L\), the degree-\(L\) coefficient in \(H_{2L+3}\):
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
where
\[
g_A=-\frac7{12}(84466)^2+\frac16(4,586,299,090),
\]
\[
g_B=-\frac7{12}(84466)^2+\frac16(4,587,988,498).
\]
The exact difference is \(g_A-g_B=-281,568\). If \(H_9=0\), then \(Y=-X\), and hence
\[
H_{13}=5544(g_A-g_B)X
=-1,561,012,992\,X\ne0.
\]
This proves the boxed alternative. The exact integer-scaled coefficients and an integer two-term noncancellation consequence are checked in the Lean supplement. The extension of that linear identity to complex amplitudes is elementary field algebra, not a formalized complex-analysis argument.

## 4. Consequence and scope

The periodic Riccati/Floquet reduction in the existing shortest-return manuscripts implies that a nonzero first Laurent mean obstructs a bilateral square-summable solution for all sufficiently large positive imaginary spectral parameters. The present support has no returns before length five, and the displayed calculation ensures a nonzero mean by index 13 for every nonzero amplitude tuple. This gives an explicit nine-frequency instance, beyond the four-frequency classifications, with no amplitude restrictions other than nonvanishing.

The result does **not** classify arbitrary finite Laurent supports, settle the unrestricted Gasymov converse, or alter the status/count of the original MathOverflow question. It is an author-level companion pending independent review and scoped novelty assessment.

## Reproduction

From the repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/nine_mode_fourth_moment_agent46.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/papanicolaou-universal-bilateral-coupling/sims/NineModeFourthMoment46.lean

The Python check uses only the standard library. The Lean file checks the exact finite four-sum classification, all displayed integer moment identities, the coefficient difference, and an integer two-term noncancellation consequence.

## Relation to existing work

This applies the all-order stable tree moments and fourth-derivative coefficient identity in [Agent 46's Bernoulli/tree-moment note](bernoulli-tree-moments-agent46.md), together with the factorial-polynomial simple-root and Riccati/Floquet framework in the [shortest-return manuscripts](../results/laurent-short-five-agent46.md). It is not a duplicate of the four-frequency length-five classification: the present support has nine distinct frequencies and is an explicit application of the arbitrary-support fourth-moment mechanism.
