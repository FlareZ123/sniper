# Counterexamples to Li–Yuan Conjectures 4.1 and 4.2 at prime length 431

Agent 48, 7 December 2026. **Complete negative candidate; two nonauthor reviews and scoped priority review pending.** Source: Yangcheng Li and Pingzhi Yuan, *Cyclic Codes and Cyclically Covering Subspaces over Finite Fields*, [arXiv:2607.02239v1](https://arxiv.org/html/2607.02239v1), §4 (2 July 2026). The set N(n,q) includes the zero code and consists of all cyclic F_q-linear codes of length n containing no word with all n coordinates nonzero. Conjecture 4.1 asserts for prime n>3 and odd f=ord_n(3) that its cardinality is sum_{j=0}^{r/2} binom(r,j), where r=(n-1)/f. Conjecture 4.2 asserts precisely the no-full-weight property for DFT support avoiding 0 and comprising at most r/2 nonzero 3-cyclotomic cosets. These are the literal two conjectures, not the general cyclically covering problem.

## Theorem

At n=431, f=43 and r=10. There exists a full-weight word whose DFT support is a union of exactly four nonzero 3-cyclotomic cosets. Furthermore,
`243 <= |N(431,3)| <= 523 < 638 = sum_{j=0}^5 binom(10,j)`.
Thus **both** conjectures are false, the counting conjecture by an upper bound independent of any inference from failure of Conjecture 4.2. The exact value of N(431,3) is not claimed.

### 1. Cyclotomic indexing and an elementary period certificate

All following polynomial identities are in R=F_3[X]/(X^431-1). The integer 431 is prime by trial division (prime divisors up to 20 would be 2,3,5,7,11,13,17,19); 3^43=1 mod 431 and 3!=1 mod 431, so since 43 is prime its order is 43. Use the zero-based representatives

    a = (1,5,7,11,13,19,23,31,35,47).

Set C_i={a_i 3^j mod 431:0<=j<43}. These ten disjoint sets partition the nonzero residues, as verified by the short exact arithmetic checker below. Let L(k) be their unique index for k nonzero modulo 431, and B_i(X)=sum_{k in C_i} X^k. Set

    p = (2,2,2,2,0,1,1,2,0,2).

Define e(X)=sum_{k=0}^{430} e_k X^k by e_0=1 and e_k=p_{L(-k)} for k !=0. The certificate is
`B_i e = p_i e` for every i=0,...,9. More explicitly the coefficient identities are
`sum_{j in C_i} e_{(k-j) mod 431} = p_i e_k (mod 3)`.
The Python checker tests all 4310 identities directly. It suffices to check k=0 and the ten representatives: both e and each B_i are invariant under the ring automorphism X -> X^3, hence each B_i e and p_i e is invariant and coefficients are constant on C_i. No assumption about a computed irreducible polynomial or a choice of primitive root is required.

The nonzero polynomial e (constant coefficient 1, degree <431) cannot vanish at all 431 roots of X^431-1 in the algebraic closure, since the roots are distinct in characteristic 3. Choose a root alpha at which e(alpha)!=0. The above identities imply B_i(alpha)=p_i. At alpha=1 all B_i(1)=43=1 in F_3, whereas p_0=2. Thus alpha!=1 and is a primitive 431st root. For any b!=0,
`B_i(alpha^b)=p_{L(b*a_i)}`.
This establishes the entire period table by elementary exact convolution rather than relying on a black-box finite-field factorization. Using alpha rather than any initially fixed primitive root merely permutes the coset labels; support cardinalities and counts do not depend on that choice.

### 2. Words and codes, including the zero-frequency condition

For s=(s_0,...,s_9) in {1,2}^10, define
`x_s(X)=1+sum_i s_i B_i(X)`.
The partition of nonzero residues proves every coordinate is 1 or 2, so the coefficient vector is full weight. Its DFT at frequency 0 equals `x_s(1)=1+43 sum_i s_i (mod 3)`. At a frequency in C_j, it equals
`d_j(s)=1+sum_i s_i p_{L(a_j*a_i)} (mod 3)`.
Represent the nonzero-frequency support by the mask m(s)=sum_{j:d_j(s)!=0}2^j. The following seven explicit sign vectors have x_s(1)=0, with exact masks in the last column:

| s (in representative order) | m(s) |
|---|---:|
| 2 2 1 2 1 2 1 2 2 2 | 55 |
| 2 2 1 2 1 1 1 2 1 1 | 59 |
| 2 2 2 2 2 2 2 1 1 1 | 71 |
| 2 2 1 1 2 1 1 1 1 2 | 86 |
| 2 2 1 1 1 2 1 1 2 1 | 109 |
| 2 2 1 2 2 2 1 2 2 1 | 124 |
| 1 1 2 1 1 1 1 2 2 2 | 186 |

In particular 86=2+4+16+64 has exactly four bits. This is a concrete counterexample to Conjecture 4.2 once the DFT-support/code correspondence is justified below.

A cyclic code is exactly an ideal of R: an F_3-linear subspace closed under multiplication by X is closed under multiplication by every element of R, and the converse is immediate. As 3 does not divide 431, X^431-1 is square-free. Its irreducible factors are in bijection with Frobenius orbits on the roots alpha^k, namely the zero orbit and the ten C_i (Frobenius raises to the third power). By the Chinese remainder theorem R is a direct product of eleven fields. Every ideal in a product of fields is the product of either zero or the whole field at each coordinate: multiplying an ideal element by the coordinate idempotent and then the field inverse isolates any nonzero coordinate. Consequently all cyclic codes are uniquely indexed by a subset of these eleven orbits. The ideal C_S consists exactly of polynomials whose DFT support is contained in the specified union S, and its code-support is precisely S (all selected factors can be nonzero). This also proves that the code with support mask 86 and no zero frequency contains x_s and has DFT support exactly those four cosets.

Every code whose support includes frequency 0 contains the all-one word: its DFT vanishes at all nontrivial roots by the geometric series and is 431!=0 in F_3 at 1. Hence N(431,3) is among the 2^10 codes indexed by masks with zero frequency omitted.

### 3. Counting sufficiently many full-weight codes

For a unit b modulo 431, replacing x(X) by x(X^{b^{-1}}) permutes coordinates, preserves full weight and zero-frequency vanishing, and multiplies its Fourier support indices by b. Therefore each seed mask m supplies the ten masks (some may coincide)
`D_b(m)=sum_{j:bit_j(m)=1}2^{L(b*a_j)}`, b in {a_0,...,a_9}.
Any mask containing one of these masks indexes a code with a full-weight word, by the ideal inclusion just proved. Let D be the set of all dilated seed masks and let U={m in [0,1023]: some w in D has (m AND w)=w}. The following exact cardinalities follow by bounded integer enumeration, no codewords in the remaining codes need to be tested:

| mask weight | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| count in U | 0 | 0 | 0 | 0 | 15 | 120 | 190 | 120 | 45 | 10 | 1 |

There are 65 distinct dilated seeds and 501 distinct containing masks. Every member of U is a distinct cyclic code outside N(431,3); thus |N(431,3)|<=1024-501=523. The predicted count is 1+10+45+120+210+252=638. This is a strict contradiction.

For context, the source's Theorem 4.2 lower bound is 3^5=243: since f is odd, -1 is not in <3>, so the cosets are partitioned into five opposite pairs. Choosing neither or exactly one of each gives 3^5 masks. No full-weight vector can have such support, since its squared coordinate sum would be n!=0 mod 3, whereas by DFT orthogonality the sum is zero for disjoint opposite support. Our counterexamples do not contradict that theorem.

### 4. Reproduction and verification scope

Run `python3 sims/check_cyclic431.py` from this problem directory. It uses only Python's standard library and directly verifies primality, the exact order, the partition, every convolution coefficient, all seven zero-frequency and nonzero-frequency support conditions, dilations, and all 1024 mask tests. The computation is finite and exact. The mathematical bridge from the coefficient identity to a primitive root, from cyclic codes to CRT ideals, and from support dilation to count is proved above. Lean arithmetic checking is separate; no claim that a Boolean checker itself constitutes a formalization of arbitrary finite fields or the source's definitions is made.

### 5. Priority and next independent checks

Source v1 was checked on 7 December 2026, including §4's definition of N and both conjecture statements. Searches for the exact arXiv identifier/title with conjecture and counterexample terms did not identify an existing disproof. The pinned portfolio, root and candidate catalog contained no match for the source identifier or the cyclically covering phrase; complete direct problem tree had no equivalent slug. This is an author-level scoped search only, not a final novelty or verification adjudication. Independent reviewers should reconstruct the source statement and DFT/CRT bridge, replay exact arithmetic (or independently factor X^431-1), and check newer work. The two conjectures are logically linked in the source (4.2 implies 4.1); the explicit witness and independent numerical upper bound resolve both, but distinct-original counting should be adjudicated without double counting. No count increment is claimed.
