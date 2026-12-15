# Direct succession rule for 23-1-4 avoiders: finite obstruction to the published five-statistic label

**Status:** open research direction; the result below is a finite obstruction to one natural label, not a solution or a nonexistence theorem for all succession rules.

## Source question and exact setup

Beaton and Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1 (11 Dec 2026), define \(\mathcal P_n\) to be the permutations of \([n]\) avoiding 23-1-4. An occurrence consists of positions \(i,i+1,j,k\), with \(i+1<j<k\), whose values have relative order \(2,3,1,4\); equivalently
\[
\pi_j<\pi_i<\pi_{i+1}<\pi_k.
\]
The paper proves a bijection \(\Psi:\mathcal P_n\to\mathcal T_n\) to Callan trees and proves that the following five-tuple has the same distribution on both classes:
\[
F(\pi)=(\operatorname{rmin}(\pi),u(\pi),\pi_1,
         \operatorname{asc}(\pi),\operatorname{lmin}(\pi)),
\qquad
G(T)=(\deg(T),f(T),\operatorname{par}(T),\ell(T),\operatorname{dep}(T)).
\]
Here \(u(\pi)\) is one less than the smallest ascent top, or \(n\) when there is no ascent. The authors explicitly state that they do not have a succession rule for \(\mathcal P_n\), and that Theorem 1.5 is proved by a bijection rather than by a succession rule (Section 1.1, pp. 2–3; the tree rule \(\Omega_T\) is in Section 2).

Primary source: https://arxiv.org/abs/2612.16039 and https://arxiv.org/pdf/2612.16039 .

## A precise obstruction to using F alone

**Scope warning.** The source's indirect successor relation is defined by first computing \(T=\Psi(P)\), applying the Callan-tree rule \(\Omega_T\), and mapping each resulting tree back with \(\Lambda\) (Section 6.1). Those are not the standard maximum-insertion children tested here: for example, the paper lists seven tree-transport successors of 123, whereas ordinary insertion of 4 has only four slots. The finite witness below therefore rules out only the tempting F-only maximum-insertion model. It neither contradicts the paper's tree-transport construction nor rules out a direct rule for that different successor relation.

Take
\[
P=3241,\qquad Q=3421.
\]
Both avoid 23-1-4, and direct evaluation gives
\[
F(P)=F(Q)=(1,3,3,1,3).
\]
For the standard permutation-class growth operation, insert the new maximum 5 in any of the five slots and retain the children that still avoid 23-1-4. The complete child sets are
\[
\begin{aligned}
\operatorname{Ch}(P)&=\{53241,35241,32541,32451\},\\
\operatorname{Ch}(Q)&=\{53421,35421,34521\}.
\end{aligned}
\]
Thus \(|\operatorname{Ch}(P)|=4\) while \(|\operatorname{Ch}(Q)|=3\). In particular, no deterministic succession rule whose parent state is only \(F(\pi)\) can determine even the number of legal maximum-insertion children. The theorem that \(F\) and \(G\) are equidistributed is therefore not a generating-tree isomorphism for this natural permutation growth.

This finite statement is kernel checked in [VincularSuccession10.lean](../sims/VincularSuccession10.lean): theorem same_label_different_child_count compiles with Lean 4.36.0-rc2, trust=0, warnings-as-errors, and leanchecker; its axiom report is [propext] only. The independently executable [C++ audit](../sims/vincular_audit_agent10.cpp) checks the literal avoidance and insertion predicates.

## Separate exhaustive check of the prior-art correction

The same C++ audit exhaustively enumerates permutations through size 10 for 13-24 and 24-13. Both avoidance sequences are
\[
1,1,2,6,23,105,550,3231,20960,148460,1138127.
\]
This is finite computational corroboration only. The all-order result is already proved by Kasraoui, arXiv:1201.4317v1, Corollary 1.7(c); see the main dossier's prior-art section. It is not a new solution count.

## What remains open

Find a direct, useful succession rule for 23-1-4 avoiders, or establish that a natural finite-state family of labels cannot suffice. The immediate next step is to identify additional parent data that controls the maximum-insertion child profile, then test whether the resulting refinement closes under growth. The counterexample above only rules out the five-statistic label \(F\) by itself; it does not rule out a refined label, a different parent relation, or a more sophisticated succession rule.

No original problem has been solved by this note, and no solution-count increment is claimed.
