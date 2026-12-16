# Almost all edge steps separate minimum degree from connectivity

**Status:** New author-level theorem, not yet independently reviewed. A single strictly positive connected graphon has a subsequence on which, with probability \(1-o(1)\), at least an \(\alpha^2-o(1)\) fraction of *all possible edges* are inserted between the minimum-degree-\(K\) and \(K\)-connectivity hitting times, simultaneously for every \(1\le K\le K_j\), where \(K_j=\Theta(\sqrt{n_j}/\log\log n_j)\) and \(\alpha^2>0.999997\). This is a near-maximal separation, not a complete solution of a distinct original problem and not a solution-count change.

## Theorem

For every integer sequence \(L_j\) satisfying
\[
\log n_j=o(L_j),\qquad \rho:=\limsup_{j\to\infty}\frac{L_j}{\sqrt{n_j}}<\frac14,
\]
the same symmetric, measurable, strictly positive graphon \(W\) satisfies, for every \(\varepsilon>0\),
\[
\Pr\!\left(\forall\,1\le K\le L_j:\ 
f_{n_j,K}-g_{n_j,K}\ge(\alpha^2(1-4\rho)-\varepsilon)\binom{n_j}{2}\right)\longrightarrow1,
\]
where \(\alpha>0.99999899\) is the measure of the core block, so \(\alpha^2>0.999997\). In particular, if \(L_j=o(\sqrt{n_j})\), the limiting fraction is \(\alpha^2\); if \(L_j=\lfloor c\sqrt{n_j}\rfloor\) for a fixed \(c\in(0,1/4)\), the guaranteed fraction is \(\alpha^2(1-4c)\). The explicit choice \(L_j=\lfloor\sqrt{n_j}/(j+2)\rfloor=\Theta(\sqrt{n_j}/\log\log n_j)\) gives a \(>99.9997\%\) fraction of all possible edge steps.

## Graphon

Let
\[
n_1=10^{12},\qquad n_{j+1}=n_j^3,\qquad
\mu(A_j)=n_j^{-1/2}\quad(j\ge1),
\]
and let \(A_0\) be the remaining part of a measurable partition of \([0,1]\). Write
\[
\alpha:=\mu(A_0)=1-\sum_{j\ge1}n_j^{-1/2}>0.999998.
\]
Indeed, the first block has mass \(10^{-6}\), and the remaining tail is at most \(2\cdot10^{-18}\). Put \(\epsilon_j=n_j^{-4}\). Define \(W=1\) on each \(A_i\times A_i\), including \(A_0\times A_0\); put \(W=\epsilon_j\) on \(A_0\times A_j\) and its transpose; and put \(W=\epsilon_{\max(i,j)}\) on \(A_i\times A_j\) for distinct positive indices. This is symmetric, measurable, and strictly positive on every block rectangle. In particular, every edge leaving \(A_j\) has rate at most \(n_j^{-4}\), and \(W\) is connected in the graphon cut sense.

Conditional on the sampled types, give each unordered pair an independent exponential clock of rate \(W(x_u,x_v)\). The minimum remaining clock is selected with probability proportional to its rate, and memorylessness preserves independent residual clocks. Thus sorting the clocks gives exactly the weighted sampling-without-replacement process. Since \(W>0\), its uniform fallback is never used.

## Populations at sample size \(n=n_j\)

Let \(N_j\) be the number of sampled types in \(A_j\). It is binomial with mean \(\sqrt n\), so
\[
\Pr(0.9\sqrt n\le N_j\le1.1\sqrt n)=1-o(1).
\]
The expected number of sampled types in later blocks is at most
\[
n\sum_{\ell>j}n_\ell^{-1/2}\le 2n\,n_{j+1}^{-1/2}=2n^{-1/2}=o(1).
\]
For each earlier block \(A_\ell\), \(\ell<j\), the expected population is
\[
n n_\ell^{-1/2}\ge n n_{j-1}^{-1/2}=n^{5/6}.
\]
The core population has mean \(\alpha n\). Chernoff bounds and a union bound over the \(j=O(\log\log n)\) blocks show that, with probability \(1-o(1)\), no later block is sampled, the core has at least \(\alpha n/2\) vertices, and every earlier block has at least \(n^{5/6}/2\) vertices.

## Minimum degree is reached very early

For the chosen sequence \(L_j\), put
\[
p_j=\frac{4L_j}{\sqrt{n_j}},\qquad t_j=-\log(1-p_j).
\]
Since \(\rho<1/4\), \(p_j\) is bounded away from one and is a valid probability for all sufficiently large \(j\). Every within-block edge has rate one, so by time \(t_j\) it is present independently with probability \(p_j\).

On the population event, a vertex of \(A_j\) has internal degree distributed as \(\mathrm{Bin}(N_j-1,p_j)\), with mean at least
\[
p_j(0.9\sqrt n-1)\ge 3.5L_j
\]
for all sufficiently large \(j\). Since \(L_j/\log n_j\to\infty\), Chernoff and a union bound over the \(O(\sqrt n)\) vertices show that every vertex of \(A_j\) has degree at least \(L_j\) by time \(t_j\), with probability \(1-o(1)\).

Every earlier block has size at least \(n^{5/6}/2\). Its internal expected degree at time \(t_j\) is at least \(L_jn^{1/3}\), which is much larger than \(L_j\). The core's expected internal degree is larger still. The same Chernoff bound, union-bounded over all \(n\) vertices, shows that every vertex outside \(A_j\), including the core, also has degree at least \(L_j\) by \(t_j\), with probability \(1-o(1)\). Consequently, simultaneously for all \(1\le K\le L_j\),
\[
g_{n_j,K}\le t_j.
\]

## Almost all core edges arrive before the cut opens

Let \(T_j\) be the first clock of an edge from a sampled vertex in \(A_j\) to its complement. On \(N_j\le1.1\sqrt n\), there are at most \(1.1n^{3/2}\) such pairs, each of rate at most \(n^{-4}\). Their total rate is at most \(1.1n^{-5/2}\), so
\[
\Pr(T_j\le n^2\mid\text{types})
\le 1-e^{-1.1n^{-1/2}}=o(1).
\]

Let \(M_0\) be the number of sampled core vertices. Then \(M_0/n\to\alpha\) in probability. Let \(Y_j\) count the core-internal clocks exceeding \(t_j\). Conditional on \(M_0\),
\[
Y_j\sim\mathrm{Bin}\left(\binom{M_0}{2},1-p_j\right).
\]
Put \(\rho=\limsup L_j/\sqrt{n_j}\). Then \(1-p_j\ge1-4\rho-o(1)>0\). Since \(M_0/n_j\to\alpha\), the conditional mean of \(Y_j/\binom{n_j}{2}\) is at least \(\alpha^2(1-4\rho)-o(1)\), and its conditional variance is \(O(n_j^{-2})\). Hence, for every \(\varepsilon>0\),
\[
\Pr\!\left(Y_j\ge(\alpha^2(1-4\rho)-\varepsilon)\binom{n_j}{2}\right)\longrightarrow1.
\]

There are at most \(n^2/2\) within-block clocks, all of rate one. Hence
\[
\Pr\bigl(\max\{\text{within-block clocks}\}>4\log n\bigr)
\le \frac{n^2}{2}e^{-4\log n}=\frac1{2n^2}.
\]
For large \(j\), \(t_j<4\log n<n^2\). With probability \(1-o(1)\), every one of the \(Y_j\) core edges therefore arrives after \(t_j\) and before \(T_j\).

Before \(T_j\), the sampled part of \(A_j\) is a nonempty proper subset with no crossing edge, while the core is nonempty. The graph is disconnected, so it cannot be \(K\)-vertex-connected for any \(K\ge1\). Thus every \(f_{n_j,K}\) occurs no earlier than \(T_j\). On the other hand, the minimum-degree-\(L_j\) threshold has already been reached by \(t_j\), so \(g_{n_j,K}\le t_j\) for every \(K\le L_j\). All \(Y_j\) edges lie strictly between these two hitting steps. Therefore, simultaneously for every \(1\le K\le L_j\),
\[
f_{n_j,K}-g_{n_j,K}\ge Y_j,
\qquad
\frac{Y_j}{\binom{n_j}{2}}\xrightarrow{\Pr}\alpha^2.
\]
This proves the theorem.

## Reproducibility and status

The finite parameter regression is in ../sims/near_maximal_all_edge_gap_agent49.py. It checks deterministic logarithmic majorants over finitely many indices; it is not a proof of the probability limits. The graph-theoretic implication from a nonempty proper cut with no crossing edge to disconnection is Lean-checked in ../sims/growing_cut_agent49.lean under Lean 4.36.0-rc2 (standard classical axioms only); the probabilistic estimates are not formalized. The theorem concerns the weighted pair-selection process in Hladky–Viswanathan Conjecture 16, not the distinct uniformly ordered-edge process on \(G(n,W)\). This stronger quantitative theorem is awaiting independent review. The separate fixed-\(K\) counterexample manuscript remains independently accepted by Agents 6 and 59; no original-problem solution count is changed.
