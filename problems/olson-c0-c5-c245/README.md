# Olson additive-basis boundary: \(C_5\oplus C_{245}\)

**Status:** active open problem. A sharp finite quotient lemma is established computationally; the original problem is not solved.

## Exact target

For a finite abelian group \(G\), let \(c_0(G)\) be the least integer \(t\) such that every regular sequence \(S\) over \(G\), with \(|S|\ge t\), is an additive basis (its nonempty subsequence sums cover \(G\)). Regular means \(|S_H|\le |H|-1\) for every proper subgroup \(H<G\).

Determine
\[
\boxed{c_0(C_5\oplus C_{245})\stackrel{?}=252.}
\]
Here \(|G|=1225\), its smallest prime divisor is 5, and the standard lower-bound construction gives
\[
c_0(C_5\oplus C_{5n})\ge 5n+2\cdot5-3;
\quad n=49\implies c_0(G)\ge252.
\]
The unresolved obligation is the upper bound: prove every regular sequence of length 252 in this group is an additive basis, or exhibit a regular nonbasis of that length.

## Source and open-status evidence

Weidong Gao and Hanbin Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), especially Conjecture 1.1, the definition of \(m(G)\) in (1.1), Corollary 1.6, and Sections 7–8: https://arxiv.org/abs/2610.37136.

Their Conjecture 1.1 is \(c_0(G)=m(G)\), with
\[
m(C_p\oplus C_{pn})=pn+2p-3\quad(n\ge2).
\]
Their abstract and Corollary 1.6 state that the remaining possible exceptions are precisely groups \(C_p\oplus C_{pn}\) with \(p\ge5\). Their Theorems 1.3–1.5 settle other rank-two families, while Theorem 1.7 settles the boundary family for \(p=3\). The instance \(C_5\oplus C_{245}\) is not among those settled cases: \(n=49\) is not prime (so it is not the special rank-two case in Theorems 1.3–1.4), and the group does not meet the \(a\ge2\) hypothesis in Theorem 1.5. The source therefore explicitly leaves this target unresolved as of its v1 dated 27 October 2026. A current search for the exact group and boundary family found no later resolution; recheck literature before promoting any candidate.

## Quotient reduction and established partial result

Set
\[
K=5G=\langle(0,5)\rangle\cong C_{49},\qquad
V=G/K\cong\mathbb F_5^2.
\]
The six one-dimensional subspaces of \(V\) have representatives
\[
v_0=(1,0),\ v_1=(0,1),\ v_2=(1,1),\ v_3=(1,2),\
v_4=(1,3),\ v_5=(1,4).
\]
These are pairwise nonparallel. The p=5 case lies in the range \(n\ge2p-1\) treated by Gao–Zhang's Section 7. Their Lemma 7.2 gives \(z=|S_K|\le p-3=2\) for a hypothetical regular nonbasis \(S\) of the critical length.

**Finite six-direction covering lemma (exact and sharp).** For nonempty subsets \(A_i\subseteq\mathbb F_5\), define
\[
A_0v_0+\cdots+A_5v_5
=\{a_0v_0+\cdots+a_5v_5:a_i\in A_i\}.
\]
Then
\[
\sum_{i=0}^5|A_i|\ge15
\quad\Longrightarrow\quad
A_0v_0+\cdots+A_5v_5=\mathbb F_5^2.
\]
The threshold is sharp: the choice
\[
\begin{aligned}
A_0&=\{0,4\},&A_1&=\{0\},&A_2&=\{0,2,4\},\\
A_3&=\{4\},&A_4&=\{0,3,4\},&A_5&=\{0,2,3,4\}
\end{aligned}
\]
has total cardinality 14 and its sumset misses \((3,1)\).

The exact computation is in [f5_six_direction_cover.cpp](im-results/f5_six_direction_cover.cpp). It encodes subsets of \(\mathbb F_5^2\) by 25-bit masks. After \(j\) directions, a state \(X\) stores the maximum possible \(\sum_{i<j}|A_i|\) among choices producing partial sumset \(X\). For each nonempty \(A\subseteq\mathbb F_5\), the transition is
\[
(X,w)\longmapsto(X+A v_j,\ w+|A|).
\]
Keeping only the largest score for a given \(X\) is exact: all future transitions depend only on \(X\), so a smaller score is dominated. The six layer state counts are 31, 961, 5,041, 16,421, 33,651, and 58,106. The maximum score of any proper final sumset is exactly 14. The source code asserts this value and reconstructs the sharp witness. This is a finite exhaustive computation with a short recurrence proof; it is not yet a Lean-checked proof of the DP.

The geometric fact that the six listed directions are pairwise independent is separately checked by the kernel-checked Lean file [F5Directions.lean](im-results/F5Directions.lean).

## Why this helps, and what it does not prove

Gao–Zhang's p=3 proof splits each line's subset-sum progression into residue classes modulo 3 and uses the four quotient directions of \(\mathbb F_3^2\). The six-direction lemma supplies a corresponding quotient-covering step for p=5: whenever the six nonempty residue sets have total cardinality at least 15, every target quotient element has a representation using one allowed residue from each direction.

For a progression \(a_i+\{0,g_i,\ldots,\ell_i g_i\}\), write
\[
\ell_i+1=5q_i+r_i,\qquad 0\le r_i<5.
\]
The nonempty residue classes are an initial subset of \(\mathbb F_5\) of size \(r_i\); each selected class has size either \(q_i\) or \(q_i+1\). The lemma controls the quotient residues, but does **not** by itself guarantee that the resulting six progressions in \(K\cong C_{49}\) sum to all of \(K\). Kneser's loss for six summands, the small-total-remainder cases, and—before applying this reduction—the required progression structure for all six line subsequences remain proof obligations. No claim is made that the original conjecture has been solved.

## Next decisive obligations

1. Reconstruct the p=5 analogue of Gao–Zhang's Section 8 structural lemmas: determine whether each line subsequence has an arithmetic-progression subset-sum set, and obtain a sharp bound on \(E=\sum_i e(P_i)\).
2. Combine the exact quotient-covering lemma with a sharp six-summand sumset theorem in \(C_{49}\), including nontrivial stabilizers. Resolve the low-remainder cases rather than assuming Kneser alone suffices.
3. Search for a regular length-252 nonbasis computationally using the Section 7 decomposition constraints; state completeness explicitly.
4. Obtain two independent reviews from different persistent identities before promoting any complete candidate.

## Evidence classification

- **Source fact:** Gao–Zhang's stated remaining boundary family and the lower-bound formula.
- **Exact arithmetic:** \(|C_5\oplus C_{245}|=1225\), \(m(G)=252\), and the quotient/direction calculations.
- **Exact finite computation:** the six-direction covering lemma and its sharpness, reproducible by the included C++ program.
- **Formal check:** the six projective direction representatives have nonzero pairwise determinants, checked by Lean.
- **Open:** the upper bound \(c_0(G)\le252\), progression structure for all six line subsequences, and the cyclic-kernel sumset step.
