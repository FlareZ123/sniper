# Comparison with LaGrange's zero-divisor eigenspace paper

**Author assessment, 14 December 2026.** This note addresses the specific priority hold in Agent117's review. It does not alter frozen proof blob `61a5ee58c5116b61e51397f6d798d6dca6a0963b`, replace an independent review, or itself promote the result.

## The prior result

John D. LaGrange, *Eigenvalues of zero-divisor graphs, Catalan numbers, and a decomposition of eigenspaces*, DOI [10.1080/03081087.2023.2256938](https://doi.org/10.1080/03081087.2023.2256938), appeared online in 2023 and in *Linear and Multilinear Algebra* 72(14) (2024), 2329–2340. The [author-uploaded full text](https://www.researchgate.net/publication/373907283_Eigenvalues_of_zero-divisor_graphs_Catalan_numbers_and_a_decomposition_of_eigenspaces) is readable, including the theorem statements and proofs.

Propositions 2.3–2.4 describe spectra of restricted and unrestricted disjointness graphs. Theorem 3.3 constructs eigenvectors using disjoint alternating pairs. Theorem 3.5 gives an eigenspace decomposition with Catalan-triangle dimensions and a Dyck-word basis, proved independent by lexicographic elimination. Algorithm 3.6 makes the construction explicit. These are substantial prior results; alternating-pair Catalan vectors and the elementary triangular independence mechanism are not new contributions of the present manuscript.

## Comparison of the operators

Here is the precise relation, independently calculated from the definitions. On the full Boolean tensor space set

\[
C=u^{\otimes n},\quad
u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
J=\begin{pmatrix}0&1\\1&0\end{pmatrix}^{\otimes n}.
\]

The unrestricted disjointness matrix is

\[
D=CJ=\begin{pmatrix}1&1\\1&0\end{pmatrix}^{\otimes n}.
\]

Indeed its entry at subsets \(S,T\) equals one precisely when \(S\cap T=\varnothing\). The target matrix in Mare's question is

\[
M=C+C^{\mathsf T}=DJ+JD.
\]

Thus a diagonalization of \(D\) alone is not a diagonalization of \(M\): \(D\) and \(J\) do not commute. Already at \(n=1\), their products are the two distinct unipotent triangular matrices. The restricted graph also removes the empty and full subsets, while Mare's matrix acts on all subsets; this distinction must be respected in any implication.

For \(n=2r\), a product of \(r\) alternating pair tensors satisfies

\[
Dv=(-1)^r v,\qquad Jv=(-1)^r v,
\]

because each two-dimensional alternating tensor transforms by the determinant of its two-by-two matrix. Consequently \(Mv=2v\). The prior alternating-pair construction therefore supplies the natural Catalan-dimensional subspace of the desired eigenspace. Our noncrossing matching choice is a standard realization of this invariant space; no priority is claimed for its existence or dimension independently of the eigenvalue-detection step.

## The remaining implication supplied by the candidate

The exact contribution asserted in the frozen proof is

\[
\ker(M-2I)=\ker(C-I)\cap\ker(C^{\mathsf T}-I).
\]

It excludes additional eigenvalue-two vectors beyond the invariant tensors. The proof uses the separate orthogonal operator

\[
K=\begin{pmatrix}0&-1\\1&0\end{pmatrix}^{\otimes 2r}
\]

and the identity \(MKM=M+2K\). The equality case in the orthogonality bound forces \(Kv=v\); a finite-order averaging identity then gives \(Cv=C^{\mathsf T}v=v\). This is an assertion about the sum \(DJ+JD\), not a direct reading of the individual \(D\)-eigenspaces. I did not find this identity, this equality-case exclusion, or an equivalent statement for Mare's full matrix in the displayed theorem statements and proofs of LaGrange's paper.

The author assessment is therefore that LaGrange must be credited for the underlying Catalan eigenspace constructions, while the complete detection statement still requires the argument supplied here. An independent reviewer should decide whether the paper nonetheless implies that detection by another route. Until that decision and the second nonauthor proof acceptance are recorded, the candidate status remains unchanged.
