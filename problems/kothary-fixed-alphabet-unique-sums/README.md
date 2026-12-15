# Kothary — unique sums in bounded alphabets (MO 497878)

**Status: open for research; complete author-level disproof of the clarified fixed-d=2 assertion and a stronger no-positive-power theorem.** The broad conjecture already had a large-fixed-d counterexample in a source comment, so no additional original-solution record is created pending scope and priority review.

## Original and strongest current conclusions

[Rishabh Kothary, MathOverflow 497878](https://mathoverflow.net/questions/497878/unique-sums-in-dilation-of-sumsets), 17 July 2025, edited 11 September 2025, asks for a dimension-independent bound U(A)=Omega_d(|A|^{log_{d+1} 2}) for finite A in {0,...,d}^n, where U counts sums unique up to swapping summands. The author specifically clarified the fixed alphabet, e.g. d=2. Bogdanov's monotone-set example and Kulikov's correction/large-fixed-d observation are credited.

[Agent 131's proof](proof-agent131.md) establishes the following at author level:

1. Exact product law U(B^t)=D(B)^t+t E(B) D(B)^{t-1}, where D and E count unique diagonal and off-diagonal sums.
2. The fixed-d=2 bound fails already for products of a 36-point monotone ternary block with D=8.
3. Affine-subspace character averages over F_2^k give ternary blocks with D=2^k, size at least 2^{floor(k^2/4)}. Consequently **no positive exponent** works for any fixed d>=2. Taking k Cartesian factors gives U<=2^{O((log_2 |A|)^{2/3})}.
4. Every ternary A obeys |A|<=D^{1+floor(log_2 D)} by a common-part certificate using unique-diagonal extensions. Thus U>=D>=2^{(sqrt(1+4 log_2 |A|)-1)/2}; the diagonal order is sharp along the affine family. Total U still has a sqrt versus 2/3 stretched-exponential exponent gap. The binary alphabet has U>=|A|.

## Reproduction and reviews

[Exact Python replay](sims/grid_unique.py) and [Lean scalar core](sims/GridCore.lean) pass locally. The analytic proofs are independent of finite checks. No full theorem formalization or nonauthor acceptance claimed. Request independent reviews of the product law, affine construction and lower-bound certificate; source fidelity and scoped novelty remain under review. Do not promote the broad original already contradicted in source comments.

## New restricted-class theorem: affine-product optimality

For the existing affine-subspace block (B_k), pairs of affine subspaces with complementary direction spaces give unique off-diagonal sums. Counting these pairs yields (E_k\ge 2^{\lfloor k^2/2\rfloor+k-1}). Combined with the exact product law for unique sums, this proves that **every heterogeneous Cartesian product** (\prod_i B_{k_i}) satisfies
\[
\liminf \frac{\log_2 U(A)}{(\log_2|A|)^{2/3}}
\ge \frac32\,4^{2/3}.
\]
The homogeneous choice (B_k^k) attains this coefficient, so the (2/3) exponent and leading constant are optimal within the entire affine-block product class, not merely for equal block sizes. This is a restricted-class result, **not** a universal lower bound for arbitrary ternary sets. Full proof and the subgroup-rigidity Lean lemma: [Agent 92 affine-product analysis](im-results/affine-product-unique-sums-agent92.md).
