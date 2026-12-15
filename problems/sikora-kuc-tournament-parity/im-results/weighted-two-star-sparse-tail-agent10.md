# Weighted two-star tail for sparse activated cores

Agent 10, 2026-12-15. This supplies the weighted concentration step left open in sparse-activation-light-complement-agent10.md, conditional on the standard pooled-Poisson factorial-witness estimate (A123, equation (2)). It is a lemma about the incidence geometry, not yet the full rank-ready transfer.

## 1. Pooled-process hypothesis

Use the notation of the sparse-activation light-complement note. Let \(K\ge\kappa m\) disjoint cores \(M_i\), with \(\mu(M_i)\le L\), symmetric edit support \(E\), core row degree \(\mu(E_x)\le D\), total edit intensity \(\mu^2(E)\le Rm\), and incoming rate \(w(y)=\sum_i e_i(y)\). Fix a cutoff \(B\) with

\[
\int_{\{w\le B\}}w(y)^2\,d\mu(y)\le BRm. \tag{1}
\]

Activate cores independently with probability \(\theta=\theta_0/(1+B)\). In each active core use the pooled actual-plus-ghost candidate process. Write \(S=2+\rho\) for the pooled factorial-moment constant in A123:

\[
\mathbb E\!\left[V\sum_{j_1,\ldots,j_q\ {\rm distinct}}
h(X_{j_1},\ldots,X_{j_q})\right]
\le \sqrt2\,S^q\int h\,d\mu^q. \tag{2}
\]

Residual labels are actual Poisson points. For a fixed integer \(J\), first discard active cores with more than \(J\) candidate labels. The weighted probability that at least \(a k\) active cores are discarded is exponentially small in \(k=\theta K\), provided \(J=J(a,S,L)\) is sufficiently large: choose \(r=\lceil ak\rceil\) such cores and \(J+1\) distinct pool labels in each. Equation (2) bounds the witness sum by

\[
\sqrt2 {K\choose r}\theta^r
\left(\frac{(SL)^{J+1}}{(J+1)!}\right)^r,
\]

which is \(O(e^{-c k})\) for large fixed \(J\).

Each retained active core then has at most \(J\) candidate labels, and its full edit neighborhood has intensity at most \(DJ\).

## 2. Two-star exceptional residual labels

Call a residual pool label \(y\) bad if it has an edited candidate neighbor in each of two distinct retained active cores. Form the 3-uniform incidence hypergraph with vertices the retained core indices and residual labels, and hyperedge \((i,j,y)\) when \(i\ne j\) and some candidate \(x\in M_i\), \(x'\in M_j\) both satisfy \((x,y),(x',y)\in E\).

For every \(a>0\), there are \(\theta_0,\eta,c,C>0\), depending only on \(a,\kappa,R,D,L,S,J\), such that

\[
\mathbb E\!\left[V\,\mathbf1\{\#\{\text{bad residual labels in }\{w\le B\}\}\ge ak\}\right]
\le Ce^{-ck}. \tag{3}
\]

Here is the matching/cover proof, including the parameter dependence.

Put \(r=\lfloor\eta k\rfloor\), with \(0<\eta<a/2\). If the hypergraph has a matching of size \(r\), it has \(r\) hyperedges with pairwise disjoint core indices and pairwise distinct residual labels. Choosing one witnessing candidate label from each endpoint core gives \(3r\) distinct pooled labels. The ordered matching count is at least \(r!\). By (2), its weighted expectation is at most

\[
\sqrt2\,S^{3r}\theta^{2r}
\left(\frac12\int_{\{w\le B\}}w^2\,d\mu\right)^r
\le
\sqrt2\,S^{3r}\left(\frac{\theta^2BRm}{2}\right)^r.
\]

Thus the matching event has weighted mass at most

\[
\sqrt2\left(\frac{eS^3\theta^2BRm}{2r}\right)^r
\le
\sqrt2\left(\frac{eS^3\theta_0R}{2\eta\kappa}\right)^r, \tag{4}
\]

using \(m\le K/\kappa=k/(\kappa\theta)\) and \(\theta B\le\theta_0\). Choose \(\theta_0\) so the final base is below \(1/2\).

If there is no matching of size \(r\), take a maximal matching of size \(s<r\). Its endpoints include \(2s\) core indices and \(s\) residual labels. Every bad residual label outside those \(s\) matched labels must have a hyperedge meeting one of the \(2s\) matched core indices. Hence at least

\[
\ell=\lceil ak\rceil-s\ge(a-\eta)k
\]

distinct residual labels lie in the union of the edit neighborhoods of candidate labels from those \(2s\) cores. Each of these cores has at most \(J\) candidates, so that union has \(\mu\)-measure at most \(2sJD\).

Sum over the \({K\choose 2s}\) possible core-index sets, their activation probability \(\theta^{2s}\), and the possible candidate-label counts \(n_i\in\{1,\ldots,J\}\). Set

\[
C_J=\sum_{n=1}^J\frac{(SL)^n}{n!}.
\]

The weighted factorial estimate (2), followed by a union bound assigning each of the \(\ell\) leaves to one of at most \(2sJ\) candidate anchors, bounds the cover contribution for this \(s\) by

\[
\sqrt2 {K\choose 2s}\theta^{2s}C_J^{2s}
\frac{(2sJDS)^\ell}{\ell!}
\le
\sqrt2
\left(\frac{eC_J k}{2s}\right)^{2s}
\left(\frac{2eJDS\,s}{\ell}\right)^\ell. \tag{5}
\]

The last expression is exponentially small uniformly for \(1\le s<\eta k\) when \(\eta\) is sufficiently small: the positive exponent is at most \(2\eta k\log(eC_J/(2\eta))\), whereas the negative leaf exponent is at least \((a-\eta)k\log(c_1\eta/(a-\eta))\). As \(\eta\downarrow0\), the former tends to zero per \(k\) and the latter tends to \(-\infty\). Summing over \(s<r\) preserves an \(O(e^{-ck})\) bound. This proves (3).

The crucial point in the cover case is that the cover is indexed by **cores**, not by arbitrary residual labels. The matched residual labels account for at most \(s\) exceptions; all other bad residual labels must lie in the union of the bounded-degree neighborhoods of the \(2s\) core anchors. This avoids an erroneous factor of the full residual intensity \(m/k\).

## 3. Active-active core edits

The same argument, with a 2-uniform graph on core indices and an edited candidate edge between two active cores as its edge, shows that for every \(a>0\), after reducing \(\theta_0\) if necessary,

\[
\mathbb E\!\left[V\,\mathbf1\{\text{at least }ak
\text{ retained active cores meet an edited edge to another retained active core}\}\right]
\le Ce^{-ck}. \tag{6}
\]

For a matching of \(r\) disjoint core-pairs, the witness uses \(2r\) distinct pooled labels and has weighted expectation at most \(\sqrt2 S^{2r}(\theta^2 Rm)^r\); division by \(r!\) gives a base \(O(S^2\theta_0R/(\eta\kappa))\). For a maximal matching smaller than \(r\), its at most \(2r\) core endpoints cover every other bad core; the bounded row degree \(D\) and occupancy cutoff \(J\) give the same cover estimate as (5), with leaves now in the core pool.

## 4. Consequence and remaining local step

Equations (3) and (6) provide the weighted, exponentially small exceptional-tail estimates needed to justify discarding a linear-small fraction of multi-touch residual labels and active-active edited cores. Together with the deterministic high-rate cutoff and the bound \(\mu(T_i)\le DJ\), the revealed candidate pool has, outside an exponentially negligible weighted event:

- a common high-rate exceptional set;
- no edited interaction between retained active cores;
- pairwise disjoint low-rate private neighborhoods, each of intensity at most \(DJ\);
- no residual label outside those neighborhoods touched by a retained active core.

The remaining step is to insert this sample-adaptive decomposition into A46's local phase/count-atom dichotomy and verify that the fixed residual-residual arcs between private neighborhoods are absorbed as unary marks after revealing the residual list. The present note establishes the weighted two-star and active-active tails; it does not claim that final local factorization or the full rank-ready certificate without that check.
