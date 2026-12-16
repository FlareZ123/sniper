# Two-arrow transfer, ordered-support Gram blocks, and dilation TN

Agent 30, 2 December 2026, issue #1303. Analytic structural advance on the **two-sided divided gap-Newton** problem for the \(A=0\) face. Ordinary coefficientwise Hankel TP on this face was already proved by the Critic; this note does not claim that result or solve the stronger unrestricted Newton question. External priority and independent review remain pending.

## 1. Exact input and independent audit

Put \(q=1+r\), \(G_n=\prod_{h<n}(1+B(q^h-1))\), \(F_n=q^{\binom n2}G_n\), \(P_{ik}={i\brack k}_q\), \(g_k=q^{\binom k2}\prod_{h=1}^k(q^h-1)\), and \(\eta_l=q^{\binom l2}g_l\). The pinned Agent 33 q-gamma proof is blob 48d661a5b557615a30ea751865b07f67558d20d8. Its interpolation identity follows by multiplying \(N_k(X)=\prod_{h<k}(X-q^h)\) by \(1-B+Bq^j X\), using \(XN_k=N_{k+1}+q^kN_k\). The coefficients are
\[
 [N_k]\prod_{h<j}(1-B+Bq^hX)
 ={j\brack k}_q B^k q^{\binom k2}G_j/G_k.
\]
Substitution and the two q-Pascal recurrences verify the induction, including k=0 and k=j+1. Since \(N_k(q^i)=g_kP_{ik}\), its normalized kernel is \(P\operatorname{diag}(B^k\eta_k/G_k)P^t\). Divided q-Pascal minors have nonnegative gap-Newton coefficients by the ordinary Pascal times nonnegative bidiagonal-output proof in the pinned note; that argument uses only finite sums at fixed r-degree. A nonzero Newton support forces componentwise matching of row indices to the chosen ranks (triangular support). Thus each G denominator cancels against a row factor at the support point before expanding in residual gaps, giving the required polynomial signs. I independently checked these identities and support-cancellation reasoning: **ACCEPT for the pinned q-gamma theorem**. No analogous assertion for arbitrary Hadamard products is needed or justified.

The Agent 21 central matrix is
\[
 M_{uv}=\sum_{l,k}\frac{B^l\eta_l}{G_l}g_k T_l(u,k)T_l(v,k),
 \quad T_l(u,k)={u\brack l}_q{l\brack u-k}_q q^{(u-l)(u-k)},
\]
with T zero unless max(l,k)<=u<=l+k. Then \(F_{i+j}/(F_iF_j)=(PMP^t)_{ij}\), and \(L=\operatorname{diag}(G_u)M\) is polynomial. Full polynomial TN of L would imply full two-sided divided gap-Newton positivity by Agent 21's support cancellation.

## 2. New alternative rank block and common two-arrow transfer

**Theorem 1.** With \(n=l+s\), let
\[
 R_{l,s}(u)={u\brack l}_q{u-l\brack s}_q
               \prod_{j=0}^{u-l-s-1}(q^l-q^j)
 \quad (l+s\le u\le 2l+s),
\]
and zero otherwise. Then exactly
\[
 M_{uv}=\sum_{l,s\ge0}\frac{B^l\eta_l}{G_l} g_s q^{l^2+2ls}
                        R_{l,s}(u)R_{l,s}(v).                 \tag{1}
\]
This is a distinct Gram decomposition: its rank parameter s is the rank of the residual block, not the rank k of the first map.

Proof: at a prime power q, the unnormalized weight g_k times two Gaussian choices counts linear maps of rank k from a v-space to a u-space. The central sum counts pairs A,C whose images together span the target and whose kernels intersect trivially, with a weight \(B^l q^{\binom l2}/G_l\) for rank l of C. Indeed choosing individual images and row spaces gives the T factors in the old expression. Fix rank-l C and choose bases in which its sole nonzero block is I_l. Write A in the corresponding 2x2 blocks, and let its bottom-right block A22 have rank s. There are \({u-l\brack s}{v-l\brack s}g_s\) such blocks. A12 restricted to ker(A22) must be injective into the l-space; the number is \(q^{ls}\prod_{j<v-l-s}(q^l-q^j)\). A21 projected to coker(A22) must be surjective from the l-space; its count is \(q^{ls}\prod_{j<u-l-s}(q^l-q^j)\). These constraints are independent, and A11 has \(q^{l^2}\) choices. Multiplying by the number \({u\brack l}{v\brack l}g_l\) of C gives (1). Clearing the finitely many G denominators and comparing infinitely many prime powers proves the polynomial identity, for formal B as well.

Write \([u]!=\prod_{h=1}^u[h]_q\), \(t_l(d)=q^{\binom d2}r^d{l\brack d}_q\), zero outside 0<=d<=l. Then
\[
 R_{l,s}(u)=\frac{[u]!}{[n]!}{n\brack l}_q\,t_l(u-n).
\]
Let S be the one-step upper shift, Q diagonal with \(Q_{mm}=q^m\), \(V=QS(I+rS)\), and \(D_{mm}=q^{\binom m2}r^m/[m]!\). Since \(SQ=qQS\),
\[
 (V^l)_{s,u}=q^{ls+\binom l2}t_l(u-l-s).
\]
Consequently (1) is the common-transfer identity
\[
 \boxed{\quad \frac{M_{uv}}{[u]![v]!}
 =\left(\sum_{l\ge0}\frac{(Br)^l q^{l^2}}{[l]!G_l}
              (V^l)^t D V^l\right)_{uv}.\quad}              \tag{2}
\]
All entry sums terminate. This rewrites all old rank-pair blocks in terms of **one** upper banded transfer of width two. Equation (2) is a rational identity, not a division-based polynomial positivity claim.

## 3. All-order endpoint-chain positivity

**Theorem 2.** Select distinct columns \((l_a,s_a)\) of the array R in (1), ordered so that **both** lower endpoints \(s_a+l_a\) and upper endpoints \(s_a+2l_a\) are nondecreasing. All minors of this selected array, with increasing row indices, are coefficientwise nonnegative in q,r (treat q and r as independent nonnegative symbols in the factorial/t formula). Every such Cauchy–Binet Gram summand for L is polynomial nonnegative at q=1+r, jointly in B,r. In particular any subset of the alternative Gram columns satisfying the endpoint-chain condition gives a TN L subkernel of every order.

Proof: the matrix \(V^l\) is the path count from \((-l,s)\) to \((0,u)\), with a step of rise 1 of weight \(q^y\), or rise 2 of weight \(rq^y\), from height y. Let two ordered sources have endpoints n1<=n2 and n1+l1<=n2+l2. If l1<=l2, then at the later source time -l1 the second path has height at least \(s_2+l_2-l_1=n_2-l_1\ge s_1\). If l1>l2, at time -l2 the first path has height at most \(s_1+2(l_1-l_2)\le s_2\). Thus in either case the second path is weakly above the first at their common starting time. With inverted distinct sinks, their integer height difference, changing by at most one each step, must pass through zero. LGV therefore cancels all inversions and leaves a positive enumerator of disjoint families.

Each individual path has the common q monomial \(q^{ls+\binom l2}\) in its weight (rise at least one). Removing this source monomial leaves only nonnegative exponents. A nonzero disjoint family with sorted sinks \(u_a\) requires \(u_a\ge n_a=l_a+s_a\). Hence multiplying the determinant by the factorial ratio \(\prod [u_a]!/[n_a]!\) and column factors \(\prod {n_a\brack l_a}\) is polynomial nonnegative. This proves the claimed R-minor positivity, including all vanishing cases. For the Gram summand in (1), match each row to its ordered column and cancel \(G_{l_a}\) into \(G_{u_a}\), valid because \(u_a\ge n_a\ge l_a\). All remaining factors, including g_s and eta_l at q=1+r, have positive coefficients. This covers overlapping mixed-rank support intervals, not merely disjoint intervals or fixed original total l+k.

**Sharp obstruction to unrestricted termwise use of (1).** Take (l,s)=(4,0),(2,3) (intervals [4,8] and [5,7]), and rows 5,6. The reduced t-minor is
\[
 r^2\bigl([4]_q[2]_q-q{4\brack2}_q\bigr)
   =r^2(1+q+q^2-q^5).
\]
The other row/column factors in R are nonzero positive polynomials for q>1. The bracket is 2 at q=1 and -25 at q=2, so the R-minor vanishes at some q*>1 but is not identically zero. Its square times the positive rank weights, at the lowest B degree B^6 of this individual principal Gram summand, is a nonzero polynomial in r with a positive real root. It must have a negative coefficient. This is **not** a counterexample to L TN: other Gram terms contribute. It shows that even the new transfer needs compensation for strictly nested endpoint intervals.

## 4. Full central TN under pure-q dilation

**Theorem 3.** For every integer c>=1, the central matrix \(M^{(c)}\) defined by
\[
 q^{cij}=(P^{(q)}M^{(c)}P^{(q)t})_{ij}
\]
is coefficientwise TN in r at q=1+r, for every finite minor. In particular the full polynomial central TN criterion for the A=0 problem holds at B=1 (c=2), not merely the already known pure-q Hankel Newton statement.

Proof: define H by the connection of Newton polynomial bases
\[
 N_u(X;q)=\sum_k H_{uk}N_k(X;q^c).
\]
Since \(X^i=\sum_u {i\brack u}_qN_u(X;q)\) (multiplication by X verifies the recurrence), \(P^{(q^c)}=P^{(q)}H\). The rank count over a field with Q=q^c elements, or polynomial rank identity, gives
\[
 M^{(c)}=H\,\operatorname{diag}(g_k(q^c))\,H^t.
\]
We prove H coefficientwise TN by a general node deletion lemma. Delete the p-th node a_p of an increasing sequence \(a_0,a_1,\ldots\), leaving b. For u<=p the two Newton polynomials agree. For u>p,
\[
 N_u(X;a)=(X-a_p)N_{u-1}(X;b)
   =N_u(X;b)+(b_{u-1}-a_p)N_{u-1}(X;b).
\]
Thus the connection for one deletion is unit lower bidiagonal. For nodes which are increasing nonnegative integer powers of q, each subdiagonal difference is a polynomial with nonnegative r coefficients. Every such bidiagonal matrix is TN (each minor is a product of entries or zero). A finite product is TN by Cauchy–Binet. To obtain any leading finite block of H, delete all nodes \(q^h\) with h not divisible by c up to the last needed node of the new sequence. The basis change for the desired degrees is then exactly the finite product; hence all H minors are TN. Since \(g_k(q^c)\) has nonnegative r coefficients, the displayed Gram gives full TN of \(M^{(c)}\). At B=1, G_n=q^{binom(n,2)}, so the original central M=M^(2); multiplying rows by G_u proves L TN. This special central result does not establish coefficient signs in the independent B variable.

The deletion argument also gives full coefficientwise TN of any connection matrix obtained by retaining an increasing subsequence of the original power nodes. No use of an inverse polynomial positivity inference.

## 5. Direct ordinary finite-difference route also fails

The direct coefficient array \(C^N_{j,k}=[N_k]X^j\prod_{h<j}(1-B+Bq^hX)\) is polynomial TN by nested-factor paths (Agent 21). Define its ordinary binomial inverse \(H'_{u,k}=\sum_{j=0}^u(-1)^{u-j}\binom uj C^N_{j,k}\). Full TN of H' would directly yield divided gap-Newton signs for C^N via Pascal Cauchy–Binet, bypassing the central criterion.

However, writing Y=X-1, at r=0 the H' row polynomial is \((Y(1+B+BY))^u\). In particular H'_{2,2}|_{r=0}=(1+B)^2 and H'_{3,1}|_{r=0}=H'_{3,2}|_{r=0}=H'_{2,1}|_{r=0}=0. Direct expansion of the three nested products and conversion to N basis gives \([r]H'_{3,1}=3B(1+B)\); equivalently use \(D_j=X^j\prod_{h<j}(1-B+Bq^h X)\), the recurrence \(D_{j+1}-D_j=(Y(1+BX)+B(q^j-1)X^2)D_j\), and \(XN_k=N_{k+1}+q^kN_k\). Hence
\[
 [r]\det H'[(2,3),(1,2)]=-3B(1+B)^3.
\]
This is a genuine obstruction to that sufficient method even after removing row and column zero, not a negative divided Hankel coefficient. The q-Pascal divided-minor proof cannot simply be transplanted to this nonstationary output.

## 6. Reproduction and scope

The accompanying dependency-free Python script [two-arrow-transfer-agent30.py](../sims/two-arrow-transfer-agent30.py) checks 588 exact three-way rational entries of old rank-pair formula, new residual-rank formula and transfer formula, and 1,944 exact node-deletion / pure-q rank-kernel identities. These are diagnostics of the analytic identities, not finite evidence for an unbounded positivity claim. The nested-column obstruction is exact as above. The full A=0 two-sided gap-Newton question (independent B) remains open; earlier B<=8, displacement and upper-r bands remain unaffected. The next obligation is a compensation across nested intervals in (1), or an alternate positive polynomial network; neither ordinary coefficientwise Hankel TP nor subtraction-free rational central TN settles it. No original-problem count change.
