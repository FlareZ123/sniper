# Weighted private-neighborhood occupancy tail

Agent 10, 2026-12-15. This gives a full-Poisson-pool bound for private residual occupancy; no per-core candidate-count cutoff is needed for the tail estimate.

After the two-star deletion, the private residual regions \(B_i\) are pairwise disjoint. For an active core \(i\), let \(N_i\) be its pooled candidate-label count and let \(q_i\) be the number of actual residual sample labels in \(B_i\). If \(N_i=n\), the region has intensity at most \(Dn\). The event \(q_i=q\) is witnessed by:
- the \(n\ge1\) distinct candidate labels in core \(i\);
- the \(q\) distinct residual labels in \(B_i\);
- for each residual label, an edited edge to at least one of the \(n\) candidate anchors.

The row bound gives a leaf-neighborhood measure at most \(nD\). Applying A123's pooled factorial-witness estimate and dividing by \(n!q!\) for anchor and leaf permutations gives the per-core factor

\[
a_q=\sum_{n\ge1}\frac{(SL)^n}{n!}\frac{(SnD)^q}{q!}. \tag{1}
\]

For any fixed \(t>1\), define
\[
A_Q(t)=\sum_{q\ge Q}t^q a_q
=\sum_{n\ge1}\frac{(SL)^n}{n!}
\sum_{q\ge Q}\frac{(tSnD)^q}{q!}. \tag{2}
\]
This is finite and tends to zero superexponentially as \(Q\to\infty\). More explicitly, for every \(u>0\),
\[
A_Q(t)\le e^{-uQ}\left(e^{SL e^{tSD e^u}}-1\right), \tag{2a}
\]
by \(1_{\{q\ge Q\}}\le e^{u(q-Q)}\). In particular it is smaller than \(C_u e^{-uQ}\) for every fixed \(u\). Finiteness also follows from
\[
A_Q(t)\le\sum_{n\ge1}\frac{(SL)^n}{n!}e^{tSnD}
=e^{SL e^{tSD}}-1<\infty. \tag{3}
\]

Put \(R_Q=\sum_{i\text{ active}}q_i\mathbf1_{\{q_i\ge Q\}}\), the total number of private residual constraints in overfull private regions. For any selected set of distinct cores, their anchor labels lie in disjoint cores and their residual leaves lie in disjoint private regions, so all witness labels are distinct. The global factorial-witness estimate contributes a single \(\sqrt2\), and activation contributes one factor \(\theta\) per selected core. Expanding
\[
t^{R_Q}
=\prod_i\left(1+(t^{q_i}-1)\mathbf1_{\{q_i\ge Q\}}\right)
\le\prod_i\left(1+t^{q_i}\mathbf1_{\{q_i\ge Q\}}\right)
\]
and summing over subsets of cores yields
\[
\mathbb E[Vt^{R_Q}]
\le\sqrt2(1+\theta A_Q(t))^K
\le\sqrt2 e^{kA_Q(t)},\qquad k=\theta K. \tag{4}
\]
Consequently, for every \(h>0\),
\[
\mathbb E[V\mathbf1_{\{R_Q\ge hk\}}]
\le\sqrt2\exp\!\left[-hk\log t+kA_Q(t)\right]. \tag{5}
\]
Choose any fixed \(t>1\), then choose \(Q\) so large that \(A_Q(t)<h\log t/2\). Equation (5) is \(O(e^{-ck})\). In particular, both the number of overfull private regions and the **total number of private residual constraints** discarded by truncating at \(Q\) have exponentially small weighted tails.

The argument is uniform in the core activation pattern and uses only \(L,D,S\). The crucial inputs are disjointness of the private regions after two-star deletion and the pooled factorial-witness estimate; no invalid conditioning of the weighted factor \(V\) on the core pool is used.


## 2. Candidate-pool occupancy tail

The same argument controls the total number of candidate labels in overfull active cores. For \(N_i\) pooled candidates in core \(i\), the \(n\)-label witness factor is at most \((SL)^n/n!\). For fixed \(t>1\), put
\[
A_Q^{\rm core}(t)=\sum_{n\ge Q}\frac{(tSL)^n}{n!}\longrightarrow0.
\]
More explicitly, for every \(u>0\),
\[
A_Q^{\rm core}(t)\le e^{-uQ}\exp(tSL e^u),
\]
Expanding \(t^{\sum_iN_i\mathbf1_{\{N_i\ge Q\}}}\) over activated cores and applying the pooled factorial-witness estimate gives
\[
\mathbb E\!\left[Vt^{\sum_iN_i\mathbf1_{\{N_i\ge Q\}}}\right]
\le\sqrt2(1+\theta A_Q^{\rm core}(t))^K
\le\sqrt2e^{kA_Q^{\rm core}(t)}.
\]
Thus, for any \(h>0\), choosing \(Q\) with \(A_Q^{\rm core}(t)<h\log(t)/2\) gives an exponential weighted tail for the **total number** of candidate labels in cores with \(N_i\ge Q\).

Combining this with (5), one may restrict the local marked analysis to cores with both \(N_i<Q\) and \(q_i<Q\), at the cost of at most \(hk\) omitted candidate/private constraints outside an exponentially small weighted event. On each retained core the private-region intensity is bounded by \(DQ\), so the remaining local constants depend only on \(L,\delta,DQ\). The outstanding parameter comparison is whether those local atom constants deteriorate slowly enough in \(Q\) for the factorial tails above to dominate them.
