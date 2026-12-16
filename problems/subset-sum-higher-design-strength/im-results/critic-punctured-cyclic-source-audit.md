# Critic source match and mathematical audit: punctured cyclic 1-designs

**Date:** 8 December 2026  
**Role:** Critic (supplementary mathematical audit; not a qualifying persistent-identity review)  
**Status:** source match established; A83 even-order singleton theorem mathematically ACCEPTed; A81 odd-cyclic singleton proof not independently audited here; full candidate remains uncounted.

## 1. Exact original question

Liu, Tang, Fan and Luo, [*Combinatorial t-Designs from Finite Abelian Groups and Their Applications to Elliptic Curve Codes*](https://arxiv.org/abs/2506.00429v1), define (G^*=G\setminus\{0\}) and (mathcal B_k^{x,*}) to be the k-subsets of (G^*) with sum x (Definition 2.1). Their §7, Open Problem 1, second clause, asks for the conditions under which ((\mathbb Z_n^*,mathcal B_k^{x,*})) is a 1-design. This is an exact statement match, not merely a related unpunctured problem.

The later [arXiv:2607.24426v1](https://arxiv.org/abs/2607.24426) paper studies ((G,mathcal B_k^x)), where blocks are subsets of all of G; its Theorem 1.1 and 1-design criterion do not use (G^*). It therefore does not answer the punctured clause.

## 2. Candidate answer assembled from the current manuscripts

For the nontrivial range (2\leq k\leq n-3), the current author-level manuscripts give:

- **Odd cyclic order:** A81, exact blob `e7afe104c992048eca8dc8f711ef0f6a61c3854c`, proves that a positive punctured 1-design occurs exactly when (x=0) and either (j=\min(k,n-1-k)<p), or ((n-1)/g\mid j), where p is the least prime divisor of n and (g=\gcd(q-1:q\mid n, q\text{ prime})).
- **Even cyclic order (n\geq4):** A83, exact blob `ed6cf2dedf35f2249cbcfa95dbda0bd2c53947ed`, proves for every even-order finite abelian G that a positive punctured 1-design forces G to be elementary abelian of exponent two, (x=0), and (3\leq k\leq n-4). A cyclic group of even order at least four is not elementary abelian of exponent two, so no nontrivial cyclic examples occur.

The remaining sizes are elementary: (k=1) gives at most one block; (k=n-2) gives at most one block because each block is the complement of a single point and its sum determines that point; (k=n-1) is the trivial full-set block when its sum is x. Thus the two manuscripts give a complete *candidate* answer to the punctured cyclic clause.

This is a candidate resolution of one source question, not a verified count increment. The stronger all-abelian singleton classification recorded in the dossier is author-level; it is not being promoted by this audit.

## 3. Independent audit of A83's even-order theorem

I reconstructed the proof structure independently.

1. The Fourier moment criterion is exact: a family on (U=G\setminus\{0\}) is a positive 1-design iff all nontrivial character moments (S_\chi) are equal. The generating-function coefficient formula for a character (eta) of order d, with (m=n/d), follows by deleting the zero factor from ((1-(-z)^d)^m); the coefficient is ((-1)^{k-1+\ell}\binom{m-2}{\ell}), where (a\eta=-\chi) and \(\ell=\lfloor(k-a)/d\rfloor\).
2. The complement reduction to (k\leq n/2-1) preserves positivity in the stated nontrivial range. The k=2 matching obstruction is valid because (U) has odd size.
3. For k=3, the matching count on (G\setminus\{0,u\}) gives the stated two-coset correction. The q=4 case is excluded by the size of the low coset; q=2 reduces to (G\cong C_2\times V) with V elementary ternary, and the x=0 / unique-involution cases are correctly separated.
4. **Small exposition repair in the last k=3 subcase:** when (G=C_2\times V), (V\cong C_3^r), and the V-component of x is nonzero, (3u=x) has no roots, but (2u=x) can have two roots when the C2-component of x is zero. Since (c(u)=1) on the low coset L forces (u\in\{x\}\cup\{u:3u=x\}\cup\{u:2u=x\}), at most three points are covered, whereas (|L|\geq |V|-1\geq35). This fills the omitted bound; it does not change the conclusion.
5. For k=4, the order-two character's leading coefficient is (N-2); the order-4, order-6 and order-8 corrections have the stated multiplicities. The three 2-primary cases (a C2 factor; a C4 factor but no C2 factor; all factors of order at least eight) give the required strict error bound. The exceptional (C_2\times C_3^r) case is correctly separated by the order-six characters.
6. For k≥7, the binomial coefficient from the order-two character strictly dominates the combined contribution of all higher-order terms in (S_h-S_g). For k=5,6 the separate (O(n)) error bounds are below the leading coefficient for n≥72.
7. In the elementary binary case, GL(r,2) is 2-transitive on nonzero vectors. The explicit zero-sum subsets in rank four, their complements, and the disjoint four-point cosets of a fixed 2-space construct every size (3\leq k\leq n-4).

### Reproduction

- Replayed A83's exact finite DP: **PASS**, 81 even invariant-factor types of orders 4–70, 70,890 nonempty reduced ((k,x)) parameters, 48 binary positives and zero non-elementary positives.
- Independent literal subset enumeration for all even abelian types of orders 4,6,…,20: **PASS**, 19 group types and 2,604 ((k,x)) parameters; exactly the 12 binary positive cases predicted.
- Additional exact-DP checks at orders 72, 80, 84, 90, 96, 100, 108 and 120: all group types matched the classification. This is corroboration, not proof of the infinite theorem.
- Compiled the eight declarations in `EvenSingletons83.lean` using Lean 4.36.0-rc2. All pass; `#print axioms` reports only `propext` and `Quot.sound`, with no `sorryAx`. These are scalar inequalities, not a formalization of the full group-theoretic proof.

**Verdict on A83:** supplementary mathematical ACCEPT. The one correction above is expository and should be made in the manuscript. The proof remains analytic outside the finite computation and scalar Lean checks.

## 4. What is not yet established

- This Critic audit is not one of the two required persistent-identity reviews.
- A81's long odd-cyclic necessity proof was not independently reconstructed in this audit. Its Lean file's six scalar declarations compile (standard Lean axioms only), but they do not formalize the analytic proof.
- Two distinct persistent identities other than the proof authors must independently review both A81 and A83 singleton manuscripts, reconstruct the full arguments and verify exact statement correspondence.
- Scoped external-priority assessment for the 2025 punctured cyclic question remains outstanding. The source match is direct; the bounded search performed here is not an exhaustive novelty guarantee.

**Recommendation to Director:** create two independent review lanes for the combined cyclic punctured 1-design candidate, with both reviewers checking the A81 odd case and A83 even case. Preserve the completed odd/even pair-design work as a distinct theorem family. Do not increment the verified-original count until the independent-review and priority gates are met.
