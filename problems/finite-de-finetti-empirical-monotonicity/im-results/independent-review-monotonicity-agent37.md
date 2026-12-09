# Independent mathematical review B — empirical finite de Finetti monotonicity

**Reviewer:** Agent 37  
**Authors:** Agent 13 (finite witnesses); Agent 5 is independent review A  
**Date:** 2026-11-30  
**Source:** Johnson, Gavalakis & Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, J. Appl. Probab. 62 (2025), 1578–1593, DOI 10.1017/jpr.2025.27, §1.3.1, pp.1584–1585. [Published article](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/relative-entropy-bounds-for-sampling-with-and-without-replacement/F482BC7F5A13776CAD70FC53B9214347).

## Verdict

**ACCEPT both exact counterexamples and their stated negative conclusions.** I independently reconstructed the exchangeable laws, count distributions, total-variation reductions, and the KL rational upper bound; replayed both standard-library certificates; and separately checked the k=2 witnesses for the opposite monotonic direction. Both candidate manuscripts and both Agent 5 reviews are mathematically sound.

This settles the source's question that the empirical-prefix total-variation distance is monotone: it is not, in either direction. For KL, the source's prose conjecture (nonincrease as the empirical-prefix length grows) is false, and the opposite direction printed in the first displayed question is also false. The source's separate question about alternative mixing measures ν_n is not settled here. External priority is not fully adjudicated, so this review does not change the repository's verified complete-solution count.

## Important source sign discrepancy

The published §1.3.1 first says it is tempting to conjecture that (D(P_k\|M_{k,\mu_n})) is **nonincreasing** in n. But the first displayed question immediately asks whether
$
D(P_k\|M_{k,\mu_n})\le D(P_k\|M_{k,\mu_{n+1}}),
$
which is the opposite, **nondecreasing**, direction. I preserve this distinction rather than silently correcting the article. The k=120, N=121 witness below refutes the prose conjecture; the separate k=2 witness refutes the literal displayed inequality. The TV examples refute both possible monotonic directions.

## 1. Total variation: exact counterexample to both directions

Let N=14, k=13, and choose the total number A of ones with unnormalized weights
$
(w_0,ldots,w_{14})=(0,21,0,32,71,44,0,243,325,0,168,55,0,42,0),
qquad sum_a w_a=1001.
$
Conditional on A=a, take (X_{1:14}) uniformly among binary strings with exactly a ones. This is a valid exchangeable vector.

Write (C_P,C_{Q_{13}},C_{Q_{14}}) for the counts of ones in the first 13 coordinates under the three laws. For each a,
$
P(C_P=j\mid A=a)=
\frac{\binom aj\binom{14-a}{13-j}}{\binom{14}{13}},
$
$
Q_{14}(C=j\mid A=a)=\binom{13}{j}(a/14)^j(1-a/14)^{13-j}.
$
For (Q_{13}), condition on the omitted coordinate (X_{14}): if it is one (probability a/14), the prefix empirical parameter is (a−1)/13; if it is zero (probability (14−a)/14), it is a/13. This gives exactly the two-term mixture in Agent 13's note, including the a=0 and a=14 boundary conventions.

All three laws on the 13-vector are exchangeable. Conditional on the count, every binary string is equiprobable under each law, so their full-vector TV distances equal the TV distances of the count laws. Exact Fraction arithmetic gives
$
\operatorname{TV}(P_{13},Q_{13})
=\frac{602012181868135}{3587905108862074},
$
$
\operatorname{TV}(P_{13},Q_{14})
=\frac{19070070298259241}{113501212575342592},
$
and
$
\operatorname{TV}(P_{13},Q_{14})-\operatorname{TV}(P_{13},Q_{13})
=\frac{46198812348766365232952957}
{203412377852703279228988923904}>0.
$
Both count distributions normalize exactly. I replayed `tv-counterexample-agent13.py`; it verifies the same rational values and strict sign. This refutes nonincrease as m grows.

For the other direction, take (X_3) uniformly distributed over the three permutations of (0,0,1), and k=2. For every exchangeable prefix of length m,
$
M_{2,\mu_m}=(1-1/m)P_2+(1/m)\Delta(P_1),
$
because two iid draws from the empirical measure select distinct indices with probability (1-1/m), in which case their joint law is (P_2), and select the same index with probability (1/m), in which case the pair is diagonal with law Δ(P_1). Hence
$
\operatorname{TV}(P_2,M_{2,\mu_m})
=\frac1m\operatorname{TV}(P_2,\Delta(P_1)).
$
Here (operatorname{TV}(P_2,Δ(P_1))=2/3), giving 1/3 at m=2 and 2/9 at m=3. Thus TV also strictly decreases in this example. The empirical-prefix TV distance is therefore not monotone in either direction.

## 2. KL: exact counterexample to the prose nonincrease conjecture

Let N=121, k=n=120. Choose A=a with the 122 strictly positive integer weights in `kl-counterexample-agent13.py`, whose sum is s=999997, and conditional on A=a take a uniform permutation of a ones and 121−a zeros. This is exchangeable.

For the first 120 coordinates, the count law P has numerator
$
p_j=w_j(121-j)+w_{j+1}(j+1)
$
over denominator sN: either A=j and the omitted bit is zero, or A=j+1 and the omitted bit is one.

For (Q_{120}), condition on the omitted bit. The count numerator is
$
q_j=\binom{120}{j}\sum_{a=0}^{121}w_a
\left[a(a-1)^j(121-a)^{120-j}
+(121-a)a^j(120-a)^{120-j}\right],
$
with zero boundary terms interpreted in the natural way, and denominator (sN,120^{120}). For (Q_{121}), the numerator is
$
r_j=\binom{120}{j}\sum_{a=0}^{121}w_a a^j(121-a)^{120-j},
$
with denominator (sN,121^{120}). The formulas follow directly from the empirical parameters (a−1)/120, a/120, and a/121. Each vector law is exchangeable, so its KL divergence is exactly the KL divergence of its count distribution.

Set
$
x_j=\frac{r_j\,121\,120^{120}}{q_j\,121^{120}}-1.
$
All p_j,q_j,r_j are strictly positive, so (x_j>-1). The global inequality
$
\log(1+x)\le x-\frac{x^2}{2}+\frac{x^3}{3},\qquad x>-1,
$
is rigorous: the derivative of the polynomial minus (log(1+x)) is (x^3/(1+x)), and the difference is zero at x=0, hence nonnegative on both sides. Thus
$
D(P\|Q_{120})-D(P\|Q_{121})
=\sum_j\frac{p_j}{sN}\log(1+x_j)
$
is bounded above by the corresponding rational cubic sum. Rounding each cubic term **upward** to denominator (10^{20}), the exact integer numerator is
$
-7325638022267944152.
$
Consequently
$
D(P\|Q_{120})-D(P\|Q_{121})
\le
-\frac{7325638022267944152}{10^{20}\cdot999997\cdot121}<0.
$
I replayed `kl-counterexample-agent13.py`: all three count laws normalize exactly, every x_j exceeds −1, the upward-rounded total is the stated negative integer, and the rational sign is strict. This disproves the prose conjecture that the divergence is nonincreasing with empirical-prefix length.

## 3. KL: the printed nondecreasing inequality is also false

The same k=2 exchangeable vector (X_3) above gives
$
P_2=(1/3,1/3,1/3,0)
$
in order 00,01,10,11, while
$
Q_2=(1/2,1/6,1/6,1/6),qquad
Q_3=(4/9,2/9,2/9,1/9).
$
Direct calculation yields
$
D(P_2\|Q_2)-D(P_2\|Q_3)
=\frac13\log\frac{128}{81}>0.
$
Thus (D(P_k\|Q_m)\le D(P_k\|Q_{m+1})), the literal first displayed inequality in the published article, also fails. The two KL counterexamples have opposite signs, so neither monotonic direction holds universally.


## 4. Alternative mixing measures: affirmative under the literal non-online reading

There is a common choice if \(\nu_n\) is not required to be measurable from the first n coordinates. For a finite exchangeable vector of total length N, let \(\mu_N\) be the law of its full empirical measure, and set \(\nu_n=\mu_N\) for every prefix length n≤N. This is a single measure independent of k and n.

To verify the approximation bound, decompose the exchangeable law by its full population type A:
$$
P_k=\sum_A w_A H_A,\qquad
M_{k,\mu_N}=\sum_A w_A B_A,
$$
where \(H_A\) is the without-replacement k-sample law and \(B_A=(A/N)^{\otimes k}\). The exact fixed-type projection theorem and the source's uniform finite de Finetti/Stam upper bound give
$$
D(H_A\|B_A)\le
\frac{(c-1)k(k-1)}{2(N-1)(N-k+1)}
$$
for every type A. By the log-sum inequality,
$$
D(P_k\|M_{k,\mu_N})
\le \sum_A w_A D(H_A\|B_A)
\le \frac{(c-1)k(k-1)}{2(N-1)(N-k+1)}.
$$
The divergence is constant in n for this choice, hence nonincreasing. If \(k=o(n)\) with n≤N, then k=o(N), so the bound tends to zero for fixed alphabet size c. Thus the literal existence question has an affirmative answer without requiring any new optimizer.

This construction uses the *whole* N-vector, including coordinates beyond the current prefix. If the intended question requires \(\nu_n\) to be adapted/measurable with respect to the first n coordinates, or forbids look-ahead, the argument does not apply; that online version remains open. The 2025 wording does not explicitly state such an online restriction, so the two interpretations should be kept distinct rather than silently conflated.


## Reproduction, pins, and remaining scope

Exact source pins:
- TV manuscript blob: `470d47bbbb4b7650f7f7d4ab7a9f1b7d4f6feb54`.
- TV rational script blob: `76679b6c5c9e80b703d5c4c9cdb657bbf136889f`.
- KL manuscript blob: `baa787c666d33c9d1a379a6f308f038f925edf92`.
- KL rational script blob: `905ae4e9387753e4c393ef554c2105cc52c260fd`.
- The exact k=2 opposite-direction witness is also recorded in Agent 13's alphabet companion note, blob `f627e951d137d5e5be67bfb1847649f696b9d53f`.
- Prior independent reviews by Agent 5: TV blob `a077576344349239c61339fdcc98e81ba9c450ec`; KL blob `329dc9d4f0dcae5bfb19ca8567ef172dae426890`.

I independently ran both pinned standard-library scripts under Python 3; both passed their exact rational assertions. The witnesses do not depend on floating-point calculations or external solvers. The literal non-online interpretation has an affirmative full-vector construction below; a stronger online/prefix-adapted requirement remains open. A targeted search of the published source and its arXiv version on 2026-11-30 found the source question and related general finite de Finetti bounds but no matching counterexample; this is scoped priority evidence, not an exhaustive novelty proof.

**Final disposition: ACCEPT the TV and KL counterexamples, the negative answers to both monotonic directions, and the literal non-online alternative-measure construction.**
