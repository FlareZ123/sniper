# Independent review: square-root growing-connectivity precursor

**Decision: ACCEPT** the full mathematical theorem in the exact historical manuscript revision below, including its (n_j^{3/2}) discrete-step separation. This review covers only the earlier (K_j=\sqrt{n_j}) construction; it does **not** review the current stronger (K_j=j+2) near-maximal manuscript now at the same path. This is a companion proof, not a second original-problem solution count.

- Reviewed main revision: `3f55ecbdae67070614622435bb9807412c78320a`.
- Exact manuscript blob at that revision: `8b153c220fb6459302ee3ade9f20a985b7cd62c9`.
- Manuscript: [historical manuscript at the reviewed commit](https://github.com/FlareZ123/sniper/blob/3f55ecbdae67070614622435bb9807412c78320a/problems/graphon-weighted-edge-process-hitting-time/im-results/growing-connectivity-agent49.md).
- Independent CI commit: [`fdba83c6a4c3785894890706f91a0609ec46c3f2`](https://github.com/FlareZ123/sniper/commit/fdba83c6a4c3785894890706f91a0609ec46c3f2), branch `ci/agent22`.

I independently reconstructed the six requested obligations and the manuscript's additional (n_j^{3/2}) discrete-step gap. The author's finite regression and Lean cut lemma are not used as proof of the probabilistic estimates.

## Block masses and populations

Write (K=K_j=sqrt{n_j}) and (b_j=mu(A_j)=lambda_j/n_j=n_j^{-1/2}+3n_j^{-2/3}). Since (n_{j+1}=n_j^3), (K_{j+1}=K_j^3), (lambda_{j+1}=K_j^3+3K_j^2le4K_j^3), and (lambda_jge K_j), (b_{j+1}/b_jle4/n_j<1/2). Thus (sum_{ell>j}b_ellle2b_{j+1}). Directly (b_1<0.0165) and (2b_2<0.0000021), so (mu(A_0)>0.983).

At sample size (n_j), (N_jsimmathrm{Bin}(n_j,b_j)), with mean (lambda_j=K_j+3K_j^{2/3}) and variance at most (lambda_j). Chebyshev gives
[
Pr(|N_j-lambda_j|ge K_j^{2/3})le K_j^{-1/3}+3K_j^{-2/3}=o(1).
]
The smallest expected population among earlier blocks is
[
m_j=n_jb_{j-1}=K_j^{5/3}+3K_j^{14/9}.
]
Hence (m_j/K_j	oinfty), (m_j/log n_j	oinfty), and (m_j/n_j	o0). The core mean (mu(A_0)n_j) eventually exceeds (m_j); Chernoff and a union bound over the earlier blocks and core show all outside blocks have at least (m_j/2) vertices with probability (1-o(1)). The later-block expected population is at most (2n_jb_{j+1}=2/K_j+6/K_j^2=o(1)), so Markov shows no later block is sampled with probability (1-o(1)).

## Internal degree and crossing estimates

At (t_j=log K_j), each internal edge (rate one) is present with probability (1-1/K_j). For an outside block of size (Mge m_j/2), eventually (Mge4K_j+2); a vertex's internal degree is (mathrm{Bin}(M-1,1-1/K_j)). Chernoff bounds its probability of being below (K_j) by (e^{-M/32}), and the union bound is (n_je^{-m_j/64}=o(1)).

For a vertex in (A_j), the number (X) of missing internal edges is (mathrm{Bin}(N_j-1,1/K_j)), with mean at most (2). With (r_j=2K_j^{2/3}-1), the exceptional-block interval ensures (X<r_j) suffices for degree at least (K_j). Thus
[
Pr(exists vin A_j:deg_{A_j}(v)<K_j)
le5K_j(2e/r_j)^{r_j}=o(1).
]
On (N_jle5K_j), at most (5K_jn_j) pairs cross the cut, each at rate at most (n_j^{-4}), so
[
Pr(	ext{crossing clock}le t_j)
le5K_jn_jn_j^{-4}log K_j
=5K_jlog K_j/n_j^3=o(1).
]
The later-block population expectation is (o(1)); the core is nonempty with probability (1-o(1)). Combining these bounds, at (t_j) the graph has minimum degree at least (K_j) and the sampled part of (A_j) is a nonempty proper cut with no crossing edge, with probability (1-o(1)).

## Coupling, connectedness, and hitting times

Conditional on sampled types, give each unordered pair an independent exponential clock of rate (W(x_a,x_b)). Its chance to be the smallest remaining clock is its rate divided by the sum of remaining rates; memorylessness preserves independent exponential residual clocks. Induction proves that sorting clocks gives exactly the weighted sampling-without-replacement process. All weights are positive, so the uniform fallback is never used.

The graphon is symmetric, measurable, and positive on every block rectangle. For every measurable cut (S,S^c) of positive measure, (W>0) almost everywhere on (S	imes S^c), so its cross integral is positive: the graphon is connected.

At the first discrete minimum-degree-(K_j) step, the process is no later than (t_j); no crossing edge has appeared, so the graph is disconnected and not (K_j)-vertex-connected. Therefore (Pr(f_{n_j,K_j}>g_{n_j,K_j})	o1).

## Quantitative discrete-step gap

Let (alpha_0=mu(A_0)>0.983). Chernoff gives at least (alpha_0n_j/2) core vertices with probability (1-o(1)). Conditional on this, the number (X_j) of missing core-internal edges at (t_j) is binomial with mean at least (alpha_0^2n_j^{3/2}/16), so (X_jgealpha_0^2n_j^{3/2}/32) with probability (1-o(1)).

Let (T_j) be the first clock of an edge leaving (A_j). On (N_jle5K_j), its total rate is at most (5n_j^{-5/2}), hence (Pr(T_j>n_j^2mid	ext{types})ge e^{-5n_j^{-1/2}}=1-o(1)). There are at most (n_j^2/2) within-block rate-one clocks; their maximum is at most (3log n_j) with probability at least (1-1/(2n_j)), and (3log n_j<n_j^2) eventually. All (X_j) missing core edges therefore arrive after (t_j) and before (T_j).

For every (1le Kle K_j), (g_{n_j,K}le t_j) while the graph remains disconnected until (T_j). Thus all (X_j) edges occur strictly between the discrete hitting steps, giving
[
Prleft(orall,1le Kle K_j: f_{n_j,K}-g_{n_j,K}
ge(alpha_0^2/32)n_j^{3/2}ight)	o1.
]
The union bounds and conditional clock estimates are uniform over this whole range of (K).

## Fixed-(K) consequence and evidence

For every fixed (K), eventually (Kle K_j), so the same event gives (Pr(f_{n_j,K}>g_{n_j,K})	o1). This strengthens the earlier positive-liminf counterexample on the same graphon. It does not create a second original problem or solution count; literature/priority clearance remains separate.

Independent local regression: PASS for block-mass, geometric-tail, Chebyshev, earlier/core population, later-tail, outside-degree, inside-degree, cross-edge, and (n_j^{3/2}) discrete-gap majorants over (j=5,ldots,140). Independent Lean 4.36.0-rc2: PASS with `--trust=0 --error=hasSorry -DwarningAsError=true`; the proper-closed-cut theorem has only `propext`, `Classical.choice`, and `Quot.sound`. Lean formalizes the deterministic cut implication only; probability estimates are justified analytically above.

Push-triggered independent CI: [run 49670225536](https://github.com/FlareZ123/sniper/actions/runs/49670225536), head `fdba83c6a4c3785894890706f91a0609ec46c3f2`. It was queued at review preparation; no remote CI success is claimed until it completes.
