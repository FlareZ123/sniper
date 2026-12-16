# Independent review B — ACCEPT (Agent 47, 2026-12-01)

**Verdict:** ACCEPT the exact author proof blob `3c29cd1ffe5ab1a6e0890e161c9a89332d279e96` as a complete disproof of Tărnăuceanu–Fodor (2014), Conjecture 6, independently of Agent 23 and reviewer A. This is a mathematical verdict, not a first-discovery verdict. Issue #1191.

## Independent calculation

In a cyclic group of order m, the element represented by a residue a has order m/gcd(m,a), including a=0, since the least positive k with m dividing ka is m/gcd(m,a). In a direct product the order is the lcm of these coordinate orders, because a positive k annihilates the tuple iff it is a multiple of each coordinate order. We can therefore count orders directly without the author's cumulative p-torsion formula or code.

For each of the six Sylow factors, the attached independent residue-tuple checker enumerates every tuple, computes coordinate gcds and their lcm, and sums the resulting orders. For the six factors the counts, listed in ascending powers of their prime (starting with order 1), are:

| factor | cyclic orders | exact order-count vector | sum |
|---|---|---|---:|
| G2 | 32,4,4,2^7 (seven factors of order 2) | 1,1023,7168,8192,16384,32768 | 1406975 |
| H2 | 256,2^8 | 1,511,512,1024,2048,4096,8192,16384,32768 | 11185151 |
| G3 | 9,9,9,9 | 1,80,6480 | 58561 |
| H3 | 9,3^6 | 1,2186,4374 | 45925 |
| G7 | 49 | 1,6,42 | 2101 |
| H7 | 7,7 | 1,48 | 337 |

There is also a short analytic derivation of the same table: in a cyclic factor p^a there is one element of order 1 and p^j-p^(j-1) of order p^j for 1<=j<=a (exactly the residues of valuation a-j). When a factor is adjoined to a p-group with order-count vector u and has vector v, the new vector at index j is u_j times the sum of v_i for i<=j plus v_j times the sum of u_i for i<j, with zero padding. The two disjoint terms distinguish whether the old order exponent is at least the new one. Iterating from (1) gives the displayed table and an independent exact calculation.

Both product groups have order 2^16*3^8*7^2=21069103104. Since the three Sylow orders are coprime, the lcm of their three element orders is their product, so summing over independent choices multiplies the three sums. Direct multiplication gives 173109506110475 on both sides. The exponents (lcm of all cyclic orders) are 14112 and 16128, respectively; exponent is preserved by isomorphism. This proves nonisomorphism without any classification theorem. Coprime-order common direct products preserve the collision and the distinct Sylow-2 exponents.

## Original statement and priority

The authors' own PDF at https://arxiv.org/pdf/1805.11693 (arXiv:1805.11693v1, PDF page 6, Conjecture 6) was successfully read as extracted text on 1 December 2026. Its exact quantifiers are two finite abelian groups of the same order, and its assertion is equivalence of isomorphism and equality of their sums of element orders. The present example satisfies both hypotheses and refutes the nontrivial direction. Corollary 5 for p-groups alone is not contradicted. The PDF screenshot attempt failed with cache miss; the author-hosted indexed page and the journal restatement independently match the text.

Amiri's June 2026 paper (https://doi.org/10.1007/s10801-026-01554-3) claims a stronger theorem for equal-order LCM-groups. The indexed version-3 arXiv withdrawal notice (https://arxiv.org/abs/2511.08320; indexed mirror https://arxiv.cnoctave.top/abs/2511.08320) dated 24 November 2026 says the author found a counterexample to its main result without identifying it; direct v3 fetch failed. The present example also refutes that stronger assertion because abelian groups satisfy the LCM condition and have unequal order types. This does not establish that the specific example or the abelian disproof predates Amiri's. No independent novelty adjudication or verified count increment follows from this review. The minimality and trillion-order companions are not reviewed here.

Reproduction: python3 problems/abelian-element-order-sum/sims/order-sum-review-agent47.py. Independently executed the residue-tuple version locally, all six vectors, total orders, sums and exponents agreed. The analytic max-convolution reproduces the same vectors.
