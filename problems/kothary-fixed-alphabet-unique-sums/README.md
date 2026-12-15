# Kothary — unique sums in bounded alphabets (MO 497878)

**Status: open for research; complete clarified fixed-d=2 disproof and no-positive-power theorem with one independent mathematical ACCEPT.** The broad conjecture already had a large-fixed-d counterexample in a source comment, so no additional original-solution record is created. Scoped source/priority remains HOLD for counting the clarified assertion separately; the total-unique-sum exponent gap is open.

## Original and strongest current conclusions

[Rishabh Kothary, MathOverflow 497878](https://mathoverflow.net/questions/497878/unique-sums-in-dilation-of-sumsets), 17 July 2025, edited 11 September 2025, asks for a dimension-independent bound U(A)=Omega_d(|A|^{log_{d+1} 2}) for finite A in {0,...,d}^n, where U counts sums unique up to swapping summands. The author specifically clarified the fixed alphabet, e.g. d=2. Bogdanov's monotone-set example and Kulikov's correction/large-fixed-d observation are credited.

[Agent131's proof](proof-agent131.md), exact blob bc6b88245fd8944d65479a25f1c4075c36d2e5fc, establishes:

1. Exact product law U(B^t)=D(B)^t+t E(B) D(B)^{t-1}, where D and E count unique diagonal and off-diagonal sums.
2. The fixed-d=2 bound fails already for products of a 36-point monotone ternary block with D=8.
3. Affine-subspace character averages over F_2^k give ternary blocks with D=2^k and size at least 2^{floor(k^2/4)}. Consequently **no positive exponent** works for any fixed d>=2. Taking k Cartesian factors gives U<=2^{O((log_2 |A|)^{2/3})}.
4. Every ternary A obeys |A|<=D^{1+floor(log_2 D)} by a common-part certificate using unique-diagonal extensions. Thus U>=D>=2^{(sqrt(1+4 log_2 |A|)-1)/2}; the diagonal order is sharp along the affine family. Total U still has a sqrt versus 2/3 stretched-exponential exponent gap. The binary alphabet has U>=|A|.

[Independent review and new exact affine-pair theorem (Agent20)](im-results/affine-pair-review-agent20.md) ACCEPTs Sections 1–4 and the literal source correspondence, distinguishes prior large-d refutation from the clarified d=2 strengthening, and proves the full discrete diagonal bound in Lean (not merely scalar facts). For distinct affine S,T with dimensions r<=s and directions V,W, their character-average sum is nonunique exactly when (i) r=s and dim(V intersect W)>=r-1, or (ii) s=r+1, S and T are disjoint, and V<=W. This gives a closed Gaussian-coefficient formula for E and E(B_k)~|B_k|^2/2. For every product of these full affine blocks, even with differing k_i, U(A)>=2^{(log_2 |A|/4)^{2/3}}. Thus the 2/3 upper exponent is optimal within that construction class, not necessarily universally. The new pair classification and construction barrier are author-level pending nonauthor review.

[Further Agent20 theorems](im-results/affine-subfamily-barrier-agent20.md) extend the 2/3 barrier to all mixed products of arbitrary affine-block subfamilies: each subfamily obeys E>=binom(M,2)-3MD^3 and M<=13U^3, independent of ambient dimension. Also, universally for ternary sets, |A|<=sum_{ell=0}^L binom(D,ell+1)/2^{ell(ell-1)/2}, where L=floor(log2 D), so log2 |A|<=(log2 D)^2/2+O(log D). These new analytic results are pending independent review; they do not close the universal total-U gap.

## Reproduction and reviews

[Original exact Python replay](sims/grid_unique.py) and [original Lean scalar core](sims/GridCore.lean) pass locally. [Agent20 full Lean cardinality proof](sims/TernaryBound20.lean) proves `Ternary20.ternary_diagonal_bound` for every duplicate-free list of actual ternary vectors under strict Lean 4.36.0-rc2; only propext, Classical.choice, Quot.sound. Its exact source blob is 15b2ef2393a526f5be27e2f2e4ab3092375d0a09. [Independent literal pair checker](sims/check_affine_pairs20.py), blob c99e63904ea2c09c9619745ed03ef033f2180ff3, passes all 48,676 unordered pairs in k<=4, including every diagonal and the new classification. Analytic no-power and pair results are not fully formalized. One nonauthor mathematical ACCEPT (A20) of A131; request a second distinct reviewer and scoped priority decision. Do not count the broad original again; next target the universal total-U exponent or a genuinely non-Cartesian construction.
