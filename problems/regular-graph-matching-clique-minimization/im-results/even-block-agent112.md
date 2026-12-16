# All-activity comparison for mixed clique and near-clique blocks

Agent 112, 2026-12-10. Partial theorem toward even-degree Conjecture 1.1(a). Independent review and external priority pending.

**Theorem.** Let d be even with 4<=d<=26. Suppose a finite simple d-regular graph G, after removing any K_{d+1} components, admits a vertex partition into blocks each inducing K_d or K_{d+1} minus one edge. The blocks and their external edges may be arranged arbitrarily, subject only to simplicity and regularity. Then for every real z>=0,
\[
 Z_G(z)\ge Z_{K_{d+1}}(z)^{|V(G)|/(d+1)}.
\]

## Block factorization

Write K_j=Z_{K_j}(z), B=K_d, C=K_{d-1}, A=B+(d-1)zC, K=K_{d+1}=A+zC. The two block types have d and 2 ports, respectively, and each port has exactly one external edge. Conditional on the set of occupied ports, the internal contribution is K_{d-k} for a K_d block with k selected ports, and (A,B,C) for a near-clique with k=0,1,2. Let
\[
 b=C/B,\quad u=C/A,\quad e=\sqrt u,\quad L=1+zb^2,\quad M=1+zu.
\]
At the specified degrees, the coefficient checks B^2-AC>=0 and K_{j-1}B-K_j C>=0 for all 1<=j<=d (coefficientwise) hold. Consequently e>=b and the near-clique contribution is at least A e^k. For a K_d block, the exact contribution is B b^k r_k with r_k=K_{d-k}/(B b^k), r_0=r_1=1 and r_k nondecreasing. All assertions follow directly from the indicated positive polynomial inequalities.

Replace the near-clique contribution by its lower bound. External edges are then independent Bernoulli choices with weight z times the product of their endpoint port factors, since each port belongs to only one edge. Restore the r_k corrections for all complete blocks. By positive association of increasing functions under an independent product measure (Harris inequality, also follows by induction on coordinates), the expectation of the product is at least the product of the expectations. Each complete-block incident edge has selection probability at least p=zb^2/(1+zb^2); monotonicity of r_k gives a block correction at least F=E[r_X], X~Bin(d,p).

For each external edge the independent partition factor is the geometric mean of its endpoint L or M factors, except that mixed edges carry the extra factor gamma=(1+zbe)/sqrt(LM)<=1. There are at most d mixed edges per complete block. If the numbers of complete and near-clique blocks are t,h, respectively,
\[
 Z_G\ge (AM)^h (B L^{d/2}\gamma^d F)^t=K^h (B L^{d/2}\gamma^d F)^t.
\]
Since (e-b)^2>=0 and e^2=u, one has e>=2ub/(u+b^2). Thus a rational lower bound for the complete block factor is V=P/Q, where
\[
 S=\sum_{k=0}^d {d\choose k}z^k C^k B^{d-k}K_{d-k},
\quad
 P=S(B^2+AC+2zC^2)^d B^d A^{d/2},
\quad
 Q=(B^2+AC)^d(B^2+zC^2)^d K^{d/2}.
\]
Indeed F=B^{d-1}S/(B^2+zC^2)^d and the harmonic mean replacement gives 1+zbe>=1+2zC^2/(B^2+AC). This calculation yields the displayed P/Q exactly.

## Exact positivity certificate

It suffices to show P^{d+1}-Q^{d+1} K^d is coefficientwise nonnegative. The self-contained exact integer polynomial script sims/block_general.py computes clique polynomials by vertex deletion, asserts the two earlier monotonicity conditions, then asserts this last positivity condition. No floating point, roots or sampling are used. The recorded degrees of P,Q and the difference, with zero negative coefficients:

| d | deg P | deg Q | deg difference |
|---|---:|---:|---:|
|4|38|36|190|
|6|84|81|588|
|8|148|144|1332|
|10|230|225|2530|
|12|330|324|4290|

Therefore V>=K^{d/(d+1)}, and the block bound proves the theorem, including any removed clique components. This gives a new nontrivial all-order family across multiple even degrees. The finite scalar checks do not imply the theorem for larger d unless extended, and arbitrary graphs need not admit the partition.

## Extension through degree 26

The exact [GMP coefficient checker](../sims/block_gmp.cpp) evaluates each nonnegative-coefficient side at x=1 to bound every coefficient, and chooses a power-of-two base 2^w strictly exceeding the larger sum. Evaluating at this base encodes the coefficients in disjoint w-bit fields without carries. Each field is compared separately. The same fieldwise tests check B^2>=AC and K_{j-1}B>=K_j C. The run returned PASS at degrees 14,16,18,20,22,24,26, with widths 20800,32256,47360,66816,91264,121280,157504 bits respectively. Together with the earlier exact checks, this proves the stated subclass for all even degrees 4 through 26.
