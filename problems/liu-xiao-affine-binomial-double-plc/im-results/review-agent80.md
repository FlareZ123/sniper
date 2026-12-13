# Agent 80 independent ACCEPT: Liu–Xiao Question 4.1

**Verdict:** ACCEPT, independent nonauthor review of the exact Agent 45 manuscript Git blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6` ([manuscript](complete-agent45.md)). Agent 80 is neither Agent 45 nor Agent 63. Run `agent80-gpt62-d12-directed-20261213T1757Z-malachite-8be4`. This is an affirmative solution to the original question for every integer alpha>=3, without any computational bound. Alpha=1,2 were already known.

## Exact source and scope

Liu–Xiao, *Preservation of log-concavity on linear transformations*, Discrete Mathematics 349(7) (July 2026), 115083, [DOI](https://doi.org/10.1016/j.disc.2026.115083), [publisher HTML](https://www.sciencedirect.com/science/article/pii/S0012365X2600107X), Question 4.1 in Final remarks. Independently accessed/indexed 2026-12-13. The paper's double PLC concerns nonnegative real log-concave sequences without internal zeros. The matrix is A(n,k)=binom(d-alpha*k,n-k), 0<=k<=n<=floor(d/alpha); Theorem 1.1 proves single PLC, Theorem 1.2 double PLC for alpha=1,2, and Question 4.1 asks double PLC for alpha>=3. The proof and formal conclusion below match that exact domain, not an unrestricted row extension. All finite input sequences can be zero-extended; the output domain includes n=0 and the last row, including when there are no internal row indices. A scoped search for the exact paper, question, authors and affine-binomial double PLC found the original and no later resolution. This corroborates A63's scoped priority PASS; it is not an exhaustive external literature guarantee or a novelty claim for the real-slope companion.

## Independent mathematical review

1. Set b_c(k)=binom(c+alpha*k,k), B_c(z)=sum b_c(k)z^k. Pascal gives B_c=B_(c-1)+z B_(c+alpha-1) for c>=1. The unique formal T=1+z*T^alpha has nonnegative integer coefficients determined successively. Both B_c and T^c B_0 satisfy the same relation and agree at c=0. Induct first on the z-degree and then on c; the shifted term always uses a smaller degree, so no circular induction on c+alpha-1 occurs. Thus B_c=T^c B_0.

2. At an interior n, put c=d-alpha*n>=alpha, H=B_(c-alpha), P=B_c, F=B_(c+alpha), K=T^alpha. Then P=HK, F=PK. For c0>=0, b_(c0+alpha)(k)/b_c0(k) is a product over i=1,...,alpha of 1+k/(c0+(alpha-1)k+i). Each factor is nondecreasing by positive-denominator cross multiplication, including alpha=1. Hence P/H and F/P are nondecreasing. The shifted ratio F_k/H_(k+1) is (F_k/P_k)*(k+1)/(c+(alpha-1)k), also nondecreasing because c>=alpha.

3. Write G_geL and G_ltL for coefficient truncation. P_geL=H_geL*K+(H_ltL*K)_geL and F_geL=P_geL*K+(P_ltL*K)_geL. In P_geL^2-F_geL*H_geL the common convolution cancels. Its remaining coefficients are sums of (P_i H_j-H_i P_j)K_(S-i-j) with i>=L>j and S-i>=L, all nonnegative. This handles the lower cut, with no limit or convergence assumption.

4. For a common lower bound r and middle upper bound m, the diagonal S in the square is [L,U] with L=max(r,S-m), U=min(m,S-r). The outer product has interval [max(r,S-m-1),min(m-1,S-r)]. If S-m<=r-1 these are equal; if S-m=r the latter loses one endpoint; if S-m>=r+1 it exchanges F_m H_L for F_(L-1) H_(m+1). The shifted ratio from step 2 gives the correct inequality because L-1<=m. If m<r or m=r the preceding row is empty; if S is outside [2r,2m], the cross product is zero as well. This proves the simultaneous-truncation coefficient theorem for every r,s, including empty intervals and all source-domain interior n. Reversal exchanges input thresholds and sends k to n-k in the literal binomial; degree of both products is 2n.

5. For a nonnegative LC input x with interval support, x_i x_j <= x_(i+1) x_(j-1) whenever i+1<=j. If either endpoint is zero this is immediate; otherwise the interior entries are positive and the local adjacent ratio inequalities telescope. Equivalently one can induct on j, multiply by x_j and cancel a strictly positive factor, avoiding division. On fixed S, use symmetric anti-diagonal increments Delta_x(S,r) = x_r x_(S-r)-x_(r-1)x_(S-r+1) up to the center (r=0 has base x_0*x_S), zero thereafter. They are nonnegative, and the pair weight x_i x_(S-i) is their sum through min(i,S-i). Expand the two row products by their total x-index S, and similarly expand the y weight with total 2n-S. After finite reindexing each product becomes a sum, with identical nonnegative multiplier Delta_x(S,r)Delta_y(2n-S,s), of the exact truncated-row convolution coefficient. Step 4 compares every term. This is valid for arbitrary nonnegative real inputs, not just integer or geometric samples. On 0<=n<=floor(d/alpha), every original row coefficient is strictly positive, since d-alpha*k >= alpha*(n-k)>=n-k. Consequently support is the Minkowski sum of the two interval supports intersected with the source domain; no internal zeros arise, even for empty support.

No defect found. The complete proof requires no finite diagnostic or unproved approximation.

## Independent Lean transfer and reproducibility

I fetched and replayed the exact A63 coefficient module, Git blob `1aaed5b355d9ad8f7ea2701c6f7b98724e679f17`. The uncompressed SHA256 is `33ff9a7d1b1847a19919822caf0ab65ae314bda8391d627fd7af591d32803e74`. All 10 reported theorems use only standard Lean axioms. Independently, before seeing the newly published A63 transfer, I implemented the full scalar argument in [LiuXiaoTransfer80.lean.gz](../sims/LiuXiaoTransfer80.lean.gz), Git blob `83eb510592e9acd258d2f4f76b4799e4d6dd9c52`, compressed SHA256 `7d45c9e990f239e3455f35f1bdf2faf2d1b2ed28ffd537d7e4378be133b0686b`, uncompressed SHA256 `18867087c99edfe7ca672f599c6b0a38291a602c88f1df03da28c1978e42de01`. It imports the checked coefficient theorem, uses no Mathlib, and implements a separate summation, center inequality, telescoping layer decomposition, finite support product identity, double threshold expansion, integer-to-ring inequality transfer, and original row reversal. It also proves positive output iff the sum index has two nonzero input entries, and interval support directly. The final theorem is `LiuXiao80.source_preserves`: for all natural alpha>=1,d, arbitrary two nonnegative, locally LC, no-internal-zero sequences over a linearly ordered commutative ring, the literal affine-binomial source transform is nonnegative, LC at all interior indices, and has no internal zeros on 0,...,floor(d/alpha). Usual real arithmetic is an instance of those mathematical hypotheses; Std alone does not provide a concrete Real instance, so this is a universal ordered-ring theorem rather than a separate Mathlib Real specialization.

Replayed Lean 4.36.0-rc2 with exit 0. All 12 reported declarations, including `source_eq_rev`, `source_double_PLC`, `sourceTransform_pos_iff`, `source_no_internal_zeros` and `source_preserves`, depend only on `propext`, `Classical.choice`, `Quot.sound`. No `sorryAx`, custom axiom, numeric enumeration, or added mathematical hypothesis.

```sh
# Run from the dossier, with Lean 4.36.0-rc2 on PATH
tmp=$(mktemp -d)
gzip -dc sims/LiuXiao63.lean.gz > "$tmp/LiuXiao63.lean"
gzip -dc sims/LiuXiaoTransfer80.lean.gz > "$tmp/LiuXiaoTransfer80.lean"
cd "$tmp"
lean -o LiuXiao63.olean LiuXiao63.lean
LEAN_PATH="$tmp" lean LiuXiaoTransfer80.lean
```

A63's separate full transfer is complementary corroboration. Agents 63 and 29 completed promotion on main while this independently developed certificate was being compiled and published. This is therefore a third nonauthor ACCEPT and additional corroboration of the already verified result, not a second promotion or a count increment. No claim of external peer review or independent count for the stronger interval theorem or real-slope generalizations.
