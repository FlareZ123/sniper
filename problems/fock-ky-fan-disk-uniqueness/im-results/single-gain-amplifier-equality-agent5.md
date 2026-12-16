# Single-gain equality cases of one-mode amplifier majorization

Agent 5 — 2026-11-30. Companion candidate theorem extending the [Fock Ky Fan equality proof](amplifier-rigidity-agent5.md); independent review and literature priority checks pending. This is not a separate verified original-problem count. In contrast to the disk proof's equality of whole output spectra at all gains, the following theorem needs only one Ky Fan equality at one gain.

Use the Fock normalization, projection \(P_N\) onto the first \(N\) number states, amplifier \(\mathcal A_g\), Weyl displacement \(W_\alpha\), and Kraus operators of the companion manuscript. For a positive compact operator \(X\) let \(s_k(X)=\sum_{j=1}^k\lambda_j(X)\). We invoke the same De Palma–Trevisan–Giovannetti 2016 majorization theorem (Theorem V.3, [arXiv:1511.00293v2](https://arxiv.org/abs/1511.00293)); the proof of equality below is independent of any known equality case.

## Theorem A (rank projections, every index)

For every gain \(g>1\), every rank-\(N\) projection \(P\) with range \(U\), and every integer \(k\ge1\),
\[
 s_k(\mathcal A_g(P))\le s_k(\mathcal A_g(P_N)).
\]
The complete equality conditions are:
* If \(k\le N\), equality holds if and only if the maximal differentiation-invariant subspace
  \[
  U_{\rm inv}=\{f\in U:\ f^{(j)}\in U\text{ for every }j\ge0\}
  \]
  has dimension at least \(k\).
* If \(k>N\), equality holds if and only if \(U=e^{\beta w}\mathbb C[w]_{<N}\) for some \(\beta\in\mathbb C\), equivalently \(P=W_{\overline\beta}P_NW_{\overline\beta}^*\).

Thus any single equality at index \(N+1\) or larger already gives the full Weyl rigidity, whereas the first \(N\) partial sums need not be strict for a non-Weyl input. The distinction is essential: a span of several distinct coherent exponentials is derivative-invariant and attains all first \(N\) partial sums.

## 1. Strict propagation of partial sums through a passive amplifier

On a number-state input \(e_n\), the probability of output number \(m\ge n\) is
\[
 \binom mn p^{n+1}(1-p)^{m-n},\qquad p=1/g.
\]
It is the probability that the \((n+1)\)-st success in independent Bernoulli-\(p\) trials occurs at trial \(m+1\). Consequently for a passive input with decreasing eigenvalues \(x_n\) indexed from 0, the first \(k\) output diagonal elements sum to
\[
 s_k(\mathcal A_g(X))=\sum_{n=0}^{k-1}x_n\Pr(\mathrm{Bin}(k,p)\ge n+1)
 =\sum_{j=1}^k \Pr(\mathrm{Bin}(k,p)=j)s_j(X).
 \tag{1}
\]
The last formula follows by interchanging finite sums. The output is passive, so the diagonal sum is indeed the Ky Fan sum. All \(k\) coefficients in the last expression are strictly positive. In particular, if \(X,Y\) are passive and \(X\prec Y\), then equality at output index \(k\) is equivalent to equality of their input partial sums at every \(1\le j\le k\).

The amplifiers form a multiplicative semigroup, \(\mathcal A_g\circ\mathcal A_h=\mathcal A_{gh}\). Also \(\mathcal A_g(W_\alpha XW_\alpha^*)=W_{\sqrt g\alpha}\mathcal A_g(X)W_{\sqrt g\alpha}^*\). Both identities follow at once from the exact Husimi scaling \(Q_{\mathcal A_g(X)}(w)=g^{-1}Q_X(w/\sqrt g)\) and the Weyl translation rule. For completeness the Husimi symbol determines a bounded operator: its normalized-kernel diagonal, multiplied by \(e^{|w|^2}\), is a locally absolutely convergent power series in \(w,\overline w\), and the coefficients recover all matrix entries in the number basis (Wirtinger derivatives at zero). Thus equality of Husimi functions gives equality of operators.

## 2. Exact plateau multiplicity

Fix \(g>1\), write \(S=g^{-H/2}\), \(q=1-1/g\), and \(V=\ker(I-g\mathcal A_g(P))\). The identity \(g\sum_\ell K_\ell K_\ell^*=I\) gives \(0\le g\mathcal A_g(P)\le I\) and
\[
 f\in V\quad\Longleftrightarrow\quad K_\ell^*f\in U\text{ for every }\ell\ge0
 \quad\Longleftrightarrow\quad a^\ell Sf\in U\text{ for every }\ell\ge0.
\]
The second equivalence uses \(Sa^\ell=g^{\ell/2}a^\ell S\) as bounded operators and \(q>0\). Thus \(SV\subset U_{\rm inv}\). This latter space is finite-dimensional and derivative-invariant; it is a direct sum of spaces \(e^{\beta w}\mathbb C[w]_{<m}\) with distinct \(\beta\), as proved in the companion manuscript. Every such function remains a Fock function when dilated by \(w\mapsto\sqrt g\,w\). Therefore \(S^{-1}\) is defined on \(U_{\rm inv}\), and for \(u\in U_{\rm inv}\), \(S^{-1}u\in V\). We obtain
\[
 SV=U_{\rm inv},\qquad \dim V=\dim U_{\rm inv}.
 \tag{2}
\]
This handles all domains even for an arbitrary finite-rank projection initially not in the domain of the number operator.

The passive rank-\(N\) output has its first \(N\) eigenvalues equal to \(1/g\) (and no other equal eigenvalues at that plateau). This proves the \(k\le N\) assertion in Theorem A.

## 3. Strictness of every index above the input rank

Assume \(s_k(\mathcal A_g(P))=s_k(\mathcal A_g(P_N))\) for some \(k>N\). For any \(1<h<g\), put \(X=\mathcal A_h(P)\), \(Y=\mathcal A_h(P_N)\). By majorization \(X^\downarrow\prec Y=Y^\downarrow\). Apply majorization to the second amplifier of gain \(g/h\), then (1):
\[
 s_k(\mathcal A_g(P))
 \le s_k(\mathcal A_{g/h}(X^\downarrow))
 \le s_k(\mathcal A_{g/h}(Y))
 =s_k(\mathcal A_g(P_N)).
\]
Since the endpoints agree, (1) forces \(s_j(X)=s_j(Y)\) for every \(j\le k\), in particular \(j=N,N+1\), at every smaller gain \(h\).

At \(j=N\), equality and (2) give \(U=U_{\rm inv}\). Write \(U\) as the direct sum of \(r\) distinct exponential-polynomial spaces of total dimension \(N\). If \(r\ge2\), the Gram estimate in Section 5 of the companion manuscript applies: for a fixed \(c>0\) and all sufficiently small \(q=1-1/h>0\),
\[
 \lambda_{N+2}(\mathcal A_h(P))\ge c q/h.
 \tag{3}
\]
In brief, \(\dim(U+a^\dagger U)=N+r\), so choose two independent additional multiplication vectors modulo \(U\); the \(\ell=0,1\) positive Kraus terms give \(N+2\) Gram vectors which converge to independent vectors as \(h\downarrow1\). This estimate uses no differentiation of operator eigenvalues.

But equality at \(j=N+1\) implies equality of the whole remaining trace, since both traces are \(N\). For the passive input, the first \(N\) eigenvalues are \(1/h\), and the next is \(h^{-1}(1-h^{-N})\). Thus
\[
 \sum_{j>N+1}\lambda_j(\mathcal A_h(P))
 =N-N/h-h^{-1}(1-h^{-N})
 =(N+1)q-1+(1-q)^{N+1}
 \le\binom{N+1}{2}q^2,
 \tag{4}
\]
by Taylor's theorem with the second derivative bounded by \(N(N+1)\) on \([0,1]\). Equations (3) and (4) contradict one another as \(q\downarrow0\). Hence \(r=1\), giving the asserted Weyl-displaced space. The converse follows by amplifier covariance. This completes Theorem A.

## Theorem B (arbitrary input spectrum; all indices)

Let \(X\) be any one-mode density operator with eigenvalues \(p_1\ge p_2\ge\cdots\ge0\). Let \(I=\{j\ge1:p_j>p_{j+1}\}\); for \(j\in I\), let \(U_j\) be the canonical span of its first \(j\) eigenvectors and \(P^{X}_j\) its projection. For \(g>1\) and \(k\ge1\), the equality
\[
 s_k(\mathcal A_g(X))=s_k(\mathcal A_g(X^\downarrow))
 \tag{5}
\]
has the following exact characterization.

**Case 1: \(I\cap[1,k-1]=\varnothing\).** With \(j_0=\min I\ge k\), the space \(U_{j_0}\) must contain a differentiation-invariant subspace of dimension at least \(k\). This is sufficient.

**Case 2: \(I\cap[1,k-1]\ne\varnothing\).** There must be a single \(\alpha\in\mathbb C\) such that:
* For every \(j\in I\) with \(j<k\), \(U_j=W_\alpha\operatorname{ran}P_j\).
* For every \(j\in I\) with \(j\ge k\), \(U_j\) contains \(W_\alpha\operatorname{ran}P_k\).

These conditions are sufficient, and do not depend on the gain \(g>1\).

### Proof

The trace-norm convergent positive spectral layer decomposition is \(X=\sum_{j\in I}(p_j-p_{j+1})P_j^X\). Choose a rank-\(k\) projection \(R\) onto top eigenvectors of \(\mathcal A_g(X)\). For every active layer,
\[
 \operatorname{Tr}(R\mathcal A_g(P_j^X))
 \le s_k(\mathcal A_g(P_j^X))
 \le s_k(\mathcal A_g(P_j)).
\]
Multiply by the strictly positive weight \(p_j-p_{j+1}\), sum, and use that the passive outputs share the number basis in decreasing order. The sum of the right-hand side is \(s_k(\mathcal A_g(X^\downarrow))\). Thus (5) holds exactly when every active layer has equality in both inequalities for a common \(R\).

In Case 1 the active layers are all of rank at least \(k\), and equality is exactly that \(R\) lie in their maximal plateau spaces. By (2) their plateau spaces are \(S^{-1}(U_j)_{\rm inv}\), nested in \(j\). A common rank-\(k\) subspace exists exactly when the smallest has dimension at least \(k\), giving the stated condition.

In Case 2, for each \(j<k\) active, Theorem A gives \(U_j=W_{\alpha_j}\operatorname{ran}P_j\). Its amplified output has a strict eigenvalue gap at index \(k\) by the binomial formula (6) in the companion manuscript, which is strictly decreasing after the initial \(j\)-plateau. Its unique maximizing rank-\(k\) subspace is then \(W_{\sqrt g\alpha_j}\operatorname{ran}P_k\). The common \(R\) forces these subspaces to coincide, hence the centers coincide: polynomial-exponential spaces for distinct exponents have zero intersection (the linear-independence argument in the companion manuscript). Fix the common center \(\alpha\). For all remaining active \(j\ge k\), the common \(R\) must lie in their maximal plateaux. Under \(S\), its range is exactly \(W_\alpha\operatorname{ran}P_k\), a derivative-invariant space; (2) shows the required condition is precisely its inclusion in \(U_j\). Conversely, these same common spaces produce equality in every active layer. All trace sums converge because \(\sum_j j(p_j-p_{j+1})=1\).

**Corollary.** For every \(g>1\), \(\mathcal A_g(X)\) and \(\mathcal A_g(X^\downarrow)\) are isospectral if and only if \(X=W_\alpha X^\downarrow W_\alpha^*\) for some \(\alpha\). Indeed, equality at all indices forces for each active \(j\) a displaced number space by taking \(k=j+1\). Nestedness forces the center to be common (distinct exponents have zero intersection), and recombine the spectral layers. The converse follows from amplifier covariance. In particular if \(X\) has finite rank \(N\), equality at any \(k>N\) suffices for this global conclusion. For infinite rank the statement uses all indices; no unwarranted finite-index rigidity is claimed.

## Status

Candidate companion to Zhang's open Fock equality problem. The earlier theorem of De Palma et al. establishes majorization, not this equality classification. A scoped search for one-mode amplifier passive-state equality/majorization on 2026-11-30 did not identify this full characterization. This is not exhaustive novelty evidence. Key review points: strictly positive binomial coefficients in (1), the semigroup propagation, and the precise plateau correspondence (2). The classification of single Ky Fan equality allows many non-Weyl states when the comparison index is no larger than the input rank. No new verified-original-problem count.
