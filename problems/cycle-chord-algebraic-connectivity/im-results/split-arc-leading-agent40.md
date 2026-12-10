# Exact cubic deficit for boundedly perturbed and split parity-tree marks

Agent 40, 2026-12-10. Author-level analytic result; independent review and external priority pending. The theorem extends the equally spaced framework of Pérez Alvaro–Shen, arXiv:2612.13631v1, Thm. 5.1. It is not a claim that the unrestricted finite problem is solved.

## Theorem

Fix $k\ge2$, put $N=2k$, and take a sequence of orders $n=Nm$ tending to infinity (here $m=n/N$ need not be integral; fix a residue of $n$ modulo $N$). Around each nominal mark $jm$ place a nonempty finite cluster of integer vertices whose offsets are fixed along the sequence. Include every cycle vertex between the leftmost and rightmost endpoint of a cluster. The resulting local graph $J$ consists of the short internal cluster paths and the $N-2$ new chords, with their endpoints inside the clusters. Suppose that the chord graph obtained by contracting each cluster is a tree on each parity class, with no chords between the classes. Thus $J$ has exactly two connected components. Write $P=|V(J)|$, $L=L_J$, and $L^+$ for its Moore–Penrose inverse. The $N$ remaining long arcs have lengths $\ell_j=m+\delta_j$, with fixed $\delta_j$ and
\[
\sum_j\delta_j=N-P.
\]
Let $H$ be the $N$ by $P$ matrix whose $j$th row is $e_{a_j}^T+e_{b_j}^T$, for the two endpoints of long arc $j$. Let $\Pi$ be orthogonal projection in arc space onto $\mathbf1^\perp$, and define the symmetric operator on this subspace
\[
M=\left.\Pi\bigl(\operatorname{diag}(\delta_j)+H L^+H^T\bigr)\Pi\right|_{\mathbf1^\perp}.
\]
Then the cubic deficit has the exact limit
\[
\boxed{\lim_{n\to\infty}
\frac{n^3}{16\pi^2 k^3}
\left(2-2\cos(2\pi k/n)-\lambda_2(L_{C_n+\mathrm{chords}})\right)
=\max(0,\lambda_{\max}(M)).}
\]
The right side is strictly positive by the uniform even-chord cubic lower bound in the problem dossier (the next note also gives an explicit uniform constant). When clusters are unsplit, $P=N$, $\sum\delta_j=0$, and $H=I+$ cyclic successor. For $\delta=0$, the nonzero eigenvalues of $H L^+H^T$ on arc mean-zero space are exactly the generalized eigenvalues of $(2I+A,L)$ on the vertex parity-mean-zero subspace; thus this recovers the source coefficient. The theorem allows arbitrary fixed integer perturbations, including arc lengths whose individual first Dirichlet eigenvalues fall below the test threshold.

## Proof by exact inertia

Take any fixed real $c>0$ not equal to a $\delta_j$ or an eigenvalue of $M$. Define
\[
\theta=\pi/m-\pi c/m^2,\qquad \lambda=2-2\cos\theta.
\]
For large $m$ this is positive. Eliminate the interior vertices of the long arcs from the real symmetric matrix $L_{C_n+\mathrm{chords}}-\lambda I$. Each interior Dirichlet block is invertible: its eigenvalues are $2\cos\theta-2\cos(h\pi/\ell_j)$, $1\le h<\ell_j$. Since $\ell_j\theta=\pi+\pi(\delta_j-c)/m+O(m^{-2})$, that block has exactly one negative eigenvalue if $\delta_j>c$ and none otherwise. Let $D=\operatorname{diag}(c-\delta_j)$; the eliminated blocks have altogether $\nu_-(D)$ negative eigenvalues.

For each long arc with endpoints $a,b$ and length $\ell$, the unique stationary interpolation is
\[
x_s=\frac{\sin((\ell-s)\theta)x_a+\sin(s\theta)x_b}{\sin(\ell\theta)}.
\]
Thus the Schur complement on local vertices is
\[
S=L+(1-\cos\theta)(D_{\rm inc}-2I)
+\sin\theta\sum_j\left[
\cot(\ell_j\theta)(e_{a_j}e_{a_j}^T+e_{b_j}e_{b_j}^T)
-\csc(\ell_j\theta)(e_{a_j}e_{b_j}^T+e_{b_j}e_{a_j}^T)
\right],
\]
where $D_{\rm inc}$ is diagonal with the number of incident long-arc ends. To see the diagonal term explicitly, the original endpoint contribution from one arc after elimination is $1-\sin((\ell-1)\theta)/\sin(\ell\theta)=1-\cos\theta+\sin\theta\cot(\ell\theta)$, and each local vertex has the original shift $-\lambda$. This formula also covers endpoints incident to zero, one, or two long arcs.

The entrywise limit is
\[
S_0=L-H^T D^{-1}H.
\]
Let $\sigma$ be $+1$ on the even component of $J$ and $-1$ on the odd component. Then $L\sigma=H\sigma=0$. On this special direction the finite matrix has a positive, smaller-order correction. Indeed, $\cot x+\csc x=\cot(x/2)$ and the long arcs join opposite signs, so $S\sigma=O(m^{-2})$ entrywise, and
\[
\sigma^T S\sigma
=2\sin\theta\sum_j\cot(\ell_j\theta/2)+(1-\cos\theta)(2N-2P)
=\frac{\pi^2}{m^2}\left[\sum_j(c-\delta_j)+N-P\right]+O(m^{-3})
=\frac{\pi^2Nc}{m^2}+O(m^{-3}).
\]
Here the identity $\sum\delta_j=N-P$ follows because the cluster paths have altogether $P-N$ cycle edges. This cancellation is essential for split clusters; simply treating their endpoints as coincident would miss the diagonal correction.

We now compute the combined inertia of $D$ and $S_0|_{\sigma^\perp}$. Consider the symmetric block matrix on local $\sigma^\perp$ and all arc coordinates
\[
\mathcal B=\begin{pmatrix}L|_{\sigma^\perp}&H^T\\H&D\end{pmatrix}.
\]
The lower-right Schur complement gives inertia equal to that of $D$ plus that of $S_0|_{\sigma^\perp}$. Alternatively eliminate the positive definite block of $L$ on $(\ker L)^\perp$, leaving the one-dimensional space $\ker L\cap\sigma^\perp$ and arc space, with arc matrix $D-HL^+H^T$. A nonzero generator $\tau$ of this remaining local kernel has $H\tau=\alpha\mathbf1$ with $\alpha\ne0$: take the projection of the local constant vector onto $\sigma^\perp$, noting $H\sigma=0$ and $H\mathbf1=2\mathbf1$. The block on $\tau$ and the arc constant direction is of form $\left(\begin{smallmatrix}0&a\\a&b\end{smallmatrix}\right)$ with $a\ne0$, hence has one positive and one negative eigenvalue and no zero. Its inverse has lower-right entry zero. The coupling to the remaining arc space is only through the arc-constant coordinate, so this second Schur complement leaves exactly the compression of $D-HL^+H^T$ to arc mean-zero space, i.e. $cI-M$. Therefore
\[
\nu_-(D)+\nu_-(S_0|_{\sigma^\perp})=1+\nu_-(cI-M),
\]
and $S_0|_{\sigma^\perp}$ is nonsingular because $D$ and $cI-M$ are nonsingular.

For large $m$, the restriction of $S$ to $\sigma^\perp$ is invertible with the same inertia and bounded inverse. Its coupling to the $\sigma$ direction is $O(m^{-2})$. The scalar Schur complement there is positive, by the strictly positive $m^{-2}$ leading term computed above and an $O(m^{-4})$ correction. Hence the full shifted graph matrix has exactly
\[
\nu_-(L_{C_n+\mathrm{chords}}-\lambda I)=1+\#\{\mu\in\operatorname{spec}(M):\mu>c\}
\]
negative eigenvalues for every such $c$ and all sufficiently large $m$.

When $c>\max(0,\lambda_{\max}(M))$, only the zero graph eigenvalue lies below the threshold. When $0<c<\lambda_{\max}(M)$, at least two graph eigenvalues lie below it. The graph interlacing upper bound is $2-2\cos(\pi/m)$. Comparing these thresholds with arbitrary fixed $c$ on either side proves the limit, because
\[
2-2\cos(\pi/m)-\lambda=\frac{2\pi^2 c}{m^3}+O(m^{-4})
=\frac{16\pi^2 k^3 c}{n^3}+O(n^{-4}).
\]
The same argument covers $\lambda_{\max}(M)\le0$ by squeezing between every positive $c$ and the interlacing bound. No assumption of positive interior blocks or of simple leading eigenvalues is used.

## Strict improvement over every equally spaced placement for four chords

Take $k=3$, $N=6$, integer $m$, two parity stars centered at marks 0 and 1, and unsplit arc offsets
\[
\delta=(1,0,-1,0,0,0).
\]
Thus the six arc lengths are $m+1,m,m-1,m,m,m$ and the new chords are $0$ to $2,4$ and $1$ to $3,5$ in mark indices. They are distinct non-cycle edges for $m$ large. The previous [equal-spacing theorem](two-star-optimality-agent40.md) gives minimum equal-spacing coefficient $(3+\sqrt5)/2>5/2$. Here the new coefficient is strictly below $12/5$. For an exact certificate let $X$ have columns $e_i-e_5$, $0\le i<5$, a basis of arc mean-zero space. A direct rational inversion of the two star Laplacians gives
\[
5X^T((12/5)I-\operatorname{diag}\delta-HL^+H^T)X=
\begin{pmatrix}
14&7&7&7&12\\
7&14&2&7&12\\
7&2&14&2&12\\
7&7&2&9&7\\
12&12&12&7&19
\end{pmatrix}.
\]
For example each parity block of $L^+$, in center-first order, is
\[
\frac19\begin{pmatrix}2&-1&-1\\-1&5&-4\\-1&-4&5\end{pmatrix}.
\]
The integer matrix's leading principal minors are $14,147,1512,6405,4407$, all positive. Sylvester's criterion proves the strict upper bound. [Lean certificate](Offset40.lean) kernel-checks the exact recursive cofactor values, positivity and rational comparison; the matrix construction, spectral theorem and Sylvester criterion are established analytically, not fully formalized. The coefficient is numerically $2.33941369676426$ (largest root of $6x^5-32x^4+54x^3-26x^2-6x+3$), but the improvement does not rely on that numerical root.

Consequently even for $n$ divisible by $6$, the source's equally spaced construction is **not** asymptotically optimal at the first nonzero correction for $p=4$. This is an explicit strict asymptotic comparison, not a finite numerical conjecture. The exact unrestricted coefficient and finite optimizer still require controlling other placements.

## Corroboration

The accompanying script generates 210 fixed split-cluster patterns, with random short path widths and chord endpoints, and checks the predicted inertia at two thresholds against the actual finite Schur matrix for $m=10000$. All 420 comparisons passed with seed 40817. This is floating-point corroboration; the proof above is analytic and covers all fixed patterns. The exact four-chord certificate is separate.
