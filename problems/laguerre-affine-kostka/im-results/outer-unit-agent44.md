# Four-column outer-unit slack: another exact all-factor coupling

Agent44, 5 December 2026. **Author-level analytic partial theorem; independent mathematical review and scoped external priority pending.** This treats a complementary regime to the [middle-unit theorem](middle-unit-agent44.md), exact `1af9812125ee01d7126af83142924850bb3d30eb`. No unrestricted-conjecture or original-count claim.

## 1. Statement

For four conjugate heights `a>=b>=c>=d>0` and any labeled content mu of the same degree, let the capacity slacks be `d_i=sum_h min(i,mu_h)-sum_(j<=i) a_j`. Use the usual affine transform `Phi(e_k)=e_k product_l(1+k t_l)`.

**Theorem.** If `d_1<=1` and `d_3<=1`, the coefficient of every content and every independent parameter profile in `Phi(s_lambda)` is nonnegative, with no restriction on the middle slack `d_2`. In fact there is an exact four-column marked-event realization with the two usual outer pair events unchanged and only the middle event modified. This latter statement holds also with zero reduced heights (forced full-letter removal), so it is available for conditional local residual contents.

The only open width-four slack patterns not handled by this theorem, the middle-unit theorem and tight-cut factorization have positive middle slack >=2 and at least one endpoint slack >=2. Other known shape/content/profile families may already settle some of them. The strong additional-mark inequality is not claimed.

## 2. Four-category reduction, without a product assumption on ratios

Write `C(k)` for the allocation count and `W(k)=product_l E_(rho_l)(k)` for the numerical elementary mark count. If any slack is negative, every permutation count vanishes; otherwise assume the stated outer bounds. As before, let U,V,T be the underlying bad events at the left, middle and right edges of identity-degree arrays. All feasible permutations satisfy D_1,D_3<=1, so the first image is 1 or 2 and the last image is 3 or 4. The eight permutations give the following degrees:

| i,j | v_ij | w_ij |
|---|---|---|
| 00 | (a,b,c,d) | (a,b+1,c-1,d) |
| 10 | (a+1,b-1,c,d) | (a+1,b+1,c-2,d) |
| 01 | (a,b,c+1,d-1) | (a,b+2,c-1,d-1) |
| 11 | (a+1,b-1,c+1,d-1) | (a+1,b+2,c-2,d-1) |

The signs are `(-1)^(i+j)` on v and the opposite on w; the last crossed term corresponds to permutation `(2,4,1,3)` with displacement `(1,3,1)`. Let `c_ij=C(w_ij)`. The unmarked reflection, adjacent triple identity and ordinary inclusion--exclusion argument of the middle-unit theorem apply here too: `c_00=|V|`, `c_10=|U intersect V|`, `c_01=|T intersect V|`, `c_11=|U intersect V intersect T|`. For the left triple, the first slack <=1 eliminates the other 3-cycle and long transposition; for the right triple, the last slack <=1 does the same. The disjoint U,T intersection is counted by C(v_11). Comparison of the full unmarked determinant and inclusion--exclusion then gives the triple intersection. This uses only ordinary Jacobi--Trudi and the two-column reflection, not the desired positivity statement.

If `c_00=0` all crossed counts vanish and disjoint ordinary marked pair events suffice. Otherwise use linear maps on four-entry arrays f:

    H_11(f)=c_11 f_11,
    H_10(f)=c_10 f_10-c_11 f_11,
    H_01(f)=c_01 f_01-c_11 f_11,
    H_00(f)=c_00 f_00-c_10 f_10-c_01 f_01+c_11 f_11.

Here the coefficients are actual unmarked intersection counts. There is no assumption `c_11 c_00=c_10 c_01`. As in the middle-unit proof, the four available categories of marked arrays over V, with the two ordinary marked outer events held fixed, have sizes `H_ij(f)` for `f_ij=W(v_ij)`. We need to select `H_ij(g)` elements in each category, where `g_ij=W(w_ij)`; this gives exactly the desired middle marginal and all its intersections. These counts are nonnegative if g is rectangle-positive, by expanding H in its nonnegative unweighted rectangle differences and using the underlying intersection counts. For example H_00 is a nonnegative linear combination with coefficients `c_00`, `c_00-c_10`, `c_00-c_01`, `c_00-c_10-c_01+c_11` in order 00,10,01,11. H_10,H_01,H_11 follow immediately.

The rectangle-order multiplication lemma remains valid with these H: the identities in Section 3 of the middle-unit proof are formal linear identities with the four fixed coefficients, so do not require a product ratio. If every H_ij(D)>=0 and h is rectangle-positive, then every H_ij(D h)>=0. For the present v orientations the two pair changes occur in disjoint pairs (1,2) and (3,4). For w orientations they occur in disjoint pairs (1,3) and (2,4), with pair sums unchanged and pair products decreasing. Consequently each `E_s(v_ij)` and `E_s(w_ij)` is a rectangle-positive array, by expanding the elementary polynomial by mark counts in the two pairs. Products preserve rectangle-positivity, and telescoping as before reduces `H(f-g)>=0` to

    H_ij(D)>=0 for D_ij=E_s(v_ij)-E_s(w_ij), all s.           (2.1)

If some axis count is zero, all intersections on it vanish; use the corresponding reduced one-axis or zero-axis argument. Inactive negative degree orientations are discarded. If both marginal counts are positive but the double intersection count is zero, the H_11 condition is vacuous; the oriented numerical degree vectors remain nonnegative whenever both axes are feasible individually. Once (2.1) is proved, choose the requisite integer counts in each category in any deterministic order. The full eight-term determinant equals the number of marked arrays avoiding the three events, proving the theorem.

## 3. Scalar differences and reduction by full rows

Remove all u rows of multiplicity four. Allocation counts and slacks are unchanged and each degree is decreased by u. As in the middle-unit theorem, the mark shift identity

    E_s(k+u*1)=sum_(j=0)^s binom(4-j,s-j)u^(s-j) E_j(k)

has nonnegative coefficients, so it suffices to prove (2.1) on the reduced heights. Since after removal `d_3=d` (there are no full rows), the reduced d is 0 or 1. With Y=b-c+1>=1, the differences D for degrees 2,3,4 are as follows; divide every entry by the positive Y:

| s | D_00/Y | D_10/Y | D_01/Y | D_11/Y |
|---|---|---|---|---|
| 2 | 1 | 2 | 2 | 3 |
| 3 | a+d | 2(a+d+1) | 2(a+d-1) | 3(a+d) |
| 4 | ad | 2d(a+1) | 2a(d-1) | 3(a+1)(d-1) |

These are polynomial identities by elementary expansion. For s=0,1 all active differences are zero. When d=0 the right axis is inactive, so the potentially negative last entries are not used; when d=1 all active entries are nonnegative. If c_00>0 then c>=1. We now show the allocation-ratio inequalities needed for (2.1), including zero-cut boundaries.

## 4. Both reduced outer slacks one: exact counts

First let d=1 and d_1=1. Let n_i count reduced rows of multiplicity i, i=1,2,3. There are `L=a+1=n_1+n_2+n_3` nonempty rows, and the total-degree equation gives `n_2+2n_3=b+c`. Put

    p=b-n_3, q=c-n_3, n=n_2=p+q.

If c_00>0 then q>=0: in a w_00 allocation all triple rows except possibly the single row using the fourth column must use both middle columns, so at least n_3-1 cells are forced in the third column of size c-1. Thus p>=q>=0. If q=0, the crossed left/right/double counts are all zero by the formulas below (or by the same forced-cell argument), so the assertion follows from D_00>=0. Suppose q>=1.

Use the convention that a binomial coefficient with invalid arguments vanishes. For w_11 the first column contains every row and the fourth is empty. The n_3 triple rows are forced in the two middle columns and n singleton residual rows are distributed between them. For w_10 the first is full and the fourth has one cell, either in a row of multiplicity two (removing a singleton from the middle pair) or of multiplicity three (converting a double into a singleton). For w_01 the fourth is empty and the first misses one row, either of multiplicity one (adding a singleton) or two (converting a singleton into a double). This gives

    c_11 = binom(n,q-2),
    c_10 = n binom(n-1,q-2) + n_3 binom(n+1,q-1),
    c_01 = n binom(n-1,q-2) + n_1 binom(n+1,q-1).            (4.1)

For w_00 let h be the row missed by the first column and j the row occupied in the fourth. When h=j the middle residual multiplicities are the usual n singles and n_3 doubles; the count is L binom(n,q-1). For h!=j the possible multiplicity pairs (mu_h,mu_j) are (1,2),(1,3),(2,2),(2,3). The first and fourth of these pairs give n singles/n_3 doubles, the second gives n+2 singles/n_3-1 doubles, and the third gives n-2 singles/n_3+1 doubles. Hence

    c_00 = [L+n(n_1+n_3)] binom(n,q-1)
            + n_1 n_3 binom(n+2,q)
            + n(n-1) binom(n-2,q-2).                         (4.2)

Terms with zero prefactors are zero even when binomial arguments are invalid; this covers small n. Put `F=binom(n,q-1)>0` and `T=(n+1)/(p+2)`. Dividing (4.1)--(4.2) by F gives

    c_11/F = (q-1)/(p+2),
    c_10/F = q-1+n_3 T,
    c_01/F = q-1+n_1 T,
    c_00/F >= (n+1)(n_1+n_3)+n+(p+1)(q-1).

The omitted last positive term is `n_1 n_3 binom(n+2,q)/F`. Since p>=q>=1, p+2>=3. Thus `(n+1)n_3>=3T n_3`, `(n+1)n_1>=2T n_1`, and

    n+(p+1)(q-1)-5(q-1)=p+q+(p-4)(q-1)>=0.

For p>=4 immediate; p=1,2,3 respectively have q<=1,2,3 and the expression is nonnegative (for p=2 its minimum is 2; for p=3 it is 4). It follows that

    c_00 >= 3 c_10+2 c_01.                                   (4.3)

Moreover `n binom(n-1,q-2)=(p+2)c_11`, so

    c_10,c_01 >= (p+2)c_11 >= 4 c_11 if c_11>0,               (4.4)

since then q>=2. If c_10>0 then a>=2: either q>=2 or n_3>=1 and q>=1, each implying c>=2. These bounds suffice for every row of the difference table. For s=2, H_00/Y>=c_00-2c_10-2c_01>=0 by (4.3), and H_10,H_01>=0 by (4.4). For s=3 with d=1, `2(a+2)<=3(a+1)` and `2a<=2(a+1)`; (4.3) gives H_00>=0 after dropping its nonnegative c_11 contribution. Inequality (4.4) gives H_10>=0 and H_01>=0 because `8a>=3(a+1)` for a>=1. For s=4 with d=1 the only nonzero differences are `aY,2(a+1)Y` at 00,10. If c_10>0, a>=2 gives `2(a+1)<=3a`, so (4.3) suffices for H_00; if c_10=0 the assertion is immediate. Other coordinates are nonnegative. H_11 is always nonnegative when active. This proves (2.1) in the two-unit case.

## 5. Zero-cut and zero-height boundaries, retaining the coupling

These cases follow in positivity alone from exact tight-cut factorization. The following direct checks give the stronger local coupling statement even when the residual slack is zero.

If d=0 and d_1=1, the right-axis counts are zero. Now `n_2+2n_3=b+c-1`, `p=b-n_3`, `q=c-n_3`, `n=n_2=p+q-1`. The fourth column is empty. For the crossed left term the first column is full, so `c_10=binom(n,q-2)`. For w_00 the first misses one row, giving

    c_00=n_1 binom(n+1,q-1)+n binom(n-1,q-2).

If c_10>0, q>=2 and p>=q; the second summand equals `(p+1)c_10>=3c_10`. Also a>=c>=2. For the active D entries, the s=2 inequality is `c_00>=2c_10`; the s=3 one is `a c_00>=2(a+1)c_10`, which follows from a>=2 and the ratio >=3. The s=4 differences vanish. If c_10=0 only D_00 is needed. This proves (2.1) in this boundary case.

If d=1 and d_1=0, the left-axis counts vanish. The first column is full, and `n_2+2n_3=b+c+1`; set p,q as above, n=p+q+1. Then

    c_01=binom(n,q-1),
    c_00=n binom(n-1,q-1)+n_3 binom(n+1,q).

If c_01>0 then q>=1 and p>=q, so the first summand equals `(p+2)c_01>=3c_01`. Thus s=2 and s=3 comparisons follow from `c_00>=2c_01` (the ratios of corresponding differences are 2 and 2a/(a+1)<=2). For s=4 the right-axis difference is zero. If c_01=0 there is no comparison. Finally if d=0 and d_1=0, both axes are inactive and D_00>=0 by balancing. This handles all reduced boundary cases; the nonnegative full-row shift in Section 3 and product closure then restore every original mark profile. The marked-event construction of Section 2 proves the theorem.

## 6. Consequences and limits

The main new region has arbitrary middle slack with the two endpoint slacks <=1, including the connected permutation 2413 that becomes feasible only at middle slack >=3. It complements the middle-unit theorem (arbitrary endpoint slacks and middle slack <=1). Both use the same general rectangle-order closure, but very different saturation counts: a product of two binomial ratios at the middle cut in the earlier theorem, and the explicit missed/selected-row enumeration at the outer cuts here.

The modified middle event depends on a four-column region. For larger widths with interior high cuts this dependence can overlap ordinary selected edges outside the region, even when the support of the permutation is disjoint. Thus no general gluing theorem for isolated interior high cuts is claimed merely from this local coupling. Any such extension must address conditional overlaps, not assume independence. The [exact diagnostic](../sims/outer_unit_agent44.py) evaluates the eight-term identity, all four capacity inequalities and the symbolic scalar table. Executed PASS: 1,875 polynomial comparisons, 18,800 eligible contents (8,304 high-middle, 13,442 full-row, 1,854 with the long connected cycle active), 203,400 exact profile comparisons and 79,856 larger scalar profiles. Finite comparisons are not assumptions of the analytic proof. No original verified-count change.
