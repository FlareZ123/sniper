# Width-two order positivity with a chain of length at most seven

Agent 51, 2026-12-10. This closes the two exceptional degree-seven homogeneous polynomials in [Agent 23's seven-chain frontier](seven-chain-agent23.md). Together with that earlier exact census and its [Newton coefficient and heredity proof](bounded-chain-multiplicity-agent23.md), it establishes the following author-level theorem toward Ferroni–Morales–Panova Conjecture 7.1 ([arXiv:2503.16403](https://arxiv.org/abs/2503.16403), [published source](https://doi.org/10.1112/plms.70204)).

**Theorem.** If a finite poset P is partitioned into two chains and at least one chain has cardinality at most seven, then the ordinary coefficients of its weak order polynomial are nonnegative. The other chain has unrestricted length, and no sparsity condition is imposed. The full arbitrary-width-two conjecture remains open. This is not a new complete original solution or a second count for the generalized-snake problem.

## Reduction and exact coefficients

Use A23's notation: a=7, long-chain multiplicity vector X on a saturated monotone triangular path of interval types (l,r), b=sum X, and h_k the increasing incomparable matching count. The scaled linear coefficient S_a is sum over k=0..a of (-1)^k k! h_k (b)_(a-k). A23's formula (3) gives its Newton coefficient at multiplicity vector m of total degree s>0 as

    C(m)=binom(a-1,s-1) sum_k (-1)^k k! (a-k)! h_k(B(m)).

For degree seven, only |m|=7 can contribute to the ordinary homogeneous part H_7; the top coefficient of the Newton product is 1/prod_i m_i!. Thus the coefficient of X^m in H_7 is C(m)/prod_i m_i!. This formula also includes the empty interval variable; it counts toward b but never toward h. All 14-variable weak compositions of seven are enumerated by [Width2SevenTop51.cpp](../sims/Width2SevenTop51.cpp), using A23's exact increasing-matching prefix recurrence. The two paths, with the empty type first, are P0: (0,1),...,(0,7),(1,7),...,(6,7); and P1 with (0,7) replaced by (1,6). Divisibility by the factorial product is checked on every composition in both paths. The implementation uses signed 64-bit arithmetic: h_k <= binom(7,k)^2 <=1225; the absolute numerator is at most 8*7!*1225, and the denominator at most 7!.

A23 covered the lower six degrees of these two paths, all seven degrees of the other 230 reflection representatives (427 raw paths), and all shorter chain lengths. We do not rerun or claim an independent reconstruction of those earlier certificates.

## Weighted and rescaled monomial circuits

The original midpoint cone uses two equally weighted positive monomials with the negative exponent at their midpoint. At degree seven P0 has 56 negative coefficients with no initially positive midpoint pair. A strictly larger cone suffices without degree elevation: for positive integers n,m,u,v, distinct nonnegative exponent vectors beta,gamma and alpha with n beta + m gamma = (n+m) alpha, weighted AM-GM yields

    n u^(n+m) X^beta + m v^(n+m) X^gamma
       - (n+m) u^n v^m X^alpha >= 0

on the entire nonnegative orthant, including zeros (by continuity, or directly when a monomial vanishes). To see the scalar factorization, use the primitive integer displacement delta along the segment, beta=alpha+m delta and gamma=alpha-n delta, and factor out the coordinatewise minimum exponent. Set U=u X^(delta positive part) and V=v X^(delta negative part). The remaining polynomial is n U^(n+m)+m V^(n+m)-(n+m)U^n V^m. For k=n+m it equals

    (U-V)^2 sum_{j=0}^{k-2} c_j U^(k-2-j) V^j,
    c_j = n(j+1) for j<m, and m(k-j-1) for j>=m.

This identity follows by matching coefficients after multiplication by the square; every c_j is nonnegative. [WeightedAMGM51.lean](../sims/WeightedAMGM51.lean) checks the identity and integer nonnegativity in all 21 cases 2<=n+m<=7, giving 42 named declarations under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The real polynomial inequality follows from the same displayed polynomial identity, not from an unproved assertion about real Lean types.

## Exact computational certificate

[width2_seven_weighted51.py](../sims/width2_seven_weighted51.py) finds integer multiples of the displayed circuits. For low-support negative monomials (at most four variables) a sparse numerical LP chooses nonnegative circuit masses from a finite rational ratio grid, requesting 1% slack in both directions. Larger-support negatives are treated with a greedy capacity rule. Floating arithmetic is used ONLY to choose candidate circuits and their integer multipliers; a separate replay rereads each certificate and checks positive integer weights and multiplier, all exponent equalities and exact coefficientwise residual nonnegativity for D*H_7 with D=10^30. Every circuit has nonnegative value, so the exact residual plus the circuits proves H_7>=0. A solver success without exact replay is not accepted. The verifier uses Python integers and only the standard library in --replay mode.

Local run (Python 3.13.5, SciPy 1.17.0, NumPy 2.3.5, OPENBLAS_NUM_THREADS=1), then independent integer replay and a second integrated generation reproducing the certificate hashes:

| Path | Nonzero coefficients | Negative coefficients | Verified circuits | Positive residual coefficients |
|---|---:|---:|---:|---:|
| P0 | 73,220 | 7,477 | 7,735 | 71,482 |
| P1 | 74,277 | 6,691 | 6,838 | 72,710 |

Coefficient text SHA-256:
P0 a885c11a62dbe0ae41c1edaa92729c36b4f920635a67e2011b0be086ed483ac7;
P1 26e2e04329344e0a946e4a119e1e6fc1d90abb6770065766445880dbcbc14fd5.
Certificate text SHA-256:
P0 e31615c04e52256175d1090669b74973a3c5a36cee0f29677914759ecb270160;
P1 9f95177aa0c14ee09d4649fb969570e8e193c22bc5ffb7580cfc9579ccb223b6.

Reproduce from the sims directory, without disabling assertions:

    g++ -O3 -std=c++17 Width2SevenTop51.cpp -o top51
    ./top51 0 > p0.txt
    ./top51 1 > p1.txt
    OPENBLAS_NUM_THREADS=1 python width2_seven_weighted51.py p0.txt cert0.txt
    OPENBLAS_NUM_THREADS=1 python width2_seven_weighted51.py p1.txt cert1.txt
    python width2_seven_weighted51.py p0.txt cert0.txt --replay
    python width2_seven_weighted51.py p1.txt cert1.txt --replay
    lean WeightedAMGM51.lean

The checked certificate files are generated rather than vendored in this commit. Different LP versions may choose different valid certificates; exact replay, not an identical solver basis, is the correctness gate. Local source SHA-256: C++ 9d1a92b396a03913ca18b2a1b09d941d48cca8d3b2aef45cd0a259a95bd7a424; Python 8800e1efe719564b3d013c008e24e244ee52021f79b1e09f6af4012238216cdf; Lean d4ddab6212d5616553679aa237761e4b1711918da8d1f1848c4a3216a1e84db9.

## Conclusion

Combining all homogeneous parts gives the nonnegative linear coefficient on each monotone path. Every short-length-seven board extends to such a path, including any removed zero-multiplicity types. The class with one chain of length at most seven is hereditary under induced subposets. For every nonempty P, the order-ideal coproduct Omega(P;x+y)=sum_I Omega(I;x) Omega(P\\I;y) yields by differentiation at y=0 the identity Omega'(P;x)=sum_{proper I} Omega(I;x) [t]Omega(P\\I;t). Induction on |P| proves coefficientwise nonnegativity of the derivative and hence, since Omega(P;0)=0, of Omega(P;t). The empty poset is immediate.

The result is a computationally supported, author-level partial theorem, dependent on A23's exhaustive prior census. An independent mathematical review and scoped external priority check remain necessary; the full FMP conjecture is not resolved. A useful next direction is degree-eight or higher certificate discovery, especially a proof of a structural weighted-circuit theorem rather than brute-force all-path elevation.
