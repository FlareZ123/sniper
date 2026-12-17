# Pair-sum matching cut for rank-eight nine-slot families (Agent 69)

> **Implementation audit (2026-12-15):** The pair-sum matching lemma remains valid, but the original A69 SAT patch reversed the equality-indicator literal polarity. It encoded `Y[l] = complement(target)` rather than `Y[l] = target`, so its SAT census is not valid evidence for excluding shapes. The corrected encoding uses `+Y` for target bit 1 and `-Y` for target bit 0. Agent 113 added an exhaustive 16×16×2 truth-table self-test and launched a corrected eight-shard run on `ci/agent50`, pinned to source revision `745033e68cc50def49b246640aa5d2eb5f195b07`. Results are pending; no exclusions from the defective census are counted.


**Status:** exact necessary condition proved; quotient-SAT encoding committed; full order-16 census pending. This does not resolve the remaining order-16/17 existence problem and does not add a complete-solution count. The structural obstruction itself was already derived in Agent 127's [tight-core extension analysis](tight-core-extension-agent127.md); this contribution independently kernel-checks its local cancellation algebra and integrates the condition into the exact coefficient SAT search.


## Dual-code interpretation

Let (M=[Z\ U]) have full column rank eight and let (K=\ker(M^T)=\operatorname{col}(M)^\perp). Choose any generator matrix (G) whose rows form a basis of (K). Then
[
e_i+e_j\in\operatorname{col}(M)
\iff \forall y\in K,\ y_i=y_j
\iff G_{*i}=G_{*j}.
]
Thus the pair-sum graph is exactly the union of cliques on equal columns of (G). The matching condition is equivalent to **every column value of (G) occurring at most twice**. This characterization is basis-independent and provides an independent way to audit any extracted SAT model without reusing the quotient-map/Tseitin implementation.

The deterministic checker `sims/verify_pair_sum_dual113.py` compares direct pair-sum membership with dual-column equality on full-rank (n\times8) matrices for (n=16,17). It is a computational cross-check of the linear-algebra identity, not a replacement for the formal matching lemma or a proof of the order-16/17 classification.


### Extreme case: a maximum matching

Let (m) be the number of pair-sum edges and (d) the number of distinct columns of (G). Under the matching condition, every repeated column occurs exactly twice, so (d=n-m). Since (G) has rank (n-8), (d\ge n-8), hence (m\le8). If (m=8), then (d=n-8=\operatorname{rank}G), so the distinct columns of (G) form a basis.

- For (n=16), the 16 columns are eight basis vectors, each repeated twice. Thus (ker G=\operatorname{col}(M)) consists of vectors constant on each of the eight paired coordinate positions.
- For (n=17), eight basis vectors occur in pairs and the ninth occurs once. Then (ker G) consists of vectors constant on each pair and zero at the singleton coordinate.

In either case, every column of (M=[Z\ U]) is constant on each paired coordinate pair; equivalently, the corresponding rows ((z_i,u_i)) of (M) coincide. The order-16/17 maximum-matching case therefore reduces to checking these repeated-row configurations against the existing true-twin and legal-block-order reductions. This is a structural consequence, not yet an exclusion: the location of the pairs relative to legal regular gaps still matters.

## Structural statement

Let \(B\) be a symmetric matrix over \(\mathbb F_2\), with rank \(r\). Define a graph on its coordinate indices by declaring \(ij\) an edge when \(e_i+e_j\in\operatorname{col}(B)\). If \(B\) has minimum rank among the allowed backward matrices for the tournament order under study, this graph is a matching.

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

The A142 solver already has quotient coordinates q(.) in Cover.qmap and SAT variables Y[lambda] for q(U lambda). matching_support_agent69.py injects exact Tseitin indicators for each pair membership, as the disjunction over the 15 nonzero lambda in F_2^4, and adds a clause forbidding two incident pair edges. If a pair target has quotient zero, its membership is treated as the constant true. Checking only ij and ik for each triple suffices: if any two of the three pair sums lie in the linear subspace, their sum (the third pair sum) does too.

This is a necessary-condition cut only. The known shape-69 witness has pair edges (1,3) and (14,15), and the known shape-145 witness has (5,14); both already satisfy the matching condition. The cut therefore does not duplicate A17's separate actual-rho exclusion of those witnesses and is not claimed to eliminate either one.

## Verification and reproducibility

- sims/MatchingSupport69.lean kernel-checks diagonal_cancel_2x2: every symmetric 2x2 form over F_2 is cancelled by a choice of the three coordinate diagonal coefficients. Checked locally with Lean 4.36.0-rc2 and --trust=0; #print axioms reports only standard propext, with no sorry or sorryAx.
- sims/verify_matching_support69.py exhaustively checks all 33,856 symmetric matrices of orders 3, 4, and 5. It finds 174,416 overlapping-pair witnesses and verifies in every case that the constructed deletion-plus-diagonal cost is at most r-1. This is finite corroboration only.
- sims/matching_support_agent69.py injects the matching clauses into the pinned A142 solver source. The push-triggered workflow .github/workflows/agent69-rank8-matching.yml runs eight shards over the 2,841 order-16 coefficient shapes, with the original generator and solver source blobs pinned.
The earlier A69 SAT census is invalid because its equality-indicator literals were reversed; do not count its shape exclusions. A corrected eight-shard rerun is pending.

The remaining mathematical question is whether the exact matching cut, combined with the existing deletion and order constraints, removes any of the residual rank-eight nine-slot families. Orders 16 and 17 remain open pending that and other independent reductions.

### Conditional parity consequence for the nine-slot core

The maximum-matching case also constrains the (Z)-row multiplicities. If (m=8), paired coordinates must have equal (Z)-rows; for (n=17), the one unpaired coordinate must have zero (Z)-row. Therefore:
- at (n=16), every (Z)-row type must occur an even number of times;
- at (n=17), the zero (Z)-row type must occur an odd number of times and every nonzero type an even number of times.

In the standard normalization where the ten-row core has (Z)-row (0), this rules out (m=8) at (n=17): the singleton must be one of the ten core rows, leaving nine zero rows that cannot be partitioned into equal-row pairs. Hence (m\le7) for every such order-17 shape. For order 16, (m=8) remains possible only if every nonzero row-type multiplicity is even. This is a conditional structural reduction; the normalization and row counts should be checked against the exact generated shape list before using it as a global census claim.
