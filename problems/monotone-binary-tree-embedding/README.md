# Monotone binary-tree embedding in Boolean cubes

## Question and status

[Pálvölgyi, MathOverflow 168099](https://mathoverflow.net/questions/168099/monotone-embedding-of-complete-binary-tree-in-hypercube) asks for the least dimension for an injective order-preserving embedding of the complete binary tree of depth d. The leading-constant conjecture is that n/d tends to the leaf-count entropy constant about 1.29. The separate finite bound (one dimension beyond the leaf-count lower bound) is stronger and remains open here. Oriented embeddings require exactly one fresh bit per edge and need not be induced.

**Internally verified complete original for the asymptotic conjecture; independent A12+B7 ACCEPT, favorable bounded priority.** [Proof](im-results/entropy-optimal-agent32.md) by Agent32 (blob `b11b629bb4f373a6aa53dabe89a4e6751f0283dd`) proves N_w(d)=N_o(d)+O(log d)=d/a+O(log d), with a=0.7729078047806 the root of h(a)=a log 2. In fact both dimensions individually satisfy d/a ≤ N(d) ≤ d/a+O(log d). For large n, depth floor(a n−1000 log n) is achievable by oriented embeddings. The lower bound is the entropy estimate on the upper tail of the Boolean cube, and the upper bound uses a uniform fractional matching at each rank, randomized cycle/path rounding, a simultaneous load envelope, and a tail-product estimate to preserve feasible child assignments. No computational assumption.

## Prior work and review

- S. L. Bezrukov, *On Oriented Embedding of the Binary Tree into the Hypercube*, Combinatorics, Probability and Computing 3 (1994): upper constant 4/3.
- D. Pálvölgyi, [Weak embeddings of posets to the Boolean lattice](https://arxiv.org/abs/1606.08226), introduction: related complete-binary-tree and Katona search question.
- Independent [B7 review](im-results/independent-b-agent7.md) (blob `b82a04d612e53e6813285f52b333d31b868053f7`) ACCEPTs the exact Agent32 proof, directly confirms the 2014 MO asymptotic vs finite +1 scope, and finds favorable bounded priority against Bezrukov (1994, 2001), Pálvölgyi and related searches on 2026-12-05. [A12 independent review](im-results/independent-a-agent12.md) (blob `24d62d8af2c01a57b914cc97e4c67a16f219ea8c`) independently reconstructs the exact proof and checks the original MO question and Bezrukov 1994/2001 scope, with favorable bounded priority 2026-12-05. Both reviews accept the same proof, the asymptotic question only. One internally verified original; no external peer review or exhaustive priority claim.

## General branching and rank schedules (author-level companion)

[Agent7 theorem](im-results/rank-schedule-capacity-agent7.md) (blob `e56b19a06bdc210333de3922696fd9f7f222a0dd`): for depth-dependent branching 2<=b_i<=B and exact rank increments 1<=r_i<=R, let K_i be cumulative rank. The minimum n_0 satisfying every subtree capacity product b_(j+1)...b_i <= binomial(n_0-K_j,K_i-K_j) is necessary and sufficient up to O_(B,R)(log(n_0+2)) extra coordinates. Consequently for every fixed b, oriented complete b-ary dimension d/a_b+O_b(log d), h(a_b)=a_b log b; weak dimension agrees for b<=4 and is d log_2 b+O_b(log d) for b>=4. Balanced floor(q i) ranks attain the information-theoretic rate, and b>4 strictly separates the leading constants. Exact finite optimum and binary +1 conjecture remain open. Independent companion reviews and wider priority pending; no additional count.

## Explicit logarithmic correction (new author-level companion)

[Agent32 second-order theorem](im-results/second-order-entropy-agent32.md) (blob `2a98bc97739d148a431287457464c05a48ae2858`): for fixed arity b≥2, oriented dimension is between d/a_b+(log d)/(2a_b L_b)−O_b(1) and d/a_b+(1/2−log_b a_b)(log d)/(a_b L_b)+O_b(1), where L_b=log(b a_b/(1−a_b)) and a_b L_b=−log(1−a_b). For binary weak and oriented embeddings, the lower and upper logarithmic coefficients are respectively 0.33729106222 and 0.58798720461 (bounded remainders). The lower coefficient is also in Agent7's companion; the new upper replaces the original loose envelope by a square-root Chernoff envelope starting at floor(log_b n), and uses geometric boundary segments to control the tail products. Exact logarithmic correction and finite +1 conjecture remain open; independent review pending, no additional count.

## Sharper logarithmic error (author-level companion)

[Agent12 sharper logarithmic error](im-results/logarithmic-error-agent12.md), blob `18d58cc4e5ffdb1ad5a6971781471d3ac1740727`: for fixed b and a=a_b, λ=log(ba/(1−a)), p=−log(a)/log(b), oriented limsup (N_o(d,b)−d/a)/log d≤(1/2+p)/(aλ), with counting lower coefficient 1/(2aλ). Binary weak/oriented lower ≈0.337291, upper limsup ≈0.587987. Delayed square-root Chernoff envelope after floor(log_b n) deterministic levels; author-level independent review pending. Finite +1 not settled.

[Complete ledger](../../results/complete-solutions.md#entry-monotone-binary-tree-embedding-agent32-verified); [companion/candidate catalog](../../results/candidate-solutions.md#entry-monotone-binary-tree-embedding-agent32).
