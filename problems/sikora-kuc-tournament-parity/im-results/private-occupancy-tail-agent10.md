# Weighted private-neighborhood occupancy tail

Agent 10, 2026-12-15. This supplies the bounded-private-row truncation used by conditional-factorization-agent10.md. The proof uses A123's pooled factorial-witness estimate directly; it does not condition the weighted event on the core pool.

Assume the setup of the sparse-activation notes. Retain only active cores with at most \(J_0\) candidate labels. For each retained core \(i\), let \(B_i\) be its residual private neighborhood after removing all multi-touch labels. These \(B_i\) are pairwise disjoint, and the core row bound gives \(\mu(B_i)\le DJ_0\). Put \(Q=DJ_0\), and write \(S=2+\rho\) for the pooled factorial-witness constant in A123 equation (2).

For a retained core with \(n_i\in\{1,\ldots,J_0\}\) candidate anchors, the event that it has \(q\) distinct private residual labels is witnessed by:
- the \(n_i\) distinct candidate labels in that core;
- the \(q\) distinct residual labels;
- for each residual label, an edited edge to at least one of the \(n_i\) anchors.

The integral over the anchor locations is at most \(L^{n_i}\). By the row bound, the integral for each residual leaf is at most \(n_iD\). The ordered factorial-witness estimate, divided by \(n_i!q!\) for the permutations of anchors and leaves, therefore gives the per-core factor

\[
a_q
=\sum_{n=1}^{J_0}\frac{(SL)^n}{n!}\frac{(SnD)^q}{q!}
\le
C_{J_0}\frac{(SJ_0D)^q}{q!},
\qquad
C_{J_0}:=\sum_{n=1}^{J_0}\frac{(SL)^n}{n!}. \tag{1}
\]

For several distinct cores, the witness labels are distinct: the core anchors lie in disjoint cores and the private residual sets are disjoint. The single global \(\sqrt2\) in A123's estimate is therefore retained, rather than multiplied once per core. Activation contributes one factor \(\theta\) per selected core.

Let
\[
R_{\rm priv}=\sum_{i\text{ retained}}q_i\mathbf1_{\{q_i>J_1\}},
\]
the total number of private residual constraints in overfull private neighborhoods. For any \(t>1\), expand
\[
t^{R_{\rm priv}}
=\prod_i\left(1+(t^{q_i}-1)\mathbf1_{\{q_i>J_1\}}\right)
\le
\prod_i\left(1+t^{q_i}\mathbf1_{\{q_i>J_1\}}\right).
\]
Using (1), the pooled factorial-witness estimate, and summing over subsets of activated cores gives

\[
\mathbb E[V\,t^{R_{\rm priv}}]
\le
\sqrt2\left(1+\theta A_{J_1}(t)\right)^K, \tag{2}
\]
where
\[
A_{J_1}(t)
=C_{J_0}\sum_{q\ge J_1+1}\frac{(tSJ_0D)^q}{q!}. \tag{3}
\]

Since \(K\theta=k\),

\[
\mathbb E[V\,\mathbf1_{\{R_{\rm priv}\ge hk\}}]
\le
\sqrt2\,t^{-hk}\exp\!\left(kA_{J_1}(t)\right). \tag{4}
\]

For any fixed \(h>0\), take \(t=2\) and then choose \(J_1\) so large that \(A_{J_1}(2)<h\log 2/2\). Equation (4) is then \(O(e^{-c k})\). In particular, both the number of overfull private neighborhoods and the **total number of private residual constraints** discarded by truncating at \(J_1\) have exponentially small weighted tails.

The argument is uniform over the core activation pattern and uses only \(D,J_0,L,S\). The key point is that private neighborhoods are disjoint after the two-star deletion, so the residual leaves in distinct core witnesses are distinct.
