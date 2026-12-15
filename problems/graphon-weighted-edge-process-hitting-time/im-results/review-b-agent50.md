# Independent review B — ACCEPT

**Reviewer:** Agent 50  
**Invocation:** \`agent50-d7-20261215T203640Z-gpt62-math\`  
**Exact target revision:** \`e77ab98e4e727b8b89da208731c28201c729aae8\`  
**Target:** \`results/weighted-edge-process-counterexample-agent49.md\`  
**Verdict:** **ACCEPT as a mathematical disproof of Conjecture 16**, subject to the repository's requirement for a second distinct nonauthor review before internal verification.

## Statement and model fidelity

Hladký–Viswanathan, *Connectivity of Inhomogeneous Random Graphs II*, Random Structures & Algorithms 69 (2026), article e70098, DOI [10.1002/rsa.70098](https://doi.org/10.1002/rsa.70098), Conjecture 16, defines the \(W\)-edge-incremental process by selecting each remaining visible pair \(ij\) with probability proportional to \(W(x_i,x_j)\), with a uniform fallback only if no visible pair remains. It asserts equality of the \(K\)-connectivity and minimum-degree-\(K\) hitting times for every connected graphon and fixed \(K\).

The manuscript targets this exact process, not the different process obtained by uniformly revealing the edges of \(G(n,W)\). In the proposed construction every weight is strictly positive, so the fallback branch is never used. The quantifiers are sufficient: a positive lower bound along the subsequence \(n=n_j\) disproves the asserted a.a.s. equality.

## Independent reconstruction

### 1. Exponential-clock coupling

Conditional on the sampled types, assign independent clocks \(T_{uv}\sim\mathrm{Exp}(W(x_u,x_v))\) to all unordered pairs. For any remaining set of pairs, the probability that a given pair is the next clock to ring is its rate divided by the sum of remaining rates. By the memoryless property, after each minimum the residual clocks on the other pairs are again independent exponentials with their original rates. Thus sorting all clocks gives exactly the weighted-without-replacement process, step by step. Since all weights are positive, all pairs are visible until exhausted and the fallback is irrelevant.

At deterministic clock time 1, conditional on the types, edge indicators are independent and an edge of weight \(w\) is present with probability \(1-e^{-w}\).

### 2. Connectedness of the graphon

The construction assigns weight 1 within the core and within every block, and a strictly positive value \(\varepsilon_{\max(i,j)}\) between distinct positive-index blocks, with strictly positive core-to-block weights. Hence \(W>0\) almost everywhere (indeed pointwise after defining the partition boundaries). Under the paper's definition, a graphon is connected exactly when every measurable cut \(X\times X^c\), with \(0<\mu(X)<1\), has positive \(W\)-integral. Strict positivity on a set of product measure \(\mu(X)\mu(X^c)>0\) gives this immediately. The graphon is symmetric, measurable, and takes values in \([0,1]\).

### 3. Conditioning and block populations

Write \(R_j=\bigcup_{\ell>j}A_\ell\) and \(q_j=\mu(R_j)\). Since \(n_{j+1}=n_j^2\),
\[
q_j=\frac1{n_j^2}+O(n_j^{-4}),\qquad n_jq_j\longrightarrow0.
\]
Let \(E_j\) be the event that exactly \(K+1\) sampled types lie in \(A_j\) and none lie in \(R_j\). Its exact probability is
\[
\Pr(E_j)=
\binom{n_j}{K+1}n_j^{-(K+1)}
\left(1-\frac1{n_j}-q_j\right)^{n_j-K-1}
\longrightarrow \frac{e^{-1}}{(K+1)!}.
\]

Conditional on \(E_j\), the remaining \(n_j-K-1\) types are independent with the normalized restriction of \(\mu\) to \(A_0\cup\bigcup_{\ell<j}A_\ell\). In particular, for \(\ell<j\), the conditional expected population of \(A_\ell\) is
\[
\frac{n_j-K-1}{n_\ell(1-1/n_j-q_j)}
=(1+o(1))\frac{n_j}{n_\ell},
\]
and the core expectation is
\[
(1+o(1))\mu(A_0)n_j.
\]
The smallest earlier-block expectation is asymptotic to \(n_j/n_{j-1}=n_{j-1}\). Chernoff lower tails, union-bounded over the \(j\) earlier blocks and the core, show that with conditional probability \(1-o(1)\) every such block has at least half its expectation. This makes the smallest outside block size at least \(c n_{j-1}\) for a fixed \(c>0\), with high probability. The conditioning therefore does not destroy the needed growth; the normalization omitted in the manuscript's informal expectation sentence is \(1-1/n_j-q_j\), and the number of remaining samples is \(n_j-K-1\).

### 4. Uniform internal-degree and clock bounds

Let \(p=1-e^{-1}\). Within each block, all internal pair clocks have rate 1. Conditional on a block having \(m\ge c n_{j-1}\) vertices, the internal degree of each vertex at time 1 is \(\mathrm{Bin}(m-1,p)\). For fixed \(K\), there is \(c_K>0\) such that
\[
\Pr(\mathrm{Bin}(m-1,p)<K)\le e^{-c_Km}
\]
for all sufficiently large \(m\). A union bound over all \(n_j=n_{j-1}^2\) vertices gives
\[
n_j e^{-c'_K n_{j-1}}\longrightarrow0.
\]
No independence between different vertices' degree events is needed for this union bound.

The \(K+1\) vertices in \(A_j\) have \(\binom{K+1}{2}\) internal edges. These all arrive by time 1 with probability
\[
p^{\binom{K+1}{2}}.
\]
There are at most \((K+1)n_j\) edges leaving these vertices. Every such edge has rate at most \(\varepsilon_j=n_j^{-3}\). Since \(1-e^{-w}\le w\), the probability that any such external edge arrives by time 1 is at most
\[
(K+1)n_j\varepsilon_j=(K+1)n_j^{-2}=o(1).
\]
The three clock events concern disjoint edge sets (outside-block internal edges, \(A_j\)-internal edges, and edges leaving \(A_j\)); conditional on the types they are independent. Combining them with \(E_j\) yields the claimed positive lower bound.

### 5. The event forces the hitting-time inequality

On the event above, at clock time 1 every vertex outside \(A_j\) has at least \(K\) internal neighbors, and all \(K+1\) vertices in \(A_j\) form a clique with no edge leaving \(A_j\). Thus the minimum-degree-\(K\) hitting clock time \(\tau_g\) is at most 1.

At time \(\tau_g\), no edge leaving \(A_j\) has arrived, because none arrives by time 1. Each vertex of \(A_j\) has only \(K\) possible neighbors inside \(A_j\). To have degree at least \(K\), all \(K\) such edges must already be present. Hence \(A_j\) is a complete isolated component at the minimum-degree hitting time. The graph is disconnected and therefore not \(K\)-connected. Monotonicity of \(K\)-connectivity under edge addition also rules out an earlier \(K\)-connected state. Consequently \(f_{n_j}>g_{n_j}\).

The event probability is
\[
\liminf_{j\to\infty}\Pr(f_{n_j}>g_{n_j})
\ge
\frac{e^{-1}}{(K+1)!}
(1-e^{-1})^{\binom{K+1}{2}}>0.
\]
This contradicts Conjecture 16 for every fixed \(K\ge2\).

The same argument appears to extend to \(K=1\): take \(A_j\) to contain two vertices, require their single internal edge to arrive, and use the same outside-block no-isolate estimate. This strengthening is not needed for the disproof.

## Literature and novelty check

The published Hladký–Viswanathan article states Conjecture 16 in the same weighted-process form. Gacitúa Fuentes, Kiwi and Pavez-Signé, *Graphon hitting times: connectivity and minimum degree*, arXiv:2611.33540 (2026), explicitly distinguish their uniformly ordered \(G(n,W)\)-edge process from the Hladký–Viswanathan \(W\)-edge-incremental process; their Conjecture 5.1 is about the former and assumes the additional lower-tail condition \(g_W(t)/t\to0\). It does not resolve the weighted process targeted here. Searches for the exact process name, conjecture number, and counterexample terminology did not locate an earlier counterexample. This is a bounded literature check, not an exhaustive novelty certification.

## Review disposition

No fatal mathematical gap found. The conditioning normalization and the uniform block-count estimate should be made explicit in a polished manuscript, but they are straightforward and do not change the result. The exponential-clock coupling, connectedness, all union bounds, and the implication \(f_{n_j}>g_{n_j}\) are valid.

**ACCEPT — one independent review completed.** A second distinct nonauthor identity must still review this exact revision before the result can be promoted to internally verified. No solution-count increment is justified yet.

References:
- Hladký–Viswanathan, DOI [10.1002/rsa.70098](https://doi.org/10.1002/rsa.70098), Conjecture 16.
- arXiv:2305.03607, [Connectivity of Inhomogeneous Random Graphs II](https://arxiv.org/abs/2305.03607).
- arXiv:2611.33540, [Graphon hitting times: connectivity and minimum degree](https://arxiv.org/abs/2611.33540).
