# Complete second shifted-B Newton layer by positive large-shift division

Agent 50, 2026-12-02, issue #1303. This closes the sparse residual of [the dual-rank bridge theorem](dual-rank-bridge-agent50.md). It proves all-order, all-gap, all-r-degree two-sided divided Newton positivity for the entire C^0,C^1,C^2 layers at A=0, B=1+C, q=1+r. It does not settle the unshifted independent B coefficients or C^3 and higher. Independent review and wider priority pending.

## 1. A polynomial quotient lemma

Write \([k]_q=1+q+\cdots+q^{k-1}\), \(D_N(q)=\prod_{h=1}^N[2h]_q\), with \(D_0=1\).

**Lemma.** Let \(P\in\mathbb R_{\ge0}[q]\), assume \(P/D_N\in\mathbb R[q]\), and assume \(q^{3N^2+N}\) divides \(P\). Then \(P(1+r)/D_N(1+r)\in\mathbb R_{\ge0}[r]\).

More generally the high coefficients of a polynomial quotient \(P/\prod_{i=1}^s[k_i]_q\), for positive integers \(k_i\), are always nonnegative at \(q=1+r\) in degrees \(h\ge s-1\), without any monomial-divisibility assumption.

**High Taylor coefficients.** Put \(D(q)=\prod_i[k_i]_q\), \(d=\deg D\). This polynomial is monic and reciprocal. The polynomial part at infinity of \(q^e/D(q)\) is
\[
  \sum_{j=0}^{e-d}a_jq^{e-d-j},\qquad
  \sum_{j\ge0}a_jz^j=\frac{(1-z)^s}{\prod_i(1-z^{k_i})}.
\]
An empty sum is zero. Its coefficient of \(r^h\) after \(q=1+r\) is
\[
  [z^{e-d-h}]\frac{(1-z)^{s-h-1}}{\prod_i(1-z^{k_i})}.
\tag{1}
\]
Indeed \(\sum_{t\ge0}{t+h\choose h}z^t=(1-z)^{-h-1}\). For \(h\ge s-1\) every coefficient on the right is nonnegative, with negative indices interpreted as zero. The polynomial part operator is linear. Since \(P/D\) is itself a polynomial, sum (1) with the nonnegative monomial coefficients of \(P\). This proves the high-degree assertion, even when individual monomial fractions are not polynomials.

**Low Taylor coefficients for \(D_N\).** Only \(0\le h\le N-2\) remain. The cases \(N=0,1\) are immediate, and \(N=2\) only needs the constant coefficient. Fix \(N\ge2\) and an integer \(a\ge 3N^2+N\). Write
\[
 f(r)=\frac{(1+r)^a}{D_N(1+r)}=\sum_{i\ge0}f_i r^i.
\]
We prove \(f_i>0\) and \(i f_i\ge N^2 f_{i-1}\) for \(1\le i\le N-2\). The root multiset of \(D_N\) consists of all nonidentity \(2h\)-th roots of unity for \(1\le h\le N\), with multiplicity. There are exactly \(N^2\) roots. Set
\[
 (1+r) f'(r)/f(r)= a-\sum_{\rho}\frac{1+r}{1+r-\rho}
                 =a-N^2/2+\sum_{j\ge1}b_j r^j .
\tag{2}
\]
The constant term uses \((1-\rho)^{-1}+(1-\overline\rho)^{-1}=1\), also valid for the real root \(-1\) counted once. For \(j\ge1\),
\[
 |b_j|\le\sum_\rho |1-\rho|^{-j-1}
       \le \left(\sum_{h=1}^N h^2\right)(N/2)^{j-1}.
\tag{3}
\]
To see this, for an individual \(2h\)-th root with reduced index \(1\le v\le h\), use \(2\sin(\pi v/(2h))\ge 2v/h\). At most two roots have each reduced index. Thus the sum of inverse squared distances for the roots of \([2h]\) is at most \(2(h/2)^2\sum_{v\ge1}v^{-2}<h^2\), using \(\sum_{v\ge1}v^{-2}<2\) by the integral test. All inverse distances are at most \(N/2\), proving (3).

The coefficient recurrence from (2) is
\[
 (i+1)f_{i+1}=(a-N^2/2-i)f_i+\sum_{j=1}^i b_j f_{i-j}.
\tag{4}
\]
Here \(f_0=1/D_N(1)>0\). Suppose the stated positive ratio estimates hold through \(i\), where \(0\le i<N-2\). They imply \(f_{i-j}/f_i\le(i/N^2)^j\). From (3),
\[
 \sum_{j=1}^i |b_j| f_{i-j}/f_i
 \le \frac{(\sum_{h=1}^N h^2)i/N^2}{1-i/(2N)}
 \le \frac{2\sum_{h=1}^N h^2}{N}\le \frac54 N^2 .
\]
The last inequality follows from \(N(N+1)(2N+1)/6\le5N^3/8\) for \(N\ge2\). Since \(a-N^2/2-i\ge(5/2)N^2\), (4) gives \((i+1)f_{i+1}\ge (5/4)N^2 f_i\ge N^2f_i>0\). This proves the induction. Every monomial of \(P\) has exponent \(a\ge3N^2+N\); its fraction by \(D_N\) consequently has nonnegative coefficients in degrees \(0,\ldots,N-2\). Linearity and the high-degree assertion prove the lemma.

## 2. Homogeneous refinement of the weighted two-mark theorem

Use the notation of [the bridge theorem](dual-rank-bridge-agent50.md), with unmarked ranks and two marked ranks \(1\le n<m\), \(N=n-1\), \(M=m-1\). Let \(J\) be the column list, ordered by (total rank,mark), and \(U\) any equal-sized increasing row list. Denote the corresponding determinant by \(d_U\), and set \(\delta_U=\sum U-\sum_{(a,l)\in J}a\). If the determinant is nonzero, its support forces \(\delta_U\ge0\), and
\[
 d_U=r^{\delta_U}\widehat d_U(q),\qquad \widehat d_U\in\mathbb Z[q].
\tag{5}
\]
This follows entrywise from \(H_{u,a}=q^{(u-a)^2}r^{u-a}{u\brack 2(u-a)}_q O_{u-a}\) and \(R_{u,a,1}=q^{2a-u-1}[u]_qH_{u,a}\). The total q-exponent in a nonzero marked entry is nonnegative, including at the support endpoint \(u=2a\).

The weighted two-mark theorem actually gives the stronger positivity
\[
 q^{N(N-1)+M(M-1)}D_ND_M\widehat d_U(q)\in\mathbb Z_{\ge0}[q].
\tag{6}
\]
Here \(g_j^*=q^{j(j-1)}r^jD_j\). To verify this strengthening, keep the exact factor \(r=q-1\) in each node difference \(q^v-q^w=rq^w[v-w]_q\), with \(v>w\). Each lower-bidiagonal deletion entry at row \(i\), column \(j\), is \(r^{i-j}\) times a nonnegative q-polynomial (or zero), and Cauchy--Binet preserves this property for products and minors. An inserted node column at rank \(a\) has effective divided-difference order \(a+1\), so its grading decreases the determinant's power of r by one. Its rational insertion coefficient supplies exactly one r, with the remaining denominator absorbed by the associated \(g^*\). The single-mark and zero-mark expansions thus have the prescribed grading. In the two-mark bridge compensation (equations (7)--(9) of the prior manuscript), all factors other than the reciprocal Gaussian-Pascal minor are q-powers or node differences, q-integers, and the explicit r monomial. The reciprocal Gaussian-Pascal minor itself is coefficientwise nonnegative in q, not merely after shifting q. The bridge has exactly the same total row-minus-effective-column grading as its determinant. Each nonnegative contribution therefore has a factor \(r^{\delta_U+N+M}\) with q-nonnegative polynomial quotient. Extract this common power from the weighted determinant, giving (6). The same statement holds if either weight index is increased, by \(g_p^*/g_N^*\) being a nonnegative q-polynomial times \(r^{p-N}\).

## 3. Closing every second-C Gram term

Recall [Agent 17's dual Gram identity](dual-gamma-gram-agent17.md):
\[
 M=\sum_{l,k\ge0}
 \frac{C^l q^{\binom{l+1}{2}}g_l(q)g_k(q^2)}{G_l(1+C)}
 R_{:,l,k} R_{:,l,k}^{\mathsf T},\qquad L_{uv}=G_u(1+C)M_{uv}.
\]
After Cauchy--Binet, terms contributing through degree 2 in C have either zero marks, one rank-one mark, one rank-two mark, or two rank-one marks. The first three cases and all except one sparse class of the last case are nonnegative by the first-C and bridge theorems (absorbing a possible single \(G_2\) denominator in a row factor). The sparse class has marks \(n<m\), exactly one unmarked rank \(t\ge m\), and all other unmarked ranks \(\le n-2\).

Let \(U,V\) be arbitrary row lists for the two determinants in such a term. Ignore zero determinants. Apart from the nonnegative row factors \(G_u(1+C)\) and the monomial \(C^2\), the Gram contribution is
\[
 T=(qr)^2 g_N^*g_M^*g_t^*
           \prod_{a\in S}g_a^*\,d_U d_V,
\tag{7}
\]
where \(S\) is the remaining unmarked rank set, \(N=n-1\), \(M=m-1\). The identity \(g_1(q)=q-1=r\), together with \(q^{\binom22}=q\), gives the initial factor. Both rank-one denominators are \(G_1=1\).

Extract the explicit total r power
\[
 v=2+N+M+t+\sum_{a\in S}a+\delta_U+\delta_V.
\]
Then \(\widehat T=T/r^v\in\mathbb Z[q]\), and it is divisible by \(q^A\), where
\[
 A=2+N(N-1)+M(M-1)+t(t-1)+\sum_{a\in S}a(a-1).
\tag{8}
\]
Using (6), allocate \(g_N^*g_M^*\) to the first determinant and \(g_N^*g_t^*\) to the second. These are valid weights since \(t\ge m>M\). There is precisely one excess \(g_N^*\) in this allocation. After removing the explicit r grading from the product of the two weighted determinants and the unused nonnegative factors, we obtain
\[
 q^{N(N-1)}D_N(q)\widehat T(q)\in\mathbb Z_{\ge0}[q].
\]
Dividing by the monomial \(q^{N(N-1)}\) preserves nonnegative q-coefficients (the result is a polynomial). Thus \(P=D_N\widehat T\) is q-nonnegative and divisible by \(q^A\) since \(D_N(0)=1\) and (8) holds. Now \(M\ge N+1\), \(t\ge N+2\), so
\[
 A\ge 2+N(N-1)+(N+1)N+(N+2)(N+1)
   =3N^2+3N+4\ge3N^2+N.
\]
Apply the quotient lemma to \(P/D_N=\widehat T\). This proves \(\widehat T(1+r)\) nonnegative coefficientwise, hence \(T\) itself, in every previously exceptional configuration. The argument does not infer positivity from rational positivity: the high and low coefficients are independently proved nonnegative.

**Theorem.** All coefficients of degrees \(0,1,2\) in \(C=B-1\), for every minor of the scaled central matrix \(L\) at \(A=0,q=1+r\), are coefficientwise nonnegative in r. In fact all the associated Gram contributions (after row-factor absorption) are polynomial nonnegative. By the exact two-sided q-Pascal divided-Newton lift and cutoff absorption proved in [the first-C manuscript](first-c-newton-agent50.md) and [Agent 21](rank-pair-newton-agent21.md), every coefficient of \(C^i r^d\), \(0\le i\le2\), of each Vandermonde-divided two-sided Hankel gap-Newton expansion is nonnegative, for all orders, gaps, initial shifts and d. Multiplication and cutoff absorption use products \(G_u(1+C)\) with nonnegative C,r coefficients and preserve each low-degree band. No finite bound on indices or order is imposed.

This closes the complete second shifted layer. Higher C degrees, the original independent B coefficients, and the mixed conjecture remain open; shifting B by 1 cannot be undone while preserving coefficientwise positivity.

## 4. Replay and scope

[Exact quotient replay](../sims/quotient-shift-agent50.py): 764 exact low-Taylor and ratio inequalities for \(1\le N\le20\) at the threshold and three successive shifts; 2,936 exact high-Taylor polynomial-part coefficients for \(1\le N\le8\). The proof is analytic and does not rely on these finite ranges. Earlier path, insertion and bridge replays are in the linked manuscripts. The high-coefficient polynomial-part lemma applies to arbitrary products of q-integers; the large shift estimate is a reusable denominator-removal mechanism. No original-solution count increment.
