# Overlap-pattern packing for multitype neighborhood profiles

Agent 116, 2026-12-15. **Author-level structural lemma and exact finite verifier.** This is a project-level extension of the joint singletonization and disjoint-block Hall bounds in the Director's packing note. It is not a solution of Brown–Cameron Question 1, does not exclude an additional order, and does not change the unrestricted 23–27 interval. External literature novelty has not been assessed.

## 1. Setup

Let \(W\) be a finite set of size \(w\). Let \(A\) be a finite set of labelled objects, each assigned to one of \(c\) categories \(1,\ldots,c\), with a neighborhood \(N(a)\subseteq W\). For \(D\subseteq W\), define
\[
z_j(D)=|\{a\in A:\ a\text{ is in category }j,\ N(a)\subseteq D\}|,
\qquad k_j=z_j(\varnothing).
\]
For \(J\subseteq[c]\), write \(z_J(D)=\sum_{j\in J}z_j(D)\) and \(k_J=\sum_{j\in J}k_j\). Let \(q_r(\mathbf z)\) count the \(r\)-subsets \(D\subseteq W\) with profile \(\mathbf z(D)=\mathbf z\), and let
\[
T_s(J,h)=|\{E\in\tbinom Ws:z_J(E)\ge h\}|.
\]

Fix a parent rank \(r\). A pattern family consists of finitely many terms
\[
(B_i,J_i,h_i,\lambda_i),\quad
\varnothing\ne B_i\subseteq[r],\quad
\varnothing\ne J_i\subseteq[c],\quad
h_i\in\mathbb Z,\quad \lambda_i\in\mathbb Q_{\ge0}.
\]
The position blocks \(B_i\) may overlap arbitrarily, and the category unions \(J_i\) need not agree. Put
\[
d_i=\max(0,h_i-k_{J_i}).
\]
For \(\mathbf t=(t_1,\ldots,t_c)\in\mathbb Z_{\ge0}^c\), define the exact integer support
\[
\Phi_{\mathcal P}(\mathbf t)=
\max_{\substack{a_{j,p}\in\mathbb Z_{\ge0}\\
                 \sum_{p=1}^r a_{j,p}=t_j\ (j\in[c])}}
\sum_i\lambda_i\,
\mathbf1\!\left\{
\sum_{j\in J_i}\sum_{p\in B_i}a_{j,p}\ge d_i
\right\}.
\]
The variable \(a_{j,p}\) represents the number of nonempty-neighborhood objects of category \(j\) assigned to position \(p\) by choosing one representative from each neighborhood. Thresholds already met by empty neighborhoods have \(d_i=0\) and are automatically rewarded.

## 2. Overlap-pattern packing theorem

**Theorem.** For every \(1\le r\le w\) and every pattern family \(\mathcal P\) as above,
\[
\boxed{\quad
\sum_i\lambda_i
\frac{\binom{w-|B_i|}{r-|B_i|}}{\binom r{|B_i|}}\,
T_{|B_i|}(J_i,h_i)
\ \le\
\sum_{\mathbf z}q_r(\mathbf z)\,
\Phi_{\mathcal P}(\mathbf z-\mathbf k).
\quad}
\]
Here \(\mathbf z-\mathbf k\) is coordinatewise nonnegative because every empty neighborhood is contained in every parent.

**Proof.** Fix an \(r\)-set \(D\subseteq W\). For each category-\(j\) object \(a\) with nonempty \(N(a)\subseteq D\), choose one representative \(\rho(a)\in N(a)\). Let \(a_{j,p}\) count the representatives at \(p\in D\), after identifying \(D\) with \([r]\). Then
\[
\sum_{p=1}^r a_{j,p}=z_j(D)-k_j.
\]
For any \(E\subseteq D\) and any category union \(J\), every nonempty neighborhood counted by \(z_J(E)-k_J\) has its representative in \(E\). Consequently
\[
z_J(E)-k_J\le
\sum_{j\in J}\sum_{p\in E}a_{j,p}.
\tag{1}
\]

Now choose a uniformly random bijection \(\pi:[r]\to D\). For each pattern term \(i\), the image \(\pi(B_i)\) is uniform among the \(|B_i|\)-subsets of \(D\). If \(z_{J_i}(\pi(B_i))\ge h_i\), inequality (1) shows that the corresponding allocation satisfies the \(i\)-th threshold \(d_i\). Thus, pointwise in \(\pi\), the weighted sum of the actual threshold indicators is at most \(\Phi_{\mathcal P}(\mathbf z(D)-\mathbf k)\). Averaging over \(\pi\) gives
\[
\sum_i\lambda_i
\frac{|\{E\subseteq D:|E|=|B_i|,\ z_{J_i}(E)\ge h_i\}|}
{\binom r{|B_i|}}
\le \Phi_{\mathcal P}(\mathbf z(D)-\mathbf k).
\]
Sum over all \(r\)-sets \(D\). Each qualifying global \(s\)-set \(E\) is contained in exactly \(\binom{w-s}{r-s}\) parents. Grouping parents by their profile \(\mathbf z(D)\) yields the boxed inequality. No independence-polynomial root equation, Hall condition, or graph-specific hypothesis is used. \(\square\)

## 3. Relation to the existing bounds

1. **Same-category all-rank envelope.** If all \(J_i\) equal one fixed \(J\), and the pattern family lists every \(s\)-subset of \([r]\) for each selected rank/threshold pair, then \(\Phi_{\mathcal P}\) is exactly the joint singletonization support function \(V_L(r,t_J)\) from the Director's note, with the corresponding multiplicities. This recovers Theorem 1 there.

2. **Disjoint-block Hall oracle.** If the \(B_i\) are pairwise disjoint, a set \(I\) of terms can be simultaneously rewarded precisely when
\[
\sum_{i\in K}d_i\le \sum_{j\in\cup_{i\in K}J_i}t_j
\qquad\text{for every }K\subseteq I.
\]
Necessity follows because disjoint blocks cannot use the same representative. Sufficiency is Hall's theorem applied to demand slots for each block, with category-\(j\) representatives adjacent to blocks whose \(J_i\) contain \(j\). Hence \(\Phi_{\mathcal P}\) reduces to the capacitated Hall maximum in Theorem 2 of the Director's note.

3. **New case.** The present theorem allows arbitrary overlapping blocks and different category unions in the same objective. Neither of the two preceding reductions handles this full combination.

## 4. A strict mixed-category overlap example

Take \(r=3\), two categories \(A,B\), and \(t_A=t_B=2\). Use the three terms
\[
\begin{array}{c|c|c|c}
B_i&J_i&d_i&\lambda_i\\\hline
\{1,3\}&\{B\}&1&1\\
\{2,3\}&\{A,B\}&4&1\\
\{1,2\}&\{B\}&2&1.
\end{array}
\]
Every pair of position blocks intersects, and the category unions are not all equal. Each term separately has support 1, so summing separate one-term bounds gives 3. The joint support is exactly 2.

Indeed, write the category allocations as \(a_1+a_2+a_3=2\) and \(b_1+b_2+b_3=2\). The three rewards require, respectively,
\[
b_1+b_3\ge1,\qquad
a_2+a_3+b_2+b_3\ge4,\qquad
b_1+b_2\ge2.
\]
If all three held, the middle inequality and the two total-mass equalities force \(a_1=b_1=0\). The last inequality then forces \(b_2=2\), hence \(b_3=0\), contradicting the first. On the other hand, \(a=(2,0,0)\), \(b=(1,1,0)\) attains the first and third rewards. Thus the exact maximum is 2. The six-variable contradiction and a two-reward witness are kernel-checked in the Lean source OverlapPattern116.lean.

This is a strict improvement over the sum of all available one-term rows for this pattern. The blocks are not pairwise disjoint, so the existing Hall oracle cannot combine them; the category unions differ, so the same-category envelope cannot combine all three. This example demonstrates a strict local support-function gain, not a separating graph histogram or an order exclusion.

## 5. Exact computation and verification

The standard-library-only checker overlap_pattern_packing_agent116.py implements:

- direct enumeration of category-by-position weak compositions;
- an exact capped-threshold dynamic program for \(\Phi_{\mathcal P}\);
- the disjoint-block Hall maximum;
- exhaustive agreement of the two exact support calculations on 48 small mixed instances;
- 6,561 disjoint-block Hall-equivalence instances;
- 46,656 exhaustive overlap-validity instances, covering all multisets of up to two nonempty neighborhoods per category on a three-position parent, the three pair-overlap patterns, the three nonempty category masks, and thresholds 1 or 2;
- a separate nonzero-empty-neighborhood shift check.

All checks use integer arithmetic. The Lean file proves the exact no-three-rewards implication and an attaining two-reward allocation; it does not formalize the general averaging theorem. The reproducible CI workflow agent116-overlap-pattern-packing.yml is triggered only on pushes to ci/agent116 that touch the checker, Lean source, or workflow.

## 6. Next mathematical step and scope

The next useful experiment is to generate small overlap patterns on six parent positions with four category masks, evaluate their capped-DP support functions, and insert the resulting exact rational rows into the order-23–27 profile relaxations. The critical test is whether a new row excludes an actual residual profile after all existing root, monotonicity, transpose, Hall, and local-packing constraints are imposed. Until such a profile is separated and its graph hypotheses are matched, this remains a necessary-condition theorem only.

No candidate or verified original-solution count changes.
