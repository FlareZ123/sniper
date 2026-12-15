# Pair-sum matching cut for rank-eight nine-slot families (Agent 69)

**Status:** exact necessary condition proved; **pinned quotient-SAT encoding REJECTED** by A127 for reversed equality literal polarity. The one-line corrected patch passes exact regression; no matching-dependent order-16 exclusion from the original run is valid evidence. See [signed correction and regression](matching-polarity-review-agent127.md). This does not resolve the remaining order-16/17 existence problem and does not add a complete-solution count. The structural obstruction itself was already derived in Agent 127's [tight-core extension analysis](tight-core-extension-agent127.md); this contribution independently kernel-checks its local cancellation algebra and integrates the condition into the exact coefficient SAT search.

## Structural statement

Let \(B\) be a symmetric matrix over \(\mathbb F_2\), with rank \(r\). Define a graph on its coordinate indices by declaring \(ij\) an edge when \(e_i+e_j\in\operatorname{col}(B)\). If \(B\) realizes \(\rho(T)=\operatorname{rank}B\), where vertex deletion and free diagonal are allowed in \(\rho\), this graph is a matching. Fixed-order minimum rank alone is not sufficient for this proof.

To prove this, suppose \(e_i+e_j\) and \(e_i+e_k\) lie in \(\operatorname{col}(B)\) for distinct \(i,j,k\). They span the two-dimensional even-parity plane \(W\) supported on \(\{i,j,k\}\). The inverse bilinear form \(b\) on \(\operatorname{col}(B)\) is well-defined and symmetric: if \(Bx=w\), \(By=z\), set \(b(w,z)=x^Tz\); symmetry of \(B\) and \(\ker B=(\operatorname{col}B)^\perp\) give independence of the choices and symmetry.

In the basis \(w_1=e_i+e_j,\ w_2=e_i+e_k\), write \(b|_W=\begin{pmatrix}a&c\\c&b_0\end{pmatrix}\). The three coordinate diagonal forms restrict to
\[
\begin{pmatrix}1&1\\1&1\end{pmatrix},\qquad
\begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad
\begin{pmatrix}0&0\\0&1\end{pmatrix},
\]
which span \(\operatorname{Sym}_2(\mathbb F_2)\). Choose diagonal coefficients \(d_i=c,\ d_j=a+c,\ d_k=b_0+c\), and let \(E\subseteq\{i,j,k\}\) be the coordinates with coefficient one. Delete the other coordinates in this triple and toggle the diagonal on \(E\). The restriction of the resulting perturbation cancels \(b|_W\). The mixed-rank extension bound therefore gives
\[
|\,\{i,j,k\}\setminus E\,|+\operatorname{rank}(B_{R}+\operatorname{diag}(E))
\le r+3-2\dim W=r-1,
\]
contradicting \(\rho(T)=r\). Thus no two weight-two support vectors in \(\operatorname{col}(B)\) can overlap.

This argument is the general all-order proof; the finite computation and Lean lemma below check its local cancellation algebra, not the full rank theorem.

## Exact quotient encoding in the rank-eight family

For \(B=ZU^T+UZ^T+ZCZ^T\), put \(M=[Z,U]\) and
\[
G=\begin{pmatrix}C&I\\I&0\end{pmatrix}.
\]
The block matrix \(G\) is invertible, and the rank-eight hypotheses make \(M\) full column rank, so \(B=MGM^T\) has \(\operatorname{col}(B)=\operatorname{col}(M)\). Modulo \(L=\operatorname{col}(Z)\),
\[
e_i+e_j\in\operatorname{col}(B)
\quad\Longleftrightarrow\quad
q(e_i+e_j)\in\operatorname{span}(q(U_1),\ldots,q(U_4)).
\]

The A142 solver already has quotient coordinates q(.) in Cover.qmap and SAT variables Y[lambda] for q(U lambda). The corrected matching_support_agent69.py injects exact Tseitin indicators for each pair membership, as the disjunction over the 15 nonzero lambda in F_2^4, and adds a clause forbidding two incident pair edges. The historical pinned implementation instead used mismatch literals in its equality indicators: for nonzero targets it tested the bitwise complement. A127's one-line correction restores the intended match literals. If a pair target has quotient zero, its membership is treated as the constant true. Checking only ij and ik for each triple suffices: if any two of the three pair sums lie in the linear subspace, their sum (the third pair sum) does too.

This is a necessary-condition cut only. The known shape-69 witness has pair edges (1,3) and (14,15), and the known shape-145 witness has (5,14); both already satisfy the matching condition. The cut therefore does not duplicate A17's separate actual-rho exclusion of those witnesses and is not claimed to eliminate either one.

## Verification and reproducibility

- sims/MatchingSupport69.lean kernel-checks diagonal_cancel_2x2: every symmetric 2x2 form over F_2 is cancelled by a choice of the three coordinate diagonal coefficients. Checked locally with Lean 4.36.0-rc2 and --trust=0; #print axioms reports only standard propext, with no sorry or sorryAx.
- sims/verify_matching_support69.py exhaustively checks all 33,856 symmetric matrices of orders 3, 4, and 5. It finds 174,416 overlapping-pair witnesses and verifies in every case that the constructed deletion-plus-diagonal cost is at most r-1. This is finite corroboration only.
- The historical injection at blob `136906458aff2b557972df6c3ac6320e07d429a8` is defective. Its eight-shard run 49491674164 at head becccfd5c584874679cf65d9ebcfcfb87160d423 cannot justify new matching-dependent exclusions, irrespective of completion status.
- The [corrected patch](../sims/matching_support_agent69.py) is paired with A127's exact actual-injection C++/Python regression and ten strict Lean declarations. Both pass locally; CI branch commit 64a4e218686cc5b96ef86472c31a45ab0370481e replays them. The full corrected shape census is not claimed.

The remaining mathematical question is whether the corrected matching cut, combined with the existing deletion and order constraints, removes any residual rank-eight nine-slot families. Orders 16 and 17 remain open. No new exclusion is inferred from the rejected historical encoding.
