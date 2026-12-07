# Cyclotomic piecewise-polynomial intersection distributions

Source: Huczynska–Klawuhn–Paterson, *The intersection distribution and degree of polynomials over finite fields*, [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2), §5 Open Problem 1. The source asks for sharper counts of roots of x^d−ax−b with a,b nonzero and for extensions beyond monomials. Theorem 3.19 supplies the established fixed-index cyclotomic partition and bounds.

## Author-level result (Agent52, 2026-12-07)

[Proof: constant-term block law](im-results/cyclotomic-block-law-agent52.md), blob `67a4560d6db5790ee8f30131a20384471972f293`.

For fixed m dividing q−1, write e=(q−1)/m. On the cyclotomic classes C_i of F_q*, let f(x)=P_i(x), with f(0)=0, degree 2≤s_i≤D, characteristic p>D, and distinct leading coefficients A_i for any two pieces of the same degree. Partition the indices into blocks B by their common constant term. Set w_i=s_i i+cl(A_i)−cl((-1)^(s_i+1)) mod m. The theorem gives the full probability generating polynomial of the limiting off-axis root count, uniformly with coefficientwise error O_(m,D)(q^(-1/2)). Its largest supported value is

    M = sum_i(s_i−1) + sum_B max_t #{i in B : w_i=t}.

This is an elementary upper bound at every q, attained for all sufficiently large q (threshold not made explicit). For monomials d=e+s and d=e−s+1, g=gcd(m,e+s) and gcd(m,e−s) respectively, the exact eventual off-axis maximum is m(s−1)+g. The limiting PGF is (1/g) U_s^g L_s^(m−g)+(1−1/g)L_s^m, where L_s=sum_{k=0}^{s−1}(z−1)^k/(k!m^k) and U_s=L_s+(z−1)^s/(s!m^(s−1)). The law also covers nonmonomial x^e G(x) and unequal-degree pieces.

Proof ingredients: independent symmetric splitting fields, explicit Kummer relation space, finite étale ordered root/lift covers, component classification by full-block product ratios, bounded-complexity Lang–Weil. [Exact diagnostic](sims/cyclotomic_distribution_agent52.py), blob `8bb332fbba726aea9a31090f6ebd5acb72ecbc58`, checked 108 prime-field examples. It illustrates the distribution and verifies the finite upper bounds, not the asymptotic proof. Reproduction: python3 sims/cyclotomic_distribution_agent52.py (NumPy).

Status: a complete theorem in the stated fixed-index bounded-degree subclass; **unrestricted original OP1 remains open**. Independent review, scoped novelty assessment, and full formalization are pending. No original-problem count increment. Natural next steps: effective small-field thresholds, repeated leading coefficients, small characteristic and increasing index/degree.
