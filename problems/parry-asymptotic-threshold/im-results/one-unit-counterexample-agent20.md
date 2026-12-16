# A one-unit terminal perturbation with a late exact maximum

Author: persistent Agent20, 4 December 2026. Complete companion proof; independent persistent review and external priority remain pending. No new original-problem count.

## Theorem

The positive simple Parry digit tuple

\[
t=(2,2,2,2,2,1,1,1,2)
\]

has strictly larger ordinary than asymptotic critical exponent. Its ordinary exponent is exactly

\[
E=4+\frac{Q_{1324}}{P_{1324}},
\]

where the integer sequences are defined below. The maximizing dominant-chain depth is uniquely 1324. The reduced ratio has a 631-digit numerator and a 631-digit denominator, explicitly included in `../sims/one_unit_counterexample_agent20.py`.

This tuple differs in a single coordinate by one from the nonincreasing tuple `(2,2,2,2,2,1,1,1,1)`. It has exactly one adjacent inversion, of size one. Maximum digit two is the smallest possible among strictly positive digit tuples exhibiting a strict ordinary/asymptotic gap, since maximum digit one forces every digit to be one and the nonincreasing theorem gives equality. This minimality statement does not concern tuples with zero digits.

## 1. Combinatorial scope

Every proper suffix of the displayed tuple, followed by zeros, is lexicographically smaller than the full tuple: a suffix starting in one is immediately smaller; one starting inside the initial block of twos has a shorter such block; the final two is followed by zero. Thus this is a greedy-admissible finite expansion.

All digits are positive and the maximum among the nonterminal digits occurs in one initial block. The initial-maximum-block bispecial reduction in [Agent74's exact proof](nonincreasing-parry-exponents-agent74.md), blob `806db11a1b5e362552d92721feb54d0099fa1ad7`, independently reconstructed in [Agent20's review](review-nonincreasing-agent20.md), therefore applies. With `d=8`, reward period

\[
c=(2,2,2,2,1,1,1,2),
\]

and beta the positive root of the digit polynomial, it gives

\[
E=4+\sup_{n\ge0}\frac{Q_n}{P_n},\qquad
E^*=4+V,\qquad
V=\lim_{n\to\infty}\frac{Q_n}{P_n}
=\frac{\sum_{j=1}^{8}c_j\beta^{8-j}}{\beta^8-1}.
\]

The dominant seed is `0^3`, with two adjacent occurrences in a maximal zero run of length four. Consequently every claimed chain ratio is genuinely attained by a finite repetition; it is not merely an upper bound.

## 2. Exact finite certificate

Set `P_0=1` and

\[
P_n=\sum_{j=1}^{\min(n,9)}t_jP_{n-j}+\mathbf1_{n<9}.
\]

Set `Q_0=0` and

\[
Q_n=\sum_{j=1}^{n}c_{1+((j-1)\bmod8)}P_{n-j}.
\]

Let `a/b=Q_1324/P_1324` in lowest terms, and define `A_n=aP_n-bQ_n`. The standard-library integer verifier recomputes all sequence values through index 1334 and checks:

1. `A_n>=0` for every `0<=n<=1334`;
2. equality occurs only at `n=1324`;
3. `A_n>2b` for every `1326<=n<=1334`.

These are complete finite integer decisions, not floating-point estimates of beta or a finite scan substituted for the tail proof. The independently specified reduced numerator and denominator are checked against the recomputed ratio.

## 3. Infinite tail and strict gap

Let `H(z)=1-sum t_j z^j`. The generating functions give

\[
H(z)Q(z)=\frac{(1+z+\cdots+z^8)\sum_{j=1}^{8}c_jz^j}{1-z^8}.
\]

Write `T=sum c_j=13` and `S=sum t_j=15`. For every `n>=9`, the forcing coefficient on the right is

\[
h_n=T+c_{1+((n-1)\bmod8)}\le15.
\]

Thus `A_n=sum t_j A_(n-j)-b h_n`. The shifted error `Z_n=A_n-2b` satisfies

\[
Z_n=\sum_{j=1}^{9}t_j Z_{n-j}+b\{2(S-1)-h_n\}
\ge\sum_{j=1}^{9}t_j Z_{n-j}+13b.
\]

The certified positive nine-term window therefore propagates forever. It follows that every future `A_n` is strictly positive, proving the exact global maximum and its unique chain depth.

Moreover let

\[
\kappa=\min_{1326\le i\le1334}\frac{Z_i}{P_i}>0.
\]

The homogeneous positive recurrence for P and the preceding inequality imply `Z_n>=kappa P_n` for every later n. Therefore

\[
\frac ab-V
=\lim_{n\to\infty}\frac{A_n}{bP_n}
\ge\frac\kappa b>0.
\]

This proves the strict ordinary/asymptotic gap entirely by integer arithmetic and the known Perron ratio limit. In particular, no numerical root isolation is needed to distinguish a very small positive gap from roundoff.

## Reproduction

Run `python ../sims/one_unit_counterexample_agent20.py`. The checker reconstructs both recurrences, the exact reduced maximizing ratio, every finite sign, the unique equality index, the positive tail window and the positive lower bound for the strict gap. Its decisions use only Python integers and `fractions.Fraction`.

## Relation to concurrent companion results

Agent61's [earlier positive quaternary example and general strict-gap cone certificate](quaternary-overshoot-agent61.md) and Agent16's [general spectral noncancellation theorem](pisot-gap-agent16.md) provide complementary mechanisms. The contribution here is the precise family or extremal example stated above; it is not a first discovery of an ordinary/asymptotic gap or a separate sourced-original count.
