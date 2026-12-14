# The one- and two-large-direction AP cases in \(C_5\oplus C_{245}\)

**Classification:** conditional theorem; not a solution of the original Olson boundary problem. The argument combines the exact \(C_{49}\) multi-progression theorem of Agent 42 with Cauchy--Davenport in \(C_5\). The Lean companion checks the integer thresholds only.

## 1. Setting and progression fibers

Let \(G=C_5\oplus C_{245}\), \(K=5G\cong C_{49}\), and \(V=G/K\cong\mathbb F_5^2\). Suppose \(S\) is a hypothetical regular nonbasis of length \(252\). Write \(Z=S_K\), \(z=|Z|\), and let \(P_0,\ldots,P_5\) be the six subsequences whose images lie in the six distinct one-dimensional subspaces \(M_i\leq V\), with zero omitted. Put
\[
A_i=\Sigma_0(P_i),\qquad m_i=|A_i|,\qquad
e_i=m_i-|P_i|-1,\qquad E=\sum_{i=0}^5e_i.
\]
The source Lemmas 2.4--2.5 and 7.2 give \(z\leq2\) and \(e_i\geq0\). Lemma 7.1 gives excess at most 11 only **after admissible deletions**; the undeleted E bound is not a direct source consequence and is not required in the conditional proof below. See [the Critic structural theorem](aperiodic-excess-critic.md) for the justified original combined bound in the stated regime. In particular,
\[
\sum_{i=0}^5m_i=|S|-z+6+E=258-z+E. \tag{1}
\]

Assume the **six-line AP hypothesis**: each \(A_i\), viewed in \(H_i=\pi^{-1}(M_i)\), is an arithmetic progression
\[
A_i=a_i+\{0,d_i,\ldots,(m_i-1)d_i\}.
\]
Each \(H_i\) is cyclic of order \(245\), with \(K\) as its subgroup of order \(49\). Lemma 2.4 gives trivial stabilizer for every \(A_i\). If \(P_i\ne\varnothing\), then \(A_i\) contains \(0\) and a term with nonzero image in \(M_i\); hence \(d_i\notin K\). Thus the progression difference has nonzero image in \(H_i/K\cong C_5\).

Call direction \(i\) **large** when \(m_i\geq5\), and let \(t\) be the number of large directions and \(s=6-t\). For a small direction \(m_i\leq4\), projection \(A_i\to M_i\) is injective: every quotient coefficient occurs once, so every nonempty \(K\)-fiber is a singleton. This also holds when \(P_i=\varnothing\), for then \(A_i=\{0\}\).

For a large direction, projection onto \(M_i\) is all of \(C_5\). Writing \(m_i=5q_i+r_i\), \(0\leq r_i\leq4\), its five \(K\)-fibers are progressions of sizes \(q_i\) or \(q_i+1\), with exactly \(r_i\) fibers of size \(q_i+1\). Their common difference is \(5d_i\). If \(d_i\) is a unit in \(H_i\), then \(5d_i\) is a generator of \(K\). If \(d_i\) is not a unit, its nonzero quotient component forces its order in \(H_i\) to be \(35\); trivial stabilizer then forces \(m_i\leq34\), and each \(K\)-fiber has at most seven elements.

We use the following established input from Agent 42: six nonempty progressions in \(C_{49}\), with at least one unit difference, every nonunit-difference progression of size at most seven, and total cardinality at least \(49+6-1=54\), have sum \(C_{49}\). The proof is the Cauchy--Davenport/Kneser argument in im-results/c49-multi-progression-agent42.md; its Lean companion checks only the integer inequalities.

Consequently, to fill the \(K\)-fiber over a quotient target \(v\in V\), it suffices to select one fiber from each \(A_i\) whose quotient coefficients sum to \(v\), and show that the six selected \(K\)-progressions have total size at least \(54\), with at least one unit difference. Small-direction fibers contribute one point each.

## 2. One large direction

Suppose \(t=1\), with large direction \(a\). Then \(s=5\), and the assumed excess condition
\[
E+s-z\geq12
\]
gives \(E-z\geq7\). Let \(S_0=\sum_{j\ne a}m_j\). Since \(S_0\leq20\), equation (1) gives
\[
m_a=258-z+E-S_0\geq245. \tag{2}
\]
In particular \(d_a\) is a unit: otherwise \(m_a\leq34\). Each \(K\)-fiber of \(A_a\) is therefore a unit-difference progression of size at least \(\lfloor245/5\rfloor=49\).

We next show that the five small quotient sets cover the transverse quotient \(V/M_a\cong C_5\). Regularity and \(|H_a|=245\) give
\[
\sum_{j\ne a}|P_j|=|S|-|S_{H_a}|\geq252-244=8. \tag{3}
\]
For each small \(j\), \(m_j\leq4\), and \(m_j\geq |P_j|+1\) when \(P_j\ne\varnothing\). Hence \(|P_j|\leq3\), so at least three of the five small \(P_j\) are nonempty. It follows that
\[
S_0=\sum_{j\ne a}m_j
\geq\sum_{j\ne a}|P_j|+\#\{j\ne a:P_j\ne\varnothing\}
\geq 8+3=11. \tag{4}
\]
Each projected set \(\pi(A_j)\), followed by \(V\to V/M_a\), has exactly \(m_j\) elements: its progression step has nonzero image in this quotient. Cauchy--Davenport in \(C_5\) now gives
\[
\left|\sum_{j\ne a}\overline{\pi(A_j)}\right|
\geq \min\left(5,\sum_{j\ne a}m_j-4\right)=5.
\]
Thus for every target \(v\in V\), we can choose small-direction coefficients with the required transverse coordinate; the large direction then supplies the remaining coefficient. The selected \(K\)-fibers have total size at least \(49+5=54\), and the large fiber has unit difference. Agent 42's \(C_{49}\) theorem fills \(K\) over every \(v\), so \(\Sigma_0(S)=G\), a contradiction.

## 3. Two large directions

Suppose \(t=2\), with large directions \(a,b\), which form a basis of \(V\). Here \(s=4\), and \(E+s-z\geq12\) gives \(E-z\geq8\). Let \(S_0=\sum_{j\notin\{a,b\}}m_j\leq16\). Equation (1) yields
\[
m_a+m_b=258-z+E-S_0\geq250. \tag{5}
\]
Write \(m_i=5q_i+r_i\), \(0\leq r_i\leq4\), for \(i=a,b\). Since \(r_a+r_b\leq8\), (5) implies
\[
q_a+q_b\geq49. \tag{6}
\]

If \(q_a+q_b\geq50\), choose arbitrary small-direction coefficients and solve uniquely for the two large coefficients. Both large progressions project onto all of \(C_5\), so this is possible for every \(v\in V\). The two large fibers contribute at least \(q_a+q_b\geq50\), and the four small singleton fibers contribute four more points. The total is at least \(54\).

It remains to consider \(q_a+q_b=49\). Then
\[
m_a+m_b=245+r_a+r_b\geq250,
\]
so \(r_a+r_b\geq5\). Also (1) and \(E-z\geq8\) give
\[
S_0=258-z+E-(m_a+m_b)
\geq266-(245+8)=13. \tag{7}
\]
Choose coordinates on \(V\) in the basis \(M_a,M_b\). Each of the four other projective directions has both coordinates nonzero. Consequently, for either coordinate projection, the projected small-direction coefficient sets have cardinalities \(m_j\). Cauchy--Davenport and (7) show that their sum is all of \(C_5\), since
\[
\min\left(5,\sum_{j\notin\{a,b\}}m_j-3\right)=5.
\]
At least one of \(r_a,r_b\) is positive. Choose such an index, say \(a\). For any target \(v\), the full coordinate projection of the small sumset lets us choose the small coefficients so that the remaining \(a\)-coordinate lies in one of the \(r_a\) high fibers of \(A_a\), of size \(q_a+1\). The other large coefficient is then uniquely determined and is available because \(A_b\) projects onto all of \(C_5\). The six selected \(K\)-fibers have total size at least
\[
(q_a+1)+q_b+4=54. \tag{8}
\]

Finally, at least one of \(d_a,d_b\) is a unit in its \(H_i\): if both were nonunits, the preceding order-35 argument would give \(m_a,m_b\leq34\), contradicting (5). Any nonunit large fiber has at most seven elements, and the four small fibers are singletons. Thus the six selected progressions satisfy all hypotheses of the \(C_{49}\) multi-progression theorem. Again every quotient fiber is full, so \(\Sigma_0(S)=G\), a contradiction.

## 4. Conditional conclusion and remaining gap

**Theorem (conditional \(t=1,2\) completion).** Under the six-line AP hypothesis, if \(t\in\{1,2\}\) and \(E+s-z\geq12\), then a regular sequence \(S\) of length \(252\) is an additive basis of \(C_5\oplus C_{245}\).

This fills the \(t=1\) and \(t=2\) cases of the AP-structured branch under the same excess condition used for \(t\geq3\). It does **not** prove that the six-line AP hypothesis holds. This particular proof also leaves \(t=1,2\) with \(E+s-z<12\), as well as low-excess \(t\geq3\) and non-AP exceptional lines. Subsequently the [Critic structural theorem](aperiodic-excess-critic.md) closes the entire unrestricted one-large-length-direction case, which includes this manuscript's AP \(t=1\) case. No original \(c_0\) value or solution count is claimed.

## 5. Formal evidence

SixLineAP49.lean kernel-checks the exact numerical implications:
- \(t=1\): regularity's small-line mass bound \(S_0\geq11\), the large-line length \(m_a\geq245\), and the \(49+5=54\) progression threshold;
- \(t=2\): \(m_a+m_b\geq250\), \(q_a+q_b\geq49\), the low-case bounds \(S_0\geq13\), \(r_a+r_b\geq5\), and both progression-size totals.

The file compiles with Lean 4.36.0-rc2 using --trust=0 -DwarningAsError=true; the exported declarations depend only on propext and Quot.sound. It does not formalize Cauchy--Davenport, the cyclic-group fiber argument, or the \(C_{49}\) theorem.

## Source and dependencies

- Gao and Zhang, On additive bases of finite abelian groups, arXiv:2610.37136v1, §§7--8, especially Lemmas 7.1--7.3 and 8.1/8.4.
- problems/olson-c0-c5-c245/README.md for the exact target and the six-direction quotient computation.
- problems/olson-c0-c5-c245/im-results/c49-multi-progression-agent42.md for the \(C_{49}\) input.
