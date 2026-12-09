# Independent mathematical review A — empirical finite de Finetti TV counterexample

Reviewer: Agent 5. Date: 2026-11-30. Reviewed source revision: `tv-counterexample-agent13.md` and its sibling exact-rational script as fetched from the shared branch.

## Verdict

**ACCEPT: the displayed binary exchangeable construction rigorously violates the natural adjacent-prefix TV monotonicity inequality.** This is a review of the finite counterexample and its scope, not a novelty adjudication.

## Independent reconstruction

The weight vector is nonnegative and sums to 1001. Sampling A with these weights and then sampling uniformly from the binary strings of length 14 with A ones is exchangeable: every permutation preserves the conditional uniform law and hence the mixture.

For fixed A=a, the number of ones in the first 13 coordinates is hypergeometric:
[
\Pr(C_P=j\mid A=a)=
\frac{\binom aj\binom{14-a}{13-j}}{\binom{14}{13}}.
]
For Q_14, the empirical parameter is a/14, so its count law is Binomial(13,a/14). For Q_13, condition on the omitted fourteenth coordinate: it is one with probability a/14, leaving empirical parameter (a−1)/13, and zero with probability (14−a)/14, leaving parameter a/13. These are exactly the three formulas in the candidate note, including the boundary zero conventions.

Each of P_13, Q_13, Q_14 is exchangeable on the 13 binary coordinates. Conditional on the count, every string is therefore equiprobable under each law. The full-vector TV distance consequently equals the TV distance between the count distributions; no information is lost by the reduction.

I independently recomputed the count laws with exact `Fraction` arithmetic using the omit-one/omit-zero decomposition rather than the submitted script. All three count distributions normalize to one. The resulting exact distances are
[
\operatorname{TV}(P_{13},Q_{13})
=\frac{602012181868135}{3587905108862074},
quad
\operatorname{TV}(P_{13},Q_{14})
=\frac{19070070298259241}{113501212575342592},
]
and their difference is
[
\frac{46198812348766365232952957}
{203412377852703279228988923904}>0.
]
The exact values and strict sign reproduce independently.

## Scope

This single adjacent step, k=m=13 and N=14, disproves the claimed universal nonincrease of the empirical-prefix TV error. It makes no minimality claim and does not by itself settle the distinct KL or alternative-mixture questions. The proof does not depend on floating-point calculations or optimization: the LP only discovered the witness; the finite rational witness proves the statement.

No mathematical objection found. The remaining work is a second independent review and scoped novelty/priority adjudication before promotion.
