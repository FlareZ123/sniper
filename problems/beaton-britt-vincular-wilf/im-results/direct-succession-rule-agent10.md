**Authoritative proof:** [A direct maximum-insertion generating tree for 23-1-4-avoiding permutations](../../23-1-4-direct-succession-rule/results/maximum-insertion-active-sites.md). This `im-results` note preserves supporting derivations, experiments, and exploratory leads; the results manuscript is the current proof statement.

# Direct succession rule for 23-1-4 avoiders: finite obstruction to the published five-statistic label

**Status:** a direct maximum-insertion generating tree with descent-word labels is proved below; a compact or Callan-tree-compatible direct rule remains open.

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

## Direct maximum-insertion generating tree (proved)

For an avoider \(\pi\in\mathcal P_n\), define
\[
b(\pi)=\min\bigl(\{j\in[n]:\exists i,\ i+1<j,\ 
       \pi_j<\pi_i<\pi_{i+1}\}\cup\{n+1\}\bigr),
\]
and let \(D(\pi)=\{d\in[n-1]:\pi_d>\pi_{d+1}\}\) be its 1-based descent set. Thus \(b\) is the first position ending a 23-1 prepattern, or \(n+1\) if there is none.

**Proposition.** The legal slots for inserting the new maximum \(n+1\) are exactly \(s=0,1,\ldots,b(\pi)-1\), where \(s\) is the number of old entries placed to its left. For each legal slot \(s\), the child \(\pi^{(s)}\) has label
\[
\begin{aligned}
b(\pi^{(s)})&=\min\bigl(b(\pi)+1,\ 
   \begin{cases}s+2,&s\in D(\pi),\\n+2,&s\notin D(\pi),\end{cases}\bigr),\\
D(\pi^{(s)})&=\{d\in D(\pi):d<s\}
 \cup\{d+1:d\in D(\pi),d>s\}
 \cup\bigl(\{s+1\}\text{ if }s<n\bigr).
\end{aligned}
\]
Consequently \((b(\pi),D(\pi))\), an integer together with a finite descent word, is a closed direct succession label for the ordinary maximum-insertion generating tree of \(\mathcal P_n\). The root (empty permutation) has label \((1,\varnothing)\), and every child has the unique parent obtained by deleting its maximum.

**Proof.** Since \(\pi\) avoids 23-1-4, any occurrence created after inserting \(n+1\) must use \(n+1\) as its final, largest entry. Its preceding three entries must therefore be a 23-1 prepattern \(\pi_i,\pi_{i+1},\pi_j\) with \(i+1<j\) and \(\pi_j<\pi_i<\pi_{i+1}\). The inserted maximum creates such an occurrence exactly when it is placed after at least one such ending position \(j\). Hence the active slots are precisely \(s<b(\pi)\).

For a legal slot \(s<b(\pi)\), every old prepattern ending at or after \(b(\pi)\) shifts one position right, so the first old ending position becomes \(b(\pi)+1\). The only possible new prepattern uses the new maximum as the upper member of the adjacent ascent \((\pi_s,n+1)\), followed by \(\pi_{s+1}\). This occurs exactly when \(s\in D(\pi)\), and then ends at \(s+2\). Taking the minimum gives the formula for \(b\). The descent-set formula follows by deleting the old adjacency at \(s\), shifting later descents, and adding the new descent from \(n+1\) to \(\pi_{s+1}\) when \(s<n\). These formulas determine every child label from \((b,D)\) and the chosen slot. Deleting the maximum is the unique inverse parent operation. \(\square\)

This gives a direct, complete generating tree for the permutation class, with an unbounded descent-word label. It does **not** reproduce the Callan-tree rule \(\Omega_T\): for \(\pi=123\), ordinary maximum insertion has four children, whereas the tree-transport rule in the paper has seven. Under the broad interpretation of the paper's request—any direct generating tree on the permutations without constructing Callan trees—the rule above answers it. If the intended request is the exact successor relation transported from \(\\Omega_T\) through \(\\Psi\) and \(\\Lambda\), that stronger compatibility problem remains open.\n\nA further immediate obstruction follows from the same interval description. If (P=12cdots n), then (k=operatorname{rmin}(P)=n), so the Callan-tree rule has (1+n(n+1)/2) successors. For every (nge2), this exceeds the (n+1) possible slots for inserting a single new entry while preserving the relative order of all old entries. Thus a direct realization of (Omega_T) cannot be any ordinary one-entry insertion scheme; it must rearrange existing entries or use a genuinely different parent operation.

### Layered subfamily: explicit five-statistic formula

Write a layered avoider as \(\pi_{\mathbf a}=\delta_{a_1}\oplus\cdots\oplus\delta_{a_k}\), where \(\mathbf a=(a_1,\ldots,a_k)\) is a composition of \(n\) and \(\delta_m=m(m-1)\cdots1\). Then
\[
b(\pi_{\mathbf a})=n+1,\quad
D(\pi_{\mathbf a})=\bigcup_{r=1}^k
\{a_1+\cdots+a_{r-1}+1,\ldots,a_1+\cdots+a_r-1\},
\]
and
\[
F(\pi_{\mathbf a})=
\begin{cases}
(k,n,a_1,k-1,a_1),&k=1,\\
(k,a_1+a_2-1,a_1,k-1,a_1),&k\ge2.
\end{cases}
\]
Indeed, there is one right-to-left minimum per block, ascents occur exactly at block boundaries, left-to-right minima are precisely the entries of the first decreasing block, and the smallest ascent top is \(a_1+a_2\). Thus the five-statistic label sees only \(k,a_1,a_2\) on this \(2^{n-1}\)-element subfamily; the remaining block lengths are invisible to \(F\). Characterizing \(\Psi(\pi_{\mathbf a})\) directly is a concrete subproblem for understanding the interval-of-root-children operation.\n\nFor fixed \(n,k,a_1,a_2\) with \(k\ge3\), the number of layered compositions having this same \(F\)-tuple is
\[
\binom{n-a_1-a_2-1}{k-3},
\]
provided \(n-a_1-a_2\ge k-2\): the remaining \(k-2\) block lengths form a composition of \(n-a_1-a_2\). The first nontrivial collision occurs at \(n=5\): compositions \((1,1,1,2)\) and \((1,1,2,1)\) give \(12354\) and \(12435\), both with \(F=(4,1,1,3,1)\). The Callan-tree shape must therefore encode tail-composition data not present in \(F\).



The Callan-tree rule provides a sharper target for future work: for a tree with (k) ordered root children, it creates one new root leaf and one child for each nonempty interval of root children, giving (1+k(k+1)/2) successors. Since (k=operatorname{rmin}(pi)), a direct permutation rule should identify the operation corresponding to each interval of consecutive right-to-left minima and prove that these operations realize (Omega_T). This is a plausible structural route, not a result established here.

 The C++ audit checks the active-slot and child-label formulas exhaustively for every avoider through \(n=8\); the proof above is the all-\(n\) argument.

## Exponential lower bound on max-insertion label complexity

The descent word is not merely an artifact of the construction. For each \(D\subseteq[n-1]\), cut the positions \(1,\ldots,n\) between \(d\) and \(d+1\) exactly when \(d\notin D\). Assign consecutive value intervals to the resulting blocks in increasing order from left to right, and list each block in decreasing order. The resulting layered permutation \(\pi_D\) has descent set exactly \(D\). Every ascent is at a block boundary, and every later entry is larger than every entry in the preceding block; hence no later entry is smaller than the lower member of an ascent. Thus \(\pi_D\) avoids 23-1-4 and \(b(\pi_D)=n+1\).

For each maximum-insertion slot \(s=0,\ldots,n\), the child bound is
\[
b(\pi_D^{(s)})=
\begin{cases}
s+2,&s\in D,\\
n+2,&s\notin D.
\end{cases}
\]
The multiset of child bounds therefore recovers \(D\) exactly. Consequently, in any deterministic generating tree based on maximum insertion whose parent label determines its multiset of child labels (and whose child label determines its own offspring count), the \(2^{n-1}\) layered parents \(\pi_D\) must all have distinct labels: otherwise they would have the same child-label multiset and hence the same multiset of child bounds, forcing their descent sets to agree. **No fixed finite label alphabet can describe this maximum-insertion generating tree.** The state \((b,D)\) is an explicit unbounded-word rule; exponential label growth is unavoidable for this parent relation.

The C++ audit constructs every \(\pi_D\) through \(n=8\) and checks that all \(2^{n-1}\) child-bound profiles are distinct, in addition to checking the all-\(n\) formulas on every avoider through \(n=8\). The Lean file `MaxInsertionProfileInjective10.lean` kernel-checks the abstract injectivity of the child-bound profile map; the layered-permutation realization is proved here. These checks corroborate, but do not replace, the all-\(n\) combinatorial proof above.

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
