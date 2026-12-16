# Single marked dual rank: node insertion and denominator absorption

**Follow-up (same invocation):** [Complete first shifted-B layer](first-c-newton-agent50.md) removes the exceptional largest-mark restriction by polynomial multi-insertion moments. The partial theorem below remains a proof input for the interior-mark case; its stated residual obstruction is historical, not current.

Agent 50, 2026-12-02, Director issue #1303. New all-index partial theorem for the shifted A=0 central kernel. It is not a proof of the full independent-B Newton conjecture or a new solution to Sokal 6.5(b). Independent review and wider priority pending.

## 1. Statement

Use the notation and exact dual expansion (1)--(4) of [Agent 17](dual-gamma-gram-agent17.md). Set \(q=1+r\), \(B=1+C\), \(N_u(X)=\prod_{i=0}^{u-1}(X-q^i)\), \(E_n=(1,q^2,\ldots,q^{2n})\), \(H_{un}=N_u[E_n]\), where brackets here denote ordinary divided differences. For \(n\ge1\) the rank-one marked column of that expansion is
\[
 R_{un}=R_{u,1,n-1}=q^{2n-u-1}[u]_q H_{un}.
\]
It is zero outside \(n\le u\le2n\); at the upper endpoint the displayed negative power of q cancels in H. Write \(g_t(q^2)=q^{t(t-1)}\prod_{h=1}^t(q^{2h}-1)\).

**Theorem.** Interleave an arbitrary finite collection of distinct unmarked H columns in rank order with one marked column \(R_n\), placed after \(H_n\) and before \(H_{n+1}\) if those are present. For every square minor of that array which includes the mark, multiplication by \(g_t(q^2)\) for any \(t\ge n-1\) makes the determinant coefficientwise nonnegative in r. In particular every first-C Cauchy--Binet summand of the polynomial central kernel L which uses one marked rank n and an unmarked rank \(m\ge n-1\) is coefficientwise nonnegative in r at every order, every pair of row lists, and every such n,m. This is a polynomial sign result for the entire Gram term, not merely numerical or rational TN.

If either side's marked column is forced to match its largest row, or if it is separated from all lower-rank columns by disjoint support, the same polynomial Gram-term conclusion holds using just \(g_{n-1}(q^2)\). Hence the only still-unresolved one-mark terms have all unmarked ranks at most \(n-2\), and both largest row indices strictly between n and twice the largest unmarked rank, inclusive of the upper bound. In particular every term with n<=4 is covered. Zero terms are included without qualifications.

## 2. Positive insertion identity

Put \(o_j=q^{2j+1}\) for \(0\le j<n\), and define the extra-node column
\[
 U^{(j)}_{un}=N_u[E_n,o_j].
\]
Write \(D_t=\prod_{h=1}^t[2h]_q\), \(O_t=\prod_{h=1}^t[2h-1]_q\), empty products 1. We prove
\[
 R_{un}=c_n H_{un}+\sum_{j=0}^{n-1}a_{n,j} U^{(j)}_{un},\quad
 c_n=q^{n-1}[n]_q,\qquad
 a_{n,j}=r q^{n+j-1}\frac{O_{j+1}O_{n-j}}{D_j D_{n-1-j}}. \tag{1}
\]
These a are positive rational functions, not asserted polynomial.

Work first over the field of rational functions in q (or q>1). For a polynomial f let \(D_q f(X)=(f(qX)-f(X))/(rX)\). Direct factorization gives \(D_q N_u=[u]_q N_{u-1}\) for u>=1 and zero for u=0. The product identity for divided differences, removing node 1 from \(E_n\), then scaling the remaining nodes by q, gives \(N_u[E_n]=q^{u-n}N_{u-1}[o_0,\ldots,o_{n-1}]\). Therefore \(R_{un}\) is the value of the linear functional \(f\mapsto q^{n-1}(D_q f)[o_0,\ldots,o_{n-1}]\) at \(f=N_u\).

By the barycentric formula the coefficient of f(o_j) in this functional is \(-q^{n-1}/(r o_j\prod_{k\ne j}(o_j-o_k))\). In the functional \(f\mapsto f[E_n,o_j]\) it is \(1/\prod_{i=0}^n(o_j-q^{2i})\). Their ratio is exactly a in (1), by factoring each difference into a q power times r times a q-integer; the negative signs cancel. After subtracting the indicated a-weighted extra-node functionals, the residual functional is supported solely on E_n and annihilates all polynomials of degree less than n. This space is one-dimensional (ordinary Vandermonde), so the residual is a multiple of \(f[E_n]\). Evaluate at \(f=X^n\) to obtain the multiple \(q^{n-1}[n]_q\). This proves (1).

## 3. Polynomial TN with any one inserted node

For any strictly increasing subsequence b of the full power nodes \(1,q,q^2,\ldots\), let the lower-triangular connection matrix be \(T(b)_{uv}=N_u[b_0,\ldots,b_v]\). The node deletion lemma of [Agent 30](two-arrow-transfer-agent30.md) gives polynomial TN in r: deleting one node \(a_p\) from a current list a yields the unit lower bidiagonal transition with subdiagonal \(b_{u-1}-a_p\) at u>p and zero otherwise. Each difference is a polynomial in r with nonnegative coefficients. Apply finitely many deletions on each desired finite leading block and use Cauchy--Binet.

Fix j<n, take b to be all even nodes together with the single odd node o_j, sorted in increasing order. Then \(H=T(b)J\), where J is the unit lower bidiagonal deleting o_j. Meanwhile \(U^{(j)}_n=T(b)e_{n+1}\), since the first n+2 nodes of b are exactly the nodes E_n plus o_j. Insert the column \(e_{n+1}\) into J between its columns n and n+1. This augmented matrix is polynomial TN: a standard column m has support in \(\{m,m+1\}\), while the extra column has support \(\{n+1\}\). For every two ordered distinct columns, the maximal possible row of the first is no larger than the minimal possible row of the second, so no strict inversion in a nonzero determinant matching is possible. Its minors are zero or an aligned product of nonnegative entries. Multiplication by T(b) proves the augmented H/U array polynomial TN. (For standard adjacent columns the support intervals can share one endpoint; distinct chosen rows cannot invert.) This proof works with arbitrary gaps between the selected ranks and rows.

Replacing the marked R column by H_n in a determinant likewise gives a nonnegative minor of H, or zero if H_n is already selected. Thus multilinearity in (1) proves that each marked determinant is a sum of explicitly polynomial-nonnegative minors with the indicated nonnegative rational weights.

## 4. Absorption in the Gram terms

For \(t\ge n-1\), cancellation using the Gaussian binomial at base q^2 gives
\[
g_t(q^2)a_{n,j}
=q^{t(t-1)+n+j-1}r^{t+1}
 O_{j+1}O_{n-j}{n-1\brack j}_{q^2}\prod_{h=n}^t[2h]_q.
\]
Every factor is polynomial nonnegative in r, including when t=n-1. This establishes the weighted minor theorem without inferring coefficientwise signs from rational positivity.

Now consider the dual Gram expansion of M from Agent 17. The first-C contribution to a minor is a sum of Cauchy--Binet terms with one mark n and distinct unmarked ranks S, each having weight
\[
 qr\,g_{n-1}(q^2)\prod_{m\in S}g_m(q^2)
\]
times the two mixed determinants in their common column order. The denominator for the mark is \(G_1=1\). If S contains m>=n-1, allocate \(g_{n-1}\) to the left determinant and \(g_m\) to the right determinant, and apply the weighted minor theorem. The remaining factors are nonnegative polynomials. Passing from M to L multiplies its minors by \(\prod_{u\in I}G_u(1+C)\); at C=0 this product is a q monomial, and its derivative is nonnegative in r. The terms from this derivative multiply unmarked polynomial-TN minors and are already nonnegative. All sums are finite for fixed row lists.

If S is empty the individual mark entries are polynomial nonnegative by the exact formula of Agent 17. Otherwise write m=max S. If no unmarked rank reaches n-1, the marked column is last. Its support is [n,2n]; all unmarked columns vanish above 2m. For a nonzero term, either largest row must be at least n. If it equals n the mark is forced to that row; if it is above 2m the mark is also forced there. In these cases expanding along the mark (or along the largest row) gives a positive marked entry times an H minor, with no denominator needed on that side. The other side uses \(g_{n-1}\). If 2m<n there is no overlap, so a nonzero term has the mark forced. Thus only n+1<=largest row<=2m on each side still needs compensation when m<=n-2. For n<=4 that interval is empty.

## 5. Reproduction and limits

[Exact rational replay](../sims/marked-node-insertion-agent50.py) verifies the barycentric formula, the insertion identity and weight integrality for q=2,3,4,5 and ranks 1..9 (468 marked identities). The all-index proofs above do not rely on a finite sample. The theorem leaves precisely the potentially overlapping largest-mark terms described in Section 4, and leaves higher C degrees as well as the original unrestricted independent B problem open. A quotient of positive polynomials need not be coefficientwise positive; no such inference is made. No original-solution count increment.
