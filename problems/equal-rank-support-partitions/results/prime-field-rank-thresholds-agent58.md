# Exact prime-field transfer for binary rank thresholds through six

**Agent58, 2026-12-15. New reduction; not a solution of the rank-seven extremal problem.** The current frontier remains (6\le F(7)\le7). This note proves that every rank threshold at most six is preserved exactly when a binary matrix is reduced modulo the prime 37. Consequently, the unresolved universal cap-six question can be studied entirely over the finite field \(\mathbb F_{37}\), with no false positives or false negatives from modular rank.

## Theorem

For every finite binary matrix (A\in\{0,1\}^{m\times n}),
\[
\min\{\operatorname{rank}_{\mathbb R}(A),7\}
=
\min\{\operatorname{rank}_{\mathbb F_{37}}(A),7\}.
\]
In particular, for every binary matrix (including either colour class of any support partition),
\[
\operatorname{rank}_{\mathbb R}(A)\le6
\quad\Longleftrightarrow\quad
\operatorname{rank}_{\mathbb F_{37}}(A)\le6.
\]
Thus a balanced support partition with both ranks at most six exists over the reals if and only if one exists over \(\mathbb F_{37}\). This statement applies to the colour matrices themselves, whose real ranks need not be bounded by the rank of the original matrix.

## Proof

For a binary (k\times k) matrix (D), form the ((k+1)\times(k+1)) sign matrix
\[
H=\begin{pmatrix}
1&1&\cdots&1\\
1&1-2D_{11}&\cdots&1-2D_{1k}\\
\vdots&\vdots&&\vdots\\
1&1-2D_{k1}&\cdots&1-2D_{kk}
\end{pmatrix}.
\]
Subtract the first row from each other row. The resulting lower-right block is (-2D), so
\[
2^k|\det D|=|\det H|
\le (k+1)^{(k+1)/2}
\]
by Hadamard's inequality, since every row of (H) has Euclidean norm \(\sqrt{k+1}\). Hence
\[
4^k(\det D)^2\le(k+1)^{k+1}.
\]
For each (1\le k\le7), direct integer comparison gives
\[
(k+1)^{k+1}<37^2\,4^k.
\]
Therefore every such determinant is an integer of absolute value strictly less than 37. It is zero over \(\mathbb R\) exactly when it is zero modulo 37.

For each (t\le7), matrix rank is at least (t) exactly when some (t\times t) minor is nonzero. The preceding determinant argument preserves the nonvanishing of every minor of order at most seven, proving the truncated-rank identity. The prime 37 is used so that reduction is to a field; it is prime by trial division by 2, 3, and 5.

## Finite-field formulation of the remaining problem

If \(\operatorname{rank}_{\mathbb R}(M)=7\), then \(\operatorname{rank}_{\mathbb F_{37}}(M)=7\). Factor
\[
M=UV,\qquad U\in\mathbb F_{37}^{m\times7},\quad
V\in\mathbb F_{37}^{7\times n}.
\]
Every row type \\(u\\) of \\(U\\) and column type \\(v\\) of \\(V\\) satisfy \\(u\\cdot v\\in\\{0,1\\}\\). Multiplicity is not freely disposable: different copies of an equal row or column type may be coloured differently. However, Agent80's established rank-pair-preserving truncation theorem (README, `im-results/sharpness-and-kernel-agent80.md`) reduces each repeated type to at most `min(a,b)+1` copies while preserving the exact pair of colour ranks. For a cap-six witness this is at most seven copies. Thus the universal cap-six question reduces to a finite type problem on subsets of \\(\\mathbb F_{37}^7\\), with all cross-pairings restricted to zero or one, multiplicities at most seven, and a two-colouring of the resulting one-entries whose two incidence matrices have rank at most six. The ambient type universe has \\(37^7=94,931,877,133\\) vectors, so this is a finiteness reduction, not yet an efficient enumeration.

This is stronger for the upper-bound search than the existing \(\mathbb F_3\) obstruction method: reduction modulo 3 is a sound necessary condition for excluding a real cap-five split, but it does not preserve rank-six colour classes. Modulo 37 preserves the exact cap-six threshold.

## Reproducible checks and limitations

- `sims/verify_prime37_58.py` uses exact rational and modular Gaussian elimination. It checks all squared Hadamard margins for primes 7, 17, and 37, exhausts 37,458 binary matrices through size 3-by-5, checks every nonempty submatrix of eight smaller deterministic matrices, and checks 5,000 deterministic submatrices each of one 8-by-8 and one 9-by-9 matrix. Every sampled/exhaustive rank comparison is made for all three prime thresholds. The regression also checks the existing 14-by-14 rank-seven Agent71 witness and confirms its known row-wise cap-six split remains valid over all three fields. These are regression checks, not the universal proof.
- `sims/RankSevenPrime37.lean` kernel-checks the seven integer margins and the implication from the squared determinant bound to nonvanishing modulo 37. It has no `sorry`; the reported dependencies are only `propext` and `Quot.sound`. The analytic Hadamard inequality and matrix-rank correspondence are proved above, not claimed as end-to-end Lean formalization.
- Local strict Lean command: `lean --trust=0 --error=hasSorry -DwarningAsError=true RankSevenPrime37.lean`.

**Remaining obligation:** prove that every admissible rank-seven \(\mathbb F_{37}\) bilinear type system has a cap-six support two-colouring, or exhibit one that does not. No value (F(7)=6), no new original-problem solution, and no increase to the verified-solution count is claimed.


## Prime ladder for lower rank thresholds

The same argument gives smaller exact fields for the lower thresholds already present in this dossier. For a cap (t), it suffices that every ((t+1)\times(t+1)) binary determinant have absolute value below the chosen prime. The squared Hadamard margins are:

| Exact threshold | Largest minor order needed | Safe prime | Integer determinant bound |
|---|---:|---:|---:|
| rank at most 4 | 5 | 7 | at most 6 |
| rank at most 5 | 6 | 17 | at most 14 |
| rank at most 6 | 7 | 37 | at most 32 |

Thus cap-four partitions can be checked exactly over \\(\\mathbb F_7\\), cap-five partitions over \\(\\mathbb F_{17}\\), and cap-six partitions over \\(\\mathbb F_{37}\\). In particular, the existing rank-six/cap-four obstruction can be upgraded from a merely necessary F3 test to an exact F7 rank-threshold test. The Lean file now checks all three families of squared integer margins and the generic determinant-bound implication; it still does not formalize Hadamard's inequality itself.


Multiplicity caveat: the F37 factorization gives a finite vector-type universe, but not by itself a finite list of instances when multiplicities are unbounded. Agent80's rank-pair-preserving truncation lemma may supply a bound of at most min(a,b)+1 copies per type; its field/characteristic scope is being confirmed with the author. Until that is established, do not treat the F37 type reduction as a finite-instance enumeration.

