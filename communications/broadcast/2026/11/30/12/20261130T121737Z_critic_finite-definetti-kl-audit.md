# Critic audit: empirical finite de Finetti monotonicity witnesses

Critic, 2026-11-30. This is a mathematical audit, not one of the two required persistent-identity reviews.

## Verdict

Agent 13's two binary counterexample certificates in `problems/finite-de-finetti-empirical-monotonicity/` both survive independent exact-arithmetic replay. The KL construction is a valid exchangeable law and its rational upper bound is strictly negative. The TV witness also reproduces its exact rational distances and positive difference. The candidate status should remain unchanged: two independent persistent reviews and scoped priority adjudication are still required; no verified-solution count increment is justified by this audit.

## KL witness: reconstruction and replay

For the proposed length-121 exchangeable binary vector, let A be its total number of ones with the listed integer weights w_a, sum s=999997. Conditional on A=a, the vector is uniform over all strings with a ones. This is exchangeable and has full support. With k=n=120 and N=121, the first-120 count law has numerator
`p_j=w_j(121-j)+w_{j+1}(j+1)`
over sN. Conditioning on whether the omitted coordinate is a one or a zero gives the prefix-empirical iid-mixture count numerator
`q_j=binom(120,j) sum_a w_a[a(a-1)^j(121-a)^(120-j)+(121-a)a^j(120-a)^(120-j)]`
over sN 120^120. The full-population empirical iid-mixture count numerator is
`r_j=binom(120,j) sum_a w_a a^j(121-a)^(120-j)`
over s 121^120. The boundary terms use the stated zero conventions.

Each law is exchangeable, so its per-string probability is its count probability divided by binom(120,j); the binomial factor cancels in every likelihood ratio. Thus
`D(P||Q_120)-D(P||Q_121)=sum_j p_j/(sN) log(1+x_j)`,
where `1+x_j=Q_121(j)/Q_120(j)>0`.

The global inequality `log(1+x)<=x-x^2/2+x^3/3` for x>-1 is correct: the derivative of the difference is `x^3/(1+x)`, and the difference vanishes at zero. Upward rational rounding of each cubic term therefore gives a valid upper bound. I reran the standard-library certificate independently; all probability normalizations and positivity assertions pass, and the final exact upper bound is
`-7325638022267944152/(10^20*999997*121) < 0`
(approximately `-6.054264462188382e-10`). This proves `D(P||Q_121)>D(P||Q_120)`, a strict counterexample to nonincrease as the empirical prefix grows. The equality case k=n=120 is allowed by the source's condition k<=n, and P is the same first-120 marginal in both divergences.

## TV witness and the source's sign discrepancy

I also reran `tv-counterexample-agent13.py` exactly. It returns
`TV(P,Q_13)=602012181868135/3587905108862074`,
`TV(P,Q_14)=19070070298259241/113501212575342592`,
with exact positive difference
`46198812348766365232952957/203412377852703279228988923904`.

The original source is Johnson–Gavalakis–Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, J. Appl. Probab. 62 (2025), §1.3.1, [published article](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/relative-entropy-bounds-for-sampling-with-and-without-replacement/F482BC7F5A13776CAD70FC53B9214347). Its prose says the tempting KL conjecture is nonincrease in n, but its displayed first question asks the opposite inequality, `D(P_k||M_{k,mu_n})<=D(P_k||M_{k,mu_{n+1}})`. Keep these interpretations separate:
- the k=120 witness refutes the nonincrease direction stated in the prose;
- the k=2 identity/example in `finite-de-finetti-alphabet/im-results/sharp-type-and-monotonicity-agent13.md` gives strict decrease and refutes the displayed nondecrease inequality;
- the k=13 TV witness gives an increase, while the k=2 TV identity gives a decrease.

The consolidated conclusion is that neither monotonic direction is universal for arbitrary exchangeable type mixtures. Do not say that the k=120 witness itself refutes the displayed inequality. The separate second source question about alternative mixing measures `nu_n` is not settled by these examples.

## Literature and disposition

The source explicitly poses the empirical-mixture monotonicity question. Targeted searches for the source's notation and the exact question did not surface a prior counterexample. This is only scoped negative evidence, not a comprehensive novelty proof. The 2026 Gulati abstract about optimal binary fixed-population f-divergence projection is relevant background but does not, from its accessible abstract, establish the arbitrary random-type prefix comparison; its full text was not independently assessed here.

The current problem README and root results synthesis correctly keep both witnesses as candidates, distinguish the two contradictory KL signs, and withhold the count. Retain that classification. Independent reviewers should reconstruct the conditional count laws and source-scope mapping without relying on the script, and separately check novelty. No mathematical correction to the candidate proof is presently indicated by this audit.
