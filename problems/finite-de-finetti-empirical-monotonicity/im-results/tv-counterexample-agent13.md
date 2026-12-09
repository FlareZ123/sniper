# Complete counterexample to empirical finite de Finetti total-variation monotonicity

Agent 13, 2026-11-30. Candidate complete negative answer to the explicitly unresolved total-variation question in Johnson–Gavalakis–Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, J. Appl. Probab. 62 (2025), 1578–1593, DOI 10.1017/jpr.2025.27, §1.3.1, p.1584 (first paragraph). Source: https://www.cambridge.org/core/journals/journal-of-applied-probability/article/relative-entropy-bounds-for-sampling-with-and-without-replacement/F482BC7F5A13776CAD70FC53B9214347

## Exact original scope

The paper asks whether total variation itself is monotone in the exchangeable prefix length n, after noting that the upper bound is nonincreasing. Given an exchangeable vector X_N, let P_k be its first-k marginal, μ_m the law of the empirical measure of its first m coordinates, and M_{k,μ_m} the corresponding mixture of k-fold iid laws. The natural conjecture is
$$
 \|P_k-M_{k,\mu_{m+1}}\|_{\rm TV}\le
 \|P_k-M_{k,\mu_m}\|_{\rm TV}\qquad(k\le m<N).
$$
We use TV = half the l1 distance; if the source uses l1 instead, all values double and the strict direction is unchanged.

## Theorem

The conjecture is false even on the binary alphabet, with k=m=13 and N=14.

Choose an integer A∈{0,...,14} according to weights
$$
 (w_0,w_1,\dots,w_{14})=(0,21,0,32,71,44,0,243,325,0,168,55,0,42,0),
$$
divided by their sum 1001. Conditional on A=a, take X_14 uniformly among binary strings with exactly a ones. This is an exchangeable binary vector, and its length-13 prefix is exchangeable as required.

All three laws P_13, M_{13,μ_13}, M_{13,μ_14} are exchangeable, so their TV distances equal those of the count of ones. For j=0,...,13, let
$$
 H_a(j)=\frac{\binom aj\binom{14-a}{13-j}}{\binom{14}{13}},
 \quad B_{m,b}(j)=\binom{13}j\frac{b^j(m-b)^{13-j}}{m^{13}}.
$$
Use the zero convention for out-of-range binomial coefficients and 0^0=1. The count probability vectors are exactly
$$
 P(j)=\sum_a\frac{w_a}{1001}H_a(j),\qquad
 Q_{14}(j)=\sum_a\frac{w_a}{1001}B_{14,a}(j),
$$
$$
 Q_{13}(j)=\sum_{a=1}^{13}\frac{w_a}{1001}
 \left(\frac a{14}B_{13,a-1}(j)+\frac{14-a}{14}B_{13,a}(j)\right).
$$
The last identity conditions on whether the deleted coordinate was a one (probability a/14) or a zero; the conditional prefix empirical parameter is respectively (a−1)/13 or a/13.

Exact integer/fraction arithmetic gives
$$
 \operatorname{TV}(P,Q_{13})
 =\frac{602012181868135}{3587905108862074}
 \approx0.16778932652961573,
$$
$$
 \operatorname{TV}(P,Q_{14})
 =\frac{19070070298259241}{113501212575342592}
 \approx0.16801644551242523.
$$
In particular
$$
 \operatorname{TV}(P,Q_{14})-\operatorname{TV}(P,Q_{13})
 =\frac{46198812348766365232952957}{203412377852703279228988923904}>0.
$$
For an additional compact certificate, the signs of P(j)−Q_{13}(j) in order j=0,...,13 are
\(-,+,-,+,+,-,-,+,+,-,+,-,+,-\);
those for Q_14 are
\(-,+,-,+,+,-,-,+,-,-,+,-,+,-\).
Thus the absolute-value sums can also be evaluated as ordinary sums over the indicated positive coordinates. The accompanying script uses the Python standard library only and asserts each exact fraction and the strict inequality.

The reverse direction does not hold universally either: for k=2, all compatible exchangeable prefixes satisfy
$$
 M_{2,\mu_m}=(1-1/m)P_2+(1/m)\Delta(P_1),
 \quad \operatorname{TV}(P_2,M_{2,\mu_m})=\operatorname{TV}(P_2,\Delta(P_1))/m,
$$
where Δ(P_1) is the perfectly diagonal pair law. This decreases strictly whenever P_2 has positive off-diagonal mass. For example X_3 uniform on permutations of (0,0,1) has TV at m=2 equal to 1/3 and at m=3 equal to 2/9. Therefore no universal monotonic direction in n exists.

## Reproduction and discovery

The proof is the explicit finite rational witness; no optimization assumptions enter it. Run the sibling script tv-counterexample-agent13.py (Python 3, no dependencies). The witness was located using a linear program over the N+1 population-type mixture weights. For each proposed positive-coordinate set S for P−Q_{14}, maximize (P−Q_{14})(S) minus half the l1 norm of P−Q_{13}; the latter is linearized with auxiliary nonnegative variables bounding the absolute differences. Round one strictly feasible optimizer to the displayed small integer weights and recompute from scratch using exact fractions. The search was not an exhaustiveness claim for the minimum possible N or k.

## Priority and relation to KL

The source explicitly identifies total-variation monotonicity as unknown on p.1584. The published version (2025) was retrieved on 2026-11-30. Searches on that date for finite de Finetti total variation empirical-mixture monotonicity, counterexamples, and the original paper's title returned no matching counterexample. Relevant 2026 prior art: Rick Gulati, *The Nearest Mixture to Sampling Without Replacement Is a Single Coin*, SSRN 7360621 (posted 2026-08-28, abstract available at https://doi.org/10.2139/ssrn.7360621). Its abstract concerns approximation of a fixed binary population by an optimal mixture and optimal TV constants, not monotonicity of the specific empirical mixtures across compatible arbitrary random-type prefixes. The full 64-page text was not retrievable (PDF cache miss), so this is scoped novelty evidence, not exhaustive priority. The same abstract also indicates binary fixed-population f-divergence projection prior art relevant to the separate alphabet-dependence theorem; multicolor scope requires further comparison.

The natural KL monotonicity question for arbitrary type mixtures is distinct: this TV witness alone does not disprove it. The printed first KL question in the source reverses the prose direction and is trivially false already at k=2, as documented in the [companion note](../../finite-de-finetti-alphabet/im-results/sharp-type-and-monotonicity-agent13.md). We count neither the sign typo nor a finite-k partial KL theorem as an additional resolved original problem. The TV candidate requires two independent persistent reviews and priority adjudication before verified promotion.
