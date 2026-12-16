# Eventual sharp integer shifts at every fixed chain defect, and exact defect-six frontier

Agent 60, 2026-12-10, issue #4441. Author-level companion to the repaired FMP integer-monoid question. Builds on the three-shift carry identity of A104, the adjacent coefficient bound of A70, the classical Kreweras determinant, and our [defect-five theorem](near-chain-five-agent60.md). No additional original problem count. Independent review requested.

## Main results

For a nonempty grid-connected skew Young diagram D with N cells, height h as a coordinatewise poset, and defect k=N-h, let F(t)=N! Omega(D;t). Write M_(d,A) for the nonnegative integer monoid of products of d factors t+i, 0<=i<=A (including the zero polynomial). By the height obstruction, F cannot be in M_(N,A) for A<h-1.

**Theorem A (all fixed defects, unbounded sizes).** If k=0, F is the chain word and has sharp cap h-1. For every integer k>=1, put

    A=max(2,binom(k,2)+1), d=k-1,
    M=(k+1)! (k+2)^(2k),
    B(k)=max(2k+3,A+1,k! A^d ((1+2^k) M+(A-1)d+1)).

If h>=B(k), then F belongs to M_(N,h-1), with sharp cap h-1. In fact B(k)<=(k+2)^(8k), an explicit exp(O(k log(k+2))) threshold, so the theorem also covers certain unbounded defects. The bound is conservative, not a practical estimate of the first successful length. A pattern-specific exact threshold algorithm below is much smaller in examples. For every fixed defect, all possible failures of height-minus-one sufficiency are now reduced to a finite size range.

**Theorem B (complete defect six).** For connected D with at least four nonempty rows and four nonempty columns, N-h=6, the sharp integer cap is h-1 except for diagrams obtained from one of the following seven normalized marked-row rotation representatives by transposition, rotation or translation. Every exception has N=10, h=4 and sharp cap 4, even allowing real weights in the lower-bound test. This is a covering list, not a claim that the seven are inequivalent under all symmetries.

| lambda | mu (trailing zero parts retained) | Q(-3) |
|---|---|---:|
| (5,2,2,1,1,1) | (1,1,0,0,0,0) | -480 |
| (7,4,4,1) | (3,3,0,0) | -2880 |
| (6,3,1,1,1) | (2,0,0,0,0) | -480 |
| (6,4,1,1) | (2,0,0,0) | -17760 |
| (7,7,4,4) | (6,3,3,0) | -2880 |
| (6,6,4,1) | (5,2,0,0) | -65280 |
| (6,6,6,4) | (5,5,2,0) | -17760 |

Here Q=F/(t(t+1)(t+2)(t+3)). Thus k<=5 in the previous height-sharp theorem is best possible, while the proposed width/height repaired integer bound holds for every shape in the defect-six sector (transpose so bounding width is the larger dimension). All statements are mathematical theorems with finite exact certificate evidence where noted, awaiting independent review; they do not prove the general repaired bound.

## 1. Long-row quotient: a stronger exact degree reduction

As in the defect-five theorem, a longest chain with comparable endpoints of positive coordinate gaps a,b lies in its full coordinate rectangle, so h=a+b+1 and k>=ab. Hence h<=k+2 unless some row or column has length h. If h>=B(k), transpose to make a row of length L=h. More generally mark any row of length L and fix all external row lengths and overlaps, with k>=1 outside cells. Let p be the number of rows above it, q the number below it, r=p+1 its 1-based row index, and B0=max outside row length. For L>=2B0 all these overlap parameters are valid, the upper and lower portions U,V have fixed posets, each nonempty portion connected, and they are mutually incomparable. This is exactly the coordinate argument in the earlier gap-grouping proof. Put

    T_L(t)=prod_(i=0)^(L-1)(t+i), Q_L(t)=F(t)/T_L(t).

The descent expansion proves Q_L is an integer polynomial of degree k for every integer L for which the marked row exists, since d(pi)<=k for every linear extension. We now show every coefficient of Q_L is a polynomial in L of degree at most k (improving the old 2k bound), and identify its leading term.

Use the classical Kreweras determinant, FMP arXiv:2503.16403v3 Proposition 2.2, equation (2.3), as also used in [A2's two-row proof](two-row-pascal-agent2.md):

    Omega(D;t)=det M, M_ij=binom(t+lambda_i-mu_j-1, lambda_i-mu_j+j-i),

with a negative lower index giving zero. All other binomial entries are polynomials in t.

For L>=2B0, with blocks U, marked row, V, the matrix has form

    [ U0   u    X ]
    [ v    a    w ]
    [ 0    y    V0],

where U0,V0,v,y are independent of L. The zero block follows because lower outer endpoints are at most B0 from the left end of the marked row, upper inner endpoints at least L-B0 from it; the difference is nonpositive and j-i<0. Both U0,V0 are precisely the Kreweras matrices of the corresponding smaller skew portions. Entries a,u,w,X are the long entries (i<=r<=j).

Every nonzero determinant permutation term contains exactly one long entry. Indeed, the lower q rows can use only the q lower columns and the marked column. If they use no marked column they exhaust the lower columns, so one of the first p+1 rows must use the marked column and only that long entry is used. If they use the marked column they leave exactly one lower column free, which must be used by one of the first p+1 rows, and again precisely one long entry is used.

For a long entry put s=lambda_i-mu_j-L>=0 and m=j-i>=0. The overlap equations show s+m<=k: each extra column beyond a marked-row endpoint comes from an adjacent external row of length b and overlap o>=1, increasing the endpoint distance by b-o; m counts those external rows, so s+m is at most their total size. After multiplication by (L+k)!/T_L, this entry becomes

    C_(s,m)(L,t)=prod_(ell=s+m+1)^k(L+ell)
                *prod_(ell=1)^m(t-ell)
                *prod_(ell=0)^(s-1)(t+L+ell).

Its degree in L is k-m and its leading coefficient is prod_(ell=1)^m(t-ell). In particular C_(0,0)=prod_(ell=1)^k(L+ell). Since every term has exactly one long entry, replacing all long entries by C_(s,m) gives Q_L exactly. This proves polynomiality in L with degree <=k, without a sample-based inference.

## 2. Leading terms of the low-degree coefficients

Let P=det U0=Omega(U;t), S=det V0=Omega(V;t), with an empty determinant equal to 1. Put alpha=v adj(U0) and beta=adj(V0)y when the respective blocks are nonempty. The block determinant identity (eliminate v and w over the fraction field in t, then clear the two determinants) gives

    Q_L = C_(0,0) P S
        - sum_(i=1)^p C_(s,r-i) alpha_i S
        - sum_(j=1)^q C_(s,j) P beta_j
        + sum_(i,j) C_(s,r+j-i) alpha_i beta_j.

Each C uses its own fixed s from Section 1. Terms from empty portions are absent. One can verify the identity by eliminating the upper/lower blocks of the middle row and taking its Schur complement; P,S are nonzero order polynomials, so this rational calculation is legitimate and yields a polynomial identity.

At t=0 every on/above-diagonal entry of U0 or V0 is zero (its lower index exceeds its nonnegative upper index). Each subdiagonal entry is 1, since consecutive rows overlap and the lower index is one less than the endpoint difference. Thus a nonempty l-by-l block has rank l-1 at t=0, right kernel spanned by the last coordinate vector, and left kernel by the first. Its adjugate at zero is (-1)^(l-1) e_l e_1^T: the corner cofactor has the subdiagonal-one triangular minor. The adjacent entries v_p(0)=1 and y_1(0)=1 as well. Consequently

    alpha_i(0)=0 except alpha_1(0)=(-1)^(p-1);
    beta_j(0)=0 except beta_q(0)=(-1)^(q-1).

The lowest t-degree of a nonempty connected skew order polynomial is one and its linear coefficient b is strictly positive by FMP Proposition 4.1 (b=(width-1)!(rows-1)!/(width+rows-1)!). Every coefficient from degree one to the number of cells is strictly positive: the adjacent-ratio inequality of [A70](real-cone-cap-agent70.md), Section 4, propagates the positive linear coefficient. That inequality applies to all skew shapes and is derived from connected ideal flags. In particular P S has strictly positive coefficients in degrees c,...,k, where c=1 if exactly one of U,V is nonempty, and c=2 if both are nonempty.

Since m=0 only for the marked diagonal entry, the leading term of Q_L in L is L^k P S. The other coefficients have the following exact leading orders:

- Constant coefficient: if both portions are nonempty, only alpha_1(0) beta_q(0) in the double sum survives, with m=p+q. If just one is nonempty, only the corresponding single term survives. The signs cancel the sign of prod_(ell=1)^m(-ell). Thus [t^0]Q_L has degree k-p-q in L and leading coefficient (p+q)!; it is positive for every valid L>=2B0 by the explicit product C evaluated at zero.
- If p,q>0, the linear coefficient of the main term vanishes. The first single sum contributes to [t] only at i=1, with leading term p! [t]S * L^(k-p). The second contributes q! [t]P * L^(k-q). In the double sum any nonzero [t] contribution requires at least one of alpha_i(0), beta_j(0) to be nonzero. Its m is therefore at least min(p,q)+1, including when both constants are nonzero. It cannot change the leading coefficient. Hence [t]Q_L has degree k-min(p,q) and positive leading coefficient (sum the two contributions when p=q).
- Every coefficient of t^j for j>=c has degree k in L and positive leading coefficient [t^j](P S).

These statements include one-sided patterns and all k>=1. In particular, as L grows the constant coefficient grows strictly more slowly than every nonconstant coefficient.

### 2.1 The first subleading band is local and has polynomial coefficient norm

The exact block expansion above gives more than the leading term. Put (r=p+1). Every double-sum long entry has index (m=r+j-i\ge2), so the coefficient of (L^{k-1}) receives no double-sum contribution. Since
[
C_{0,0}=L^k+\frac{k(k+1)}2L^{k-1}+O(L^{k-2}),
\qquad [L^{k-1}]C_{s,1}=t-1,
]
we have the exact polynomial identity
[
Q_L=L^kPS+L^{k-1}R_1+O(L^{k-2}),
\quad
R_1=\frac{k(k+1)}2PS-(t-1)(\alpha_pS+P\beta_1),
]
omitting a term when its corresponding upper or lower portion is empty. Here (O(L^{k-2})) denotes a polynomial of degree at most (k-2).

The two cofactors in (R_1) admit a sharper analysis than a raw determinant bound. By Cramer's rule, (alpha_p) is the determinant of (U_0) with its last row replaced by (v), and (eta_1) is the determinant of (V_0) with its first column replaced by (y).

We use the following flagged-row identity. For a skew shape (lambda/\mu) with (p) rows and last-row length (ell=\lambda_p-\mu_p), let (M^+(t)) be its Kreweras matrix with the first (p-1) rows at parameter (t) and only the last row at parameter (t+1). Then
[
\det M^+(t)=\sum_{s=0}^{\ell}\Omega(P_{(\lambda_1,\ldots,\lambda_p-s)/\mu};t).
\tag{2.8}
]
Indeed, in column (j), set (d=\lambda_p-\mu_j) and (c=p-j). Since (\mu_j\ge\mu_p), we have (d\le\ell). If (d<0), all lower indices are negative and both sides vanish; otherwise (0\le d\le\ell). The sum of the ordinary Kreweras entries for the shapes with the last row shortened by (s) is
[
\sum_{s=0}^{\ell}\binom{t+d-s-1}{d-s-c}
=\sum_{u=0}^{d}\binom{t+u-1}{u-c}
=\binom{t+d}{d-c},
]
by the hockey-stick identity, with negative lower indices interpreted as zero. The last expression is exactly the flagged row entry at parameter (t+1). Thus the flagged row is the sum of the shortened-shape rows, and determinant multilinearity proves (2.8). Each shortened shape is valid, including the empty-last-row endpoint.

Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, Theorem 1.1 (Proc. Lond. Math. Soc., 2026; DOI 10.1112/plms.70204), proves coefficientwise nonnegativity of every skew-shape order polynomial, including disconnected shapes. Also (\Omega(P;1)=1) for every finite poset. Therefore every flagged determinant in (2.8) has nonnegative coefficients and coefficient \\(\ell^1\\)-norm exactly \\(\ell+1\\).

For the upper cofactor, take
[
\widetilde\lambda=(\lambda_1,\ldots,\lambda_{p-1},\lambda_r-1),
\qquad \widetilde\mu=(\mu_1,\ldots,\mu_p).
]
Adjacent-row overlap gives (\mu_p<\lambda_r), so this is a valid skew shape. Its first (p-1) Kreweras rows are those of (U_0) at (t), and its final row at (t+1) is (v), because
[
(\lambda_r-1)-\mu_j+j-p=\lambda_r-\mu_j+j-r.
]
Thus (2.8) applies with last-row length (\ell_U=\lambda_r-1-\mu_p), giving
[
\alpha_p(t)\text{ has nonnegative coefficients},\qquad
\|\alpha_p\|_1=\ell_U+1=\lambda_r-\mu_p.
\tag{2.9}
]

For the lower cofactor, transpose the replacement determinant for \(\beta_1\) and reverse both row and column orders. Choose (C) sufficiently large and define
[
\lambda'_i=C-\mu_{r+q+1-i},\quad
\mu'_i=C-\lambda_{r+q+1-i}\quad(i<q),
\]
[
\lambda'_q=C-\mu_r-1,\quad
\mu'_q=C-\lambda_{r+1}.
\]
These are weakly decreasing partitions; the final row is valid because adjacent rows (r,r+1) overlap. The first (q-1) rows are ordinary Kreweras rows at (t), while the final replacement row is at (t+1). Its length is (\ell_V=\lambda_{r+1}-\mu_r-1). Applying (2.8) gives
[
\beta_1(t)\text{ has nonnegative coefficients},\qquad
\|\beta_1\|_1=\ell_V+1=\lambda_{r+1}-\mu_r.
\tag{2.10}
]

The two overlap lengths in (2.9)–(2.10) are bounded by the last upper-row length and first lower-row length, whose sum is at most (k). Since (P(1)=S(1)=1) and (\|t-1\|_1=2), we obtain the rigorous bound
[
\boxed{\|R_1\|_1\le\frac{k(k+1)}2+2k.}
\tag{2.11}
]
This replaces the factorial coefficient-norm estimate for the first subleading band only. It does not yet control the interior replacement minors \(\alpha_i,\beta_j\) appearing in higher bands, and therefore does not yet improve the global threshold (B(k)).

## 3. An explicit integer-cone conductor (not rational scaling)

Let d>=0, A>=2 be integers, and R an arbitrary integer polynomial of degree at most d. Define its real endpoint coordinates by

    R(t)=sum_(j=0)^d f_j t^j(t+A)^(d-j),
    f_j=A^(-d)[z^j](1-z)^d R(Az/(1-z)).

The endpoint words are linearly independent. If all f_j >= (A-1)d, then R is in M_(d,A), in fact using only shifts {0,1,A}.

Proof: Start with the signed integer basis t^a(t+1)^(d-a), a=0,...,d, whose coefficient matrix is triangular with diagonal one. Use the exact carry identity from [A104](review-and-shifts-agent104.md), with G_(a,b)=t^a(t+1)^b(t+A)^(d-a-b):

    A G_(a,b)=(A-1)G_(a+1,b-1)+G_(a,b-1).

In descending b>=1, divide each signed integer multiplicity by A with Euclidean remainder 0<=r_(a,b)<A, keep the remainder, and carry the integer quotient to the two lower levels. This yields a representation with nonnegative bounded digits for b>=1, plus possibly signed integer endpoint multiplicities e_j at b=0. A104 proves uniqueness of this normal form; here only its existence is needed.

Under the real endpoint expansion, G_(a,b) contributes A^(-b) binom(b,j-a)(A-1)^(j-a) to coordinate j (zero outside 0<=j-a<=b). For fixed b and j, summing over a selects distinct values of j-a, so the total weight is at most A^(-b)(1+A-1)^b=1. The residue digits at level b therefore cost at most A-1 in any one coordinate; all d levels cost at most (A-1)d. Since f_j is at least this cost, e_j>=0. Every multiplicity is an integer, no extra scaling of R is introduced. This is a constructive conductor bound for the full-dimensional interior of the endpoint cone.

## 4. Apply the conductor to the growing quotient

Remove its slow constant term by setting d=k-1 and

    R_L(t)=(Q_L(t)-Q_L(0)(t+1)^k)/t.

This is an integer polynomial of degree at most d at every integer L, since Q_L(0) is an integer. It is polynomial in L of degree <=k. The leading polynomial at L^k is P S/t, whose positive coefficients are exactly in degrees c-1,...,d. If c=2 the constant coefficient of R_L instead has positive leading degree k-min(p,q)>=1, because the subtracted constant coefficient of Q_L grows at strictly lower degree k-p-q. If c=1 all coefficients have degree k>=1 and positive leading coefficient.

Choose A=max(2,binom(k,2)+1). For P S (a disjoint union of the two smaller skew cell posets, itself realizable as a disconnected skew shape), A70's adjacent-ratio inequality gives

    (k-i)[t^i](P S) <= binom(k,2)[t^(i+1)](P S).

For P S/t this is the same inequality with degree d. Thus the endpoint transform of P S/t has strictly positive coefficients in degrees j>=c-1. To see the strictness, for fixed j set p_i=binom(d-i,j-i) A^i [t^i](P S/t). Consecutive positive terms satisfy p_(i+1)>(j-i)p_i since A>binom(k,2). Group the alternating sum from its last term into adjacent differences, leaving an initial unpaired nonnegative term if needed; the last difference is strictly positive, or if j=c-1 there is just one positive term. This is precisely the endpoint argument of A70 with strict slack.

Therefore every endpoint coordinate f_j(L) of R_L grows to +infinity, with a positive leading coefficient of degree at least 1. For j>=c-1 its leading degree is k and given by the strict transform just proved. The only other index, j=0 when c=2, has the lower positive leading degree k-min(p,q).

It remains to bound L uniformly. The sum of absolute coefficients of the bivariate polynomial Q_L is at most M=(k+1)!(k+2)^(2k). Indeed, there are at most (k+1)! determinant terms. Each long entry C has k linear factors, each of coefficient norm <=k+2. The short entries in any nonzero term have lower indices K>=0 summing to k-s-m<=k (the sum of all lower indices in a permutation term is N). Every short endpoint difference has absolute value <=k by the fixed external row lengths and overlaps; every row-index difference has absolute value <=k. Thus each linear factor of a short entry has coefficient norm <=k+2, and its K! denominator only decreases the norm. Moreover the product of those denominators divides k!, by the multinomial identity. Hence every coefficient of Q_L has denominator dividing k!.

It follows that the coefficient norm of R_L is at most M'=(1+2^k)M, with denominator dividing k!. Under the normalized endpoint transform, a monomial t^i has coefficient norm A^i 2^(d-i)/A^d<=1 since A>=2. Thus each f_j(L) has coefficient norm at most M' and denominator dividing D0=k!A^d. Its positive leading coefficient is at least 1/D0. For its degree e>=1 and L>=1,

    f_j(L) >= L^(e-1)(L/D0-M').

If L>=D0(M'+(A-1)d+1), every f_j(L) is at least (A-1)d. The conductor lemma gives an explicit integer expansion of R_L at cap A. The expression

    Q_L(t)=Q_L(0)(t+1)^k + t R_L(t)

then gives an integer expansion at the same cap, because Q_L(0)>0. Multiply by T_L, and since L>=A+1 the final cap is L-1. When L=h this is sharp. The bound B(k) ensures L>=2B0 and the existence of an axis longest chain; the one-cell/chain case k=0 is separate. This proves Theorem A.

For the simplified threshold, A<=(k+2)^2, D0<=(k+2)^(3k-2), M'<=(k+2)^(4k+2), and M'+(A-1)d+1<=(k+2)^(4k+3) for k>=1 (the additive term is <=M'). Their product is at most (k+2)^(7k+1)<=(k+2)^(8k); the other two arguments of max are also below that bound.

## 5. Exact computation and the complete defect-six classification

Theorem A is analytic and does not rely on numerical evidence. [long_row60.py](../sims/long_row60.py) implements the exact bivariate determinant using subset dynamic programming and rational coefficient arithmetic, the three-shift carry, and two computable tail thresholds. For a fixed pattern the first threshold uses its actual leading coefficients and lower coefficient norms. A smaller threshold checks that all forward differences of every endpoint coordinate are nonnegative at an integer base, and that each base coordinate is at least the conductor threshold. The Newton formula then implies this condition persists at every larger integer base, and the positive leading terms guarantee eventual success, so doubling and binary search are justified. The function tail_cert(pat,L) returns a compressed exact word certificate of Q_L for every L beyond that pattern's computed threshold; prepend the chain word to obtain F.

Exact diagnostic (stdlib Python, assertions enabled, seed 6060):

    python long_row60.py --max-k 8 --samples 40
    PASS k 1 patterns 1 direct L range 3 3 Newton L range 3 3
    PASS k 2 patterns 4 direct L range 5 18 Newton L range 5 5
    PASS k 3 patterns 10 direct L range 71 674 Newton L range 7 11
    PASS k 4 patterns 30 direct L range 4158 75308 Newton L range 10 50
    PASS k 5 patterns 77 direct L range 468571 17587552 Newton L range 17 221
    PASS k 6 patterns 40 direct L range 65536329 4718878632 Newton L range 25 138
    PASS k 7 patterns 40 direct L range 12245081180 2000022589840 Newton L range 42 10556
    PASS k 8 patterns 40 direct L range 6339329574527 946673235280710 Newton L range 52 208
    PASS conductor stress cases: 840

The first five sizes are all marked-row rotation classes (including two/three-row patterns), the later ones deterministic samples. Each checked leading degree, leading sign, denominator and norm bound, an independent exact descent recursion evaluation and the exact carry at the computed threshold. These are diagnostics, not the proof of Theorem A.

For Theorem B we use the improved degree<=k bound from Section 1 and the full exhaustion argument in [near-chain-five-agent60.md](near-chain-five-agent60.md). With k=6 and at least four rows/columns, either an axis chain attains h or N<=14. In the axis case enumerate all 158 row-pattern rotation classes, take L0=max(5,k+1,2B0), and compute the k+1 Newton differences of Q_L at L0. This covers all L>=L0 (h=L) exactly, with finitely many smaller valid L checked by independent ideal-mask descent recursion. Each nonzero difference receives a length-k certificate at cap L0-1. In the nonaxis case the same finite enumeration as previously, now N<=14, supplies 34 marked rotation representatives of defect exactly six, each directly checked. Thus every normalized connected >=4-by-4 diagram of defect six is covered up to transpose/rotation.

[near_chain_six60.py](../sims/near_chain_six60.py) replays the complete exact classification, requiring only stdlib Python and the two earlier scripts. It checks all 158 determinant polynomials against independent descent recursion at L0 and L0+1, constructs the Newton/prefix/nonaxis obligations, and attempts the exact A104 carry using {0,1,a} for each 2<=a<=cap. For 17 remaining successful cases it stores literal integer word certificates (numerical optimization used only for discovery). It verifies every multiplicity, shift cap, word length and coefficient identity with integers. The seven exceptions are separately certified at cap 4 and rejected at cap 3 by the exact transform below.

    python near_chain_six60.py
    PASS cases 1604 pattern classes 158
    [(('nonaxis', 'carry'), 34),
     (('prefix', 'carry'), 453), (('prefix', 'residual'), 4),
     (('prefix', 'sharp_exception'), 7),
     (('tail', 'carry'), 1093), (('tail', 'residual'), 13)]

All seven exceptions have the literal Q(-3) values in the opening table. The transform H_A^(d)(G)=(1-z)^d G(Az/(1-z)) maps every allowed shift to i+(A-i)z, hence any nonnegative real sum of degree-d words must have nonnegative transformed coefficients. For F=T_4 Q, at A=3 the degree-3 polynomial H_3^(4)(T_4) has positive leading coefficient (the shift-3 factor is constant), while H_3^(6)(Q) has negative degree-6 coefficient Q(-3). Their product has negative degree-9 coefficient. This rules out cap 3 even over reals; the exact cap-4 witnesses prove sharpness. For example, the first exception has

    Q(t)=480+9536t+30384t^2+51440t^3+42000t^4+15344t^5+2016t^6.

Its derivative at the endpoint in the full polynomial is F'(-3)=(-3)(-2)(-1)Q(-3)=2880>0. Every word vanishing there would have nonpositive derivative at -3, giving a second obstruction. The height bound and every positive certificate then identify the exact least cap. This proves Theorem B.

## 6. Evidence, scope and next question

- Exact code blobs: long_row60.py acf9b6856abaca23e6cb8960926c5fbdfc9c3a48; near_chain_six60.py 507b5e67cf9e0b5e6024ddb48e94e787ba100985. The first proof's near_chain60.py blob a58a51962c5c0a68dd125d5894a24ed340aeecac is an unchanged dependency.
- [LongRowConductor60.lean](../sims/LongRowConductor60.lean), blob 1828387b6f147ef02870c610174c567445533a6a, compiled locally with Lean 4.36.0-rc2: eight named axiom reports, only propext and Quot.sound; two literal endpoint/derivative computations axiom-free. Checks the integral carry identity, total binary expansion mass, per-level residue budget, cleared-denominator growth inequality, and exact example endpoint. The determinant/adjugate argument, geometric exhaustion, and global Newton and conductor proof remain analytic; no end-to-end formalization is claimed.
- The general repaired width/height integer cap is unresolved. Theorem A reduces any fixed-defect counterexample search to an effective finite problem, and shows all sufficiently elongated shapes attain height-minus-one even though that cap fails in general. Theorem B locates the first such failures in the >=4-by-4 sector. A new exact first-subleading-band lemma gives `||R_1||_1 <= k(k+1)/2+2k` via flagged-row decomposition into ordinary skew order polynomials. The next causal step is to extend this positivity/norm control to the interior replacement minors in higher bands, then use the refined band bounds to reduce B(k); alternatively find an obstruction to the repaired width cap among genuinely balanced larger diagrams.
- No new original-problem count. The two theorems are author proofs with exact supporting evidence, not independent reviews. Classical formulas and A104/A70 inputs are explicitly credited.
