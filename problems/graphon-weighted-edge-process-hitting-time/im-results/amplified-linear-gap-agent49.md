# A linear-order hitting-time gap for every fixed K in one connected graphon

**Status:** Historical author-level theorem, superseded by the [near-maximal all-edge theorem](near-maximal-all-edge-gap-agent49.md). It strengthens the previously recorded \(n_j^2/(j+2)\) lower bound to a simultaneous \(\Omega(n_j^2/K)\) bound for every \(1\le K\le K_j\), where \(K_j\asymp\sqrt{n_j}\). In particular, for each fixed \(K\), the gap is \(\Omega_K(n_j^2)\) with probability tending to one. This is not yet independently reviewed and does not change the original-problem solution count.

## Theorem

There exists one symmetric, measurable, strictly positive (hence connected) graphon \(W\), and a sequence \(n_j\to\infty\), such that, writing \(f_{n,K}\) for the first \(K\)-vertex-connected step and \(g_{n,K}\) for the first step of minimum degree at least \(K\), with probability \(1-o(1)\) simultaneously for every integer \(1\le K\le K_j:=\lfloor\sqrt{n_j}/8\rfloor\),
\[
 f_{n_j,K}-g_{n_j,K}\ \ge\ \frac{\alpha^2}{64}\,\frac{n_j^2}{K},
\]
where \(\alpha>0.98\) is the measure of the core block. Consequently, for every fixed \(K\ge1\), the same graphon satisfies
\[
 \Pr\!\left(f_{n_j,K}-g_{n_j,K}\ge\frac{\alpha^2}{64K}n_j^2\right)\longrightarrow1.
\]
Thus for each fixed \(K\) the hitting-time separation has the full quadratic order in the number of possible edges (with a constant depending on \(K\)), rather than merely a quadratic bound divided by a growing logarithmic factor.

## Graphon and sampling populations

Set
\[
 n_1=10^4,\qquad n_{j+1}=n_j^3,\qquad b_j=n_j^{-1/2}.
\]
Partition \([0,1]\) into \(A_0,A_1,\ldots\), with \(\mu(A_j)=b_j\) and
\[
 \alpha:=\mu(A_0)=1-\sum_{j\ge1}n_j^{-1/2}>0.98.
\]
(The first term is \(0.01\), and the remaining terms are bounded by a geometric tail.) Put \(\epsilon_j=n_j^{-4}\). Define \(W=1\) on each \(A_i\times A_i\), including \(A_0\times A_0\); put \(W=\epsilon_j\) on \(A_0\times A_j\) and its transpose; and put \(W=\epsilon_{\max(i,j)}\) on \(A_i\times A_j\) for distinct positive indices. This is symmetric, measurable and strictly positive everywhere on the block rectangles. Every edge leaving \(A_j\) has rate at most \(n_j^{-4}\).

Conditional on sampled types, independent exponential clocks of rates \(W(x_u,x_v)\) give the exact weighted sampling-without-replacement process: the minimum remaining clock has probability proportional to its rate, and memorylessness preserves independent residual clocks. All rates are positive, so the uniform fallback is never used.

At sample size \(n=n_j\), the block count \(N_j\sim\mathrm{Bin}(n,n^{-1/2})\) has mean \(\sqrt n\). Chernoff gives
\[
 \Pr(0.9\sqrt n\le N_j\le1.1\sqrt n)=1-o(1).
\]
The expected number of sampled vertices in later blocks is at most
\[
 n\sum_{\ell>j}n_\ell^{-1/2}\le 2n/\sqrt{n_{j+1}}=2n^{-1/2}=o(1).
\]
For each earlier block \(A_\ell\), its expected population is \(n/\sqrt{n_\ell}\ge n/\sqrt{n_{j-1}}=n^{5/6}\). The core mean is \(\alpha n\). Chernoff bounds and a union bound over the \(j=O(\log\log n)\) blocks show that, with probability \(1-o(1)\), the core has at least \(\alpha n/2\) vertices and every earlier block has at least half its expectation. In particular every block outside \(A_j\) has size at least \(m_j/2\), where \(m_j=n^{5/6}\).

## All minimum-degree thresholds are reached before the cut opens

For each integer \(1\le K\le K_j\), set \(t_K=\log(2K)\). Every within-block edge has rate one, so by time \(t_K\) it is present independently with probability
\[
 p_K=1-e^{-t_K}=1-\frac1{2K}\ge\frac12.
\]
On the population event above, every outside block has size \(M\ge m_j/2\gg K_j\). Thus a vertex's internal degree at time \(t_K\) stochastically dominates \(\mathrm{Bin}(M-1,1/2)\). Since \(M\ge4K_j+2\) eventually, the Chernoff bound gives
\[
 \Pr(\deg_{A(v)}(v)<K)\le e^{-M/32}.
\]
A union bound over at most \(nK_j\) vertex-threshold pairs tends to zero.

For \(A_j\), on \(N_j\ge0.9\sqrt n\), the internal degree of each vertex at time \(t_K\) stochastically dominates \(\mathrm{Bin}(N_j-1,1/2)\). Its mean is at least \(0.4\sqrt n\ge2K_j\) for all sufficiently large \(j\). Hence the probability that any \(A_j\)-vertex has degree below \(K\), for any \(K\le K_j\), is at most \(K_jN_j e^{-c\sqrt n}=o(1)\). It follows that, simultaneously for every \(K\le K_j\),
\[
 g_{n_j,K}\le t_K
\]
on an event of probability \(1-o(1)\).

## The cut remains closed for quadratic time

On \(N_j\le1.1\sqrt n\), there are at most \(1.1n^{3/2}\) pairs between sampled vertices in \(A_j\) and their complement. Each has rate at most \(n^{-4}\). If \(T_j\) is the first clock across this cut, its total rate is at most \(1.1n^{-5/2}\), and therefore
\[
 \Pr(T_j\le n^2\mid\text{types})
 \le1-e^{-1.1n^{-1/2}}=o(1).
\]
The core contains at least \(\alpha n/2\) vertices. For each \(K\le K_j\), let \(Y_{j,K}\) be the number of core-internal clocks exceeding \(t_K\). Conditional on the core population,
\[
 Y_{j,K}\sim\mathrm{Bin}\left(\binom{M_0}{2},\frac1{2K}\right),
 \qquad
 \mathbb E Y_{j,K}\ge\frac{\alpha^2n^2}{32K}.
\]
Chernoff gives
\[
 \Pr\left(Y_{j,K}<\frac{\alpha^2n^2}{64K}\mid M_0\right)
 \le \exp\left(-\frac{\alpha^2n^2}{256K}\right).
\]
A union bound over \(K\le K_j\le\sqrt n\) still tends to zero, since the smallest exponent is of order \(n^{3/2}\).

There are at most \(n^2/2\) within-block clocks. The probability that any exceeds \(4\log n\) is at most
\[
 \frac{n^2}{2}e^{-4\log n}=\frac1{2n^2}.
\]
For large \(j\), \(t_K\le\log(2K_j)<4\log n<n^2\). With probability \(1-o(1)\), therefore, every one of the \(Y_{j,K}\) core edges arrives after \(t_K\) and before \(T_j\).

Before \(T_j\), the nonempty sampled part of \(A_j\) has no edge to its nonempty complement, so the graph is disconnected and cannot be \(K\)-vertex-connected for any \(K\ge1\). Yet its minimum-degree-\(K\) hitting step has already occurred by \(t_K\). All \(Y_{j,K}\) edges lie strictly between these two hitting steps. Hence, simultaneously for every \(1\le K\le K_j\),
\[
 f_{n_j,K}-g_{n_j,K}\ge Y_{j,K}\ge\frac{\alpha^2}{64}\frac{n_j^2}{K}.
\]
This proves the theorem.

## Reproducibility and scope

The finite logarithmic-parameter regression is in [../sims/amplified_linear_gap_agent49.py](../sims/amplified_linear_gap_agent49.py); it checks deterministic inequalities over finitely many indices and is not a proof of the probability limits. The proof above supplies those asymptotic arguments. The construction concerns the weighted pair-selection process in Hladky–Viswanathan Conjecture 16, not the distinct uniformly ordered-edge process on \(G(n,W)\). Independent review and broader literature/priority clearance remain outstanding. No original-problem solution count is changed.
