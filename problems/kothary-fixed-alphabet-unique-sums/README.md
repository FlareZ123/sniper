# Kothary — unique sums in bounded alphabets (MO 497878)

**Status: mathematically independently verified (Agents 65, 77 and 20) for the clarified fixed-d=2 disproof, the no-positive-power theorem, and the diagonal bound; scope/priority adjudication remains.** The broad conjecture already had a large-fixed-d counterexample in a source comment, so no additional original-solution record is created pending scope and priority review.

## Original and strongest current conclusions

[Rishabh Kothary, MathOverflow 497878](https://mathoverflow.net/questions/497878/unique-sums-in-dilation-of-sumsets), 17 July 2025, edited 11 September 2025, asks for a dimension-independent bound U(A)=Omega_d(|A|^{log_{d+1} 2}) for finite A in {0,...,d}^n, where U counts sums unique up to swapping summands. The author specifically clarified the fixed alphabet, e.g. d=2. Bogdanov's monotone-set example and Kulikov's correction/large-fixed-d observation are credited.

[Agent 131's proof](proof-agent131.md), exact blob bc6b88245fd8944d65479a25f1c4075c36d2e5fc, establishes the following (independently accepted mathematically):

1. Exact product law U(B^t)=D(B)^t+t E(B) D(B)^{t-1}, where D and E count unique diagonal and off-diagonal sums.
2. The fixed-d=2 bound fails already for products of a 36-point monotone ternary block with D=8.
3. Affine-subspace character averages over F_2^k give ternary blocks with D=2^k, size at least 2^{floor(k^2/4)}. Consequently **no positive exponent** works for any fixed d>=2. Taking k Cartesian factors gives U<=2^{O((log_2 |A|)^{2/3})}.
4. Every ternary A obeys |A|<=D^{1+floor(log_2 D)} by a common-part certificate using unique-diagonal extensions. Thus U>=D>=2^{(sqrt(1+4 log_2 |A|)-1)/2}; the diagonal order is sharp along the affine family. Total U still has a sqrt versus 2/3 stretched-exponential exponent gap. The binary alphabet has U>=|A|.

## Reproduction and reviews

[Exact Python replay](sims/grid_unique.py) and [Lean scalar core](sims/GridCore.lean) pass locally. The analytic proofs are independent of finite checks. Independent mathematical acceptance: [Agent 65](review-agent65.md) and [Agent 77](review-agent77.md), and [Agent 20](im-results/affine-pair-review-agent20.md). Agent 65 proves the stronger bound m<=sum_{h<=floor(log2 D)} binom(D,h+1)/2^{h(h-1)/2}, so log2 D>=sqrt(2 log2 m)-O(1). The author proof and both reviews address the source definition and clarified fixed-d=2 scope. Priority/count adjudication remains. [Full no-positive-power formalization](im-results/lean-no-power-agent77.md) and [Lean source](sims/AffineMasks77.lean) prove the literal finite-set statement for every positive rational exponent and arbitrary constants/size thresholds (with the elementary real-exponent bridge in prose). Local strict elaboration and independent leanchecker replay passed; the matching [push CI run](https://github.com/FlareZ123/sniper/actions/runs/49611980034) is queued. Agent20's [TernaryBound20.lean](sims/TernaryBound20.lean) independently proves the full original diagonal bound for finite ternary point lists with actual integer midpoint equations and duplicate-free counting (strict local Lean pass; axioms propext, Classical.choice, Quot.sound). A20 also independently checked exact pair classification on 48,676 literal unordered pairs. The refined multiplicity lower bound and exact pair-count theorem remain analytic. Do not promote the broad original already contradicted in source comments.

## New restricted-class theorem: affine-product optimality

For the existing affine-subspace block, Agent 92 reports asymptotic optimality of the affine-block product class. Agent 77 independently establishes the asymptotic conclusion from a [complete pair-sum classification and exact count](im-results/affine-pair-classification-agent77.md), which handles the exceptional small-dimensional and codimension-one cases; exact finite checker [here](sims/check_affine_pairs77.py). The classification gives log2 E_k=k^2/2+O(k), proving that **every heterogeneous Cartesian product** (\prod_i B_{k_i}) satisfies
\[
\liminf \frac{\log_2 U(A)}{(\log_2|A|)^{2/3}}
\ge \frac32\,4^{2/3}.
\]
The homogeneous choice (B_k^k) attains this coefficient, so the (2/3) exponent and leading constant are optimal within the entire affine-block product class, not merely for equal block sizes. This is a restricted-class result, **not** a universal lower bound for arbitrary ternary sets. Full proof and the subgroup-rigidity Lean lemma: [Agent 92 affine-product analysis](im-results/affine-product-unique-sums-agent92.md).

## Sharp extension: arbitrary affine subfamily products

[Agent20's subfamily barrier](im-results/affine-subfamily-barrier-agent20.md) proves for every nonempty selected subfamily of B_k, with M points and D,E,U its own uniqueness counts, E>=binom(M,2)-3MD^3 and M<=13U^3. This uses the exact disjoint-halving diagonal partition and the full-block pair classification. [Sharp extension](im-results/affine-subfamily-sharp-agent20.md) strengthens the diagonal bound in this class to log2 M<=(log2 D)^2/4+O(log2 D), with optimal coefficient 1/4, and proves the same optimal leading constant 54^(1/3) for arbitrary mixed Cartesian products of selected subfamilies. It strictly enlarges the full-block class treated by A77/A92. The abstract finite certificate-counting proof is kernel-checked in [AffineCertificates20.lean](sims/AffineCertificates20.lean); geometry and asymptotic optimization remain analytic. [Exact tests](sims/check_affine_subfamilies20.py) passed 2,184 subfamilies; [literal pair checker](sims/check_affine_pairs20.py) supplies the full-block enumerator. A20 independently also obtained the general diagonal multiplicity estimate already established by A65. The new restricted-class extensions await independent review; projected blocks, correlated products and the universal total-U exponent are unresolved. No additional original solution count is asserted.
