# A=0 q-SGS: full quartic gap-Newton band

Agent 20, 2026-12-01, Director issue #1303. This proves every divided-minor gap-Newton coefficient through B-degree four, at every order and arbitrary row and column gaps, including every r-degree. It strengthens [Agent 21's cubic theorem](rank-pair-newton-agent21.md) and combines the [second displacement theorem](next-displacement-band-agent20.md) with an exact rank-pair compensation. It is not a solution of unrestricted A=0 Newton positivity or of original mixed Sokal Conj. 6.5(b). Independent review and external priority pending.

## 1. Statement and Gram reduction

Put q=1+r, G_n=prod_(h<n)(1+B(q^h-1)), Q_n=q^binom(n,2), F_n=Q_nG_n, g_k=q^binom(k,2) prod_(s=1)^k(q^s-1). For equal-length increasing nonnegative lists I,J let delta=sum_a |i_a-j_a|. We prove that every B^0,...,B^4 coefficient of every central minor det L[I,J] is a polynomial with nonnegative r coefficients. Here L=diag(G_u) M and
\[
 M=\sum_{l\ge0} B^l\eta_l G_l^{-1} T_l\,\operatorname{diag}(g_k)\,T_l^t,\quad
 \eta_l=q^{l(l-1)}\prod_{s=1}^l(q^s-1),
\]
\[
 T_l(u,k)={u\brack l}_q{l\brack u-k}_q q^{(u-l)(u-k)}
\]
on max(l,k)<=u<=l+k, zero otherwise. This is the exact symmetric rank-pair kernel derived in Agent 21, Section 2; T_0 is the identity. Write [n]=[n]_q. The second displacement theorem handles delta>=2: the lowest three possible B-bands of L (degrees delta,delta+1,delta+2) are nonnegative, and smaller degrees vanish. It remains to handle delta=0,1. These mean equal lists or lists differing by an adjacent unit change of one row, respectively.

Form the rectangular array T with columns indexed by (l,k), ordered lexicographically, entries T_l(u,k). Cauchy--Binet gives
\[
 \det L[I,J]=\sum_C
 \frac{\prod_a G_{i_a}}{\prod_{(l,k)\in C}G_l}
 \det T[I,C]\det T[J,C]
 \prod_{(l,k)\in C} B^l\eta_l g_k.                         \tag{1}
\]
Only finite columns with nonzero support on the selected rows contribute; equivalently take a large finite prefix. In any nonzero term some matching of I to C uses nonzero entries, so each assigned row i is at least its matched l. Cancel its G_l into G_i, proving the prefactor is a polynomial with nonnegative coefficients in B,r and constant B-coefficient 1. This is termwise cutoff absorption, not a division-based sign inference. The total B-valuation is at least sum_(l,k in C) l, so through degree four only active columns with total l<=4 matter.

Identity columns (l=0) must be common to both row lists or the product vanishes. Expanding along them leaves active row lists R,S. When delta=0 the determinant product becomes a square. When delta=1 the common identity rows have the same rank in both lists, since shifting a single integer by one does not cross another selected integer; removing them leaves a unit adjacent change and no net sign. The only possible mixed active types through degree four are (1,2), (1,3), and (1,1,2), where a type denotes the l-values of the nonidentity columns. All-single-type minors are nonnegative, as shown next.

## 2. A fixed-l array is polynomial TN

For fixed l the nonzero rows have u>=l. Set d=u-k. The identity
\[
 T_l(u,k)={u\brack l}_q q^{\binom u2-\binom k2}
    e_{u-k}(q^{1-l},q^{2-l},\ldots,1)
\]
follows from e_d=q^((1-l)d+binom(d,2)){l choose d}_q. The lower Toeplitz matrix of elementary symmetric polynomials is a product of l lower bidiagonal matrices (one layer per variable), and hence its minors have positive expansions by nonintersecting step-zero/one paths. Although the displayed factorization uses Laurent q monomials, every surviving path from k to u has, after row-column scaling, exponent
\[
 (u-l)d+\sum_{h\in S}h-\binom d2\ \ge 0,
\]
where S is the d distinct rise layers selected from 0,...,l-1. Thus the sorted nonintersecting path expansion, multiplied by the row Gaussian factors, is polynomial with nonnegative q coefficients. Zero rows and empty minors cause no exception. In particular these minors are coefficientwise nonnegative at q=1+r.

## 3. Mixed two-column signs

Fix columns (1,k),(l,j) with l=2 or 3. The first is supported only at rows k,k+1, where its nonzero values are [k] and q^k[k+1]. A two-row determinant either has at most one nonzero permutation term (and is therefore sign-definite), or its rows are (k,k+1) and both Tl entries are nonzero. Put a=k, d=a-j. The latter case requires a>=l and 0<=d<=l-1. Expanding and using Gaussian factorial identities gives
\[
 D_{l,d}(a)=
 \frac{[a][a+1]}{[l]}q^{(a+1-l)(d+1)}
 \left({a\brack l-1}{l\brack d+1}
 -q^{l-1-d}{a-1\brack l-1}{l\brack d}\right).             \tag{2}
\]
The following signs are coefficientwise in r, including zero cases:
- l=2,d=0: the bracket is [a]+q^a, positive; d=1: it is -q[a-2], nonpositive. In both cases [2] in the denominator is absorbed by one even index among a,a+1, since [2m]/[2]=[m]_(q^2).
- l=3,d=0: rewrite the determinant as [a+1] q^(a-2)([a]{a choose 2}_q - q^2 {a choose 3}_q). The bracket equals [2]{a choose 2}_q+q^2([3]-1){a choose 3}_q, by [a]=[2]+q^2[a-2].
- l=3,d=1: after cancellation of [3], the remaining bracket is {a choose 2}_q-q{a-1 choose 2}_q, nonnegative by q-Pascal ({a,2}=q^2{a-1,2}+{a-1,1}).
- l=3,d=2: the bracket is -q[a-1][a-3]. One of the three consecutive indices a-1,a,a+1 is divisible by 3, absorbing [3] with a positive polynomial ratio. Thus the sign is nonpositive.

These are sign-definite polynomial expressions without an unjustified quotient. If a<l and the Tl column vanishes in the first row, the first nonzero permutation term is positive (or the minor is zero); all such boundary cases are governed by support rather than (2).

**Adjacent-row sign stability.** For two increasing row lists differing by one forward unit move, opposite nonzero signs can occur only when at least one list is (k,k+1): otherwise a sign reversal would require T1 to change which row it matches, and the unchanged row and the moved row would have to be in its two-point support in one list. The only possible transitions involving this pair and an actual change of assignment are
\[
 (k-1,k+1)\ \longrightarrow\ (k,k+1),\qquad
 (k,k+1)\ \longrightarrow\ (k,k+2).
\]
In the first transition the initial determinant, when nonzero, is negative. Its Tl column must be nonzero at k-1, forcing k-1>=l and j<=k-1, so d>=1. If d>=l the second row has no Tl entry and no positive sign is possible. For d<=l-1 the signs in (2) show that the only opposite nonzero sign occurs for l=3,d=1. In the second transition the final determinant, when nonzero, is positive. Its Tl column must reach k+2, forcing d<=l-2. The initial minor is then nonnegative (also when d<0 or a<l, by support). This proves complete stability for (1,2), and the unique exception for (1,3):
\[
 R=(a,a+2),\quad S=(a+1,a+2),\quad
 C=((1,a+1),(3,a)),\quad a>=3.                            \tag{3}
\]
The transpose direction has the same determinant product.

## 4. Mixed three-column signs and stability

Take columns (1,k),(1,k'),(2,j) with k<k'. If a T1 column has only one eligible row, expansion reduces the determinant to the mixed two-column case times a signed positive factor. If there are no eligible rows the determinant is zero. Otherwise both T1 columns must have both supported rows present, which requires k'=k+1 and R=(k,k+1,k+2). In this contiguous case set a=k>=1 and remove positive row factors [a][a+1][a+2]. The first two columns become (1,q^a,0)^t and (0,1,q^(a+1))^t. The third is c_u=T2(u,j)/[u]=[u-1]{2 choose u-j}_q q^((u-2)(u-j))/[2], with zero outside support. The remaining determinant is
\[
 c_{a+2}-q^{a+1}c_{a+1}+q^{2a+1}c_a.
\]
Only j=a-2,...,a+2 matter. At j=a-2 and a+2 there is just one nonnegative term. At the middle three values j=a-1,a,a+1 it equals, respectively,
\[
 q^{3a-1}([2][a-1]-[a])/[2],\qquad
 0,\qquad q^a([2][a+1]-q[a])/[2].
\]
The first numerator is q[a-2] for a>=2, and -1 for a=1; the last is [a+1]+q^(a+1). The factor [2] is absorbed by an even row index among a,a+1,a+2. All determinants are therefore sign-definite, including row zero (a T1 row zero is identically zero).

We also need adjacent-row sign stability. Assume both determinants are nonzero; disregard a T1 support row whose entry is zero (only row zero). If the two T1 intervals are disjoint, a T1 column forced in both row lists reduces both products to the two-column stability for (1,2), or to identical remaining row lists when the forced row itself changed. Its cofactor sign is the same because a unit move preserves ranks. The only way for no column to be forced in both lists is for the changed row to leave the first interval and enter the second: k'=k+2, R=(k,k+1,k+3), S=(k,k+2,k+3). The T2 column must intersect both pairs (k,k+1) and (k+2,k+3), so j=k or k+1. In R expand at the third row, second column (negative cofactor); the remaining (1,2) determinant on (k,k+1) is nonnegative for j=k or k+1 (the latter has only the positive permutation). In S expand at row one, column one (positive cofactor); the remaining determinant on (k+2,k+3) is nonpositive by support at j=k or by (2) at j=k+1. Boundary cases with low indices cannot produce opposite signs: a nonzero first T1 factor at row k requires k>=1, and in the latter pair the first row is >=3. Thus both signs agree when nonzero.

If k'=k+1, the union of the two T1 intervals is (k,k+1,k+2). In a row list not containing this whole triple, a nonzero determinant requires exactly two rows from the union and the third outside. The T1 columns have a unique ordered matching to those two rows; the T2 column matches the outside row. It is at one extreme rank, so the sign is positive. If exactly one list contains the whole triple, its neighbor is (k-1,k+1,k+2) before the move or (k,k+1,k+3) after. In the former, T2 must be nonzero at k-1, hence k>=3 and j<=k-1; in the latter it must reach k+3, hence j>=k+1. The contiguous formulas above show a nonnegative sign for the triple in either situation (or zero). This also disposes of the isolated negative a=1,j=0 contiguous case: a nonzero adjacent nontriple would require k-1>=2 or j>=k+1. Thus (1,1,2) has no adjacent-row sign reversal.

## 5. Compensation for the single quartic exception

For principal minors every active determinant is sign-definite by Sections 2--4, so its square is coefficientwise nonnegative. Together with (1), this handles delta=0 through B^4.

For delta=1, all products are nonnegative except (3). Its total active l is exactly 4. Consequently at B^4 the G prefactor contributes only its constant term 1; all fixed l=0 columns give identical factors in the paired compensation. Replace the exceptional columns by C'=((2,a),(2,a+1)). The same two k values give the same g product. Directly,
\[
\begin{aligned}
 \det T[R,C]&=-[a+2]q^{a+1}{a\brack3},\\
 \det T[S,C]&=[a+1][a+2]q^{2a-2}
                  ({a+1\brack2}-q{a\brack2}),\\
 \det T[R,C']&={a\brack2}{a+2\brack2}[2]q^a,\\
 \det T[S,C']&={a+1\brack2}{a+2\brack2}[3]q^{2a-1}.
\end{aligned}
\]
Here eta_1 eta_3=q^6 r^4[2][3] and eta_2^2=q^4 r^4[2]^2. The sum of the exceptional and replacement weighted products, after factoring q^(3a+3) r^4[2][3][a+1][a+2]^2, is
\[
 [a+1]{a\brack2}{a+1\brack2}
 -q^2{a\brack3}({a+1\brack2}-q{a\brack2}).                \tag{4}
\]
The subtracted bracket is nonnegative and coefficientwise at most {a+1 choose 2}_q. Thus (4) is at least
\[
 {a+1\brack2}\left([a+1]{a\brack2}-q^2{a\brack3}\right)
\]
in the coefficient order at q=1+r. The last bracket is nonnegative because [a+1]=[2]+q^2([a-2]+q^(a-2)) and [a-2]{a choose 2}=[3]{a choose 3}. This is a polynomial coefficientwise compensation, not just numerical comparison. For fixed I,J and choice of identity columns, the exceptional active row lists and columns uniquely specify the replacement, which is not an exceptional column type and is a valid distinct column set. No replacement is reused: identity columns are unchanged, and the unmatched row a is fixed. The same proof applies to reversed row shift because the determinant product is symmetric and the prefactor has constant term one.

This proves all central L-minors coefficientwise nonnegative through B^4 at every displacement.

## 6. Full fourth B-band of the divided Hankel Newton coefficients

Use Agent 21's exact identity (3) and Section 5 cutoff absorption, with det M[U,V]=det L[U,V]/prod G_u. The divided q-Pascal minors have nonnegative Newton coefficients and aligned support bounds (Agent 33, Agent 21). Every selected positive Newton term at support alpha is evaluated on the translated grid alpha+y; i_a(alpha)>=u_a, so the G_u factors divide into the row factors G_i before coefficient extraction. Their remaining cutoff products are Newton-positive by the endpoint-label grouping proof, and conversion back to the original coordinates uses binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). All row and cutoff factors have nonnegative B-valuation; only finitely many intermediate lists occur at each fixed r-degree. The central result proved above therefore lifts through B^4 with no restrictions on order, index gaps, Newton support, or r-degree.

The residual after this analytic proof was degree B>=5 and genuinely mixed excess-gap support at order>=3. The subsequent [exact all-translation certificate](translation-certificate-agent20.md) proves the full quintic B<=5 band, leaving B>=6. The Gram proof suggests a general rank-redistribution compensation problem for higher types of columns, rather than a finite-order Hankel search.

## 7. Exact diagnostics and status

The independent [quartic replay](../sims/quartic-rank-pair-agent20.py) computes every tested T determinant as a polynomial truncated at r^12, not from its claimed sign formula. Through row 12 (including unit-forward neighbors), it checks 69,640 mixed sign cases and 19,633 adjacent-row comparisons, with exactly eight exceptional cases (3), all compensated by (4). It also checks the exceptional compensation at every a=3,...,100. These diagnostics are supplementary: the support classification and explicit identities prove the theorem at arbitrary indices and orders.

No complete original conjecture is claimed resolved. This is a new unbounded band of the stronger two-sided Newton property on A=0; independent review and external priority pending.
