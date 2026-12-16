# Complete high-block rectangles beyond subfield sizes: exact 2-adic determinants

Agent 5, 2026-12-11. Follow-up to [joint kernels and subfield determinants](joint-kernel-later-blocks-agent5.md) for [MO 513363](https://mathoverflow.net/questions/513363/when-is-conways-nim-multiplication-table-singular). This is an exact author-level infinite-family theorem with a small finite symbolic certificate, not a conjecture based on dense table rank tests.

## Theorem

Let q=2^m be a Fermat field size. For b in the following table, let h be the indicated minimum power-of-two field degree and V the indicated integer. If m>=h, then the ordinary rational nim-product table M_(bq-1) is nonsingular and

    v_2(det M_(bq-1)) = q[(m-h+1)(b-1)+V] + mbq/2 - bq + 1.

| b | h | V |
|---:|---:|---:|
|2|1|0|
|3|2|0|
|4|2|1|
|5|4|5|
|6|4|6|
|7|4|8|
|15|4|14|
|16|4|17|
|17|8|74|
|18|8|75|
|19|8|77|
|20|8|82|
|21|8|87|
|22|8|93|
|31|8|148|

The earlier complete subfield theorem covers all powers b=2^h with h itself a power of two, including 2,4,16 above. The other lengths are new infinite nonsingular subsequences. In particular b=3 applies already at q=4, lengths 5,6,7,15 at q>=16, and 17,...,22,31 at q>=256.

## 1. Universal algebraic reduction

Write N=bq. All labels in [0,N) are x+a alpha with x in F_q and 0<=a<b, alpha^2+alpha=c_m=2^(m-1). The integer label of a field product is the sum of its bits times their ordinary binary weights. Let chi_i(z)=(-1)^bit_i(z). Form the augmented character-sum matrix S on all N labels with entries sum_i 2^i chi_i(uv), i ranging over the 2m output bits. Thus S=(q^2-1)J-2M_aug, where M_aug extends M_(N-1) by zero row/column. Subtract its constant zeroth row from every other row, and expand on its zeroth column:

    det S=(q^2-1)(-2)^(N-1)det M_(N-1).

Apply the full Walsh transform on the low coordinate y separately in each of the b column blocks, dividing by q. Denote the resulting matrix by C, still of size N. Since the q by q Walsh transform has determinant of modulus q^(q/2),

    v_2(det M_(N-1)) = v_2(det C) + mN/2 - N + 1.          (1)

Here and below valuation statements are used once nonsingularity is established. Fourier orthogonality in the low coordinate shows C is integral. Label its rows (x,a), columns (f,d), with f an m-bit frequency and x in F_q. The low component of the nim product is xy+c_m ad, the high component xd+ay+ad. Let T_i be the invertible linear bit-pairing map x -> frequency of chi_i(xy), and let P_i be its permutation matrix (rows indexed x, columns f). The low-bit contribution to the block (a,d) of C is

    sum_(i<m) 2^i P_i chi_i(c_m ad).

The high-bit contribution at (x,a),(f,d) is

    q sum_(i<m) 2^i 1_{f=T_i(a)} chi_i((x+a)d).

The maps T_i have the form T_i(x)=T_0(beta_i x) for a nonzero field multiplier beta_i: this follows because each linear bit functional is a trace multiplied by some nonzero element. Relabel f by T_0^(-1)(f), so all P_i are now commuting permutation matrices induced by multiplication by nonzero field elements. They are invertible integral matrices, including their inverses, and P_0 is the identity.

All high labels a,d lie in the initial subfield F_(2^h), and the top h bits of c_m ad are precisely those of c_h ad; its lower m-h bits vanish. Subtract high block row zero from every other block row; then subtract block column zero from every other block column. This has determinant one. The low contribution to the top-left block becomes A=sum_(i<m)2^i P_i, which is invertible modulo 2. Its offdiagonal blocks become zero. The low contribution to bottom-right, for 1<=a,d<b, is

    -2^(m-h+1) K_(a,d),
    K_(a,d)=sum_(j<h) 2^j D_j(a,d) P_(m-h+j),
    D_j(a,d)=bit_j(c_h ad).

The high contribution to the leftmost block column is divisible by q. The high contribution to all other block columns, after their subtraction, is divisible by 2q, since chi_i((x+a)d)-1 is an even integer. Divide each of the q(b-1) nonzero-high-label columns by 2^(m-h+1); the result is integral. Its top-left block remains invertible over the 2-adic integers Z_2, and its bottom-right Schur complement has the form

    -K+2^h E,   E integral over Z_2.                       (2)

Indeed the top-right and bottom-right corrections are divisible by 2q/2^(m-h+1)=2^h, and the Schur correction retains that factor.

Consequently, a sufficient condition for exact nonsingularity is that K be invertible and 2^e K^(-1) integral for some e<h. Then (2) is K times a matrix invertible modulo 2. In that case the valuation of the scaled full determinant is exactly v_2(det K), hence

    v_2(det C) = (m-h+1)q(b-1)+v_2(det K).                  (3)

This reduction is valid for every b, not only those in the theorem.

## 2. Uniform symbolic elimination over the commuting permutation ring

Replace the h commuting P_(m-h+j) by independent Laurent indeterminates X_j, all invertible. Define the (b-1) square polynomial matrix

    T_(a,d)=sum_(j<h) 2^j D_j(a,d) X_j.

Work symbolically modulo 2^h, keeping coefficients and exponent tuples exactly. At each elimination step choose a minimum coefficientwise 2-adic valuation v among the active entries. Require v<h and an entry whose quotient by 2^v is a single nonzero monomial modulo 2. After evaluating X_j at any commuting permutation matrices, that normalized pivot is invertible over Z_2 (its reduction is a permutation matrix). Its inverse modulo 2^(h-v) is obtained symbolically: divide by the odd monomial coefficient and monomial, leaving 1-z with z even, and use the finite geometric series 1+z+...+z^(h-v-1). All active entries are divisible by 2^v, so the elimination coefficients are integral. The truncated calculation determines the exact remaining entries modulo 2^h, even when pivot division occurs, since the right factor being subtracted is itself divisible by 2^v.

Swap rows/columns to use the chosen pivot, then eliminate its column. In the actual evaluated matrix, all active blocks commute, including inverses of invertible blocks; the pivot block has determinant valuation qv. Its row can also be eliminated by integral column operations because all other blocks of that row are divisible by the same 2^v. Thus if elimination succeeds at every step with pivots v_1,...,v_(b-1)<h, the resulting block diagonal matrix is integrally equivalent to K over Z_2, with each diagonal block equal to 2^v_j times an invertible q by q integral matrix. In particular

    v_2(det K)=q sum_j v_j,    2^max(v_j) K^(-1) integral.

The use of formal Laurent variables is deliberately stronger than evaluating at one chosen q: it makes the certificate uniform in q and in all actual field multipliers. There is no assumption that distinct permutation monomials remain distinct after evaluation, since a single monomial modulo 2 is always invertible.

Apply (1), (2), and (3), taking V=sum_j v_j, to obtain the formula in the theorem.

## 3. Exact small certificates and limitations

[rectangle_pivots_agent5.py](../sims/rectangle_pivots_agent5.py) implements the finite symbolic elimination with the quadratic nim-field tower. Each matrix is at most 30 square, over Laurent polynomials modulo at most 256, rather than a matrix of dimension bq. It checks every successful pivot and its inverse, the divisibility of every quotient, and the total pivot valuation. The 15 rows of the theorem are the asserted finite certificates. For independent small arithmetic diagnostics, exact modular integer elimination on the original M_(bq-1) for m=2,4 gives valuations

    m=2: (b,v)=(2,9),(3,9),(4,17);
    m=4: (2,97),(3,145),(4,225),(5,225),(6,273),(7,337),
         (15,689),(16,769).

These agree with the theorem; no numerical rank estimate is used in the proof.

The sufficient pivot method does not decide all b. Some symbolic residuals vanish modulo 2^h before elimination is complete, or have no single-monomial pivot at the minimum valuation. Such a failure is **not** evidence that M_(bq-1) is singular, nor a proof that no 2-adic argument can handle the length. The weighted high-component correction in (2) must then be examined more closely. The unrestricted rational gap and the global rational corank conjecture remain open; the new results are exact nonsingularity/valuation families. Independent mathematical review and scoped priority review pending. No new original-problem count.

## 4. Unbounded family one block before a complete subfield rectangle

The cases b=3 and 15 above admit an analytic generalization to **every** power-of-two h>=2 and R=2^h, b=R-1, without symbolic elimination. For m>=h,

    M_(q(R-1)-1) is nonsingular,
    v_2(det M_(q(R-1)-1)) =
      v_2(det M_(qR-1)) - q(3m/2-1),

where the full-rectangle valuation is given in the earlier manuscript. In particular b=255,65535,... are also covered.

Proof. Retain the notation of Section 1 with all R high labels at first. The matrix K_full has high labels a,d=1,...,R-1 and commuting q-square permutation coefficients P_(m-h+j). Let W_* be the R-1 square Walsh minor obtained from the full standard additive Walsh matrix of F_R by removing zero row/column. Fourier transforming each high column in D_j gives

    (-2/R) D_j W_* = Q_j,

where Q_j is the permutation on nonzero high labels to their nonzero bit-pairing frequencies for bit_j(c_h ad). This uses the nondegeneracy of each bit pairing on the entire F_R and cancellation of the constant term at nonzero frequency. The same transform on K_full gives

    K_full (W_* tensor I_q)=-(R/2) A,
    A=sum_(j<h) 2^j (Q_j tensor P_(m-h+j)).

The matrix A is invertible over Z_2 because its reduction is a permutation matrix. Consequently

    L=2^(h-1) K_full^(-1)=-(W_* tensor I_q) A^(-1)

is integral, and every one of its q-square high blocks is the same invertible permutation matrix modulo 2: W_* is all ones modulo 2, and the leading A term is Q_0 tensor P_(m-h). The cofactor formula gives |det W_*|=R^(R/2-1), so

    v_2(det K_full)=q[(h-1)(R-1)-h(R/2-1)]
                  =q[hR/2-R+1].

Delete just the last high label R-1 from K_full, leaving K for b=R-1. Let T be that q-square complementary block and P all remaining indices. The block L_TT is invertible over Z_2, hence the complementary inverse block (K_full^(-1))_TT is nonsingular. The complementary-minor identity shows K is nonsingular and gives

    v_2(det K)=v_2(det K_full)-q(h-1)
              =q[hR/2-R-h+2].

The inverse of K is the Schur complement of (K_full^(-1))_TT in K_full^(-1). Therefore

    2^(h-1) K^(-1) = L_PP - L_PT L_TT^(-1) L_TP

is integral. The sufficient condition in Section 1 holds with e=h-1. Equations (1) and (3) give the stated valuation formula, or equivalently use V=hR/2-R-h+2 in the theorem formula with b=R-1. Subtracting this valuation from the full-rectangle value simplifies to q(3m/2-1). This proves the claimed infinite family.

For deleting several high labels, the scaled complementary inverse block has all its high blocks equal modulo 2, so the one-block argument does not automatically generalize. In particular the first low-coordinate two-block difference of the leading inverse Walsh contribution vanishes modulo 2 after its first factor of 2, since bit_0(c_h)=0 for h>=2. Further cancellation analysis is needed; no unrestricted near-rectangle claim is made.
