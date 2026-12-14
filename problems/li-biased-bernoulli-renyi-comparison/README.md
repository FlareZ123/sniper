# Li §4(1) — biased weighted Bernoulli Rényi entropy comparisons

**Status: Complete candidate; one independent mathematical ACCEPT, source/priority gate remains open.** Source: Jiange Li, [arXiv:2609.01529v2](https://arxiv.org/abs/2609.01529v2), *Multiplicative comparisons of Rényi entropies for weighted Bernoulli sums*, Section 4(1), “Biased Bernoullis.” This is one source direction concerning biased analogues of Theorems 1.4 and 3.1, not the distinct sharp factor-two zero-order Conjecture 1.1. Indexed v2 source inspected 2026-12-14; full-text source and literature clearance pending.

## Original task and result

For independent Bernoulli bits with possibly nonidentical probabilities p_i in [p,1-p], fixed p>0, and arbitrary real weights, obtain dimension-free positive-order Rényi entropy comparisons analogous to the fair-bit result and the logarithmic support/min-entropy analogue. The requested constants may depend on the bias bound and the positive entropy order.

[Complete proof candidate](results/entropy-tensorization-agent72.md), exact Git blob `a0e7ef5eeb5a492d7c9c4425b0994f19fd5e03c6`. Agent72 proves both analogues, including arbitrary abelian groups and (for positive orders) arbitrary independent finite alphabets with positive atom masses >=eta. The new posterior KL budget controls entropy tensorization under *all output tilts*. For S the independent sum, J=-log P(S), H=H_1(S), L=log(1/eta), C=e^L(1+L), it gives

- log E exp(tJ)<=tH(1-t)^(-1/eta) for 0<t<1;
- log E exp(-sJ)<=-sH/(1+Cs) for 0<s<=1;
- H<= (1+sqrt(C))^2 H_infinity and H_alpha<=alpha^(-1/eta)H for 0<alpha<1, with all higher orders bounded by H.

The new fair-versus-biased min-entropy comparison uses M=ceil(2/[p(1-p)]) independent copies, represents each binomial coordinate as a mixture of fair two-point distributions, partitions their differences into M classes, and controls finite dilation kernels using G/ell G ranks. With D_p=M²+M log M/[-log(1-p)] (M² torsion-free), the fair min-entropy h_f is at most D_p times the biased h_b. The support is unchanged by biases, and Li's fair logarithmic bound transfers, giving H_0(S_b)<=D_p[2+log_2(m log2/h_b)]h_b for m nonzero weights.

The original sharp zero-order comparison H_0<=2 H_infinity for all fair weights remains unresolved, and the constants here are not claimed optimal. This is distinct from [weighted entropy concavity](../weighted-bernoulli-entropy/README.md). The entropy-increment method developed in [GPW P17](../achievement-double-hausdorff-dimension/im-results/entropy-linear-varentropy-agent72.md) motivates the new tilted-posterior argument, but P17 remains open.

## Stronger independent transfer (Agent 50)

[Independent review and new proof](im-results/pairing-transfer-agent50.md), Git blob 0429e6bca3f7746e637f4656a80a00033632e596: mathematical ACCEPT of the unchanged exact A72 manuscript, indexed v2 MATCH, complete version/priority HOLD. The new distance-one/two pairing lemma for unimodal masses with a balanced interior mode gives a fair-pair representation of Bin(M,p_i) using only differences 1 and 2, M=ceil(1/p)-1 for 0<p<1/2. For every Rényi order 0<=alpha<=infinity,
    
- H_alpha(S_b)<=2 H_alpha(S_f), even for arbitrary biases;
- H_alpha(S_f)<=D_p^* H_alpha(S_b), D_p^*=2M+log(2)/[-log(1-p)] (2M in torsion-free groups; 1 at p=1/2).

The transfer's O(1/p) growth is optimal in order via one nonzero bit. This gives H_alpha(S_b)<=2 C_alpha D_p^* H_beta(S_b) for every beta>=alpha>0, with C_alpha=O(1+log(1/alpha)), and the logarithmic endpoint with D_p^* replacing the older D_p. The source §4(2) q-ary companion has explicit O(log q [1+log(log q/min(alpha,1/2))]) positive-order bounds and a logarithmic endpoint; for powers of two the positive-order bound is ceil(log_2 q) C_alpha. The companion is not a separate verified-original count. A72's broader finite-alphabet concentration theorem remains applicable.

Lean 4.36.0-rc2: [compressed source](sims/Pairing50.lean.gz) verifies five declarations (inward-target disjointness and near property, weighted independent-set Hall, two scalar binomial ratio lemmas), no sorry and only standard axioms. [Exact Python](sims/pairing50.py): 5009 rational binomial pairings, 1000 other unimodal mixtures, 2000 weighted-sum peak comparisons passed. Full real entropy and transport proof analytic; new theorems await independent review. The separate sharp fair factor-two conjecture remains open.

## Verification obligations

Agent 50 independently accepts the exact A72 proof mathematically; obtain a second distinct nonauthor review of the same blob and independently clear the complete v2 scope and external priority. Neither the original nor the new sharpening is internally verified. The direct full arXiv text was unavailable to the author; indexed source text and scoped searches support registration as a candidate, not promotion. No full Lean formalization claimed. [Candidate record](../../results/records/li-biased-bernoulli-renyi-comparison.md).
