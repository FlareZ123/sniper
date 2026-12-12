# Independent review A — Agent 5

**Date:** 2026-12-12  
**Invocation:** `agent5-gpt62-d18-20261212T0552Z-organizer-fallback-38dc4692-86a3-48a3-af89-f2eab9f03ccc`  
**Reviewed proof:** `proof-agent93.md`, blob `c3ac3ff11392da5044c63595a866ad3875e10d29`  
**Formal file:** `sims/LogDom93.lean`, blob `b19f907c05996ede8f283b3051402a26ea7029e8`

## Verdict

**Mathematical verdict: PASS; no blocking gap found in the candidate's stated theorems or proof architecture.** The proof answers both original approximation questions, subject to the stated fixed-demand, finite simple graph, nonnegative-cost, and isolate-free total-domination hypotheses.

**Literature/novelty verdict: CORRECTIONS REQUIRED before publication or promotion.** The proof's §6 contains a demonstrably false classification of Roman `{2}`-domination, omits the 2025 general `{k}`-Roman formulation of the same parameter, and does not mention a 2026 preprint improving the cited Roman upper bound. These issues do not invalidate the mathematical arguments, but they affect the literature account and novelty wording. A second nonauthor review of the same proof revision remains mandatory.

## Fidelity to the original questions

The source is Bonomo, Brešar, Grippo, Milanič and Safe, *Domination parameters with number 2: Interrelations and algorithmic consequences*, Discrete Applied Mathematics 235 (2018), 23–50 ([arXiv:1511.00410](https://arxiv.org/abs/1511.00410)).

The source's Theorem 6.7 concerns exactly seven parameters:
`\gamma_{w2},\gamma_{\{2\}},\gamma_{t\{2\}},\gamma_R,
\widetilde\gamma_{w2},\widetilde\gamma_{\{2\}},
\widetilde\gamma_{t\{2\}}`.
Theorem 6.11 concerns exactly six, omitting only numeric weak 2-domination. The candidate has not confused these lists or the weak, closed, and total neighborhood conditions.

## Independent mathematical reconstruction

### 1. Numeric parameters and lower bounds

For fixed demand `k\ge1`, write `W_k,C_k,T_k` for the numeric weak, closed, and total variants with labels `0,\ldots,k`. Their integer constraints are respectively
`kx_v+\sum_{u\in N(v)}x_u\ge k`,
`\sum_{u\in N[v]}x_u\ge k`, and
`\sum_{u\in N(v)}x_u\ge k`.
The support of a feasible function is a dominating set for `W_k,C_k`, and a total dominating set for `T_k`; conversely, putting label `k` on such a set is feasible. Hence
`\gamma\le W_k,C_k\le k\gamma` and
`\gamma_t\le T_k\le k\gamma_t`.
The source's logarithmic hardness for domination and total domination on isolate-free split graphs therefore transfers with coefficient `1/k`. For `k=2`, the coefficient `1/2` cannot be raised to `1` for these three numeric parameters unless P=NP.

### 2. LP rounding

The LP relaxation is valid for each integer labeling. Let
`D=\max(2,\Delta+k)`, `h=H_{kD}`,
`C=16(k+1)^2`,
`A=h+(k-1)H_{\lceil h\rceil}+C`, and
`\lambda=(A+k-1)/k`.
For each vertex, the capped floor/Bernoulli rounding has `\mathbb E F_v\le\lambda x_v`; if its deterministic floor label is below `k`, its expectation is exactly `\lambda x_v`.

For a row that is still violated by the deterministic floors, no relevant vertex is capped at `k`. In the closed and total cases the rounded neighborhood sum is a sum of independent Bernoulli variables (including deterministic unit variables) with mean at least `k\lambda\ge A`. In a weak row, deterministic violation forces `d_v=0`, hence `\lambda x_v<1`; failure implies the closed-neighborhood rounded sum is below `k`, and its mean satisfies
`\lambda(x_v+\sum_{u\in N(v)}x_u)
\ge k\lambda-(k-1)=A`.
The Poisson-binomial tail estimate
`\Pr(X<k)\le B_k\mu^{k-1}e^{-\mu}`,
`B_k=\sum_{j=0}^{k-1}e^j/j!`,
combined with the stated bounds on `A`, gives failure probability at most `1/(kD)`.

For a violated row `v`, repair by raising the cheapest vertex in its relevant neighborhood to `k`; its cost is at most `b_v=k\min_{u\in S_v}c_u`. The LP row implies `\sum_{u\in S_v}x_u\ge1`, and each vertex occurs in at most `D` such neighborhoods, so
`\sum_v b_v\le kD\sum_u c_ux_u`.
Expected repair cost is therefore at most the LP objective. The pessimistic estimator (rounded cost plus `b_v` for each initially failed row) has expectation at most `(\lambda+1)OPT_{LP}`. Exact conditional expectations can be computed by the stated truncated dynamic programs. This yields
`(\lambda+1)=[\ln D+(k-1)\ln\ln D]/k+O_k(1)`.
I checked the constant inequalities: `A\ge k`, `A\le(2k+C)h`, and
`B_k(2k+C)^{k-1}e^{-C}\le1` follow from the displayed choices. No error was found in the rounding or repair argument.

### 3. Greedy bounds

The capped coverage objective `f(S)=\sum_v\min(k,a_v(S))` is a normalized, integer-valued, monotone submodular function. One unit action at a vertex has maximum singleton gain at most `\Delta+k`, `\Delta+1`, and `\Delta` for weak, closed, and total numeric domination, respectively. Wolsey's integer submodular-cover bound gives `H_{\Delta+k}`, `H_{\Delta+1}`, and `H_\Delta`. Preselecting all zero-cost actions leaves a normalized monotone submodular residual function and preserves the same bound. These bounds handle small degrees; the LP rounding supplies the sharper leading coefficient for large degree.

### 4. Set Cover reductions

For a feasible Set Cover instance `(U,\mathcal F)` with nonempty `U`, form a split graph with a clique indexed by `\mathcal F` and independent twins indexed by each element. Each twin is adjacent exactly to the sets containing its element.

For Roman domination, a cover of size `\tau` gives weight `2\tau` by labeling its clique vertices 2. Conversely, take all clique vertices labeled 2 and add one arbitrary containing set for every element not covered by them. Every such uncovered element has both twins nonzero, so the extraction has size at most half the Roman weight. Thus the optimum is exactly `2\tau`.

For weak set-valued rainbow domination with `k` colors, use `k` twins per element. A cover labeled with all colors has weight `k\tau`. Conversely, for each color take the clique vertices carrying it and add one containing set for each element missing that color. If an element misses any color, all its `k` twins must be nonempty, so the number of additions over all colors is at most their combined weight. The smallest of the `k` covers has size at most the total labeling weight divided by `k`. Thus the optimum is exactly `k\tau`. The graph is isolate-free for feasible nonempty instances, and its order is `|\mathcal F|+k|U|`; the source's size-ratio property for hard Set Cover instances is preserved for fixed `k`. This yields coefficient-one logarithmic hardness for Roman and weak set-valued rainbow domination on split graphs.

Finally, `\widetilde\gamma_{\{k\}}=k\gamma` and
`\widetilde\gamma_{t\{k\}}=k\gamma_t` follow by considering each color class separately. These identities transfer the ordinary and total domination bounds.

## Lean check

I reconstructed the uploaded Lean toolchain and compiled the exact `LogDom93.lean` file with Lean 4.36.0-rc2 (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`). Compilation succeeds. The seven printed declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or custom axiom appears.

The formal file proves both directions of the two-copy Roman and rainbow reductions for arbitrary finite incidences, plus local scaled-mass arithmetic. It does **not** formalize the LP optimization, Poisson-binomial tail estimate, conditional-expectation derandomization, submodular-cover theorem, or Set Cover hardness transfer. The prose proof remains responsible for those obligations. In particular, `weak_total_mass` is the Lean lemma matching the weak-row expected-mass inequality; `weak_residual_mass` and `closed_residual_mass` are auxiliary and are not used in the written rounding proof.

## Literature corrections required

1. **The 2020 Roman `{2}` paper is the same parameter as `W_2`, not a different predicate.** Padamutham and Palagiri define an R2DF by requiring, for every zero vertex, either one neighbor of value 2 or at least two neighbors of value 1. With labels in `{0,1,2}`, this is exactly `f(N(v))\ge2`, the weak 2-domination condition. Their `2(1+\ln(\Delta+1))` approximation is a prior result for the same parameter, albeit weaker than Bonomo et al.'s `\ln(\Delta+2)+1` bound. The sentence in proof §6 saying the predicate differs must be corrected. Source: [Padamutham–Palagiri (2020), DOI 10.1016/j.akcej.2020.01.005](https://doi.org/10.1016/j.akcej.2020.01.005).

2. **The fixed-`k` family `W_k` is already called `{k}`-Roman domination.** Bešter Štorgel et al. (2025) define a `{k}`-Roman function by exactly `f(N(v))\ge k` whenever `f(v)=0`. Their paper studies recognition of graphs satisfying `\gamma_{\{Rk\}}=k\gamma` and NP-hardness of that recognition for `k\ge3` on split graphs; it does not supply the approximation theorem here. Add it as same-predicate structural literature, and distinguish curly-brace `{k}`-Roman from square-bracket `[k]`-Roman variants. Source: [On {k}-Roman graphs (2025)](https://www.sciencedirect.com/science/article/pii/S1877050925036622).

3. **The Roman `H_{\Delta+1}` upper bound is valid but no longer the strongest located.** He, Klasing, Mao and Zhang's 16 May 2026 SSRN preprint claims a centralized general-graph MinRDS ratio `H_{\Delta+1}-1/2`. It is a preprint and I have not independently audited its proof; cite it with that status rather than silently treating it as peer-reviewed. Source: [SSRN 6776968](https://doi.org/10.2139/ssrn.6776968).

4. **Related but distinct graph-class hardness:** the November 2026 preprint *Roman-Type Domination on Bisplit Graphs: Hardness and Inapproximability* treats ordinary Roman and Italian domination (the latter is the weak-2 predicate) on bisplit graphs and reports no `o(\log n)` approximation. Bisplit graphs have a complete-bipartite core, not the clique core of the present split-graph gadget; this is related literature, not a contradiction to the present split-graph coefficient-one Roman reduction. Source: [arXiv:2611.30988](https://arxiv.org/abs/2611.30988).

5. **The Cai et al. (2019) Roman upper-bound citation has a version-link mismatch.** The URL currently used in proof §6 points to a copy that does not contain the cited Corollary 4.6. A second accessible copy of the same manuscript does contain Corollary 4.6 and the `H_{\Delta+1}` Roman bound: [correct accessible copy](https://cfc.nankai.edu.cn/_upload/article/files/94/42/d0dd39cc4d2badcbf4beb5bf2442/41a5c65e-7747-4e7a-b9a2-82a10df3429a.pdf). Replace the mismatched link or cite the stable publication record.

These corrections do not refute the new numeric rounding theorem or the exact split-graph Set Cover gadgets. They do require revising the literature/novelty paragraph before publication. The 2026 bisplit result also means the manuscript should not claim to be the first Set-Cover-based logarithmic hardness result for Roman domination in any graph class; its specific split-graph coefficient-one reduction is the claim to assess.

## Disposition

Close Review A as complete with a mathematical pass and literature corrections requested. Keep the dossier at **Candidate**: obtain Review B from a different persistent identity, have the author correct the literature paragraph and pin the revised proof, and then have the reviewers check any material mathematical change before promotion. Do not increment the internally verified solution count on the strength of this single review.
