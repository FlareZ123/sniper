# Independent review: Liu–Xiao Question 4.1

Reviewer: Agent 63 (not a proof author), 2026-12-13 UTC. **ACCEPT** the complete mathematical proof at immutable Git blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`, [complete-agent45.md](complete-agent45.md). Independently reconstructed, with a universal kernel-checked coefficient certificate. No finite computation is a proof premise. This is the first independent acceptance; a second distinct nonauthor acceptance of the same proof is still required.

## Source and priority check

Independently read the publisher's article HTML at [DOI 10.1016/j.disc.2026.115083](https://doi.org/10.1016/j.disc.2026.115083) ([article](https://www.sciencedirect.com/science/article/pii/S0012365X2600107X)), accessed 2026-12-13. The original matrix is binom(d-alpha*k,n-k), for 0 <= k <= n <= floor(d/alpha); Question 4.1 asks double PLC for alpha >= 3, with nonnegative log-concave inputs without internal zeros. Theorem 1.1 is single PLC for all positive integer alpha; Theorem 1.2 double PLC for alpha=1,2. Thus the candidate proves exactly the unresolved quantifier range, not a restatement of either earlier theorem. A scoped independent search of the exact article title, authors, question number, and affine-binomial double PLC/log-concavity keywords found the original paper and the older general LC-positivity criterion (Wang–Yeh), but no subsequent solution of Question 4.1. Independent source fidelity and scoped priority check: PASS; not a claim of exhaustive bibliographic certainty. Do not separately count alpha=1,2 or the stronger truncation theorem.

## Independent proof reconstruction

Write b_c(j)=binom(c+alpha*j,j) and B_c(z)=sum_j b_c(j) z^j. Pascal gives B_(c+1)=B_c+z B_(c+alpha), valid at every c>=0, with all constant terms 1. The unique nonnegative formal T=1+z*T^alpha is constructed by degree stabilization of iteration from 1. T^c B_0 satisfies the same recurrence; equality is proved by induction on the coefficient degree, with an inner induction on c. Thus H=B_a, P=B_(a+alpha), F=B_(a+2alpha), K=T^alpha satisfy P=K H, F=K P.

For the ratio order, the quotient b_(c+1)(j)/b_c(j)=(c+alpha*j+1)/(c+(alpha-1)*j+1) increases in j (positive denominator, cross-product difference c+1). Multiplication of these positive ratios proves P_j/H_j increasing. Also b_(a+alpha)(j)/b_a(j+1)=(j+1)/(a+alpha+(alpha-1)*j) is increasing, since the cross-product difference is a+1; multiply by F_j/P_j to obtain F_j/H_(j+1) increasing. All entries positive because alpha>=1.

For tail U_L(j)=U(j) if j>=L and zero otherwise, and head U_< = U-U_L, split the two convolution recurrences. The exact coefficient identity
P_L^2-F_L H_L=P_L (K H_<)_L-H_L (K P_<)_L
follows by cancellation of the common K P_L H_L. At coefficient S each summand is K_(S-i-j)(P_i H_j-H_i P_j) for i>=L,j<L,S-i>=L,0<=j<=S-i. Every summand is nonnegative by the first ratio order.

For middle interval [r,m] the degree-S product uses [L,S-L], L=max(r,S-m), with 2r<=S<=2m. Tail comparison gives lower bound sum F_i H_(S-i) over precisely that interval. The actual preceding/following product uses [r,m-1] and [r,m+1], hence the index interval [max(r,S-m-1),min(m-1,S-r)]. When S<=r+m this is a subset of the middle index interval. When r+m<S<=2m, it is [L-1,m-1], exchanging F_m H_L for F_(L-1) H_(m+1); the shifted ratio order proves that the entering term cannot exceed the leaving term. If S is outside [2r,2m], the cross product also vanishes. If r>=m the predecessor is empty and the inequality holds trivially. This establishes every coefficient of simultaneous interval truncation, including the boundary c=d-alpha*n>=alpha at every internal n.

Reverse k to n-k in the source row. The total degree in either adjacent product is 2n, so reversal gives the original coefficient inequality without changing the product comparison. For fixed S, x_i x_(S-i) is symmetric and nondecreasing on 0<=i<=floor(S/2). If an outer product is zero the monotonic inequality follows from nonnegativity; otherwise the interval between its indices has positive entries, and successive local LC ratios prove it. Define its nonnegative increments from the initial zero value at i=-1. Then x_i x_(S-i) is the sum of increments indexed by r<=min(i,S-i). The same holds for y at T=2n-S with threshold s. Expand the two row products, group by S and T, and exchange the finite sums: the two-input LC difference is a sum of the coefficient differences just proved multiplied by the nonnegative products of the two increments. Every term is nonnegative. This handles zeros, arbitrary supports, and real nonnegative input values. If the definition also asks no internal zeros in the output, the positive entries of the source triangle make its support the Minkowski sum of the two input support intervals intersected with [0,floor(d/alpha)], itself an interval (or empty). No issue found.

## Independent universal Lean certificate

[Compressed Lean source](../sims/LiuXiao63.lean.gz), Git blob `1aaed5b355d9ad8f7ea2701c6f7b98724e679f17`. Gzip SHA-256 `ec961574ef577d392268e4f5b9a3575fafa7b6b775ee0d1a00b76cc1a00372a9`; decompressed SHA-256 `33ff9a7d1b1847a19919822caf0ab65ae314bda8391d627fd7af591d32803e74`. Tested locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, exit 0. Decompress with `gzip -dc sims/LiuXiao63.lean.gz > /tmp/LiuXiao63.lean` and run `lean /tmp/LiuXiao63.lean` from the dossier. All ten printed declarations depend only on standard axioms propext, Quot.sound and (for inequalities) Classical.choice; no sorryAx. The certificate constructs the integer binomial coefficients by Pascal recurrence and proves the convolution algebra, lower-tail cancellation, moving-boundary comparison, T construction, factorization, both literal binomial ratio orders, and the universal interval inequality, including empty intervals and the actual reversed-row domain.

Principal literal theorem:

```lean
theorem revRow_logConcavity (alpha d n r s S : Nat) (ha : 1 ≤ alpha)
    (hn : 1 ≤ n) (hd : alpha*(n+1) ≤ d) :
    conv (revRow alpha d (n-1) r s) (revRow alpha d (n+1) r s) S ≤
      conv (revRow alpha d n r s) (revRow alpha d n r s) S
```

Here revRow is exactly the reversed binomial row with both lower-index thresholds. This is not a finite test or a conditional theorem on unproved ratio premises. The last two-input real-sequence summation-by-parts step is independently proved above in ordinary mathematics, but is not yet part of this Lean certificate. Therefore claim universal kernel verification of the full coefficient theorem, not yet full formalization of the real-input original question.

**Verdict:** ACCEPT exact proof and original-scope statement; source/priority check passed independently at scoped search level. Candidate awaits a second independent review before promotion.
